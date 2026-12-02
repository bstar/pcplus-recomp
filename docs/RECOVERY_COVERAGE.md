# Recovery coverage (decompilation progress)

This measures how much of the original `PCPLUS.EXE` 2.01 code (SHA-256
`6401ccfd…`) has source in this repository that rebuilds the original bytes
exactly. Run it as an analyst step: it reads the local original and the REA
exports, both outside Git.

```sh
python3 reconstruction/coverage.py [--list-open N]   # writes docs/validation/recovery-coverage.json
```

## How it counts

- **What counts as recovered.** Any committed JSON record that names a byte
  range and the SHA-256 of the original bytes there. The tool finds the range in
  the original and accepts it only if the hash matches. This reads the dozen
  provenance schemas in use without per-module code. Hashed ranges from other
  programs (`PCKEYMAP`) and transfer payloads never match, so they are reported
  as unverified and not counted.
- **The unit.** One unit is one instruction that REA decoded in a function
  export: the resident image, plus each overlay's own functions from its
  anchored context. That is 1,409 functions and 54,685 instructions in total.
  A function counts as recovered when at least 90% of its instructions are.
- **Two levels.**
  - *Analysed* code is in named modules: ranges cited by a feature document,
    with names and tests.
  - *Lifted* code is in `reconstruction/gaps`, `reconstruction/overlays` and
    `reconstruction/zmodem`. It is exact, editable NASM, but most names are
    only addresses.

## Status (2026-12-01)

| Level | Instructions | Share |
| --- | --- | --- |
| Analysed modules | 19,737 | 36.1% |
| Analysed or lifted | 50,068 | **91.6%** |
| Still without source | 4,617 | 8.4%: Host-mode overlays 9, 10 and 11 only |

Host mode stays last ([F14](FEATURES.md)). Every other original function,
resident or overlay, now has source that reassembles to the original bytes.
No byte is claimed by two sources: a gap lift covers only bytes outside every
other verified range.

## The lifter

`reconstruction/lift.py` turns an original range into NASM:

- **Code versus data.** A byte is code when an REA instruction address covers
  it, in the region's own context or in any descendant overlay's context (those
  load their parents).
- **Unexported functions.** A direct call target that REA never exported, such
  as ZMODEM's `e223`, which overlays 29 and 30 call, becomes code. It must
  decode cleanly up to the next known instruction.
- **Exact encodings.** Each instruction is checked by reassembly. Where NASM
  picks a different encoding, the `encodings.inc` macros fix register
  direction and immediate width. Nothing falls back to opaque instruction
  bytes. Byte sequences REA decodes as 186+ instructions, which an 8086 cannot
  run, stay as data with REA's reading noted (24 of them, all in the resident
  image).
- **Labels and tables.** Branch targets become labels, and switch tables
  become `dw` label lists. The 12-byte PLINK86 trampolines become
  `overlay_trampoline target, overlay` (`reconstruction/lift.inc`); there are
  448 of them in the resident gaps.
- **Names.** `reconstruction/symbols.py` collects the names that feature
  documents and recovered modules already give resident functions into
  `reconstruction/symbols.json` (313 so far, including the C runtime as
  `crt_*`). Lifted code uses them for labels and for calls out of a range, so
  the lifts read `call uart_transmit_byte` rather than `call ext_ab0b`. Calls
  between sections of one gap file use labels. The same file lists DS globals
  whose roles the transfer and ZMODEM documents establish (29 so far, such as
  `transfer_file`, `zr_position`, `zm_rx_header`), and lifted code names
  direct operands inside them: `push word [transfer_file]`.
- **Proof.** Every unit is assembled whole and compared with the original.
  Each `recover.py --check` repeats that comparison for the committed sources.

| Directory | Contents |
| --- | --- |
| `reconstruction/zmodem/` | Overlays 28 (common framing/CRC/escaping), 29 (send) and 30 (receive), named from [ZMODEM_NATIVE.md](ZMODEM_NATIVE.md) |
| `reconstruction/overlays/` | Whole overlays nothing else covered: 1, 6 (directory record editor), 7 (directory entry operations), 22–27 (alternate transfer engines), 31 (translation editor) |
| `reconstruction/gaps/` | One file per region with every remaining range as its own section; regenerating drops ranges that named modules have since recovered |

None of these sources is linked into a product yet. The default and qualified
builds are unchanged.

## What next

1. **Promote lifted code to analysed modules.** Name globals and services, and
   test them, starting with the code that daily BBS use depends on:
   - the original ZMODEM overlays, the source for a native transfer path;
   - the resident gaps behind terminal, dialing and setup.
2. **Link recovered code into products** behind opt-in flags, as the VT52
   parser was, so recovered behaviour replaces maintained substitutes one
   module at a time.
3. **Host mode** (overlays 9–11) last.
