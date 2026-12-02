; Recovered PCPlus 2.01 overlay 24: WXMODEM receive.
; Not original source: an exact, editable re-expression of original PCPlus 2.01
; bytes (SHA-256 6401ccfddaf3aa5fe923ddeb5a76423b9216880dff6be2891e38ffcce8716904).
; Region: overlay 24, CS-relative [0xf100, 0xf530), file offset 137216, 1072 bytes.
; Names are analyst annotations (reconstruction/symbols.json for resident services);
; ext_XXXX are unnamed services outside this range.
BITS 16
CPU 8086
ORG 0xf100
%define dial_seconds 0x3323
%define ui_wait_two_seconds 0x379e
%define files_receive_timestamp 0x3af8
%define keyboard_escape_pressed 0x3f4b
%define transfer_send_ack 0x40b1
%define transfer_send_nak 0x40b9
%define uart_carrier_ok 0x4861
%define transfer_crc_buffer 0x5c77
%define aspect_end_wait_delay 0x6b72
%define ui_write_string 0x6bf0
%define crt_fclose 0x8318
%define crt_fwrite 0x86ac
%define crt_setjmp 0x9048
%define crt_longjmp 0x9065
%define crt_lmod 0x9c7c
%define uart_available 0xaad9
%define uart_transmit_byte 0xab0b
%define transfer_progress_update 0xe322
%define transfer_show_status 0xe498
%define transfer_check_double_cancel 0xf050
%define transfer_drain_until_quiet 0xf0e0
%define transfer_window 0x1f76 ; DS global
%define wxmodem_window_size 0x39ba ; DS global
%define transfer_buffer 0x39c0 ; DS global
%define uart_rx_count 0x8e20 ; DS global
%define transfer_received_bytes 0x8ffa ; DS global
%define transfer_declared_length 0x9006 ; DS global
%define transfer_session_bytes 0xcb2c ; DS global
%define transfer_block_size 0xcb5e ; DS global
%define transfer_file 0xcbaa ; DS global
%define transfer_crc_high 0xcbae ; DS global
%define transfer_crc_low 0xcbb2 ; DS global
%define transfer_block_number 0xcc9a ; DS global
%define transfer_buffer_used 0xcd34 ; DS global
%define transfer_accepted_count 0xcd80 ; DS global
%define transfer_error_count 0xcd8a ; DS global
%define aspect_failure_flag 0xd124 ; DS global
%include "encodings.inc"
%include "lift.inc"


wxmodem_receive_file:
        push bp
