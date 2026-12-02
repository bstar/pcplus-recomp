"""Run the recovered PCPlus 2.01 ZMODEM overlays on a CPU emulator.

Source only: every executed byte is assembled from committed exact sources,
placed at its original address in one flat code segment.
- the lifted overlay (reconstruction/zmodem/<unit>.asm, ORG = its load address);
- the recovered resident CRC16 helpers (reconstruction/transfer_blocks);
- the long shift helpers (src/aspect/long_arithmetic.asm, flat units);
- every resident gap section (reconstruction/gaps/resident.asm at its vstart).

Resident services that touch hardware or the screen are declared fixtures:
Unicorn hooks at their original addresses that act and then return with the
original's stack convention. The fixtures are:
- UART transmit appends to `wire`;
- UART receive pops the scripted `rx`;
- the keyboard reports the scripted key, if any, and each poll advances the
  BIOS tick, so timeouts run the original timing loop;
- the status line records codes;
- `crt_longjmp` ends the call as an abort.
Any other address outside the loaded code is filled with INT3 and fails the run.

DS data the overlay reads are re-authored protocol constants: the CCITT and
CRC-32 tables, the hex digit string, the cancel string and the baud table.
Their SHA-256 values against the original are recorded in
docs/validation/zmodem-native-framing.json; nothing here reads the original.
"""
import re
import struct
import subprocess
from pathlib import Path

from unicorn import Uc, UC_ARCH_X86, UC_MODE_16, UC_HOOK_CODE, UC_HOOK_INTR
from unicorn.x86_const import (UC_X86_REG_AX, UC_X86_REG_DX, UC_X86_REG_CS,
    UC_X86_REG_DS, UC_X86_REG_ES, UC_X86_REG_SS, UC_X86_REG_SP, UC_X86_REG_IP,
    UC_X86_REG_BP, UC_X86_REG_EFLAGS)

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / 'build/zmodem-native'
INCLUDES = ['-I', str(ROOT / 'reconstruction/uart') + '/', '-I', str(ROOT / 'reconstruction') + '/']
CS, DSEG = 0x1000, 0x3000
RETURN = 0xfff0          # near return sentinel, outside every loaded range
STACK = 0xfffe
BIOS_TICK = 0x46c


def nasm(src, out, *defines, symbols=False):
    """Assemble one flat unit; return its bytes and, optionally, label addresses."""
    out.parent.mkdir(parents=True, exist_ok=True)
    source = Path(src)
    if symbols:
        wrapper = out.with_suffix('.wrap.asm')
        wrapper.write_text('[map symbols %s]\n%%include "%s"\n' % (out.with_suffix('.map'), source))
        source = wrapper
    subprocess.run(['nasm', '-fbin', *INCLUDES, *defines, str(source), '-o', str(out)], check=True)
    labels = {}
    if symbols:
        for line in out.with_suffix('.map').read_text().splitlines():
            m = re.match(r'^([0-9A-F]+)\s+([0-9A-F]+)\s+(\S+)$', line.strip())
            if m and not m[3].startswith(('L_', '..')) and '.' not in m[3]:
                labels[m[3]] = int(m[1], 16)
    return out.read_bytes(), labels


def gap_sections():
    """(address, bytes) for every resident gap section."""
    src = ROOT / 'reconstruction/gaps/resident.asm'
    raw, _ = nasm(src, OUT / 'resident-gaps.bin')
    secs = [(int(m[1]), int(m[2], 16)) for m in
            re.finditer(r'^SECTION \S+ start=(\d+) vstart=0x([0-9a-f]+)', src.read_text(), re.M)]
    out = []
    for i, (start, at) in enumerate(secs):
        end = secs[i + 1][0] if i + 1 < len(secs) else len(raw)
        out.append((at, raw[start:end]))
    return out


def crc16_table():
    t = []
    for i in range(256):
        c = i << 8
        for _ in range(8):
            c = ((c << 1) ^ 0x1021) & 0xffff if c & 0x8000 else (c << 1) & 0xffff
        t.append(c)
    return struct.pack('<256H', *t)


def crc32_table():
    t = []
    for i in range(256):
        c = i
        for _ in range(8):
            c = (c >> 1) ^ 0xedb88320 if c & 1 else c >> 1
        t.append(c)
    return struct.pack('<256I', *t)


# Re-authored DS constants: (address, bytes).
DS_CONSTANTS = {
    'crc16_table': (0x39fc, crc16_table()),
    'zm_crc32_table': (0x3bfc, crc32_table()),
    'zm_hex_digits': (0x79ec, b'0123456789abcdef'),
    'zm_cancel_string': (0x79d6, b'\x18' * 10 + b'\x08' * 10 + b'\x00\x00'),
    'baud_rate_table': (0x3270, struct.pack('<9I', 300, 1200, 2400, 4800, 9600, 19200, 38400, 57600, 115200)),
}

