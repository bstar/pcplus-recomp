"""Whole ZMODEM sessions on the recovered PCPlus 2.01 overlays.

Session loads overlay 28 with the send (29) or receive (30) overlay at 0xe320
(standalone/zmodem_native.py) and adds declared fixtures for the resident
services those overlays call. Each fixture stands in for one documented
resident routine (reconstruction/names/names.json) and returns with that
routine's stack convention:

- DOS and C library file services act on a host directory standing in for the
  PC's disk: DOS paths map case-insensitively below it. FILE pointers are small
  DS records whose byte 7 is the handle, as the overlays read it.
- String, sprintf, tolower and setjmp/longjmp services follow the C library.
- Screen, window, sound and line-mode services only record their calls.
- bios_read_tick_count and the BIOS tick word follow the emulated tick, which
  advances only while the program waits with nothing to receive.
- zm_send_session and zm_receive_session (the resident overlay stubs) jump to
  the loaded unit's entry.

Long arithmetic, crt_uldiv and the overlay code itself run from exact source.

A Peer couples the emulated UART to an independent ZMODEM implementation (lrzsz
rz or sz) over pipes. Bytes the overlay transmits go to the peer; bytes the
peer writes are received. While the overlay polls for input the harness waits
briefly for the peer; a poll that finds nothing advances the BIOS tick by one,
so the original timeouts run in ticks of peer silence. Optional line noise
flips chosen bytes in either direction.
"""
import fcntl
import fnmatch
import os
import select
import struct
import subprocess
import time
from pathlib import Path

from unicorn.x86_const import (UC_X86_REG_AX, UC_X86_REG_DX, UC_X86_REG_SP, UC_X86_REG_IP,
                               UC_X86_REG_BP, UC_X86_REG_SI, UC_X86_REG_DI)

from zmodem_native import Overlay, SERVICES, DSEG, G

FILES = 0xf000            # DS area for FILE records (16 bytes each)
DTA = 0xceb4              # shared DOS find buffer: name at DTA+0x1e (0xced2)
DIR_PREFIX = 0xceea       # transfer_dir_prefix
FIND_SPEC = 0xce6a
DOWNLOAD_DIR = 0x1ea0     # configured download directory (a DS string)

# Resident services the session units call: address -> (name, bytes the callee pops).
SESSION_SERVICES = dict(SERVICES)
SESSION_SERVICES.update({
    # C library (cdecl: the caller pops)
    0x8268: ('crt_strcpy', 0), 0x82b6: ('crt_sprintf', 0), 0x8318: ('crt_fclose', 0),
    0x841a: ('crt_fopen', 0), 0x845a: ('crt_fread', 0), 0x853a: ('crt_fseek', 0),
    0x86ac: ('crt_fwrite', 0), 0x8bea: ('crt_strcat', 0), 0x8c2a: ('crt_strchr', 0),
    0x8d18: ('crt_strlen', 0), 0x9580: ('crt_filelength', 0), 0x998a: ('crt_getc', 0),
    0x9d50: ('crt_tolower', 0), 0x9048: ('crt_setjmp', 0),
    # DOS, paths and files (cdecl)
    0x5b54: ('dos_find_first', 0), 0x5b68: ('dos_find_next', 0), 0x3673: ('phone_log_exists', 0),
    0x3b56: ('metadata_stat_file', 0), 0x3ea4: ('metadata_basename', 0),
    0x3ed9: ('path_split_directory', 0), 0x369a: ('transfer_file_exists_in_dir', 0),
    0x3af8: ('files_receive_timestamp', 0), 0x78ba: ('dos_disk_free_bytes', 0),
    0x78f8: ('path_drive_number', 0),
    # UART line control
    0xabfa: ('uart_set_rts', 0), 0x0401: ('uart_send_break', 0), 0x04c8: ('uart_transfer_line_mode', 0),
    # Screen, windows, sound, time
    0x6bf0: ('ui_write_string', 6), 0x75e8: ('ui_printf', 0), 0x7d14: ('ui_put_cell_at', 6),
    0x780e: ('ui_draw_label_table', 2), 0x3226: ('ui_status_message', 0), 0x6edc: ('erase_scroll_up', 8),
    0x3fc7: ('ui_window_save', 0), 0x4015: ('ui_window_restore', 0), 0x6dca: ('cursor_shape_show', 0),
    0x6e5a: ('cursor_shape_hide', 0), 0x376d: ('sound_beep', 0), 0x3616: ('sound_alert_until_key', 0),
    0x2fb8: ('screen_viewport_refresh', 0), 0x6bb6: ('aspect_console_wait_second', 0),
    0x77fe: ('bios_read_tick_count', 0),
    # The file prompt of zm_transfer_entry
    0x3846: ('screen_find_filename', 0), 0x7880: ('dial_edit_number', 12),
    # Resident overlay stubs
    0xd0b3: ('zm_send_session', None), 0xd0bf: ('zm_receive_session', None),
})

