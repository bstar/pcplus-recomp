; Recovered PCPlus 2.01 overlay 14: ranges no named module covers yet.
; Not original source: an exact, editable re-expression of original PCPlus 2.01
; bytes (SHA-256 6401ccfddaf3aa5fe923ddeb5a76423b9216880dff6be2891e38ffcce8716904). Each SECTION holds one range at its original address;
; the flat output is the ranges concatenated. Calls between sections use labels;
; ext_XXXX are unnamed services outside every range.
BITS 16
CPU 8086
%define terminal_render_character 0x0730
%define terminal_back_tab 0x0bc0
%define screen_set_cursor 0x1bbe
%define attributes_normal 0x1c8c
%define attributes_preset 0x1caa
%define attributes_bold 0x1cb2
%define attributes_underline 0x1cce
%define attributes_blink 0x1ce4
%define attributes_reverse 0x1cf0
%define attributes_default_transform 0x1d6c
%define screen_cursor_down 0x1e0c
%define screen_cursor_left 0x1e30
%define screen_cursor_right 0x1ea0
%define screen_cursor_up 0x1efc
%define terminal_cursor_address_rowcol 0x1f70
%define csi_clear_tabs 0x246c
%define uart_header_byte 0x5ca0
%define uart_transmit_byte 0xab0b
%define uart_transmit_string 0xabac
%define csi_insert_character 0xd270
%define csi_delete_character 0xd440
%define csi_insert_line 0xd668
%define csi_delete_line 0xd73c
%define csi_erase_to_end 0xd8b6
%define terminal_clear_screen_home 0xda12
%define terminal_set_tab 0xdac6
%define config_data_bits 0x1b8c ; DS global
%define terminal_id 0x1d18 ; DS global
%define terminal_attr_normal 0x1d32 ; DS global
%define terminal_attr_dim 0x1d36 ; DS global
%define terminal_attr_underline 0x1d3a ; DS global
%define attribute_current 0x1f70 ; DS global
%define dg_attribute_flags 0xcd84 ; DS global
%include "encodings.inc"
%include "lift.inc"

SECTION recd0 start=0 vstart=0xecd0

terminal_escape_noop:
        ret
; bytes REA does not decode as code
L_ecd1: db 0x90

SECTION reeaf start=2 vstart=0xeeaf
; bytes REA does not decode as code
L_eeaf: db 0x90

ibm3101_escape_dispatch:
        push di
