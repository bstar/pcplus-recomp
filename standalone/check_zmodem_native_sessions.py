#!/usr/bin/env python3
"""Run whole ZMODEM sessions on the recovered PCPlus 2.01 overlays against lrzsz.

The send overlay (29) and the receive overlay (30) run from exact source with
their parent, overlay 28, entered through zm_transfer_entry as the program's
transfer menu does. The other end is lrzsz (rz or sz from the pinned toolchain),
an independent ZMODEM implementation, coupled over pipes (standalone/zmodem_session.py).

Each scenario checks what the transfer leaves behind: the files on both sides,
the timestamps, the status codes the program shows, its error count, transfer
status and failure flag, and the peer's exit status. Scenarios cover clean
batches with CRC-16 and CRC-32, escaped control characters, a sliding window,
line noise in each direction, skip, overwrite and crash recovery, too little
disk space, a short write, a silent peer, local Escape and carrier loss, and
200,000-byte files (offsets beyond 64K) each way.

A scripted peer (standalone/zmodem_script.py) stands in for lrzsz where lrzsz
cannot be made to misbehave: ZCRC requests, ZCHALLENGE and ZCOMMAND, stale,
missing and repeated ACKs and ZRPOS, wrong ZDATA and ZEOF offsets, corrupt and
odd-length subpackets, ZSINIT attention strings and ESCCTL, ZFREECNT, ZCAN and
ZFERR, the final ZEOF and ZFIN handshakes, a failing close, and the timer
across midnight. The interactive file prompt of zm_transfer_entry runs with a
scripted screen editor.

Writes build/zmodem-native/sessions.json. With --record it also updates
docs/validation/zmodem-native-sessions.json, which records the original ranges
and hashes of the exercised functions; otherwise the run fails if that file is
stale. Live sessions are timing dependent, so instruction coverage is reported
but not compared.
"""
import calendar
import hashlib
import json
import os
import random
import re
import shutil
import sys
import time
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from zmodem_native import ROOT, OUT, DS_CONSTANTS, Abort   # noqa: E402
from zmodem_session import Session                          # noqa: E402
import zmodem_script as Z                                  # noqa: E402
from zmodem_script import ScriptPeer                        # noqa: E402

RESULT = ROOT / 'docs/validation/zmodem-native-sessions.json'
WORK = OUT / 'sessions'
SPEC = 0xe800
LIMIT = 400_000_000
LONG = bytes((i * 7 + (i >> 9)) & 0xff for i in range(200_000))   # beyond 64K, no 1K period

# SHA-256 of the original DS bytes the re-authored session constants replace.
ORIGINAL_DS = {
    'zm_buffer_pointers': 'b2ae0e7c01ffb66de8e4d02a0c9e973a7e9d0129ad94c739fde21850ed578715',
    'zs_open_mode': 'ef4a3d25250e72708f6f82d59e29b96880728d971ae0b4862d37c9cd927bb082',
    'zs_zfile_format': '3ecb440d29b9838a83d6a5576055dda95eab1794552809af14834c6f4c290f56',
    'zs_tally_mode': 'ef4a3d25250e72708f6f82d59e29b96880728d971ae0b4862d37c9cd927bb082',
    'zr_create_mode': '229b7c9a4f22005ef2af2aa0e5b226b59c93e9fe97ffd2a05019cb831eaa6121',
    'zr_append_mode': '969caaeb3626c0d5695eefa6aea53305b312b33d505272adc6cb24450650c243',
    'zr_resume_mode': '969caaeb3626c0d5695eefa6aea53305b312b33d505272adc6cb24450650c243',
    'month_days': '1299334ba085db87b1fc794003104052d57a5d9ad6c3d1e49659f9c3916e5e29',
}

# Status codes (indexes into the program's ZMODEM status table).
TIMED_OUT, BAD_CRC, ESCAPE, NOT_FOUND, CARRIER, SKIPPED, NO_ROOM, REMOTE_CANCEL, RESUMING = 1, 6, 11, 13, 15, 19, 20, 21, 22
CANCEL = b'\x18' * 10 + b'\x08' * 10

# Source timestamps (UTC) that exercise leap years, year ends and odd seconds.
STAMPS = [calendar.timegm(t) for t in ((2001, 2, 3, 4, 5, 6, 0, 0, 0), (2000, 2, 29, 12, 34, 56, 0, 0, 0),
                                       (1999, 12, 31, 23, 59, 59, 0, 0, 0), (2024, 12, 31, 8, 0, 1, 0, 0, 0),
                                       (1988, 3, 1, 0, 0, 0, 0, 0, 0))]


class Checks:
    def __init__(self):
        self.count = 0
        self.groups = {}

    def ok(self, group, condition, detail=''):
        assert condition, (group, detail)
        self.count += 1
        self.groups[group] = self.groups.get(group, 0) + 1


def dos_stamp(t):
    """DOS date and time words for a Unix time, as the receiver should record them."""
    g = time.gmtime(t)
    return (g.tm_year - 1980) << 9 | g.tm_mon << 5 | g.tm_mday, g.tm_hour << 11 | g.tm_min << 5 | g.tm_sec // 2


def even(t):
    return t - t % 2


def payloads(rng):
    return {
        'ALL.BIN': bytes(range(256)) * 12,                      # exactly three 1K blocks, every byte value
        'EMPTY.DAT': b'',
        'NOISE.BIN': bytes(rng.randrange(256) for _ in range(5000)),
        'ZDLE.BIN': b'\x18\x10\x11\x13\x90\x91\x93\r\x8d@\r\x98\xff' * 300,
        'NOTE.TXT': b'PCPlus ZMODEM session check.\r\n' * 40,
    }


class Bench:
    def __init__(self):
        if WORK.exists():
            shutil.rmtree(WORK)
        WORK.mkdir(parents=True)
        self.units = {u: Session(u, WORK) for u in ('send', 'receive')}
        self.count = 0

    def scenario(self, unit, **config):
        """A fresh session and an empty disk and peer directory."""
        s = self.units[unit]
        s.reset()
        self.count += 1
        root = WORK / ('%02d-%s' % (self.count, unit))
        (root / 'disk' / ('SEND' if unit == 'send' else 'RECV')).mkdir(parents=True)
        (root / 'peer').mkdir()
        s.disk = root / 'disk'
        s.put('config_baud_index', 4)
        for name, value in config.items():
            s.put(name, value)
        return s, root

    def run(self, s, root, argv=None, receive=False, script=None, prompt=False, **peer):
        if script:
            s.peer = ScriptPeer(*script)
        elif argv:
            s.connect(argv, root / 'peer', log=root / 'peer.log', **peer)
        if prompt:
            s.call('zm_transfer_entry', 0, 0, limit=LIMIT)        # no file named: the file prompt
        else:
            if receive:
                s.put_str(0x1ea0, 'RECV\\')
                s.put_str(SPEC, '')
            else:
                s.put_str(SPEC, 'SEND\\' + s.pattern)
            s.call('zm_transfer_entry', SPEC, int(receive), limit=LIMIT)
        rc = s.peer.finish() if s.peer else None
        return rc


def frames(wire, kind):
    return wire.count(b'*\x18' + kind)


