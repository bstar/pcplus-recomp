; Recovered PCPlus 2.01 ZMODEM common (overlay 28).
; Not original source: an exact, editable re-expression of original PCPlus 2.01
; bytes (SHA-256 6401ccfddaf3aa5fe923ddeb5a76423b9216880dff6be2891e38ffcce8716904).
; Region: overlay 28, CS-relative [0xd0d0, 0xe320), file offset 141216, 4688 bytes.
; Names are analyst annotations (reconstruction/symbols.json for resident services);
; ext_XXXX are unnamed services outside this range.
BITS 16
CPU 8086
ORG 0xd0d0
%define uart_transfer_line_mode 0x04c8
%define screen_viewport_refresh 0x2fb8
%define ui_status_message 0x3226
%define sound_alert_until_key 0x3616
%define sound_beep 0x376d
%define screen_find_filename 0x3846
%define path_split_directory 0x3ed9
%define keyboard_escape_pressed 0x3f4b
%define ui_window_save 0x3fc7
%define ui_window_restore 0x4015
%define dos_find_first 0x5b54
%define transfer_crc_update_original 0x5c42
%define transfer_crc_finish_original 0x5c5c
%define keyboard_read 0x64fe
%define keyboard_peek 0x651a
%define aspect_console_wait_second 0x6bb6
%define ui_write_string 0x6bf0
%define cursor_shape_show 0x6dca
%define cursor_shape_hide 0x6e5a
%define erase_scroll_up 0x6edc
%define ui_printf 0x75e8
%define bios_read_tick_count 0x77fe
%define ui_draw_label_table 0x780e
%define dial_edit_number 0x7880
%define ui_put_cell_at 0x7d14
%define crt_strcpy 0x8268
%define crt_fclose 0x8318
%define crt_uldiv 0x8d48
%define crt_setjmp 0x9048
%define crt_longjmp 0x9065
%define crt_filelength 0x9580
%define native_long_multiply_value 0x9950
%define native_long_divide_value 0x9a1a
%define crt_lshl_core 0x9ab4
%define crt_lmod 0x9c7c
%define native_long_shift_right_value 0x9d1c
%define crt_ulong_shr_assign 0x9d28
%define uart_carrier_detect 0xaa5c
%define uart_receive_byte 0xaa65
%define uart_transmit_byte 0xab0b
%define uart_transmit_string 0xabac
%define uart_clear_receive_buffer 0xabca
%define zm_send_session 0xd0b3
%define zm_receive_session 0xd0bf
%define config_baud_index 0x1b86 ; DS global
%define transfer_window 0x1f76 ; DS global
%define carrier_monitor_enabled 0x206c ; DS global
%define transfer_protocol_names 0x2d82 ; DS global
%define transfer_window_title 0x2dee ; DS global
%define zm_header_seen 0x39e6 ; DS global
%define zm_block_size 0x39e8 ; DS global
%define zs_files_sent 0x39ea ; DS global
%define zs_receiver_flags 0x39ec ; DS global
%define zm_rx_timeout 0x39ee ; DS global
%define zr_init_frame_type 0x39f0 ; DS global
%define uart_rx_count 0x8e20 ; DS global
%define zm_tx_frame_mode 0x8fea ; DS global
%define zm_tx_crc32 0x8ff2 ; DS global
%define transfer_received_bytes 0x8ffa ; DS global
%define zm_rx_crc32 0x9000 ; DS global
%define zm_last_sent 0x9002 ; DS global
%define transfer_declared_length 0x9006 ; DS global
%define zm_file_size_rounded 0x900e ; DS global
%define zm_direction 0x9014 ; DS global
%define zm_carrier_check_enabled 0x902a ; DS global
%define zs_window_size 0x9030 ; DS global
%define zs_sample_interval 0x903a ; DS global
%define zs_bytes_since_sample 0x9042 ; DS global
%define zs_receiver_buffer_size 0x9046 ; DS global
%define zs_acked_position 0x904e ; DS global
%define zr_position 0x9052 ; DS global
%define zr_file_size 0x905e ; DS global
%define zs_batch_bytes_left 0xcb32 ; DS global
%define zs_frame_position 0xcb36 ; DS global
%define zm_estimate_minutes 0xcb3a ; DS global
%define zs_last_rpos 0xcb50 ; DS global
%define zm_estimate_seconds 0xcb54 ; DS global
%define zm_rx_header_position 0xcb58 ; DS global
%define zs_position 0xcb60 ; DS global
%define zr_file_mtime 0xcb64 ; DS global
%define transfer_file 0xcbaa ; DS global
%define zr_zfile_extended 0xcbac ; DS global
%define zm_zfile_convert 0xcc92 ; DS global
%define zs_zfile_transport 0xcc98 ; DS global
%define zm_tx_header 0xcd2e ; DS global
%define transfer_file_dos_date 0xcd3a ; DS global
%define zm_zfile_manage 0xcd4c ; DS global
%define transfer_file_dos_time 0xcd76 ; DS global
%define zr_zfile_convert 0xcd78 ; DS global
%define zm_file_blocks 0xcd7a ; DS global
%define zr_zfile_manage 0xcd7e ; DS global
%define zr_zfile_transport 0xcd86 ; DS global
%define transfer_error_count 0xcd8a ; DS global
%define zm_bytes_per_second 0xcdf4 ; DS global
%define transfer_start_time 0xce06 ; DS global
%define transfer_end_time 0xce30 ; DS global
%define zm_elapsed_ticks 0xce36 ; DS global
%define zm_start_position 0xce66 ; DS global
%define zs_batch_files_left 0xcee8 ; DS global
%define zs_file_eof 0xcf3a ; DS global
%define zm_transfer_status 0xcffc ; DS global
%define zs_same_rpos_count 0xd000 ; DS global
%define zm_escape_controls 0xd006 ; DS global
%define zm_rx_frame_type 0xd112 ; DS global
%define zm_rx_header_type 0xd118 ; DS global
%define zr_payload_count 0xd11a ; DS global
%define aspect_failure_flag 0xd124 ; DS global
%include "encodings.inc"
%include "lift.inc"


zm_transfer_entry:
        push bp
