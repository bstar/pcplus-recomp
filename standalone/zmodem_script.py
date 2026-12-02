"""A scripted ZMODEM peer for the native session harness.

ScriptPeer stands where an lrzsz process would (standalone/zmodem_session.py
Peer): the overlay's transmitted bytes are decoded into frames and handed to a
Python generator, and what the generator yields is what the overlay receives.
That lets a check drive the original sender and receiver through behaviour
lrzsz never produces: ZCRC requests, ZCHALLENGE, stale or missing ZACKs,
repeated ZRPOS, wrong ZDATA and ZEOF offsets, odd subpacket lengths, ZSINIT
attention strings, ZFREECNT, ZCOMMAND and so on.

The decoder and encoders follow Forsberg's specification (zmodem.txt) and
share no code with the overlay or the maintained codec.

Script protocol: the generator receives the ScriptPeer and yields what to send
next: bytes, ('gap', n) for n polls of silence (each one BIOS tick),
('mark', name) to note how many bytes the overlay had sent when delivery
reaches that point, ('end', bytes) to send a last reply and finish, a list of
those, or None to send nothing. The value of each yield is the next decoded
event from the overlay:

    ('hdr', kind, type, p)   kind 'hex', 'bin16' or 'bin32'; p the four
                             position/flag bytes as sent (ZP0..ZP3)
    ('data', payload, end)   a data subpacket with a good CRC; end is the
                             ZCRCE/G/Q/W character
    ('bad', what)            a header or subpacket whose CRC is wrong
    ('cancel',)              five or more CAN in a row

Bytes outside frames (attention strings, 'OO', padding) collect in .raw.
"""
import binascii
import zlib

ZPAD, ZDLE, XON, XOFF = 0x2a, 0x18, 0x11, 0x13
ZCRCE, ZCRCG, ZCRCQ, ZCRCW = 0x68, 0x69, 0x6a, 0x6b
(ZRQINIT, ZRINIT, ZSINIT, ZACK, ZFILE, ZSKIP, ZNAK, ZABORT, ZFIN, ZRPOS, ZDATA, ZEOF,
 ZFERR, ZCRC, ZCHALLENGE, ZCOMPL, ZCAN, ZFREECNT, ZCOMMAND) = range(19)
CANFDX, CANOVIO, CANBRK, CANFC32, ESCCTL = 0x01, 0x02, 0x04, 0x20, 0x40
DATA_FOLLOWS = {ZSINIT, ZFILE, ZDATA, ZCOMMAND}


def crc16(data):
    return binascii.crc_hqx(bytes(data), 0)


def crc32(data):
    return zlib.crc32(bytes(data)) & 0xffffffff


def pos4(n):
    return (n & 0xffffffff).to_bytes(4, 'little')


def flags4(f0=0, f1=0, f2=0, f3=0):
    """ZF0..ZF3 travel in ZP3..ZP0."""
    return bytes([f3, f2, f1, f0])


def value(p):
    return int.from_bytes(bytes(p), 'little')


class Quoter:
    """ZDLE encoding as a conforming sender does it (zsendline)."""

    def __init__(self, controls=False):
        self.controls, self.last = controls, 0

    def run(self, data):
        out = bytearray()
        for v in data:
            if v in (ZDLE, 0x10, XON, XOFF, 0x90, 0x91, 0x93) or (v in (0x0d, 0x8d) and (self.last & 0x7f) == 0x40) \
                    or (self.controls and not v & 0x60):
                out += bytes([ZDLE, v ^ 0x40])
                self.last = v ^ 0x40
            else:
                out.append(v)
                self.last = v
        return bytes(out)


def hexh(kind, p=b'\0\0\0\0'):
    body = bytes([kind]) + bytes(p)
    tail = b'' if kind in (ZACK, ZFIN) else bytes([XON])
    return b'**\x18B' + (body + crc16(body).to_bytes(2, 'big')).hex().encode() + b'\r\n' + tail