SESSION_GLOBALS = dict(
    config_zm_set_timestamp=0x1fb2, config_zm_recv_exists=0x1fb4, config_zm_send_option=0x1fb6,
    config_zm_window=0x1fb8, config_zm_no_crc32=0x1fba, transfer_flow_gate=0x1d1e,
    zm_block_size=0x39e8, zs_files_sent=0x39ea, zm_transfer_status=0xcffc, aspect_failure_flag=0xd124,
    transfer_file=0xcbaa, transfer_file_dos_time=0xcd76, transfer_file_dos_date=0xcd3a,
    zs_receiver_flags=0x39ec, zs_window_size=0x9030, zr_position=0x9052, zr_file_size=0x905e,
    zr_file_mtime=0xcb64, zs_position=0xcb60, zm_direction=0x9014, transfer_received_bytes=0x8ffa,
    transfer_declared_length=0x9006, zr_init_frame_type=0x39f0, zm_bytes_per_second=0xcdf4,
    transfer_start_time=0xce06, transfer_end_time=0xce30, zm_elapsed_ticks=0xce36, zm_start_position=0xce66,
    zs_attention_string=0x39f2)
G.update(SESSION_GLOBALS)


class Peer:
    """An lrzsz process on pipes, with optional line noise."""

    def __init__(self, argv, cwd, noise_out=(), noise_in=(), log=None):
        self.log = open(log, 'wb') if log else subprocess.DEVNULL
        self.p = subprocess.Popen(argv, cwd=cwd, stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=self.log)
        self.wfd, self.rfd = self.p.stdin.fileno(), self.p.stdout.fileno()
        for fd in (self.wfd, self.rfd):
            fcntl.fcntl(fd, fcntl.F_SETFL, fcntl.fcntl(fd, fcntl.F_GETFL) | os.O_NONBLOCK)
        self.pending = bytearray()
        self.sent = 0              # bytes handed to the peer (before noise)
        self.received = 0          # bytes taken from the peer (before noise)
        self.noise_out = set(noise_out)
        self.noise_in = set(noise_in)
        self.eof = False

    def send(self, data):
        for b in data:
            if self.sent in self.noise_out:
                b ^= 0x20
            self.pending.append(b)
            self.sent += 1

    def pump(self, wait=0.0):
        """Flush what we can; return what the peer has written (waiting up to `wait`)."""
        if self.pending and not self.eof:
            try:
                n = os.write(self.wfd, self.pending)
                del self.pending[:n]
            except BlockingIOError:
                pass
            except BrokenPipeError:
                self.eof = True
                self.pending.clear()
        wfds = [self.wfd] if self.pending and not self.eof else []
        r, _, _ = select.select([self.rfd], wfds, [], wait)
        if not r:
            return b''
        try:
            data = os.read(self.rfd, 65536)
        except BlockingIOError:
            return b''
        out = bytearray()
        for b in data:
            if self.received in self.noise_in:
                b ^= 0x20
            out.append(b)
            self.received += 1
        return bytes(out)

    def finish(self, timeout=20):
        """Flush, close our end and wait for the peer; return its exit status."""
        end = time.time() + timeout
        while self.pending and not self.eof and time.time() < end:
            self.pump(0.05)
        try:
            self.p.stdin.close()
        except BrokenPipeError:
            pass
        while time.time() < end:
            r, _, _ = select.select([self.rfd], [], [], 0.05)
            if r and not os.read(self.rfd, 65536) and self.p.poll() is not None:
                break
            if self.p.poll() is not None:
                break
        try:
            return self.p.wait(max(0.1, end - time.time()))
        except subprocess.TimeoutExpired:
            self.p.kill()
            self.p.wait()
            return None
        finally:
            self.p.stdout.close()
            if self.log is not subprocess.DEVNULL:
                self.log.close()