L_eeb1: push si
L_eeb2: call uart_header_byte
L_eeb5: mov_load si,ax
L_eeb7: or_load si,si
L_eeb9: jz short L_eeb2
L_eebb: sub ax,strict word 0x20
L_eebe: cmp ax,strict word 0x39
L_eec1: jna short L_eec6
L_eec3: jmp near L_f02b
L_eec6: shl ax,1
L_eec8: xchg ax,bx
L_eec9: jmp word near [cs:bx-0x1132]
; jump table
L_eece: dw L_ef42,L_f02b,L_f02b,L_f02b,L_f02b,L_f02b,L_f02b,L_f02b,L_f02b,L_f02b,L_f02b,L_f02b,L_f02b,L_f02b,L_f02b,L_f02b,L_ef6a,L_ef70,L_ef74,L_ef7a,L_ef7a,L_f02b,L_efce,L_f02b,L_f02b,L_f02b,L_f02b,L_f02b,L_efc8,L_f02b,L_efc8,L_f02b,L_f02b,L_efd4,L_efda,L_efe0,L_efe6,L_f02b,L_f02b,L_f02b,L_efec,L_eff4,L_effc,L_f002,L_f002,L_f02b,L_f008,L_f00e,L_f014,L_f022,L_f02b,L_f02b,L_f02b,L_f02b,L_f02b,L_f02b,L_f028,L_f028
L_ef42: call uart_header_byte
L_ef45: sub ax,strict word 0x31
L_ef48: jz short L_ef52
L_ef4a: sub ax,strict word 0x5
L_ef4d: jz short L_ef60
L_ef4f: pop si
L_ef50: pop di
L_ef51: ret
L_ef52: mov ax,0x2
L_ef55: push ax
L_ef56: call csi_clear_tabs
L_ef59: add sp,0x2
L_ef5c: pop si
L_ef5d: pop di
L_ef5e: ret
; bytes REA does not decode as code
L_ef5f: db 0x90
L_ef60: mov ax,0x7554
L_ef63: push ax
L_ef64: call uart_transmit_string
L_ef67: pop si
L_ef68: pop di
L_ef69: ret
L_ef6a: call terminal_set_tab
L_ef6d: pop si
L_ef6e: pop di
L_ef6f: ret
L_ef70: sub_load ax,ax
L_ef72: jmp short L_ef55
L_ef74: call terminal_back_tab
L_ef77: pop si
L_ef78: pop di
L_ef79: ret
L_ef7a: call uart_header_byte
L_ef7d: mov_load di,ax
L_ef7f: call attributes_normal
L_ef82: test di,0x2
L_ef86: jz short L_ef8b
L_ef88: call attributes_underline
L_ef8b: test di,0x8
L_ef8f: jz short L_ef94
L_ef91: call attributes_bold
L_ef94: test di,0x1
L_ef98: jz short L_ef9d
L_ef9a: call attributes_reverse
L_ef9d: test di,0x4
L_efa1: jz short L_efa6
L_efa3: call attributes_blink
L_efa6: test di,0x10
L_efaa: jz short L_efaf
L_efac: call attributes_default_transform
L_efaf: cmp word [terminal_id],0xe
L_efb4: jnz short L_f02b
L_efb6: cmp si,0x33
L_efb9: jnz short L_f02b
L_efbb: mov_load ax,di
L_efbd: test al,0x40
L_efbf: jnz short L_f02b
L_efc1: call uart_header_byte
L_efc4: test al,0x40
L_efc6: jnz short L_f02b
L_efc8: call uart_header_byte
L_efcb: jmp short L_f02b
; bytes REA does not decode as code
L_efcd: db 0x90
L_efce: mov ax,0x7559
L_efd1: jmp short L_ef63
; bytes REA does not decode as code
L_efd3: db 0x90
L_efd4: call screen_cursor_up
L_efd7: jmp short L_f02b
; bytes REA does not decode as code
L_efd9: db 0x90
L_efda: call screen_cursor_down
L_efdd: jmp short L_f02b
; bytes REA does not decode as code
L_efdf: db 0x90
L_efe0: call screen_cursor_right
L_efe3: jmp short L_f02b
; bytes REA does not decode as code
L_efe5: db 0x90
L_efe6: call screen_cursor_left
L_efe9: jmp short L_f02b
; bytes REA does not decode as code
L_efeb: db 0x90
L_efec: sub_load ax,ax
L_efee: cwd
L_efef: call screen_set_cursor
L_eff2: jmp short L_f02b
L_eff4: sub_load ax,ax
L_eff6: push ax
L_eff7: call csi_erase_to_end
L_effa: jmp short L_f02b
L_effc: mov ax,0x1
L_efff: jmp short L_eff6
; bytes REA does not decode as code
L_f001: db 0x90
L_f002: call terminal_clear_screen_home
L_f005: jmp short L_f02b
; bytes REA does not decode as code
L_f007: db 0x90
L_f008: call csi_insert_line
L_f00b: jmp short L_f02b
; bytes REA does not decode as code
L_f00d: db 0x90
L_f00e: call csi_delete_line
L_f011: jmp short L_f02b
; bytes REA does not decode as code
L_f013: db 0x90
L_f014: call csi_insert_character
L_f017: call uart_header_byte
L_f01a: push ax
L_f01b: call terminal_render_character
L_f01e: jmp near L_ef59
; bytes REA does not decode as code
L_f021: db 0x90
L_f022: call csi_delete_character
L_f025: jmp short L_f02b
; bytes REA does not decode as code
L_f027: db 0x90
L_f028: call terminal_cursor_address_rowcol
L_f02b: pop si
L_f02c: pop di
L_f02d: ret

SECTION rf12c start=385 vstart=0xf12c

adm_escape_dispatch:
        push bp