L_d0d1: mov_load bp,sp
L_d0d3: sub sp,0x4c
L_d0d6: push di
L_d0d7: push si
L_d0d8: mov ax,[carrier_monitor_enabled]
L_d0db: mov [zm_carrier_check_enabled],ax
L_d0de: mov word [zs_receiver_buffer_size],0x4000
L_d0e4: sub_load ax,ax
L_d0e6: mov [zs_files_sent],ax
L_d0e9: mov [zm_header_seen],ax
L_d0ec: mov [zs_receiver_flags],ax
L_d0ef: mov [zs_same_rpos_count],ax
L_d0f2: mov [zm_transfer_status],ax
L_d0f5: mov [zs_file_eof],ax
L_d0f8: mov [zs_batch_files_left],ax
L_d0fb: mov [zr_payload_count],ax
L_d0fe: mov [zm_escape_controls],ax
L_d101: mov [zm_rx_header_position+2],ax
L_d104: mov [zm_rx_header_position],ax
L_d107: mov [zs_last_rpos+2],ax
L_d10a: mov [zs_last_rpos],ax
L_d10d: mov [zs_frame_position+2],ax
L_d110: mov [zs_frame_position],ax
L_d113: mov [zs_batch_bytes_left+2],ax
L_d116: mov [zs_batch_bytes_left],ax
L_d119: mov [zr_file_size+2],ax
L_d11c: mov [zr_file_size],ax
L_d11f: mov [zr_position+2],ax
L_d122: mov [zr_position],ax
L_d125: mov [zs_acked_position+2],ax
L_d128: mov [zs_acked_position],ax
L_d12b: mov [zr_file_mtime+2],ax
L_d12e: mov [zr_file_mtime],ax
L_d131: mov [zs_position+2],ax
L_d134: mov [zs_position],ax
L_d137: mov word [zr_init_frame_type],0x1
L_d13d: mov word [zm_block_size],0x400
L_d143: mov [zs_bytes_since_sample],ax
L_d146: mov [zs_sample_interval],ax
L_d149: mov [zs_window_size],ax
L_d14c: sub_load al,al
L_d14e: mov [zr_zfile_extended],al
L_d151: mov [zr_zfile_transport],al
L_d154: mov [zr_zfile_manage],al
L_d157: mov [zr_zfile_convert],al
L_d15a: mov [zs_zfile_transport],al
L_d15d: mov [zm_zfile_manage],al
L_d160: mov [zm_zfile_convert],al
L_d163: mov word [zm_rx_timeout],0x64
L_d169: mov word [zm_direction],0x2
L_d16f: sub_load ax,ax
L_d171: mov [zm_start_position+2],ax
L_d174: mov [zm_start_position],ax
L_d177: mov ax,0x7861
L_d17a: push ax
L_d17b: call path_split_directory
L_d17e: pop bx
L_d17f: cmp word [bp+0x4],0x0
L_d183: jnz short L_d18b
L_d185: cmp word [bp+0x6],0x0
L_d189: jz short L_d18e
L_d18b: jmp near L_d270
L_d18e: mov word [zm_direction],0x1
L_d194: sub_load ax,ax
L_d196: push ax
L_d197: push ax
L_d198: call screen_find_filename
L_d19b: pop bx
L_d19c: pop bx
L_d19d: mov ax,0x32ee
L_d1a0: push ax
L_d1a1: call ui_window_save
L_d1a4: pop bx
L_d1a5: mov_load di,ax
L_d1a7: mov [bp-0x8],dx
L_d1aa: mov ax,0xa09
L_d1ad: push ax
L_d1ae: push word [0x1f74]
L_d1b2: mov ax,0x799e
L_d1b5: push ax
L_d1b6: call ui_write_string
L_d1b9: mov [bp-0xa],di
L_d1bc: mov ax,0xc07
L_d1bf: push ax
L_d1c0: push word [0x1f74]
L_d1c4: mov ax,0x7872
L_d1c7: push ax
L_d1c8: call ui_write_string
L_d1cb: mov ax,0xc1e
L_d1ce: push ax
L_d1cf: push word [transfer_window]
L_d1d3: mov ax,0xce6a
L_d1d6: push ax
L_d1d7: push ax
L_d1d8: mov ax,0x2b
L_d1db: push ax
L_d1dc: mov ax,0x3f9c
L_d1df: push ax
L_d1e0: call dial_edit_number
L_d1e3: mov_load si,ax
L_d1e5: cmp si,0xffffffffffffffff
L_d1e8: jz short L_d25f
L_d1ea: or_load si,si
L_d1ec: jz short L_d25f
L_d1ee: sub_load ax,ax
L_d1f0: push ax
L_d1f1: mov cx,0xc06
L_d1f4: push cx
L_d1f5: mov cx,0xc4a
L_d1f8: push cx
L_d1f9: push word [0x1f74]
L_d1fd: call erase_scroll_up
L_d200: sub_load ax,ax
L_d202: push ax
L_d203: call dos_find_first
L_d206: pop bx
L_d207: or_load ax,ax
L_d209: jnz short L_d23a
L_d20b: call cursor_shape_hide
L_d20e: sub_load ax,ax
L_d210: push ax
L_d211: mov ax,0xc07
L_d214: push ax
L_d215: mov cx,0xc4a
L_d218: push cx
L_d219: push word [0x1f74]
L_d21d: call erase_scroll_up
L_d220: call sound_beep
L_d223: mov ax,0xc07
L_d226: push ax
L_d227: push word [transfer_window]
L_d22b: mov ax,0x2a2e
L_d22e: push ax
L_d22f: call ui_write_string
L_d232: call aspect_console_wait_second
L_d235: call cursor_shape_show
L_d238: jmp short L_d1bc
L_d23a: mov ax,0xce6a
L_d23d: push ax
L_d23e: call path_split_directory
L_d241: pop bx
L_d242: mov ax,0xce6a
L_d245: push ax
L_d246: lea ax,[bp-0x4c]
L_d249: push ax
L_d24a: call crt_strcpy
L_d24d: pop bx
L_d24e: pop bx
L_d24f: push word [bp-0x8]
L_d252: push di
L_d253: mov ax,0x32ee
L_d256: push ax
L_d257: call ui_window_restore
L_d25a: add sp,0x6
L_d25d: jmp short L_d283
L_d25f: push word [bp-0x8]
L_d262: push di
L_d263: mov ax,0x32ee
L_d266: push ax
L_d267: call ui_window_restore
L_d26a: add sp,0x6
L_d26d: jmp near L_d32b
L_d270: push word [bp+0x6]
L_d273: call path_split_directory
L_d276: pop bx
L_d277: push word [bp+0x6]
L_d27a: lea ax,[bp-0x4c]
L_d27d: push ax
L_d27e: call crt_strcpy
L_d281: pop bx
L_d282: pop bx
L_d283: sub_load ax,ax
L_d285: push ax
L_d286: call uart_transfer_line_mode
L_d289: pop bx
L_d28a: mov ax,0x32f8
L_d28d: push ax
L_d28e: call ui_window_save
L_d291: pop bx
L_d292: mov [bp-0xa],ax
L_d295: mov [bp-0x8],dx
L_d298: call zm_select_status_window
L_d29b: call cursor_shape_hide
L_d29e: sub_load ax,ax
L_d2a0: mov [transfer_received_bytes+2],ax
L_d2a3: mov [transfer_received_bytes],ax
L_d2a6: mov [transfer_declared_length+2],ax
L_d2a9: mov [transfer_declared_length],ax
L_d2ac: mov [transfer_error_count],ax
L_d2af: mov [transfer_file_dos_time],ax
L_d2b2: mov [transfer_file_dos_date],ax
L_d2b5: mov ax,0xcd94
L_d2b8: push ax
L_d2b9: call crt_setjmp
L_d2bc: pop bx
L_d2bd: or_load ax,ax
L_d2bf: jz short L_d2d8
L_d2c1: cmp word [transfer_file],0x0
L_d2c6: jz short L_d2d0
L_d2c8: push word [transfer_file]
L_d2cc: call crt_fclose
L_d2cf: pop bx
L_d2d0: call zm_send_cancel
L_d2d3: call zm_report_failure
L_d2d6: jmp short L_d30a
L_d2d8: mov word [bp-0x6],0x0
L_d2dd: cmp word [bp+0x4],0x0
L_d2e1: jz short L_d2f1
L_d2e3: call zm_receive_session
L_d2e6: mov_load di,ax
L_d2e8: or_load di,di
L_d2ea: jz short L_d301
L_d2ec: cmp di,0x5
L_d2ef: jmp short L_d2fa
L_d2f1: lea ax,[bp-0x4c]
L_d2f4: push ax
L_d2f5: call zm_send_session
L_d2f8: or_load ax,ax
L_d2fa: jz short L_d301
L_d2fc: mov word [bp-0x6],0x1
L_d301: cmp word [bp-0x6],0x0
L_d305: jnz short L_d2d3
L_d307: call zm_report_success
L_d30a: mov ax,0x1
L_d30d: push ax
L_d30e: call uart_transfer_line_mode
L_d311: pop bx
L_d312: call sound_alert_until_key
L_d315: push word [bp-0x8]
L_d318: push word [bp-0xa]
L_d31b: mov ax,0x32f8
L_d31e: push ax
L_d31f: call ui_window_restore
L_d322: add sp,0x6
L_d325: call screen_viewport_refresh
L_d328: call cursor_shape_show
L_d32b: pop si
L_d32c: pop di
L_d32d: mov_load sp,bp
L_d32f: pop bp
L_d330: ret

zm_select_status_window:
        mov ax,[transfer_protocol_names+34]
L_d334: mov [transfer_window_title],ax
L_d337: mov ax,0x2de4
L_d33a: push ax
L_d33b: call ui_draw_label_table
L_d33e: push word [0x79ae]
L_d342: call ui_status_message
L_d345: pop bx
L_d346: ret

zm_show_file_estimate:
        push bp
L_d348: mov_load bp,sp
L_d34a: push di
L_d34b: push si
L_d34c: mov word [transfer_error_count],0x0
L_d352: cmp word [bp+0x4],0x0
L_d356: jz short L_d368
L_d358: mov bx,[transfer_file]
L_d35c: mov al,[bx+0x7]
L_d35f: sub_load ah,ah
L_d361: push ax
L_d362: call crt_filelength
L_d365: pop bx
L_d366: jmp short L_d36f
L_d368: mov ax,[zr_file_size]
L_d36b: mov dx,[zr_file_size+2]
L_d36f: mov [zm_file_size_rounded],ax
L_d372: mov [zm_file_size_rounded+2],dx
L_d376: mov [transfer_declared_length],ax
L_d379: mov [transfer_declared_length+2],dx
L_d37d: mov ax,0x400
L_d380: cwd
L_d381: push dx
L_d382: push ax
L_d383: push word [zm_file_size_rounded+2]
L_d387: push word [zm_file_size_rounded]
L_d38b: call crt_lmod
L_d38e: mov_load si,ax
L_d390: or_load si,si
L_d392: jz short L_d3a4
L_d394: sub si,0x400
L_d398: neg si
L_d39a: sub_load cx,cx
L_d39c: add [zm_file_size_rounded],si
L_d3a0: adc [zm_file_size_rounded+2],cx
L_d3a4: mov ax,0x400
L_d3a7: cwd
L_d3a8: push dx
L_d3a9: push ax
L_d3aa: push word [zm_file_size_rounded+2]
L_d3ae: push word [zm_file_size_rounded]
L_d3b2: call native_long_divide_value
L_d3b5: mov [zm_file_blocks],ax
L_d3b8: mov ax,0x3c
L_d3bb: cwd
L_d3bc: push dx
L_d3bd: push ax
L_d3be: mov cx,0x64
L_d3c1: sub_load bx,bx
L_d3c3: push bx
L_d3c4: push cx
L_d3c5: mov cx,0x67
L_d3c8: push bx
L_d3c9: push cx
L_d3ca: mov cx,0xa
L_d3cd: push bx
L_d3ce: push cx
L_d3cf: mov bx,[config_baud_index]
L_d3d3: shl bx,1
L_d3d5: shl bx,1
L_d3d7: push word [bx+0x3272]
L_d3db: push word [bx+0x3270]
L_d3df: call native_long_divide_value
L_d3e2: push dx
L_d3e3: push ax
L_d3e4: push word [transfer_declared_length+2]
L_d3e8: push word [transfer_declared_length]
L_d3ec: call native_long_divide_value
L_d3ef: push dx
L_d3f0: push ax
L_d3f1: call native_long_multiply_value
L_d3f4: push dx
L_d3f5: push ax
L_d3f6: call native_long_divide_value
L_d3f9: push dx
L_d3fa: push ax
L_d3fb: mov_load si,ax
L_d3fd: mov_load di,dx
L_d3ff: call native_long_divide_value
L_d402: mov [zm_estimate_minutes],ax
L_d405: mov cx,0x3c
L_d408: sub_load dx,dx
L_d40a: push dx
L_d40b: push cx
L_d40c: push di
L_d40d: push si
L_d40e: call crt_lmod
L_d411: mov [zm_estimate_seconds],ax
L_d414: cmp word [zm_estimate_minutes],0x0
L_d419: jnz short L_d425
L_d41b: or_load ax,ax
L_d41d: jnz short L_d425
L_d41f: mov word [zm_estimate_seconds],0x1
L_d425: push word [transfer_declared_length+2]
L_d429: push word [transfer_declared_length]
L_d42d: mov ax,0x79b0
L_d430: push ax
L_d431: push word [transfer_window]
L_d435: mov ax,0x83e
L_d438: push ax
L_d439: call ui_printf
L_d43c: add sp,0xa
L_d43f: push word [zm_estimate_seconds]
L_d443: push word [zm_estimate_minutes]
L_d447: mov ax,0x79b4
L_d44a: push ax
L_d44b: push word [transfer_window]
L_d44f: mov ax,0xb3e
L_d452: push ax
L_d453: call ui_printf
L_d456: add sp,0xa
L_d459: mov ax,0x123e
L_d45c: push ax
L_d45d: push word [transfer_window]
L_d461: mov ax,0x2dd6
L_d464: push ax
L_d465: call ui_write_string
L_d468: pop si
L_d469: pop di
L_d46a: mov_load sp,bp
L_d46c: pop bp
L_d46d: ret word 0x2

