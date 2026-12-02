; Recovered PCPlus 2.01 overlay 23: WXMODEM send (docs/TRANSFER_BATCH_SEND.md).
; Not original source: an exact, editable re-expression of original PCPlus 2.01
; bytes (SHA-256 6401ccfddaf3aa5fe923ddeb5a76423b9216880dff6be2891e38ffcce8716904).
; Region: overlay 23, CS-relative [0xf100, 0xf550), file offset 136112, 1104 bytes.
; Names are analyst annotations (reconstruction/symbols.json for resident services);
; ext_XXXX are unnamed services outside this range.
BITS 16
CPU 8086
ORG 0xf100
%define keyboard_escape_pressed 0x3f4b
%define uart_carrier_ok 0x4861
%define transfer_crc_buffer 0x5c77
%define aspect_end_wait_delay 0x6b72
%define ui_write_string 0x6bf0
%define crt_fclose 0x8318
%define crt_fread 0x845a
%define crt_fseek 0x853a
%define crt_ftell 0x8ed8
%define crt_longjmp 0x9065
%define aspect_string_fill 0x9736
%define uart_receive_byte 0xaa65
%define uart_available 0xaad9
%define uart_transmit_byte 0xab0b
%define transfer_progress_update 0xe322
%define transfer_show_status 0xe498
%define transfer_check_double_cancel 0xf050
%define transfer_mark_first_arrival 0xf0d4
%define transfer_drain_until_quiet 0xf0e0
%define transfer_window 0x1f76 ; DS global
%define wxmodem_window_size 0x39ba ; DS global
%define wxmodem_xoff_paused 0x39bc ; DS global
%define wxmodem_nak_count 0x39be ; DS global
%define transfer_buffer 0x39c0 ; DS global
%define uart_rx_count 0x8e20 ; DS global
%define transfer_received_bytes 0x8ffa ; DS global
%define transfer_block_size 0xcb5e ; DS global
%define transfer_file 0xcbaa ; DS global
%define transfer_crc_high 0xcbae ; DS global
%define transfer_crc_low 0xcbb2 ; DS global
%define transfer_buffer_used 0xcd34 ; DS global
%define zm_file_blocks 0xcd7a ; DS global
%define wxmodem_last_sent_block 0xcd7c ; DS global
%define transfer_accepted_count 0xcd80 ; DS global
%define wxmodem_last_acked_block 0xcd88 ; DS global
%define transfer_error_count 0xcd8a ; DS global
%define wxmodem_pending_reply 0xcd92 ; DS global
%define aspect_failure_flag 0xd124 ; DS global
%include "encodings.inc"
%include "lift.inc"


wxmodem_send_file:
        push bp