L_f12d: mov_load bp,sp
L_f12f: push si
L_f130: call uart_header_byte
L_f133: mov_load si,ax
L_f135: or_load si,si
L_f137: jz short L_f130
L_f139: cmp ax,strict word 0x59
L_f13c: jz short L_f19c
L_f13e: ja short L_f19f
L_f140: cmp al,0x3d
L_f142: jz short L_f16e
L_f144: jg short L_f150
L_f146: sub al,0x28
L_f148: jz short L_f162
L_f14a: dec al
L_f14c: jz short L_f168
L_f14e: jmp short L_f19f
L_f150: sub al,0x47
L_f152: jz short L_f176
L_f154: sub al,0x2
L_f156: jz short L_f188
L_f158: sub al,0xb
L_f15a: jz short L_f190
L_f15c: pop si
L_f15d: mov_load sp,bp
L_f15f: pop bp
L_f160: ret
; bytes REA does not decode as code
L_f161: db 0x90
L_f162: call attributes_normal
L_f165: jmp short L_f19f
; bytes REA does not decode as code
L_f167: db 0x90
L_f168: call attributes_preset
L_f16b: jmp short L_f19f
; bytes REA does not decode as code
L_f16d: db 0x90
L_f16e: call terminal_cursor_address_rowcol
L_f171: pop si
L_f172: mov_load sp,bp
L_f174: pop bp
L_f175: ret
L_f176: mov ax,[attribute_current]
L_f179: cmp [terminal_attr_normal],ax
L_f17d: jnz short L_f162
L_f17f: call attributes_reverse
L_f182: pop si
L_f183: mov_load sp,bp
L_f185: pop bp
L_f186: ret
; bytes REA does not decode as code
L_f187: db 0x90
L_f188: call terminal_back_tab
L_f18b: pop si
L_f18c: mov_load sp,bp
L_f18e: pop bp
L_f18f: ret
L_f190: sub_load ax,ax
L_f192: push ax
L_f193: call csi_erase_to_end
L_f196: pop si
L_f197: mov_load sp,bp
L_f199: pop bp
L_f19a: ret
; bytes REA does not decode as code
L_f19b: db 0x90
L_f19c: call terminal_clear_screen_home
L_f19f: pop si
L_f1a0: mov_load sp,bp
L_f1a2: pop bp
L_f1a3: ret

h19_escape_dispatch:
        push si
L_f1a5: call uart_header_byte
L_f1a8: mov_load si,ax
L_f1aa: or_load si,si
L_f1ac: jz short L_f1a5
L_f1ae: cmp ax,strict word 0x71
L_f1b1: jz short L_f224
L_f1b3: jna short L_f1b8
L_f1b5: jmp near L_f273
L_f1b8: cmp al,0x45
L_f1ba: jnz short L_f1bf
L_f1bc: jmp near L_f242
L_f1bf: jg short L_f1f6
L_f1c1: sub al,0x34
L_f1c3: cmp ax,strict word 0x10
L_f1c6: jna short L_f1cb
L_f1c8: jmp near L_f273
L_f1cb: shl ax,1
L_f1cd: xchg ax,bx
L_f1ce: jmp word near [cs:bx-0xe2c]
; bytes REA does not decode as code
L_f1d3: db 0x90,0x18,0xf2,0x1e,0xf2,0x73,0xf2,0x73,0xf2,0x73,0xf2,0x24,0xf2,0x73,0xf2,0x73
        db 0xf2,0x73,0xf2,0x73,0xf2,0x73,0xf2,0x73,0xf2,0x73,0xf2,0x2a,0xf2,0x30,0xf2,0x36
        db 0xf2,0x3c,0xf2
