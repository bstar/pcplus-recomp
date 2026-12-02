#!/usr/bin/env python3
"""Exact PCPlus 2.01 ZMODEM framing layer (overlay 28) against two oracles.

Runs the recovered overlay 28 routines from source (standalone/zmodem_native.py)
and checks them against:
- an independent Python model of Forsberg's ZMODEM framing as the original
  implements it, byte for byte;
- the maintained codec (src/transfer/zmodem_wire.c), both ways: the maintained
  decoder must accept everything the original sends, and the original receiver
  must accept everything the maintained encoder sends.

Writes build/zmodem-native/framing.json and checks that the committed
docs/validation/zmodem-native-framing.json still matches it; --record updates
that record. It holds each exercised function's original range and hash, which
is how reconstruction/coverage.py counts them as analysed. No original
executable is read.
"""
import binascii
import ctypes as C
import hashlib
import json
import random
import struct
import subprocess
import sys
import zlib
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from zmodem_native import Overlay, Abort, DS_CONSTANTS, SCRATCH, ROOT, OUT  # noqa: E402
from check_zmodem_wire import Decoder  # noqa: E402

RESULT = ROOT / 'docs/validation/zmodem-native-framing.json'
ZDLE, XON = 0x18, 0x11
ZCRCE, ZCRCG, ZCRCQ, ZCRCW = 0x68, 0x69, 0x6a, 0x6b
ZBIN, ZHEX, ZBIN32 = 0x41, 0x42, 0x43
GOTOR = 0x100
ZCAN = 16
TIMEOUT, ERROR = 0xfffe, 0xffff
# SHA-256 of the original DS bytes, recorded by an analyst read of the original
# (DS file base 0x25950). The re-authored constants must hash the same.
ORIGINAL_DS = {
    'crc16_table': 'ea5f177f22d32b7e80c132b498ee4b92882484f891f43f1897075f28bb3da4d9',
    'zm_crc32_table': '12f3e0576d447eb37b36d82ba0c1c5481b8f0d12fdc70347ce4a076b229d4c86',
    'zm_hex_digits': '9f9f5111f7b27a781f1f1ddde5ebc2dd2b796bfc7365c9c28b548e564176929f',
    'zm_cancel_string': '5c9a338e29e880d4258e7cab835a6befba92b281399ff7eee34442d62503ab39',
}

# --- Independent model of the original's framing ------------------------------
ALWAYS = {0x10, 0x11, 0x13, 0x18, 0x90, 0x91, 0x93}


class Quoter:
    """Forsberg zsendline: escape ZDLE, DLE, XON, XOFF and their high-bit forms
    except ZDLE|0x80, CR after '@', and every control when asked."""

    def __init__(self, controls, last=0):
        self.controls, self.last = controls, last

    def byte(self, v):
        v &= 0xff
        if v & 0x60:
            escape = False
        elif v in ALWAYS:
            escape = True
        elif v in (0x0d, 0x8d):
            escape = self.controls or (self.last & 0x7f) == 0x40
        else:
            escape = bool(self.controls)
        if escape:
            self.last = v ^ 0x40
            return bytes([ZDLE, v ^ 0x40])
        self.last = v
        return bytes([v])

    def run(self, data):
        return b''.join(self.byte(v) for v in data)


def crc16(data):
    return binascii.crc_hqx(bytes(data), 0)


def hex_header(hdr):
    body = hdr + crc16(hdr).to_bytes(2, 'big')
    tail = b'' if hdr[0] in (3, 8) else bytes([XON])
    return b'**\x18B' + body.hex().encode() + b'\r\x8a' + tail


def binary_header(hdr, wide, q):
    if wide:
        crc = (zlib.crc32(hdr) & 0xffffffff).to_bytes(4, 'little')
        return b'*\x18C' + q.run(hdr + crc)
    return b'*\x18A' + q.run(hdr + crc16(hdr).to_bytes(2, 'big'))


def data_packet(data, end, wide, q):
    out = q.run(data) + bytes([ZDLE, end])
    if wide:
        out += q.run((zlib.crc32(data + bytes([end])) & 0xffffffff).to_bytes(4, 'little'))
    else:
        out += q.run(crc16(data + bytes([end])).to_bytes(2, 'big'))
    return out + (bytes([XON]) if end == ZCRCW else b'')


