; Recovered PCPlus 2.01 overlay 26: SEALINK receive.
; Not original source: an exact, editable re-expression of original PCPlus 2.01
; bytes (SHA-256 6401ccfddaf3aa5fe923ddeb5a76423b9216880dff6be2891e38ffcce8716904).
; Region: overlay 26, CS-relative [0xf0e0, 0xf530), file offset 139360, 1104 bytes.
; Names are analyst annotations (reconstruction/symbols.json for resident services);
; ext_XXXX are unnamed services outside this range.
BITS 16
CPU 8086
ORG 0xf0e0
%define dial_seconds 0x3323
%define transfer_file_exists_in_dir 0x369a
%define ui_wait_two_seconds 0x379e
%define metadata_basename 0x3ea4
%define keyboard_escape_pressed 0x3f4b
%define transfer_send_ack 0x40b1
%define transfer_send_nak 0x40b9
%define uart_carrier_ok 0x4861
%define transfer_crc_update_original 0x5c42
%define transfer_crc_finish_original 0x5c5c
%define uart_header_byte 0x5ca0
%define ui_write_string 0x6bf0
%define crt_strcpy 0x8268
%define crt_fclose 0x8318
%define crt_fopen 0x841a
%define crt_putc 0x8436
%define crt_strcat 0x8bea
%define crt_setjmp 0x9048
%define crt_longjmp 0x9065
%define crt_unlink 0x9086
%define native_long_divide_value 0x9a1a
%define uart_receive_byte 0xaa65
%define uart_transmit_byte 0xab0b
%define transfer_session_reset 0xd656
%define transfer_progress_update 0xe322
%define transfer_show_status 0xe498
%define transfer_show_file_estimate 0xee10
%define transfer_clear_byte_totals 0xefb0
%define transfer_show_filename 0xf01c
%define transfer_mark_first_arrival 0xf0d4
%define transfer_window 0x1f76 ; DS global
%define transfer_received_bytes 0x8ffa ; DS global
%define transfer_declared_length 0x9006 ; DS global
%define transfer_session_bytes 0xcb2c ; DS global
%define transfer_file 0xcbaa ; DS global
%define transfer_accepted_count 0xcd80 ; DS global
%define transfer_error_count 0xcd8a ; DS global
%define sealink_rx_block_number 0xcde2 ; DS global
%define sealink_crc_mode 0xce3c ; DS global
%include "encodings.inc"
%include "lift.inc"


sealink_receive_batch:
        push bp
L_f0e1: mov_load bp,sp
L_f0e3: push si
L_f0e4: call transfer_session_reset
L_f0e7: call transfer_clear_byte_totals
L_f0ea: call transfer_show_filename
L_f0ed: call sealink_receive_file
L_f0f0: mov_load si,ax
L_f0f2: or_load si,si
L_f0f4: jz short L_f0fb
L_f0f6: inc si
L_f0f7: jnz short L_f0e4
L_f0f9: jmp short L_f100
L_f0fb: mov ax,0x1
L_f0fe: jmp short L_f102
L_f100: sub_load ax,ax
L_f102: pop si
L_f103: mov_load sp,bp
L_f105: pop bp
L_f106: ret

sealink_receive_file:
        push bp
