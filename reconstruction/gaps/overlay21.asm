; Recovered PCPlus 2.01 overlay 21: ranges no named module covers yet.
; Not original source: an exact, editable re-expression of original PCPlus 2.01
; bytes (SHA-256 6401ccfddaf3aa5fe923ddeb5a76423b9216880dff6be2891e38ffcce8716904). Each SECTION holds one range at its original address;
; the flat output is the ranges concatenated. Calls between sections use labels;
; ext_XXXX are unnamed services outside every range.
BITS 16
CPU 8086
%define uart_transfer_line_mode 0x04c8
%define screen_viewport_refresh 0x2fb8
%define ui_status_message 0x3226
%define sound_alert_until_key 0x3616
%define phone_log_exists 0x3673
%define transfer_file_exists_in_dir 0x369a
%define session_path_test 0x3717
%define sound_beep 0x376d
%define screen_find_filename 0x3846
%define metadata_basename 0x3ea4
%define path_split_directory 0x3ed9
%define keyboard_escape_pressed 0x3f4b
%define ui_window_save 0x3fc7
%define ui_window_restore 0x4015
%define transfer_send_ack 0x40b1
%define transfer_send_nak 0x40b9
%define dos_find_first 0x5b54
%define dos_find_next 0x5b68
%define aspect_end_wait_delay 0x6b72
%define aspect_console_wait_second 0x6bb6
%define ui_write_string 0x6bf0
%define cursor_shape_show 0x6dca
%define aspect_abort_yesno 0x6dde
%define cursor_shape_hide 0x6e5a
%define erase_scroll_up 0x6edc
%define ui_printf 0x75e8
%define bios_read_tick_count 0x77fe
%define ui_draw_label_table 0x780e
%define dial_edit_number 0x7880
%define ui_put_cell_at 0x7d14
%define crt_uldiv 0x8d48
%define crt_unlink 0x9086
%define crt_filelength 0x9580
%define crt_strncpy 0x9888
%define native_long_multiply_value 0x9950
%define native_long_divide_value 0x9a1a
%define crt_lmod 0x9c7c
%define uart_available 0xaad9
%define uart_transmit_byte 0xab0b
%define uart_clear_receive_buffer 0xabca
%define ansi_unread_byte 0xabde
%define sealink_send_one_file 0xd08f
%define sealink_receive_files 0xd09b
%define transfer_receive_file 0xd6a4
%define transfer_send_file 0xde58
%define transfer_clear_byte_totals 0xefb0
%define ymodem_send_end_of_batch 0xefcc
%define transfer_drain_input 0xf03e
%define config_baud_index 0x1b86 ; DS global
%define transfer_window 0x1f76 ; DS global
%define transfer_delete_aborted 0x2040 ; DS global
%define transfer_window_title 0x2dee ; DS global
%define transfer_protocol 0x3996 ; DS global
%define transfer_received_bytes 0x8ffa ; DS global
%define transfer_declared_length 0x9006 ; DS global
%define zm_file_size_rounded 0x900e ; DS global
%define zm_estimate_minutes 0xcb3a ; DS global
%define zm_estimate_seconds 0xcb54 ; DS global
%define transfer_batch_done 0xcb56 ; DS global
%define transfer_modem7_name 0xcb68 ; DS global
%define transfer_file 0xcbaa ; DS global
%define zm_file_blocks 0xcd7a ; DS global
%define transfer_accepted_count 0xcd80 ; DS global
%define transfer_error_count 0xcd8a ; DS global
%define transfer_streaming 0xcdcc ; DS global
%define zm_bytes_per_second 0xcdf4 ; DS global
%define transfer_start_time 0xce06 ; DS global
%define transfer_end_time 0xce30 ; DS global
%define zm_elapsed_ticks 0xce36 ; DS global
%define aspect_failure_flag 0xd124 ; DS global
%include "encodings.inc"
%include "lift.inc"

SECTION rd0d0 start=0 vstart=0xd0d0

transfer_xmodem_single_file:
        push bp
