# Native ZMODEM evidence

This report describes the original PCPlus 2.01 ZMODEM overlays: static REA
evidence for all three, an executed, tested framing layer for overlay 28, and
whole sessions of the send and receive state machines (overlays 29 and 30)
against lrzsz. The overlays are exact source in
[`reconstruction/zmodem/`](../reconstruction/zmodem) (see
[RECOVERY_COVERAGE.md](RECOVERY_COVERAGE.md)). Nothing here is linked into a
product. The maintained wire codec is an independent source implementation;
these observations establish original responsibilities and useful comparison
cases, rather than an instruction to preserve every original quirk.

## Tested framing layer (overlay 28)

`standalone/check_zmodem_native_framing.py` (`make test-zmodem-native`) runs the
original overlay 28 framing routines on a CPU emulator and checks them against
two oracles. It needs no original executable.

- **What runs.** `standalone/zmodem_native.py` builds one flat code segment
  from exact sources only, each at its original address:
  - the lifted overlay 28;
  - the recovered CRC16 helpers (resident 5c42/5c5c, `reconstruction/transfer_blocks`);
  - the long-shift helpers (`src/aspect/long_arithmetic.asm`);
  - every resident gap section.
- **Fixtures.** Hardware and screen services are hooks at their original
  addresses with the original's stack convention:
  - UART transmit records the wire;
  - UART receive replays a script, which may include silent gaps;
  - each keyboard poll advances the BIOS tick at 0:046c, so timeouts run the
    original's own timing loop;
  - the status line records codes;
  - `crt_longjmp` ends the call as an abort.

  Any other unloaded address traps. DS constants are re-authored: the CCITT
  and CRC-32 tables, the hex digits, the cancel string and the baud table. The
  check verifies their SHA-256 against hashes recorded from the original.
- **Oracles.**
  - An independent Python model of Forsberg's framing must match the
    original's output byte for byte.
  - The maintained codec (`src/transfer/zmodem_wire.c`) must decode
    everything the original sends, and the original must decode everything
    the maintained encoder sends.
- **Scope.** 5,619 checks over 24 functions:
  - every byte value through the quoter, with and without control escaping,
    after `@` and otherwise;
  - hex, CRC16 and CRC32 headers, including bytes that need quoting;
  - data subpackets of 0 to 1,024 bytes with all four endings at both CRC
    widths;
  - header hunting through garbage, CRC damage, overlong data, remote cancel,
    timeouts, local Escape and carrier loss.

  The run executes 1,270 of those functions' 1,333 instructions. Most of the
  rest are the stack cleanup after `crt_longjmp`, which never returns. Each
  function's original range and hash are in
  [docs/validation/zmodem-native-framing.json](validation/zmodem-native-framing.json).

What the run establishes:

- **Quoting** is exactly Forsberg's `zsendline` set:
  - always: ZDLE, DLE, XON and XOFF, plus DLE, XON and XOFF with the high bit;
  - CR and CR|0x80 when the previous byte's low seven bits are `@`;
  - every control character when control escaping (DS:d006) is set.

  ZDLE|0x80 (0x98) and 0xff go out unquoted. The maintained codec is stricter:
  it quotes 0x98 and sends 0xff as ZRUB1 for Telnet peers. The original
  decodes both, so this is not an interoperability problem. After a quoted
  byte, the remembered last byte (DS:9002) is the transmitted form (byte XOR
  0x40).
- **Hex headers** end CR, 0x8a, then XON except after ZACK and ZFIN. The
  maintained encoder ends with a plain LF. Each decoder accepts the other's
  form.
- **The receiver**:
  - drops raw XON and XOFF of either parity outside escapes, and every raw
    control character when control escaping is on;
  - after a header CRC, consumes the CR and LF of a hex header;
  - records the frame style (DS:d112) and, for CRC32 headers, 0x43 in DS:9000;
  - assembles the four position bytes, low first, into DS:cb58.
- **Errors**:
  - A header or data CRC error adds to the error count (DS:cd8a), shows
    status 6 and returns ERROR. Data longer than the buffer is handled the
    same way.
  - A data timeout shows status 1 and returns TIMEOUT. A timeout while hunting
    for a header returns TIMEOUT without a status.
  - Five CAN return ZCAN (16), and show status 21 inside data.
  - Local Escape aborts the session through `longjmp` with status 11. It is
    polled every 128 bytes while sending and on every receive wait. Carrier
    loss aborts with status 15 when the relevant check is enabled.