L_f108: mov_load bp,sp
L_f10a: sub sp,0x176
L_f10e: push si
L_f10f: mov word [bp-0x12],0x0
L_f114: mov ax,0xcd94
L_f117: push ax
L_f118: call crt_setjmp
L_f11b: pop bx
L_f11c: or_load ax,ax
L_f11e: jz short L_f123
L_f120: jmp near L_f41d
L_f123: mov word [bp-0x10],0xfff6
L_f128: mov word [sealink_crc_mode],0x1
L_f12e: mov [bp-0x8],ax
L_f131: mov [0xceb2],ax
L_f134: mov [bp-0xe],ax
L_f137: mov ax,0x93e
L_f13a: push ax
L_f13b: push word [transfer_window]
L_f13f: push word [0x2e46]
L_f143: call ui_write_string
L_f146: call transfer_mark_first_arrival
L_f149: cmp word [bp-0x8],0x1
L_f14d: jng short L_f162
L_f14f: inc word [0xceb2]
L_f153: inc word [transfer_error_count]
L_f157: mov ax,0x9
L_f15a: push ax
L_f15b: call transfer_show_status
L_f15e: pop bx
L_f15f: call transfer_progress_update
L_f162: inc word [bp-0x10]
L_f165: cmp word [bp-0x10],0xa
L_f169: jng short L_f16e
L_f16b: jmp near L_f41d
L_f16e: cmp word [bp-0x10],0x0
L_f172: jnz short L_f17a
L_f174: mov word [sealink_crc_mode],0x0
L_f17a: push word [bp-0x8]
L_f17d: sub_load ax,ax
L_f17f: push ax
L_f180: call sealink_send_response
L_f183: pop bx
L_f184: pop bx
L_f185: call keyboard_escape_pressed
L_f188: or_load ax,ax
L_f18a: jz short L_f18f
L_f18c: jmp near L_f40d
L_f18f: call uart_carrier_ok
L_f192: or_load ax,ax
L_f194: jnz short L_f199
L_f196: jmp near L_f403
L_f199: mov word [bp-0x4],0x5
L_f19e: call dial_seconds
L_f1a1: mov [bp-0x6],ax
L_f1a4: cmp word [bp-0x4],0x0
L_f1a8: jnz short L_f1ad
L_f1aa: jmp near L_f3df
L_f1ad: call uart_receive_byte
L_f1b0: mov [bp-0x2],ax
L_f1b3: cmp ax,strict word 0x4
L_f1b6: jnz short L_f202
L_f1b8: cmp word [bp-0xe],0x0
L_f1bc: jz short L_f1c9
L_f1be: mov ax,[bp-0xe]
L_f1c1: cmp [bp-0x8],ax
L_f1c4: jz short L_f1c9
L_f1c6: jmp near L_f329
L_f1c9: push word [bp-0x8]
L_f1cc: sub_load ax,ax
L_f1ce: push ax
L_f1cf: call sealink_send_response
L_f1d2: pop bx
L_f1d3: pop bx
L_f1d4: call uart_header_byte
L_f1d7: cmp ax,strict word 0x4
L_f1da: jz short L_f1df
L_f1dc: jmp near L_f149
L_f1df: push word [bp-0x8]
L_f1e2: mov ax,0x1
L_f1e5: push ax
L_f1e6: call sealink_send_response
L_f1e9: pop bx
L_f1ea: pop bx
L_f1eb: cmp word [bp-0x8],0x1
L_f1ef: jg short L_f1f4
L_f1f1: jmp near L_f3ea
L_f1f4: push word [transfer_file]
L_f1f8: call crt_fclose
L_f1fb: pop bx
L_f1fc: mov ax,0x1
L_f1ff: jmp near L_f430
L_f202: mov_load dx,ax
L_f204: cmp dx,0x1
L_f207: jz short L_f20c
L_f209: jmp near L_f307
L_f20c: call uart_header_byte
L_f20f: mov [sealink_rx_block_number],ax
L_f212: call uart_header_byte
L_f215: mov cx,[sealink_rx_block_number]
L_f219: xor cl,0xff
L_f21c: cmp_load ax,cx
L_f21e: jz short L_f223
L_f220: jmp near L_f329
L_f223: mov dl,[bp-0x8]
L_f226: sub_load dh,dh
L_f228: cmp word [sealink_rx_block_number],0x0
L_f22d: jnz short L_f235
L_f22f: cmp word [bp-0x8],0x1
L_f233: jng short L_f238
L_f235: jmp near L_f349
L_f238: lea ax,[bp-0xf6]
L_f23c: push ax
L_f23d: call sealink_receive_block_data
L_f240: pop bx
L_f241: or_load ax,ax
L_f243: jz short L_f248
L_f245: jmp near L_f3cd
L_f248: push word [sealink_rx_block_number]
L_f24c: mov ax,0x1
L_f24f: push ax
L_f250: call sealink_send_response
L_f253: pop bx
L_f254: pop bx
L_f255: cmp word [bp-0x12],0x0
L_f259: jnz short L_f2c0
L_f25b: lea ax,[bp-0xee]
L_f25f: push ax
L_f260: call transfer_file_exists_in_dir
L_f263: pop bx
L_f264: or_load ax,ax
L_f266: jz short L_f275
L_f268: mov byte [bp-0xee],0x24
L_f26d: mov ax,0xe
L_f270: push ax
L_f271: call transfer_show_status
L_f274: pop bx
L_f275: mov ax,0x1ea0
L_f278: push ax
L_f279: lea ax,[bp-0x76]
L_f27c: push ax
L_f27d: call crt_strcpy
L_f280: pop bx
L_f281: pop bx
L_f282: lea ax,[bp-0xee]
L_f286: push ax
L_f287: lea ax,[bp-0x76]
L_f28a: push ax
L_f28b: call crt_strcat
L_f28e: pop bx
L_f28f: pop bx
L_f290: mov ax,0x73e
L_f293: push ax
L_f294: push word [transfer_window]
L_f298: lea ax,[bp-0x76]
L_f29b: push ax
L_f29c: call metadata_basename
L_f29f: pop bx
L_f2a0: push ax
L_f2a1: call ui_write_string
L_f2a4: mov word [bp-0x12],0x1
L_f2a9: mov ax,0x782c
L_f2ac: push ax
L_f2ad: lea ax,[bp-0x76]
L_f2b0: push ax
L_f2b1: call crt_fopen
L_f2b4: pop bx
L_f2b5: pop bx
L_f2b6: mov [transfer_file],ax
L_f2b9: or_load ax,ax
L_f2bb: jnz short L_f2c0
L_f2bd: jmp near L_f3f6
L_f2c0: mov ax,[bp-0xf6]
L_f2c4: mov dx,[bp-0xf4]
L_f2c8: mov [bp-0xc],ax
L_f2cb: mov [bp-0xa],dx
L_f2ce: or_load dx,ax
L_f2d0: jz short L_f2ff
L_f2d2: mov dx,[bp-0xf4]
L_f2d6: mov [transfer_declared_length],ax
L_f2d9: mov [transfer_declared_length+2],dx
L_f2dd: sub_load ax,ax
L_f2df: push ax
L_f2e0: call transfer_show_file_estimate
L_f2e3: pop bx
L_f2e4: mov ax,0x80
L_f2e7: cwd
L_f2e8: push dx
L_f2e9: push ax
L_f2ea: mov ax,[bp-0xc]
L_f2ed: mov dx,[bp-0xa]
L_f2f0: add ax,strict word 0x7f
L_f2f3: adc dx,0x0
L_f2f6: push dx
L_f2f7: push ax
L_f2f8: call native_long_divide_value
L_f2fb: inc ax
L_f2fc: mov [bp-0xe],ax
L_f2ff: mov word [bp-0x8],0x1
L_f304: jmp near L_f185
L_f307: cmp dx,0x18
L_f30a: jnz short L_f329
L_f30c: call uart_header_byte
L_f30f: cmp ax,strict word 0x18
L_f312: jnz short L_f329
L_f314: mov ax,0xb
L_f317: push ax
L_f318: call transfer_show_status
L_f31b: pop bx
L_f31c: mov ax,0x1
L_f31f: push ax
L_f320: mov ax,0xcd94
L_f323: push ax
L_f324: call crt_longjmp
L_f327: pop bx
L_f328: pop bx
L_f329: cmp word [bp-0x4],0x0
L_f32d: jnz short L_f332
L_f32f: jmp near L_f1a4
L_f332: call dial_seconds
L_f335: cmp ax,[bp-0x6]
L_f338: jnz short L_f33d
L_f33a: jmp near L_f1a4
L_f33d: call dial_seconds
L_f340: mov [bp-0x6],ax
L_f343: dec word [bp-0x4]
L_f346: jmp near L_f1a4
L_f349: cmp [sealink_rx_block_number],dx
L_f34d: jnz short L_f3a8
L_f34f: lea ax,[bp-0x176]
L_f353: push ax
L_f354: call sealink_receive_block_data
L_f357: pop bx
L_f358: or_load ax,ax
L_f35a: jz short L_f35f
L_f35c: jmp near L_f149
L_f35f: push word [sealink_rx_block_number]
L_f363: mov ax,0x1
L_f366: push ax
L_f367: call sealink_send_response
L_f36a: pop bx
L_f36b: pop bx
L_f36c: sub_load si,si
L_f36e: cmp word [bp-0xe],0x0
L_f372: jz short L_f384
L_f374: mov ax,[bp-0xa]
L_f377: or ax,[bp-0xc]
L_f37a: jz short L_f39d
L_f37c: sub word [bp-0xc],0x1
L_f380: sbb word [bp-0xa],0x0
L_f384: push word [transfer_file]
L_f388: mov al,[bp+si-0x176]
L_f38c: cbw
L_f38d: push ax
L_f38e: call crt_putc
L_f391: pop bx
L_f392: pop bx
L_f393: inc ax
L_f394: jz short L_f412
L_f396: inc si
L_f397: cmp si,0x80
L_f39b: jl short L_f36e
L_f39d: mov word [bp-0x10],0x0
L_f3a2: inc word [bp-0x8]
L_f3a5: jmp near L_f185
L_f3a8: cmp [sealink_rx_block_number],dx
L_f3ac: jl short L_f3ba
L_f3ae: add dx,0x64
L_f3b1: cmp dx,[sealink_rx_block_number]
L_f3b5: jl short L_f3ba
L_f3b7: jmp near L_f185
L_f3ba: lea ax,[bp-0x176]
L_f3be: push ax
L_f3bf: call sealink_receive_block_data
L_f3c2: pop bx
L_f3c3: push word [sealink_rx_block_number]
L_f3c7: mov ax,0x1
L_f3ca: jmp near L_f17f
L_f3cd: inc word [transfer_error_count]
L_f3d1: mov ax,0x9
L_f3d4: push ax
L_f3d5: call transfer_show_status
L_f3d8: pop bx
L_f3d9: call transfer_progress_update
L_f3dc: jmp near L_f149
L_f3df: mov ax,0x1
L_f3e2: push ax
L_f3e3: call transfer_show_status
L_f3e6: pop bx
L_f3e7: jmp near L_f149
L_f3ea: push word [transfer_file]
L_f3ee: call crt_fclose
L_f3f1: pop bx
L_f3f2: sub_load ax,ax
L_f3f4: jmp short L_f430
L_f3f6: mov ax,0xc
L_f3f9: push ax
L_f3fa: call transfer_show_status
L_f3fd: pop bx
L_f3fe: call ui_wait_two_seconds
L_f401: jmp short L_f42d
L_f403: mov ax,0xf
L_f406: push ax
L_f407: call transfer_show_status
L_f40a: pop bx
L_f40b: jmp short L_f41d
L_f40d: mov ax,0xb
L_f410: jmp short L_f406
L_f412: mov ax,0x3
L_f415: push ax
L_f416: call transfer_show_status
L_f419: pop bx
L_f41a: call ui_wait_two_seconds
L_f41d: push word [transfer_file]
L_f421: call crt_fclose
L_f424: pop bx
L_f425: lea ax,[bp-0x76]
L_f428: push ax
L_f429: call crt_unlink
L_f42c: pop bx
L_f42d: mov ax,0xffff
L_f430: pop si
L_f431: mov_load sp,bp
L_f433: pop bp
L_f434: ret

