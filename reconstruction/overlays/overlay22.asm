; Recovered PCPlus 2.01 overlay 22: transfer engine family 21 child (32-byte stub).
; Not original source: an exact, editable re-expression of original PCPlus 2.01
; bytes (SHA-256 6401ccfddaf3aa5fe923ddeb5a76423b9216880dff6be2891e38ffcce8716904).
; Region: overlay 22, CS-relative [0xf0e0, 0xf100), file offset 136080, 32 bytes.
; Names are analyst annotations; ext_XXXX are services outside this range.
BITS 16
CPU 8086
ORG 0xf0e0
%define ext_3f4b 0x3f4b
%define ext_6b72 0x6b72
%define ext_aa65 0xaa65
%include "encodings.inc"
%include "lift.inc"


fn_f0e0:
        push si
L_f0e1: mov ax,0x32
L_f0e4: push ax
L_f0e5: call ext_6b72
L_f0e8: call ext_aa65
L_f0eb: mov_load si,ax
L_f0ed: or_load si,si
L_f0ef: jl short L_f0fd
L_f0f1: cmp si,0x16
L_f0f4: jz short L_f0fd
L_f0f6: call ext_3f4b
L_f0f9: or_load ax,ax
L_f0fb: jz short L_f0e1
L_f0fd: pop si
L_f0fe: ret
; bytes REA does not decode as code
L_f0ff: db 0x00
