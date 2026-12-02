; Recovered PCPlus 2.01 overlay 22: serial drain helper shared by the WXMODEM overlays 23 and 24.
; Not original source: an exact, editable re-expression of original PCPlus 2.01
; bytes (SHA-256 6401ccfddaf3aa5fe923ddeb5a76423b9216880dff6be2891e38ffcce8716904).
; Region: overlay 22, CS-relative [0xf0e0, 0xf100), file offset 136080, 32 bytes.
; Names are analyst annotations (reconstruction/symbols.json for resident services);
; ext_XXXX are unnamed services outside this range.
BITS 16
CPU 8086
ORG 0xf0e0
%define keyboard_escape_pressed 0x3f4b
%define aspect_end_wait_delay 0x6b72
%define uart_receive_byte 0xaa65
%include "encodings.inc"
%include "lift.inc"


transfer_drain_until_quiet:
        push si
L_f0e1: mov ax,0x32
L_f0e4: push ax
L_f0e5: call aspect_end_wait_delay
L_f0e8: call uart_receive_byte
L_f0eb: mov_load si,ax
L_f0ed: or_load si,si
L_f0ef: jl short L_f0fd
L_f0f1: cmp si,0x16
L_f0f4: jz short L_f0fd
L_f0f6: call keyboard_escape_pressed
L_f0f9: or_load ax,ax
L_f0fb: jz short L_f0e1
L_f0fd: pop si
L_f0fe: ret
; bytes REA does not decode as code
L_f0ff: db 0x00