# --- Sender (overlay 29) against rz ----------------------------------------------------
def send_scenarios(b, ck, files):
    def put(root, names, stamps=True):
        for i, name in enumerate(names):
            path = root / 'disk/SEND' / name
            path.write_bytes(files[name])
            if stamps:
                os.utime(path, (STAMPS[i % len(STAMPS)],) * 2)

    def same(root, names, group):
        for name in names:
            got = root / 'peer' / name.lower()
            ck.ok(group, got.is_file() and got.read_bytes() == files[name], name)

    def clean(s, rc, group):
        ck.ok(group + '_peer_exit', rc == 0, rc)
        ck.ok(group + '_status', s.get('zm_transfer_status') == 0 and s.get('aspect_failure_flag') == 0,
              (s.get('zm_transfer_status'), s.statuses))

    names = list(files)
    # Clean batch, CRC-32 (the receiver offers it): files, names, mtimes, frames and statuses.
    s, root = b.scenario('send', config_zm_send_option=3)
    s.pattern = '*.*'
    put(root, names)
    rc = b.run(s, root, ['rz', '-q'])
    clean(s, rc, 'send_crc32')
    same(root, names, 'send_crc32_file')
    for i, name in enumerate(sorted(names)):
        stamp = STAMPS[names.index(name) % len(STAMPS)]
        got = (root / 'peer' / name.lower()).stat().st_mtime
        ck.ok('send_mtime', int(got) == even(stamp), (name, got, stamp))
    ck.ok('send_crc32_frames', frames(s.wire, b'C') > 0 and frames(s.wire, b'A') == 0)
    ck.ok('send_crc32_quiet', s.statuses == [] and s.get('zs_files_sent') == len(names), s.statuses)
    ck.ok('send_finish', s.wire.endswith(b'OO'), s.wire[-20:])
    # CRC-16 when the configuration turns CRC-32 off.
    s, root = b.scenario('send', config_zm_send_option=3, config_zm_no_crc32=1)
    s.pattern = '*.BIN'
    put(root, ['ALL.BIN', 'ZDLE.BIN'])
    rc = b.run(s, root, ['rz', '-q'])
    clean(s, rc, 'send_crc16')
    same(root, ['ALL.BIN', 'ZDLE.BIN'], 'send_crc16_file')
    ck.ok('send_crc16_frames', frames(s.wire, b'A') > 0 and frames(s.wire, b'C') == 0)
    # Receiver asks for escaped control characters.
    s, root = b.scenario('send', config_zm_send_option=3)
    s.pattern = 'ZDLE.BIN'
    put(root, ['ZDLE.BIN', 'ALL.BIN'])
    rc = b.run(s, root, ['rz', '-q', '-e'])
    clean(s, rc, 'send_escctl')
    same(root, ['ZDLE.BIN'], 'send_escctl_file')
    ck.ok('send_escctl_set', s.get('zm_escape_controls') == 0x40 and not (root / 'peer/all.bin').exists())
    data = s.wire[s.wire.index(b'zdle.bin'):]
    ck.ok('send_escctl_no_raw_controls', all(c >= 0x20 or c in (0x18, 0x0d, 0x0a, 0x11) for c in data[:-2]))
    # Sliding window: ZCRCQ every quarter window, acknowledged by the receiver.
    s, root = b.scenario('send', config_zm_send_option=3, config_zm_window=2048)
    s.pattern = 'NOISE.BIN'
    put(root, ['NOISE.BIN'])
    rc = b.run(s, root, ['rz', '-q'])
    clean(s, rc, 'send_window')
    same(root, ['NOISE.BIN'], 'send_window_file')
    ck.ok('send_window_zcrcq', b'\x18j' in s.wire and s.get('zs_window_size') == 2048)
    # Line noise toward the receiver: it asks for a resend and the sender recovers.
    s, root = b.scenario('send', config_zm_send_option=3)
    s.pattern = 'NOISE.BIN'
    put(root, ['NOISE.BIN'])
    rc = b.run(s, root, ['rz', '-q'], noise_out=(2500, 4100))
    clean(s, rc, 'send_noise')
    same(root, ['NOISE.BIN'], 'send_noise_file')
    ck.ok('send_noise_recovered', BAD_CRC in s.statuses and s.get('transfer_error_count') >= 1
          and len(s.wire) > len(files['NOISE.BIN']) + 1000, (s.statuses, s.get('transfer_error_count')))
    # The receiver protects an existing file: ZSKIP, status 19, the next file still goes.
    s, root = b.scenario('send', config_zm_send_option=0)
    s.pattern = '*.*'
    put(root, ['NOTE.TXT', 'ALL.BIN'])
    (root / 'peer/all.bin').write_bytes(b'keep me')
    rc = b.run(s, root, ['rz', '-q'])
    ck.ok('send_skip_peer_exit', rc == 0, rc)
    ck.ok('send_skip', (root / 'peer/all.bin').read_bytes() == b'keep me' and SKIPPED in s.statuses, s.statuses)
    same(root, ['NOTE.TXT'], 'send_skip_next_file')
    # Overwrite (send option 3, ZMCLOB) replaces an existing file.
    s, root = b.scenario('send', config_zm_send_option=3)
    s.pattern = 'ALL.BIN'
    put(root, ['ALL.BIN'])
    (root / 'peer/all.bin').write_bytes(b'old contents')
    rc = b.run(s, root, ['rz', '-q'])
    clean(s, rc, 'send_overwrite')
    same(root, ['ALL.BIN'], 'send_overwrite_file')
    # Crash recovery (send option 2, ZCRESUM): the receiver asks to start at its length.
    s, root = b.scenario('send', config_zm_send_option=2)
    s.pattern = 'NOISE.BIN'
    put(root, ['NOISE.BIN'])
    (root / 'peer/noise.bin').write_bytes(files['NOISE.BIN'][:3000])
    rc = b.run(s, root, ['rz', '-q', '-r'])
    clean(s, rc, 'send_resume')
    same(root, ['NOISE.BIN'], 'send_resume_file')
    ck.ok('send_resume_from_offset', RESUMING in s.statuses and len(s.wire) < len(files['NOISE.BIN']), (s.statuses, len(s.wire)))
    # No file matches: status 13, the session is cancelled.
    s, root = b.scenario('send')
    s.pattern = '*.ZZZ'
    put(root, ['NOTE.TXT'])
    rc = b.run(s, root, ['rz', '-q'])
    ck.ok('send_none', s.statuses == [NOT_FOUND] and s.get('zm_transfer_status') == 0x80
          and s.get('aspect_failure_flag') == 1 and CANCEL in s.wire and rc != 0, (s.statuses, rc))
    # A silent line: ZRQINIT is repeated, then status 1 and failure.
    s, root = b.scenario('send')
    s.pattern = '*.*'
    put(root, ['NOTE.TXT'])
    b.run(s, root)
    ck.ok('send_silent', s.statuses == [TIMED_OUT] and s.get('aspect_failure_flag') == 1
          and s.wire.count(b'**\x18B00') == 12 and s.get('transfer_error_count') == 1, (s.statuses, s.wire.count(b'**\x18B00')))
    # Escape at the keyboard mid-file: status 11, cancel, failure; the receiver gives up.
    for label, setup, status in (('send_escape', dict(), ESCAPE),
                                 ('send_carrier', dict(carrier_monitor_enabled=1), CARRIER)):
        s, root = b.scenario('send', config_zm_send_option=3, **setup)
        s.pattern = 'NOISE.BIN'
        put(root, ['NOISE.BIN'])
        if label == 'send_escape':
            s.escape_after = 3000
        else:
            s.carrier_after = 3000
        rc = b.run(s, root, ['rz', '-q'])
        ck.ok(label, status in s.statuses and s.get('aspect_failure_flag') == 1 and s.wire.endswith(CANCEL)
              and ('longjmp', 0xffff) in s.calls and not s.handles and rc != 0, (s.statuses, rc))