zm_report_failure:
        mov ax,0x633
L_d473: push ax
L_d474: mov ax,[transfer_window]
L_d477: or al,0x80
L_d479: push ax
L_d47a: mov ax,0x795c
L_d47d: push ax
L_d47e: call ui_write_string
L_d481: mov word [aspect_failure_flag],0x1
L_d487: ret

zm_report_success:
        mov ax,0x633
L_d48b: push ax
L_d48c: mov ax,[transfer_window]
L_d48f: or al,0x80
L_d491: push ax
L_d492: mov ax,0x7968
L_d495: push ax
L_d496: call ui_write_string
L_d499: mov word [aspect_failure_flag],0x0
L_d49f: ret

zm_update_progress:
        push bp
L_d4a1: mov_load bp,sp
L_d4a3: sub sp,0x6
L_d4a6: push di
L_d4a7: push si
L_d4a8: mov ax,[bp+0x4]
L_d4ab: mov dx,[bp+0x6]
L_d4ae: mov [transfer_received_bytes],ax
L_d4b1: mov [transfer_received_bytes+2],dx
L_d4b5: mov ax,[transfer_declared_length+2]
L_d4b8: or ax,[transfer_declared_length]
L_d4bc: jz short L_d539
L_d4be: push word [transfer_declared_length+2]
L_d4c2: push word [transfer_declared_length]
L_d4c6: mov ax,0x64
L_d4c9: cwd
L_d4ca: push dx
L_d4cb: push ax
L_d4cc: push word [transfer_received_bytes+2]
L_d4d0: push word [transfer_received_bytes]
L_d4d4: call native_long_multiply_value
L_d4d7: push dx
L_d4d8: push ax
L_d4d9: call crt_uldiv
L_d4dc: mov_load si,ax
L_d4de: cmp si,0x64
L_d4e1: jna short L_d4e6
L_d4e3: mov si,0x64
L_d4e6: push si
L_d4e7: mov ax,0x79be
L_d4ea: push ax
L_d4eb: push word [transfer_window]
L_d4ef: mov ax,0xc3e
L_d4f2: push ax
L_d4f3: call ui_printf
L_d4f6: add sp,0x8
L_d4f9: mov cl,0x3
L_d4fb: mov_load di,si
L_d4fd: shr di,cl
L_d4ff: add di,0x3e
L_d502: mov word [bp-0x2],0x3e
L_d507: mov [bp-0x6],si
L_d50a: jmp short L_d520
L_d50c: mov ax,[bp-0x2]
L_d50f: or ah,0x12
L_d512: push ax
L_d513: mov al,0xdb
L_d515: push ax
L_d516: push word [transfer_window]
L_d51a: call ui_put_cell_at
L_d51d: inc word [bp-0x2]
L_d520: cmp [bp-0x2],di
L_d523: jc short L_d50c
L_d525: cmp word [bp-0x6],0x64
L_d529: jnz short L_d539
L_d52b: mov ax,0x124a
L_d52e: push ax
L_d52f: mov al,0xdb
L_d531: push ax
L_d532: push word [transfer_window]
L_d536: call ui_put_cell_at
L_d539: push word [transfer_received_bytes+2]
L_d53d: push word [transfer_received_bytes]
L_d541: mov ax,0x79c5
L_d544: push ax
L_d545: push word [transfer_window]
L_d549: mov ax,0xd3e
L_d54c: push ax
L_d54d: call ui_printf
L_d550: add sp,0xa
L_d553: push word [transfer_error_count]
L_d557: mov ax,0x79cb
L_d55a: push ax
L_d55b: push word [transfer_window]
L_d55f: mov ax,0xf3e
L_d562: push ax
L_d563: call ui_printf
L_d566: add sp,0x8
L_d569: call bios_read_tick_count
L_d56c: mov [transfer_end_time],ax
L_d56f: mov [transfer_end_time+2],dx
L_d573: sub ax,[transfer_start_time]
L_d577: sbb dx,[transfer_start_time+2]
L_d57b: mov [zm_elapsed_ticks],ax
L_d57e: mov [zm_elapsed_ticks+2],dx
L_d582: mov ax,[transfer_start_time]
L_d585: mov dx,[transfer_start_time+2]
L_d589: cmp [transfer_end_time+2],dx
L_d58d: jg short L_d5b3
L_d58f: jl short L_d597
L_d591: cmp [transfer_end_time],ax
L_d595: jnc short L_d5b3
L_d597: mov ax,[transfer_end_time]
L_d59a: mov dx,[transfer_end_time+2]
L_d59e: sub ax,[transfer_start_time]
L_d5a2: sbb dx,[transfer_start_time+2]
L_d5a6: add ax,0xb0
L_d5a9: adc dx,0x18
L_d5ac: mov [zm_elapsed_ticks],ax
L_d5af: mov [zm_elapsed_ticks+2],dx
L_d5b3: mov ax,[zm_elapsed_ticks+2]
L_d5b6: or ax,[zm_elapsed_ticks]
L_d5ba: jz short L_d60f
L_d5bc: mov ax,0xa
L_d5bf: cwd
L_d5c0: push dx
L_d5c1: push ax
L_d5c2: push word [zm_elapsed_ticks+2]
L_d5c6: push word [zm_elapsed_ticks]
L_d5ca: mov ax,0xb6
L_d5cd: cwd
L_d5ce: push dx
L_d5cf: push ax
L_d5d0: mov ax,[bp+0x4]
L_d5d3: mov dx,[bp+0x6]
L_d5d6: sub ax,[zm_start_position]
L_d5da: sbb dx,[zm_start_position+2]
L_d5de: push dx
L_d5df: push ax
L_d5e0: call native_long_multiply_value
L_d5e3: push dx
L_d5e4: push ax
L_d5e5: call crt_uldiv
L_d5e8: mov [zm_bytes_per_second],ax
L_d5eb: mov [zm_bytes_per_second+2],dx
L_d5ef: push dx
L_d5f0: push ax
L_d5f1: call native_long_divide_value
L_d5f4: mov [zm_bytes_per_second],ax
L_d5f7: mov [zm_bytes_per_second+2],dx
L_d5fb: push dx
L_d5fc: push ax
L_d5fd: mov ax,0x79d0
L_d600: push ax
L_d601: push word [transfer_window]
L_d605: mov ax,0x103e
L_d608: push ax
L_d609: call ui_printf
L_d60c: add sp,0xa
L_d60f: pop si
L_d610: pop di
L_d611: mov_load sp,bp
L_d613: pop bp
L_d614: ret word 0x4

zm_show_status:
        push bp
L_d618: mov_load bp,sp
L_d61a: push si
L_d61b: mov si,[bp+0x4]
L_d61e: cmp si,0x16
L_d621: jz short L_d65d
L_d623: cmp si,0x15
L_d626: jz short L_d65d
L_d628: cmp si,0x13
L_d62b: jz short L_d65d
L_d62d: cmp si,0xd
L_d630: jz short L_d65d
L_d632: cmp si,0xc
L_d635: jz short L_d65d
L_d637: cmp si,0x1
L_d63a: jz short L_d65d
L_d63c: cmp si,0xf
L_d63f: jz short L_d65d
L_d641: cmp word [zm_direction],0x1
L_d646: jnz short L_d651
L_d648: mov ax,[zs_position]
L_d64b: mov dx,[zs_position+2]
L_d64f: jmp short L_d658
L_d651: mov ax,[zr_position]
L_d654: mov dx,[zr_position+2]
L_d658: push dx
L_d659: push ax
L_d65a: call zm_update_progress
L_d65d: mov ax,0x113e
L_d660: push ax
L_d661: push word [transfer_window]
L_d665: shl si,1
L_d667: push word [si+0x2da8]
L_d66b: call ui_write_string
L_d66e: pop si
L_d66f: mov_load sp,bp
L_d671: pop bp
L_d672: ret word 0x2

zm_send_cancel:
        mov ax,0x79d6
L_d678: push ax
L_d679: call uart_transmit_string
L_d67c: jmp near uart_clear_receive_buffer

zm_crc32_update:
        push bp
L_d680: mov_load bp,sp
L_d682: mov ax,[bp+0x4]
L_d685: mov dx,[bp+0x6]
L_d688: mov cl,0x8
L_d68a: call native_long_shift_right_value
L_d68d: sub_load dh,dh
L_d68f: mov bl,[bp+0x4]
L_d692: xor bl,[bp+0x8]
L_d695: sub_load bh,bh
L_d697: shl bx,1
L_d699: shl bx,1
L_d69b: xor ax,[bx+0x3bfc]
L_d69f: xor dx,[bx+0x3bfe]
L_d6a3: mov_load sp,bp
L_d6a5: pop bp
L_d6a6: ret word 0x6

zm_send_binary_header:
        push bp