L_d0d1: mov_load bp,sp
L_d0d3: sub sp,0x8e
L_d0d7: push di
L_d0d8: push si
L_d0d9: call cursor_shape_hide
L_d0dc: cmp word [bp+0x6],0x0
L_d0e0: jz short L_d0e5
L_d0e2: jmp near L_d213
L_d0e5: sub_load ax,ax
L_d0e7: push ax
L_d0e8: push ax
L_d0e9: call screen_find_filename
L_d0ec: add sp,0x4
L_d0ef: mov di,0xce6a
L_d0f2: lea si,[bp-0x4c]
L_d0f5: push ds
L_d0f6: pop es
L_d0f7: mov cx,0xffff
L_d0fa: xor_load ax,ax
L_d0fc: repne scasb
L_d0fe: not cx
L_d100: sub_load di,cx
L_d102: xchg di,si
L_d104: shr cx,1
L_d106: rep movsw
L_d108: adc_load cx,cx
L_d10a: rep movsb
L_d10c: mov ax,0x32ee
L_d10f: push ax
L_d110: call ui_window_save
L_d113: add sp,0x2
L_d116: mov [bp-0xa],ax
L_d119: mov [bp-0x8],dx
L_d11c: mov ax,0xa09
L_d11f: push ax
L_d120: push word [0x1f74]
L_d124: mov bx,[bp+0x4]
L_d127: shl bx,1
L_d129: push word [bx+0x2d52]
L_d12d: call ui_write_string
L_d130: mov di,[bp+0x4]
L_d133: mov ax,0xc07
L_d136: push ax
L_d137: push word [0x1f74]
L_d13b: mov ax,0x7872
L_d13e: push ax
L_d13f: call ui_write_string
L_d142: mov ax,0xc1e
L_d145: push ax
L_d146: push word [transfer_window]
L_d14a: lea ax,[bp-0x4c]
L_d14d: push ax
L_d14e: push ax
L_d14f: mov ax,0x2b
L_d152: push ax
L_d153: mov ax,0x3f9c
L_d156: push ax
L_d157: call dial_edit_number
L_d15a: mov_load si,ax
L_d15c: cmp si,0xffffffffffffffff
L_d15f: jnz short L_d164
L_d161: jmp near L_d254
L_d164: or_load si,si
L_d166: jnz short L_d16b
L_d168: jmp near L_d254
L_d16b: sub_load ax,ax
L_d16d: push ax
L_d16e: mov cx,0xc06
L_d171: push cx
L_d172: mov cx,0xc4a
L_d175: push cx
L_d176: push word [0x1f74]
L_d17a: call erase_scroll_up
L_d17d: mov_load ax,di
L_d17f: mov cx,0x2
L_d182: cwd
L_d183: idiv cx
L_d185: or_load dx,dx
L_d187: jnz short L_d1c0
L_d189: lea ax,[bp-0x4c]
L_d18c: push ax
L_d18d: call phone_log_exists
L_d190: add sp,0x2
L_d193: or_load ax,ax
L_d195: jnz short L_d1fe
L_d197: push ax
L_d198: mov ax,0xc07
L_d19b: push ax
L_d19c: mov cx,0xc4a
L_d19f: push cx
L_d1a0: push word [0x1f74]
L_d1a4: call erase_scroll_up
L_d1a7: call sound_beep
L_d1aa: mov ax,0xc07
L_d1ad: push ax
L_d1ae: push word [transfer_window]
L_d1b2: mov ax,0x794c
L_d1b5: push ax
L_d1b6: call ui_write_string
L_d1b9: call aspect_console_wait_second
L_d1bc: jmp near L_d133
; bytes REA does not decode as code
L_d1bf: db 0x90
L_d1c0: sub_load si,si
L_d1c2: lea ax,[bp-0x4c]
L_d1c5: push ax
L_d1c6: call transfer_file_exists_in_dir
L_d1c9: add sp,0x2
L_d1cc: or_load ax,ax
L_d1ce: jz short L_d1f8
L_d1d0: call sound_beep
L_d1d3: mov ax,0xc07
L_d1d6: push ax
L_d1d7: push word [transfer_window]
L_d1db: mov ax,0x2c86
L_d1de: push ax
L_d1df: call ui_write_string
L_d1e2: mov ax,0xc30
L_d1e5: push ax
L_d1e6: push word [0x1f74]
L_d1ea: mov ax,0x1
L_d1ed: push ax
L_d1ee: call aspect_abort_yesno
L_d1f1: or_load ax,ax
L_d1f3: jnz short L_d1f8
L_d1f5: jmp near L_d133
L_d1f8: mov [bp-0x6],si
L_d1fb: jmp short L_d203
; bytes REA does not decode as code
L_d1fd: db 0x90
L_d1fe: mov word [bp-0x6],0x1
L_d203: push word [bp-0x8]
L_d206: push word [bp-0xa]
L_d209: mov ax,0x32ee
L_d20c: push ax
L_d20d: call ui_window_restore
L_d210: add sp,0x6
L_d213: mov ax,0x77ee
L_d216: push ax
L_d217: call path_split_directory
L_d21a: add sp,0x2
L_d21d: sub_load ax,ax
L_d21f: push ax
L_d220: call uart_transfer_line_mode
L_d223: add sp,0x2
L_d226: mov ax,0x32f8
L_d229: push ax
L_d22a: call ui_window_save
L_d22d: add sp,0x2
L_d230: mov [bp-0xa],ax
L_d233: mov [bp-0x8],dx
L_d236: call transfer_window_open
L_d239: cmp word [bp+0x6],0x0
L_d23d: jz short L_d2ae
L_d23f: mov ax,[bp+0x4]
L_d242: mov cx,0x2
L_d245: cwd
L_d246: idiv cx
L_d248: or_load dx,dx
L_d24a: jnz short L_d268
L_d24c: mov word [bp-0x6],0x1
L_d251: jmp short L_d291
; bytes REA does not decode as code
L_d253: db 0x90
L_d254: push word [bp-0x8]
L_d257: push word [bp-0xa]
L_d25a: mov ax,0x32ee
L_d25d: push ax
L_d25e: call ui_window_restore
L_d261: add sp,0x6
L_d264: jmp near L_d38a
; bytes REA does not decode as code
L_d267: db 0x90
L_d268: mov word [bp-0x6],0x0
L_d26d: cmp word [transfer_protocol],0xd
L_d272: jz short L_d291
L_d274: push word [bp+0x6]
L_d277: call transfer_file_exists_in_dir
L_d27a: add sp,0x2
L_d27d: or_load ax,ax
L_d27f: jz short L_d291
L_d281: mov bx,[bp+0x6]
L_d284: mov byte [bx],0x24
L_d287: mov ax,0xe
L_d28a: push ax
L_d28b: call transfer_show_status
L_d28e: add sp,0x2
L_d291: lea si,[bp-0x4c]
L_d294: push ds
L_d295: pop es
L_d296: mov di,[bp+0x6]
L_d299: mov cx,0xffff
L_d29c: xor_load ax,ax
L_d29e: repne scasb
L_d2a0: not cx
L_d2a2: sub_load di,cx
L_d2a4: xchg di,si
L_d2a6: shr cx,1
L_d2a8: rep movsw
L_d2aa: adc_load cx,cx
L_d2ac: rep movsb
L_d2ae: cmp word [bp-0x6],0x0
L_d2b2: jz short L_d2d2
L_d2b4: lea ax,[bp-0x4c]
L_d2b7: push ax
L_d2b8: call transfer_send_file
L_d2bb: add sp,0x2
L_d2be: or_load ax,ax
L_d2c0: jz short L_d2c8
L_d2c2: call transfer_show_completed
L_d2c5: jmp near L_d36a
L_d2c8: call transfer_show_aborted
L_d2cb: call transfer_send_cancel_burst
L_d2ce: jmp near L_d36a
; bytes REA does not decode as code
L_d2d1: db 0x90
L_d2d2: call transfer_drain_input
L_d2d5: call transfer_clear_byte_totals
L_d2d8: mov byte [0x904a],0x0
L_d2dd: cmp word [transfer_protocol],0xd
L_d2e2: jnz short L_d2ea
L_d2e4: call sealink_receive_files
L_d2e7: jmp short L_d2f4
; bytes REA does not decode as code
L_d2e9: db 0x90
L_d2ea: lea ax,[bp-0x4c]
L_d2ed: push ax
L_d2ee: call transfer_receive_file
L_d2f1: add sp,0x2
L_d2f4: mov_load si,ax
L_d2f6: or_load si,si
L_d2f8: jnz short L_d2c2
L_d2fa: call transfer_show_aborted
L_d2fd: call transfer_send_cancel_burst
L_d300: cmp [transfer_delete_aborted],si
L_d304: jz short L_d36a
L_d306: mov byte [bp-0x8e],0x0
L_d30b: lea ax,[bp-0x4c]
L_d30e: push ax
L_d30f: call session_path_test
L_d312: add sp,0x2
L_d315: or_load ax,ax
L_d317: jz short L_d337
L_d319: mov di,0x1ea0
L_d31c: lea si,[bp-0x8e]
L_d320: push ds
L_d321: pop es
L_d322: mov cx,0xffff
L_d325: xor_load ax,ax
L_d327: repne scasb
L_d329: not cx
L_d32b: sub_load di,cx
L_d32d: xchg di,si
L_d32f: shr cx,1
L_d331: rep movsw
L_d333: adc_load cx,cx
L_d335: rep movsb
L_d337: lea di,[bp-0x4c]
L_d33a: lea si,[bp-0x8e]
L_d33e: push ss
L_d33f: pop es
L_d340: mov cx,0xffff
L_d343: xor_load ax,ax
L_d345: repne scasb
L_d347: not cx
L_d349: sub_load di,cx
L_d34b: mov_load bx,cx
L_d34d: xchg di,si
L_d34f: mov cx,0xffff
L_d352: repne scasb
L_d354: dec di
L_d355: mov_load cx,bx
L_d357: shr cx,1
L_d359: rep movsw
L_d35b: adc_load cx,cx
L_d35d: rep movsb
L_d35f: lea ax,[bp-0x8e]
L_d363: push ax
L_d364: call crt_unlink
L_d367: add sp,0x2
L_d36a: mov ax,0x1
L_d36d: push ax
L_d36e: call uart_transfer_line_mode
L_d371: add sp,0x2
L_d374: call sound_alert_until_key
L_d377: push word [bp-0x8]
L_d37a: push word [bp-0xa]
L_d37d: mov ax,0x32f8
L_d380: push ax
L_d381: call ui_window_restore
L_d384: add sp,0x6
L_d387: call screen_viewport_refresh
L_d38a: call cursor_shape_show
L_d38d: pop si
L_d38e: pop di
L_d38f: mov_load sp,bp
L_d391: pop bp
L_d392: ret
; bytes REA does not decode as code
L_d393: db 0x90

transfer_batch_send_ov21:
        push bp