sealink_send_response:
        push bp
L_f436: mov_load bp,sp
L_f438: cmp word [bp+0x4],0x0
L_f43c: jz short L_f443
L_f43e: call transfer_send_ack
L_f441: jmp short L_f456
L_f443: cmp word [sealink_crc_mode],0x0
L_f448: jz short L_f453
L_f44a: mov ax,0x43
L_f44d: push ax
L_f44e: call uart_transmit_byte
L_f451: jmp short L_f456
L_f453: call transfer_send_nak
L_f456: push word [bp+0x6]
L_f459: call uart_transmit_byte
L_f45c: mov ax,[bp+0x6]
L_f45f: xor al,0xff
L_f461: push ax
L_f462: call uart_transmit_byte
L_f465: mov_load sp,bp
L_f467: pop bp
L_f468: ret

sealink_receive_block_data:
        push bp
L_f46a: mov_load bp,sp
L_f46c: sub sp,0x4
L_f46f: push di
L_f470: push si
L_f471: sub_load di,di
L_f473: mov [bp-0x2],di
L_f476: cmp word [bp-0x2],0x80
L_f47b: jnl short L_f4b5
L_f47d: call uart_header_byte
L_f480: mov_load si,ax
L_f482: cmp si,0xffffffffffffffff
L_f485: jz short L_f4a8
L_f487: cmp word [sealink_crc_mode],0x0
L_f48c: jz short L_f497
L_f48e: push si
L_f48f: push di
L_f490: call transfer_crc_update_original
L_f493: mov_load di,ax
L_f495: jmp short L_f499
L_f497: add_load di,si
L_f499: mov_load ax,si
L_f49b: mov bx,[bp+0x4]
L_f49e: inc word [bp+0x4]
L_f4a1: mov [bx],al
L_f4a3: inc word [bp-0x2]
L_f4a6: jmp short L_f476
L_f4a8: mov ax,0x2
L_f4ab: push ax
L_f4ac: call transfer_show_status
L_f4af: pop bx
L_f4b0: mov ax,0x7982
L_f4b3: jmp short L_f529
L_f4b5: cmp word [sealink_crc_mode],0x0
L_f4ba: jz short L_f4d5
L_f4bc: push di
L_f4bd: call transfer_crc_finish_original
L_f4c0: pop bx
L_f4c1: mov_load di,ax
L_f4c3: call uart_header_byte
L_f4c6: mov_load si,ax
L_f4c8: call uart_header_byte
L_f4cb: mov_load cx,si
L_f4cd: mov_load ch,cl
L_f4cf: sub_load cl,cl
L_f4d1: or_load ax,cx
L_f4d3: jmp short L_f4de
L_f4d5: and di,0xff
L_f4d9: call uart_header_byte
L_f4dc: sub_load ah,ah
L_f4de: cmp_load di,ax
L_f4e0: jnz short L_f50a
L_f4e2: cmp word [sealink_rx_block_number],0x0
L_f4e7: jz short L_f506
L_f4e9: inc word [transfer_accepted_count]
L_f4ed: add word [transfer_received_bytes],0x80
L_f4f3: adc word [transfer_received_bytes+2],0x0
L_f4f8: add word [transfer_session_bytes],0x80
L_f4fe: adc word [transfer_session_bytes+2],0x0
L_f503: call transfer_progress_update
L_f506: sub_load ax,ax
L_f508: jmp short L_f529
L_f50a: cmp word [sealink_crc_mode],0x0
L_f50f: jz short L_f51e
L_f511: mov ax,0x6
L_f514: push ax
L_f515: call transfer_show_status
L_f518: pop bx
L_f519: mov ax,0x7988
L_f51c: jmp short L_f529
L_f51e: mov ax,0x5
L_f521: push ax
L_f522: call transfer_show_status
L_f525: pop bx
L_f526: mov ax,0x798c
L_f529: pop si
L_f52a: pop di
L_f52b: mov_load sp,bp
L_f52d: pop bp
L_f52e: ret
; bytes REA does not decode as code
L_f52f: db 0x00