# --- Receiver (overlay 30) against sz -----------------------------------------------------
def receive_scenarios(b, ck, files):
    def put(root, names, stamps=True):
        for i, name in enumerate(names):
            path = root / 'peer' / name.lower()
            path.write_bytes(files[name])
            if stamps:
                os.utime(path, (STAMPS[i % len(STAMPS)],) * 2)
        return [n.lower() for n in names]

    def same(root, names, group):
        for name in names:
            got = root / 'disk/RECV' / name.lower()
            ck.ok(group, got.is_file() and got.read_bytes() == files[name], name)

    def clean(s, rc, group, statuses=()):
        ck.ok(group + '_peer_exit', rc == 0, rc)
        ck.ok(group + '_status', s.get('aspect_failure_flag') == 0 and s.get('zm_transfer_status') in (0, 5)
              and [x for x in s.statuses if x not in statuses] == [], (s.get('zm_transfer_status'), s.statuses))

    names = list(files)
    # Clean batch, CRC-32, with timestamps set from the sender's mtimes.
    s, root = b.scenario('receive', config_zm_set_timestamp=1)
    rc = b.run(s, root, ['sz', '-q', *put(root, names)], receive=True)
    clean(s, rc, 'receive_crc32')
    same(root, names, 'receive_crc32_file')
    for i, name in enumerate(names):
        date, tod = dos_stamp(STAMPS[i % len(STAMPS)])
        ck.ok('receive_timestamp', ('RECV\\' + name.lower(), date, tod) in s.timestamps, (name, s.timestamps))
    ck.ok('receive_crc32_frames', frames(s.heard, b'C') > 0 and frames(s.heard, b'A') == 0)
    ck.ok('receive_modes', all(mode == 'wb' for _, mode in s.opened) and len(s.opened) == len(names))
    # CRC-16 when the configuration turns CRC-32 off; no timestamps when that option is off.
    s, root = b.scenario('receive', config_zm_no_crc32=1)
    rc = b.run(s, root, ['sz', '-q', *put(root, ['ALL.BIN', 'ZDLE.BIN'])], receive=True)
    clean(s, rc, 'receive_crc16')
    same(root, ['ALL.BIN', 'ZDLE.BIN'], 'receive_crc16_file')
    ck.ok('receive_crc16_frames', frames(s.heard, b'A') > 0 and frames(s.heard, b'C') == 0 and not s.timestamps)
    # Sender escapes control characters and says so in ZSINIT.
    s, root = b.scenario('receive')
    rc = b.run(s, root, ['sz', '-q', '-e', *put(root, ['ZDLE.BIN'])], receive=True)
    clean(s, rc, 'receive_escctl')
    same(root, ['ZDLE.BIN'], 'receive_escctl_file')
    ck.ok('receive_escctl_set', s.get('zm_escape_controls') == 0x40 and frames(s.heard, b'B02') >= 1)
    # Line noise toward the receiver: bad CRC, ZRPOS, recovery.
    s, root = b.scenario('receive')
    rc = b.run(s, root, ['sz', '-q', *put(root, ['NOISE.BIN'])], receive=True, noise_in=(2600, 4300))
    clean(s, rc, 'receive_noise', statuses=(BAD_CRC, TIMED_OUT))
    same(root, ['NOISE.BIN'], 'receive_noise_file')
    ck.ok('receive_noise_recovered', BAD_CRC in s.statuses and s.get('transfer_error_count') >= 1, s.statuses)
    # Existing file, default configuration: skipped (status 19), the next file still comes.
    s, root = b.scenario('receive')
    (root / 'disk/RECV/all.bin').write_bytes(b'keep me')
    rc = b.run(s, root, ['sz', '-q', *put(root, ['ALL.BIN', 'NOTE.TXT'])], receive=True)
    clean(s, rc, 'receive_skip', statuses=(SKIPPED,))
    ck.ok('receive_skip', (root / 'disk/RECV/all.bin').read_bytes() == b'keep me' and SKIPPED in s.statuses)
    same(root, ['NOTE.TXT'], 'receive_skip_next_file')
    # Existing file, sender asks to overwrite (ZMCLOB) and overwriting is allowed.
    s, root = b.scenario('receive', config_zm_recv_exists=1)
    (root / 'disk/RECV/all.bin').write_bytes(b'old contents that are long enough to notice')
    rc = b.run(s, root, ['sz', '-q', '-y', *put(root, ['ALL.BIN'])], receive=True)
    clean(s, rc, 'receive_overwrite')
    same(root, ['ALL.BIN'], 'receive_overwrite_file')
    ck.ok('receive_overwrite_mode', s.opened == [('RECV\\all.bin', 'wb')], s.opened)
    # Crash recovery: sender asks to resume (ZCRESUM); the receiver appends from its length.
    for label, config, argv in (('receive_resume', dict(config_zm_recv_exists=1), ['sz', '-q', '-r']),
                                ('receive_always_resume', dict(config_zm_recv_exists=2), ['sz', '-q'])):
        s, root = b.scenario('receive', **config)
        (root / 'disk/RECV/noise.bin').write_bytes(files['NOISE.BIN'][:2000])
        rc = b.run(s, root, [*argv, *put(root, ['NOISE.BIN'])], receive=True)
        clean(s, rc, label, statuses=(RESUMING,))
        same(root, ['NOISE.BIN'], label + '_file')
        ck.ok(label + '_from_offset', RESUMING in s.statuses and s.opened == [('RECV\\noise.bin', 'ab')]
              and len(s.heard) < len(files['NOISE.BIN']), (s.statuses, s.opened, len(s.heard)))
    # Too little disk space: status 20, the file is skipped.
    s, root = b.scenario('receive')
    s.free_bytes = 1000
    rc = b.run(s, root, ['sz', '-q', *put(root, ['NOISE.BIN', 'EMPTY.DAT'])], receive=True)
    clean(s, rc, 'receive_no_room', statuses=(NO_ROOM,))
    ck.ok('receive_no_room', NO_ROOM in s.statuses and (root / 'disk/RECV/noise.bin').stat().st_size == 0
          and (root / 'disk/RECV/empty.dat').is_file(), s.statuses)
    # A short write (disk full mid-file): status 20 and the session fails.
    s, root = b.scenario('receive')
    s.write_limit = 1500
    rc = b.run(s, root, ['sz', '-q', *put(root, ['NOISE.BIN'])], receive=True)
    ck.ok('receive_short_write', NO_ROOM in s.statuses and s.get('aspect_failure_flag') == 1
          and CANCEL in s.wire and not s.handles and rc != 0, (s.statuses, rc))
    # A silent line: ZRINIT five times, then the session is cancelled.
    s, root = b.scenario('receive')
    b.run(s, root, receive=True)
    ck.ok('receive_silent', s.wire.count(b'**\x18B01') == 5 and s.get('aspect_failure_flag') == 1
          and s.get('zm_transfer_status') == 0x80 and s.wire.endswith(CANCEL), (s.wire.count(b'**\x18B01'), s.statuses))
    # Escape and carrier loss mid-file.
    for label, setup, status in (('receive_escape', dict(), ESCAPE),
                                 ('receive_carrier', dict(carrier_monitor_enabled=1), CARRIER)):
        s, root = b.scenario('receive', **setup)
        if label == 'receive_escape':
            s.escape_after_rx = 2500
        else:
            s.carrier_after_rx = 2500
        rc = b.run(s, root, ['sz', '-q', *put(root, ['NOISE.BIN'])], receive=True)
        ck.ok(label, status in s.statuses and s.get('aspect_failure_flag') == 1 and CANCEL in s.wire
              and not s.handles and rc != 0, (s.statuses, rc))


# --- Scripted peers (standalone/zmodem_script.py) -----------------------------------------
def rz_step(st, ev):
    """What a conforming receiver sends for one event from the original sender."""
    p = st['peer']
    if ev[0] == 'cancel':
        st['cancelled'] = True
        return 'stop'
    if ev[0] == 'bad':
        st['bad'] += 1
        return [p.hex(Z.ZRPOS, Z.pos4(len(st['data'])))] if st['state'] == 'data' else [p.hex(Z.ZNAK)]
    if ev[0] == 'hdr':
        kind, pos = ev[2], Z.value(ev[3])
        st['headers'].append((kind, pos))
        if kind == Z.ZRQINIT:
            bs = st['bufsize']
            return [p.hex(Z.ZRINIT, bytes([bs & 0xff, bs >> 8, 0, st['flags']]))]
        if kind in (Z.ZFILE, Z.ZSINIT):
            st['state'] = 'zfile' if kind == Z.ZFILE else 'sinit'
            return []
        if kind == Z.ZDATA:
            if pos != len(st['data']):
                st['state'] = 'skip'
                return [p.hex(Z.ZRPOS, Z.pos4(len(st['data'])))]
            st['state'] = 'data'
            return []
        if kind == Z.ZEOF:
            if pos != len(st['data']):
                return []
            st['files'][st['name']] = bytes(st['data'])
            st['state'] = 'init'
            return [p.hex(Z.ZRINIT, bytes([0, 0, 0, st['flags']]))]
        if kind == Z.ZFIN:
            return ('end', p.hex(Z.ZFIN))
        return []
    payload, end = ev[1], ev[2]
    if st['state'] == 'zfile':
        st['name'] = payload.split(b'\0')[0].decode('latin-1')
        st['info'] = payload.split(b'\0')[1]
        st['data'] = bytearray()
        st['state'] = 'file'
        return [p.hex(Z.ZRPOS, Z.pos4(0))]
    if st['state'] == 'sinit':
        st['attention'] = payload
        st['state'] = 'init'
        return [p.hex(Z.ZACK, Z.pos4(1))]
    if st['state'] == 'data':
        st['data'] += payload
        st['ends'].append(end)
        if end in (Z.ZCRCW, Z.ZCRCQ):
            return [p.hex(Z.ZACK, Z.pos4(len(st['data'])))]
    return []


def rz_script(peer, hook=None, flags=Z.CANFDX | Z.CANOVIO | Z.CANFC32, bufsize=0):
    """A scripted receiver; hook(st, ev) may return what to send instead of the default."""
    st = peer.note
    st.update(peer=peer, flags=flags, bufsize=bufsize, state='init', data=bytearray(), name=None, files={},
              headers=[], ends=[], bad=0, step=lambda ev: rz_step(st, ev))
    ev = yield None
    while True:
        out = hook(st, ev) if hook else None
        if out is None:
            out = rz_step(st, ev)
        if out == 'stop':
            return
        ev = yield out


def sz_stream(st, pos):
    """ZDATA from pos to the end of the file, then ZEOF."""
    p, data = st['peer'], st['file'][1]
    out = [p.bin(Z.ZDATA, Z.pos4(pos), st['wide'])]
    chunks = st['chunks'](st, pos) if st.get('chunks') else \
        [(data[i:i + 1024], Z.ZCRCG) for i in range(pos, len(data), 1024)] or [(b'', Z.ZCRCE)]
    chunks[-1] = (chunks[-1][0], Z.ZCRCE)
    for payload, end in chunks:
        out.append(p.sub(payload, end, st['wide']))
    out.append(p.bin(Z.ZEOF, Z.pos4(len(data)), st['wide']))
    st['state'] = 'eof'
    return out


def sz_next(st):
    p = st['peer']
    if not st['queue']:
        st['state'] = 'fin'
        return [p.hex(Z.ZFIN)]
    st['file'] = name, data = st['queue'].pop(0)
    st['state'] = 'zfile'
    info = b'%s\0%d %o 0 0 %d %d\0' % (name.encode(), st.get('declared', len(data)), st['mtime'],
                                        len(st['queue']) + 1, len(data))
    return [p.bin(Z.ZFILE, Z.flags4(st['zf0']), st['wide']), p.sub(info, Z.ZCRCW, st['wide'])]


def sz_step(st, ev):
    """What a conforming sender sends for one event from the original receiver."""
    p = st['peer']
    if ev[0] == 'cancel':
        st['cancelled'] = True
        return 'stop'
    if ev[0] != 'hdr':
        return []
    kind, pos = ev[2], Z.value(ev[3])
    st['headers'].append((kind, pos))
    if kind == Z.ZRINIT:
        if st['state'] == 'init':
            st['wide'] = bool(ev[3][3] & Z.CANFC32) and st['wide'] is not False
            if st['sinit'] is not None:
                st['state'] = 'sinit'
                head = p.bin(Z.ZSINIT, Z.flags4(st['sinit'][0]), st['wide'])
                p.q.controls = bool(st['sinit'][0] & Z.ESCCTL)     # the receiver drops raw controls from here on
                return [head, p.sub(st['sinit'][1] + b'\0', Z.ZCRCW, st['wide'])]
        if st['state'] in ('init', 'eof'):
            return sz_next(st)
        if st['state'] == 'zfile':
            st['queue'].insert(0, st['file'])
            return sz_next(st)
        return []
    if kind == Z.ZACK and st['state'] == 'sinit':
        return sz_next(st)
    if kind == Z.ZRPOS:
        return sz_stream(st, pos)
    if kind == Z.ZSKIP:
        return sz_next(st)
    if kind == Z.ZFIN:
        return ('end', b'OO')
    return []


