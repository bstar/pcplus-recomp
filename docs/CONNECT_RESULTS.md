# Connect results from a 14.4 modem (roadmap G2)

## How the matcher behaves today (recovered original, unchanged)

The dial-response matcher (`reconstruction/modem_responses/`, run by
`src/terminal/connection.asm`) compares each received byte against the eleven
PRM response slots:

- **Slots 0–6** mean connected at 300, 1200, 2400, 4800, 9600, 19200 and 38400.
- **Slots 7–10** mean failure.
- **The first slot whose bytes complete wins.**
- With autobaud on, the winning slot's rate becomes the DTE rate.

The slot text comes from the user's PRM, not from the program.

Characterization with the bit-exact matcher model (`check_modem_responses.model`)
and Hayes/Rockwell-style 14.4 results:

| Slot 0 text | Modem sends | Result |
| --- | --- | --- |
| `CONNECT` | `CONNECT 14400`, `CONNECT 14400/ARQ/V42BIS`, `CONNECT 2400`, `CONNECT 38400/ARQ` | slot 0: "300" connect, every time |
| `CONNECT^M` | `CONNECT 14400`, `CONNECT 14400/ARQ/V42BIS` | **no match, so the dial times out** |
| `CONNECT^M` | `CONNECT 2400` / `CONNECT 38400/ARQ` | slot 2 / slot 6 (correct) |
| either | numeric `10` (ATV0) | no match, so the dial times out |
| `CONNECT^M` | `CARRIER 14400` … `PROTOCOL: LAP-M` … `CONNECT 38400` (W2) | slot 6: 38400 (correct) |

So, **with the current build**, the safe Boca setup is:

- autobaud **off**, with the DTE rate fixed in SETUP;
- slot 0 set to plain `CONNECT` (no `^M`);
- verbose results (`ATV1`).

Then every CONNECT form connects, and the DTE rate is not changed. With
autobaud on, any CONNECT drops the port to 300 bps.

## `--modern-results` (maintained, opt-in)

`build_terminal.py --modern-results` adds `src/terminal/modern_results.inc` to
the modem bank (`MODEM_CODE`, state kept in the code segment because DGROUP
is full). The recovered matcher still sees every byte first. Default and
qualified builds are byte-identical (`e25e0bd7…`, `7f5b3b03…`).

1. **Failures stay immediate.** A first completion of slots 7–10 (NO CARRIER,
   BUSY and so on) ends the attempt at once, as before.
2. **Connect slots are line-framed.** First completions of slots 0–6 are
   ignored. At each CR or LF, the result line (trailing spaces removed) is
   compared with each connect slot's text (leading and trailing CR/LF
   removed). It is compared both whole and with any `/…` suffix cut off, and
   the longest equal slot wins. Generic `CONNECT` therefore no longer preempts
   `CONNECT 2400`.
3. **CONNECT lines no slot names.** For `CONNECT`, `CONNECT <n>` and
   `CONNECT <n>/<suffix>`:
   - when n is a DTE rate (300 … 115200), autobaud selects it, including
     57600 and 115200, which have no slot;
   - any other n is a carrier rate, such as 14400, 12000 or 7200. The modem
     must then be holding a fixed DTE rate, so the call connects **without
     changing it**. Guessing a nearby rate would garble the line.
4. **No match.** `CARRIER`, `PROTOCOL:` and `COMPRESSION:` lines, echoes,
   lowercase text, `CONNECTED`, and lines over 40 characters match nothing.
5. **Numeric results.** ATV0 numeric codes are still not recognised. Their
   meaning differs between modems; this waits for the Boca's own table (H1).

## Acceptance checks

**CPU.** `standalone/check_modern_results.py` assembles the exact include into
a flat 8086 image, feeds bytes through a model of the recovered matcher, and
checks 25 cases, including every row below. It also checks that registers are
preserved.

**Actual DOS.** `standalone/test_modern_results_dos.py --binary … [--full-parent]`
dials the synthetic serial modem with each result string. A resident INT 1Ch
observer (a widened `port_watch.asm`) records every UART divisor programmed
while the port is active. The fixture's configured rate is 38400.

| # | Slot 0 | Autobaud | Modem sends | Expected | Default / qualified parent | `--modern-results` |
| --- | --- | --- | --- | --- | --- | --- |
| A1 | `CONNECT` | off | `CONNECT 14400/ARQ/V42BIS` | online, 38400 kept | pass | pass |
| A2 | `CONNECT^M` | off | `CONNECT 14400` | online | **never connects** | pass |
| A3 | `CONNECT` | on | `CONNECT 2400` | online at 2400 | **drops to 300** | pass |
| A4 | `CONNECT` | on | `CONNECT 14400` | online, 38400 kept | **drops to 300** | pass |
| A5 | `CONNECT` | on | `CARRIER 14400` / `PROTOCOL: LAP-M` / `CONNECT 38400` | online, 38400 | **drops to 300** | pass |
| — | `CONNECT` | on | `CONNECT 57600/V42BIS` | online at 57600 | **drops to 300** | pass |
| A6 | any | any | `NO CARRIER`, `BUSY` | immediate failure | pass | pass (CPU, plus the busy case of the connection suite) |
| A7 | — | — | — | default and qualified binaries unchanged | `e25e0bd7`, `7f5b3b03` | — |

The `--modern-results` column passed on both the minimal build (`eec20db7`)
and the full G1 candidate parent (`efc5db03`). The existing
`test_connection_dos.py` suite (fast connect with the banner in the same
write, busy, timeout, configured hangup and redial) also passes on the
minimal build.

**Still open:** fixtures from the Boca's actual strings (H1), numeric results,
and physical acceptance.