- **Timing**: a read with timeout *n* (DS:39ee for most reads) waits 2*n*+1
  BIOS tick changes, about 0.11 s per unit.

## Tested sessions (overlays 29 and 30)

`standalone/check_zmodem_native_sessions.py` (`make test-zmodem-sessions`) runs
complete transfers. The original sender runs against lrzsz `rz`, and lrzsz `sz`
runs against the original receiver. lrzsz 0.12.20 comes from the pinned
toolchain and is an independent implementation. Where lrzsz cannot be made to
misbehave, a scripted peer (`standalone/zmodem_script.py`) takes its place. It
decodes what the overlay sends with its own Forsberg-based decoder and answers
from a Python script. It shares no code with the overlay or the maintained
codec. The check needs no original executable and takes about a minute.

- **What runs.** `standalone/zmodem_session.py` extends the framing harness:
  - Overlay 28 and either overlay 29 or overlay 30 are loaded at their
    original addresses.
  - Every long-arithmetic unit is loaded at its original address.
  - The session starts at `zm_transfer_entry(filespec, receive)`, as the
    transfer menu does.
- **Fixtures.** The following are declared fixtures with the original's stack
  conventions:
  - the C library and DOS services the overlays call: file I/O on a scratch
    directory, find-first/next, free space, setjmp/longjmp, sprintf and
    string routines;
  - the screen, sound and clock routines;
  - the UART, coupled to the peer through pipes.

  A BIOS tick passes only when the peer has been silent for a short real-time
  wait, so the original's timeouts work without making runs slow. The status
  routine still runs as original code; the harness only observes its argument.
  Re-authored DS constants are checked against hashes from the original:
  - the buffer pointer table;
  - the `fopen` modes;
  - the ZFILE format string;
  - the month-length table.
- **Scope.** 173 checks in 65 scenarios. Each scenario checks:
  - the files on both sides;
  - the timestamps;
  - the status codes shown;
  - the error count, transfer status and failure flag;
  - the peer's exit status.

  The scenarios cover:
  - batches at CRC-32 and CRC-16, including an empty file, every byte value and
    a file dense in ZDLE and flow-control bytes;
  - escaped control characters, requested by either side;
  - a 2 KB sliding window;
  - line noise in each direction;
  - skip, overwrite and crash recovery;
  - too little disk space and a short write;
  - no matching files and a silent peer;
  - local Escape and carrier loss in each direction;
  - 200,000-byte files each way (offsets beyond 64K);
  - the interactive file prompt: Escape, an empty answer, and a name with no
    match followed by one that matches.

  The scripted peer adds:
  - ZCRC requests;
  - ZCHALLENGE, ZCOMMAND, ZCOMPL, ZFREECNT and repeated ZRQINIT;
  - stale, missing and repeated ACKs and ZRPOS, including two ZRPOS in one
    burst;
  - wrong ZDATA and ZEOF offsets;
  - corrupt and odd-length subpackets;
  - ZSINIT with an attention string and ESCCTL;
  - ZCAN, ZFERR and a session cut short;
  - every reply to the final ZEOF and ZFIN;
  - a failing close;
  - the flow gate;
  - the timer at 300 baud across midnight and at 2400 baud.

  The run covers 39 functions: all of overlays 29 and 30 and nine session
  functions of overlay 28. Every one of their 2,896 instructions runs. Live
  sessions are timing dependent, so the count is reported but not compared. Ranges and hashes are in
  [docs/validation/zmodem-native-sessions.json](validation/zmodem-native-sessions.json).

What the runs establish:

- **Batches.** Both directions complete batches with lrzsz at CRC-16 and
  CRC-32, with and without control escaping. Both recover from line noise
  through ZRPOS: status 6 is shown and the error count rises. Empty files and
  1K-aligned files transfer correctly.
- **CRC width.** The receiver offers CRC-32 unless the configuration turns it
  off (DS:1fba). The sender uses CRC-32 when it is offered and the same option
  allows it.
- **File information.** ZFILE carries the name, then a field string in this
  order:
  - length;
  - mtime in octal;
  - mode 0 and serial 0;
  - files left;
  - bytes left.

  The mtime is the DOS date and time converted with no time-zone adjustment,
  so a DOS local time is sent as if it were UTC, to two seconds. Dates checked
  include 29 February 2000 and 31 December 1999.
