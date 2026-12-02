; Recovered PCPlus 2.01 overlay 27: IMODEM send and receive (docs/TRANSFER_BATCH_SEND.md).
; Not original source: an exact, editable re-expression of original PCPlus 2.01
; bytes (SHA-256 6401ccfddaf3aa5fe923ddeb5a76423b9216880dff6be2891e38ffcce8716904).
; Region: overlay 27, CS-relative [0xf0e0, 0xf3d0), file offset 140464, 752 bytes.
; Names are analyst annotations (reconstruction/symbols.json for resident services);
; ext_XXXX are unnamed services outside this range.
BITS 16
CPU 8086
ORG 0xf0e0
%define ui_wait_two_seconds 0x379e
%define keyboard_escape_pressed 0x3f4b
%define uart_carrier_ok 0x4861
%define uart_header_byte 0x5ca0
%define crt_fclose 0x8318
%define crt_fread 0x845a
%define crt_fwrite 0x86ac
%define crt_setjmp 0x9048
%define crt_longjmp 0x9065
%define aspect_string_fill 0x9736
%define crt_lshl_core 0x9ab4
%define uart_receive_byte 0xaa65
%define uart_available 0xaad9
%define uart_transmit_byte 0xab0b
%define uart_transmit_buffer 0xab92
%define uart_clear_receive_buffer 0xabca
%define uart_set_rts 0xabfa
%define transfer_progress_update 0xe322
%define transfer_show_status 0xe498
%define transfer_show_file_estimate 0xee10
%define transfer_mark_first_arrival 0xf0d4
%define transfer_flow_gate 0x1d1e ; DS global
%define transfer_buffer 0x39c0 ; DS global
%define uart_rx_count 0x8e20 ; DS global
%define transfer_received_bytes 0x8ffa ; DS global
%define transfer_declared_length 0x9006 ; DS global
%define transfer_session_bytes 0xcb2c ; DS global
%define transfer_file 0xcbaa ; DS global
%define transfer_block_number 0xcc9a ; DS global
%define transfer_buffer_used 0xcd34 ; DS global
%define zm_file_blocks 0xcd7a ; DS global
%define transfer_accepted_count 0xcd80 ; DS global
%define aspect_failure_flag 0xd124 ; DS global
%include "encodings.inc"
%include "lift.inc"


imodem_receive_file:
        push bp