L_f101: mov_load bp,sp
L_f103: sub sp,0x4
L_f106: push si
L_f107: mov word [transfer_block_size],0x80
L_f10d: mov ax,[wxmodem_window_size]
L_f110: dec ax
L_f111: mov [0xcdc8],ax
L_f114: mov [0xcdce],ax
L_f117: sub_load ax,ax
L_f119: mov [0xcda6],ax
L_f11c: mov [wxmodem_last_acked_block],ax
L_f11f: mov [wxmodem_last_sent_block],ax
L_f122: mov [wxmodem_nak_count],ax
L_f125: mov [wxmodem_xoff_paused],ax
L_f128: mov word [0xcd8c],0x8
L_f12e: mov word [wxmodem_pending_reply],0xffff
L_f134: mov ax,0x93e
L_f137: push ax
L_f138: push word [transfer_window]
L_f13c: push word [0x2e46]
L_f140: call ui_write_string
L_f143: call transfer_drain_until_quiet
L_f146: call transfer_mark_first_arrival
L_f149: mov ax,[zm_file_blocks]
L_f14c: cmp [wxmodem_last_acked_block],ax
L_f150: jnl short L_f199
L_f152: cmp word [wxmodem_nak_count],0xf
L_f157: jg short L_f199
L_f159: sub_load si,si
L_f15b: mov ax,[wxmodem_last_sent_block]
L_f15e: sub ax,[wxmodem_last_acked_block]
L_f162: cmp ax,[0xcdce]
L_f166: jng short L_f1b5
L_f168: inc si
L_f169: cmp si,0x1
L_f16c: jg short L_f176
L_f16e: mov ax,0x12
L_f171: push ax
L_f172: call transfer_show_status
L_f175: pop bx
L_f176: mov ax,0x32
L_f179: push ax
L_f17a: call wxmodem_poll_replies
L_f17d: pop bx
L_f17e: cmp si,0x960
L_f182: jng short L_f15b
L_f184: mov ax,0x1
L_f187: push ax
L_f188: call transfer_show_status
L_f18b: pop bx
L_f18c: mov ax,[wxmodem_last_acked_block]
L_f18f: inc ax
L_f190: mov [wxmodem_last_sent_block],ax
L_f193: cmp ax,[zm_file_blocks]
L_f197: jng short L_f15b
L_f199: push word [transfer_file]
L_f19d: call crt_fclose
L_f1a0: pop bx
L_f1a1: cmp word [wxmodem_nak_count],0xf
L_f1a6: jz short L_f1ab
L_f1a8: jmp near L_f2e1
L_f1ab: sub_load ax,ax
L_f1ad: push ax
L_f1ae: call transfer_show_status
L_f1b1: pop bx
L_f1b2: jmp near L_f30b
L_f1b5: mov ax,[zm_file_blocks]
L_f1b8: cmp [wxmodem_last_sent_block],ax
L_f1bc: jl short L_f1c1
L_f1be: jmp near L_f2d3
L_f1c1: mov ax,[0xcdc8]
L_f1c4: mov [0xcdce],ax
L_f1c7: inc word [0xcd8c]
L_f1cb: inc word [wxmodem_last_sent_block]
L_f1cf: mov ax,[wxmodem_last_sent_block]
L_f1d2: mov [transfer_accepted_count],ax
L_f1d5: imul word [transfer_block_size]
L_f1d9: mov [transfer_received_bytes],ax
L_f1dc: mov [transfer_received_bytes+2],dx
L_f1e0: call transfer_progress_update
L_f1e3: cmp word [0xcd8c],0x8
L_f1e8: jl short L_f22a
L_f1ea: sub_load ax,ax
L_f1ec: push ax
L_f1ed: mov ax,[transfer_block_size]
L_f1f0: imul word [wxmodem_last_acked_block]
L_f1f4: push dx
L_f1f5: push ax
L_f1f6: push word [transfer_file]
L_f1fa: call crt_fseek
L_f1fd: add sp,0x8
L_f200: call wxmodem_read_window_data
L_f203: push word [transfer_file]
L_f207: call crt_ftell
L_f20a: pop bx
L_f20b: mov [bp-0x4],ax
L_f20e: mov ax,[transfer_received_bytes]
L_f211: sub ax,[bp-0x4]
L_f214: sub ax,[transfer_block_size]
L_f218: add ax,[0xcdc0]
L_f21c: mov [transfer_buffer_used],ax
L_f21f: sub_load dx,dx
L_f221: div word [transfer_block_size]
L_f225: mov [0xcd8c],ax
L_f228: jmp short L_f23b
L_f22a: mov ax,[transfer_received_bytes]
L_f22d: sub ax,[bp-0x4]
L_f230: sub ax,[transfer_block_size]
L_f234: add ax,[0xcdc0]
L_f238: mov [transfer_buffer_used],ax
L_f23b: call keyboard_escape_pressed
L_f23e: or_load ax,ax
L_f240: jz short L_f24f
L_f242: mov ax,0x7
L_f245: push ax
L_f246: mov ax,0xcd94
L_f249: push ax
L_f24a: call crt_longjmp
L_f24d: pop bx
L_f24e: pop bx
L_f24f: call uart_carrier_ok
L_f252: or_load ax,ax
L_f254: jnz short L_f263
L_f256: mov ax,0xf
L_f259: push ax
L_f25a: mov ax,0xcd94
L_f25d: push ax
L_f25e: call crt_longjmp
L_f261: pop bx
L_f262: pop bx
L_f263: cmp word [wxmodem_xoff_paused],0x0
L_f268: jz short L_f26d
L_f26a: call wxmodem_wait_xon
L_f26d: mov ax,0x16
L_f270: push ax
L_f271: call uart_transmit_byte
L_f274: mov ax,0x1
L_f277: push ax
L_f278: call wxmodem_send_escaped_byte
L_f27b: pop bx
L_f27c: mov al,[transfer_accepted_count]
L_f27f: sub_load ah,ah
L_f281: push ax
L_f282: call wxmodem_send_escaped_byte
L_f285: pop bx
L_f286: mov ax,[transfer_accepted_count]
L_f289: not ax
L_f28b: sub_load ah,ah
L_f28d: push ax
L_f28e: call wxmodem_send_escaped_byte
L_f291: pop bx
L_f292: push word [transfer_block_size]
L_f296: mov ax,[transfer_buffer_used]
L_f299: add ax,[transfer_buffer]
L_f29d: push ax
L_f29e: call wxmodem_send_escaped_buffer
L_f2a1: pop bx
L_f2a2: pop bx
L_f2a3: push word [transfer_block_size]
L_f2a7: mov ax,[transfer_buffer_used]
L_f2aa: add ax,[transfer_buffer]
L_f2ae: push ax
L_f2af: call transfer_crc_buffer
L_f2b2: pop bx
L_f2b3: pop bx
L_f2b4: mov_load cx,ax
L_f2b6: mov_load al,ah
L_f2b8: sub_load ah,ah
L_f2ba: mov [transfer_crc_high],ax
L_f2bd: sub_load ch,ch
L_f2bf: mov [transfer_crc_low],cx
L_f2c3: push ax
L_f2c4: call wxmodem_send_escaped_byte
L_f2c7: pop bx
L_f2c8: push word [transfer_crc_low]
L_f2cc: call wxmodem_send_escaped_byte
L_f2cf: pop bx
L_f2d0: jmp near L_f149
L_f2d3: mov ax,[wxmodem_last_sent_block]
L_f2d6: sub ax,[wxmodem_last_acked_block]
L_f2da: dec ax
L_f2db: mov [0xcdce],ax
L_f2de: jmp near L_f149
L_f2e1: mov si,0x5
L_f2e4: mov ax,0x4
L_f2e7: push ax
L_f2e8: call uart_transmit_byte
L_f2eb: mov ax,0xa
L_f2ee: push ax
L_f2ef: call uart_available
L_f2f2: mov [bp-0x1],al
L_f2f5: sub_load ah,ah
L_f2f7: push ax
L_f2f8: call transfer_check_double_cancel
L_f2fb: pop bx
L_f2fc: cmp byte [bp-0x1],0x6
L_f300: jz short L_f305
L_f302: dec si
L_f303: jnz short L_f2e4
L_f305: cmp byte [bp-0x1],0x6
L_f309: jz short L_f30f
L_f30b: sub_load ax,ax
L_f30d: jmp short L_f318
L_f30f: mov word [aspect_failure_flag],0x0
L_f315: mov ax,0x1
L_f318: pop si
L_f319: mov_load sp,bp
L_f31b: pop bp
L_f31c: ret