L_d6aa: mov_load bp,sp
L_d6ac: sub sp,0x2
L_d6af: push di
L_d6b0: mov ax,0x2a
L_d6b3: push ax
L_d6b4: call uart_transmit_byte
L_d6b7: mov ax,0x18
L_d6ba: push ax
L_d6bb: call uart_transmit_byte
L_d6be: mov ax,[zm_tx_frame_mode]
L_d6c1: mov [zm_tx_crc32],ax
L_d6c4: or_load ax,ax
L_d6c6: jz short L_d6d3
L_d6c8: push word [bp+0x4]
L_d6cb: push word [bp+0x6]
L_d6ce: call zm_send_binary32_header
L_d6d1: jmp short L_d725
L_d6d3: mov ax,0x41
L_d6d6: push ax
L_d6d7: call uart_transmit_byte
L_d6da: push word [bp+0x6]
L_d6dd: call zm_send_escaped
L_d6e0: push word [bp+0x6]
L_d6e3: sub_load ax,ax
L_d6e5: push ax
L_d6e6: call transfer_crc_update_original
L_d6e9: mov_load di,ax
L_d6eb: mov word [bp-0x2],0x4
L_d6f0: jmp short L_d70d
L_d6f2: mov bx,[bp+0x4]
L_d6f5: mov al,[bx]
L_d6f7: cbw
L_d6f8: push ax
L_d6f9: call zm_send_escaped
L_d6fc: mov bx,[bp+0x4]
L_d6ff: mov al,[bx]
L_d701: sub_load ah,ah
L_d703: push ax
L_d704: push di
L_d705: call transfer_crc_update_original
L_d708: mov_load di,ax
L_d70a: inc word [bp+0x4]
L_d70d: dec word [bp-0x2]
L_d710: jns short L_d6f2
L_d712: push di
L_d713: call transfer_crc_finish_original
L_d716: pop bx
L_d717: mov_load di,ax
L_d719: mov_load al,ah
L_d71b: sub_load ah,ah
L_d71d: push ax
L_d71e: call zm_send_escaped
L_d721: push di
L_d722: call zm_send_escaped
L_d725: pop di
L_d726: mov_load sp,bp
L_d728: pop bp
L_d729: ret word 0x4

zm_send_binary32_header:
        push bp
L_d72d: mov_load bp,sp
L_d72f: sub sp,0x4
L_d732: push di
L_d733: push si
L_d734: mov ax,0x43
L_d737: push ax
L_d738: call uart_transmit_byte
L_d73b: push word [bp+0x4]
L_d73e: call zm_send_escaped
L_d741: push word [bp+0x4]
L_d744: mov ax,0xffff
L_d747: cwd
L_d748: push dx
L_d749: push ax
L_d74a: call zm_crc32_update
L_d74d: mov [bp-0x4],ax
L_d750: mov [bp-0x2],dx
L_d753: mov di,0x4
L_d756: jmp short L_d77c
L_d758: mov bx,[bp+0x6]
L_d75b: mov al,[bx]
L_d75d: sub_load ah,ah
L_d75f: push ax
L_d760: push word [bp-0x2]
L_d763: push word [bp-0x4]
L_d766: call zm_crc32_update
L_d769: mov [bp-0x4],ax
L_d76c: mov [bp-0x2],dx
L_d76f: mov bx,[bp+0x6]
L_d772: mov al,[bx]
L_d774: cbw
L_d775: push ax
L_d776: call zm_send_escaped
L_d779: inc word [bp+0x6]
L_d77c: dec di
L_d77d: jns short L_d758
L_d77f: not word [bp-0x4]
L_d782: not word [bp-0x2]
L_d785: mov si,0x4
L_d788: jmp short L_d79a
L_d78a: push word [bp-0x4]
L_d78d: call zm_send_escaped
L_d790: mov al,0x8
L_d792: push ax
L_d793: lea ax,[bp-0x4]
L_d796: push ax
L_d797: call crt_ulong_shr_assign
L_d79a: dec si
L_d79b: jns short L_d78a
L_d79d: pop si
L_d79e: pop di
L_d79f: mov_load sp,bp
L_d7a1: pop bp
L_d7a2: ret word 0x4

zm_send_hex_header:
        push bp
L_d7a6: mov_load bp,sp
L_d7a8: sub sp,0x2
L_d7ab: push di
L_d7ac: mov ax,0x2a
L_d7af: push ax
L_d7b0: call uart_transmit_byte
L_d7b3: mov ax,0x2a
L_d7b6: push ax
L_d7b7: call uart_transmit_byte
L_d7ba: mov ax,0x18
L_d7bd: push ax
L_d7be: call uart_transmit_byte
L_d7c1: mov ax,0x42
L_d7c4: push ax
L_d7c5: call uart_transmit_byte
L_d7c8: push word [bp+0x6]
L_d7cb: call zm_send_hex_byte
L_d7ce: mov word [zm_tx_crc32],0x0
L_d7d4: push word [bp+0x6]
L_d7d7: sub_load ax,ax
L_d7d9: push ax
L_d7da: call transfer_crc_update_original
L_d7dd: mov_load di,ax
L_d7df: mov word [bp-0x2],0x4
L_d7e4: jmp short L_d801
L_d7e6: mov bx,[bp+0x4]
L_d7e9: mov al,[bx]
L_d7eb: cbw
L_d7ec: push ax
L_d7ed: call zm_send_hex_byte
L_d7f0: mov bx,[bp+0x4]
L_d7f3: mov al,[bx]
L_d7f5: sub_load ah,ah
L_d7f7: push ax
L_d7f8: push di
L_d7f9: call transfer_crc_update_original
L_d7fc: mov_load di,ax
L_d7fe: inc word [bp+0x4]
L_d801: dec word [bp-0x2]
L_d804: jns short L_d7e6
L_d806: push di
L_d807: call transfer_crc_finish_original
L_d80a: pop bx
L_d80b: mov_load di,ax
L_d80d: mov_load al,ah
L_d80f: sub_load ah,ah
L_d811: push ax
L_d812: call zm_send_hex_byte
L_d815: push di
L_d816: call zm_send_hex_byte
L_d819: mov ax,0xd
L_d81c: push ax
L_d81d: call uart_transmit_byte
L_d820: mov ax,0x8a
L_d823: push ax
L_d824: call uart_transmit_byte
L_d827: cmp word [bp+0x6],0x8
L_d82b: jz short L_d83a
L_d82d: cmp word [bp+0x6],0x3
L_d831: jz short L_d83a
L_d833: mov ax,0x11
L_d836: push ax
L_d837: call uart_transmit_byte
L_d83a: pop di
L_d83b: mov_load sp,bp
L_d83d: pop bp
L_d83e: ret word 0x4

zm_send_data:
        push bp
L_d842: mov_load bp,sp
L_d844: sub sp,0x2
L_d847: cmp word [zm_tx_crc32],0x0
L_d84c: jz short L_d85d
L_d84e: push word [bp+0x8]
L_d851: push word [bp+0x6]
L_d854: push word [bp+0x4]
L_d857: call zm_send_data32
L_d85a: jmp near L_d8de
L_d85d: mov word [bp-0x2],0x0
L_d862: jmp short L_d8ad
L_d864: mov bx,[bp+0x8]
L_d867: mov al,[bx]
L_d869: cbw
L_d86a: push ax
L_d86b: call zm_send_escaped
L_d86e: mov bx,[bp+0x8]
L_d871: mov al,[bx]
L_d873: sub_load ah,ah
L_d875: push ax
L_d876: push word [bp-0x2]
L_d879: call transfer_crc_update_original
L_d87c: mov [bp-0x2],ax
L_d87f: mov ax,[bp+0x6]
L_d882: mov cx,0x80
L_d885: cwd
L_d886: idiv cx
L_d888: or_load dx,dx
L_d88a: jnz short L_d8aa
L_d88c: call keyboard_escape_pressed
L_d88f: or_load ax,ax
L_d891: jz short L_d8a7
L_d893: mov ax,0xb
L_d896: push ax
L_d897: call zm_show_status
L_d89a: mov ax,0xffff
L_d89d: push ax
L_d89e: mov ax,0xcd94
L_d8a1: push ax
L_d8a2: call crt_longjmp
L_d8a5: pop bx
L_d8a6: pop bx
L_d8a7: call zm_check_carrier
L_d8aa: inc word [bp+0x8]
L_d8ad: dec word [bp+0x6]
L_d8b0: jns short L_d864
L_d8b2: mov ax,0x18
L_d8b5: push ax
L_d8b6: call uart_transmit_byte
L_d8b9: push word [bp+0x4]
L_d8bc: call uart_transmit_byte
L_d8bf: push word [bp+0x4]
L_d8c2: push word [bp-0x2]
L_d8c5: call transfer_crc_update_original
L_d8c8: push ax
L_d8c9: call transfer_crc_finish_original
L_d8cc: pop bx
L_d8cd: mov [bp-0x2],ax
L_d8d0: mov_load al,ah
L_d8d2: sub_load ah,ah
L_d8d4: push ax
L_d8d5: call zm_send_escaped
L_d8d8: push word [bp-0x2]
L_d8db: call zm_send_escaped
L_d8de: cmp word [bp+0x4],0x6b
L_d8e2: jnz short L_d8eb
L_d8e4: mov ax,0x11
L_d8e7: push ax
L_d8e8: call uart_transmit_byte
L_d8eb: mov_load sp,bp
L_d8ed: pop bp
L_d8ee: ret word 0x6

zm_send_data32:
        push bp
