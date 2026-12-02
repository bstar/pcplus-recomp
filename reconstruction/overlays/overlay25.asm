; Recovered PCPlus 2.01 overlay 25: SEALINK send, reached at f0e0 (docs/TRANSFER_BATCH_SEND.md).
; Not original source: an exact, editable re-expression of original PCPlus 2.01
; bytes (SHA-256 6401ccfddaf3aa5fe923ddeb5a76423b9216880dff6be2891e38ffcce8716904).
; Region: overlay 25, CS-relative [0xf0e0, 0xf510), file offset 138288, 1072 bytes.
; Names are analyst annotations (reconstruction/symbols.json for resident services);
; ext_XXXX are unnamed services outside this range.
BITS 16
CPU 8086
ORG 0xf0e0
%define ui_wait_two_seconds 0x379e
%define metadata_basename 0x3ea4
%define keyboard_escape_pressed 0x3f4b
%define uart_carrier_ok 0x4861
%define transfer_crc_update_original 0x5c42
%define transfer_crc_finish_original 0x5c5c
%define uart_header_byte 0x5ca0
%define ui_write_string 0x6bf0
%define crt_strcpy 0x8268
%define crt_fclose 0x8318
%define crt_fopen 0x841a
%define crt_fread 0x845a
%define crt_fseek 0x853a
%define crt_setjmp 0x9048
%define crt_longjmp 0x9065
%define aspect_string_fill 0x9736
%define native_long_divide_value 0x9a1a
%define crt_lshl_core 0x9ab4
%define uart_receive_byte 0xaa65
%define uart_transmit_byte 0xab0b
%define transfer_progress_update 0xe322
%define transfer_show_status 0xe498
%define transfer_show_file_estimate 0xee10
%define transfer_mark_first_arrival 0xf0d4
%define transfer_window 0x1f76 ; DS global
%define transfer_received_bytes 0x8ffa ; DS global
%define transfer_file 0xcbaa ; DS global
%define transfer_accepted_count 0xcd80 ; DS global
%define transfer_error_count 0xcd8a ; DS global
%define sealink_next_block 0xcdea ; DS global
%define sealink_acked_block 0xcdee ; DS global
%define sealink_nak_count 0xce34 ; DS global
%define sealink_crc_mode 0xce3c ; DS global
%define dos_find_dta 0xceb4 ; DS global
%include "encodings.inc"
%include "lift.inc"


sealink_send_file:
        push bp