L_d395: mov_load bp,sp
L_d397: sub sp,0x8
L_d39a: push di
L_d39b: push si
L_d39c: cmp word [bp+0x4],0x0
L_d3a0: jz short L_d3a5
L_d3a2: jmp near L_d48a
L_d3a5: sub_load ax,ax
L_d3a7: push ax
L_d3a8: push ax
L_d3a9: call screen_find_filename
L_d3ac: add sp,0x4
L_d3af: mov ax,0x32ee
L_d3b2: push ax
L_d3b3: call ui_window_save
L_d3b6: add sp,0x2
L_d3b9: mov_load di,ax
L_d3bb: mov [bp-0x6],dx
L_d3be: cmp word [transfer_protocol],0xb
L_d3c3: jnz short L_d3d2
L_d3c5: mov ax,0xa09
L_d3c8: push ax
L_d3c9: push word [0x1f74]
L_d3cd: mov ax,0x78a0
L_d3d0: jmp short L_d3f1
L_d3d2: cmp word [transfer_protocol],0x5
L_d3d7: jnz short L_d3e6
L_d3d9: mov ax,0xa09
L_d3dc: push ax
L_d3dd: push word [0x1f74]
L_d3e1: mov ax,0x78ba
L_d3e4: jmp short L_d3f1
L_d3e6: mov ax,0xa09
L_d3e9: push ax
L_d3ea: push word [0x1f74]
L_d3ee: mov ax,0x78d2
L_d3f1: push ax
L_d3f2: call ui_write_string
L_d3f5: mov ax,0xc07
L_d3f8: push ax
L_d3f9: push word [0x1f74]
L_d3fd: mov ax,0x78e4
L_d400: push ax
L_d401: call ui_write_string
L_d404: mov ax,0xc1f
L_d407: push ax
L_d408: push word [transfer_window]
L_d40c: mov ax,0xce6a
L_d40f: push ax
L_d410: push ax
L_d411: mov ax,0x2a
L_d414: push ax
L_d415: mov ax,0x3f9c
L_d418: push ax
L_d419: call dial_edit_number
L_d41c: mov_load si,ax
L_d41e: cmp si,0xffffffffffffffff
L_d421: jz short L_d476
L_d423: or_load si,si
L_d425: jz short L_d476
L_d427: sub_load ax,ax
L_d429: push ax
L_d42a: call dos_find_first
L_d42d: add sp,0x2
L_d430: or_load ax,ax
L_d432: jnz short L_d45c
L_d434: push ax
L_d435: mov ax,0xc07
L_d438: push ax
L_d439: mov cx,0xc4a
L_d43c: push cx
L_d43d: push word [0x1f74]
L_d441: call erase_scroll_up
L_d444: call sound_beep
L_d447: mov ax,0xc07
L_d44a: push ax
L_d44b: push word [transfer_window]
L_d44f: mov ax,0x78fc
L_d452: push ax
L_d453: call ui_write_string
L_d456: call aspect_console_wait_second
L_d459: jmp short L_d3f5
; bytes REA does not decode as code
L_d45b: db 0x90
L_d45c: mov ax,0xce6a
L_d45f: push ax
L_d460: call path_split_directory
L_d463: add sp,0x2
L_d466: push word [bp-0x6]
L_d469: push di
L_d46a: mov ax,0x32ee
L_d46d: push ax
L_d46e: call ui_window_restore
L_d471: add sp,0x6
L_d474: jmp short L_d4d1
L_d476: push word [bp-0x6]
L_d479: push di
L_d47a: mov ax,0x32ee
L_d47d: push ax
L_d47e: call ui_window_restore
L_d481: add sp,0x6
L_d484: pop si
L_d485: pop di
L_d486: mov_load sp,bp
L_d488: pop bp
L_d489: ret
L_d48a: mov si,0xce6a
L_d48d: push ds
L_d48e: pop es
L_d48f: mov di,[bp+0x4]
L_d492: mov cx,0xffff
L_d495: xor_load ax,ax
L_d497: repne scasb
L_d499: not cx
L_d49b: sub_load di,cx
L_d49d: xchg di,si
L_d49f: shr cx,1
L_d4a1: rep movsw
L_d4a3: adc_load cx,cx
L_d4a5: rep movsb
L_d4a7: mov si,0xce3e
L_d4aa: mov di,[bp+0x4]
L_d4ad: mov cx,0xffff
L_d4b0: repne scasb
L_d4b2: not cx
L_d4b4: sub_load di,cx
L_d4b6: xchg di,si
L_d4b8: shr cx,1
L_d4ba: rep movsw
L_d4bc: adc_load cx,cx
L_d4be: rep movsb
L_d4c0: push ax
L_d4c1: call dos_find_first
L_d4c4: add sp,0x2
L_d4c7: mov ax,0xce6a
L_d4ca: push ax
L_d4cb: call path_split_directory
L_d4ce: add sp,0x2
L_d4d1: sub_load ax,ax
L_d4d3: push ax
L_d4d4: call uart_transfer_line_mode
L_d4d7: add sp,0x2
L_d4da: mov ax,0x32f8
L_d4dd: push ax
L_d4de: call ui_window_save
L_d4e1: add sp,0x2
L_d4e4: mov_load di,ax
L_d4e6: mov [bp-0x6],dx
L_d4e9: call transfer_window_open
L_d4ec: call cursor_shape_hide
L_d4ef: call transfer_show_filename
L_d4f2: mov ax,0xce3e
L_d4f5: push ax
L_d4f6: call transfer_send_file
L_d4f9: add sp,0x2
L_d4fc: mov_load si,ax
L_d4fe: sub_load ax,ax
L_d500: push ax
L_d501: call dos_find_next
L_d504: add sp,0x2
L_d507: or_load ax,ax
L_d509: jz short L_d50f
L_d50b: or_load si,si
L_d50d: jnz short L_d4ef
L_d50f: or_load si,si
L_d511: jz short L_d52e
L_d513: cmp word [transfer_protocol],0xd
L_d518: jnz short L_d526
L_d51a: mov ax,0x77ef
L_d51d: push ax
L_d51e: call sealink_send_one_file
L_d521: add sp,0x2
L_d524: jmp short L_d529
L_d526: call ymodem_send_end_of_batch
L_d529: call transfer_show_completed
L_d52c: jmp short L_d534
L_d52e: call transfer_show_aborted
L_d531: call transfer_send_cancel_burst
L_d534: mov ax,0x1
L_d537: push ax
L_d538: call uart_transfer_line_mode
L_d53b: add sp,0x2
L_d53e: call sound_alert_until_key
L_d541: push word [bp-0x6]
L_d544: push di
L_d545: mov ax,0x32f8
L_d548: push ax
L_d549: call ui_window_restore
L_d54c: add sp,0x6
L_d54f: call screen_viewport_refresh
L_d552: call cursor_shape_show
L_d555: pop si
L_d556: pop di
L_d557: mov_load sp,bp
L_d559: pop bp
L_d55a: ret
; bytes REA does not decode as code
L_d55b: db 0x90

transfer_ymodem_batch_receive_ov21:
        push bp
L_d55d: mov_load bp,sp
L_d55f: sub sp,0x4a
L_d562: push di
L_d563: push si
L_d564: mov ax,0x32f8
L_d567: push ax
L_d568: call ui_window_save
L_d56b: add sp,0x2
L_d56e: mov [bp-0x8],ax
L_d571: mov [bp-0x6],dx
L_d574: call transfer_window_open
L_d577: sub_load ax,ax
L_d579: push ax
L_d57a: call uart_transfer_line_mode
L_d57d: add sp,0x2
L_d580: call cursor_shape_hide
L_d583: mov ax,0x103e
L_d586: push ax
L_d587: push word [transfer_window]
L_d58b: mov ax,0x7912
L_d58e: push ax
L_d58f: call ui_write_string
L_d592: call transfer_drain_input
L_d595: mov byte [0x904a],0x0
L_d59a: sub_load ax,ax
L_d59c: push ax
L_d59d: call transfer_receive_file
L_d5a0: add sp,0x2
L_d5a3: mov_load si,ax
L_d5a5: call transfer_show_filename
L_d5a8: cmp word [transfer_batch_done],0x0
L_d5ad: jnz short L_d5b3
L_d5af: or_load si,si
L_d5b1: jnz short L_d583
L_d5b3: cmp word [transfer_batch_done],0x0
L_d5b8: jz short L_d5c0
L_d5ba: call transfer_show_completed
L_d5bd: jmp short L_d62d
; bytes REA does not decode as code
L_d5bf: db 0x90
L_d5c0: call transfer_show_aborted
L_d5c3: call transfer_send_cancel_burst
L_d5c6: cmp word [transfer_delete_aborted],0x0
L_d5cb: jz short L_d62d
L_d5cd: mov byte [bp-0x4a],0x0
L_d5d1: mov ax,0xcb68
L_d5d4: push ax
L_d5d5: call session_path_test
L_d5d8: add sp,0x2
L_d5db: or_load ax,ax
L_d5dd: jz short L_d5fc
L_d5df: mov di,0x1ea0
L_d5e2: lea si,[bp-0x4a]
L_d5e5: push ds
L_d5e6: pop es
L_d5e7: mov cx,0xffff
L_d5ea: xor_load ax,ax
L_d5ec: repne scasb
L_d5ee: not cx
L_d5f0: sub_load di,cx
L_d5f2: xchg di,si
L_d5f4: shr cx,1
L_d5f6: rep movsw
L_d5f8: adc_load cx,cx
L_d5fa: rep movsb
L_d5fc: mov di,0xcb68
L_d5ff: lea si,[bp-0x4a]
L_d602: push ds
L_d603: pop es
L_d604: mov cx,0xffff
L_d607: xor_load ax,ax
L_d609: repne scasb
L_d60b: not cx
L_d60d: sub_load di,cx
L_d60f: mov_load bx,cx
L_d611: xchg di,si
L_d613: mov cx,0xffff
L_d616: repne scasb
L_d618: dec di
L_d619: mov_load cx,bx
L_d61b: shr cx,1
L_d61d: rep movsw
L_d61f: adc_load cx,cx
L_d621: rep movsb
L_d623: lea ax,[bp-0x4a]
L_d626: push ax
L_d627: call crt_unlink
L_d62a: add sp,0x2
L_d62d: mov ax,0x1
L_d630: push ax
L_d631: call uart_transfer_line_mode
L_d634: add sp,0x2
L_d637: call sound_alert_until_key
L_d63a: push word [bp-0x6]
L_d63d: push word [bp-0x8]
L_d640: mov ax,0x32f8
L_d643: push ax
L_d644: call ui_window_restore
L_d647: add sp,0x6
L_d64a: call screen_viewport_refresh
L_d64d: call cursor_shape_show
L_d650: pop si
L_d651: pop di
L_d652: mov_load sp,bp
L_d654: pop bp
L_d655: ret