wxmodem_send_escaped_buffer:
        push bp
L_f31e: mov_load bp,sp
L_f320: jmp short L_f331
L_f322: mov bx,[bp+0x4]
L_f325: inc word [bp+0x4]
L_f328: mov al,[bx]
L_f32a: sub_load ah,ah
L_f32c: push ax
L_f32d: call wxmodem_send_escaped_byte
L_f330: pop bx
L_f331: mov ax,[bp+0x6]
L_f334: dec word [bp+0x6]
L_f337: or_load ax,ax
L_f339: jg short L_f322
L_f33b: mov_load sp,bp
L_f33d: pop bp
L_f33e: ret

wxmodem_send_escaped_byte:
        push bp
L_f340: mov_load bp,sp
L_f342: cmp word [uart_rx_count],0x0
L_f347: jz short L_f350
L_f349: sub_load ax,ax
L_f34b: push ax
L_f34c: call wxmodem_poll_replies
L_f34f: pop bx
L_f350: cmp word [wxmodem_xoff_paused],0x0
L_f355: jz short L_f35a
L_f357: call wxmodem_wait_xon
L_f35a: mov ax,[bp+0x4]
L_f35d: cmp ax,strict word 0x16
L_f360: jz short L_f375
L_f362: ja short L_f370
L_f364: sub al,0x10
L_f366: jl short L_f370
L_f368: dec al
L_f36a: jng short L_f375
L_f36c: sub al,0x2
L_f36e: jz short L_f375
L_f370: push word [bp+0x4]
L_f373: jmp short L_f382
L_f375: mov ax,0x10
L_f378: push ax
L_f379: call uart_transmit_byte
L_f37c: mov ax,[bp+0x4]
L_f37f: xor al,0x40
L_f381: push ax
L_f382: call uart_transmit_byte
L_f385: mov_load sp,bp
L_f387: pop bp
L_f388: ret