- **Timestamps on receive.** The receiver converts the mtime back the same
  way. It sets the file's date only when the set-timestamp option (DS:1fb2) is
  on.
- **Send option (DS:1fb6).** The value sets the management flags the sender
  asks for:
  - 0 asks the receiver to protect existing files (ZMPROT); the receiver
    answers ZSKIP, status 19 is shown, and the next file is still sent;
  - 3 asks the receiver to overwrite (ZMCLOB);
  - 2 asks for crash recovery (ZCRESUM); the sender then starts at the
    receiver's ZRPOS and shows status 22.
- **Existing files on receive (DS:1fb4).** An existing file is skipped (status
  19), and the skip counts as success. It is not skipped in these cases:
  - Overwriting is allowed and the sender asks for it: the file is opened
    `wb`.
  - The sender asks for resume, or the option is 2: the file is opened `ab`
    and data is requested from its length, with status 22.
- **Disk space.** The receiver compares the advertised length with free disk
  space:
  - a file that does not fit is skipped with status 20;
  - a write that falls short ends the session with status 20 and a cancel.
- **No answer.** A silent line ends a send after 12 ZRQINIT headers (status 1)
  and a receive after 5 ZRINIT headers. No match for the filespec shows status
  13.
- **Aborts.** Every abort goes back through `longjmp` to `zm_transfer_entry`:
  - local Escape (status 11);
  - carrier loss (status 15);
  - a disk error.

  Each abort closes the open file, sends the cancel string, sets the failure
  flag (DS:d124) and sets transfer status 0x80.

What the scripted peer establishes:

- **ZCRC.** The sender answers ZCRC with a binary ZCRC header. The count in the
  request's position field selects the CRC-32 of the first count−1 bytes. A
  count of 0, or one larger than the file, means the whole file.
- **Sender handshake.** In `zs_init`:
  - ZCHALLENGE is answered with ZACK echoing the value;
  - ZCOMMAND is answered with ZRQINIT;
  - ZRQINIT carrying ZCOMMAND is ignored;
  - any other unknown header gets a hex ZNAK.

  A nonzero receiver buffer size makes the sender use ZCRCW subpackets
  (stop-and-wait). A bad header or ZNAK in reply to ZFILE resends ZFILE.
- **Attention string.** The sender's attention string is at DS:39f2 and is
  empty as shipped.
  - The sender sends ZSINIT when the string is non-empty. It also sends one
    when it escapes control characters and the receiver has not asked for
    that.
  - The ZSINIT goes as hex, with the ESCCTL flag, when the sender escapes
    controls, and as binary otherwise.
  - After 11 unanswered ZSINITs the sender stops with status 10.

  The receiver stores the string at DS:a561 and sends it on every rewind. In
  `zr_send_attention`, byte 0xdd sends a break and shows a status message,
  byte 0xde waits one second, and any other byte is sent as is.

  After ZSINIT with ESCCTL the receiver drops unescaped control characters,
  starting with the ZSINIT data itself.
- **Repeated ZRPOS.** After repeated ZRPOS for one offset the sender halves
  its block to 512 bytes, then grows it back. It counts only the first as an
  error; the rest answer the ZCRCW that follows each restart. Junk on the line
  (XON and XOFF included) forces ZCRCW after three bytes. A stale ZACK is
  ignored. Two ZRPOS in one burst are both counted: the sender finds the
  second while draining its input.
- **Lost ACK.** One lost ZACK to a ZCRCW ends the session with status 21.
- **Final handshake.**
  - ZEOF answered with ZACK is resent.
  - ZEOF answered with ZNAK is answered with a ZNAK carrying the old
    position.
  - ZFIN answered with ZNAK is resent.
  - A silent line after ZFIN still counts as success, without "OO".
- **Mid-file headers.** ZSKIP mid-file closes the file twice. ZRINIT mid-file
  closes it and counts it as sent.
- **Files left open.** These sender failures return instead of using
  `longjmp`, and leave the send file open:
  - CANs before ZRINIT;
  - ZCAN as the first header;
  - a refused attention string;
  - a ZRPOS beyond what `fseek` accepts (status 4).