SECTION rda3a start=1414 vstart=0xda3a
; bytes REA does not decode as code
L_da3a: db 0x80,0x3e,0x4a,0x90,0x00,0x74,0x0d,0x83,0x3e,0x96,0x39,0x0b,0x75,0x03,0xe9,0xbc
        db 0x01,0xe9,0x9f,0x01,0xc6,0x06,0x4a,0x90,0x01,0x83,0x3e,0x96,0x39,0x03,0x75,0x12
        db 0xc7,0x46,0xec,0x00,0x00,0xe8,0x68,0xd1,0xe8,0x4c,0x66,0xe8,0x5a,0x0a,0xe9,0x9c
        db 0x01,0x90,0x83,0x3e,0x96,0x39,0x05,0x74,0x11,0x83,0x3e,0x96,0x39,0x02,0x74,0x0a
        db 0x83,0x3e,0xcc,0xcd,0x00,0x75,0x03,0xe9,0x83,0x01,0xe8,0x43,0xd1,0xe8,0x26,0x15
        db 0xe8,0x9d,0x0a,0x83,0x3e,0x56,0xcb,0x00,0x74,0x14,0x83,0x3e,0x96,0x39,0x0b,0x74
        db 0x03,0xe8,0x13,0x66

SECTION rdaa7 start=1514 vstart=0xdaa7

transfer_receive_named_tail:
        nop
L_daa8: mov word [bp-0x14],0x0
L_daad: call uart_clear_receive_buffer
L_dab0: cmp word [transfer_protocol],0xb
L_dab5: jz short L_daba
L_dab7: call transfer_send_ack
L_daba: mov ax,0xcb68
L_dabd: push ax
L_dabe: call transfer_file_exists_in_dir
L_dac1: add sp,0x2
L_dac4: or_load ax,ax
L_dac6: jz short L_dad7
L_dac8: mov byte [transfer_modem7_name],0x24
L_dacd: mov ax,0xe
L_dad0: push ax
L_dad1: call transfer_show_status
L_dad4: add sp,0x2
L_dad7: mov ax,0xcb68
L_dada: push ax
L_dadb: call transfer_receive_file
L_dade: add sp,0x2
L_dae1: mov [bp-0x8],ax
L_dae4: pop si
L_dae5: pop di
L_dae6: mov_load sp,bp
L_dae8: pop bp
L_dae9: ret

SECTION re2d2 start=1581 vstart=0xe2d2

transfer_window_open:
        mov bx,[transfer_protocol]
L_e2d6: shl bx,1
L_e2d8: mov ax,[bx+0x2d82]
L_e2dc: mov [transfer_window_title],ax
L_e2df: mov ax,0x2de4
L_e2e2: push ax
L_e2e3: call ui_draw_label_table
L_e2e6: push word [0x79ae]
L_e2ea: call ui_status_message
L_e2ed: add sp,0x2
L_e2f0: ret
; bytes REA does not decode as code
L_e2f1: db 0x90

transfer_show_aborted:
        mov ax,0x633
L_e2f5: push ax
L_e2f6: mov ax,[transfer_window]
L_e2f9: or al,0x80
L_e2fb: push ax
L_e2fc: mov ax,0x795c
L_e2ff: push ax
L_e300: call ui_write_string
L_e303: mov word [aspect_failure_flag],0x1
L_e309: ret

transfer_show_completed:
        mov ax,0x633
L_e30d: push ax
L_e30e: mov ax,[transfer_window]
L_e311: or al,0x80
L_e313: push ax
L_e314: mov ax,0x7968
L_e317: push ax
L_e318: call ui_write_string
L_e31b: mov word [aspect_failure_flag],0x0
L_e321: ret

transfer_progress_update:
        push bp
L_e323: mov_load bp,sp
L_e325: sub sp,0xa
L_e328: push di
L_e329: push si
L_e32a: mov ax,[transfer_declared_length+2]
L_e32d: or ax,[transfer_declared_length]
L_e331: jz short L_e3af
L_e333: push word [transfer_declared_length+2]
L_e337: push word [transfer_declared_length]
L_e33b: mov ax,0x64
L_e33e: cwd
L_e33f: push dx
L_e340: push ax
L_e341: push word [transfer_received_bytes+2]
L_e345: push word [transfer_received_bytes]
L_e349: call native_long_multiply_value
L_e34c: push dx
L_e34d: push ax
L_e34e: call crt_uldiv
L_e351: mov_load si,ax
L_e353: cmp si,0x64
L_e356: jna short L_e35b
L_e358: mov si,0x64
L_e35b: push si
L_e35c: mov ax,0x77f9
L_e35f: push ax
L_e360: push word [transfer_window]
L_e364: mov ax,0xc3e
L_e367: push ax
L_e368: call ui_printf
L_e36b: add sp,0x8
L_e36e: mov di,0x3e
L_e371: mov cl,0x3
L_e373: mov_load ax,si
L_e375: shr ax,cl
L_e377: add_load ax,di
L_e379: cmp_load ax,di
L_e37b: jna short L_e39c
L_e37d: mov [bp-0x6],si
L_e380: mov_load si,di
L_e382: mov_load di,ax
L_e384: mov_load ax,si
L_e386: or ah,0x12
L_e389: push ax
L_e38a: mov al,0xdb
L_e38c: push ax
L_e38d: push word [transfer_window]
L_e391: call ui_put_cell_at
L_e394: inc si
L_e395: cmp_load si,di
L_e397: jc short L_e384
L_e399: mov si,[bp-0x6]
L_e39c: cmp si,0x64
L_e39f: jnz short L_e3af
L_e3a1: mov ax,0x124a
L_e3a4: push ax
L_e3a5: mov al,0xdb
L_e3a7: push ax
L_e3a8: push word [transfer_window]
L_e3ac: call ui_put_cell_at
L_e3af: push word [transfer_received_bytes+2]
L_e3b3: push word [transfer_received_bytes]
L_e3b7: mov ax,0x7800
L_e3ba: push ax
L_e3bb: push word [transfer_window]
L_e3bf: mov ax,0xd3e
L_e3c2: push ax
L_e3c3: call ui_printf
L_e3c6: add sp,0xa
L_e3c9: push word [transfer_accepted_count]
L_e3cd: mov ax,0x7806
L_e3d0: push ax
L_e3d1: push word [transfer_window]
L_e3d5: mov ax,0xe3e
L_e3d8: push ax
L_e3d9: call ui_printf
L_e3dc: add sp,0x8
L_e3df: push word [transfer_error_count]
L_e3e3: mov ax,0x780b
L_e3e6: push ax
L_e3e7: push word [transfer_window]
L_e3eb: mov ax,0xf3e
L_e3ee: push ax
L_e3ef: call ui_printf
L_e3f2: add sp,0x8
L_e3f5: call bios_read_tick_count
L_e3f8: mov [transfer_end_time],ax
L_e3fb: mov [transfer_end_time+2],dx
L_e3ff: sub ax,[transfer_start_time]
L_e403: sbb dx,[transfer_start_time+2]
L_e407: mov [bp-0xa],ax
L_e40a: mov [bp-0x8],dx
L_e40d: mov [zm_elapsed_ticks],ax
L_e410: mov [zm_elapsed_ticks+2],dx
L_e414: mov ax,[transfer_start_time]
L_e417: mov dx,[transfer_start_time+2]
L_e41b: cmp [transfer_end_time+2],dx
L_e41f: jg short L_e43c
L_e421: jl short L_e429
L_e423: cmp [transfer_end_time],ax
L_e427: jnc short L_e43c
L_e429: mov ax,[bp-0xa]
L_e42c: mov dx,[bp-0x8]
L_e42f: add ax,0xb0
L_e432: adc dx,0x18
L_e435: mov [zm_elapsed_ticks],ax
L_e438: mov [zm_elapsed_ticks+2],dx
L_e43c: mov ax,[zm_elapsed_ticks+2]
L_e43f: or ax,[zm_elapsed_ticks]
L_e443: jz short L_e490
L_e445: mov ax,0xa
L_e448: cwd
L_e449: push dx
L_e44a: push ax
L_e44b: push word [zm_elapsed_ticks+2]
L_e44f: push word [zm_elapsed_ticks]
L_e453: mov ax,0xb6
L_e456: cwd
L_e457: push dx
L_e458: push ax
L_e459: push word [transfer_received_bytes+2]
L_e45d: push word [transfer_received_bytes]
L_e461: call native_long_multiply_value
L_e464: push dx
L_e465: push ax
L_e466: call crt_uldiv
L_e469: mov [zm_bytes_per_second],ax
L_e46c: mov [zm_bytes_per_second+2],dx
L_e470: push dx
L_e471: push ax
L_e472: call native_long_divide_value
L_e475: mov [zm_bytes_per_second],ax
L_e478: mov [zm_bytes_per_second+2],dx
L_e47c: push dx
L_e47d: push ax
L_e47e: mov ax,0x7810
L_e481: push ax
L_e482: push word [transfer_window]
L_e486: mov ax,0x103e
L_e489: push ax
L_e48a: call ui_printf
L_e48d: add sp,0xa
L_e490: pop si
L_e491: pop di
L_e492: mov_load sp,bp
L_e494: pop bp
L_e495: ret
; bytes REA does not decode as code
L_e496: db 0x90,0x90