L_d8f2: mov_load bp,sp
L_d8f4: sub sp,0x4
L_d8f7: push si
L_d8f8: mov word [bp-0x4],0xffff
L_d8fd: mov word [bp-0x2],0xffff
L_d902: jmp short L_d95f
L_d904: mov bx,[bp+0x8]
L_d907: mov al,[bx]
L_d909: sub_load ah,ah
L_d90b: mov_load si,ax
L_d90d: test si,0x60
L_d911: jz short L_d91d
L_d913: mov [zm_last_sent],si
L_d917: push si
L_d918: call uart_transmit_byte
L_d91b: jmp short L_d921
L_d91d: push si
L_d91e: call zm_send_escaped
L_d921: push si
L_d922: push word [bp-0x2]
L_d925: push word [bp-0x4]
L_d928: call zm_crc32_update
L_d92b: mov [bp-0x4],ax
L_d92e: mov [bp-0x2],dx
L_d931: mov ax,[bp+0x6]
L_d934: mov cx,0x80
L_d937: cwd
L_d938: idiv cx
L_d93a: or_load dx,dx
L_d93c: jnz short L_d95c
L_d93e: call keyboard_escape_pressed
L_d941: or_load ax,ax
L_d943: jz short L_d959
L_d945: mov ax,0xb
L_d948: push ax
L_d949: call zm_show_status
L_d94c: mov ax,0xffff
L_d94f: push ax
L_d950: mov ax,0xcd94
L_d953: push ax
L_d954: call crt_longjmp
L_d957: pop bx
L_d958: pop bx
L_d959: call zm_check_carrier
L_d95c: inc word [bp+0x8]
L_d95f: dec word [bp+0x6]
L_d962: jns short L_d904
L_d964: mov ax,0x18
L_d967: push ax
L_d968: call uart_transmit_byte
L_d96b: push word [bp+0x4]
L_d96e: call uart_transmit_byte
L_d971: push word [bp+0x4]
L_d974: push word [bp-0x2]
L_d977: push word [bp-0x4]
L_d97a: call zm_crc32_update
L_d97d: not ax
L_d97f: not dx
L_d981: mov [bp-0x4],ax
L_d984: mov [bp-0x2],dx
L_d987: mov si,0x4
L_d98a: jmp short L_d99c
L_d98c: push word [bp-0x4]
L_d98f: call zm_send_escaped
L_d992: mov al,0x8
L_d994: push ax
L_d995: lea ax,[bp-0x4]
L_d998: push ax
L_d999: call crt_ulong_shr_assign
L_d99c: dec si
L_d99d: jns short L_d98c
L_d99f: pop si
L_d9a0: mov_load sp,bp
L_d9a2: pop bp
L_d9a3: ret word 0x6

zm_recv_data:
        push bp
L_d9a7: mov_load bp,sp
L_d9a9: sub sp,0x8
L_d9ac: push di
L_d9ad: push si
L_d9ae: cmp word [zm_rx_frame_type],0x43
L_d9b3: jnz short L_d9c1
L_d9b5: push word [bp+0x6]
L_d9b8: push word [bp+0x4]
L_d9bb: call zm_recv_data32
L_d9be: jmp near L_da90
L_d9c1: mov word [zr_payload_count],0x0
L_d9c7: mov word [bp-0x4],0x0
L_d9cc: mov si,[bp+0x6]
L_d9cf: mov ax,[bp+0x4]
L_d9d2: add_load ax,si
L_d9d4: mov [bp-0x8],ax
L_d9d7: cmp [bp-0x8],si
L_d9da: jnc short L_d9df
L_d9dc: jmp near L_da82
L_d9df: call zm_get_escaped
L_d9e2: mov_load di,ax
L_d9e4: test di,0xff00
L_d9e8: jnz short L_d9fa
L_d9ea: inc si
L_d9eb: mov [si-0x1],al
L_d9ee: push di
L_d9ef: push word [bp-0x4]
L_d9f2: call transfer_crc_update_original
L_d9f5: mov [bp-0x4],ax
L_d9f8: jmp short L_d9d7
L_d9fa: mov [bp+0x6],si
L_d9fd: mov_load si,di
L_d9ff: mov di,[bp-0x4]
L_da02: inc ax
L_da03: inc ax
L_da04: jz short L_da56
L_da06: sub ax,0x11a
L_da09: jz short L_da65
L_da0b: sub ax,strict word 0x50
L_da0e: jl short L_da15
L_da10: sub ax,strict word 0x3
L_da13: jng short L_da1e
L_da15: inc word [transfer_error_count]
L_da19: mov ax,0x6
L_da1c: jmp short L_da5d
L_da1e: mov [bp-0x6],si
L_da21: mov_load ax,si
L_da23: sub_load ah,ah
L_da25: push ax
L_da26: push di
L_da27: call transfer_crc_update_original
L_da2a: mov_load di,ax
L_da2c: call zm_get_escaped
L_da2f: mov_load si,ax
L_da31: test si,0xff00
L_da35: jnz short L_da02
L_da37: push si
L_da38: push di
L_da39: call transfer_crc_update_original
L_da3c: mov_load di,ax
L_da3e: call zm_get_escaped
L_da41: mov_load si,ax
L_da43: test si,0xff00
L_da47: jnz short L_da02
L_da49: push si
L_da4a: push di
L_da4b: call transfer_crc_update_original
L_da4e: mov_load di,ax
L_da50: or_load di,di
L_da52: jz short L_da71
L_da54: jmp short L_da82
L_da56: inc word [transfer_error_count]
L_da5a: mov ax,0x1
L_da5d: push ax
L_da5e: call zm_show_status
L_da61: mov_load ax,si
L_da63: jmp short L_da90
L_da65: mov ax,0x15
L_da68: push ax
L_da69: call zm_show_status
L_da6c: mov ax,0x10
L_da6f: jmp short L_da90
L_da71: mov ax,[bp+0x4]
L_da74: sub ax,[bp-0x8]
L_da77: add ax,[bp+0x6]
L_da7a: mov [zr_payload_count],ax
L_da7d: mov ax,[bp-0x6]
L_da80: jmp short L_da90
L_da82: inc word [transfer_error_count]
L_da86: mov ax,0x6
L_da89: push ax
L_da8a: call zm_show_status
L_da8d: mov ax,0xffff
L_da90: pop si
L_da91: pop di
L_da92: mov_load sp,bp
L_da94: pop bp
L_da95: ret word 0x4

zm_recv_data32:
        push bp
L_da99: mov_load bp,sp
L_da9b: sub sp,0x8
L_da9e: push di
L_da9f: push si
L_daa0: mov di,[bp+0x6]
L_daa3: mov word [bp-0x4],0xffff
L_daa8: mov word [bp-0x2],0xffff
L_daad: mov word [zr_payload_count],0x0
L_dab3: mov ax,[bp+0x4]
L_dab6: add_load ax,di
L_dab8: mov [bp-0x8],ax
L_dabb: cmp [bp-0x8],di
L_dabe: jnc short L_dac3
L_dac0: jmp near L_dbc9
L_dac3: call zm_get_escaped
L_dac6: mov_load si,ax
L_dac8: test si,0xff00
L_dacc: jnz short L_dae4
L_dace: inc di
L_dacf: mov [di-0x1],al
L_dad2: push si
L_dad3: push word [bp-0x2]
L_dad6: push word [bp-0x4]
L_dad9: call zm_crc32_update
L_dadc: mov [bp-0x4],ax
L_dadf: mov [bp-0x2],dx
L_dae2: jmp short L_dabb
L_dae4: mov [bp+0x6],di
L_dae7: inc ax
L_dae8: inc ax
L_dae9: jnz short L_daee
L_daeb: jmp near L_db9d
L_daee: sub ax,0x11a
L_daf1: jnz short L_daf6
L_daf3: jmp near L_dbac
L_daf6: sub ax,strict word 0x50
L_daf9: jl short L_db00
L_dafb: sub ax,strict word 0x3
L_dafe: jng short L_db0a
L_db00: inc word [transfer_error_count]
L_db04: mov ax,0x6
L_db07: jmp near L_dba4
L_db0a: mov [bp-0x6],si
L_db0d: and si,0xff
L_db11: push si
L_db12: push word [bp-0x2]
L_db15: push word [bp-0x4]
L_db18: call zm_crc32_update
L_db1b: mov [bp-0x4],ax
L_db1e: mov [bp-0x2],dx
L_db21: call zm_get_escaped
L_db24: mov_load si,ax
L_db26: test si,0xff00
L_db2a: jnz short L_db7d
L_db2c: push si
L_db2d: push word [bp-0x2]
L_db30: push word [bp-0x4]
L_db33: call zm_crc32_update
L_db36: mov [bp-0x4],ax
L_db39: mov [bp-0x2],dx
L_db3c: call zm_get_escaped
L_db3f: mov_load si,ax
L_db41: test si,0xff00
L_db45: jnz short L_db7d
L_db47: push si
L_db48: push word [bp-0x2]
L_db4b: push word [bp-0x4]
L_db4e: call zm_crc32_update
L_db51: mov [bp-0x4],ax
L_db54: mov [bp-0x2],dx
L_db57: call zm_get_escaped
L_db5a: mov_load si,ax
L_db5c: test si,0xff00
L_db60: jnz short L_db7d
L_db62: push si
L_db63: push word [bp-0x2]
L_db66: push word [bp-0x4]
L_db69: call zm_crc32_update
L_db6c: mov [bp-0x4],ax
L_db6f: mov [bp-0x2],dx
L_db72: call zm_get_escaped
L_db75: mov_load si,ax
L_db77: test si,0xff00
L_db7b: jz short L_db80
L_db7d: jmp near L_dae7
L_db80: push si
L_db81: push word [bp-0x2]
L_db84: push word [bp-0x4]
L_db87: call zm_crc32_update
L_db8a: mov [bp-0x4],ax
L_db8d: mov [bp-0x2],dx
L_db90: cmp ax,0x20e3
L_db93: jnz short L_dbc9
L_db95: cmp dx,0xdebb
L_db99: jz short L_dbb8
L_db9b: jmp short L_dbc9
L_db9d: inc word [transfer_error_count]
L_dba1: mov ax,0x1
L_dba4: push ax
L_dba5: call zm_show_status
L_dba8: mov_load ax,si
L_dbaa: jmp short L_dbd7
L_dbac: mov ax,0x15
L_dbaf: push ax
L_dbb0: call zm_show_status
L_dbb3: mov ax,0x10
L_dbb6: jmp short L_dbd7
L_dbb8: mov ax,[bp+0x4]
L_dbbb: sub ax,[bp-0x8]
L_dbbe: add ax,[bp+0x6]
L_dbc1: mov [zr_payload_count],ax
L_dbc4: mov ax,[bp-0x6]
L_dbc7: jmp short L_dbd7
L_dbc9: inc word [transfer_error_count]
L_dbcd: mov ax,0x6
L_dbd0: push ax
L_dbd1: call zm_show_status
L_dbd4: mov ax,0xffff
L_dbd7: pop si
L_dbd8: pop di
L_dbd9: mov_load sp,bp
L_dbdb: pop bp
L_dbdc: ret word 0x4

zm_get_header:
        push bp