L_f1f6: cmp al,0x4c
L_f1f8: jz short L_f25e
L_f1fa: jg short L_f20a
L_f1fc: sub al,0x48
L_f1fe: jz short L_f248
L_f200: sub al,0x2
L_f202: jz short L_f250
L_f204: dec al
L_f206: jz short L_f25a
L_f208: jmp short L_f273
L_f20a: sub al,0x4d
L_f20c: jz short L_f264
L_f20e: sub al,0xc
L_f210: jz short L_f26a
L_f212: sub al,0x17
L_f214: jz short L_f270
L_f216: pop si
L_f217: ret
L_f218: call attributes_underline
L_f21b: jmp short L_f273
; bytes REA does not decode as code
L_f21d: db 0x90
L_f21e: call attributes_blink
L_f221: jmp short L_f273
; bytes REA does not decode as code
L_f223: db 0x90
L_f224: call attributes_normal
L_f227: jmp short L_f273
; bytes REA does not decode as code
L_f229: db 0x90
L_f22a: call screen_cursor_up
L_f22d: jmp short L_f273
; bytes REA does not decode as code
L_f22f: db 0x90
L_f230: call screen_cursor_down
L_f233: jmp short L_f273
; bytes REA does not decode as code
L_f235: db 0x90
L_f236: call screen_cursor_right
L_f239: jmp short L_f273
; bytes REA does not decode as code
L_f23b: db 0x90
L_f23c: call screen_cursor_left
L_f23f: jmp short L_f273
; bytes REA does not decode as code
L_f241: db 0x90
L_f242: call terminal_clear_screen_home
L_f245: jmp short L_f273
; bytes REA does not decode as code
L_f247: db 0x90
L_f248: sub_load ax,ax
L_f24a: cwd
L_f24b: call screen_set_cursor
L_f24e: jmp short L_f273
L_f250: mov ax,0x1
L_f253: push ax
L_f254: call csi_erase_to_end
L_f257: pop si
L_f258: ret
; bytes REA does not decode as code
L_f259: db 0x90
L_f25a: sub_load ax,ax
L_f25c: jmp short L_f253
L_f25e: call csi_insert_line
L_f261: pop si
L_f262: ret
; bytes REA does not decode as code
L_f263: db 0x90
L_f264: call csi_delete_line
L_f267: pop si
L_f268: ret
; bytes REA does not decode as code
L_f269: db 0x90
L_f26a: call terminal_cursor_address_rowcol
L_f26d: pop si
L_f26e: ret
; bytes REA does not decode as code
L_f26f: db 0x90
L_f270: call attributes_reverse
L_f273: pop si
L_f274: ret
; bytes REA does not decode as code
L_f275: db 0x90

adds_escape_dispatch:
        push si
L_f277: call uart_header_byte
L_f27a: mov_load si,ax
L_f27c: or_load si,si
L_f27e: jz short L_f277
L_f280: cmp ax,strict word 0x6c
L_f283: jnz short L_f288
L_f285: jmp near L_f3b0
L_f288: jna short L_f28d
L_f28a: jmp near L_f3b3
L_f28d: cmp al,0x4b
L_f28f: jnz short L_f294
L_f291: jmp near L_f396
L_f294: jg short L_f2ac
L_f296: sub al,0x30
L_f298: jz short L_f2c4
L_f29a: sub al,0x15
L_f29c: jnz short L_f2a1
L_f29e: jmp near L_f38a
L_f2a1: dec al
L_f2a3: jnz short L_f2a8
L_f2a5: jmp near L_f390
L_f2a8: jmp near L_f3b3
; bytes REA does not decode as code
L_f2ab: db 0x90
L_f2ac: sub al,0x4d
L_f2ae: jnz short L_f2b3
L_f2b0: jmp near L_f39e
L_f2b3: sub al,0xc
L_f2b5: jnz short L_f2ba
L_f2b7: jmp near L_f3a4
L_f2ba: sub al,0x12
L_f2bc: jnz short L_f2c1
L_f2be: jmp near L_f3aa
L_f2c1: pop si
L_f2c2: ret
; bytes REA does not decode as code
L_f2c3: db 0x90
L_f2c4: call attributes_normal
L_f2c7: call uart_header_byte
L_f2ca: sub ax,strict word 0x40
L_f2cd: cmp ax,strict word 0x3b
L_f2d0: jna short L_f2d5
L_f2d2: jmp near L_f3b3
L_f2d5: shl ax,1
L_f2d7: xchg ax,bx
L_f2d8: jmp word near [cs:bx-0xd22]
; bytes REA does not decode as code
L_f2dd: db 0x90,0x56,0xf3,0x5c,0xf3,0x65,0xf3,0x62,0xf3,0x79,0xf3,0xb3,0xf3,0xb3,0xf3,0xb3
        db 0xf3,0x56,0xf3,0x5c,0xf3,0x65,0xf3,0x62,0xf3,0x79,0xf3,0xb3,0xf3,0xb3,0xf3,0xb3
        db 0xf3,0x6a,0xf3,0x6a,0xf3,0x70,0xf3,0x70,0xf3,0x76,0xf3,0xb3,0xf3,0xb3,0xf3,0xb3
        db 0xf3,0x6a,0xf3,0x6a,0xf3,0x70,0xf3,0x70,0xf3,0x76,0xf3,0xb3,0xf3,0xb3,0xf3,0xb3
        db 0xf3,0x7e,0xf3,0x7e,0xf3,0x84,0xf3,0x84,0xf3,0xb3,0xf3,0xb3,0xf3,0xb3,0xf3,0xb3
        db 0xf3,0x7e,0xf3,0x7e,0xf3,0x84,0xf3,0x84,0xf3,0xb3,0xf3,0xb3,0xf3,0xb3,0xf3,0xb3
        db 0xf3,0x6a,0xf3,0x6a,0xf3,0x70,0xf3,0x70,0xf3,0xb3,0xf3,0xb3,0xf3,0xb3,0xf3,0xb3
        db 0xf3,0x6a,0xf3,0x6a,0xf3,0x70,0xf3,0x70,0xf3