# --- Maintained codec ------------------------------------------------------------
def maintained():
    out = OUT / 'wire.so'
    subprocess.run(['gcc', '-std=c89', '-Wall', '-Wextra', '-Werror', '-Wno-misleading-indentation',
                    '-shared', '-fPIC', str(ROOT / 'src/transfer/zmodem_wire.c'), '-o', str(out)], check=True)
    lib = C.CDLL(str(out))
    lib.zw_init.argtypes = [C.c_void_p, C.c_void_p, C.c_uint, C.c_uint]
    lib.zw_feed.argtypes = [C.c_void_p, C.c_uint]
    lib.zw_data.argtypes = [C.c_void_p]
    lib.zw_header_encode.argtypes = [C.c_uint, C.c_void_p, C.c_uint, C.c_void_p, C.c_uint]
    lib.zw_data_encode.argtypes = [C.c_uint, C.c_void_p, C.c_uint, C.c_uint, C.c_uint, C.c_void_p, C.c_uint]
    return lib


class Maintained:
    def __init__(self):
        self.lib = maintained()

    def header(self, fmt, hdr, controls):
        out = C.create_string_buffer(64)
        n = self.lib.zw_header_encode(fmt, hdr, controls, out, 64)
        assert n
        return out.raw[:n]

    def data(self, fmt, data, end, controls):
        out = C.create_string_buffer(4200)
        n = self.lib.zw_data_encode(fmt, data, len(data), end, controls, out, 4200)
        assert n
        return out.raw[:n]

    def decode(self, wire, fmt=None, data=False, controls=0):
        """Events (index, event) and the decoder after feeding wire."""
        s = Decoder()
        buf = C.create_string_buffer(2048)
        assert self.lib.zw_init(C.byref(s), buf, 2048, controls) == 0
        if data:
            s.format = fmt
            assert self.lib.zw_data(C.byref(s)) == 0
        events = [(i, v) for i, b in enumerate(wire) if (v := self.lib.zw_feed(C.byref(s), b))]
        return events, s, buf.raw[:s.count]


# --- Checks ----------------------------------------------------------------------
class Checks:
    def __init__(self):
        self.count = 0
        self.groups = {}

    def ok(self, group, condition, detail=''):
        assert condition, (group, detail)
        self.count += 1
        self.groups[group] = self.groups.get(group, 0) + 1