def sz_script(peer, files, hook=None, zf0=0, sinit=None, wide=None, mtime=0o7346545000, chunks=None):
    """A scripted sender of files [(name, data)]; hook(st, ev) may replace the default reply."""
    st = peer.note
    st.update(peer=peer, queue=list(files), state='init', headers=[], wide=wide, zf0=zf0, sinit=sinit,
              mtime=mtime, chunks=chunks, file=None, step=lambda ev: sz_step(st, ev))
    ev = yield None
    while True:
        out = hook(st, ev) if hook else None
        if out is None:
            out = sz_step(st, ev)
        if out == 'stop':
            return
        ev = yield out


def bad_hex(kind, p=b'\0\0\0\0'):
    """A hex header whose CRC is wrong."""
    body = bytes([kind]) + bytes(p)
    crc = Z.crc16(body) ^ 0x0101
    return b'**\x18B' + (body + crc.to_bytes(2, 'big')).hex().encode() + b'\r\n\x11'


def scripted_send_scenarios(b, ck, files):
    def start(**config):
        return b.scenario('send', config_zm_send_option=3, **config)

    def put(root, names):
        for name in names:
            (root / 'disk/SEND' / name).write_bytes(files[name] if name in files else LONG)
        return names

    def ok(s, rc, group):
        ck.ok(group + '_status', rc == 0 and s.get('zm_transfer_status') == 0 and s.get('aspect_failure_flag') == 0,
              (rc, s.get('zm_transfer_status'), s.statuses))

    def failed(s, group, status=None, left_open=False):
        ck.ok(group + '_failed', s.get('aspect_failure_flag') == 1 and (status is None or status in s.statuses)
              and bool(s.handles) == left_open, (s.statuses, s.get('aspect_failure_flag'), s.handles))

    def hdrs(st, kind):
        return [Z.value(e[3]) for e in st['peer'].events if e[0] == 'hdr' and e[2] == kind]

    # Baseline: the scripted receiver takes a clean batch.
    s, root = start()
    s.pattern = '*.*'
    put(root, ['NOTE.TXT', 'ALL.BIN'])
    rc = b.run(s, root, script=(rz_script,))
    st = s.peer.note
    ok(s, rc, 'script_send_clean')
    ck.ok('script_send_clean', st['files'] == {'all.bin': files['ALL.BIN'], 'note.txt': files['NOTE.TXT']}
          and s.peer.raw.endswith(b'OO'), (list(st['files']), s.peer.raw[-10:]))

    # ZCRC: the receiver asks for the CRC-32 of the first N-1 bytes (count 1000), of the whole file (count 0
    # and a count beyond the end), then skips the file; the next file is sent.
    asks = [1000, 0, 99999]

    def zcrc(st, ev):
        if ev[0] == 'data' and st['state'] == 'zfile' and ev[1].startswith(b'noise.bin\0'):
            st['state'], st['crcs'] = 'crc', []
            return [st['peer'].hex(Z.ZCRC, Z.pos4(asks[0]))]
        if st['state'] == 'crc' and ev[0] == 'hdr' and ev[2] == Z.ZCRC:
            st['crcs'].append(Z.value(ev[3]))
            if len(st['crcs']) < len(asks):
                return [st['peer'].hex(Z.ZCRC, Z.pos4(asks[len(st['crcs'])]))]
            st['state'] = 'init'
            return [st['peer'].hex(Z.ZSKIP)]
        return None
    s, root = start()
    s.pattern = '*.*'
    put(root, ['NOISE.BIN', 'NOTE.TXT'])
    rc = b.run(s, root, script=(rz_script, zcrc))
    st = s.peer.note
    noise = files['NOISE.BIN']
    ok(s, rc, 'script_send_zcrc')
    ck.ok('script_send_zcrc', st['crcs'] == [Z.crc32(noise[:999]), Z.crc32(noise), Z.crc32(noise)],
          [hex(c) for c in st['crcs']])
    ck.ok('script_send_zcrc_then_skip', st['files'] == {'note.txt': files['NOTE.TXT']} and not s.handles, list(st['files']))

    # Handshake: ZCHALLENGE is echoed in ZACK, ZCOMMAND brings ZRQINIT, ZRQINIT with ZF0=ZCOMMAND is ignored,
    # ZCOMPL brings ZNAK; ZRINIT without CANFDX and with a 1K buffer gives stop-and-wait ZCRCW subpackets.
    def handshake(st, ev):
        p = st['peer']
        if ev[0] != 'hdr' or st['state'] != 'init':
            return None
        stage = st.setdefault('stage', 0)
        st['seen'] = st.get('seen', []) + [(ev[2], Z.value(ev[3]))]
        if stage == 0 and ev[2] == Z.ZRQINIT:
            st['stage'] = 1
            return [p.hex(Z.ZCHALLENGE, Z.pos4(0x12345678))]
        if stage == 1 and ev[2] == Z.ZACK:
            st['stage'] = 2
            return [p.hex(Z.ZCOMMAND)]
        if stage == 2 and ev[2] == Z.ZRQINIT:
            st['stage'] = 3
            return [p.hex(Z.ZRQINIT, Z.flags4(Z.ZCOMMAND)), p.hex(Z.ZCOMPL)]
        if stage == 3 and ev[2] == Z.ZNAK:
            st['stage'] = 4
            return [p.hex(Z.ZRINIT, bytes([0x00, 0x04, 0, Z.CANOVIO | Z.CANFC32]))]
        return None
    s, root = start()
    s.pattern = 'NOISE.BIN'
    put(root, ['NOISE.BIN'])
    rc = b.run(s, root, script=(rz_script, handshake))
    st = s.peer.note
    ok(s, rc, 'script_send_handshake')
    ck.ok('script_send_handshake', st['seen'][:4] == [(Z.ZRQINIT, 0), (Z.ZACK, 0x12345678), (Z.ZRQINIT, 0), (Z.ZNAK, 0)],
          st['seen'][:6])
    ck.ok('script_send_buffer_size', st['files'] == {'noise.bin': noise} and Z.ZCRCW in st['ends']
          and s.get('zs_window_size') == 0, (st['ends'], list(st['files'])))

    # Responses to ZFILE: a garbled header and ZNAK bring ZFILE again, ZRINIT is passed over, and ZRPOS beyond
    # 64K starts the data there (status 22).
    def zfile(st, ev):
        p = st['peer']
        if ev[0] == 'data' and st['state'] == 'zfile':
            n = st['asked'] = st.get('asked', 0) + 1
            if n == 1:
                return [bad_hex(Z.ZRPOS)]
            if n == 2:
                return [p.hex(Z.ZRINIT, bytes([0, 0, 0, st['flags']])), p.hex(Z.ZNAK)]
            st['name'], st['state'] = 'long.bin', 'file'
            st['data'] = bytearray(LONG[:70000])
            return [p.hex(Z.ZRPOS, Z.pos4(70000))]
        return None
    s, root = start()
    s.pattern = 'LONG.BIN'
    put(root, ['LONG.BIN'])
    rc = b.run(s, root, script=(rz_script, zfile))
    st = s.peer.note
    ok(s, rc, 'script_send_zfile_replies')
    ck.ok('script_send_zfile_replies', len(hdrs(st, Z.ZFILE)) == 3 and RESUMING in s.statuses
          and st['files'] == {'long.bin': LONG} and hdrs(st, Z.ZDATA)[0] == 70000, (hdrs(st, Z.ZFILE), s.statuses))

    # ZRPOS at 0x80000000: the seek fails, status 4, the session fails.
    def bad_seek(st, ev):
        if ev[0] == 'data' and st['state'] == 'zfile':
            st['state'] = 'file'
            return [st['peer'].hex(Z.ZRPOS, Z.pos4(0x80000000))]
        return None
    s, root = start()
    s.pattern = 'NOTE.TXT'
    put(root, ['NOTE.TXT'])
    b.run(s, root, script=(rz_script, bad_seek))
    failed(s, 'script_send_bad_seek', 4, left_open=True)     # zs_send_file returns without closing it
    ck.ok('script_send_bad_seek', s.peer.note.get('cancelled') and not hdrs(s.peer.note, Z.ZDATA))

    # The same ZRPOS six times: after the fifth repeat the block size halves (1024 -> 512) and later grows
    # back. Only the first counts as an error: the others answer the ZCRCW that follows each restart.
    def same_rpos(st, ev):
        if ev[0] == 'data' and st['state'] == 'data':
            st.setdefault('sizes', []).append(len(ev[1]))
            n = st.get('rpos', 0)
            if n < 6 and len(st['data']) + len(ev[1]) > 1024:
                st['rpos'] = n + 1
                del st['data'][1024:]
                st['state'] = 'skip'
                return [st['peer'].hex(Z.ZRPOS, Z.pos4(1024))]
        return None
    s, root = start()
    s.pattern = 'LONG.BIN'
    (root / 'disk/SEND/LONG.BIN').write_bytes(LONG[:12000])
    rc = b.run(s, root, script=(rz_script, same_rpos))
    st = s.peer.note
    ok(s, rc, 'script_send_same_rpos')
    ck.ok('script_send_same_rpos', st['files'] == {'long.bin': LONG[:12000]} and 512 in st['sizes']
          and max(st['sizes']) == 1024 and s.statuses == [BAD_CRC] and s.get('transfer_error_count') == 1,
          (st['sizes'], s.statuses))

    # XOFF and XON mid-stream, then junk: more than three stray bytes force ZCRCW; a stale ZACK is passed
    # over and the right one lets the sender go on.
    def junk(st, ev):
        p = st['peer']
        if ev[0] == 'data' and st['state'] == 'data':
            out = rz_step(st, ev)
            n = st['subs'] = st.get('subs', 0) + 1
            if n == 1:
                return [bytes([Z.XOFF]), ('gap', 3), bytes([Z.XON]), b'JUNK']
            if ev[2] == Z.ZCRCW and not st.get('stale'):
                st['stale'] = True
                return [p.hex(Z.ZACK, Z.pos4(1)), ('gap', 5)] + out
            return out
        return None
    s, root = start()
    s.pattern = 'NOISE.BIN'
    put(root, ['NOISE.BIN'])
    rc = b.run(s, root, script=(rz_script, junk))
    st = s.peer.note
    ok(s, rc, 'script_send_junk')
    ck.ok('script_send_junk', st['files'] == {'noise.bin': noise} and st['ends'][1] == Z.ZCRCW and st.get('stale')
          and s.statuses == [], (st['ends'], s.statuses))

    # The ACK for a ZCRCW never comes: status 21, the session fails.
    # Two ZRPOS in one burst mid-stream: the sender ends the frame on the first, then finds the second while
    # draining its input (ec53): another error and status, and the stream restarts from the position asked
    # with one ZCRCW packet before streaming again.
    def double_rpos(st, ev):
        p = st['peer']
        if ev[0] == 'data' and st['state'] == 'data' and len(st['data']) == 1024 and not st.get('twice'):
            st['twice'] = True
            st['state'] = 'skip'
            return [p.hex(Z.ZRPOS, Z.pos4(1024)), p.hex(Z.ZRPOS, Z.pos4(1024))]
        return None
    s, root = start()
    s.pattern = 'NOISE.BIN'
    put(root, ['NOISE.BIN'])
    rc = b.run(s, root, script=(rz_script, double_rpos))
    st = s.peer.note
    ok(s, rc, 'script_send_double_rpos')
    ck.ok('script_send_double_rpos', st['files'].get('noise.bin') == files['NOISE.BIN']
          and [h[1] for h in st['headers'] if h[0] == Z.ZDATA] == [0, 1024, 2048] and st['ends'][:2] == [Z.ZCRCG, Z.ZCRCW]
          and s.statuses == [BAD_CRC, BAD_CRC]
          and s.get('transfer_error_count') == 2, (st['headers'], s.statuses))

    def lost_ack(st, ev):
        if ev[0] == 'data' and st['state'] == 'data':
            st['data'] += ev[1]
            st['ends'].append(ev[2])
            return [b'JUNK'] if len(st['ends']) == 1 else []
        return None
    s, root = start()
    s.pattern = 'NOISE.BIN'
    put(root, ['NOISE.BIN'])
    b.run(s, root, script=(rz_script, lost_ack))
    st = s.peer.note
    failed(s, 'script_send_lost_ack', REMOTE_CANCEL)
    ck.ok('script_send_lost_ack', st['ends'][:2] == [Z.ZCRCG, Z.ZCRCW] and st.get('cancelled'), st['ends'])

    # ZEOF answered with ZACK (ZEOF again), then ZNAK (the sender answers ZNAK), then ZRINIT; ZFIN answered
    # with ZNAK (ZFIN again), then ZFIN ("OO").
    def eof_fin(st, ev):
        p = st['peer']
        if ev[0] != 'hdr':
            return None
        if ev[2] == Z.ZEOF:
            n = st['eofs'] = st.get('eofs', 0) + 1
            if n == 1:
                return [p.hex(Z.ZACK, ev[3])]
            if n == 2:
                st['later'] = rz_step(st, ev)
                return [p.hex(Z.ZNAK)]
        if ev[2] == Z.ZNAK and st.get('later'):
            out, st['later'] = st['later'], None
            return out
        if ev[2] == Z.ZFIN:
            n = st['fins'] = st.get('fins', 0) + 1
            if n == 1:
                return [p.hex(Z.ZNAK)]
        return None
    s, root = start()
    s.pattern = 'NOTE.TXT'
    put(root, ['NOTE.TXT'])
    rc = b.run(s, root, script=(rz_script, eof_fin))
    st = s.peer.note
    ok(s, rc, 'script_send_eof_fin')
    ck.ok('script_send_eof_fin', st['eofs'] == 2 and st['fins'] == 2 and hdrs(st, Z.ZNAK) == [len(files['NOTE.TXT'])]
          and st['files'] == {'note.txt': files['NOTE.TXT']} and s.peer.raw.endswith(b'OO'),
          (hdrs(st, Z.ZNAK), list(st['files']), s.peer.raw[-8:]))

    # ZFIN unanswered: the sender stops waiting and the session still succeeds, without "OO".
    def quiet_fin(st, ev):
        return 'stop' if ev[0] == 'hdr' and ev[2] == Z.ZFIN else None
    s, root = start()
    s.pattern = 'NOTE.TXT'
    put(root, ['NOTE.TXT'])
    b.run(s, root, script=(rz_script, quiet_fin))
    ck.ok('script_send_quiet_fin', s.get('aspect_failure_flag') == 0 and s.get('zm_transfer_status') == 0
          and not s.peer.raw.endswith(b'OO') and s.wire.count(b'**\x18B08') == 1, (s.statuses, s.peer.raw[-6:]))

    # ZSKIP mid-file: the file is closed twice (the second fclose finds it closed); the next file is sent.
    def skip_mid(st, ev):
        if ev[0] == 'data' and st['state'] == 'data' and st['name'] == 'noise.bin':
            st['state'] = 'init'
            return [st['peer'].hex(Z.ZSKIP)]
        return None
    s, root = start()
    s.pattern = '*.*'
    put(root, ['NOISE.BIN', 'NOTE.TXT'])
    rc = b.run(s, root, script=(rz_script, skip_mid))
    st = s.peer.note
    ok(s, rc, 'script_send_skip_mid_file')
    ck.ok('script_send_skip_mid_file', st['files'] == {'note.txt': files['NOTE.TXT']}
          and any(c[0] == 'fclose_closed' for c in s.calls), (list(st['files']), s.statuses))

    # ZRINIT mid-file: the sender closes the file and counts it as sent.
    def rinit_mid(st, ev):
        if ev[0] == 'data' and st['state'] == 'data' and st['name'] == 'noise.bin':
            st['state'] = 'init'
            return [st['peer'].hex(Z.ZRINIT, bytes([0, 0, 0, st['flags']]))]
        return None
    s, root = start()
    s.pattern = '*.*'
    put(root, ['NOISE.BIN', 'NOTE.TXT'])
    rc = b.run(s, root, script=(rz_script, rinit_mid))
    st = s.peer.note
    ok(s, rc, 'script_send_rinit_mid_file')
    ck.ok('script_send_rinit_mid_file', st['files'] == {'note.txt': files['NOTE.TXT']} and s.get('zs_files_sent') == 2
          and not s.handles, (list(st['files']), s.get('zs_files_sent')))

    # Cancel before ZRINIT: CAN bytes end the wait for the receiver; ZCAN as the first header fails zs_init.
    for label, reply in (('script_send_cancel_early', b'\x18' * 5), ('script_send_zcan_init', Z.hexh(Z.ZCAN))):
        def early(st, ev, reply=reply):
            return [reply] if ev[0] == 'hdr' and ev[2] == Z.ZRQINIT else None
        s, root = start()
        s.pattern = 'NOTE.TXT'
        put(root, ['NOTE.TXT'])
        b.run(s, root, script=(rz_script, early))
        failed(s, label, left_open=True)
        ck.ok(label, not hdrs(s.peer.note, Z.ZFILE) and s.wire.endswith(CANCEL), s.statuses)

    # The attention string (one character at DS 0x39f2; empty in the original) is sent in ZSINIT: as a binary
    # header, ZNAK brings it again; with the receiver asking for escaped controls, as a hex header with
    # ZF0=ESCCTL, where ZCAN is status 21; ZNAK every time gives up with status 10.
    def sinit(st, ev, replies):
        p = st['peer']
        if ev[0] == 'hdr' and ev[2] == Z.ZSINIT:
            st.setdefault('sinits', []).append((ev[1], ev[3][3]))
            st['state'] = 'sinit'
            return []
        if ev[0] == 'data' and st['state'] == 'sinit':
            st['attention'] = ev[1]
            n = len(st['sinits'])
            reply = replies[min(n, len(replies)) - 1]
            if reply == Z.ZACK:
                st['state'] = 'init'
                return [p.hex(Z.ZACK, Z.pos4(1))]
            return [p.hex(reply)]
        return None
    for label, flags, replies, status in (
            ('script_send_attention', Z.CANFDX | Z.CANOVIO | Z.CANFC32, [Z.ZNAK, Z.ZACK], None),
            ('script_send_attention_escctl', Z.CANFDX | Z.CANOVIO | Z.CANFC32 | Z.ESCCTL, [Z.ZCAN], REMOTE_CANCEL),
            ('script_send_attention_retries', Z.CANFDX | Z.CANOVIO, [Z.ZNAK], 10)):
        s, root = start()
        s.pattern = 'NOTE.TXT'
        put(root, ['NOTE.TXT'])
        s.put_str(0x39f2, 'A')
        b.run(s, root, script=(rz_script, lambda st, ev, r=replies: sinit(st, ev, r), flags))
        st = s.peer.note
        ck.ok(label, st.get('attention') == b'A\0', (st.get('attention'), s.peer.events[:6], s.statuses, bytes(s.wire[:80])))
        if status is None:
            ck.ok(label + '_sent', st['sinits'] == [('bin32', 0), ('bin32', 0)] and st['files'] == {'note.txt': files['NOTE.TXT']}
                  and s.get('aspect_failure_flag') == 0, (st['sinits'], s.statuses))
        elif status == REMOTE_CANCEL:
            failed(s, label, status, left_open=True)
            ck.ok(label + '_hex', st['sinits'] == [('hex', Z.ESCCTL)], st['sinits'])
        else:
            failed(s, label, status, left_open=True)
            ck.ok(label + '_count', len(st['sinits']) == 11 and st['sinits'][0] == ('bin16', 0), st['sinits'][:2])

    # A long file (200,000 bytes) to rz: offsets beyond 64K.
    s, root = b.scenario('send', config_zm_send_option=3)
    s.pattern = 'LONG.BIN'
    put(root, ['LONG.BIN'])
    rc = b.run(s, root, ['rz', '-q'])
    ck.ok('send_long', rc == 0 and s.get('aspect_failure_flag') == 0 and (root / 'peer/long.bin').read_bytes() == LONG
          and s.get('transfer_received_bytes', 4) == len(LONG), (rc, s.statuses))


