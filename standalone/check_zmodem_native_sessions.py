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
disk space, a short write, a silent peer, local Escape and carrier loss.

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

RESULT = ROOT / 'docs/validation/zmodem-native-sessions.json'
WORK = OUT / 'sessions'
SPEC = 0xe800
LIMIT = 400_000_000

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

    def run(self, s, root, argv=None, receive=False, **peer):
        if argv:
            s.connect(argv, root / 'peer', log=root / 'peer.log', **peer)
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
    send_scenarios(b, ck, files)
    receive_scenarios(b, ck, files)
    elapsed = time.time() - started
    functions = provenance(b)
    used = sorted(set(b.units['send'].services) | set(b.units['receive'].services))
    sources = ['reconstruction/zmodem/common.asm', 'reconstruction/zmodem/send.asm', 'reconstruction/zmodem/receive.asm',
               'reconstruction/transfer_blocks/crc_update.asm', 'reconstruction/transfer_blocks/crc_finish.asm',
               'src/aspect/long_arithmetic.asm', 'reconstruction/gaps/resident.asm', 'standalone/zmodem_native.py',
               'standalone/zmodem_session.py', 'standalone/check_zmodem_native_sessions.py']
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
        ],
        scope='Overlays 29 and 30 and the session code of overlay 28 (entry, file estimate, progress, status and '
              'timer), from exact source with declared fixtures for DOS, C library, screen and UART services. '
              'Not covered: the interactive file prompt of zm_transfer_entry, ZCRC file comparison, the attention '
              'string, real DOS file and screen services, and a real UART.',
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