def binh(kind, p=b'\0\0\0\0', wide=True, q=None):
    q = q or Quoter()
    body = bytes([kind]) + bytes(p)
    if wide:
        return b'*\x18C' + q.run(body + crc32(body).to_bytes(4, 'little'))
    return b'*\x18A' + q.run(body + crc16(body).to_bytes(2, 'big'))


def subpacket(data, end, wide=True, q=None, corrupt=False):
    q = q or Quoter()
    crc = crc32(data + bytes([end])).to_bytes(4, 'little') if wide else crc16(data + bytes([end])).to_bytes(2, 'big')
    if corrupt:
        crc = bytes([crc[0] ^ 0x55]) + crc[1:]
    return q.run(data) + bytes([ZDLE, end]) + q.run(crc) + (bytes([XON]) if end == ZCRCW else b'')


class Decoder:
    """Incremental decoder for what the overlay transmits."""

    def __init__(self):
        self.buf = bytearray()
        self.data = None          # None while hunting; otherwise the CRC width of the data that follows
        self.raw = bytearray()
        self.trail = 0

    def feed(self, data):
        self.buf += data
        events = []
        while True:
            ev = self._step()
            if ev is None:
                return events
            if ev != 'skip':
                events.append(ev)

    def _unquote(self, i):
        b = self.buf
        while i < len(b) and b[i] in (XON, XOFF, 0x91, 0x93):
            i += 1                     # flow control is never data (zdlread drops it)
        if i >= len(b):
            return None
        if b[i] != ZDLE:
            return b[i], i + 1
        if i + 1 >= len(b):
            return None
        c = b[i + 1]
        if ZCRCE <= c <= ZCRCW:
            return ('end', c), i + 2
        if c == 0x6c:
            return 0x7f, i + 2
        if c == 0x6d:
            return 0xff, i + 2
        return c ^ 0x40, i + 2

    def _take(self, i, n):
        out = bytearray()
        while len(out) < n:
            r = self._unquote(i)
            if r is None:
                return None
            v, i = r
            if isinstance(v, tuple):
                return ('broken', i)
            out.append(v)
        return bytes(out), i

    def _keep_raw(self, chunk):
        self.raw += bytes(c for c in chunk if c not in (ZPAD, 0x0d, 0x0a, 0x8a, XON))

    def _step(self):
        b = self.buf
        if not b:
            return None
        if self.data is not None:
            return self._data()
        k, c = b.find(b'*\x18'), b.find(b'\x18' * 5)
        if c >= 0 and (k < 0 or c < k):
            self._keep_raw(b[:c])
            n = c
            while n < len(b) and b[n] == ZDLE:
                n += 1
            del b[:n]
            return ('cancel',)
        if k < 0:
            keep = 0
            while keep < min(len(b), 4) and b[-1 - keep] in (ZPAD, ZDLE):
                keep += 1
            self._keep_raw(b[:len(b) - keep])
            del b[:len(b) - keep]
            return None
        if len(b) < k + 3:
            return None
        self._keep_raw(b[:k])
        fmt, start = b[k + 2], k + 3
        if fmt == ord('B'):
            if len(b) < start + 14:
                return None
            try:
                body = bytes.fromhex(b[start:start + 14].decode('ascii'))
            except ValueError:
                del b[:start]
                return ('bad', 'hex')
            del b[:start + 14]
            self.trail = 2             # the CR LF that end a hex header (XON is dropped as flow control)
            if crc16(body[:5]) != int.from_bytes(body[5:], 'big'):
                return ('bad', 'hex')
            if body[0] in DATA_FOLLOWS:
                self.data = 'any'
            return ('hdr', 'hex', body[0], body[1:5])
        if fmt in (ord('A'), ord('C')):
            wide = fmt == ord('C')
            r = self._take(start, 9 if wide else 7)
            if r is None:
                return None
            if r[0] == 'broken':
                del b[:r[1]]
                return ('bad', 'header')
            body, end = r
            del b[:end]
            ok = (crc32(body[:5]) == int.from_bytes(body[5:], 'little')) if wide else \
                crc16(body[:5]) == int.from_bytes(body[5:], 'big')
            if not ok:
                return ('bad', 'header')
            if body[0] in DATA_FOLLOWS:
                self.data = 4 if wide else 2
            return ('hdr', 'bin32' if wide else 'bin16', body[0], body[1:5])
        del b[:k + 2]
        return 'skip'

    def _data(self):
        b = self.buf
        while self.trail and b and b[0] in (0x0d, 0x0a, 0x8a):
            del b[0]
            self.trail -= 1
        if not b:
            return None
        self.trail = 0
        i, payload = 0, bytearray()
        while True:
            r = self._unquote(i)
            if r is None:
                return None
            v, i = r
            if isinstance(v, tuple):
                end = v[1]
                break
            payload.append(v)
        widths = (self.data,) if self.data in (2, 4) else (2, 4)
        for width in widths:
            r = self._take(i, width)
            if r is None:
                return None
            if r[0] == 'broken':
                continue
            crc, j = r
            ok = crc16(payload + bytes([end])) == int.from_bytes(crc, 'big') if width == 2 else \
                crc32(payload + bytes([end])) == int.from_bytes(crc, 'little')
            if ok:
                del b[:j]
                if end in (ZCRCE, ZCRCW):
                    self.data = None
                return ('data', bytes(payload), end)
        r = self._take(i, max(widths))
        del b[:r[1] if r and r[0] != 'broken' else i]
        self.data = None
        return ('bad', 'data')