L_dbe0: mov_load bp,sp
L_dbe2: sub sp,0x6
L_dbe5: push di
L_dbe6: push si
L_dbe7: mov bx,[config_baud_index]
L_dbeb: shl bx,1
L_dbed: shl bx,1
L_dbef: mov ax,[bx+0x3270]
L_dbf3: mov dx,[bx+0x3272]
L_dbf7: add ax,0x578
L_dbfa: adc dx,0x0
L_dbfd: mov [bp-0x4],ax
L_dc00: mov [bp-0x2],dx
L_dc03: sub_load ax,ax
L_dc05: mov [zm_rx_header_type],ax
L_dc08: mov [zm_rx_frame_type],ax
L_dc0b: mov di,0x5
L_dc0e: push word [zm_rx_timeout]
L_dc12: call zm_read_byte
L_dc15: mov_load si,ax
L_dc17: sub ax,strict word 0xfffd
L_dc1a: jl short L_dc31
L_dc1c: dec ax
L_dc1d: jg short L_dc22
L_dc1f: jmp near L_dcc1
L_dc22: sub ax,strict word 0x1a
L_dc25: jz short L_dc8d
L_dc27: sub ax,strict word 0x12
L_dc2a: jz short L_dc52
L_dc2c: sub ax,0x80
L_dc2f: jz short L_dc52
L_dc31: sub word [bp-0x4],0x1
L_dc35: sbb word [bp-0x2],0x0
L_dc39: mov ax,[bp-0x2]
L_dc3c: or ax,[bp-0x4]
L_dc3f: jnz short L_dc0b
L_dc41: inc word [transfer_error_count]
L_dc45: mov ax,0x6
L_dc48: push ax
L_dc49: call zm_show_status
L_dc4c: mov ax,0xffff
L_dc4f: jmp near L_dd75
L_dc52: mov di,0x5
L_dc55: call zm_get_header_byte
L_dc58: mov_load si,ax
L_dc5a: sub ax,strict word 0xfffd
L_dc5d: jl short L_dc31
L_dc5f: dec ax
L_dc60: jng short L_dcc1
L_dc62: sub ax,strict word 0x1a
L_dc65: jz short L_dc6e
L_dc67: sub ax,strict word 0x12
L_dc6a: jz short L_dc55
L_dc6c: jmp short L_dc31
L_dc6e: call zm_get_header_byte
L_dc71: mov_load si,ax
L_dc73: sub ax,strict word 0xfffd
L_dc76: jl short L_dc31
L_dc78: dec ax
L_dc79: jng short L_dcc1
L_dc7b: sub ax,strict word 0x1a
L_dc7e: jz short L_dc8d
L_dc80: sub ax,strict word 0x29
L_dc83: jz short L_dcce
L_dc85: dec ax
L_dc86: jz short L_dce2
L_dc88: dec ax
L_dc89: jz short L_dcf6
L_dc8b: jmp short L_dc31
L_dc8d: dec di
L_dc8e: or_load di,di
L_dc90: jng short L_dcbe
L_dc92: mov ax,0x1
L_dc95: push ax
L_dc96: call zm_read_byte
L_dc99: mov_load si,ax
L_dc9b: sub ax,strict word 0xfffd
L_dc9e: jz short L_dcc1
L_dca0: dec ax
L_dca1: jnz short L_dca6
L_dca3: jmp near L_dc0e
L_dca6: sub ax,strict word 0x1a
L_dca9: jz short L_dcb6
L_dcab: sub ax,strict word 0x53
L_dcae: jnz short L_dcb3
L_dcb0: jmp near L_dd6a
L_dcb3: jmp near L_dc31
L_dcb6: dec di
L_dcb7: or_load di,di
L_dcb9: jng short L_dcbe
L_dcbb: jmp near L_dc0e
L_dcbe: mov si,0x10
L_dcc1: mov_load ax,si
L_dcc3: sub ax,0x118
L_dcc6: jnz short L_dccb
L_dcc8: jmp near L_dd70
L_dccb: jmp near L_dd73
L_dcce: mov word [zm_rx_frame_type],0x41
L_dcd4: mov word [zm_rx_crc32],0x0
L_dcda: push word [bp+0x4]
L_dcdd: call zm_recv_binary_header
L_dce0: jmp short L_dd05
L_dce2: mov word [zm_rx_frame_type],0x42
L_dce8: mov word [zm_rx_crc32],0x0
L_dcee: push word [bp+0x4]
L_dcf1: call zm_recv_hex_header
L_dcf4: jmp short L_dd05
L_dcf6: mov ax,0x43
L_dcf9: mov [zm_rx_frame_type],ax
L_dcfc: mov [zm_rx_crc32],ax
L_dcff: push word [bp+0x4]
L_dd02: call zm_recv_binary32_header
L_dd05: mov_load si,ax
L_dd07: mov bx,[bp+0x4]
L_dd0a: mov al,[bx+0x3]
L_dd0d: sub_load ah,ah
L_dd0f: mov [zm_rx_header_position],ax
L_dd12: mov word [zm_rx_header_position+2],0x0
L_dd18: mov dx,[zm_rx_header_position+2]
L_dd1c: mov cl,0x8
L_dd1e: call crt_lshl_core
L_dd21: mov bx,[bp+0x4]
L_dd24: mov cl,[bx+0x2]
L_dd27: sub_load ch,ch
L_dd29: sub_load di,di
L_dd2b: add_load ax,cx
L_dd2d: adc_load dx,di
L_dd2f: mov [zm_rx_header_position],ax
L_dd32: mov [zm_rx_header_position+2],dx
L_dd36: mov cl,0x8
L_dd38: call crt_lshl_core
L_dd3b: mov bx,[bp+0x4]
L_dd3e: mov cl,[bx+0x1]
L_dd41: sub_load ch,ch
L_dd43: add_load ax,cx
L_dd45: adc_load dx,di
L_dd47: mov [zm_rx_header_position],ax
L_dd4a: mov [zm_rx_header_position+2],dx
L_dd4e: mov cl,0x8
L_dd50: call crt_lshl_core
L_dd53: mov bx,[bp+0x4]
L_dd56: mov cl,[bx]
L_dd58: sub_load ch,ch
L_dd5a: sub_load bx,bx
L_dd5c: add_load ax,cx
L_dd5e: adc_load dx,bx
L_dd60: mov [zm_rx_header_position],ax
L_dd63: mov [zm_rx_header_position+2],dx
L_dd67: jmp near L_dcc1
L_dd6a: mov si,0xffff
L_dd6d: jmp near L_dcc1
L_dd70: mov si,0x10
L_dd73: mov_load ax,si
L_dd75: pop si
L_dd76: pop di
L_dd77: mov_load sp,bp
L_dd79: pop bp
L_dd7a: ret word 0x2

zm_recv_binary_header:
        push bp
L_dd7e: mov_load bp,sp
L_dd80: sub sp,0x2
L_dd83: push di
L_dd84: push si
L_dd85: call zm_get_escaped
L_dd88: mov_load si,ax
L_dd8a: test si,0xff00
L_dd8e: jz short L_dd94
L_dd90: mov_load ax,si
L_dd92: jmp short L_de0a
L_dd94: mov [zm_rx_header_type],si
L_dd98: push si
L_dd99: sub_load ax,ax
L_dd9b: push ax
L_dd9c: call transfer_crc_update_original
L_dd9f: mov_load di,ax
L_dda1: mov word [bp-0x2],0x4
L_dda6: jmp short L_ddc4
L_dda8: call zm_get_escaped
L_ddab: mov_load si,ax
L_ddad: test si,0xff00
L_ddb1: jnz short L_dd90
L_ddb3: push si
L_ddb4: push di
L_ddb5: call transfer_crc_update_original
L_ddb8: mov_load di,ax
L_ddba: mov_load ax,si
L_ddbc: mov bx,[bp+0x4]
L_ddbf: inc word [bp+0x4]
L_ddc2: mov [bx],al
L_ddc4: dec word [bp-0x2]
L_ddc7: jns short L_dda8
L_ddc9: call zm_get_escaped
L_ddcc: mov_load si,ax
L_ddce: test si,0xff00
L_ddd2: jnz short L_dd90
L_ddd4: push si
L_ddd5: push di
L_ddd6: call transfer_crc_update_original
L_ddd9: mov_load di,ax
L_dddb: call zm_get_escaped
L_ddde: mov_load si,ax
L_dde0: test si,0xff00
L_dde4: jnz short L_dd90
L_dde6: push si
L_dde7: push di
L_dde8: call transfer_crc_update_original
L_ddeb: mov_load di,ax
L_dded: or_load di,di
L_ddef: jz short L_de01
L_ddf1: inc word [transfer_error_count]
L_ddf5: mov ax,0x6
L_ddf8: push ax
L_ddf9: call zm_show_status
L_ddfc: mov ax,0xffff
L_ddff: jmp short L_de0a
L_de01: mov word [zm_header_seen],0x1
L_de07: mov ax,[zm_rx_header_type]
L_de0a: pop si
L_de0b: pop di
L_de0c: mov_load sp,bp
L_de0e: pop bp
L_de0f: ret word 0x2

zm_recv_binary32_header:
        push bp