transfer_show_status:
        push bp
L_e499: mov_load bp,sp
L_e49b: push si
L_e49c: mov si,[bp+0x4]
L_e49f: cmp si,0xe
L_e4a2: jz short L_e4ac
L_e4a4: cmp si,0x17
L_e4a7: jz short L_e4ac
L_e4a9: call transfer_progress_update
L_e4ac: mov ax,0x113e
L_e4af: push ax
L_e4b0: push word [transfer_window]
L_e4b4: shl si,1
L_e4b6: push word [si+0x2da8]
L_e4ba: call ui_write_string
L_e4bd: pop si
L_e4be: mov_load sp,bp
L_e4c0: pop bp
L_e4c1: ret

SECTION re529 start=2077 vstart=0xe529
L_e529: nop

SECTION re5d9 start=2078 vstart=0xe5d9
L_e5d9: nop

SECTION re878 start=2079 vstart=0xe878

transfer_modem7_batch_receive:
        push bp
L_e879: mov_load bp,sp
L_e87b: sub sp,0x72
L_e87e: push di
L_e87f: push si
L_e880: mov ax,0x32f8
L_e883: push ax
L_e884: call ui_window_save
L_e887: add sp,0x2
L_e88a: mov [bp-0x30],ax
L_e88d: mov [bp-0x2e],dx
L_e890: call transfer_window_open
L_e893: sub_load ax,ax
L_e895: push ax
L_e896: call uart_transfer_line_mode
L_e899: add sp,0x2
L_e89c: call cursor_shape_hide
L_e89f: mov word [bp-0xc],0x1
L_e8a4: mov word [bp-0xa],0x0
L_e8a9: sub_load di,di
L_e8ab: mov [bp-0x8],di
L_e8ae: call keyboard_escape_pressed
L_e8b1: or_load ax,ax
L_e8b3: jnz short L_e92c
L_e8b5: call transfer_drain_input
L_e8b8: call transfer_send_nak
L_e8bb: mov [bp-0x2],di
L_e8be: mov ax,0xa
L_e8c1: push ax
L_e8c2: call uart_available
L_e8c5: mov_load si,ax
L_e8c7: cmp si,0x7f
L_e8ca: jg short L_e8be
L_e8cc: inc di
L_e8cd: cmp si,0x6
L_e8d0: jz short L_e8e1
L_e8d2: cmp si,0x4
L_e8d5: jz short L_e8e1
L_e8d7: cmp si,0x18
L_e8da: jz short L_e8e1
L_e8dc: cmp di,0xf
L_e8df: jl short L_e8ae
L_e8e1: cmp si,0x6
L_e8e4: jz short L_e8e9
L_e8e6: jmp near L_ea5e
L_e8e9: lea ax,[bp-0x1e]
L_e8ec: mov [bp-0x2],ax
L_e8ef: mov di,0x7932
L_e8f2: mov_load si,ax
L_e8f4: push ds
L_e8f5: pop es
L_e8f6: mov cx,0xffff
L_e8f9: xor_load ax,ax
L_e8fb: repne scasb
L_e8fd: not cx
L_e8ff: sub_load di,cx
L_e901: xchg di,si
L_e903: shr cx,1
L_e905: rep movsw
L_e907: adc_load cx,cx
L_e909: rep movsb
L_e90b: mov [bp-0x4],ax
L_e90e: mov ax,0xa
L_e911: push ax
L_e912: call uart_available
L_e915: mov_load si,ax
L_e917: cmp si,0x18
L_e91a: jz short L_e93c
L_e91c: cmp si,0x4
L_e91f: jz short L_e93c
L_e921: cmp si,0x1a
L_e924: jz short L_e93c
L_e926: sub_load di,di
L_e928: jmp short L_e93f
; bytes REA does not decode as code
L_e92a: db 0x90,0x90
L_e92c: mov si,0x18
L_e92f: mov ax,0xb
L_e932: push ax
L_e933: call transfer_show_status
L_e936: add sp,0x2
L_e939: jmp short L_e8e1
; bytes REA does not decode as code
L_e93b: db 0x90
L_e93c: mov di,0x1
L_e93f: or_load di,di
L_e941: jnz short L_e957
L_e943: call transfer_send_ack
L_e946: mov_load ax,si
L_e948: mov bx,[bp-0x2]
L_e94b: inc word [bp-0x2]
L_e94e: mov [bx],al
L_e950: add [bp-0x8],si
L_e953: mov byte [bp-0x7],0x0
L_e957: or_load di,di
L_e959: jnz short L_e964
L_e95b: inc word [bp-0x4]
L_e95e: cmp word [bp-0x4],0xd
L_e962: jl short L_e90e
L_e964: mov bx,[bp-0x2]
L_e967: mov byte [bx],0x0
L_e96a: cmp si,0x1a
L_e96d: jz short L_e972
L_e96f: jmp near L_ea46
L_e972: add [bp-0x8],si
L_e975: mov al,[bp-0x8]
L_e978: sub_load ah,ah
L_e97a: push ax
L_e97b: call uart_transmit_byte
L_e97e: mov ax,0xa
L_e981: push ax
L_e982: call uart_available
L_e985: mov_load si,ax
L_e987: cmp si,0x6
L_e98a: jz short L_e98f
L_e98c: jmp near L_ea46
L_e98f: mov [bp-0x6],si
L_e992: call transfer_show_filename
L_e995: mov ax,0x8
L_e998: push ax
L_e999: lea ax,[bp-0x1e]
L_e99c: push ax
L_e99d: lea di,[bp-0x2c]
L_e9a0: push di
L_e9a1: call crt_strncpy
L_e9a4: add sp,0x6
L_e9a7: mov byte [bp-0x24],0x0
L_e9ab: cmp byte [bp-0x2c],0x20
L_e9af: jz short L_e9bc
L_e9b1: cmp byte [di],0x0
L_e9b4: jz short L_e9bc
L_e9b6: inc di
L_e9b7: cmp byte [di],0x20
L_e9ba: jnz short L_e9b1
L_e9bc: mov byte [di],0x0
L_e9bf: mov di,0x7815
L_e9c2: lea si,[bp-0x2c]
L_e9c5: push ds
L_e9c6: pop es
L_e9c7: mov cx,0xffff
L_e9ca: xor_load ax,ax
L_e9cc: repne scasb
L_e9ce: not cx
L_e9d0: sub_load di,cx
L_e9d2: mov_load bx,cx
L_e9d4: xchg di,si
L_e9d6: mov cx,0xffff
L_e9d9: repne scasb
L_e9db: dec di
L_e9dc: mov_load cx,bx
L_e9de: shr cx,1
L_e9e0: rep movsw
L_e9e2: adc_load cx,cx
L_e9e4: rep movsb
L_e9e6: lea di,[bp-0x16]
L_e9e9: lea si,[bp-0x2c]
L_e9ec: push ss
L_e9ed: pop es
L_e9ee: mov cx,0xffff
L_e9f1: xor_load ax,ax
L_e9f3: repne scasb
L_e9f5: not cx
L_e9f7: sub_load di,cx
L_e9f9: mov_load bx,cx
L_e9fb: xchg di,si
L_e9fd: mov cx,0xffff
L_ea00: repne scasb
L_ea02: dec di
L_ea03: mov_load cx,bx
L_ea05: shr cx,1
L_ea07: rep movsw
L_ea09: adc_load cx,cx
L_ea0b: rep movsb
L_ea0d: lea ax,[bp-0x2c]
L_ea10: push ax
L_ea11: call transfer_file_exists_in_dir
L_ea14: add sp,0x2
L_ea17: or_load ax,ax
L_ea19: jz short L_ea29
L_ea1b: mov byte [bp-0x2c],0x24
L_ea1f: mov ax,0xe
L_ea22: push ax
L_ea23: call transfer_show_status
L_ea26: add sp,0x2
L_ea29: call transfer_drain_input
L_ea2c: call transfer_clear_byte_totals
L_ea2f: mov byte [0x904a],0x0
L_ea34: lea ax,[bp-0x2c]
L_ea37: push ax
L_ea38: call transfer_receive_file
L_ea3b: add sp,0x2
L_ea3e: mov [bp-0xa],ax
L_ea41: mov bx,[bp-0xc]
L_ea44: jmp short L_ea4b
L_ea46: mov [bp-0x6],si
L_ea49: sub_load bx,bx
L_ea4b: or_load bx,bx
L_ea4d: jz short L_ea5b
L_ea4f: mov [bp-0xc],bx
L_ea52: cmp word [bp-0xa],0x0
L_ea56: jz short L_ea5b
L_ea58: jmp near L_e8a9
L_ea5b: mov si,[bp-0x6]
L_ea5e: cmp si,0x4
L_ea61: jnz short L_ea66
L_ea63: call transfer_send_ack
L_ea66: mov ax,0x3
L_ea69: push ax
L_ea6a: call uart_available
L_ea6d: mov_load di,ax
L_ea6f: cmp di,0x4
L_ea72: jz short L_ea7a
L_ea74: inc di
L_ea75: jz short L_ea7a
L_ea77: call ansi_unread_byte
L_ea7a: cmp si,0x18
L_ea7d: jz short L_ea8a
L_ea7f: cmp word [bp-0xa],0x0
L_ea83: jz short L_ea8a
L_ea85: call transfer_show_completed
L_ea88: jmp short L_eaf7
L_ea8a: call transfer_show_aborted
L_ea8d: call transfer_send_cancel_burst
L_ea90: cmp word [transfer_delete_aborted],0x0
L_ea95: jz short L_eaf7
L_ea97: mov byte [bp-0x72],0x0
L_ea9b: lea ax,[bp-0x2c]
L_ea9e: push ax
L_ea9f: call session_path_test
L_eaa2: add sp,0x2
L_eaa5: or_load ax,ax
L_eaa7: jz short L_eac6
L_eaa9: mov di,0x1ea0
L_eaac: lea si,[bp-0x72]
L_eaaf: push ds
L_eab0: pop es
L_eab1: mov cx,0xffff
L_eab4: xor_load ax,ax
L_eab6: repne scasb
L_eab8: not cx
L_eaba: sub_load di,cx
L_eabc: xchg di,si
L_eabe: shr cx,1
L_eac0: rep movsw
L_eac2: adc_load cx,cx
L_eac4: rep movsb
L_eac6: lea di,[bp-0x2c]
L_eac9: lea si,[bp-0x72]
L_eacc: push ss
L_eacd: pop es
L_eace: mov cx,0xffff
L_ead1: xor_load ax,ax
L_ead3: repne scasb
L_ead5: not cx
L_ead7: sub_load di,cx
L_ead9: mov_load bx,cx
L_eadb: xchg di,si
L_eadd: mov cx,0xffff
L_eae0: repne scasb
L_eae2: dec di
L_eae3: mov_load cx,bx
L_eae5: shr cx,1
L_eae7: rep movsw
L_eae9: adc_load cx,cx
L_eaeb: rep movsb
L_eaed: lea ax,[bp-0x72]
L_eaf0: push ax
L_eaf1: call crt_unlink
L_eaf4: add sp,0x2
L_eaf7: mov ax,0x1
L_eafa: push ax
L_eafb: call uart_transfer_line_mode
L_eafe: add sp,0x2
L_eb01: call sound_alert_until_key
L_eb04: push word [bp-0x2e]
L_eb07: push word [bp-0x30]
L_eb0a: mov ax,0x32f8
L_eb0d: push ax
L_eb0e: call ui_window_restore
L_eb11: add sp,0x6
L_eb14: call screen_viewport_refresh
L_eb17: call cursor_shape_show
L_eb1a: pop si
L_eb1b: pop di
L_eb1c: mov_load sp,bp
L_eb1e: pop bp
L_eb1f: ret