def scripted_receive_scenarios(b, ck, files):
    def got(root, name):
        path = next((x for x in (root / 'disk/RECV').iterdir() if x.name.lower() == name.lower()), None)
        return path.read_bytes() if path else None

    def ok(s, rc, group, statuses=()):
        ck.ok(group + '_status', rc == 0 and s.get('aspect_failure_flag') == 0
              and [x for x in s.statuses if x not in statuses] == [], (rc, s.get('aspect_failure_flag'), s.statuses))

    def failed(s, group, status=None):
        ck.ok(group + '_failed', s.get('aspect_failure_flag') == 1 and (status is None or status in s.statuses)
              and not s.handles and s.wire.endswith(CANCEL), (s.statuses, s.get('aspect_failure_flag'), s.handles))

    def hdrs(s, kind):
        return [Z.value(e[3]) for e in s.peer.events if e[0] == 'hdr' and e[2] == kind]

    def run(files_, hook=None, setup=None, **kw):
        s, root = b.scenario('receive', **(setup or {}))
        for k, v in kw.pop('fixture', {}).items():
            setattr(s, k, v)
        rc = b.run(s, root, receive=True, script=(sz_script, files_, hook, *kw.pop('args', ())))
        return s, root, rc

    noise, note = files['NOISE.BIN'], files['NOTE.TXT']

    # Baseline: the scripted sender delivers a clean batch.
    batch = [('NOTE.TXT', note), ('ZDLE.BIN', files['ZDLE.BIN'])]
    s, root, rc = run(batch)
    ok(s, rc, 'script_receive_clean')
    ck.ok('script_receive_clean', all(got(root, n) == d for n, d in batch), s.peer.note['headers'])

    # ZSINIT with escaped controls and an attention string of break, pause and 'X'; then a ZNAK, a second
    # ZFILE, ZDATA at the wrong offset, a bad subpacket and a ZEOF at the wrong offset. The receiver answers
    # ZSINIT with ZACK 1; ZNAK and the second ZFILE with ZRPOS; the wrong ZDATA and the bad subpacket with the
    # attention string and ZRPOS; the wrong ZEOF is passed over.
    def stray(st, ev):
        p = st['peer']
        if ev[0] != 'hdr' or ev[2] != Z.ZRPOS:
            return None
        stage = st['stage'] = st.get('stage', 0) + 1
        data = st['file'][1]
        if stage == 1:
            return [p.hex(Z.ZNAK)]
        if stage == 2:
            return sz_next(dict(st, queue=[st['file']]))
        if stage == 3:
            return [p.bin(Z.ZDATA, Z.pos4(100), st['wide']), p.sub(data[100:200], Z.ZCRCW, st['wide'])]
        if stage == 4:
            return [p.bin(Z.ZDATA, Z.pos4(0), st['wide']), p.sub(data[:1024], Z.ZCRCG, st['wide']),
                    p.sub(data[1024:2048], Z.ZCRCE, st['wide'], corrupt=True)]
        out = sz_stream(st, Z.value(ev[3]))
        return out[:-1] + [p.bin(Z.ZEOF, Z.pos4(123), st['wide'])] + out[-1:]
    s, root, rc = run([('NOISE.BIN', noise)], stray, args=(0, (Z.ESCCTL, b'\xdd\xdeX')))
    ok(s, rc, 'script_receive_stray', statuses=(BAD_CRC,))
    ck.ok('script_receive_stray', got(root, 'NOISE.BIN') == noise and hdrs(s, Z.ZACK) == [1]
          and hdrs(s, Z.ZRPOS) == [0, 0, 0, 0, 1024] and s.get('zm_escape_controls') == 0x40, hdrs(s, Z.ZRPOS))
    ck.ok('script_receive_attention', s.calls.count(('break', None)) == 2 and s.peer.raw.count(b'X') == 2
          and sum(1 for c in s.calls if c[0] == 'wait_second') == 2
          and s.services.count('uart_clear_receive_buffer') >= 1, (s.peer.raw, s.calls[-20:]))

    # Bad ZSINIT and ZFILE data are answered with ZNAK; sent again, they are taken.
    def bad_info(st, ev):
        p = st['peer']
        if ev[0] == 'hdr' and ev[2] == Z.ZRINIT and st['state'] == 'init' and not st.get('sent'):
            st['sent'] = 1
            st['wide'] = bool(ev[3][3] & Z.CANFC32)
            return [p.bin(Z.ZSINIT, wide=st['wide']), p.sub(b'Q\0', Z.ZCRCW, st['wide'], corrupt=True)]
        if ev[0] == 'hdr' and ev[2] == Z.ZNAK and st.get('sent') == 1:
            st['sent'] = 2
            return [p.bin(Z.ZSINIT, wide=st['wide']), p.sub(b'Q\0', Z.ZCRCW, st['wide'])]
        if ev[0] == 'hdr' and ev[2] == Z.ZACK and st.get('sent') == 2:
            st['sent'] = 3
            out = sz_next(st)
            return [out[0], p.sub(b'note.txt\0%d\0' % len(note), Z.ZCRCW, st['wide'], corrupt=True)]
        if ev[0] == 'hdr' and ev[2] == Z.ZNAK and st.get('sent') == 3:
            st['sent'] = 4
            st['queue'].insert(0, st['file'])
            return sz_next(st)
        return None
    s, root, rc = run([('NOTE.TXT', note)], bad_info)
    ok(s, rc, 'script_receive_bad_info', statuses=(BAD_CRC,))
    ck.ok('script_receive_bad_info', got(root, 'NOTE.TXT') == note and len(hdrs(s, Z.ZNAK)) == 2
          and s.read(0xa561, 2) == b'Q\0', hdrs(s, Z.ZNAK))

    # Odd subpacket lengths. One odd packet (511 bytes) short of the declared end: the next packet is thrown
    # away, the file rewinds to the odd packet's start and ZRPOS asks for it again.
    def odd_once(st, pos):
        data = st['file'][1]
        if pos == 0 and not st.get('odd'):
            st['odd'] = True
            cuts = [0, 1024, 1535, 2559, len(data)]
        else:
            cuts = list(range(pos, len(data), 1024)) + [len(data)]
        return [(data[a:z], Z.ZCRCG) for a, z in zip(cuts, cuts[1:])]
    s, root, rc = run([('NOISE.BIN', noise)], None, args=(0, None, None, 0o7346545000, odd_once))
    ok(s, rc, 'script_receive_odd', statuses=(BAD_CRC,))
    ck.ok('script_receive_odd', got(root, 'NOISE.BIN') == noise and hdrs(s, Z.ZRPOS) == [0, 1024]
          and s.get('transfer_error_count') == 1, (hdrs(s, Z.ZRPOS), s.statuses))

    # Always odd (999-byte packets). The rejected packet is itself odd, and the length test runs on it after
    # the rewind (e873), so the flag is armed again: the first packet of every resent stream, the very data
    # ZRPOS asked for, is thrown away too and no write resets the retry count. Eleven restarts later the
    # count runs out and the receive fails (twelve CRC statuses, generic failure 0x80).
    def odd_always(st, pos):
        st['tries'] = st.get('tries', 0) + 1
        data = st['file'][1]
        return [(data[i:i + 999], Z.ZCRCG) for i in range(pos, len(data), 999)]
    s, root, rc = run([('NOISE.BIN', noise)], None, args=(0, None, None, 0o7346545000, odd_always))
    failed(s, 'script_receive_odd_always', BAD_CRC)
    ck.ok('script_receive_odd_always', hdrs(s, Z.ZRPOS) == [0] * 11 and s.peer.note['tries'] == 11
          and s.statuses == [BAD_CRC] * 12 and s.get('transfer_error_count') == 12
          and s.get('zm_transfer_status') == 0x80, (hdrs(s, Z.ZRPOS), s.statuses))

    # ZCRCQ asks for a ZACK and the data goes on; ZCRCW asks for ZACK and XON and the next header.
    def acks(st, pos):
        data = st['file'][1]
        return [(data[i:i + 1024], Z.ZCRCQ if i == 1024 else Z.ZCRCG) for i in range(pos, len(data), 1024)]
    s, root, rc = run([('NOISE.BIN', noise)], None, args=(0, None, None, 0o7346545000, acks))
    ok(s, rc, 'script_receive_zcrcq')
    ck.ok('script_receive_zcrcq', got(root, 'NOISE.BIN') == noise and hdrs(s, Z.ZACK) == [2048], hdrs(s, Z.ZACK))

    # A declared length smaller than the data: the percentage stops at 100.
    s, root, rc = run([('NOISE.BIN', noise)], lambda st, ev: st.__setitem__('declared', 1000))
    ok(s, rc, 'script_receive_short_length')
    ck.ok('script_receive_short_length', got(root, 'NOISE.BIN') == noise and s.get('transfer_declared_length', 4) == 1000
          and (0x79be, 100) in [(f, a[0]) for f, a in s.printed] and [c[1][1] for c in s.calls if c[0] == 'cell'][-1] == 0x124a,
          s.get('transfer_declared_length', 4))

    # zr_init: ZFREECNT is answered with ZACK carrying the free space; ZCOMPL is passed over.
    def freecnt(st, ev):
        p = st['peer']
        if ev[0] == 'hdr' and ev[2] == Z.ZRINIT and st['state'] == 'init':
            st['state'] = 'free'
            st['wide'] = bool(ev[3][3] & Z.CANFC32)
            return [p.hex(Z.ZFREECNT)]
        if ev[0] == 'hdr' and ev[2] == Z.ZACK and st['state'] == 'free':
            st['free'] = Z.value(ev[3])
            return [p.hex(Z.ZCOMPL)] + sz_next(st)
        return None
    s, root, rc = run([('NOTE.TXT', note)], freecnt, fixture=dict(free_bytes=0x01234567))
    ok(s, rc, 'script_receive_freecnt')
    ck.ok('script_receive_freecnt', s.peer.note.get('free') == 0x01234567 and got(root, 'NOTE.TXT') == note,
          s.peer.note.get('free'))

    # zr_init: ZCOMMAND fails the session; ZRQINIT five times ends it as a success with nothing received.
    def command(st, ev):
        return [st['peer'].hex(Z.ZCOMMAND)] if ev[0] == 'hdr' and ev[2] == Z.ZRINIT else None
    s, root, rc = run([('NOTE.TXT', note)], command)
    failed(s, 'script_receive_zcommand')
    ck.ok('script_receive_zcommand', got(root, 'NOTE.TXT') is None and len(hdrs(s, Z.ZRINIT)) == 1)

    def rqinit(st, ev):
        return [st['peer'].hex(Z.ZRQINIT)] if ev[0] == 'hdr' and ev[2] == Z.ZRINIT else None
    s, root, rc = run([('NOTE.TXT', note)], rqinit)
    ck.ok('script_receive_rqinit', s.get('aspect_failure_flag') == 0 and s.get('zm_transfer_status') == 0
          and len(hdrs(s, Z.ZRINIT)) == 5 and not s.opened and not s.wire.endswith(CANCEL), (s.statuses, hdrs(s, Z.ZRINIT)))

    # Data errors: five CAN in data (status 21), a ZFERR header and a subpacket cut short (status 1, ZRPOS,
    # then the rest).
    def cancel_in_data(st, ev):
        p = st['peer']
        if ev[0] == 'hdr' and ev[2] == Z.ZRPOS:
            return [p.bin(Z.ZDATA, Z.pos4(0), st['wide']), p.sub(noise[:1024], Z.ZCRCG, st['wide']), b'\x18' * 5]
        return None
    s, root, rc = run([('NOISE.BIN', noise)], cancel_in_data)
    failed(s, 'script_receive_zcan_data', REMOTE_CANCEL)

    def ferr(st, ev):
        return [st['peer'].hex(Z.ZFERR)] if ev[0] == 'hdr' and ev[2] == Z.ZRPOS else None
    s, root, rc = run([('NOISE.BIN', noise)], ferr)
    failed(s, 'script_receive_zferr')

    def cut_short(st, ev):
        p = st['peer']
        if ev[0] == 'hdr' and ev[2] == Z.ZRPOS and not st.get('cut'):
            st['cut'] = True
            return [p.bin(Z.ZDATA, Z.pos4(0), st['wide']), p.sub(noise[:1024], Z.ZCRCG, st['wide']),
                    p.sub(noise[1024:2048], Z.ZCRCG, st['wide'])[:300]]
        return None
    s, root, rc = run([('NOISE.BIN', noise)], cut_short)
    ok(s, rc, 'script_receive_cut_short', statuses=(TIMED_OUT,))
    ck.ok('script_receive_cut_short', got(root, 'NOISE.BIN') == noise and hdrs(s, Z.ZRPOS) == [0, 1024]
          and TIMED_OUT in s.statuses, (hdrs(s, Z.ZRPOS), s.statuses))

    # fclose fails at ZEOF: status 3, the error is counted, ZFERR is set as the next init frame and the
    # session fails.
    s, root, rc = run([('NOTE.TXT', note)], fixture=dict(fail_close=True))
    failed(s, 'script_receive_close_fails', 3)
    ck.ok('script_receive_close_fails', s.get('zr_init_frame_type') == Z.ZFERR and s.get('transfer_error_count') == 1,
          (s.get('zr_init_frame_type'), s.get('transfer_error_count')))

    # The flow gate drops RTS around each disk write.
    s, root, rc = run([('NOISE.BIN', noise)], setup=dict(transfer_flow_gate=1))
    ok(s, rc, 'script_receive_flow_gate')
    rts = [c[1] for c in s.calls if c[0] == 'rts']
    ck.ok('script_receive_flow_gate', got(root, 'NOISE.BIN') == noise and rts == [0, 1] * 5, rts)

    # Timing at 300 baud across midnight: the elapsed time wraps at 0x1800b0 and the rate is
    # (bytes * 182 / ticks) / 10. Below 4800 baud zm_start_timer means to move the start back 1200/baud ticks,
    # but its divide has the operands swapped (baud / -1200), so at 300 baud nothing moves.
    def slow(st, ev):
        if ev[0] == 'hdr' and ev[2] == Z.ZRPOS:
            out = sz_stream(st, Z.value(ev[3]))
            return [x for item in out for x in (item, ('gap', 9))]
        return None
    s, root, rc = run([('NOISE.BIN', noise)], slow, setup=dict(config_baud_index=0),
                      fixture=dict(tick_base=Session.DAY - 40))
    ok(s, rc, 'script_receive_midnight')
    start, end = s.get('transfer_start_time', 4), s.get('transfer_end_time', 4)
    elapsed, rate = s.get('zm_elapsed_ticks', 4), s.get('zm_bytes_per_second', 4)
    ck.ok('script_receive_midnight', got(root, 'NOISE.BIN') == noise and end < start
          and elapsed == end - start + Session.DAY and rate == len(noise) * 182 // elapsed // 10
          and start == s.tick_reads[0] and [a[:2] for f, a in s.printed if f == 0x79d0][-1] == [rate, 0],
          (start, end, elapsed, rate, s.tick_reads[:3]))

    # At 2400 baud the swapped divide gives 2400 / -1200 = -2: the start moves back two ticks (1200/2400
    # would have been none).
    s, root, rc = run([('NOTE.TXT', note)], setup=dict(config_baud_index=2))
    ok(s, rc, 'script_receive_timer_2400')
    ck.ok('script_receive_timer_2400', s.get('transfer_start_time', 4) == (s.tick_reads[0] - 2) & 0xffffffff,
          (s.get('transfer_start_time', 4), s.tick_reads[:3]))

    # A long file (200,000 bytes) from sz: offsets beyond 64K.
    s, root = b.scenario('receive')
    (root / 'peer/long.bin').write_bytes(LONG)
    rc = b.run(s, root, ['sz', '-q', 'long.bin'], receive=True)
    ck.ok('receive_long', rc == 0 and s.get('aspect_failure_flag') == 0 and got(root, 'LONG.BIN') == LONG
          and s.get('zr_position', 4) == len(LONG), (rc, s.statuses))