def send_side(o, m, ck, rng):
    H = SCRATCH
    # CRC-32 update: one byte at a time against zlib.
    for n in (1, 2, 7, 64, 300):
        data = bytes(rng.randrange(256) for _ in range(n))
        lo, hi = 0xffff, 0xffff
        for v in data:
            lo, hi = o.call('zm_crc32_update', v, hi, lo)
        ck.ok('crc32_update', (hi << 16 | lo) ^ 0xffffffff == zlib.crc32(data) & 0xffffffff, data.hex())
    # Escaping: every byte value, both control settings, after '@' and otherwise.
    for controls in (0, 1):
        for last in (0x00, 0x40, 0xc0, 0x41):
            for v in range(256):
                o.wire.clear()
                o.put('zm_escape_controls', controls)
                o.put('zm_last_sent', last)
                o.call('zm_send_escaped', v)
                q = Quoter(controls, last)
                ck.ok('send_escaped', bytes(o.wire) == q.byte(v), (controls, last, v, o.wire.hex()))
                ck.ok('send_escaped_last', o.get('zm_last_sent') & 0xff == q.last, (controls, last, v))
    # Headers: hex, 16-bit and 32-bit binary, against the model and the maintained decoder.
    samples = [bytes([t]) + bytes(rng.randrange(256) for _ in range(4)) for t in range(20)]
    samples += [bytes([1, 0x40, 0x0d, 0x18, 0x98]), bytes([8, 0xff, 0x8d, 0x11, 0x93]), bytes([3, 0, 0, 0, 0])]
    for hdr in samples:
        for controls in (0, 1):
            o.put('zm_escape_controls', controls)
            o.write(H, hdr[1:])
            o.wire.clear()
            o.call('zm_send_hex_header', hdr[0], H)
            wire = bytes(o.wire)
            ck.ok('send_hex_header', wire == hex_header(hdr), (hdr.hex(), wire.hex()))
            ck.ok('send_hex_header_crc32_off', o.get('zm_tx_crc32') == 0)
            ev, s, _ = m.decode(wire, controls=controls)
            ck.ok('maintained_accepts_hex_header', [e for _, e in ev] == [1] and bytes(s.header) == hdr, wire.hex())
            for wide in (0, 1):
                o.put('zm_tx_frame_mode', wide)
                o.put('zm_last_sent', 0)
                o.write(H, hdr[1:])
                o.wire.clear()
                o.call('zm_send_binary_header', hdr[0], H)
                wire = bytes(o.wire)
                ck.ok('send_binary_header', wire == binary_header(hdr, wide, Quoter(controls)), (wide, hdr.hex(), wire.hex()))
                ck.ok('send_binary_header_sets_width', o.get('zm_tx_crc32') == wide)
                ev, s, _ = m.decode(wire, controls=controls)
                ck.ok('maintained_accepts_binary_header', [e for _, e in ev] == [1] and bytes(s.header) == hdr
                      and s.format == (ZBIN32 if wide else ZBIN), wire.hex())
    # Data subpackets: every ending, both widths, with bytes that need quoting.
    payloads = [b'', b'A', bytes(range(256)), b'@\r@\x8d\x18\x98\xff' * 9,
                bytes(rng.randrange(256) for _ in range(1024)), bytes(rng.randrange(256) for _ in range(129))]
    for data in payloads:
        for wide in (0, 1):
            for end in (ZCRCE, ZCRCG, ZCRCQ, ZCRCW):
                for controls in (0, 1):
                    for last in (0, 0x40):
                        o.put('zm_escape_controls', controls)
                        o.put('zm_tx_crc32', wide)
                        o.put('zm_last_sent', last)
                        o.write(H, data)
                        o.wire.clear()
                        o.call('zm_send_data', H, len(data), end)
                        wire = bytes(o.wire)
                        ck.ok('send_data', wire == data_packet(data, end, wide, Quoter(controls, last)),
                              (len(data), wide, end, controls, last))
                        fmt = ZBIN32 if wide else ZBIN
                        ev, s, got = m.decode(wire, fmt, True, controls)
                        ck.ok('maintained_accepts_data', ev and ev[0][1] == 2 and got == data and s.ending == end,
                              (len(data), wide, end, ev))
    # Local Escape is polled every 128 bytes and aborts through longjmp with status 11;
    # carrier loss, when carrier monitoring is on, aborts with status 15.
    o.write(H, bytes(300))
    for wide in (0, 1):
        o.put('zm_tx_crc32', wide)
        for label, status in (('send_data_escape', 11), ('send_data_carrier', 15)):
            o.statuses.clear()
            o.escape_pressed = int(label == 'send_data_escape')
            o.put('carrier_monitor_enabled', int(label == 'send_data_carrier'))
            o.carrier = int(label != 'send_data_carrier')
            try:
                o.call('zm_send_data', H, 300, ZCRCG)
                ck.ok(label, False)
            except Abort as e:
                ck.ok(label, e.args[0] == 0xffff and o.statuses == [status], (wide, o.statuses))
    o.escape_pressed = 0
    o.put('carrier_monitor_enabled', 0)
    o.carrier = 1
    # Cancel: ten CAN and ten backspaces, then the receive buffer is cleared.
    o.wire.clear()
    o.receive(b'junk')
    o.call('zm_send_cancel')
    ck.ok('send_cancel', bytes(o.wire) == b'\x18' * 10 + b'\x08' * 10 and not o.rx)
    # Position helpers.
    for value in (0, 1, 0x12345678, 0xffffffff, 0x80000000):
        o.call('zm_store_position', value >> 16, value & 0xffff)
        ck.ok('store_position', o.read(0xcd2e, 4) == value.to_bytes(4, 'little'), hex(value))
        o.write(H, value.to_bytes(4, 'little'))
        lo, hi = o.call('zm_header_position', H)
        ck.ok('header_position', hi << 16 | lo == value, hex(value))


def fresh(o):
    o.rx.clear()
    o.statuses.clear()
    o.put('transfer_error_count', 0)
    o.put('zm_header_seen', 0)