L_f356: call attributes_normal
L_f359: jmp short L_f3b3
; bytes REA does not decode as code
L_f35b: db 0x90
L_f35c: call attributes_preset
L_f35f: jmp short L_f3b3
; bytes REA does not decode as code
L_f361: db 0x90
L_f362: call attributes_preset
L_f365: call attributes_blink
L_f368: jmp short L_f3b3
L_f36a: call attributes_reverse
L_f36d: jmp short L_f3b3
; bytes REA does not decode as code
L_f36f: db 0x90
L_f370: call attributes_reverse
L_f373: jmp short L_f365
; bytes REA does not decode as code
L_f375: db 0x90
L_f376: call attributes_reverse
L_f379: call attributes_default_transform
L_f37c: jmp short L_f3b3
L_f37e: call attributes_underline
L_f381: jmp short L_f3b3
; bytes REA does not decode as code
L_f383: db 0x90
L_f384: call attributes_underline
L_f387: jmp short L_f365
; bytes REA does not decode as code
L_f389: db 0x90
L_f38a: call csi_delete_character
L_f38d: jmp short L_f3b3
; bytes REA does not decode as code
L_f38f: db 0x90
L_f390: call csi_insert_character
L_f393: pop si
L_f394: ret
; bytes REA does not decode as code
L_f395: db 0x90
L_f396: sub_load ax,ax
L_f398: push ax
L_f399: call csi_erase_to_end
L_f39c: pop si
L_f39d: ret
L_f39e: call csi_insert_line
L_f3a1: pop si
L_f3a2: ret
; bytes REA does not decode as code
L_f3a3: db 0x90
L_f3a4: call terminal_cursor_address_rowcol
L_f3a7: pop si
L_f3a8: ret
; bytes REA does not decode as code
L_f3a9: db 0x90
L_f3aa: mov ax,0x1
L_f3ad: jmp short L_f398
; bytes REA does not decode as code
L_f3af: db 0x90
L_f3b0: call csi_delete_line
L_f3b3: pop si
L_f3b4: ret
; bytes REA does not decode as code
L_f3b5: db 0x90

dg_rs_sequence_dispatch:
        push bp