def prompt_scenarios(b, ck, files):
    """The file prompt of zm_transfer_entry (no file named): Escape, an empty answer, a name with no match."""
    for label, answers in (('prompt_escape', [None]), ('prompt_empty', [''])):
        s, root = b.scenario('send')
        s.prompts = list(answers)
        b.run(s, root, prompt=True)
        ck.ok(label, not s.wire and not s.statuses and not s.prompts and s.get('zm_direction') == 1
              and [c[0] for c in s.calls] == ['screen_find_filename', 'window_save', 'write', 'write', 'edit',
                                              'window_restore'], s.calls)

    # A name that matches nothing: beep, message, a second prompt; then the send, with one ZRPOS mid-file so
    # that the status line shows the send position.
    def once(st, ev):
        if ev[0] == 'data' and st['state'] == 'data' and not st.get('rpos'):
            st['rpos'] = True
            st['state'] = 'skip'
            return [st['peer'].hex(Z.ZRPOS, Z.pos4(0))]
        return None
    s, root = b.scenario('send', config_zm_send_option=3)
    (root / 'disk/SEND/NOTE.TXT').write_bytes(files['NOTE.TXT'])
    s.prompts = ['SEND\\NOPE.TXT', 'SEND\\NOTE.TXT']
    s.screen_name = 'NOTE.TXT'
    rc = b.run(s, root, prompt=True, script=(rz_script, once))
    ck.ok('prompt_retry', rc == 0 and s.peer.note['files'] == {'note.txt': files['NOTE.TXT']} and not s.prompts
          and ('beep', ()) in s.calls and ('write', (0xc07, 0x2a2e)) in s.calls and s.get('zm_direction') == 1
          and s.statuses == [BAD_CRC] and s.get('aspect_failure_flag') == 0, (s.statuses, s.calls[:14]))