def receive_side(o, m, ck, rng):
    H = SCRATCH
    B = SCRATCH + 0x20
    o.put('zm_rx_timeout', 4)
    samples = [bytes([t]) + bytes(rng.randrange(256) for _ in range(4)) for t in range(20)]
    samples += [bytes([1, 0x40, 0x0d, 0x18, 0x98]), bytes([8, 0xff, 0x8d, 0x11, 0x93])]
    for hdr in samples:
        position = int.from_bytes(hdr[1:], 'little')
        for controls in (0, 1):
            o.put('zm_escape_controls', controls)
            sources = [('model-hex', ZHEX, hex_header(hdr)),
                       ('model-bin', ZBIN, binary_header(hdr, 0, Quoter(controls))),
                       ('model-bin32', ZBIN32, binary_header(hdr, 1, Quoter(controls))),
                       ('maintained-hex', ZHEX, m.header(ZHEX, hdr, controls)),
                       ('maintained-bin', ZBIN, m.header(ZBIN, hdr, controls)),
                       ('maintained-bin32', ZBIN32, m.header(ZBIN32, hdr, controls))]
            for label, fmt, wire in sources:
                fresh(o)
                o.write(H, b'\xa5' * 4)
                o.receive(b'rz\r**' if label.endswith('hex') else b'\x00\x7f', wire)
                ax, _ = o.call('zm_get_header', H)
                group = 'original_accepts_' + label.split('-')[0]
                ck.ok(group, ax == hdr[0] and o.read(H, 4) == hdr[1:] and o.get('zm_rx_frame_type') == fmt
                      and o.get('zm_rx_header_position', 4) == position and o.get('zm_header_seen') == 1
                      and o.get('zm_rx_crc32') == (ZBIN32 if fmt == ZBIN32 else 0), (label, hdr.hex(), ax))
                ck.ok('header_consumes_frame', all(not isinstance(x, int) or x == XON for x in o.rx), (label, o.rx))
    # A damaged CRC is rejected: error count, status 6, result ERROR.
    o.put('zm_escape_controls', 0)
    for label, wire in (('hex', bytearray(hex_header(bytes([4, 1, 2, 3, 4])))),
                        ('bin', bytearray(binary_header(bytes([4, 1, 2, 3, 4]), 0, Quoter(0)))),
                        ('bin32', bytearray(binary_header(bytes([4, 1, 2, 3, 4]), 1, Quoter(0))))):
        if label == 'hex':
            wire[-4] = ord('0') if wire[-4] != ord('0') else ord('1')   # last CRC digit
        else:
            wire[4] ^= 1   # first position byte: 0x01 becomes 0x00
        fresh(o)
        o.receive(bytes(wire))
        ax, _ = o.call('zm_get_header', H)
        ck.ok('header_bad_crc', ax == ERROR and o.statuses == [6] and o.get('transfer_error_count') == 1, (label, ax))
    # Silence: TIMEOUT once the receive timeout of 2*n+1 BIOS ticks expires.
    fresh(o)
    o.ticks = 0
    ax, _ = o.call('zm_get_header', H)
    ck.ok('header_timeout', ax == TIMEOUT and o.ticks == 2 * 4 + 1 and not o.statuses, (ax, o.ticks, o.statuses))
    fresh(o)
    o.receive(('gap', 3), hex_header(bytes([0, 0, 0, 0, 0])))
    ax, _ = o.call('zm_get_header', H)
    ck.ok('header_after_short_gap', ax == 0)
    # Five CAN in a row is a remote cancel.
    fresh(o)
    o.receive(b'\x18' * 5)
    ax, _ = o.call('zm_get_header', H)
    ck.ok('header_cancel', ax == ZCAN, ax)
    # Escape at the keyboard while waiting aborts through longjmp with status 11.
    fresh(o)
    o.key = 0x1b
    try:
        o.call('zm_get_header', H)
        ck.ok('header_escape', False)
    except Abort:
        ck.ok('header_escape', o.statuses == [11], o.statuses)
    o.key = None
    # Carrier loss while waiting, when the receive carrier check is on: status 15.
    fresh(o)
    o.put('zm_carrier_check_enabled', 1)
    o.carrier = 0
    try:
        o.call('zm_get_header', H)
        ck.ok('header_carrier', False)
    except Abort:
        ck.ok('header_carrier', o.statuses == [15], o.statuses)
    o.put('zm_carrier_check_enabled', 0)
    o.carrier = 1
    # Data subpackets from both encoders, every ending, both widths.
    payloads = [b'', b'A', bytes(range(256)), b'@\r@\x8d\x18\x98\xff' * 9,
                bytes(rng.randrange(256) for _ in range(1024))]
    for data in payloads:
        for wide in (0, 1):
            fmt = ZBIN32 if wide else ZBIN
            for end in (ZCRCE, ZCRCG, ZCRCQ, ZCRCW):
                for controls in (0, 1):
                    o.put('zm_escape_controls', controls)
                    for label, wire in (('model', data_packet(data, end, wide, Quoter(controls, 0x40))),
                                        ('maintained', m.data(fmt, data, end, controls))):
                        fresh(o)
                        o.put('zm_rx_frame_type', fmt)
                        o.write(B, b'\xa5' * (len(data) + 1))
                        o.receive(wire)
                        ax, _ = o.call('zm_recv_data', B, 1024)
                        ck.ok('original_accepts_data_' + label, ax == GOTOR | end and o.read(B, len(data)) == data
                              and o.get('zr_payload_count') == len(data) and o.read(B + len(data), 1) == b'\xa5',
                              (label, len(data), wide, end, controls, hex(ax)))
    # Damaged data CRC, overlong data and remote cancel inside data.
    o.put('zm_escape_controls', 0)
    for wide in (0, 1):
        fmt = ZBIN32 if wide else ZBIN
        wire = bytearray(data_packet(b'hello', ZCRCW, wide, Quoter(0)))
        wire[-2] ^= 1
        fresh(o)
        o.put('zm_rx_frame_type', fmt)
        o.receive(bytes(wire))
        ax, _ = o.call('zm_recv_data', B, 1024)
        ck.ok('data_bad_crc', ax == ERROR and o.statuses == [6] and o.get('transfer_error_count') == 1, (wide, hex(ax)))
        fresh(o)
        o.put('zm_rx_frame_type', fmt)
        o.receive(data_packet(b'x' * 40, ZCRCW, wide, Quoter(0)))
        ax, _ = o.call('zm_recv_data', B, 32)
        ck.ok('data_overlong', ax == ERROR and o.statuses == [6] and o.get('transfer_error_count') == 1, (wide, hex(ax)))
        fresh(o)
        o.put('zm_rx_frame_type', fmt)
        o.receive(b'abc' + b'\x18' * 5)
        ax, _ = o.call('zm_recv_data', B, 1024)
        ck.ok('data_cancel', ax == ZCAN and o.statuses == [21], (wide, hex(ax), o.statuses))
        fresh(o)
        o.put('zm_rx_frame_type', fmt)
        o.receive(b'abc')
        ax, _ = o.call('zm_recv_data', B, 1024)
        ck.ok('data_timeout', ax == TIMEOUT and o.statuses == [1] and o.get('transfer_error_count') == 1,
              (wide, hex(ax), o.statuses))
    # Received flow control is ignored outside escapes.
    fresh(o)
    o.put('zm_rx_frame_type', ZBIN)
    o.put('zm_escape_controls', 0)
    wire = data_packet(b'flow', ZCRCE, 0, Quoter(0))
    o.receive(wire[:2] + b'\x11\x13\x91\x93' + wire[2:])
    ax, _ = o.call('zm_recv_data', B, 1024)
    ck.ok('data_ignores_flow_control', ax == GOTOR | ZCRCE and o.read(B, 4) == b'flow', hex(ax))