L_f0e1: mov_load bp,sp
L_f0e3: sub sp,0x84
L_f0e7: push di
L_f0e8: push si
L_f0e9: sub_load di,di
L_f0eb: mov ax,0xcd94
L_f0ee: push ax
L_f0ef: call crt_setjmp
L_f0f2: pop bx
L_f0f3: or_load ax,ax
L_f0f5: jz short L_f0fa
L_f0f7: jmp near L_f27a
L_f0fa: cmp [bp+0x4],ax
L_f0fd: jnz short L_f102
L_f0ff: jmp near L_f1a6
L_f102: mov bx,[bp+0x4]
L_f105: cmp byte [bx],0x0
L_f108: jnz short L_f10d
L_f10a: jmp near L_f1a6
L_f10d: mov [bp-0x4],di
L_f110: mov ax,0x7828
L_f113: push ax
L_f114: push bx
L_f115: call crt_fopen
L_f118: pop bx
L_f119: pop bx
L_f11a: mov [transfer_file],ax
L_f11d: cmp_load ax,di
L_f11f: jnz short L_f12f
L_f121: mov ax,0xd
L_f124: push ax
L_f125: call transfer_show_status
L_f128: pop bx
L_f129: call ui_wait_two_seconds
L_f12c: jmp near L_f288
L_f12f: mov ax,[dos_find_dta+26]
L_f132: mov dx,[dos_find_dta+28]
L_f136: mov [bp-0x84],ax
L_f13a: mov [bp-0x82],dx
L_f13e: sub_load ax,ax
L_f140: mov [bp-0x7e],ax
L_f143: mov [bp-0x80],ax
L_f146: mov ax,0xced2
L_f149: push ax
L_f14a: lea ax,[bp-0x7c]
L_f14d: push ax
L_f14e: call crt_strcpy
L_f151: pop bx
L_f152: pop bx
L_f153: mov ax,0x7974
L_f156: push ax
L_f157: lea ax,[bp-0x6b]
L_f15a: push ax
L_f15b: call crt_strcpy
L_f15e: pop bx
L_f15f: pop bx
L_f160: mov byte [bp-0x5c],0x0
L_f164: mov ax,0x80
L_f167: cwd
L_f168: push dx
L_f169: push ax
L_f16a: mov ax,[bp-0x84]
L_f16e: mov dx,[bp-0x82]
L_f172: add ax,strict word 0x7f
L_f175: adc dx,0x0
L_f178: push dx
L_f179: push ax
L_f17a: call native_long_divide_value
L_f17d: mov_load si,ax
L_f17f: inc si
L_f180: mov ax,0x73e
L_f183: push ax
L_f184: push word [transfer_window]
L_f188: push word [bp+0x4]
L_f18b: call metadata_basename
L_f18e: pop bx
L_f18f: push ax
L_f190: call ui_write_string
L_f193: mov ax,0x1
L_f196: push ax
L_f197: call transfer_show_file_estimate
L_f19a: pop bx
L_f19b: mov word [0xcee0],0x0
L_f1a1: mov di,[bp-0x4]
L_f1a4: jmp short L_f1ae
L_f1a6: sub_load si,si
L_f1a8: mov word [0xcee0],0x1
L_f1ae: mov word [sealink_next_block],0x1
L_f1b4: mov word [sealink_acked_block],0xffff
L_f1ba: sub_load ax,ax
L_f1bc: mov [0xceb2],ax
L_f1bf: mov [sealink_nak_count],ax
L_f1c2: mov [0xce0a],ax
L_f1c5: mov [0xcdfe],ax
L_f1c8: mov [0xcdf2],ax
L_f1cb: mov word [sealink_crc_mode],0x2
L_f1d1: call transfer_mark_first_arrival
L_f1d4: mov [bp-0x2],si
L_f1d7: cmp [sealink_acked_block],si
L_f1db: jl short L_f1e0
L_f1dd: jmp near L_f269
L_f1e0: call keyboard_escape_pressed
L_f1e3: or_load ax,ax
L_f1e5: jnz short L_f264
L_f1e7: call uart_carrier_ok
L_f1ea: or_load ax,ax
L_f1ec: jz short L_f25a
L_f1ee: cmp word [0xcdfe],0x1
L_f1f3: sbb_load ax,ax
L_f1f5: and al,0xfb
L_f1f7: add ax,strict word 0x6
L_f1fa: add ax,[sealink_acked_block]
L_f1fe: cmp ax,[sealink_next_block]
L_f202: jl short L_f241
L_f204: cmp [sealink_next_block],si
L_f208: jnl short L_f22d
L_f20a: cmp word [sealink_next_block],0x0
L_f20f: jng short L_f220
L_f211: push word [sealink_next_block]
L_f215: push word [transfer_file]
L_f219: call sealink_send_data_block
L_f21c: pop bx
L_f21d: pop bx
L_f21e: jmp short L_f23d
L_f220: sub_load ax,ax
L_f222: push ax
L_f223: lea ax,[bp-0x84]
L_f227: push ax
L_f228: call sealink_transmit_block
L_f22b: jmp short L_f21c
L_f22d: cmp [sealink_next_block],si
L_f231: jnz short L_f23d
L_f233: mov ax,0x4
L_f236: push ax
L_f237: call uart_transmit_byte
L_f23a: mov di,0x1
L_f23d: inc word [sealink_next_block]
L_f241: push di
L_f242: call sealink_poll_replies
L_f245: pop bx
L_f246: cmp word [sealink_nak_count],0xa
L_f24b: jng short L_f1d7
L_f24d: mov ax,0xa
L_f250: push ax
L_f251: call transfer_show_status
L_f254: pop bx
L_f255: call ui_wait_two_seconds
L_f258: jmp short L_f27a
L_f25a: mov ax,0xf
L_f25d: push ax
L_f25e: call transfer_show_status
L_f261: pop bx
L_f262: jmp short L_f27a
L_f264: mov ax,0xb
L_f267: jmp short L_f25d
L_f269: or_load si,si
L_f26b: jz short L_f275
L_f26d: push word [transfer_file]
L_f271: call crt_fclose
L_f274: pop bx
L_f275: mov ax,0x1
L_f278: jmp short L_f28a
L_f27a: cmp word [bp-0x2],0x0
L_f27e: jz short L_f288
L_f280: push word [transfer_file]
L_f284: call crt_fclose
L_f287: pop bx
L_f288: sub_load ax,ax
L_f28a: pop si
L_f28b: pop di
L_f28c: mov_load sp,bp
L_f28e: pop bp
L_f28f: ret

sealink_poll_replies:
        push bp
