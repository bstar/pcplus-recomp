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
- **Three levels.**
  - *Analysed* code is in named modules: ranges cited by a feature document,
    with names and tests.
  - *Lifted* code is in `reconstruction/gaps`, `reconstruction/overlays` and
    `reconstruction/zmodem`. It is exact, editable NASM.
  - *Documented* code is analysed, or lifted with an analyst name and a
    one-line summary for each function in
    [`reconstruction/names/names.json`](../reconstruction/names/names.json),
    published as [docs/recovered](recovered/README.md).

## Status (2026-12-02)

| Level | Instructions | Code-region bytes |
| --- | --- | --- |
| Analysed modules | 23,927 (43.8%) | 42.6% |
| Analysed or lifted | 54,685 (**100%**) | 149,296 (**100%**) |
| Documented (analysed, or named and summarised) | 54,685 (**100%**) | |
| Still without source | 0 | 0 |

Every byte of the resident image and of every code overlay, Host mode
included, has source that reassembles to the original bytes. That includes
about 1,800 bytes REA never exported: code reached only through tables or
pointers (DOS and BIOS helpers, the interrupt-vector setup) and one-byte
alignment padding. The gap lifter decodes such a run when it reassembles
exactly and ends in a transfer of control, and keeps it as data otherwise.
No lifted byte is also claimed by another source: a gap lift covers only bytes
outside every other verified range. Some older evidence manifests hash the same
ranges as the modules built from them; those are counted once.

Every function is named. The 932 lifted functions have analyst names and
summaries, and so do the 169 entry points inside analysed modules that lifted
code calls. That is 1,101 in all, 50 of them low confidence: the name describes
mechanics because the purpose is not yet clear. The lifted sources contain no
`fn_`, `entry_` or `ext_` address names. Resident overlay trampolines whose
target is named are labelled `ovl_<target>`. 441 DS globals are named (29
established by feature documents, 412 by analysts), and lifted code refers to
them by name: `push word [transfer_file]`.

The remaining work is depth rather than breadth: about 56% of the code is
documented and exact, but has no feature document or tests yet.

Lifted code becomes analysed the same way as any module: a feature document
and a check whose committed validation record names each exercised function's
original range and hash. The first is the ZMODEM framing layer in overlay 28
([ZMODEM_NATIVE.md](ZMODEM_NATIVE.md)). `standalone/zmodem_native.py` runs the
lifted overlay on a CPU emulator, together with the exact resident code it
calls, and `make test-zmodem-native` checks 24 functions against an independent
model and the maintained codec. `make test-zmodem-sessions` then runs whole
transfers of overlays 29 and 30, through overlay 28's session entry, against
lrzsz and a scripted ZMODEM peer, covering 39 more functions. Every instruction
of those functions runs.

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
- **Analyst names.** `reconstruction/names/names.json` names and summarises
  every lifted function, every analysed entry point the lifts call, and 412
  more DS globals. Where it names an address, it overrides `symbols.json`. It
  is built in three steps, all analyst-only:
  - `names/dossier.py` and `names/targets.py` write per-region dossiers
    (lifted asm, callers, REA pseudocode, citing documents). These quote the
    original, so they stay outside Git.
  - Analysts write naming batches from the dossiers.
  - `names/merge.py` checks the batches: every function covered once, valid
    and unique names, and no summary repeating four or more consecutive words
    of the original's text.

  `names/document.py` then regenerates [docs/recovered](recovered/README.md).
  Rerunning the three `recover.py` scripts applies the names.
- **Proof.** Every unit is assembled whole and compared with the original.
  Each `recover.py --check` repeats that comparison for the committed sources.

| Directory | Contents |
| --- | --- |
| `reconstruction/zmodem/` | Overlays 28 (common framing/CRC/escaping), 29 (send) and 30 (receive), named from [ZMODEM_NATIVE.md](ZMODEM_NATIVE.md) |
| `reconstruction/overlays/` | Whole overlays nothing else covered: 1 (shared file-list picker), 6 (directory record editor), 7 (directory entry operations), 9–11 (Host mode: core, commands, message base), 22–27 (WXMODEM, SEALINK and IMODEM engines), 31 (pull-down menu line and translation editor) |
| `reconstruction/gaps/` | One file per region with every remaining range as its own section; regenerating drops ranges that named modules have since recovered |

None of these sources is linked into a product yet. The default and qualified
builds are unchanged. Tests may still run them, as the ZMODEM checks do (see Status above).

## What next

1. **Promote lifted code to analysed modules.** Confirm the low-confidence
   names, then write feature documents and tests, starting with the code that
   daily BBS use depends on:
   - the original ZMODEM overlays, the source for a native transfer path:
     every function in overlays 28, 29 and 30 is now analysed and tested;
   - the resident gaps behind terminal, dialing and setup.
2. **Link recovered code into products** behind opt-in flags, as the VT52
   parser was, so recovered behaviour replaces maintained substitutes one
   module at a time.
3. **Host mode** (overlays 9–11) last: lifted and named, but implementing it
   in a product comes after everything else ([F14](FEATURES.md)).