transfer_send_cancel_burst:
        push si
L_eb21: mov si,0x5
L_eb24: mov ax,0x18
L_eb27: push ax
L_eb28: call uart_transmit_byte
L_eb2b: mov ax,0x64
L_eb2e: push ax
L_eb2f: call aspect_end_wait_delay
L_eb32: dec si
L_eb33: jnz short L_eb24
L_eb35: mov si,0x5
L_eb38: mov ax,0x8
L_eb3b: push ax
L_eb3c: call uart_transmit_byte
L_eb3f: dec si
L_eb40: jnz short L_eb38
L_eb42: pop si
L_eb43: ret

transfer_modem7_build_name:
        push bp
L_eb45: mov_load bp,sp
L_eb47: sub sp,0x2
L_eb4a: push di
L_eb4b: push si
L_eb4c: mov di,0x7940
L_eb4f: mov si,0xcb68
L_eb52: push ds
L_eb53: pop es
L_eb54: mov cx,0xffff
L_eb57: xor_load ax,ax
L_eb59: repne scasb
L_eb5b: not cx
L_eb5d: sub_load di,cx
L_eb5f: xchg di,si
L_eb61: shr cx,1
L_eb63: rep movsw
L_eb65: adc_load cx,cx
L_eb67: rep movsb
L_eb69: mov word [bp-0x2],0xcb68
L_eb6e: mov dx,[bp+0x4]
L_eb71: mov_load bx,dx
L_eb73: cmp byte [bx],0x2e
L_eb76: jz short L_eb8d
L_eb78: mov si,[bp-0x2]
L_eb7b: cmp byte [bx],0x0
L_eb7e: jz short L_eb8d
L_eb80: mov al,[bx]
L_eb82: mov [si],al
L_eb84: inc si
L_eb85: inc dx
L_eb86: mov_load bx,dx
L_eb88: cmp byte [bx],0x2e
L_eb8b: jnz short L_eb7b
L_eb8d: mov_load bx,dx
L_eb8f: cmp byte [bx],0x0
L_eb92: jz short L_ebac
L_eb94: mov si,0xcb70
L_eb97: inc dx
L_eb98: mov_load bx,dx
L_eb9a: cmp byte [bx],0x0
L_eb9d: jz short L_ebac
L_eb9f: mov al,[bx]
L_eba1: mov [si],al
L_eba3: inc si
L_eba4: inc dx
L_eba5: mov_load bx,dx
L_eba7: cmp byte [bx],0x0
L_ebaa: jnz short L_eb9f
L_ebac: pop si
L_ebad: pop di
L_ebae: mov_load sp,bp
L_ebb0: pop bp
L_ebb1: ret

transfer_modem7_send_name:
        push bp