- **Receiver handshake.** In `zr_init`:
  - ZSINIT is answered with ZACK 1, or ZNAK if its data is bad;
  - bad ZFILE data gets ZNAK;
  - ZFREECNT gets ZACK with the free space;
  - ZCOMPL is passed over;
  - ZCOMMAND ends the session;
  - five ZRQINITs end it as a success.
- **Receiver data.** In `zr_receive_data`:
  - ZDATA at the wrong offset clears the input, sends the attention string
    and asks again with ZRPOS;
  - ZEOF at the wrong offset is ignored;
  - ZCRCQ is answered with ZACK; ZCRCW with ZACK and XON;
  - ZCAN in the data ends the session with status 21.
- **Odd lengths.** An odd-length subpacket that ends short of the declared
  length makes the receiver discard the next subpacket and rewind with ZRPOS.
  The length test also runs on the discarded subpacket. If that one is odd as
  well, the first subpacket of the resent stream is thrown away too, even
  though it is the data that was asked for. An always-odd sender therefore
  gets every restart rejected until the retry count runs out: 12 errors, then
  failure with status 0x80.
- **Close failure.** When `fclose` fails at ZEOF, status 3 is shown, the
  error is counted and ZFERR is set as the next init frame. The session fails
  before any ZRINIT carries it.
- **Timer.** Below 4800 baud, `zm_start_timer` means to move the start time
  back 1200/baud ticks. Its long divide has the operands swapped and computes
  baud / −1200 instead: no change at 300 baud, one tick at 1200, two at 2400.
  Elapsed time wraps at midnight (0x1800b0 ticks). The rate is
  (bytes × 182 / ticks) / 10.

Not covered:
- real DOS file and screen services and a real UART. The sessions run under
  emulation with fixtures. A run on real DOS with a real UART was not
  practical here.

## Artifact identity and coordinates

The original executable SHA-256 recorded by
`analysis/pcplus-overlay-entry-images/manifest.json` is
`6401ccfddaf3aa5fe923ddeb5a76423b9216880dff6be2891e38ffcce8716904`.
The following synthetic analysis images incorporate the resident image, active
overlay parents and overlay32. Their hashes were independently recomputed from
local image bytes during this review. They are analysis inputs only and were
never executed.

| Overlay | Parent chain | Original overlay file offset / bytes | Analysis image SHA-256 |
|---|---|---|---|
| 28 | 28 | 141216 / 4688 | `c447368de641e667a975ae8b4fcfcb25910b99637e7e4deae23d38d689905971` |
| 29 | 28,29 | 145904 / 3360 | `37085362aadf9d1670c910bb02fd9d9b94d640cf563b48eddfc81b2d7531f5c1` |
| 30 | 28,30 | 149264 / 2448 | `f8eff0d71e5a42be1678a1c6d603a749f31131d4c563280468eafb7385180d71` |

Functions use the saved Ghidra linear address coordinate: 0x1d0d0 corresponds to
resident-relative 0xd0d0, and 0x1e320 to relative 0xe320. Overlay29 and overlay30
occupy the same address window and must always be qualified by image identity.
The manifest gives their overlay-relative starts as 53456 and 58144 respectively.
Addresses are not direct original EXE file offsets.

Evidence was reused from `analysis/pcplus-overlay-anchored-{28,29,30}/`;
`evidence-bundle.json` retains 66, 36 and 32 records respectively. The providers
are REA/Ghidra 12.1.2, x86 real mode, analysis profile
`3cd9d21bc233a2347f0fed1a0c26c0e45668a7f3052b5e412f5c16e41c7e55dd`.
Retained subject paths name the earlier `/home/bstar/projects/DOS/analysis/`
location; image digests establish identity after repository relocation. No new
session or provider operation was required. The empty bundle unknown lists do
not establish that all behavior is understood.

## Observed structure

Overlay28 owns common framing, quoting, CRC dispatch, timed byte input and
transfer progress/state initialization. Overlay29 implements sending; overlay30
implements receiving. These responsibility names are analyst interpretations of
the explicit frame constants, data direction and file-service calls below.
Pseudocode is generated, not recovered original source. Segmented far-call
signatures and compiler helper arguments can be imperfect; retained `.asm`
listings are available beside each function for instruction-level checking.

Each row cites the complete pseudocode Evidence ID and canonical address. Its
local file is `analysis/pcplus-overlay-anchored-N/functions/ADDRESS.c`; the
corresponding `-c.json` and bundle retain full provenance and limitations.