L_f3b7: mov_load bp,sp
L_f3b9: push si
L_f3ba: call uart_header_byte
L_f3bd: mov_load si,ax
L_f3bf: or_load si,si
L_f3c1: jz short L_f3ba
L_f3c3: sub ax,strict word 0x43
L_f3c6: jz short L_f3d6
L_f3c8: dec ax
L_f3c9: jz short L_f424
L_f3cb: dec ax
L_f3cc: jz short L_f434
L_f3ce: dec ax
L_f3cf: jz short L_f438
L_f3d1: pop si
L_f3d2: mov_load sp,bp
L_f3d4: pop bp
L_f3d5: ret
L_f3d6: mov ax,[terminal_id]
L_f3d9: sub ax,strict word 0xf
L_f3dc: jz short L_f3ea
L_f3de: dec ax
L_f3df: jz short L_f3f6
L_f3e1: dec ax
L_f3e2: jz short L_f3fc
L_f3e4: pop si
L_f3e5: mov_load sp,bp
L_f3e7: pop bp
L_f3e8: ret
; bytes REA does not decode as code
L_f3e9: db 0x90
L_f3ea: mov ax,0x7562
L_f3ed: push ax
L_f3ee: call uart_transmit_string
L_f3f1: pop si
L_f3f2: mov_load sp,bp
L_f3f4: pop bp
L_f3f5: ret
L_f3f6: mov ax,0x7569
L_f3f9: jmp short L_f3ed
; bytes REA does not decode as code
L_f3fb: db 0x90
L_f3fc: mov ax,0x7570
L_f3ff: push ax
L_f400: call uart_transmit_string
L_f403: cmp word [config_data_bits],0x8
L_f408: jnz short L_f410
L_f40a: mov ax,0x50
L_f40d: jmp short L_f413
; bytes REA does not decode as code
L_f40f: db 0x90
L_f410: mov ax,0x40
L_f413: push ax
L_f414: call uart_transmit_byte
L_f417: mov ax,0x59
L_f41a: push ax
L_f41b: call uart_transmit_byte
L_f41e: pop si
L_f41f: mov_load sp,bp
L_f421: pop bp
L_f422: ret
; bytes REA does not decode as code
L_f423: db 0x90
L_f424: mov ax,0x1
L_f427: push ax
L_f428: mov ax,0x4
L_f42b: push ax
L_f42c: call dg_update_attribute
L_f42f: pop si
L_f430: mov_load sp,bp
L_f432: pop bp
L_f433: ret
L_f434: sub_load ax,ax
L_f436: jmp short L_f427
L_f438: call uart_header_byte
L_f43b: cmp ax,strict word 0x46
L_f43e: jnz short L_f447
L_f440: mov ax,0x1
L_f443: push ax
L_f444: call csi_erase_to_end
L_f447: pop si
L_f448: mov_load sp,bp
L_f44a: pop bp
L_f44b: ret

dg_update_attribute:
        push bp
L_f44d: mov_load bp,sp
L_f44f: sub sp,0x2
L_f452: push si
L_f453: cmp word [bp+0x6],0x0
L_f457: jz short L_f462
L_f459: mov ax,[bp+0x4]
L_f45c: or [dg_attribute_flags],ax
L_f460: jmp short L_f46b
L_f462: mov ax,[bp+0x4]
L_f465: not ax
L_f467: and [dg_attribute_flags],ax
L_f46b: mov si,[dg_attribute_flags]
L_f46f: test si,0x2
L_f473: jz short L_f47c
L_f475: mov dx,[terminal_attr_underline]
L_f479: jmp short L_f48c
; bytes REA does not decode as code
L_f47b: db 0x90
L_f47c: test si,0x8
L_f480: jz short L_f488
L_f482: mov dx,[terminal_attr_dim]
L_f486: jmp short L_f48c
L_f488: mov dx,[terminal_attr_normal]
L_f48c: mov_load al,dl
L_f48e: mov_load cx,ax
L_f490: and al,0x8
L_f492: mov [bp-0x1],al
L_f495: and cl,0x80
L_f498: mov [bp-0x2],cl
L_f49b: test si,0x4
L_f49f: jz short L_f4b9
L_f4a1: mov cl,0x4
L_f4a3: mov_load al,dl
L_f4a5: mov_load dx,ax
L_f4a7: and ax,strict word 0x7
L_f4aa: shl ax,cl
L_f4ac: and dl,0x70
L_f4af: shr dl,cl
L_f4b1: mov_load cx,dx
L_f4b3: mov_load dl,cl
L_f4b5: sub_load dh,dh
L_f4b7: or_load dx,ax
L_f4b9: mov al,[bp-0x2]
L_f4bc: or al,[bp-0x1]
L_f4bf: sub_load ah,ah
L_f4c1: or_load dx,ax
L_f4c3: mov_load ax,si
L_f4c5: test al,0x1
L_f4c7: jz short L_f4cc
L_f4c9: xor dl,0x80
L_f4cc: mov [attribute_current],dx
L_f4d0: pop si
L_f4d1: mov_load sp,bp
L_f4d3: pop bp
L_f4d4: ret word 0x4
; bytes REA does not decode as code
L_f4d7: db 0x90,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