L_ebb3: mov_load bp,sp
L_ebb5: sub sp,0x2
L_ebb8: push di
L_ebb9: push si
L_ebba: sub_load si,si
L_ebbc: mov ax,0x1
L_ebbf: push ax
L_ebc0: call uart_available
L_ebc3: mov_load di,ax
L_ebc5: cmp di,0x15
L_ebc8: jz short L_ebe2
L_ebca: mov_load ax,si
L_ebcc: inc si
L_ebcd: cmp ax,strict word 0x28
L_ebd0: jnl short L_ebe2
L_ebd2: call keyboard_escape_pressed
L_ebd5: or_load ax,ax
L_ebd7: jz short L_ebbc
L_ebd9: sub_load ax,ax
L_ebdb: pop si
L_ebdc: pop di
L_ebdd: mov_load sp,bp
L_ebdf: pop bp
L_ebe0: ret
; bytes REA does not decode as code
L_ebe1: db 0x90
L_ebe2: cmp di,0x15
L_ebe5: jnz short L_ebd9
L_ebe7: call transfer_send_ack
L_ebea: call transfer_drain_input
L_ebed: mov si,0xcb68
L_ebf0: sub_load di,di
L_ebf2: mov [bp-0x2],di
L_ebf5: mov al,[si]
L_ebf7: cbw
L_ebf8: push ax
L_ebf9: call uart_transmit_byte
L_ebfc: mov ax,0xa
L_ebff: push ax
L_ec00: call uart_available
L_ec03: cmp ax,strict word 0x6
L_ec06: jnz short L_ebd9
L_ec08: call keyboard_escape_pressed
L_ec0b: or_load ax,ax
L_ec0d: jnz short L_ebd9
L_ec0f: mov al,[si]
L_ec11: cbw
L_ec12: add_load di,ax
L_ec14: inc si
L_ec15: and di,0xff
L_ec19: inc word [bp-0x2]
L_ec1c: cmp word [bp-0x2],0xb
L_ec20: jl short L_ebf5
L_ec22: mov ax,0x1a
L_ec25: push ax
L_ec26: call uart_transmit_byte
L_ec29: add di,0x1a
L_ec2c: mov ax,0xa
L_ec2f: push ax
L_ec30: call uart_available
L_ec33: mov_load cx,di
L_ec35: sub_load ch,ch
L_ec37: cmp_load ax,cx
L_ec39: jnz short L_ebd9
L_ec3b: call transfer_send_ack
L_ec3e: mov ax,0x1
L_ec41: pop si
L_ec42: pop di
L_ec43: mov_load sp,bp
L_ec45: pop bp
L_ec46: ret
; bytes REA does not decode as code
L_ec47: db 0x90

transfer_modem7_batch_send:
        push bp
L_ec49: mov_load bp,sp
L_ec4b: sub sp,0xa
L_ec4e: push di
L_ec4f: push si
L_ec50: cmp word [bp+0x6],0x0
L_ec54: jz short L_ec59
L_ec56: jmp near L_ed1e
L_ec59: sub_load ax,ax
L_ec5b: push ax
L_ec5c: push ax
L_ec5d: call screen_find_filename
L_ec60: add sp,0x4
L_ec63: mov ax,0x32ee
L_ec66: push ax
L_ec67: call ui_window_save
L_ec6a: add sp,0x2
L_ec6d: mov_load di,ax
L_ec6f: mov [bp-0x8],dx
L_ec72: mov ax,0xa09
L_ec75: push ax
L_ec76: push word [0x1f74]
L_ec7a: mov bx,[bp+0x4]
L_ec7d: shl bx,1
L_ec7f: push word [bx+0x2d52]
L_ec83: call ui_write_string
L_ec86: mov [bp-0xa],di
L_ec89: mov ax,0xc07
L_ec8c: push ax
L_ec8d: push word [0x1f74]
L_ec91: mov ax,0x78e4
L_ec94: push ax
L_ec95: call ui_write_string
L_ec98: mov ax,0xc1f
L_ec9b: push ax
L_ec9c: push word [transfer_window]
L_eca0: mov ax,0xce6a
L_eca3: push ax
L_eca4: push ax
L_eca5: mov ax,0x2a
L_eca8: push ax
L_eca9: mov ax,0x3f9c
L_ecac: push ax
L_ecad: call dial_edit_number
L_ecb0: mov_load si,ax
L_ecb2: cmp si,0xffffffffffffffff
L_ecb5: jz short L_ed0a
L_ecb7: or_load si,si
L_ecb9: jz short L_ed0a
L_ecbb: sub_load ax,ax
L_ecbd: push ax
L_ecbe: call dos_find_first
L_ecc1: add sp,0x2
L_ecc4: or_load ax,ax
L_ecc6: jnz short L_ecf0
L_ecc8: push ax
L_ecc9: mov ax,0xc07
L_eccc: push ax
L_eccd: mov cx,0xc4a
L_ecd0: push cx
L_ecd1: push word [0x1f74]
L_ecd5: call erase_scroll_up
L_ecd8: call sound_beep
L_ecdb: mov ax,0xc07
L_ecde: push ax
L_ecdf: push word [transfer_window]
L_ece3: mov ax,0x78fc
L_ece6: push ax
L_ece7: call ui_write_string
L_ecea: call aspect_console_wait_second
L_eced: jmp short L_ec89
; bytes REA does not decode as code
L_ecef: db 0x90
L_ecf0: mov ax,0xce6a
L_ecf3: push ax
L_ecf4: call path_split_directory
L_ecf7: add sp,0x2
L_ecfa: push word [bp-0x8]
L_ecfd: push di
L_ecfe: mov ax,0x32ee
L_ed01: push ax
L_ed02: call ui_window_restore
L_ed05: add sp,0x6
L_ed08: jmp short L_ed65
L_ed0a: push word [bp-0x8]
L_ed0d: push di
L_ed0e: mov ax,0x32ee
L_ed11: push ax
L_ed12: call ui_window_restore
L_ed15: add sp,0x6
L_ed18: pop si
L_ed19: pop di
L_ed1a: mov_load sp,bp
L_ed1c: pop bp
L_ed1d: ret
L_ed1e: mov si,0xce6a
L_ed21: push ds
L_ed22: pop es
L_ed23: mov di,[bp+0x6]
L_ed26: mov cx,0xffff
L_ed29: xor_load ax,ax
L_ed2b: repne scasb
L_ed2d: not cx
L_ed2f: sub_load di,cx
L_ed31: xchg di,si
L_ed33: shr cx,1
L_ed35: rep movsw
L_ed37: adc_load cx,cx
L_ed39: rep movsb
L_ed3b: mov si,0xce3e
L_ed3e: mov di,[bp+0x6]
L_ed41: mov cx,0xffff
L_ed44: repne scasb
L_ed46: not cx
L_ed48: sub_load di,cx
L_ed4a: xchg di,si
L_ed4c: shr cx,1
L_ed4e: rep movsw
L_ed50: adc_load cx,cx
L_ed52: rep movsb
L_ed54: push ax
L_ed55: call dos_find_first
L_ed58: add sp,0x2
L_ed5b: mov ax,0xce6a
L_ed5e: push ax
L_ed5f: call path_split_directory
L_ed62: add sp,0x2
L_ed65: sub_load ax,ax
L_ed67: push ax
L_ed68: call uart_transfer_line_mode
L_ed6b: add sp,0x2
L_ed6e: mov ax,0x32f8
L_ed71: push ax
L_ed72: call ui_window_save
L_ed75: add sp,0x2
L_ed78: mov [bp-0xa],ax
L_ed7b: mov [bp-0x8],dx
L_ed7e: call transfer_window_open
L_ed81: call cursor_shape_hide
L_ed84: mov ax,0xce3e
L_ed87: push ax
L_ed88: call metadata_basename
L_ed8b: add sp,0x2
L_ed8e: push ax
L_ed8f: call transfer_modem7_build_name
L_ed92: add sp,0x2
L_ed95: call transfer_modem7_send_name
L_ed98: or_load ax,ax
L_ed9a: jz short L_edba
L_ed9c: call transfer_show_filename
L_ed9f: mov ax,0xce3e
L_eda2: push ax
L_eda3: call transfer_send_file
L_eda6: add sp,0x2
L_eda9: mov_load di,ax
L_edab: sub_load ax,ax
L_edad: push ax
L_edae: call dos_find_next
L_edb1: add sp,0x2
L_edb4: or_load ax,ax
L_edb6: jnz short L_ed84
L_edb8: jmp short L_edbc
L_edba: sub_load di,di
L_edbc: sub_load si,si
L_edbe: mov ax,0x4
L_edc1: push ax
L_edc2: call uart_transmit_byte
L_edc5: mov ax,0x5
L_edc8: push ax
L_edc9: call uart_available
L_edcc: cmp ax,strict word 0x6
L_edcf: jz short L_edd7
L_edd1: inc si
L_edd2: cmp si,0x3
L_edd5: jl short L_edbe
L_edd7: or_load di,di
L_edd9: jz short L_ede0
L_eddb: call transfer_show_completed
L_edde: jmp short L_ede6
L_ede0: call transfer_show_aborted
L_ede3: call transfer_send_cancel_burst
L_ede6: mov ax,0x1
L_ede9: push ax
L_edea: call uart_transfer_line_mode
L_eded: add sp,0x2
L_edf0: call sound_alert_until_key
L_edf3: push word [bp-0x8]
L_edf6: push word [bp-0xa]
L_edf9: mov ax,0x32f8
L_edfc: push ax
L_edfd: call ui_window_restore
L_ee00: add sp,0x6
L_ee03: call screen_viewport_refresh
L_ee06: call cursor_shape_show
L_ee09: pop si
L_ee0a: pop di
L_ee0b: mov_load sp,bp
L_ee0d: pop bp
L_ee0e: ret
; bytes REA does not decode as code
L_ee0f: db 0x90