wxmodem_wait_xon:
        push si
L_f38a: mov si,0x2710
L_f38d: sub_load ax,ax
L_f38f: push ax
L_f390: call wxmodem_poll_replies
L_f393: pop bx
L_f394: dec si
L_f395: mov ax,0x1
L_f398: push ax
L_f399: call aspect_end_wait_delay
L_f39c: cmp word [wxmodem_xoff_paused],0x0
L_f3a1: jz short L_f3a7
L_f3a3: or_load si,si
L_f3a5: jnz short L_f38d
L_f3a7: cmp word [wxmodem_xoff_paused],0x0
L_f3ac: jz short L_f3b4
L_f3ae: mov word [wxmodem_xoff_paused],0x0
L_f3b4: pop si
L_f3b5: ret

wxmodem_read_window_data:
        push si
L_f3b7: mov cl,0x3
L_f3b9: mov si,[transfer_block_size]
L_f3bd: shl si,cl
L_f3bf: push si
L_f3c0: sub_load ax,ax
L_f3c2: push ax
L_f3c3: push word [transfer_buffer]
L_f3c7: call aspect_string_fill
L_f3ca: add sp,0x6
L_f3cd: push word [transfer_file]
L_f3d1: push si
L_f3d2: mov ax,0x1
L_f3d5: push ax
L_f3d6: push word [transfer_buffer]
L_f3da: call crt_fread
L_f3dd: add sp,0x8
L_f3e0: mov [0xcdc0],ax
L_f3e3: pop si
L_f3e4: ret

wxmodem_poll_replies:
        push bp