class ScriptPeer:
    """A generator-driven peer with the Peer interface the session harness uses."""

    pending = b''

    def __init__(self, script, *args):
        self.decoder = Decoder()
        self.out = []
        self.events = []
        self.done = False
        self.error = None
        self.note = {}
        self.marks = {}
        self.fed = 0               # bytes the overlay has transmitted so far
        self.q = Quoter()
        self.gen = script(self, *args)
        self._advance(None, first=True)

    @property
    def raw(self):
        return bytes(self.decoder.raw)

    def _queue(self, item):
        if item is None:
            return
        if isinstance(item, list):
            for x in item:
                self._queue(x)
        elif isinstance(item, tuple) and item[0] == 'end':
            self._queue(item[1])
            self.gen.close()
            self.done = True
        elif isinstance(item, tuple):
            self.out.append(item)
        elif item:
            self.out.append(bytes(item))

    def _advance(self, event, first=False):
        try:
            self._queue(next(self.gen) if first else self.gen.send(event))
        except StopIteration:
            self.done = True
        except Exception as e:          # reported by finish(), after the overlay has run
            self.error = e
            self.done = True

    def send(self, data):
        self.fed += len(data)
        for ev in self.decoder.feed(data):
            self.events.append(ev)
            if not self.done:
                self._advance(ev)

    def pump(self, wait=0.0):
        out = bytearray()
        while self.out:
            head = self.out[0]
            if isinstance(head, tuple) and head[0] == 'mark':
                self.marks[head[1]] = self.fed
                self.out.pop(0)
                continue
            if isinstance(head, tuple):
                if out or not wait:        # silence passes only while the overlay polls
                    break
                if head[1] <= 1:
                    self.out.pop(0)
                else:
                    self.out[0] = ('gap', head[1] - 1)
                return b''
            out += self.out.pop(0)
        return bytes(out)

    def finish(self, timeout=None):
        """0 when the script ran to its end; 1 when it was still waiting."""
        if self.error:
            raise self.error
        return 0 if self.done else 1

    # Encoding helpers with this peer's quoting state.
    def hex(self, kind, p=b'\0\0\0\0'):
        return hexh(kind, p)

    def bin(self, kind, p=b'\0\0\0\0', wide=True):
        return binh(kind, p, wide, self.q)

    def sub(self, data, end, wide=True, corrupt=False):
        return subpacket(data, end, wide, self.q, corrupt)
