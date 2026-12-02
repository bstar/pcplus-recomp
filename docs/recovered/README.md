# Recovered functions

Every function in the lifted sources (`reconstruction/zmodem`, `reconstruction/overlays`,
`reconstruction/gaps`) has a name and a one-line summary here, as does every entry point
in an analysed module that lifted code calls (Source column: *entry in* the recovering
module). Functions a committed check exercises link to its validation record
(*tested by*). Analysed modules are otherwise described by their feature documents
(see [RECOVERY_COVERAGE](../RECOVERY_COVERAGE.md)).

1101 functions, 50 of them low confidence; 441 named DS globals ([GLOBALS](GLOBALS.md)).

| Region | Functions | Low confidence | Role |
| --- | --- | --- | --- |
| [Resident code](resident.md) | 358 | 30 | Low resident code: program start, main terminal loop, exit and shutdown paths, and UART port and line setup including the 8N1 transfer mode. |
| [Overlay 1](overlay01.md) | 5 | 0 | Shared file-list picker used by setup/directory overlays 2, 3 and 8. |
| [Overlay 2](overlay02.md) | 4 | 0 | ASPECT script loading helpers: opening (and compiling if needed) a script file, allocating and freeing its far global strings, and prompting for a script name. |
| [Overlay 3](overlay03.md) | 29 | 2 | Startup and settings-related services: loading/creating the PRM file, launching the setup program, splash screen, display and scrollback initialization. |
| [Overlay 4](overlay04.md) | 15 | 3 | Dialing directory browser: the main directory dialog, page and row drawing in three view modes, entry search and screen-geometry setup for short and tall displays. |
| [Overlay 5](overlay05.md) | 11 | 0 | Dial engine helpers: manual dialing prompt, building and clearing the dial queue from marked or listed entries, the dialing status window and the redial pause with modem abort. |
| [Overlay 6](overlay06.md) | 5 | 0 | Dialing directory record editor. |
| [Overlay 7](overlay07.md) | 7 | 1 | Dialing directory entry operations. |
| [Overlay 8](overlay08.md) | 10 | 0 | Dialing directory file management: allocating and loading the directory, opening an alternate directory file, and sorting entries by several keys before rewriting the file. |
| [Overlay 9](overlay09.md) | 52 | 1 | Host mode core. |
| [Overlay 10](overlay10.md) | 27 | 1 | Host mode child in the e530 window. |
| [Overlay 11](overlay11.md) | 25 | 0 | Host mode message base (second child of overlay 9). |
| [Overlay 12](overlay12.md) | 18 | 3 | Parts of the ANSI/VT terminal emulation not covered elsewhere: clear-screen helper, ESC # line attributes, DCS skipping, sending the character under the cursor and horizontal viewport peeking. |
| [Overlay 13](overlay13.md) | 13 | 3 | Escape-sequence handling for the protected-field emulation family (TeleVideo/Wyse-style terminal IDs 22..32). |
| [Overlay 14](overlay14.md) | 7 | 0 | Escape-sequence handlers for non-ANSI emulations (IBM 3101/3161, ADM, Heath H19, ADDS Viewpoint, Data General) plus a Data General attribute helper. |
| [Overlay 15](overlay15.md) | 48 | 1 | The redisplay (scrollback) viewer over the recorded history ring and the 15-entry filename clipboard. |
| [Overlay 16](overlay16.md) | 122 | 2 | Overlay 16 is the ASPECT expression and operand layer: parameter push/load on the value stack, typed arithmetic comparison and assignment operators with float work delegated to the FLOAT.RTE runtime, and the integer/long/string system-variable getters ($COL, $D_*, $H_*, $TIME0 and so on). |
| [Overlay 17](overlay17.md) | 50 | 0 | ASPECT command handlers for console output (ATSAY, FATSAY, BOX, SCROLL, CLEAR, LOCATE), keyboard, sound, SUSPEND and WHEN/CWHEN, plus number/string conversions. |
| [Overlay 18](overlay18.md) | 35 | 1 | ASPECT command handlers for system and environment work: emulation, help, capture LOG, printer, KERMSERVE/KLOAD/METAKEY, port I/O, SETJMP/LONGJMP, direct video cell access and VIDSAVE/VIDREST, REWIND and MEMFREE. |
| [Overlay 19](overlay19.md) | 132 | 0 | Overlay 19 implements the ASPECT SET command. |
| [Overlay 20](overlay20.md) | 12 | 0 | Mixed overlay holding the ASCII text transfer engine and the Alt-P line-settings popup. |
| [Overlay 21](overlay21.md) | 24 | 1 | XMODEM-family transfer owners: the single-file controller, YMODEM/SEALINK batch send, YMODEM batch receive and MODEM7/TELINK filename-exchange batches. |
| [Overlay 22](overlay22.md) | 1 | 0 | Single 32-byte helper shared by transfer engines in overlays 23 and 24. |
| [Overlay 23](overlay23.md) | 6 | 0 | WXMODEM sender, reached when the receiver opens with W during a send negotiation. |
| [Overlay 24](overlay24.md) | 2 | 0 | WXMODEM receiver. |
| [Overlay 25](overlay25.md) | 4 | 0 | SEALINK sender, reached through resident d08f with the filename-block stage of a batch send. |
| [Overlay 26](overlay26.md) | 4 | 0 | SEALINK receiver. |
| [Overlay 27](overlay27.md) | 2 | 0 | IMODEM engine (protocol 12, whose receiver opens with U), used for error-free links. |
| [Overlay 28](overlay28.md) | 33 | 1 | ZMODEM common overlay. |
| [Overlay 29](overlay29.md) | 16 | 0 | ZMODEM send overlay. |
| [Overlay 30](overlay30.md) | 14 | 0 | ZMODEM receive overlay. |
| [Overlay 31](overlay31.md) | 10 | 0 | Two independent tools. |