# DS globals the framing layer reads or writes (reconstruction/names/names.json).
G = dict(config_baud_index=0x1b86, carrier_monitor_enabled=0x206c, zm_header_seen=0x39e6,
         zm_rx_timeout=0x39ee, uart_rx_count=0x8e20, zm_tx_frame_mode=0x8fea, zm_tx_crc32=0x8ff2,
         zm_rx_crc32=0x9000, zm_last_sent=0x9002, zm_carrier_check_enabled=0x902a,
         zm_rx_header_position=0xcb58, zm_tx_header=0xcd2e, transfer_error_count=0xcd8a,
         zm_escape_controls=0xd006, zm_rx_frame_type=0xd112, zm_rx_header_type=0xd118,
         zr_payload_count=0xd11a)
SCRATCH = 0xe800          # free DS area for arguments and buffers in tests

# Resident services: address -> (name, bytes the callee pops after the return address).
SERVICES = {
    0xab0b: ('uart_transmit_byte', 2), 0xabac: ('uart_transmit_string', 2),
    0xaa65: ('uart_receive_byte', 0), 0xaa5c: ('uart_carrier_detect', 0),
    0xabca: ('uart_clear_receive_buffer', 0), 0x3f4b: ('keyboard_escape_pressed', 0),
    0x651a: ('keyboard_peek', 0), 0x64fe: ('keyboard_read', 0),
    0x9065: ('crt_longjmp', None),
}


class Abort(Exception):
    pass