transfer_show_file_estimate:
        push bp
L_ee11: mov_load bp,sp
L_ee13: sub sp,0x8
L_ee16: push di
L_ee17: push si
L_ee18: mov di,[bp+0x4]
L_ee1b: or_load di,di
L_ee1d: jz short L_ee40
L_ee1f: mov bx,[transfer_file]
L_ee23: mov al,[bx+0x7]
L_ee26: sub_load ah,ah
L_ee28: push ax
L_ee29: call crt_filelength
L_ee2c: add sp,0x2
L_ee2f: mov [zm_file_size_rounded],ax
L_ee32: mov [zm_file_size_rounded+2],dx
L_ee36: mov [transfer_declared_length],ax
L_ee39: mov [transfer_declared_length+2],dx
L_ee3d: jmp short L_ee4e
; bytes REA does not decode as code
L_ee3f: db 0x90
L_ee40: mov ax,[transfer_declared_length]
L_ee43: mov dx,[transfer_declared_length+2]
L_ee47: mov [zm_file_size_rounded],ax
L_ee4a: mov [zm_file_size_rounded+2],dx
L_ee4e: mov ax,0x80
L_ee51: cwd
L_ee52: push dx
L_ee53: push ax
L_ee54: push word [zm_file_size_rounded+2]
L_ee58: push word [zm_file_size_rounded]
L_ee5c: call crt_lmod
L_ee5f: mov_load si,ax
L_ee61: or_load si,si
L_ee63: jz short L_ee75
L_ee65: sub si,0x80
L_ee69: neg si
L_ee6b: sub_load cx,cx
L_ee6d: add [zm_file_size_rounded],si
L_ee71: adc [zm_file_size_rounded+2],cx
L_ee75: mov ax,0x80
L_ee78: cwd
L_ee79: push dx
L_ee7a: push ax
L_ee7b: push word [zm_file_size_rounded+2]
L_ee7f: push word [zm_file_size_rounded]
L_ee83: call native_long_divide_value
L_ee86: mov [zm_file_blocks],ax
L_ee89: mov si,0x6e
L_ee8c: mov bx,[config_baud_index]
L_ee90: shl bx,1
L_ee92: shl bx,1
L_ee94: mov ax,[bx+0x3270]
L_ee98: mov dx,[bx+0x3272]
L_ee9c: mov [bp-0x4],ax
L_ee9f: mov [bp-0x2],dx
L_eea2: or_load dx,dx
L_eea4: jg short L_eeb0
L_eea6: jl short L_eead
L_eea8: cmp ax,0x2580
L_eeab: ja short L_eeb0
L_eead: mov si,0x65
L_eeb0: mov ax,0x3c
L_eeb3: cwd
L_eeb4: push dx
L_eeb5: push ax
L_eeb6: mov cx,0x64
L_eeb9: sub_load bx,bx
L_eebb: push bx
L_eebc: push cx
L_eebd: mov_load ax,si
L_eebf: cwd
L_eec0: push dx
L_eec1: push ax
L_eec2: mov ax,0xa
L_eec5: cwd
L_eec6: push dx
L_eec7: push ax
L_eec8: push word [bp-0x2]
L_eecb: push word [bp-0x4]
L_eece: call native_long_divide_value
L_eed1: push dx
L_eed2: push ax
L_eed3: push word [transfer_declared_length+2]
L_eed7: push word [transfer_declared_length]
L_eedb: call native_long_divide_value
L_eede: push dx
L_eedf: push ax
L_eee0: call native_long_multiply_value
L_eee3: push dx
L_eee4: push ax
L_eee5: call native_long_divide_value
L_eee8: push dx
L_eee9: push ax
L_eeea: mov_load si,ax
L_eeec: mov [bp-0x8],si
L_eeef: mov [bp-0x6],dx
L_eef2: call crt_lmod
L_eef5: mov [zm_estimate_seconds],ax
L_eef8: mov ax,0x3c
L_eefb: cwd
L_eefc: push dx
L_eefd: push ax
L_eefe: push word [bp-0x6]
L_ef01: push word [bp-0x8]
L_ef04: call native_long_divide_value
L_ef07: mov [zm_estimate_minutes],ax
L_ef0a: or_load ax,ax
L_ef0c: jnz short L_ef1a
L_ef0e: cmp [zm_estimate_seconds],ax
L_ef12: jnz short L_ef1a
L_ef14: mov word [zm_estimate_seconds],0x1
L_ef1a: push word [transfer_declared_length+2]
L_ef1e: push word [transfer_declared_length]
L_ef22: mov ax,0x7817
L_ef25: push ax
L_ef26: push word [transfer_window]
L_ef2a: mov ax,0x83e
L_ef2d: push ax
L_ef2e: call ui_printf
L_ef31: add sp,0xa
L_ef34: push word [zm_estimate_seconds]
L_ef38: push word [zm_estimate_minutes]
L_ef3c: mov ax,0x781b
L_ef3f: push ax
L_ef40: push word [transfer_window]
L_ef44: mov ax,0xb3e
L_ef47: push ax
L_ef48: call ui_printf
L_ef4b: add sp,0xa
L_ef4e: cmp word [transfer_protocol],0x2
L_ef53: jz short L_ef63
L_ef55: cmp word [transfer_protocol],0x5
L_ef5a: jz short L_ef63
L_ef5c: cmp word [transfer_streaming],0x0
L_ef61: jz short L_ef7f
L_ef63: mov ax,[zm_file_blocks]
L_ef66: mov cx,0x8
L_ef69: cwd
L_ef6a: idiv cx
L_ef6c: mov_load bx,dx
L_ef6e: mov ax,[zm_file_blocks]
L_ef71: cwd
L_ef72: idiv cx
L_ef74: mov [zm_file_blocks],ax
L_ef77: or_load bx,bx
L_ef79: jz short L_ef7f
L_ef7b: inc word [zm_file_blocks]
L_ef7f: cmp di,0x2
L_ef82: jz short L_ef9a
L_ef84: push word [zm_file_blocks]
L_ef88: mov ax,0x7825
L_ef8b: push ax
L_ef8c: push word [transfer_window]
L_ef90: mov ax,0xa3e
L_ef93: push ax
L_ef94: call ui_printf
L_ef97: add sp,0x8
L_ef9a: mov ax,0x123e
L_ef9d: push ax
L_ef9e: push word [transfer_window]
L_efa2: mov ax,0x2dd6
L_efa5: push ax
L_efa6: call ui_write_string
L_efa9: pop si
L_efaa: pop di
L_efab: mov_load sp,bp
L_efad: pop bp
L_efae: ret
; bytes REA does not decode as code
L_efaf: db 0x90

SECTION refcb start=3927 vstart=0xefcb
L_efcb: nop

SECTION rf01b start=3928 vstart=0xf01b
; bytes REA does not decode as code
L_f01b: db 0x90

transfer_show_filename:
        sub_load ax,ax
L_f01e: push ax
L_f01f: mov ax,0x73e
L_f022: push ax
L_f023: mov ax,0x124b
L_f026: push ax
L_f027: push word [0x1f74]
L_f02b: call erase_scroll_up
L_f02e: mov ax,0x123e
L_f031: push ax
L_f032: push word [transfer_window]
L_f036: mov ax,0x2dd6
L_f039: push ax
L_f03a: call ui_write_string
L_f03d: ret

SECTION rf0d3 start=3963 vstart=0xf0d3
L_f0d3: nop

SECTION rf0df start=3964 vstart=0xf0df
L_f0df: nop