L_f0e1: mov_load bp,sp
L_f0e3: sub sp,0x8
L_f0e6: push di
L_f0e7: push si
L_f0e8: call uart_header_byte
L_f0eb: mov_load di,ax
L_f0ed: call uart_header_byte
L_f0f0: mov_load si,ax
L_f0f2: mov_load ah,al
L_f0f4: sub_load al,al
L_f0f6: or_load di,ax
L_f0f8: mov_load ax,di
L_f0fa: cwd
L_f0fb: mov cl,0x7
L_f0fd: call crt_lshl_core
L_f100: mov [transfer_declared_length],ax
L_f103: mov [transfer_declared_length+2],dx
L_f107: sub_load ax,ax
L_f109: push ax
L_f10a: call transfer_show_file_estimate
L_f10d: pop bx
L_f10e: mov ax,0xcd94
L_f111: push ax
L_f112: call crt_setjmp
L_f115: pop bx
L_f116: or_load ax,ax
L_f118: jz short L_f139
L_f11a: cmp ax,strict word 0x7
L_f11d: jnz short L_f124
L_f11f: mov ax,0xb
L_f122: jmp short L_f127
L_f124: mov ax,0xf
L_f127: push ax
L_f128: call transfer_show_status
L_f12b: pop bx
L_f12c: push word [transfer_file]
L_f130: call crt_fclose
L_f133: pop bx
L_f134: sub_load ax,ax
L_f136: jmp near L_f2ab
L_f139: mov_load ax,di
L_f13b: dec di
L_f13c: or_load ax,ax
L_f13e: jnz short L_f143
L_f140: jmp near L_f267
L_f143: mov [bp-0x8],di
L_f146: call uart_carrier_ok
L_f149: or_load ax,ax
L_f14b: jnz short L_f15a
L_f14d: mov ax,0xf
L_f150: push ax
L_f151: mov ax,0xcd94
L_f154: push ax
L_f155: call crt_longjmp
L_f158: pop bx
L_f159: pop bx
L_f15a: mov ax,0x5
L_f15d: push ax
L_f15e: call uart_available
L_f161: cmp ax,strict word 0x55
L_f164: jz short L_f173
L_f166: mov ax,0x7
L_f169: push ax
L_f16a: mov ax,0xcd94
L_f16d: push ax
L_f16e: call crt_longjmp
L_f171: pop bx
L_f172: pop bx
L_f173: mov si,[transfer_buffer_used]
L_f177: mov word [bp-0x2],0x0
L_f17c: call keyboard_escape_pressed
L_f17f: or_load ax,ax
L_f181: jz short L_f190
L_f183: mov ax,0x7
L_f186: push ax
L_f187: mov ax,0xcd94
L_f18a: push ax
L_f18b: call crt_longjmp
L_f18e: pop bx
L_f18f: pop bx
L_f190: mov ax,0x5
L_f193: push ax
L_f194: call uart_available
L_f197: mov [bp-0x4],ax
L_f19a: mov al,[bp-0x4]
L_f19d: mov bx,[transfer_buffer]
L_f1a1: mov [bx+si],al
L_f1a3: inc si
L_f1a4: inc word [bp-0x2]
L_f1a7: cmp word [bp-0x2],0x80
L_f1ac: jl short L_f17c
L_f1ae: mov di,[bp-0x8]
L_f1b1: inc word [transfer_accepted_count]
L_f1b5: inc word [transfer_block_number]
L_f1b9: add word [transfer_buffer_used],0x80
L_f1bf: add word [transfer_received_bytes],0x80
L_f1c5: adc word [transfer_received_bytes+2],0x0
L_f1ca: add word [transfer_session_bytes],0x80
L_f1d0: adc word [transfer_session_bytes+2],0x0
L_f1d5: call transfer_progress_update
L_f1d8: cmp word [transfer_buffer_used],0x2800
L_f1de: jz short L_f1e3
L_f1e0: jmp near L_f139
L_f1e3: mov ax,[transfer_received_bytes]
L_f1e6: mov dx,[transfer_received_bytes+2]
L_f1ea: cmp [transfer_declared_length+2],dx
L_f1ee: jnl short L_f1f3
L_f1f0: jmp near L_f139
L_f1f3: jg short L_f1fe
L_f1f5: cmp [transfer_declared_length],ax
L_f1f9: ja short L_f1fe
L_f1fb: jmp near L_f139
L_f1fe: mov word [transfer_buffer_used],0x0
L_f204: cmp word [transfer_flow_gate],0x0
L_f209: jz short L_f212
L_f20b: sub_load ax,ax
L_f20d: push ax
L_f20e: call uart_set_rts
L_f211: pop bx
L_f212: push word [transfer_file]
L_f216: mov ax,0x1
L_f219: push ax
L_f21a: mov cx,0x2800
L_f21d: push cx
L_f21e: push word [transfer_buffer]
L_f222: call crt_fwrite
L_f225: add sp,0x8
L_f228: cmp ax,strict word 0x1
L_f22b: jc short L_f242
L_f22d: cmp word [transfer_flow_gate],0x0
L_f232: jnz short L_f237
L_f234: jmp near L_f139
L_f237: mov ax,0x1
L_f23a: push ax
L_f23b: call uart_set_rts
L_f23e: pop bx
L_f23f: jmp near L_f139
L_f242: cmp word [transfer_flow_gate],0x0
L_f247: jz short L_f251
L_f249: mov ax,0x1
L_f24c: push ax
L_f24d: call uart_set_rts
L_f250: pop bx
L_f251: mov ax,0x3
L_f254: push ax
L_f255: call transfer_show_status
L_f258: pop bx
L_f259: push word [transfer_file]
L_f25d: call crt_fclose
L_f260: pop bx
L_f261: call ui_wait_two_seconds
L_f264: jmp near L_f134
L_f267: cmp word [transfer_flow_gate],0x0
L_f26c: jz short L_f275
L_f26e: sub_load ax,ax
L_f270: push ax
L_f271: call uart_set_rts
L_f274: pop bx
L_f275: push word [transfer_file]
L_f279: mov ax,0x1
L_f27c: push ax
L_f27d: push word [transfer_buffer_used]
L_f281: push word [transfer_buffer]
L_f285: call crt_fwrite
L_f288: add sp,0x8
L_f28b: cmp word [transfer_flow_gate],0x0
L_f290: jz short L_f29a
L_f292: mov ax,0x1
L_f295: push ax
L_f296: call uart_set_rts
L_f299: pop bx
L_f29a: push word [transfer_file]
L_f29e: call crt_fclose
L_f2a1: pop bx
L_f2a2: mov word [aspect_failure_flag],0x0
L_f2a8: mov ax,0x1
L_f2ab: pop si
L_f2ac: pop di
L_f2ad: mov_load sp,bp
L_f2af: pop bp
L_f2b0: ret