class Session(Overlay):
    """Overlay 28 plus the send or receive unit, with session fixtures."""

    service_table = SESSION_SERVICES
    poll_wait = 0.02           # seconds of real waiting per idle poll before a tick passes

    def __init__(self, unit, disk):
        self.disk = Path(disk)
        super().__init__(unit, statuses='observe')

    def reset(self):
        self.peer = None
        super().reset()
        self.handles = {}          # FILE pointer -> [file object, host path, fd]
        self.next_file = 0
        self.found = []
        self.jumps = {}
        self.calls = []            # (service, detail) for recorded screen and file events
        self.timestamps = []
        self.free_bytes = 50_000_000
        self.write_limit = None    # bytes the disk accepts before writes fall short
        self.escape_after = None   # transmitted bytes before Escape is pressed
        self.carrier_after = None  # transmitted bytes before carrier drops
        self.opened = []
        self.heard = bytearray()   # everything the peer sent
        self.escape_after_rx = None
        self.carrier_after_rx = None
        self.tick_base = 0         # BIOS day count when the session starts
        self.prompts = []          # answers for dial_edit_number: text, '' (empty Enter) or None (Escape)
        self.screen_name = ''      # what screen_find_filename leaves in the prompt buffer
        self.fail_close = False    # fclose reports an error (after closing)
        self.printed = []          # (format address, arguments) of each ui_printf
        self.tick_reads = []       # what each bios_read_tick_count returned

    # -- peer ------------------------------------------------------------------
    def connect(self, argv, cwd, **kw):
        self.peer = Peer(argv, cwd, **kw)

    def _transmit(self, data):
        self.wire.extend(data)
        if self.peer:
            self.peer.send(data)
        n = len(self.wire)
        if self.escape_after is not None and n >= self.escape_after:
            self.escape_pressed = 1
        if self.carrier_after is not None and n >= self.carrier_after:
            self.carrier = 0

    def _take(self, got):
        """Queue bytes from the peer; scheduled Escape or carrier loss by bytes heard."""
        self.rx.extend(got)
        self.heard.extend(got)
        n = len(self.heard)
        if self.escape_after_rx is not None and n >= self.escape_after_rx:
            self.escape_pressed, self.key, self.escape_after_rx = 1, 0x1b, None
        if self.carrier_after_rx is not None and n >= self.carrier_after_rx:
            self.carrier = 0
        return got

    DAY = 0x1800b0             # BIOS ticks per day: the count returns to 0 at midnight

    @property
    def clock(self):
        return (getattr(self, 'tick_base', 0) + self.ticks) % self.DAY

    def _sync_rx(self):
        if getattr(self, 'peer', None) and (not self.rx or len(self.peer.pending) >= 512):
            self._take(self.peer.pump(0))
        super()._sync_rx()
        self.uc.mem_write(0x46c, struct.pack('<I', self.clock))

    # -- DS strings -------------------------------------------------------------
    def cstr(self, at):
        out = bytearray()
        while (b := self.read(at + len(out), 1)[0]):
            out.append(b)
        return bytes(out)

    def put_str(self, at, text):
        self.write(at, (text.encode() if isinstance(text, str) else text) + b'\x00')

    def host(self, dos):
        """Host path for a DOS path: drive dropped, case-insensitive below the disk root."""
        text = dos.decode('latin-1') if isinstance(dos, bytes) else dos
        if len(text) > 1 and text[1] == ':':
            text = text[2:]
        cur = self.disk
        for part in [x for x in text.replace('\\', '/').split('/') if x]:
            match = None
            if cur.is_dir():
                match = next((c for c in cur.iterdir() if c.name.lower() == part.lower()), None)
            cur = match or cur / part
        return cur

    def _long_arg(self, index):
        return self._arg(index) | self._arg(index + 1) << 16

    def _found(self):
        """Fill the DOS find buffer from the next match; nonzero when one was found."""
        if not self.found:
            return 0
        path = self.found.pop(0)
        st = path.stat()
        t = time.gmtime(st.st_mtime)
        dos_time = t.tm_hour << 11 | t.tm_min << 5 | t.tm_sec // 2
        dos_date = (t.tm_year - 1980) << 9 | t.tm_mon << 5 | t.tm_mday
        self.write(DTA + 0x15, bytes([0x20]) + struct.pack('<HHI', dos_time, dos_date, st.st_size))
        self.write(DTA + 0x1e, path.name.upper().encode()[:12] + b'\x00')
        return 1

    def _sprintf(self, dst, fmt, index):
        out, i = bytearray(), 0
        while i < len(fmt):
            c = fmt[i:i + 1]
            if c != b'%':
                out += c
                i += 1
                continue
            j = i + 1
            long = fmt[j:j + 1] == b'l'
            if long:
                j += 1
            conv = fmt[j:j + 1]
            if long:
                value = self._long_arg(index)
                index += 2
            else:
                value = self._arg(index)
                index += 1
            bits = 32 if long else 16
            if conv in (b'd', b'i') and value >> (bits - 1):
                value -= 1 << bits
            if conv in (b'd', b'i', b'u'):
                out += str(value).encode()
            elif conv == b'o':
                out += ('%o' % value).encode()
            elif conv == b'x':
                out += ('%x' % value).encode()
            elif conv == b's':
                out += self.cstr(value)
            else:
                raise AssertionError('sprintf conversion %r' % conv)
            i = j + 1
        self.put_str(dst, bytes(out))
        return len(out)

    # -- fixtures ---------------------------------------------------------------
    def _service(self, uc, address, size, data):
        name, pops = data
        handler = getattr(self, 'svc_' + name, None)
        if handler is None:
            return super()._service(uc, address, size, data)
        self.services.append(name)
        result = handler()
        if result == 'jumped':
            self._sync_rx()
            return
        if result is not None:
            uc.reg_write(UC_X86_REG_AX, result & 0xffff)
            if result > 0xffff or result < 0:
                uc.reg_write(UC_X86_REG_DX, (result >> 16) & 0xffff)
        ret = self._pop_word()
        uc.reg_write(UC_X86_REG_SP, uc.reg_read(UC_X86_REG_SP) + pops)
        uc.reg_write(UC_X86_REG_IP, ret)
        self._sync_rx()

    def _long(self, value):
        """Return DX:AX for a 32-bit result, even when it fits in 16 bits."""
        self.uc.reg_write(UC_X86_REG_DX, (value >> 16) & 0xffff)
        return value & 0xffff

    # UART
    def svc_uart_transmit_byte(self):
        self._transmit(bytes([self._arg(0) & 0xff]))

    def svc_uart_transmit_string(self):
        self._transmit(self.cstr(self._arg(0)))

    def svc_keyboard_peek(self):
        # Gaps in a scripted receive queue count down first; otherwise wait for the peer.
        if self.rx and not isinstance(self.rx[0], int):
            self.ticks += 1
            self.rx[0] = ('gap', self.rx[0][1] - 1)
            if self.rx[0][1] <= 0:
                self.rx.pop(0)
        elif self.peer and not self.rx:
            if not self._take(self.peer.pump(self.poll_wait)):
                self.ticks += 1
        elif not self.rx:
            self.ticks += 1
        return 1 if self.key is not None else 0

    def svc_uart_set_rts(self):
        self.calls.append(('rts', self._arg(0)))

    def svc_uart_send_break(self):
        self.calls.append(('break', None))

    def svc_uart_transfer_line_mode(self):
        self.calls.append(('line_mode', self._arg(0)))

    # C library
    def svc_crt_strcpy(self):
        dst, src = self._arg(0), self._arg(1)
        self.put_str(dst, self.cstr(src))
        return dst

    def svc_crt_strcat(self):
        dst, src = self._arg(0), self._arg(1)
        self.put_str(dst + len(self.cstr(dst)), self.cstr(src))
        return dst

    def svc_crt_strlen(self):
        return len(self.cstr(self._arg(0)))

    def svc_crt_strchr(self):
        s, c = self._arg(0), self._arg(1) & 0xff
        text = self.cstr(s) + b'\x00'
        i = text.find(bytes([c]))
        return s + i if i >= 0 else 0

    def svc_crt_tolower(self):
        c = self._arg(0)
        return c + 32 if 0x41 <= c <= 0x5a else c

    def svc_crt_sprintf(self):
        return self._sprintf(self._arg(0), self.cstr(self._arg(1)), 2)

    def svc_crt_fopen(self):
        path, mode = self.cstr(self._arg(0)), self.cstr(self._arg(1)).decode()
        host = self.host(path)
        self.opened.append((path.decode('latin-1'), mode))
        try:
            f = open(host, mode)
        except OSError:
            return 0
        ptr = FILES + 16 * self.next_file
        fd = 5 + self.next_file
        self.next_file += 1
        self.write(ptr, bytes(7) + bytes([fd]) + bytes(8))
        self.handles[ptr] = [f, host, fd]
        return ptr

    def _file(self, ptr):
        assert ptr in self.handles, 'unknown FILE %04x' % ptr
        return self.handles[ptr][0]

    def svc_crt_fclose(self):
        # As the C library does, closing a FILE that is no longer open returns EOF.
        ptr = self._arg(0)
        if ptr not in self.handles:
            self.calls.append(('fclose_closed', ptr))
            return 0xffff
        self.handles.pop(ptr)[0].close()
        return 0xffff if self.fail_close else 0

    def svc_crt_fread(self):
        buf, size, n, ptr = (self._arg(i) for i in range(4))
        data = self._file(ptr).read(size * n)
        self.write(buf, data)
        return len(data) // size

    def svc_crt_fwrite(self):
        buf, size, n, ptr = (self._arg(i) for i in range(4))
        data = self.read(buf, size * n)
        if self.write_limit is not None:
            data = data[:max(0, self.write_limit)]
            self.write_limit -= len(data)
        self._file(ptr).write(data)
        return len(data) // size

    def svc_crt_fseek(self):
        ptr, offset, whence = self._arg(0), self._long_arg(1), self._arg(3)
        f = self._file(ptr)
        f.flush()
        try:
            f.seek(offset - (1 << 32) if offset >> 31 else offset, whence)
        except (OSError, ValueError):
            return 0xffff
        return 0

    def svc_crt_getc(self):
        b = self._file(self._arg(0)).read(1)
        return b[0] if b else 0xffff

    def svc_crt_filelength(self):
        fd = self._arg(0)
        entry = next(v for v in self.handles.values() if v[2] == fd)
        entry[0].flush()
        return self._long(os.fstat(entry[0].fileno()).st_size)

    def svc_crt_setjmp(self):
        # The registers the caller sees after the call returns: SP above the return address.
        uc = self.uc
        sp = uc.reg_read(UC_X86_REG_SP)
        self.jumps[self._arg(0)] = dict(sp=sp + 2, ip=struct.unpack('<H', self.uc.mem_read(DSEG * 16 + sp, 2))[0],
                                        bp=uc.reg_read(UC_X86_REG_BP), si=uc.reg_read(UC_X86_REG_SI),
                                        di=uc.reg_read(UC_X86_REG_DI))
        return 0

    def svc_crt_longjmp(self):
        buf, value = self._arg(0), self._arg(1)
        self.calls.append(('longjmp', value))
        if buf not in self.jumps:
            self.aborted = value
            self.uc.emu_stop()
            return 'jumped'
        j = self.jumps[buf]
        uc = self.uc
        for reg, key in ((UC_X86_REG_SP, 'sp'), (UC_X86_REG_BP, 'bp'), (UC_X86_REG_SI, 'si'),
                         (UC_X86_REG_DI, 'di'), (UC_X86_REG_IP, 'ip')):
            uc.reg_write(reg, j[key])
        uc.reg_write(UC_X86_REG_AX, value or 1)
        return 'jumped'

    # DOS and paths
    def svc_path_split_directory(self):
        path = self.cstr(self._arg(0))
        cut = max(path.rfind(b'\\'), path.rfind(b':'))
        self.put_str(DIR_PREFIX, path[:cut + 1])

    def _find(self):
        spec = self.cstr(FIND_SPEC).decode('latin-1')
        cut = max(spec.rfind('\\'), spec.rfind(':'))
        folder, pattern = self.host(spec[:cut + 1]), spec[cut + 1:] or '*.*'
        if pattern == '*.*':
            pattern = '*'
        self.found = sorted(p for p in folder.iterdir() if p.is_file() and fnmatch.fnmatch(p.name.lower(), pattern.lower())) \
            if folder.is_dir() else []

    def svc_dos_find_first(self):
        self._find()
        return self._found()

    def svc_dos_find_next(self):
        return self._found()

    def svc_phone_log_exists(self):
        return int(self.host(self.cstr(self._arg(0))).is_file())

    def svc_metadata_basename(self):
        at = self._arg(0)
        path = self.cstr(at)
        return at + max(path.rfind(b'\\'), path.rfind(b':')) + 1

    def svc_metadata_stat_file(self):
        path = self.host(self.cstr(DIR_PREFIX) + self.cstr(self._arg(0)))
        t = time.gmtime(path.stat().st_mtime)
        self.put('transfer_file_dos_time', t.tm_hour << 11 | t.tm_min << 5 | t.tm_sec // 2)
        self.put('transfer_file_dos_date', (t.tm_year - 1980) << 9 | t.tm_mon << 5 | t.tm_mday)
        return 0

    def svc_transfer_file_exists_in_dir(self):
        name = self.cstr(self._arg(0))
        if b'\\' not in name and b':' not in name:
            name = self.cstr(DOWNLOAD_DIR) + name
        return int(self.host(name).is_file())

    def svc_files_receive_timestamp(self):
        self.timestamps.append((self.cstr(self._arg(0)).decode('latin-1'), self.get(0xcd3a), self.get(0xcd76)))
        return 0

    def svc_path_drive_number(self):
        path = self.cstr(self._arg(0))
        return (path[0] & 0xdf) - 0x40 if len(path) > 1 and path[1:2] == b':' and chr(path[0]).isalpha() else 0

    def svc_dos_disk_free_bytes(self):
        return self._long(self.free_bytes)

    # Screen, windows, sound and time: recorded only.
    def _record(self, name, *detail):
        self.calls.append((name, detail))

    def svc_ui_write_string(self):
        self._record('write', self._arg(2), self._arg(0))

    def svc_ui_printf(self):
        self._record('printf', self._arg(2))
        self.printed.append((self._arg(2), [self._arg(i) for i in range(3, 7)]))

    def svc_ui_put_cell_at(self):
        self._record('cell', self._arg(0), self._arg(2))

    def svc_ui_draw_label_table(self):
        self._record('labels', self._arg(0))

    def svc_ui_status_message(self):
        self._record('status_message', self._arg(0))

    def svc_erase_scroll_up(self):
        self._record('erase')

    def svc_ui_window_save(self):
        self._record('window_save', self._arg(0))
        return self._long(0x00010002)

    def svc_ui_window_restore(self):
        self._record('window_restore', self._arg(0))

    def svc_cursor_shape_show(self):
        self._record('cursor_show')

    def svc_cursor_shape_hide(self):
        self._record('cursor_hide')

    def svc_sound_beep(self):
        self._record('beep')

    def svc_sound_alert_until_key(self):
        self._record('alert')

    def svc_screen_viewport_refresh(self):
        self._record('refresh')

    def svc_aspect_console_wait_second(self):
        self.ticks += 18
        self._record('wait_second')

    def svc_bios_read_tick_count(self):
        self.tick_reads.append(self.clock)
        return self._long(self.clock)

    # File prompt
    def svc_screen_find_filename(self):
        self._record('screen_find_filename')
        if self.screen_name:
            self.put_str(FIND_SPEC, self.screen_name)

    def svc_dial_edit_number(self):
        # Pascal: (prompt, limit, initial text, destination, window, position); the last is pushed first.
        limit, dest = self._arg(1), self._arg(3)
        self._record('edit', limit)
        answer = self.prompts.pop(0)
        if answer is None:
            return 0xffff
        self.put_str(dest, answer[:limit])
        return len(answer[:limit])

    # Resident overlay stubs: run the loaded unit's entry in place of the stub.
    def svc_zm_send_session(self):
        assert self.unit == 'send', 'send stub with %s loaded' % self.unit
        self.uc.reg_write(UC_X86_REG_IP, self.labels['zs_entry'])
        return 'jumped'

    def svc_zm_receive_session(self):
        assert self.unit == 'receive', 'receive stub with %s loaded' % self.unit
        self.uc.reg_write(UC_X86_REG_IP, self.labels['zr_entry'])
        return 'jumped'