L_de13: mov_load bp,sp
L_de15: sub sp,0x6
L_de18: push di
L_de19: push si
L_de1a: call zm_get_escaped
L_de1d: mov_load si,ax
L_de1f: test si,0xff00
L_de23: jz short L_de2a
L_de25: mov_load ax,si
L_de27: jmp near L_deb9
L_de2a: mov [zm_rx_header_type],si
L_de2e: push si
L_de2f: mov ax,0xffff
L_de32: cwd
L_de33: push dx
L_de34: push ax
L_de35: call zm_crc32_update
L_de38: mov [bp-0x4],ax
L_de3b: mov [bp-0x2],dx
L_de3e: mov word [bp-0x6],0x4
L_de43: jmp short L_de6a
L_de45: call zm_get_escaped
L_de48: mov_load si,ax
L_de4a: test si,0xff00
L_de4e: jnz short L_de25
L_de50: push si
L_de51: push word [bp-0x2]
L_de54: push word [bp-0x4]
L_de57: call zm_crc32_update
L_de5a: mov [bp-0x4],ax
L_de5d: mov [bp-0x2],dx
L_de60: mov_load ax,si
L_de62: mov bx,[bp+0x4]
L_de65: inc word [bp+0x4]
L_de68: mov [bx],al
L_de6a: dec word [bp-0x6]
L_de6d: jns short L_de45
L_de6f: mov di,0x4
L_de72: jmp short L_de8f
L_de74: call zm_get_escaped
L_de77: mov_load si,ax
L_de79: test si,0xff00
L_de7d: jnz short L_de25
L_de7f: push si
L_de80: push word [bp-0x2]
L_de83: push word [bp-0x4]
L_de86: call zm_crc32_update
L_de89: mov [bp-0x4],ax
L_de8c: mov [bp-0x2],dx
L_de8f: dec di
L_de90: jns short L_de74
L_de92: cmp word [bp-0x4],0x20e3
L_de97: jnz short L_dea0
L_de99: cmp word [bp-0x2],0xdebb
L_de9e: jz short L_deb0
L_dea0: inc word [transfer_error_count]
L_dea4: mov ax,0x6
L_dea7: push ax
L_dea8: call zm_show_status
L_deab: mov ax,0xffff
L_deae: jmp short L_deb9
L_deb0: mov word [zm_header_seen],0x1
L_deb6: mov ax,[zm_rx_header_type]
L_deb9: pop si
L_deba: pop di
L_debb: mov_load sp,bp
L_debd: pop bp
L_debe: ret word 0x2

zm_recv_hex_header:
        push bp
L_dec2: mov_load bp,sp
L_dec4: sub sp,0x2
L_dec7: push di
L_dec8: push si
L_dec9: call zm_get_hex_byte
L_decc: mov_load si,ax
L_dece: or_load si,si
L_ded0: jnl short L_ded7
L_ded2: mov_load ax,si
L_ded4: jmp near L_df5f
L_ded7: mov [zm_rx_header_type],si
L_dedb: push si
L_dedc: sub_load ax,ax
L_dede: push ax
L_dedf: call transfer_crc_update_original
L_dee2: mov_load di,ax
L_dee4: mov word [bp-0x2],0x4
L_dee9: jmp short L_df05
L_deeb: call zm_get_hex_byte
L_deee: mov_load si,ax
L_def0: or_load si,si
L_def2: jl short L_ded2
L_def4: push si
L_def5: push di
L_def6: call transfer_crc_update_original
L_def9: mov_load di,ax
L_defb: mov_load ax,si
L_defd: mov bx,[bp+0x4]
L_df00: inc word [bp+0x4]
L_df03: mov [bx],al
L_df05: dec word [bp-0x2]
L_df08: jns short L_deeb
L_df0a: call zm_get_hex_byte
L_df0d: mov_load si,ax
L_df0f: or_load si,si
L_df11: jl short L_ded2
L_df13: push si
L_df14: push di
L_df15: call transfer_crc_update_original
L_df18: mov_load di,ax
L_df1a: call zm_get_hex_byte
L_df1d: mov_load si,ax
L_df1f: or_load si,si
L_df21: jl short L_ded2
L_df23: push si
L_df24: push di
L_df25: call transfer_crc_update_original
L_df28: mov_load di,ax
L_df2a: or_load di,di
L_df2c: jz short L_df3e
L_df2e: inc word [transfer_error_count]
L_df32: mov ax,0x6
L_df35: push ax
L_df36: call zm_show_status
L_df39: mov ax,0xffff
L_df3c: jmp short L_df5f
L_df3e: mov ax,0x1
L_df41: push ax
L_df42: call zm_read_byte
L_df45: sub ax,strict word 0xd
L_df48: jz short L_df4f
L_df4a: sub ax,0x80
L_df4d: jnz short L_df56
L_df4f: mov ax,0x1
L_df52: push ax
L_df53: call zm_read_byte
L_df56: mov word [zm_header_seen],0x1
L_df5c: mov ax,[zm_rx_header_type]
L_df5f: pop si
L_df60: pop di
L_df61: mov_load sp,bp
L_df63: pop bp
L_df64: ret word 0x2

zm_send_hex_byte:
        push bp
L_df68: mov_load bp,sp
L_df6a: mov cl,0x4
L_df6c: mov bl,[bp+0x4]
L_df6f: and bx,0xf0
L_df73: sar bx,cl
L_df75: mov al,[bx+0x79ec]
L_df79: cbw
L_df7a: push ax
L_df7b: call uart_transmit_byte
L_df7e: mov bl,[bp+0x4]
L_df81: and bx,0xf
L_df84: mov al,[bx+0x79ec]
L_df88: cbw
L_df89: push ax
L_df8a: call uart_transmit_byte
L_df8d: mov_load sp,bp
L_df8f: pop bp
L_df90: ret word 0x2

zm_send_escaped:
        push bp
L_df94: mov_load bp,sp
L_df96: push si
L_df97: mov si,[bp+0x4]
L_df9a: test si,0x60
L_df9e: jnz short L_e007
L_dfa0: and si,0xff
L_dfa4: mov_load ax,si
L_dfa6: sub ax,strict word 0xd
L_dfa9: jz short L_dfdc
L_dfab: sub ax,strict word 0x3
L_dfae: jl short L_dfcd
L_dfb0: dec ax
L_dfb1: jng short L_dffd
L_dfb3: dec ax
L_dfb4: dec ax
L_dfb5: jz short L_dffd
L_dfb7: sub ax,strict word 0x5
L_dfba: jz short L_dfec
L_dfbc: sub ax,strict word 0x75
L_dfbf: jz short L_dfdc
L_dfc1: sub ax,strict word 0x3
L_dfc4: jl short L_dfcd
L_dfc6: dec ax
L_dfc7: jng short L_dffd
L_dfc9: dec ax
L_dfca: dec ax
L_dfcb: jz short L_dffd
L_dfcd: cmp word [zm_escape_controls],0x0
L_dfd2: jz short L_e007
L_dfd4: test si,0x60
L_dfd8: jnz short L_e007
L_dfda: jmp short L_dffd
L_dfdc: cmp word [zm_escape_controls],0x0
L_dfe1: jnz short L_dffd
L_dfe3: mov al,[zm_last_sent]
L_dfe6: and al,0x7f
L_dfe8: cmp al,0x40
L_dfea: jmp short L_dfd8
L_dfec: mov ax,0x18
L_dfef: push ax
L_dff0: call uart_transmit_byte
L_dff3: mov_load ax,si
L_dff5: xor al,0x40
L_dff7: mov [zm_last_sent],ax
L_dffa: push ax
L_dffb: jmp short L_e00c
L_dffd: mov ax,0x18
L_e000: push ax
L_e001: call uart_transmit_byte
L_e004: xor si,0x40
L_e007: mov [zm_last_sent],si
L_e00b: push si
L_e00c: call uart_transmit_byte
L_e00f: pop si
L_e010: mov_load sp,bp
L_e012: pop bp
L_e013: ret word 0x2

zm_get_hex_byte:
        call zm_get_hex_byte_body
L_e019: ret

zm_get_hex_byte_body:
        push di
L_e01b: push si
L_e01c: call zm_get_header_byte
L_e01f: mov_load si,ax
L_e021: or_load si,si
L_e023: jl short L_e05e
L_e025: lea di,[si-0x30]
L_e028: cmp di,0x9
L_e02b: jng short L_e030
L_e02d: sub di,0x27
L_e030: test di,0xfff0
L_e034: jz short L_e03c
L_e036: mov ax,0xffff
L_e039: pop si
L_e03a: pop di
L_e03b: ret
L_e03c: call zm_get_header_byte
L_e03f: mov_load si,ax
L_e041: or_load si,si
L_e043: jl short L_e05e
L_e045: sub si,0x30
L_e048: cmp si,0x9
L_e04b: jng short L_e050
L_e04d: sub si,0x27
L_e050: test si,0xfff0
L_e054: jnz short L_e036
L_e056: mov_load ax,di
L_e058: mov cl,0x4
L_e05a: shl ax,cl
L_e05c: add_load ax,si
L_e05e: pop si
L_e05f: pop di
L_e060: ret

zm_get_escaped:
        push si
L_e062: push word [zm_rx_timeout]
L_e066: call zm_read_byte
L_e069: mov_load si,ax
L_e06b: test si,0x60
L_e06f: jnz short L_e095
L_e071: sub ax,strict word 0x11
L_e074: jz short L_e062
L_e076: dec ax
L_e077: dec ax
L_e078: jz short L_e062
L_e07a: sub ax,strict word 0x5
L_e07d: jz short L_e09a
L_e07f: sub ax,strict word 0x79
L_e082: jz short L_e062
L_e084: dec ax
L_e085: dec ax
L_e086: jz short L_e062
L_e088: cmp word [zm_escape_controls],0x0
L_e08d: jz short L_e095
L_e08f: test si,0x60
L_e093: jz short L_e062
L_e095: mov_load ax,si
L_e097: jmp near L_e138
L_e09a: push word [zm_rx_timeout]
L_e09e: call zm_read_byte
L_e0a1: mov_load si,ax
L_e0a3: or_load si,si
L_e0a5: jl short L_e095
L_e0a7: cmp si,0x18
L_e0aa: jnz short L_e0b9
L_e0ac: push word [zm_rx_timeout]
L_e0b0: call zm_read_byte
L_e0b3: mov_load si,ax
L_e0b5: or_load si,si
L_e0b7: jl short L_e095
L_e0b9: cmp si,0x18
L_e0bc: jnz short L_e0cb
L_e0be: push word [zm_rx_timeout]
L_e0c2: call zm_read_byte
L_e0c5: mov_load si,ax
L_e0c7: or_load si,si
L_e0c9: jl short L_e095
L_e0cb: cmp si,0x18
L_e0ce: jnz short L_e0dd
L_e0d0: push word [zm_rx_timeout]
L_e0d4: call zm_read_byte
L_e0d7: mov_load si,ax
L_e0d9: or_load si,si
L_e0db: jl short L_e095
L_e0dd: sub ax,strict word 0x11
L_e0e0: jz short L_e09a
L_e0e2: dec ax
L_e0e3: dec ax
L_e0e4: jz short L_e09a
L_e0e6: sub ax,strict word 0x5
L_e0e9: jz short L_e124
L_e0eb: sub ax,strict word 0x50
L_e0ee: jl short L_e104
L_e0f0: sub ax,strict word 0x3
L_e0f3: jng short L_e129
L_e0f5: dec ax
L_e0f6: jz short L_e130
L_e0f8: dec ax
L_e0f9: jz short L_e135
L_e0fb: sub ax,strict word 0x24
L_e0fe: jz short L_e09a
L_e100: dec ax
L_e101: dec ax
L_e102: jz short L_e09a
L_e104: cmp word [zm_escape_controls],0x0
L_e109: jz short L_e111
L_e10b: test si,0x60
L_e10f: jz short L_e09a
L_e111: mov_load ax,si
L_e113: and al,0x60
L_e115: cmp al,0x40
L_e117: jnz short L_e11f
L_e119: mov_load ax,si
L_e11b: xor al,0x40
L_e11d: pop si
L_e11e: ret
L_e11f: mov ax,0xffff
L_e122: pop si
L_e123: ret
L_e124: mov ax,0x118
L_e127: pop si
L_e128: ret
L_e129: mov_load ax,si
L_e12b: or ah,0x1
L_e12e: pop si
L_e12f: ret
L_e130: mov ax,0x7f
L_e133: pop si
L_e134: ret
L_e135: mov ax,0xff
L_e138: pop si
L_e139: ret