| Overlay / address | Static observation | Evidence ID |
|---|---|---|
| 28 / `0x1d0d0` | Common entry: initializes transfer globals, sets initial subpacket size 0x400, dispatches by direction, restores UI state. | `ev_e4ab98ab2374306446b1af8f9a83f300404f92b0e6db9438763207c743887c6e` |
| 28 / `0x1d6a9` | Binary header writer: emits 2a 18 then A or C; frame type and four bytes enter CRC and quoting. | `ev_defc7a0eb1735474fc3fabcc1e3a1148098c9f12b64bef2577157eba30ac290e` |
| 28 / `0x1d72c` | CRC32 header writer: initial ffffffff, complement, four low-byte-first quoted CRC bytes. | `ev_e41973fd80b7512aaf47a79bc9e89aa83899b3de6e5353a149f873647f1e28da` |
| 28 / `0x1d7a5` | Hex header writer: emits 2a 2a 18 42, five bytes and CRC16 as hex, CR 8a, XON except types 3/8. | `ev_8c5afab31c0220ddea9bd1900a49170dda76d3b8e6db1cf240369ab1347159ce` |
| 28 / `0x1d841` | CRC16 data writer and CRC32 dispatch: payload then 18/frameend; frameend enters CRC; XON for 6b. | `ev_06de24a497acfa94a5bd2b06e35dd8da9ab3c7391f08dcdaed2bfc243c1af80a` |
| 28 / `0x1d8f1` | CRC32 data writer: payload plus terminator, complemented CRC in low-byte-first order. | `ev_a65ced5e14b4ca6375843d0c303d905f726b269f28f3f5fd3518e33df9ad5c52` |
| 28 / `0x1dbdf` | Header scanner: recognizes A/B/C, scans padding, converts four received bytes to position, detects cancellation. | `ev_76036ec5857604d0527e0c2c8adb55227beb71cb87dd12750f965407f415316c` |
| 28 / `0x1dd7d` | Binary CRC16 reader: type plus four bytes plus two CRC bytes; accepts zero residue. | `ev_5bd8031c91853843c6afbf178e22aa9335feece3d852f7583fbedb1d883cfbb4` |
| 28 / `0x1de12` | Binary CRC32 reader: type plus four bytes plus four CRC bytes; accepts debb20e3 residue. | `ev_b95fc03e3cc579102fa4a71c808f0e7089c8c20d3da9974b48b7dd3784c53368` |
| 28 / `0x1da98` | CRC32 data reader: distinguishes terminator tokens, checks debb20e3 residue, reports payload count. | `ev_02c710793b00ca66db08e78c95c1abf8043a120ba5bed33f300f1261efea3bba` |
| 28 / `0x1df93` | Byte quoting: ZDLE/control escaping, ESCCTL state and conditional CR/8d after @/c0. | `ev_8ba22609d3e09e45bdb42799d6a754e3b8600f908f30d2ba51fba2459b34abf1` |
| 28 / `0x1e061` | Byte decoder: flow-byte filtering, ZRUB0/1, XOR40 decoding, 100-bit tagged terminators and cancellation. | `ev_3ba095d08d09cfe7078eb0d6f8a27244c8d1c22ef36aa3c42d480e506b74cfa8` |
| 28 / `0x1e13a` | Parity-stripped header input: preserves CR/LF while filtering flow/control bytes. | `ev_5cc63578220d2ceb73485783c1760470904d3c22d1b27a8091fe95385f65677e` |
| 28 / `0x1e2ae` | Timed receive: BIOS tick changes, Esc cancellation and carrier test; no timeout unit claimed here. | `ev_5f2eb71d7bd566c55b58251cfadc8a7103e9ae137afa1a9eb410912923528d8c` |
| 29 / `0x1e69c` | Sender init: parses ZRINIT flags/buffer; CANFC32 and ESCCTL; answers ZCHALLENGE with ZACK. | `ev_b1e782339e069f5f1aab480798650b16c383a7610620aa19bf7be5725d59d951` |
| 29 / `0x1e7a7` | Sender optional ZSINIT: attention string plus ZCRCW, then await ZACK; hex header for ESCCTL. | `ev_78ea2a2d47b35e01d4f765f7c7c36eab3a6ffd04ebbd45e83e344e5d2529b203` |
| 29 / `0x1e828` | Sender ZFILE handshake: sends metadata, handles ZRPOS seek, ZSKIP, ZCRC and terminal responses. | `ev_6cb8f1d519bde984b6082a012826c7af04fffd06737e47c26e53d4eaeb4571dd` |
| 29 / `0x1e99a` | Sender data state: ZDATA, ZCRCG/Q/W selection, reverse-channel sampling/window waits, ZEOF and recovery. | `ev_b40ea3704cb45a1ce2e03f1fc0397c1e23609e7c063273478d8970d3306a310c` |
| 29 / `0x1ecfe` | Sender response/recovery: updates ACK position, seeks on ZRPOS, reduces block size after repeated same-position requests. | `ev_01c4106830d856a50818106dabb2680fb826397b8e92aca427c1744d92c16c8e` |
| 29 / `0x1ee00` | Sender cleanup: ZFIN exchange then raw OO. | `ev_8f222b857980df01c96d0402330b9c86de23323ccdf98bdd2d1a7af5d40515b2` |
| 30 / `0x1e391` | Receiver file setup: parses decimal length/octal time, evaluates existing-file options and free-space path. | `ev_b0ba3fa36f252e3de053b3091bba94ba99f0e71b64ffc31443325b75513d874a` |
| 30 / `0x1e5df` | Receiver init: emits ZRINIT (07 plus optional 20/40), handles ZSINIT/ZFILE/ZFIN/free-space request. | `ev_e7d891a524f8c5f3a6c4fa3e2c1a6eb932ec06dd30f5ee6621b54e617049404d` |
| 30 / `0x1e582` | Receiver write service: writes accepted bytes and aborts if count differs. | `ev_e52569de95c05f056265cf1ce04b5a247623d665dfbbd7c07cc3395982b20af6` |
| 30 / `0x1e729` | Receiver data state: ZRPOS, ZDATA offset validation, four subpacket endings, ACKs, bounded recovery and ZEOF offset match. | `ev_704a8b8e89452b2f2b169ba67ce53accd247b56171ef7ea69bfdb41d760297d8` |
| 30 / `0x1ea12` | Receiver file completion: close result and optional timestamp application. | `ev_d6402f93f9ae99c0011e8a02731a7d081c04909d33760149f17d343187f6de3b` |
| 30 / `0x1eaac` | Receiver cleanup: bounded ZFIN retries and wait for O. | `ev_3e1f07d98c8762ac36a5f8af078a0e3dc67b9cc6134a8d7cea79d57fcf61b442` |