L_f101: mov_load bp,sp
L_f103: sub sp,0x8
L_f106: push di
L_f107: push si
L_f108: mov word [0xcde6],0x0
L_f10e: mov ax,0x93e
L_f111: push ax
L_f112: push word [transfer_window]
L_f116: push word [0x2e46]
L_f11a: call ui_write_string
L_f11d: mov ax,0xcd94
L_f120: push ax
L_f121: call crt_setjmp
L_f124: pop bx
L_f125: mov_load si,ax
L_f127: or_load si,si
L_f129: jz short L_f1a1
L_f12b: cmp si,0x7
L_f12e: jnz short L_f135
L_f130: mov ax,0xb
L_f133: jmp short L_f138
L_f135: mov ax,0xf
L_f138: push ax
L_f139: call transfer_show_status
L_f13c: pop bx
L_f13d: push word [transfer_file]
L_f141: call crt_fclose
L_f144: pop bx
L_f145: sub_load ax,ax
L_f147: jmp near L_f503
L_f14a: or_load di,di
L_f14c: jng short L_f164
L_f14e: call dial_seconds
L_f151: cmp_load ax,si
L_f153: jz short L_f15b
L_f155: call dial_seconds
L_f158: mov_load si,ax
L_f15a: dec di
L_f15b: mov ax,[transfer_block_size]
L_f15e: cmp [uart_rx_count],ax
L_f162: jl short L_f14a
L_f164: cmp [uart_rx_count],ax
L_f168: jl short L_f16d
L_f16a: jmp near L_f221
L_f16d: inc word [bp-0x6]
L_f170: inc word [transfer_error_count]
L_f174: call transfer_drain_until_quiet
L_f177: mov ax,0x11
L_f17a: push ax
L_f17b: call uart_transmit_byte
L_f17e: call transfer_send_nak
L_f181: mov al,[transfer_block_number]
L_f184: inc al
L_f186: and ax,strict word 0x3
L_f189: push ax
L_f18a: call uart_transmit_byte
L_f18d: mov ax,[wxmodem_window_size]
L_f190: mov [0xcde6],ax
L_f193: mov ax,0x2
L_f196: push ax
L_f197: call transfer_show_status
L_f19a: pop bx
L_f19b: call transfer_progress_update
L_f19e: call transfer_drain_until_quiet
L_f1a1: mov si,[bp-0x4]
L_f1a4: cmp word [bp-0x6],0xf
L_f1a8: jnz short L_f1ad
L_f1aa: jmp near L_f453
L_f1ad: call keyboard_escape_pressed
L_f1b0: or_load ax,ax
L_f1b2: jz short L_f1c1
L_f1b4: mov ax,0x7
L_f1b7: push ax
L_f1b8: mov ax,0xcd94
L_f1bb: push ax
L_f1bc: call crt_longjmp
L_f1bf: pop bx
L_f1c0: pop bx
L_f1c1: call uart_carrier_ok
L_f1c4: or_load ax,ax
L_f1c6: jnz short L_f1d5
L_f1c8: mov ax,0xf
L_f1cb: push ax
L_f1cc: mov ax,0xcd94
L_f1cf: push ax
L_f1d0: call crt_longjmp
L_f1d3: pop bx
L_f1d4: pop bx
L_f1d5: cmp si,0x1
L_f1d8: jz short L_f1dd
L_f1da: jmp near L_f3ab
L_f1dd: mov word [transfer_block_size],0x80
L_f1e3: mov di,0x14
L_f1e6: mov ax,0xffff
L_f1e9: mov [bp-0x8],ax
L_f1ec: mov [bp-0x4],ax
L_f1ef: call wxmodem_read_escaped_byte
L_f1f2: mov [0xcc9c],ax
L_f1f5: call wxmodem_read_escaped_byte
L_f1f8: mov [0xcd32],ax
L_f1fb: xor al,0xff
L_f1fd: cmp ax,[0xcc9c]
L_f201: jz short L_f206
L_f203: jmp near L_f37b
L_f206: mov al,[transfer_block_number]
L_f209: inc al
L_f20b: sub_load ah,ah
L_f20d: cmp ax,[0xcc9c]
L_f211: jz short L_f216
L_f213: jmp near L_f340
L_f216: call dial_seconds
L_f219: mov [bp-0x2],ax
L_f21c: mov_load si,ax
L_f21e: jmp near L_f15b
L_f221: mov ax,[transfer_buffer_used]
L_f224: mov [bp-0x2],ax
L_f227: jmp short L_f238
L_f229: call wxmodem_read_escaped_byte
L_f22c: mov bx,[bp-0x2]
L_f22f: mov si,[transfer_buffer]
L_f233: mov [bx+si],al
L_f235: inc word [bp-0x2]
L_f238: mov ax,[transfer_buffer_used]
L_f23b: add ax,[transfer_block_size]
L_f23f: cmp ax,[bp-0x2]
L_f242: ja short L_f229
L_f244: push word [transfer_block_size]
L_f248: mov ax,[transfer_buffer_used]
L_f24b: add ax,[transfer_buffer]
L_f24f: push ax
L_f250: call transfer_crc_buffer
L_f253: pop bx
L_f254: pop bx
L_f255: mov_load cx,ax
L_f257: mov_load al,ah
L_f259: sub_load ah,ah
L_f25b: mov [transfer_crc_high],ax
L_f25e: sub_load ch,ch
L_f260: mov [transfer_crc_low],cx
L_f264: call wxmodem_read_escaped_byte
L_f267: mov [0xcc46],ax
L_f26a: call wxmodem_read_escaped_byte
L_f26d: mov [0xcc94],ax
L_f270: mov ax,[transfer_crc_high]
L_f273: cmp [0xcc46],ax
L_f277: jz short L_f27c
L_f279: jmp near L_f30f
L_f27c: mov ax,[transfer_crc_low]
L_f27f: cmp [0xcc94],ax
L_f283: jz short L_f288
L_f285: jmp near L_f30f
L_f288: inc word [transfer_accepted_count]
L_f28c: mov word [bp-0x6],0x0
L_f291: mov ax,[0xcc9c]
L_f294: mov [transfer_block_number],ax
L_f297: mov ax,[transfer_block_size]
L_f29a: add [transfer_buffer_used],ax
L_f29e: cwd
L_f29f: add [transfer_received_bytes],ax
L_f2a3: adc [transfer_received_bytes+2],dx
L_f2a7: add [transfer_session_bytes],ax
L_f2ab: adc [transfer_session_bytes+2],dx
L_f2af: call transfer_progress_update
L_f2b2: cmp word [transfer_buffer_used],0x2800
L_f2b8: jnz short L_f2fc
L_f2ba: mov ax,[transfer_declared_length+2]
L_f2bd: or ax,[transfer_declared_length]
L_f2c1: jz short L_f2d8
L_f2c3: mov ax,[transfer_received_bytes]
L_f2c6: mov dx,[transfer_received_bytes+2]
L_f2ca: cmp [transfer_declared_length+2],dx
L_f2ce: jl short L_f2fc
L_f2d0: jg short L_f2d8
L_f2d2: cmp [transfer_declared_length],ax
L_f2d6: jna short L_f2fc
L_f2d8: mov word [transfer_buffer_used],0x0
L_f2de: push word [transfer_file]
L_f2e2: mov ax,0x1
L_f2e5: push ax
L_f2e6: mov cx,0x2800
L_f2e9: push cx
L_f2ea: push word [transfer_buffer]
L_f2ee: call crt_fwrite
L_f2f1: add sp,0x8
L_f2f4: cmp ax,strict word 0x1
L_f2f7: jnc short L_f2fc
L_f2f9: jmp near L_f4a0
L_f2fc: mov si,[bp-0x4]
L_f2ff: call transfer_send_ack
L_f302: mov al,[0xcc9c]
L_f305: and ax,strict word 0x3
L_f308: push ax
L_f309: call uart_transmit_byte
L_f30c: jmp near L_f1a4
L_f30f: mov si,[bp-0x4]
L_f312: inc word [transfer_error_count]
L_f316: inc word [bp-0x6]
L_f319: call transfer_drain_until_quiet
L_f31c: call transfer_send_nak
L_f31f: mov al,[0xcc9c]
L_f322: and ax,strict word 0x3
L_f325: push ax
L_f326: call uart_transmit_byte
L_f329: call transfer_drain_until_quiet
L_f32c: mov ax,[wxmodem_window_size]
L_f32f: mov [0xcde6],ax
L_f332: mov ax,0x6
L_f335: push ax
L_f336: call transfer_show_status
L_f339: pop bx
L_f33a: call transfer_progress_update
L_f33d: jmp near L_f1a4
L_f340: cmp word [0xcde6],0x0
L_f345: jg short L_f371
L_f347: mov si,[bp-0x4]
L_f34a: inc word [transfer_error_count]
L_f34e: inc word [bp-0x6]
L_f351: call transfer_drain_until_quiet
L_f354: call transfer_send_nak
L_f357: mov al,[transfer_block_number]
L_f35a: inc al
L_f35c: and ax,strict word 0x3
L_f35f: push ax
L_f360: call uart_transmit_byte
L_f363: call transfer_drain_until_quiet
L_f366: mov ax,[wxmodem_window_size]
L_f369: mov [0xcde6],ax
L_f36c: mov ax,0x8
L_f36f: jmp short L_f335
L_f371: mov si,[bp-0x4]
L_f374: dec word [0xcde6]
L_f378: jmp near L_f1a4
L_f37b: inc word [transfer_error_count]
L_f37f: inc word [bp-0x6]
L_f382: call transfer_drain_until_quiet
L_f385: call transfer_send_nak
L_f388: mov al,[transfer_block_number]
L_f38b: inc al
L_f38d: and ax,strict word 0x3
L_f390: push ax
L_f391: call uart_transmit_byte
L_f394: call transfer_drain_until_quiet
L_f397: mov ax,[wxmodem_window_size]
L_f39a: mov [0xcde6],ax
L_f39d: mov ax,0x7
L_f3a0: push ax
L_f3a1: call transfer_show_status
L_f3a4: pop bx
L_f3a5: call transfer_progress_update
L_f3a8: jmp near L_f1a1
L_f3ab: cmp word [bp-0x8],0x4
L_f3af: jnz short L_f3ce
L_f3b1: cmp si,0x4
L_f3b4: jnz short L_f3ce
L_f3b6: cmp word [uart_rx_count],0x0
L_f3bb: jnz short L_f3ce
L_f3bd: mov ax,0x64
L_f3c0: push ax
L_f3c1: call aspect_end_wait_delay
L_f3c4: cmp word [uart_rx_count],0x0
L_f3c9: jnz short L_f3ce
L_f3cb: jmp near L_f453
L_f3ce: cmp si,0x4
L_f3d1: jnz short L_f3d6
L_f3d3: call transfer_send_nak
L_f3d6: mov [bp-0x8],si
L_f3d9: mov ax,0xf
L_f3dc: push ax
L_f3dd: call uart_available
L_f3e0: mov_load si,ax
L_f3e2: cmp si,0x16
L_f3e5: jz short L_f3f6
L_f3e7: cmp si,0x4
L_f3ea: jz short L_f3f6
L_f3ec: cmp si,0x18
L_f3ef: jz short L_f3f6
L_f3f1: cmp si,0xffffffffffffffff
L_f3f4: jnz short L_f3d9
L_f3f6: cmp si,0x16
L_f3f9: jnz short L_f405
L_f3fb: call wxmodem_read_escaped_byte
L_f3fe: mov_load si,ax
L_f400: cmp si,0x16
L_f403: jz short L_f3fb
L_f405: push si
L_f406: call transfer_check_double_cancel
L_f409: pop bx
L_f40a: mov_load ax,si
L_f40c: inc ax
L_f40d: jz short L_f412
L_f40f: jmp near L_f1a4
L_f412: cmp word [bp-0x8],0x4
L_f416: jnz short L_f41f
L_f418: cmp word [uart_rx_count],0x0
L_f41d: jz short L_f450
L_f41f: inc word [transfer_error_count]
L_f423: inc word [bp-0x6]
L_f426: call transfer_progress_update
L_f429: mov ax,0x1
L_f42c: push ax
L_f42d: call transfer_show_status
L_f430: pop bx
L_f431: mov ax,0x11
L_f434: push ax
L_f435: call uart_transmit_byte
L_f438: call transfer_send_nak
L_f43b: mov al,[transfer_block_number]
L_f43e: inc al
L_f440: and ax,strict word 0x3
L_f443: push ax
L_f444: call uart_transmit_byte
L_f447: mov ax,[wxmodem_window_size]
L_f44a: mov [0xcde6],ax
L_f44d: jmp near L_f1a4
L_f450: mov si,0x4
L_f453: cmp si,0x4
L_f456: jz short L_f45b
L_f458: jmp near L_f503
L_f45b: call transfer_send_ack
L_f45e: mov ax,[transfer_declared_length+2]
L_f461: or ax,[transfer_declared_length]
L_f465: jz short L_f4dc
L_f467: mov ax,[transfer_block_size]
L_f46a: cwd
L_f46b: push dx
L_f46c: push ax
L_f46d: push word [transfer_declared_length+2]
L_f471: push word [transfer_declared_length]
L_f475: call crt_lmod
L_f478: or_load dx,ax
L_f47a: jz short L_f4b6
L_f47c: push word [transfer_file]
L_f480: mov ax,0x1
L_f483: push ax
L_f484: mov ax,[transfer_block_size]
L_f487: cwd
L_f488: push dx
L_f489: push ax
L_f48a: push word [transfer_declared_length+2]
L_f48e: push word [transfer_declared_length]
L_f492: call crt_lmod
L_f495: sub ax,[transfer_block_size]
L_f499: add ax,[transfer_buffer_used]
L_f49d: push ax
L_f49e: jmp short L_f4c2
L_f4a0: mov ax,0x3
L_f4a3: push ax
L_f4a4: call transfer_show_status
L_f4a7: pop bx
L_f4a8: push word [transfer_file]
L_f4ac: call crt_fclose
L_f4af: pop bx
L_f4b0: call ui_wait_two_seconds
L_f4b3: jmp near L_f145
L_f4b6: push word [transfer_file]
L_f4ba: mov ax,0x1
L_f4bd: push ax
L_f4be: push word [transfer_buffer_used]
L_f4c2: push word [transfer_buffer]
L_f4c6: call crt_fwrite
L_f4c9: add sp,0x8
L_f4cc: push word [transfer_file]
L_f4d0: call crt_fclose
L_f4d3: pop bx
L_f4d4: push word [bp+0x4]
L_f4d7: call files_receive_timestamp
L_f4da: jmp short L_f4f9
L_f4dc: push word [transfer_file]
L_f4e0: mov ax,0x1
L_f4e3: push ax
L_f4e4: push word [transfer_buffer_used]
L_f4e8: push word [transfer_buffer]
L_f4ec: call crt_fwrite
L_f4ef: add sp,0x8
L_f4f2: push word [transfer_file]
L_f4f6: call crt_fclose
L_f4f9: pop bx
L_f4fa: mov word [aspect_failure_flag],0x0
L_f500: mov ax,0x1
L_f503: pop si
L_f504: pop di
L_f505: mov_load sp,bp
L_f507: pop bp
L_f508: ret

wxmodem_read_escaped_byte:
        push si
L_f50a: mov ax,0x1
L_f50d: push ax
L_f50e: call uart_available
L_f511: mov_load si,ax
L_f513: cmp si,0x10
L_f516: jnz short L_f528
L_f518: mov ax,0x1
L_f51b: push ax
L_f51c: call uart_available
L_f51f: mov_load si,ax
L_f521: or_load si,si
L_f523: jl short L_f528
L_f525: xor si,0x40
L_f528: mov_load ax,si
L_f52a: pop si
L_f52b: ret
; bytes REA does not decode as code
L_f52c: db 0x00,0x00,0x00,0x00