# --- Records -----------------------------------------------------------------------------
SESSION_28 = ['zm_transfer_entry', 'zm_select_status_window', 'zm_show_file_estimate', 'zm_report_failure',
              'zm_report_success', 'zm_update_progress', 'zm_show_status', 'zm_clear_file_status', 'zm_start_timer']


def instructions(unit):
    """Instruction addresses per function, from the source's L_xxxx labels."""
    text = (ROOT / 'reconstruction/zmodem' / (unit + '.asm')).read_text()
    out, current = {}, None
    for line in text.splitlines():
        m = re.match(r'^([a-z]\w*):\s*$', line)
        if m:
            current = m[1]
            out[current] = []
            continue
        m = re.match(r'^L_([0-9a-f]{4}): (?!db |dw )', line)
        if m and current:
            out[current].append(int(m[1], 16))
    return out


def provenance(b):
    units = {u['overlay']: u for u in json.loads((ROOT / 'reconstruction/zmodem/provenance.json').read_text())['units']}
    rows = []
    for unit, names in (('common', SESSION_28), ('send', None), ('receive', None)):
        s = b.units['send' if unit == 'common' else unit]
        overlay = {'common': 28, 'send': 29, 'receive': 30}[unit]
        org = s.units[unit][0]
        listing = instructions(unit)
        for name in names or sorted(s.units[unit][2], key=lambda n: s.units[unit][2][n]):
            start, _ = s.extent(name)
            raw = s.function_bytes(name)
            body = [start] + listing[name]
            ran = set()
            for session in b.units.values():
                ran |= session.ran(body)
            rows.append(dict(name=name, overlay=overlay, address='0x%04x' % start,
                             file_offset=units[overlay]['file_offset'] + start - org, bytes=len(raw),
                             sha256=hashlib.sha256(raw).hexdigest(), instructions=len(body),
                             executed_instructions=len(ran)))
    return rows