## State and framing implications

The shared transmit mode at DS:8fea selects binary A/CRC16 versus C/CRC32;
DS:8ff2 records the active transmit data CRC mode. DS:d112 records received
header style, and DS:9000 tracks its CRC32 form. DS:d006 controls expanded
control escaping. DS:9002 stores the last transmitted byte for conditional CR
quoting. DS:cd26..cd29 holds four received header bytes; DS:cd2e..cd31 holds
four outgoing bytes. These names follow observed loads/stores, not original
symbols (28:1d6a9, 1d7a5, 1dbdf, 1df93).

The original uses CRC16 update/finalization helper calls at resident 5c42/5c5c.
They are recovered in `reconstruction/transfer_blocks`, and their DS:39fc table is
the CCITT polynomial table. Zero preset, high-byte-first transmission,
terminator coverage and zero receive residue are confirmed by execution above. CRC32 send paths preset all ones,
complement, and shift out the low byte first; readers explicitly compare residue
0xdebb20e3 (28:1d72c, 1d8f1, 1de12). The latter comparison was checked in
assembly at 0x1de92/0x1de99 as well as pseudocode, assembly Evidence
`ev_e0b206d02e481c73d1c8a1b3c97623ee217c54096cab6f8e4be67aa6dcba433a`.

The original hex writer emits CR followed by 0x8a, then XON except after ZACK
and ZFIN. Preserve receiver tolerance for parity-marked hex line endings. The
quote routine includes conditional CR/0x8d escaping after a byte whose low seven
bits equal @, as well as explicit ZDLE and negotiated control handling. The
receiver recognizes ZRUB0→0x7f, ZRUB1→0xff and all four frame endings. It tags
endings with 0x100 internally, so those values are parser events, not payload
bytes (28:1d7a5, 1df93, 1e061).