L_f291: mov_load bp,sp
L_f293: push si
L_f294: jmp near L_f3ef
L_f297: cmp si,0x18
L_f29a: jnz short L_f2b8
L_f29c: call uart_header_byte
L_f29f: cmp_load ax,si
L_f2a1: jnz short L_f2b8
L_f2a3: mov ax,0xb
L_f2a6: push ax
L_f2a7: call transfer_show_status
L_f2aa: pop bx
L_f2ab: mov ax,0x1
L_f2ae: push ax
L_f2af: mov ax,0xcd94
L_f2b2: push ax
L_f2b3: call crt_longjmp
L_f2b6: pop bx
L_f2b7: pop bx
L_f2b8: cmp word [0xce0a],0x3
L_f2bd: jz short L_f2c9
L_f2bf: cmp word [0xce0a],0x4
L_f2c4: jz short L_f2c9
L_f2c6: jmp near L_f34a
L_f2c9: mov word [0xcdfe],0x0
L_f2cf: mov_load ax,si
L_f2d1: xor al,0xff
L_f2d3: cmp ax,[0x8fd8]
L_f2d7: jnz short L_f344
L_f2d9: mov al,[sealink_next_block]
L_f2dc: sub al,[0x8fd8]
L_f2e0: sub_load ah,ah
L_f2e2: sub ax,[sealink_next_block]
L_f2e6: neg ax
L_f2e8: mov [0x8fd8],ax
L_f2eb: or_load ax,ax
L_f2ed: jl short L_f344
L_f2ef: mov ax,[sealink_next_block]
L_f2f2: cmp [0x8fd8],ax
L_f2f6: jg short L_f344
L_f2f8: sub ax,strict word 0x14
L_f2fb: cmp ax,[0x8fd8]
L_f2ff: jnl short L_f344
L_f301: mov word [0xcdfe],0x1
L_f307: cmp word [0xce0a],0x3
L_f30c: jnz short L_f31f
L_f30e: mov ax,[0x8fd8]
L_f311: cmp ax,[sealink_acked_block]
L_f315: jnl short L_f31a
L_f317: mov ax,[sealink_acked_block]
L_f31a: mov [sealink_acked_block],ax
L_f31d: jmp short L_f344
L_f31f: mov ax,[0x8fd8]
L_f322: or_load ax,ax
L_f324: jnl short L_f328
L_f326: sub_load ax,ax
L_f328: mov [sealink_next_block],ax
L_f32b: or_load ax,ax
L_f32d: jz short L_f344
L_f32f: cmp word [bp+0x4],0x0
L_f333: jnz short L_f344
L_f335: inc word [transfer_error_count]
L_f339: mov ax,0x9
L_f33c: push ax
L_f33d: call transfer_show_status
L_f340: pop bx
L_f341: call transfer_progress_update
L_f344: mov word [0xce0a],0x5
L_f34a: cmp word [0xce0a],0x1
L_f34f: jz short L_f358
L_f351: cmp word [0xce0a],0x2
L_f356: jnz short L_f361
L_f358: mov [0x8fd8],si
L_f35c: add word [0xce0a],0x2
L_f361: cmp word [0xcdfe],0x0
L_f366: jz short L_f36f
L_f368: cmp word [0xce0a],0x0
L_f36d: jnz short L_f3e2
L_f36f: cmp si,0x6
L_f372: jnz short L_f38d
L_f374: cmp word [0xcdfe],0x0
L_f379: jnz short L_f37f
L_f37b: inc word [sealink_acked_block]
L_f37f: mov word [0xce0a],0x1
L_f385: mov word [sealink_nak_count],0x0
L_f38b: jmp short L_f3e2
L_f38d: cmp si,0x43
L_f390: jz short L_f397
L_f392: cmp si,0x15
L_f395: jnz short L_f3e2
L_f397: cmp word [sealink_crc_mode],0x1
L_f39c: jng short L_f3bf
L_f39e: mov ax,0x93e
L_f3a1: push ax
L_f3a2: push word [transfer_window]
L_f3a6: cmp si,0x43
L_f3a9: jnz short L_f3b0
L_f3ab: mov bx,0x1
L_f3ae: jmp short L_f3b2
L_f3b0: sub_load bx,bx
L_f3b2: mov [sealink_crc_mode],bx
L_f3b6: shl bx,1
L_f3b8: push word [bx+0x2e44]
L_f3bc: call ui_write_string
L_f3bf: cmp word [0xcdfe],0x0
L_f3c4: jnz short L_f3cd
L_f3c6: mov ax,[sealink_acked_block]
L_f3c9: inc ax
L_f3ca: mov [sealink_next_block],ax
L_f3cd: mov word [0xce0a],0x2
L_f3d3: inc word [sealink_nak_count]
L_f3d7: cmp word [0xcdf2],0x0
L_f3dc: jz short L_f3e2
L_f3de: inc word [0xceb2]
L_f3e2: cmp word [0xce0a],0x5
L_f3e7: jnz short L_f3ef
L_f3e9: mov word [0xce0a],0x0
L_f3ef: call uart_receive_byte
L_f3f2: mov_load si,ax
L_f3f4: cmp si,0xffffffffffffffff
L_f3f7: jz short L_f3fc
L_f3f9: jmp near L_f297
L_f3fc: cmp word [0xcee0],0x0
L_f401: jz short L_f413
L_f403: inc word [0xcee0]
L_f407: cmp word [0xcee0],0xea60
L_f40d: jna short L_f413
L_f40f: inc word [sealink_acked_block]
L_f413: pop si
L_f414: mov_load sp,bp
L_f416: pop bp
L_f417: ret