def main():
    for name, digest in ORIGINAL_DS.items():
        assert hashlib.sha256(DS_CONSTANTS[name][1]).hexdigest() == digest, name
    ck = Checks()
    b = Bench()
    files = payloads(random.Random(0x2930))
    started = time.time()
    only = sys.argv[sys.argv.index('--only') + 1].split(',') if '--only' in sys.argv else None
    for name, fn in (('send', send_scenarios), ('receive', receive_scenarios),
                     ('script_send', scripted_send_scenarios), ('script_receive', scripted_receive_scenarios),
                     ('prompt', prompt_scenarios)):
        if only is None or name in only:
            fn(b, ck, files)
    if only is not None:
        print('%d checks in %d scenarios (partial run, nothing recorded)' % (ck.count, b.count))
        for group, n in sorted(ck.groups.items()):
            print('  %-36s %d' % (group, n))
        return
    elapsed = time.time() - started
    functions = provenance(b)
    used = sorted(set(b.units['send'].services) | set(b.units['receive'].services))
    sources = ['reconstruction/zmodem/common.asm', 'reconstruction/zmodem/send.asm', 'reconstruction/zmodem/receive.asm',
               'reconstruction/transfer_blocks/crc_update.asm', 'reconstruction/transfer_blocks/crc_finish.asm',
               'src/aspect/long_arithmetic.asm', 'reconstruction/gaps/resident.asm', 'standalone/zmodem_native.py',
               'standalone/zmodem_session.py', 'standalone/zmodem_script.py', 'standalone/check_zmodem_native_sessions.py']
    result = dict(
        check='zmodem-native-sessions',
        peer='lrzsz 0.12.20 rz and sz (pinned toolchain)',
        checks=ck.count,
        scenarios=b.count,
        groups=ck.groups,
        fixtures=used,
        ds_constants={k: dict(address='0x%04x' % DS_CONSTANTS[k][0], bytes=len(DS_CONSTANTS[k][1]), original_sha256=v)
                      for k, v in ORIGINAL_DS.items()},
        functions=functions,
        executed_instructions=sum(f['executed_instructions'] for f in functions),
        instructions=sum(f['instructions'] for f in functions),
        sources={s: hashlib.sha256((ROOT / s).read_bytes()).hexdigest() for s in sources},
        findings=[
            'The original sender and receiver complete batches with lrzsz in both directions, CRC-16 and CRC-32, '
            'with and without escaped control characters, and recover from line noise through ZRPOS.',
            'The sender sends the ZMODEM file information as length, octal mtime, mode 0, serial 0, files left and '
            'bytes left. The mtime is the DOS date and time taken as UTC (no time zone), to two seconds.',
            'The receiver converts the sender\'s mtime back to a DOS date and time, also as UTC, and applies it only '
            'when the set-timestamp option is on.',
            'Send option 0 asks the receiver to protect existing files (ZMPROT), 3 to overwrite them (ZMCLOB) and 2 '
            'for crash recovery (ZCRESUM).',
            'Receive: an existing file is skipped (status 19) unless the existing-file option allows overwrite or '
            'resume; resume opens the file for append and asks for data from its length (status 22). A file larger '
            'than the free space is skipped with status 20; a short write ends the session with status 20.',
            'A silent line ends the send after 12 ZRQINIT headers and the receive after 5 ZRINIT headers.',
            'Escape and carrier loss abort through longjmp to zm_transfer_entry, which closes the file, sends the '
            'cancel string and reports failure.',
            'Sender failures that return instead of longjmp (CANs before ZRINIT, ZCAN as the first header, a refused '
            'attention string, a seek beyond the file) leave the send file open.',
            'ZCRC: the count in the ZRPOS position selects crc32 of the first count-1 bytes; 0 or more than the file '
            'means the whole file.',
            'The sender halves its block to 512 after repeated ZRPOS for one offset and counts only the first as an '
            'error; one lost ZACK to ZCRCW ends the session (status 21). ZSKIP mid-file closes the file twice; '
            'ZRINIT mid-file counts the file as sent. Its ZNAK after a bad ZEOF reply carries the old position.',
            'After ZSINIT with ESCCTL the receiver drops unescaped control characters, beginning with the ZSINIT '
            'data itself.',
            'An odd-length subpacket short of the declared end makes the receiver discard the next one and rewind. '
            'The length test also runs on the discarded packet, so an always-odd sender has every resent packet '
            'discarded until the retry count runs out (12 errors, status 0x80).',
            'zm_start_timer means to move the start back 1200/baud ticks below 4800 baud, but its divide has the '
            'operands swapped (baud / -1200): nothing at 300 baud, one tick at 1200, two at 2400.',
            'A failing close on receive shows status 3, counts an error and sets ZFERR as the next init frame, but '
            'the session fails before any ZRINIT carries it.',
        ],
        scope='Overlays 29 and 30 and the session code of overlay 28 (entry, file estimate, progress, status and '
              'timer), from exact source with declared fixtures for DOS, C library, screen and UART services. '
              'Every instruction of these functions runs. Not covered: real DOS file and screen services and a '
              'real UART (the sessions run under emulation with fixtures).',
    )
    text = json.dumps(result, indent=1) + '\n'
    (OUT / 'sessions.json').write_text(text)
    shutil.rmtree(WORK)
    if '--record' in sys.argv:
        RESULT.write_text(text)
    else:
        committed = json.loads(RESULT.read_text()) if RESULT.exists() else {}
        strip = lambda rows: [{k: v for k, v in r.items() if k != 'executed_instructions'} for r in rows]
        stale = [k for k in ('checks', 'groups', 'sources', 'ds_constants') if committed.get(k) != result[k]]
        if strip(committed.get('functions', [])) != strip(functions):
            stale.append('functions')
        assert not stale, 'docs/validation/zmodem-native-sessions.json is stale (%s); rerun with --record' % ', '.join(stale)
    print('zmodem native sessions: %d checks in %d scenarios, %d functions, %d of %d instructions run (%.0fs)'
          % (ck.count, b.count, len(functions), result['executed_instructions'], result['instructions'], elapsed))
    for group, n in sorted(ck.groups.items()):
        print('  %-36s %d' % (group, n))


if __name__ == '__main__':
    main()