def provenance(o):
    """Original range and hash of every exercised function (from exact source)."""
    unit = next(u for u in json.loads((ROOT / 'reconstruction/zmodem/provenance.json').read_text())['units']
                if u['overlay'] == 28)
    rows = []
    for name in sorted(TESTED, key=lambda n: o.labels[n]):
        start, end = o.extent(name)
        raw = o.raw[start - o.org:end - o.org]
        ran = len([a for a in o.executed if start <= a < end])
        total = len(INSTRUCTIONS[name]) if name in INSTRUCTIONS else None
        rows.append(dict(name=name, overlay=28, address='0x%04x' % start, file_offset=unit['file_offset'] + start - o.org,
                         bytes=len(raw), sha256=hashlib.sha256(raw).hexdigest(), executed_instructions=ran,
                         instructions=total))
    return rows


def instructions(o):
    """Instruction addresses per function, from the source's L_xxxx labels."""
    import re
    text = (ROOT / 'reconstruction/zmodem/common.asm').read_text()
    out, current = {}, None
    for line in text.splitlines():
        m = re.match(r'^([a-z]\w*):\s*$', line)
        if m:
            current = m[1]
            out[current] = [o.labels[current]]
            continue
        m = re.match(r'^L_([0-9a-f]{4}): (?!db )', line)
        if m and current:
            out[current].append(int(m[1], 16))
    return out