L_f3e6: mov_load bp,sp
L_f3e8: push si
L_f3e9: call uart_receive_byte
L_f3ec: mov_load si,ax
L_f3ee: cmp si,0xffffffffffffffff
L_f3f1: jg short L_f3f6
L_f3f3: jmp near L_f50c
L_f3f6: cmp ax,strict word 0x18
L_f3f9: ja short L_f435
L_f3fb: shl ax,1
L_f3fd: xchg ax,bx
L_f3fe: jmp word near [cs:bx-0xbfd]
; jump table
L_f403: dw L_f43e,L_f43e,L_f43e,L_f43e,L_f435,L_f435,L_f4e5,L_f435,L_f435,L_f435,L_f435,L_f435,L_f435,L_f435,L_f435,L_f435,L_f435,L_f4eb,L_f435,L_f4fb,L_f435,L_f4e5,L_f435,L_f435,L_f506
L_f435: mov word [wxmodem_pending_reply],0xffff
L_f43b: jmp near L_f51c
L_f43e: mov ax,[wxmodem_pending_reply]
L_f441: sub ax,strict word 0x6
L_f444: jz short L_f44e
L_f446: sub ax,strict word 0xf
L_f449: jz short L_f487
L_f44b: jmp near L_f51c
L_f44e: mov_load ax,si
L_f450: mov cx,[wxmodem_last_acked_block]
L_f454: and cx,[0xcdc8]
L_f458: sub_load ax,cx
L_f45a: mov [0xcde4],ax
L_f45d: or_load ax,ax
L_f45f: jg short L_f468
L_f461: mov ax,[wxmodem_window_size]
L_f464: add [0xcde4],ax
L_f468: mov ax,[wxmodem_last_acked_block]
L_f46b: add ax,[0xcde4]
L_f46f: mov [0xcda6],ax
L_f472: cmp ax,[wxmodem_last_sent_block]
L_f476: jng short L_f47b
L_f478: jmp near L_f51c
L_f47b: mov [wxmodem_last_acked_block],ax
L_f47e: mov word [wxmodem_nak_count],0x0
L_f484: jmp near L_f51c
L_f487: mov ax,0x9
L_f48a: push ax
L_f48b: call transfer_show_status
L_f48e: pop bx
L_f48f: mov_load ax,si
L_f491: mov cx,[wxmodem_last_acked_block]
L_f495: and cx,[0xcdc8]
L_f499: sub_load ax,cx
L_f49b: mov [0xcde4],ax
L_f49e: or_load ax,ax
L_f4a0: jg short L_f4a9
L_f4a2: mov ax,[wxmodem_window_size]
L_f4a5: add [0xcde4],ax
L_f4a9: mov ax,[wxmodem_last_acked_block]
L_f4ac: add ax,[0xcde4]
L_f4b0: mov [0xcda6],ax
L_f4b3: cmp ax,[wxmodem_last_sent_block]
L_f4b7: jng short L_f4bc
L_f4b9: jmp near L_f435
L_f4bc: dec ax
L_f4bd: mov [wxmodem_last_sent_block],ax
L_f4c0: sub ax,[wxmodem_last_acked_block]
L_f4c4: cmp ax,strict word 0x2
L_f4c7: jg short L_f4cf
L_f4c9: mov ax,[wxmodem_last_sent_block]
L_f4cc: mov [wxmodem_last_acked_block],ax
L_f4cf: inc word [wxmodem_nak_count]
L_f4d3: inc word [transfer_error_count]
L_f4d7: mov ax,0x9
L_f4da: push ax
L_f4db: call transfer_show_status
L_f4de: pop bx
L_f4df: call transfer_progress_update
L_f4e2: jmp near L_f435
L_f4e5: mov [wxmodem_pending_reply],si
L_f4e9: jmp short L_f51c
L_f4eb: mov word [wxmodem_xoff_paused],0x0
L_f4f1: mov ax,0x11
L_f4f4: push ax
L_f4f5: call transfer_show_status
L_f4f8: pop bx
L_f4f9: jmp short L_f51c
L_f4fb: mov word [wxmodem_xoff_paused],0x1
L_f501: mov ax,0x10
L_f504: jmp short L_f4f4
L_f506: push si
L_f507: call transfer_check_double_cancel
L_f50a: jmp short L_f4f8
L_f50c: cmp word [bp+0x4],0x0
L_f510: jng short L_f51c
L_f512: mov ax,0x1
L_f515: push ax
L_f516: call aspect_end_wait_delay
L_f519: dec word [bp+0x4]
L_f51c: call keyboard_escape_pressed
L_f51f: or_load ax,ax
L_f521: jz short L_f530
L_f523: mov ax,0x7
L_f526: push ax
L_f527: mov ax,0xcd94
L_f52a: push ax
L_f52b: call crt_longjmp
L_f52e: pop bx
L_f52f: pop bx
L_f530: cmp word [bp+0x4],0x0
L_f534: jng short L_f539
L_f536: jmp near L_f3e9
L_f539: inc si
L_f53a: jz short L_f53f
L_f53c: jmp near L_f3e9
L_f53f: pop si
L_f540: mov_load sp,bp
L_f542: pop bp
L_f543: ret
; bytes REA does not decode as code
L_f544: db 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