class Overlay:
    """One overlay unit loaded with its resident dependencies."""

    def __init__(self, unit='common', statuses=True):
        self.unit = unit
        self.executed = set()   # overlay instruction addresses run so far, across resets
        OUT.mkdir(parents=True, exist_ok=True)
        code = bytearray(b'\xcc' * 0x10000)
        for at, raw in gap_sections():
            code[at:at + len(raw)] = raw
        for name, at in (('crc_update', 0x5c42), ('crc_finish', 0x5c5c)):
            raw, _ = nasm(ROOT / 'reconstruction/transfer_blocks' / (name + '.asm'), OUT / (name + '.bin'))
            code[at:at + len(raw)] = raw
        for unit_no, at in ((3, 0x9ab4), (10, 0x9d1c)):
            raw, _ = nasm(ROOT / 'src/aspect/long_arithmetic.asm', OUT / ('long%d.bin' % unit_no),
                          '-DASPECT_LONG_FLAT', '-DASPECT_LONG_UNIT=%d' % unit_no)
            code[at:at + len(raw)] = raw
        raw, self.labels = nasm(ROOT / 'reconstruction/zmodem' / (unit + '.asm'), OUT / (unit + '.bin'), symbols=True)
        assert self.labels and raw, unit
        org = int(re.search(r'^ORG (0x[0-9a-f]+)', (ROOT / 'reconstruction/zmodem' / (unit + '.asm')).read_text(), re.M)[1], 16)
        code[org:org + len(raw)] = raw
        self.org, self.raw = org, raw
        self.code = bytes(code)
        self.hooked_status = statuses
        self.reset()

    def extent(self, name):
        """(start, end) of a function: up to the next function label."""
        start = self.labels[name]
        later = [a for a in self.labels.values() if a > start]
        return start, min(later) if later else self.org + len(self.raw)

    def reset(self):
        uc = self.uc = Uc(UC_ARCH_X86, UC_MODE_16)
        uc.mem_map(0, 0x100000)
        uc.mem_write(CS * 16, self.code)
        for at, raw in DS_CONSTANTS.values():
            uc.mem_write(DSEG * 16 + at, raw)
        self.wire = bytearray()
        self.rx = []
        self.statuses = []
        self.aborted = None
        self.escape_pressed = 0
        self.carrier = 1
        self.key = None
        self.ticks = 0
        self.services = []
        hooks = dict(SERVICES)
        if self.hooked_status and 'zm_show_status' in self.labels:
            hooks[self.labels['zm_show_status']] = ('zm_show_status', 2)
        for at, (name, pops) in hooks.items():
            uc.hook_add(UC_HOOK_CODE, self._service, (name, pops), CS * 16 + at, CS * 16 + at)
        uc.hook_add(UC_HOOK_INTR, self._trap)
        uc.hook_add(UC_HOOK_CODE, self._trace, None, CS * 16 + self.org, CS * 16 + self.org + len(self.raw) - 1)
        self.put('zm_rx_timeout', 100)
        self.put('config_baud_index', 2)
        self._sync_rx()

    # -- memory helpers --------------------------------------------------
    def put(self, name, value, size=2):
        at = G[name] if isinstance(name, str) else name
        self.uc.mem_write(DSEG * 16 + at, (value & ((1 << 8 * size) - 1)).to_bytes(size, 'little'))

    def get(self, name, size=2):
        at = G[name] if isinstance(name, str) else name
        return int.from_bytes(self.uc.mem_read(DSEG * 16 + at, size), 'little')

    def write(self, at, raw):
        self.uc.mem_write(DSEG * 16 + at, bytes(raw))

    def read(self, at, n):
        return bytes(self.uc.mem_read(DSEG * 16 + at, n))

    # -- fixtures ----------------------------------------------------------
    def _sync_rx(self):
        self.put('uart_rx_count', 1 if self.rx and isinstance(self.rx[0], int) else 0)
        self.uc.mem_write(BIOS_TICK, struct.pack('<H', self.ticks & 0xffff))

    def _pop_word(self):
        sp = self.uc.reg_read(UC_X86_REG_SP)
        value = struct.unpack('<H', self.uc.mem_read(DSEG * 16 + sp, 2))[0]
        self.uc.reg_write(UC_X86_REG_SP, sp + 2)
        return value

    def _arg(self, index):
        sp = self.uc.reg_read(UC_X86_REG_SP)
        return struct.unpack('<H', self.uc.mem_read(DSEG * 16 + sp + 2 + 2 * index, 2))[0]

    def _service(self, uc, address, size, data):
        name, pops = data
        self.services.append(name)
        ax = None
        if name == 'uart_transmit_byte':
            self.wire.append(self._arg(0) & 0xff)
        elif name == 'uart_transmit_string':
            at = self._arg(0)
            while (b := self.read(at, 1)[0]):
                self.wire.append(b)
                at += 1
        elif name == 'uart_receive_byte':
            assert self.rx and isinstance(self.rx[0], int), 'receive with nothing queued'
            ax = self.rx.pop(0)
        elif name == 'uart_carrier_detect':
            ax = self.carrier
        elif name == 'uart_clear_receive_buffer':
            while self.rx and isinstance(self.rx[0], int):
                self.rx.pop(0)
        elif name == 'keyboard_escape_pressed':
            ax = self.escape_pressed
        elif name == 'keyboard_peek':
            # Time passes only while the receiver waits: one BIOS tick per poll.
            self.ticks += 1
            if self.rx and not isinstance(self.rx[0], int):
                self.rx[0] = ('gap', self.rx[0][1] - 1)
                if self.rx[0][1] <= 0:
                    self.rx.pop(0)
            ax = 1 if self.key is not None else 0
        elif name == 'keyboard_read':
            ax, self.key = self.key or 0, None
        elif name == 'zm_show_status':
            self.statuses.append(self._arg(0))
        elif name == 'crt_longjmp':
            self.aborted = self._arg(1)
            uc.emu_stop()
            return
        if ax is not None:
            uc.reg_write(UC_X86_REG_AX, ax & 0xffff)
        ret = self._pop_word()
        uc.reg_write(UC_X86_REG_SP, uc.reg_read(UC_X86_REG_SP) + pops)
        uc.reg_write(UC_X86_REG_IP, ret)
        self._sync_rx()

    def _trace(self, uc, address, size, data):
        self.executed.add(address - CS * 16)

    def _trap(self, uc, number, data):
        ip = uc.reg_read(UC_X86_REG_IP)
        uc.emu_stop()
        self.trap = (number, ip - 1)

    # -- calls -------------------------------------------------------------
    def call(self, name, *args, limit=20_000_000):
        """Call a near pascal routine (callee pops): args are pushed in the order given."""
        uc = self.uc
        self.trap = None
        self.aborted = None
        sp = STACK
        for value in args:
            sp -= 2
            uc.mem_write(DSEG * 16 + sp, struct.pack('<H', value & 0xffff))
        sp -= 2
        uc.mem_write(DSEG * 16 + sp, struct.pack('<H', RETURN))
        for reg, value in ((UC_X86_REG_CS, CS), (UC_X86_REG_DS, DSEG), (UC_X86_REG_ES, DSEG),
                           (UC_X86_REG_SS, DSEG), (UC_X86_REG_SP, sp), (UC_X86_REG_BP, 0)):
            uc.reg_write(reg, value)
        uc.reg_write(UC_X86_REG_EFLAGS, 0x0202)
        self._sync_rx()
        uc.emu_start(CS * 16 + self.labels[name], CS * 16 + RETURN, count=limit)
        if self.trap:
            raise AssertionError('%s: unexpected INT%d at %04x' % (name, *self.trap))
        if self.aborted is not None:
            raise Abort(self.aborted)
        ip = uc.reg_read(UC_X86_REG_IP)
        assert ip == RETURN, '%s: stopped at %04x (instruction limit)' % (name, ip)
        return uc.reg_read(UC_X86_REG_AX), uc.reg_read(UC_X86_REG_DX)

    def receive(self, *items):
        """Queue received bytes; a ('gap', n) item is n BIOS ticks of silence."""
        for item in items:
            if isinstance(item, (bytes, bytearray)):
                self.rx.extend(item)
            elif isinstance(item, int):
                self.rx.append(item)
            else:
                self.rx.append(tuple(item))
        self._sync_rx()