INSTRUCTIONS = {}
TESTED = ['zm_send_cancel', 'zm_crc32_update', 'zm_send_binary_header', 'zm_send_binary32_header',
          'zm_send_hex_header', 'zm_send_data', 'zm_send_data32', 'zm_recv_data', 'zm_recv_data32',
          'zm_get_header', 'zm_recv_binary_header', 'zm_recv_binary32_header', 'zm_recv_hex_header',
          'zm_send_hex_byte', 'zm_send_escaped', 'zm_get_hex_byte', 'zm_get_hex_byte_body',
          'zm_get_escaped', 'zm_get_header_byte', 'zm_store_position', 'zm_header_position',
          'zm_read_byte', 'zm_check_carrier', 'zm_timed_receive']


def main():
    for name, (_, raw) in DS_CONSTANTS.items():
        if name in ORIGINAL_DS:
            assert hashlib.sha256(raw).hexdigest() == ORIGINAL_DS[name], name
    o = Overlay('common')
    m = Maintained()
    ck = Checks()
    rng = random.Random(0x2801)
    send_side(o, m, ck, rng)
    receive_side(o, m, ck, rng)
    INSTRUCTIONS.update(instructions(o))
    used = set(o.services)
    sources = ['reconstruction/zmodem/common.asm', 'reconstruction/transfer_blocks/crc_update.asm',
               'reconstruction/transfer_blocks/crc_finish.asm', 'src/aspect/long_arithmetic.asm',
               'reconstruction/gaps/resident.asm', 'src/transfer/zmodem_wire.c',
               'standalone/zmodem_native.py', 'standalone/check_zmodem_native_framing.py']
    result = dict(
        check='zmodem-native-framing',
        checks=ck.count,
        groups=ck.groups,
        fixtures=sorted(used),
        ds_constants={k: dict(address='0x%04x' % DS_CONSTANTS[k][0], bytes=len(DS_CONSTANTS[k][1]), original_sha256=v)
                      for k, v in ORIGINAL_DS.items()},
        functions=provenance(o),
        sources={s: hashlib.sha256((ROOT / s).read_bytes()).hexdigest() for s in sources},
        findings=[
            'Escaping follows Forsberg zsendline: ZDLE, DLE, XON, XOFF and DLE|0x80, XON|0x80, XOFF|0x80 always; '
            'CR and CR|0x80 after @; every control character when escape-controls is set. ZDLE|0x80 (0x98) and 0xFF '
            'are sent unquoted. The maintained codec also quotes 0x98 and sends 0xFF as ZRUB1; the original decodes both.',
            'Hex headers end CR, LF|0x80 (0x8A), then XON except after ZACK and ZFIN. The maintained codec sends a plain LF.',
            'The receiver drops raw XON/XOFF (either parity) outside escapes, and every raw control character when '
            'escape-controls is set.',
            'Header CRC errors and data CRC errors count in transfer_error_count and show status 6; a data timeout shows '
            'status 1; five CAN return ZCAN, with status 21 inside data.',
            'Local Escape (polled every 128 data bytes while sending, and by every receive wait) and carrier loss abort '
            'through longjmp to the session with status 11 or 15.',
        ],
        scope='Overlay 28 framing layer only, from exact source with declared UART, keyboard, BIOS tick and status '
              'fixtures. Not covered here: the transfer entry, progress and window code in overlay 28, the send and '
              'receive state machines (overlays 29 and 30), file I/O, a real UART or a remote peer.',
    )
    text = json.dumps(result, indent=1) + '\n'
    (OUT / 'framing.json').write_text(text)
    if '--record' in sys.argv:
        RESULT.write_text(text)
    else:
        committed = json.loads(RESULT.read_text()) if RESULT.exists() else {}
        stale = [k for k in ('checks', 'groups', 'functions', 'sources', 'ds_constants') if committed.get(k) != result[k]]
        assert not stale, 'docs/validation/zmodem-native-framing.json is stale (%s); rerun with --record' % ', '.join(stale)
    print('zmodem native framing: %d checks, %d functions recorded' % (ck.count, len(result['functions'])))
    for group, n in sorted(ck.groups.items()):
        print('  %-36s %d' % (group, n))


if __name__ == '__main__':
    main()