imodem_send_file:
        push bp
L_f2b2: mov_load bp,sp
L_f2b4: sub sp,0x2
L_f2b7: push si
L_f2b8: mov al,[zm_file_blocks]
L_f2bb: sub_load ah,ah
L_f2bd: push ax
L_f2be: call uart_transmit_byte
L_f2c1: mov al,[zm_file_blocks+1]
L_f2c4: cbw
L_f2c5: push ax
L_f2c6: call uart_transmit_byte
L_f2c9: call transfer_mark_first_arrival
L_f2cc: mov ax,0x2800
L_f2cf: push ax
L_f2d0: sub_load cx,cx
L_f2d2: push cx
L_f2d3: push word [transfer_buffer]
L_f2d7: call aspect_string_fill
L_f2da: add sp,0x6
L_f2dd: push word [transfer_file]
L_f2e1: mov ax,0x2800
L_f2e4: push ax
L_f2e5: mov ax,0x1
L_f2e8: push ax
L_f2e9: push word [transfer_buffer]
L_f2ed: call crt_fread
L_f2f0: add sp,0x8
L_f2f3: mov_load si,ax
L_f2f5: or_load si,si
L_f2f7: jnz short L_f2fc
L_f2f9: jmp near L_f3b5
L_f2fc: or_load si,si
L_f2fe: jnl short L_f303
L_f300: jmp near L_f3a1
L_f303: mov word [transfer_buffer_used],0x0
L_f309: call keyboard_escape_pressed
L_f30c: or_load ax,ax
L_f30e: jz short L_f31d
L_f310: mov ax,0x7
L_f313: push ax
L_f314: mov ax,0xcd94
L_f317: push ax
L_f318: call crt_longjmp
L_f31b: pop bx
L_f31c: pop bx
L_f31d: call uart_carrier_ok
L_f320: or_load ax,ax
L_f322: jnz short L_f331
L_f324: mov ax,0xf
L_f327: push ax
L_f328: mov ax,0xcd94
L_f32b: push ax
L_f32c: call crt_longjmp
L_f32f: pop bx
L_f330: pop bx
L_f331: call uart_clear_receive_buffer
L_f334: mov ax,0x55
L_f337: push ax
L_f338: call uart_transmit_byte
L_f33b: mov ax,[transfer_buffer]
L_f33e: add ax,[transfer_buffer_used]
L_f342: push ax
L_f343: mov ax,0x80
L_f346: push ax
L_f347: call uart_transmit_buffer
L_f34a: inc word [transfer_accepted_count]
L_f34e: add word [transfer_buffer_used],0x80
L_f354: add word [transfer_received_bytes],0x80
L_f35a: adc word [transfer_received_bytes+2],0x0
L_f35f: add word [transfer_session_bytes],0x80
L_f365: adc word [transfer_session_bytes+2],0x0
L_f36a: call transfer_progress_update
L_f36d: inc word [transfer_block_number]
L_f371: cmp word [uart_rx_count],0x0
L_f376: jz short L_f395
L_f378: call uart_receive_byte
L_f37b: cmp ax,strict word 0x18
L_f37e: jnz short L_f395
L_f380: call uart_header_byte
L_f383: cmp ax,strict word 0x18
L_f386: jnz short L_f395
L_f388: mov ax,0x7
L_f38b: push ax
L_f38c: mov ax,0xcd94
L_f38f: push ax
L_f390: call crt_longjmp
L_f393: pop bx
L_f394: pop bx
L_f395: cmp [transfer_buffer_used],si
L_f399: jnc short L_f39e
L_f39b: jmp near L_f309
L_f39e: jmp near L_f2cc
L_f3a1: mov ax,0x4
L_f3a4: push ax
L_f3a5: call transfer_show_status
L_f3a8: pop bx
L_f3a9: push word [transfer_file]
L_f3ad: call crt_fclose
L_f3b0: pop bx
L_f3b1: sub_load ax,ax
L_f3b3: jmp short L_f3c6
L_f3b5: push word [transfer_file]
L_f3b9: call crt_fclose
L_f3bc: pop bx
L_f3bd: mov word [aspect_failure_flag],0x0
L_f3c3: mov ax,0x1
L_f3c6: pop si
L_f3c7: mov_load sp,bp
L_f3c9: pop bp
L_f3ca: ret
; bytes REA does not decode as code
L_f3cb: db 0x00,0x00,0x00,0x00,0x00