zm_get_header_byte:
        push si
L_e13b: push word [zm_rx_timeout]
L_e13f: call zm_read_byte
L_e142: mov_load si,ax
L_e144: or_load si,si
L_e146: jl short L_e171
L_e148: and si,0x7f
L_e14b: mov_load ax,si
L_e14d: cmp ax,strict word 0x18
L_e150: jz short L_e171
L_e152: ja short L_e164
L_e154: sub al,0xa
L_e156: jz short L_e171
L_e158: sub al,0x3
L_e15a: jz short L_e171
L_e15c: sub al,0x4
L_e15e: jz short L_e13b
L_e160: sub al,0x2
L_e162: jz short L_e13b
L_e164: cmp word [zm_escape_controls],0x0
L_e169: jz short L_e171
L_e16b: test si,0x60
L_e16f: jz short L_e13b
L_e171: mov_load ax,si
L_e173: pop si
L_e174: ret

zm_store_position:
        push bp
L_e176: mov_load bp,sp
L_e178: mov al,[bp+0x4]
L_e17b: mov [zm_tx_header],al
L_e17e: mov ax,[bp+0x4]
L_e181: mov dx,[bp+0x6]
L_e184: mov cl,0x8
L_e186: call native_long_shift_right_value
L_e189: mov [zm_tx_header+1],al
L_e18c: mov al,[bp+0x6]
L_e18f: mov [zm_tx_header+2],al
L_e192: mov al,[bp+0x7]
L_e195: mov [zm_tx_header+3],al
L_e198: mov_load sp,bp
L_e19a: pop bp
L_e19b: ret word 0x4

zm_header_position:
        push bp
L_e19f: mov_load bp,sp
L_e1a1: mov bx,[bp+0x4]
L_e1a4: mov al,[bx+0x1]
L_e1a7: sub_load ah,ah
L_e1a9: mov cl,[bx+0x3]
L_e1ac: sub_load ch,ch
L_e1ae: mov_load dx,cx
L_e1b0: mov cl,0x8
L_e1b2: call crt_lshl_core
L_e1b5: mov bx,[bp+0x4]
L_e1b8: mov cl,[bx+0x2]
L_e1bb: sub_load ch,ch
L_e1bd: or_load dx,cx
L_e1bf: mov_load cx,ax
L_e1c1: mov al,[bx]
L_e1c3: sub_load ah,ah
L_e1c5: or_load ax,cx
L_e1c7: mov_load sp,bp
L_e1c9: pop bp
L_e1ca: ret word 0x2

zm_read_byte:
        push bp
L_e1ce: mov_load bp,sp
L_e1d0: push si
L_e1d1: mov ax,[bp+0x4]
L_e1d4: shl ax,1
L_e1d6: push ax
L_e1d7: call zm_timed_receive
L_e1da: pop bx
L_e1db: mov_load si,ax
L_e1dd: or_load si,si
L_e1df: jl short L_e1e5
L_e1e1: sub_load ah,ah
L_e1e3: jmp short L_e21c
L_e1e5: cmp si,0xffffffffffffffff
L_e1e8: jnz short L_e1ef
L_e1ea: mov ax,0xfffe
L_e1ed: jmp short L_e21c
L_e1ef: cmp si,0xfffffffffffffffd
L_e1f2: jnz short L_e208
L_e1f4: mov ax,0xf
L_e1f7: push ax
L_e1f8: call zm_show_status
L_e1fb: mov ax,0xffff
L_e1fe: push ax
L_e1ff: mov ax,0xcd94
L_e202: push ax
L_e203: call crt_longjmp
L_e206: pop bx
L_e207: pop bx
L_e208: mov ax,0xb
L_e20b: push ax
L_e20c: call zm_show_status
L_e20f: mov ax,0xffff
L_e212: push ax
L_e213: mov ax,0xcd94
L_e216: push ax
L_e217: call crt_longjmp
L_e21a: pop bx
L_e21b: pop bx
L_e21c: pop si
L_e21d: mov_load sp,bp
L_e21f: pop bp
L_e220: ret word 0x2

zm_clear_file_status:
        sub_load ax,ax
L_e225: push ax
L_e226: mov ax,0x73e
L_e229: push ax
L_e22a: mov ax,0x124b
L_e22d: push ax
L_e22e: push word [0x1f74]
L_e232: call erase_scroll_up
L_e235: mov ax,0x123e
L_e238: push ax
L_e239: push word [transfer_window]
L_e23d: mov ax,0x2dd6
L_e240: push ax
L_e241: call ui_write_string
L_e244: ret

zm_start_timer:
        call bios_read_tick_count
L_e248: mov [transfer_start_time],ax
L_e24b: mov [transfer_start_time+2],dx
L_e24f: mov bx,[config_baud_index]
L_e253: shl bx,1
L_e255: shl bx,1
L_e257: cmp word [bx+0x3272],0x0
L_e25c: jg short L_e289
L_e25e: jl short L_e268
L_e260: cmp word [bx+0x3270],0x12c0
L_e266: jnc short L_e289
L_e268: mov ax,0xfb50
L_e26b: cwd
L_e26c: push dx
L_e26d: push ax
L_e26e: mov bx,[config_baud_index]
L_e272: shl bx,1
L_e274: shl bx,1
L_e276: push word [bx+0x3272]
L_e27a: push word [bx+0x3270]
L_e27e: call native_long_divide_value
L_e281: add [transfer_start_time],ax
L_e285: adc [transfer_start_time+2],dx
L_e289: ret

zm_check_carrier:
        cmp word [carrier_monitor_enabled],0x0
L_e28f: jz short L_e2ac
L_e291: call uart_carrier_detect
L_e294: or_load ax,ax
L_e296: jnz short L_e2ac
L_e298: mov ax,0xf
L_e29b: push ax
L_e29c: call zm_show_status
L_e29f: mov ax,0xffff
L_e2a2: push ax
L_e2a3: mov ax,0xcd94
L_e2a6: push ax
L_e2a7: call crt_longjmp
L_e2aa: pop bx
L_e2ab: pop bx
L_e2ac: ret
; bytes REA does not decode as code
L_e2ad: db 0x00

zm_timed_receive:
        cmp word [uart_rx_count],0x0
L_e2b3: jnz short L_e31a
L_e2b5: mov_load bx,sp
L_e2b7: mov dx,[bx+0x2]
L_e2ba: inc dx
L_e2bb: sti
L_e2bc: xor_load cx,cx
L_e2be: mov es,cx
L_e2c0: mov bx,0x46c
L_e2c3: mov ax,[es:bx]
L_e2c6: cmp word [uart_rx_count],0x0
L_e2cb: jnz short L_e31a
L_e2cd: push ax
L_e2ce: push bx
L_e2cf: push cx
L_e2d0: push dx
L_e2d1: call keyboard_peek
L_e2d4: or_load ax,ax
L_e2d6: pop dx
L_e2d7: pop cx
L_e2d8: pop bx
L_e2d9: pop ax
L_e2da: jz short L_e2f1
L_e2dc: push ax
L_e2dd: push bx
L_e2de: push cx
L_e2df: push dx
L_e2e0: call keyboard_read
L_e2e3: cmp ax,strict word 0x1b
L_e2e6: pop dx
L_e2e7: pop cx
L_e2e8: pop bx
L_e2e9: pop ax
L_e2ea: jnz short L_e30c
L_e2ec: mov ax,0xfffe
L_e2ef: jmp short L_e319
L_e2f1: cmp word [zm_carrier_check_enabled],0x1
L_e2f6: jnz short L_e30c
L_e2f8: push ax
L_e2f9: push bx
L_e2fa: push cx
L_e2fb: push dx
L_e2fc: call uart_carrier_detect
L_e2ff: or_load ax,ax
L_e301: pop dx
L_e302: pop cx
L_e303: pop bx
L_e304: pop ax
L_e305: jnz short L_e30c
L_e307: mov ax,0xfffd
L_e30a: jmp short L_e319
L_e30c: cmp ax,[es:bx]
L_e30f: jz short L_e2c6
L_e311: inc cx
L_e312: cmp_load cx,dx
L_e314: jc short L_e2c3
L_e316: mov ax,0xffff
L_e319: ret
L_e31a: call uart_receive_byte
L_e31d: ret
; bytes REA does not decode as code
L_e31e: db 0x00,0x00