The sender tracks current data offset at DS:cb60/cb62 and last acknowledged
offset at DS:904e/9050. Incoming ZRPOS updates the file seek and offset state;
repeated requests for the same position eventually halve the block size above
0x20. ZACK matching is stricter when waiting at a frame boundary than during
streaming/window sampling (29:1ecfe). Initial/default subpacket size is 0x400;
negotiation and repeated-error paths can change it (28:1d0d0; 29:1e69c, 1ecfe).

The receiver tracks committed file offset at DS:9052/9054 and received payload
count at DS:d11a. It requests ZRPOS at the committed offset, verifies ZDATA's
position, advances/writes only accepted subpackets, acknowledges ZCRCQ/ZCRCW,
and accepts ZEOF only at the matching position. Receive advertised size and
mtime are held separately at DS:905e/9060 and cb64/cb66. Size metadata does not
replace the explicit final-offset test (30:1e391, 1e729, 1ea12).

## Inferences and unresolved behavior

- The original receiver advertises base ZRINIT F0=0x07, adding CRC32 bit 0x20
  unless configuration disables it and ESCCTL bit 0x40 when selected. This is
  a static outgoing-header construction, not a captured negotiated session
  (30:1e5df). It differs from modern Synchronet's default 0x23.
- Original sender ZCRC processing is present (29:1e828), but its decompiled loop
  decrements the count around byte acquisition in a way that warrants separate
  assembly/runtime validation for prefix lengths and zero meaning whole file.
  It should not be used as the sole CRC oracle.
- Receiver 30:1e729 has a special heuristic for an odd-length subpacket before
  the advertised file end: it records the previous position, then forces a
  later error/seek-back path. Its purpose and runtime consequences are unknown.
  Do not infer from this that baseline ZMODEM requires even-length subpackets.
- UI string meanings, attention-string special control operations,
  file-management modes, pathname policy and write-failure cleanup are only
  partly understood. The timeout unit is now measured (above); the timeout
  values the state machines choose are not yet.
- Overlay 28's framing layer and whole sessions of overlays 29 and 30 are
  executed and tested against lrzsz and a scripted peer (above). That includes
  long transfers, offsets beyond 64K, the odd-length heuristic and
  final-handshake failures. There is no capture from a real DOS run yet. No evidence here establishes ZedZap, variable headers,
  RLE, compression, encryption, ESC8 or remote command support.

## Independent implementation and validation boundary

Baseline maintained framing should follow the primary protocol and independent
peer checks. [Forsberg's protocol specification](https://gallium.inria.fr/~doligez/zmodem/zmodem.txt)
§§7–11 defines standard framing/handshake/recovery. Baseline subpackets are at
most 1024 bytes; 8192-byte ZedZap is an extension. Protocol constants alone do
not establish original extended-feature support.

Owned stock Synchronet is independently preserved under
`build/bbs-lab/synchronet/source/src/sbbs3/zmodem.{c,h}`, source commit
`9de2c48d0265b07e1a8406d8a55d31df4fad7ee8` in its provenance file. Its normal
protocol command uses `sexyz rz/sz` without `-8` in runtime `ctrl/file.ini:122`.
Source references include header/data encoding at zmodem.c:438/504/537/583/629,
receive decoding at 813/1068, capability parsing at 1555, and file receive
recovery at 2437/2507. This establishes a source reference and available native
peer; it does not claim a session was run during this review.

The repository-pinned nixpkgs revision in `nix/flake.nix` supplies independent
lrzsz 0.12.20. Its `rz` and `sz` are the peers in the session check (above).

High-value regressions suggested by the original are CR/0x8a hex framing,
conditional CR quoting, all four terminators, CRC16/CRC32 switching, ZRUB0/1,
fragmented escape sequences, stale ACKs, repeated same-position ZRPOS, wrong
ZDATA/ZEOF offsets, dropped acknowledgments, cancel versus quoted CAN payload,
empty files and odd lengths. The framing items (hex endings, conditional CR,
terminators, CRC switching, ZRUB0/1, cancel) are tested for overlay 28. Of the
session items, empty files and repeated ZRPOS under line noise are tested
against lrzsz. Stale ACKs, repeated same-position ZRPOS, wrong ZDATA/ZEOF
offsets, dropped acknowledgments and odd lengths are tested with the scripted
peer.