sealink_send_data_block:
        push bp
L_f419: mov_load bp,sp
L_f41b: sub sp,0x80
L_f41f: mov ax,[0xcdf2]
L_f422: sub ax,[bp+0x6]
L_f425: inc ax
L_f426: jz short L_f440
L_f428: sub_load ax,ax
L_f42a: push ax
L_f42b: mov ax,[bp+0x6]
L_f42e: dec ax
L_f42f: cwd
L_f430: mov cl,0x7
L_f432: call crt_lshl_core
L_f435: push dx
L_f436: push ax
L_f437: push word [bp+0x4]
L_f43a: call crt_fseek
L_f43d: add sp,0x8
L_f440: mov ax,[bp+0x6]
L_f443: mov [0xcdf2],ax
L_f446: mov [transfer_accepted_count],ax
L_f449: cwd
L_f44a: mov cl,0x7
L_f44c: call crt_lshl_core
L_f44f: mov [transfer_received_bytes],ax
L_f452: mov [transfer_received_bytes+2],dx
L_f456: call transfer_progress_update
L_f459: mov ax,0x80
L_f45c: push ax
L_f45d: mov cx,0x1a
L_f460: push cx
L_f461: lea cx,[bp-0x80]
L_f464: push cx
L_f465: call aspect_string_fill
L_f468: add sp,0x6
L_f46b: push word [bp+0x4]
L_f46e: mov ax,0x80
L_f471: push ax
L_f472: mov ax,0x1
L_f475: push ax
L_f476: lea ax,[bp-0x80]
L_f479: push ax
L_f47a: call crt_fread
L_f47d: add sp,0x8
L_f480: push word [bp+0x6]
L_f483: lea ax,[bp-0x80]
L_f486: push ax
L_f487: call sealink_transmit_block
L_f48a: pop bx
L_f48b: pop bx
L_f48c: mov_load sp,bp
L_f48e: pop bp
L_f48f: ret

sealink_transmit_block:
        push bp
L_f491: mov_load bp,sp
L_f493: sub sp,0x4
L_f496: push di
L_f497: push si
L_f498: mov si,[bp+0x4]
L_f49b: mov ax,0x1
L_f49e: push ax
L_f49f: call uart_transmit_byte
L_f4a2: push word [bp+0x6]
L_f4a5: call uart_transmit_byte
L_f4a8: mov ax,[bp+0x6]
L_f4ab: xor al,0xff
L_f4ad: push ax
L_f4ae: call uart_transmit_byte
L_f4b1: sub_load ax,ax
L_f4b3: mov [bp-0x4],ax
L_f4b6: mov_load di,ax
L_f4b8: jmp short L_f4de
L_f4ba: cmp word [sealink_crc_mode],0x0
L_f4bf: jz short L_f4ce
L_f4c1: mov al,[si]
L_f4c3: sub_load ah,ah
L_f4c5: push ax
L_f4c6: push di
L_f4c7: call transfer_crc_update_original
L_f4ca: mov_load di,ax
L_f4cc: jmp short L_f4d4
L_f4ce: mov al,[si]
L_f4d0: sub_load ah,ah
L_f4d2: add_load di,ax
L_f4d4: lodsb
L_f4d5: sub_load ah,ah
L_f4d7: push ax
L_f4d8: call uart_transmit_byte
L_f4db: inc word [bp-0x4]
L_f4de: cmp word [bp-0x4],0x80
L_f4e3: jl short L_f4ba
L_f4e5: cmp word [sealink_crc_mode],0x0
L_f4ea: jz short L_f501
L_f4ec: push di
L_f4ed: call transfer_crc_finish_original
L_f4f0: pop bx
L_f4f1: mov_load di,ax
L_f4f3: mov_load al,ah
L_f4f5: cbw
L_f4f6: push ax
L_f4f7: call uart_transmit_byte
L_f4fa: mov_load ax,di
L_f4fc: sub_load ah,ah
L_f4fe: push ax
L_f4ff: jmp short L_f502
L_f501: push di
L_f502: call uart_transmit_byte
L_f505: mov ax,0x1
L_f508: pop si
L_f509: pop di
L_f50a: mov_load sp,bp
L_f50c: pop bp
L_f50d: ret
; bytes REA does not decode as code
L_f50e: db 0x00,0x00
