; Recovered PCPlus 2.01 overlay 9: Host mode core: caller I/O, logon, command loop (docs/FEATURES.md F14).
; Not original source: an exact, editable re-expression of original PCPlus 2.01
; bytes (SHA-256 6401ccfddaf3aa5fe923ddeb5a76423b9216880dff6be2891e38ffcce8716904).
; Region: overlay 9, CS-relative [0xd0d0, 0xe530), file offset 78128, 5216 bytes.
; Names are analyst annotations (reconstruction/symbols.json for resident services);
; ext_XXXX are unnamed services outside this range.
BITS 16
CPU 8086
ORG 0xd0d0
%define modem_hangup 0x0445
%define modem_send_autoanswer 0x053a
%define terminal_log_character 0x09b6
%define terminal_clear_home 0x24e2
%define ui_status_message 0x3226
%define help_resolve 0x353d
%define phone_log_exists 0x3673
%define directory_accounting_date_original 0x36d4
%define pcplus_flow_bell 0x3778
%define ui_wait_two_seconds 0x379e
%define elapsed_update 0x37a5
%define chat_service_3d94 0x3d94
%define elapsed_timer_start 0x3f61
%define keymap_restore_screen 0x4870
%define phone_log_prepare 0x48a1
%define modem_send_original 0x48cc
%define aspect_console_decode 0x4934
%define aspect_clock_time_format 0x498b
%define terminal_history_character 0x5832
%define host_abort_to_main 0x5933
%define keyboard_read 0x64fe
%define keyboard_peek 0x651a
%define keyboard_poll 0x6530
%define ui_tick_delay 0x6b98
%define aspect_console_wait_second 0x6bb6
%define display_snapshot 0x6bbe
%define ui_write_string 0x6bf0
%define cursor_shape_show 0x6dca
%define cursor_shape_hide 0x6e5a
%define screen_cursor_pack 0x6e66
%define screen_cursor_output 0x6e78
%define erase_scroll_up 0x6edc
%define bios_read_tick_count 0x77fe
%define aspect_get_cursor 0x798e
%define video_fill_cells_at 0x79a8
%define aspect_serial_upper_byte 0x8252
%define crt_strcpy 0x8268
%define crt_outp 0x82a8
%define crt_sprintf 0x82b6
%define crt_fclose 0x8318
%define crt_fopen 0x841a
%define crt_strchr 0x8c2a
%define crt_strlen 0x8d18
%define crt_uldiv 0x8d48
%define crt_fputs 0x8e88
%define crt_strupr 0x9128
%define crt_strcmp 0x9476
%define aspect_string_fill 0x9736
%define crt_fprintf 0x9786
%define crt_atoi 0x984e
%define crt_ungetc 0x98f0
%define native_long_multiply_value 0x9950
%define crt_getc 0x998a
%define crt_fgets 0x99a8
%define uart_carrier_detect 0xaa5c
%define uart_receive_byte 0xaa65
%define uart_transmit_byte 0xab0b
%define uart_transmit_string 0xabac
%define uart_clear_receive_buffer 0xabca
%define host_redirect_to_device 0xcfff
%define host_announce_new_mail 0xd00b
%define host_shell_to_dos 0xd017
%define host_local_logon 0xe26a
%define config_baud_index 0x1b86 ; DS global
%define terminal_attr_reverse 0x1d38 ; DS global
%define host_connection_direct 0x1d78 ; DS global
%define host_new_users_allowed 0x1db0 ; DS global
%define host_idle_timeout_minutes 0x1e18 ; DS global
%define host_new_user_transfers 0x1e1c ; DS global
%define screen_bottom_row 0x334a ; DS global
%define transfer_protocol 0x3996 ; DS global
%define screen_cursor_row 0x399c ; DS global
%define screen_cursor_column 0x399e ; DS global
%define host_remote_shutdown 0x5ab8 ; DS global
%define host_echo_to_history 0x5aba ; DS global
%define host_menu_lines 0x5abc ; DS global
%define host_page_lines 0x5ac0 ; DS global
%define host_user_name 0x5ac2 ; DS global
%define host_logon_time 0x5b02 ; DS global
%define host_current_time 0x5b0e ; DS global
%define host_logon_date 0x5b24 ; DS global
%define host_current_date 0x5b2e ; DS global
%define host_user_level 0x5b38 ; DS global
%define screen_columns_2 0x7a72 ; DS global
%define screen_rows 0x7a74 ; DS global
%define uart_rx_count 0x8e20 ; DS global
%define uart_ier_port 0x901a ; DS global
%define host_last_activity_ticks 0xe41c ; DS global
%define host_user_file 0xe420 ; DS global
%define host_log_file 0xe422 ; DS global
%define host_display_file_handle 0xe424 ; DS global
%define host_modem_rearm_pending 0xe42a ; DS global
%define host_first_name_len 0xe42c ; DS global
%define host_sysop_logon 0xe430 ; DS global
%define host_local_session 0xe432 ; DS global
%define host_last_name_len 0xe434 ; DS global
%define host_keep_line 0xe436 ; DS global
%define host_last_name_ptr 0xe44c ; DS global
%define host_menu_file_present 0xe44e ; DS global
%define host_command_letters 0xe452 ; DS global
%define host_caller_baud_index 0xe458 ; DS global
%define host_log_disabled 0xe45c ; DS global
%define host_message_count 0xe6e8 ; DS global
%include "encodings.inc"
%include "lift.inc"

; bytes REA does not decode as code
L_d0d0: db 0xc3

host_local_key_command:
        push si
L_d0d2: call keyboard_read
L_d0d5: mov_load si,ax
L_d0d7: cmp si,0x1b
L_d0da: jnz short L_d0fd
L_d0dc: sub_load ax,ax
L_d0de: push ax
L_d0df: call host_ask_hangup_line
L_d0e2: pop bx
L_d0e3: mov [host_keep_line],ax
L_d0e6: cmp byte [host_user_name],0x0
L_d0eb: jz short L_d0f5
L_d0ed: mov ax,0x8
L_d0f0: push ax
L_d0f1: call host_log_event
L_d0f4: pop bx
L_d0f5: mov ax,0x1
L_d0f8: push ax
L_d0f9: call host_abort_to_main
L_d0fc: pop bx
L_d0fd: cmp si,0x18
L_d100: jnz short L_d105
L_d102: call host_disconnect
L_d105: cmp si,0x3b00
L_d109: jnz short L_d110
L_d10b: call host_chat_mode
L_d10e: jmp short L_d11e
L_d110: cmp si,0x6b00
L_d114: jnz short L_d120
L_d116: mov ax,0x1
L_d119: push ax
L_d11a: call host_shell_to_dos
L_d11d: pop bx
L_d11e: sub_load si,si
L_d120: call host_reset_idle_timer
L_d123: mov_load ax,si
L_d125: sub_load ah,ah
L_d127: pop si
L_d128: ret

host_waiting_key_command:
        push si
L_d12a: call keyboard_poll
L_d12d: or_load ax,ax
L_d12f: jz short L_d164
L_d131: call host_reset_idle_timer
L_d134: call keyboard_read
L_d137: mov_load si,ax
L_d139: cmp si,0x1b
L_d13c: jnz short L_d146
L_d13e: mov ax,0x1
L_d141: push ax
L_d142: call host_abort_to_main
L_d145: pop bx
L_d146: cmp si,0x3c00
L_d14a: jnz short L_d157
L_d14c: call terminal_clear_home
L_d14f: call cursor_shape_show
L_d152: call host_local_logon
L_d155: pop si
L_d156: ret
L_d157: cmp si,0x6b00
L_d15b: jnz short L_d164
L_d15d: sub_load ax,ax
L_d15f: push ax
L_d160: call host_shell_to_dos
L_d163: pop bx
L_d164: pop si
L_d165: ret

host_chat_mode:
        push bp
L_d167: mov_load bp,sp
L_d169: sub sp,0x4
L_d16c: push di
L_d16d: push si
L_d16e: cmp word [host_local_session],0x0
L_d173: jz short L_d178
L_d175: jmp near L_d357
L_d178: push word [0x5be2]
L_d17c: call uart_transmit_string
L_d17f: call terminal_clear_home
L_d182: cmp word [screen_rows],0x1c
L_d187: jng short L_d1a1
L_d189: mov word [0x8fb6],0x2000
L_d18f: mov word [bp-0x2],0x20
L_d194: mov si,0x2100
L_d197: mov di,0x2200
L_d19a: mov word [bp-0x4],0x22
L_d19f: jmp short L_d1b7
L_d1a1: mov word [0x8fb6],0x1200
L_d1a7: mov word [bp-0x2],0x12
L_d1ac: mov si,0x1300
L_d1af: mov di,0x1400
L_d1b2: mov word [bp-0x4],0x14
L_d1b7: sub_load ax,ax
L_d1b9: push ax
L_d1ba: sub_load cx,cx
L_d1bc: push cx
L_d1bd: mov cx,0x4f
L_d1c0: push cx
L_d1c1: push word [terminal_attr_reverse]
L_d1c5: call erase_scroll_up
L_d1c8: sub_load ax,ax
L_d1ca: push ax
L_d1cb: push si
L_d1cc: mov_load ax,si
L_d1ce: or si,0x4f
L_d1d1: push si
L_d1d2: push word [terminal_attr_reverse]
L_d1d6: mov_load si,ax
L_d1d8: call erase_scroll_up
L_d1db: mov ax,0x24
L_d1de: push ax
L_d1df: push word [terminal_attr_reverse]
L_d1e3: push word [0x5b9e]
L_d1e7: call ui_write_string
L_d1ea: or si,0x25
L_d1ed: push si
L_d1ee: push word [terminal_attr_reverse]
L_d1f2: push word [0x5ba0]
L_d1f6: call ui_write_string
L_d1f9: mov ax,[0x7a84]
L_d1fc: add ax,strict word 0x11
L_d1ff: push ax
L_d200: push word [0x1f6c]
L_d204: push word [0x5b6e]
L_d208: call ui_write_string
L_d20b: mov [0x8fb8],di
L_d20f: push di
L_d210: call screen_cursor_output
L_d213: cmp word [host_connection_direct],0x0
L_d218: jnz short L_d293
L_d21a: call uart_carrier_detect
L_d21d: or_load ax,ax
L_d21f: jnz short L_d293
L_d221: call pcplus_flow_bell
L_d224: push word [0x5bc8]
L_d228: call ui_status_message
L_d22b: pop bx
L_d22c: mov ax,0xb
L_d22f: push ax
L_d230: call host_log_event
L_d233: pop bx
L_d234: call ui_wait_two_seconds
L_d237: call terminal_clear_home
L_d23a: call host_disconnect
L_d23d: jmp short L_d293
L_d23f: call cursor_shape_hide
L_d242: mov al,[0x8fb7]
L_d245: sub_load ah,ah
L_d247: mov [screen_cursor_row],ax
L_d24a: push ax
L_d24b: mov al,[0x8fb6]
L_d24e: mov [screen_cursor_column],ax
L_d251: push ax
L_d252: call screen_cursor_pack
L_d255: call uart_receive_byte
L_d258: mov_load bx,ax
L_d25a: mov al,[bx-0x2ff6]
L_d25e: sub_load ah,ah
L_d260: mov_load si,ax
L_d262: or_load si,si
L_d264: jz short L_d293
L_d266: push word [bp-0x2]
L_d269: mov ax,0x1
L_d26c: push ax
L_d26d: mov_load ax,si
L_d26f: push ax
L_d270: call chat_service_3d94
L_d273: add sp,0x6
L_d276: push si
L_d277: call terminal_history_character
L_d27a: push si
L_d27b: call uart_transmit_byte
L_d27e: cmp si,0xd
L_d281: jnz short L_d28a
L_d283: mov ax,0xa
L_d286: push ax
L_d287: call uart_transmit_byte
L_d28a: call aspect_get_cursor
L_d28d: mov [0x8fb6],ax
L_d290: call host_reset_idle_timer
L_d293: cmp word [uart_rx_count],0x0
L_d298: jnz short L_d23f
L_d29a: mov al,[0x8fb9]
L_d29d: sub_load ah,ah
L_d29f: mov [screen_cursor_row],ax
L_d2a2: push ax
L_d2a3: mov al,[0x8fb8]
L_d2a6: mov [screen_cursor_column],ax
L_d2a9: push ax
L_d2aa: call screen_cursor_pack
L_d2ad: call cursor_shape_show
L_d2b0: call keyboard_poll
L_d2b3: or_load ax,ax
L_d2b5: jnz short L_d2ba
L_d2b7: jmp near L_d213
L_d2ba: mov al,[0x8fb9]
L_d2bd: sub_load ah,ah
L_d2bf: mov [screen_cursor_row],ax
L_d2c2: push ax
L_d2c3: mov al,[0x8fb8]
L_d2c6: mov [screen_cursor_column],ax
L_d2c9: push ax
L_d2ca: call screen_cursor_pack
L_d2cd: call keyboard_read
L_d2d0: mov_load si,ax
L_d2d2: call host_reset_idle_timer
L_d2d5: mov_load ax,si
L_d2d7: sub ax,strict word 0x11
L_d2da: jz short L_d312
L_d2dc: dec ax
L_d2dd: dec ax
L_d2de: jz short L_d312
L_d2e0: sub ax,strict word 0x8
L_d2e3: jz short L_d32c
L_d2e5: sub ax,0x6ae5
L_d2e8: jz short L_d315
L_d2ea: push si
L_d2eb: call uart_transmit_byte
L_d2ee: push word [screen_bottom_row]
L_d2f2: push word [bp-0x4]
L_d2f5: mov_load ax,si
L_d2f7: push ax
L_d2f8: call chat_service_3d94
L_d2fb: add sp,0x6
L_d2fe: call aspect_get_cursor
L_d301: mov [0x8fb8],ax
L_d304: cmp si,0xd
L_d307: jnz short L_d2b0
L_d309: mov ax,0xa
L_d30c: push ax
L_d30d: call uart_transmit_byte
L_d310: jmp short L_d2b0
L_d312: push si
L_d313: jmp short L_d30d
L_d315: push word [0x5be4]
L_d319: call uart_transmit_string
L_d31c: sub_load ax,ax
L_d31e: push ax
L_d31f: call host_shell_to_dos
L_d322: pop bx
L_d323: push word [0x5be6]
L_d327: call uart_transmit_string
L_d32a: jmp short L_d2b0
L_d32c: push word [0x5be8]
L_d330: call uart_transmit_string
L_d333: call terminal_clear_home
L_d336: call aspect_console_wait_second
L_d339: call host_flush_input
L_d33c: mov ax,[0x7a84]
L_d33f: add ax,strict word 0x11
L_d342: push ax
L_d343: push word [0x1f6c]
L_d347: push word [0x5b70]
L_d34b: call ui_write_string
L_d34e: sub_load ax,ax
L_d350: push ax
L_d351: call screen_cursor_output
L_d354: call aspect_console_wait_second
L_d357: pop si
L_d358: pop di
L_d359: mov_load sp,bp
L_d35b: pop bp
L_d35c: ret

host_reset_idle_timer:
        cmp word [host_idle_timeout_minutes],0x0
L_d362: jng short L_d36e
L_d364: call bios_read_tick_count
L_d367: mov [host_last_activity_ticks],ax
L_d36a: mov [host_last_activity_ticks+2],dx
L_d36e: ret

host_check_idle_timeout:
        push bp
L_d370: mov_load bp,sp
L_d372: sub sp,0x4
L_d375: cmp word [host_idle_timeout_minutes],0x0
L_d37a: jng short L_d3eb
L_d37c: cmp word [host_local_session],0x0
L_d381: jnz short L_d3eb
L_d383: call bios_read_tick_count
L_d386: mov [bp-0x4],ax
L_d389: mov [bp-0x2],dx
L_d38c: mov ax,[host_last_activity_ticks]
L_d38f: mov dx,[host_last_activity_ticks+2]
L_d393: cmp [bp-0x2],dx
L_d396: jc short L_d3a7
L_d398: ja short L_d39f
L_d39a: cmp [bp-0x4],ax
L_d39d: jc short L_d3a7
L_d39f: sub [bp-0x4],ax
L_d3a2: sbb [bp-0x2],dx
L_d3a5: jmp short L_d3bb
L_d3a7: mov ax,0xb0
L_d3aa: mov dx,0x8
L_d3ad: sub ax,[host_last_activity_ticks]
L_d3b1: sbb dx,[host_last_activity_ticks+2]
L_d3b5: add [bp-0x4],ax
L_d3b8: adc [bp-0x2],dx
L_d3bb: cmp word [bp-0x2],0x0
L_d3bf: jnz short L_d3c8
L_d3c1: cmp word [bp-0x4],0x438
L_d3c6: jna short L_d3eb
L_d3c8: mov ax,0x1554
L_d3cb: cwd
L_d3cc: push dx
L_d3cd: push ax
L_d3ce: mov ax,0x5
L_d3d1: cwd
L_d3d2: push dx
L_d3d3: push ax
L_d3d4: push word [bp-0x2]
L_d3d7: push word [bp-0x4]
L_d3da: call native_long_multiply_value
L_d3dd: push dx
L_d3de: push ax
L_d3df: call crt_uldiv
L_d3e2: cmp ax,[host_idle_timeout_minutes]
L_d3e6: jl short L_d3eb
L_d3e8: call host_idle_timeout_warning
L_d3eb: mov_load sp,bp
L_d3ed: pop bp
L_d3ee: ret

host_idle_timeout_warning:
        push si
L_d3f0: push word [0x5bb6]
L_d3f4: call host_put_string
L_d3f7: pop bx
L_d3f8: call aspect_console_wait_second
L_d3fb: mov ax,0x1
L_d3fe: push ax
L_d3ff: call host_send_backspaces
L_d402: pop bx
L_d403: mov si,0x9
L_d406: or_load si,si
L_d408: jl short L_d44a
L_d40a: call keyboard_poll
L_d40d: or_load ax,ax
L_d40f: jnz short L_d447
L_d411: cmp [uart_rx_count],ax
L_d415: jnz short L_d442
L_d417: cmp [host_connection_direct],ax
L_d41b: jnz short L_d42f
L_d41d: call uart_carrier_detect
L_d420: or_load ax,ax
L_d422: jnz short L_d42f
L_d424: mov ax,0xb
L_d427: push ax
L_d428: call host_log_event
L_d42b: pop bx
L_d42c: call host_disconnect
L_d42f: mov ax,0x1
L_d432: push ax
L_d433: call host_send_backspaces
L_d436: pop bx
L_d437: push si
L_d438: call host_send_number
L_d43b: pop bx
L_d43c: call aspect_console_wait_second
L_d43f: dec si
L_d440: jmp short L_d406
L_d442: call uart_receive_byte
L_d445: jmp short L_d44a
L_d447: call keyboard_read
L_d44a: or_load si,si
L_d44c: jnl short L_d465
L_d44e: cmp byte [host_user_name],0x0
L_d453: jz short L_d458
L_d455: call host_print_goodbye
L_d458: mov ax,0xd
L_d45b: push ax
L_d45c: call host_log_event
L_d45f: pop bx
L_d460: call host_disconnect
L_d463: pop si
L_d464: ret
L_d465: call host_reset_idle_timer
L_d468: mov ax,0x1
L_d46b: push ax
L_d46c: call host_send_backspaces
L_d46f: pop bx
L_d470: mov ax,0x5c08
L_d473: push ax
L_d474: call host_put_string
L_d477: pop bx
L_d478: push word [0x5bf8]
L_d47c: call host_put_string
L_d47f: pop bx
L_d480: pop si
L_d481: ret

host_pause_if_menu_file:
        cmp word [host_menu_file_present],0x0
L_d487: jz short L_d48c
L_d489: call host_press_any_key
L_d48c: ret

host_press_any_key:
        push word [0x5bb4]
L_d491: call host_put_string
L_d494: pop bx
L_d495: call host_get_key
L_d498: mov ax,0x1c
L_d49b: push ax
L_d49c: call host_send_backspaces
L_d49f: pop bx
L_d4a0: ret

host_print_goodbye:
        push word [0x5bf6]
L_d4a5: call host_put_string
L_d4a8: pop bx
L_d4a9: mov ax,0x1
L_d4ac: push ax
L_d4ad: call host_print_connect_times
L_d4b0: pop bx
L_d4b1: push word [0x5b9a]
L_d4b5: call host_put_string
L_d4b8: pop bx
L_d4b9: mov ax,0x5ac2
L_d4bc: push ax
L_d4bd: call host_put_string
L_d4c0: pop bx
L_d4c1: push word [0x5bf6]
L_d4c5: call host_put_string
L_d4c8: pop bx
L_d4c9: jmp near ui_wait_two_seconds

host_update_time_strings:
        sub_load ax,ax
L_d4ce: push ax
L_d4cf: call aspect_clock_time_format
L_d4d2: pop bx
L_d4d3: push ax
L_d4d4: mov ax,0x5b0e
L_d4d7: push ax
L_d4d8: call crt_strcpy
L_d4db: pop bx
L_d4dc: pop bx
L_d4dd: call directory_accounting_date_original
L_d4e0: push ax
L_d4e1: mov ax,0x5b2e
L_d4e4: push ax
L_d4e5: call crt_strcpy
L_d4e8: pop bx
L_d4e9: pop bx
L_d4ea: call elapsed_update
L_d4ed: mov ax,0x2c7c
L_d4f0: push ax
L_d4f1: mov ax,0x5b1a
L_d4f4: push ax
L_d4f5: call crt_strcpy
L_d4f8: pop bx
L_d4f9: pop bx
L_d4fa: ret

host_command_loop:
        push bp
L_d4fc: mov_load bp,sp
L_d4fe: mov word [host_menu_file_present],0x0
L_d504: cmp byte [host_user_level],0x32
L_d509: jnz short L_d51c
L_d50b: mov ax,[0x5b40]
L_d50e: mov [host_command_letters],ax
L_d511: mov word [host_menu_lines],0x8
L_d517: mov ax,0x732a
L_d51a: jmp short L_d52b
L_d51c: mov ax,[0x5b3e]
L_d51f: mov [host_command_letters],ax
L_d522: mov word [host_menu_lines],0x6
L_d528: mov ax,0x7335
L_d52b: push ax
L_d52c: call help_resolve
L_d52f: pop bx
L_d530: push ax
L_d531: call phone_log_exists
L_d534: pop bx
L_d535: or_load ax,ax
L_d537: jz short L_d53f
L_d539: mov word [host_menu_file_present],0x1
L_d53f: call uart_clear_receive_buffer
L_d542: cmp word [host_menu_file_present],0x0
L_d547: jz short L_d567
L_d549: sub_load ax,ax
L_d54b: push ax
L_d54c: cmp byte [host_user_level],0x32
L_d551: jnz short L_d558
L_d553: mov ax,0x7340
L_d556: jmp short L_d55b
L_d558: mov ax,0x734b
L_d55b: push ax
L_d55c: call help_resolve
L_d55f: pop bx
L_d560: push ax
L_d561: call host_display_file
L_d564: pop bx
L_d565: jmp short L_d588
L_d567: push word [0x5b3a]
L_d56b: call host_put_string
L_d56e: pop bx
L_d56f: cmp byte [host_user_level],0x32
L_d574: jnz short L_d57e
L_d576: push word [0x5b3c]
L_d57a: call host_put_string
L_d57d: pop bx
L_d57e: call host_send_crlf
L_d581: push word [0x5ba6]
L_d585: call host_put_string
L_d588: pop bx
L_d589: push word [host_command_letters]
L_d58d: call host_read_menu_choice
L_d590: pop bx
L_d591: mov_load bx,ax
L_d593: shl bx,1
L_d595: call word near [bx+0x5a86]
L_d599: call host_reset_idle_timer
L_d59c: jmp short L_d53f

host_prompt_number:
        push si
L_d59f: jmp short L_d5b7
L_d5a1: mov ax,0xe414
L_d5a4: push ax
L_d5a5: call crt_atoi
L_d5a8: pop bx
L_d5a9: mov_load si,ax
L_d5ab: or_load si,si
L_d5ad: jg short L_d5cc
L_d5af: push word [0x5b96]
L_d5b3: call host_put_string
L_d5b6: pop bx
L_d5b7: sub_load ax,ax
L_d5b9: push ax
L_d5ba: mov cx,0x6
L_d5bd: push cx
L_d5be: mov cx,0xe414
L_d5c1: push cx
L_d5c2: call host_read_line
L_d5c5: add sp,0x6
L_d5c8: or_load ax,ax
L_d5ca: jnz short L_d5a1
L_d5cc: pop si
L_d5cd: ret

host_prompt_choice:
        push bp
L_d5cf: mov_load bp,sp
L_d5d1: mov ax,0x7356
L_d5d4: push ax
L_d5d5: call host_put_string
L_d5d8: pop bx
L_d5d9: push word [bp+0x4]
L_d5dc: call host_read_key_in_set
L_d5df: pop bx
L_d5e0: mov_load sp,bp
L_d5e2: pop bp
L_d5e3: ret

host_read_key_in_set:
        push bp
L_d5e5: mov_load bp,sp
L_d5e7: push di
L_d5e8: jmp short L_d5ed
L_d5ea: call host_send_bell
L_d5ed: call host_get_key
L_d5f0: push ax
L_d5f1: call aspect_serial_upper_byte
L_d5f4: pop bx
L_d5f5: mov_load di,ax
L_d5f7: push di
L_d5f8: push word [bp+0x4]
L_d5fb: call crt_strchr
L_d5fe: pop bx
L_d5ff: pop bx
L_d600: or_load ax,ax
L_d602: jz short L_d5ea
L_d604: push di
L_d605: call host_put_char
L_d608: pop bx
L_d609: mov_load ax,di
L_d60b: pop di
L_d60c: mov_load sp,bp
L_d60e: pop bp
L_d60f: ret

host_log_event:
        push bp
L_d611: mov_load bp,sp
L_d613: push si
L_d614: cmp word [bp+0x4],0x0
L_d618: jnz short L_d63c
L_d61a: mov ax,0x7359
L_d61d: push ax
L_d61e: call help_resolve
L_d621: pop bx
L_d622: push ax
L_d623: call phone_log_prepare
L_d626: pop bx
L_d627: mov ax,0x7364
L_d62a: push ax
L_d62b: mov ax,0x7367
L_d62e: push ax
L_d62f: call help_resolve
L_d632: pop bx
L_d633: push ax
L_d634: call crt_fopen
L_d637: pop bx
L_d638: pop bx
L_d639: mov [host_log_file],ax
L_d63c: cmp word [host_log_disabled],0x0
L_d641: jz short L_d646
L_d643: jmp near L_d7bb
L_d646: cmp word [host_log_file],0x0
L_d64b: jz short L_d66c
L_d64d: sub_load ax,ax
L_d64f: push ax
L_d650: call aspect_clock_time_format
L_d653: pop bx
L_d654: mov_load si,ax
L_d656: mov al,[si+0x8]
L_d659: mov [si+0x5],al
L_d65c: mov byte [si+0x6],0x4d
L_d660: mov byte [si+0x7],0x0
L_d664: mov ax,[bp+0x4]
L_d667: cmp ax,strict word 0xd
L_d66a: jna short L_d66f
L_d66c: jmp near L_d7bb
L_d66f: shl ax,1
L_d671: xchg ax,bx
L_d672: jmp word near [cs:bx-0x2989]
; jump table
L_d677: dw L_d693,L_d6bc,L_d6ed,L_d72a,L_d734,L_d749,L_d753,L_d759,L_d766,L_d775,L_d78c,L_d79a,L_d7bb,L_d7a4
L_d693: push word [0x5b72]
L_d697: call directory_accounting_date_original
L_d69a: push ax
L_d69b: sub_load ax,ax
L_d69d: push ax
L_d69e: call aspect_clock_time_format
L_d6a1: pop bx
L_d6a2: push ax
L_d6a3: push word [0x5b84]
L_d6a7: push word [0x5b72]
L_d6ab: mov ax,0x5c1e
L_d6ae: push ax
L_d6af: push word [host_log_file]
L_d6b3: call crt_fprintf
L_d6b6: add sp,0xe
L_d6b9: jmp near L_d7bb
L_d6bc: push word [0x5b72]
L_d6c0: call directory_accounting_date_original
L_d6c3: push ax
L_d6c4: sub_load ax,ax
L_d6c6: push ax
L_d6c7: call aspect_clock_time_format
L_d6ca: pop bx
L_d6cb: push ax
L_d6cc: push word [0x5b88]
L_d6d0: push word [0x5b72]
L_d6d4: mov ax,0x5c36
L_d6d7: push ax
L_d6d8: push word [host_log_file]
L_d6dc: call crt_fprintf
L_d6df: add sp,0xe
L_d6e2: push word [host_log_file]
L_d6e6: call crt_fclose
L_d6e9: pop bx
L_d6ea: jmp near L_d7bb
L_d6ed: cmp word [host_connection_direct],0x0
L_d6f2: jnz short L_d700
L_d6f4: cmp word [host_local_session],0x0
L_d6f9: jnz short L_d700
L_d6fb: mov si,0x7372
L_d6fe: jmp short L_d704
L_d700: mov si,[0x5bfe]
L_d704: push si
L_d705: mov ax,0xe414
L_d708: push ax
L_d709: mov ax,0x5ac2
L_d70c: push ax
L_d70d: mov ax,0x5b02
L_d710: push ax
L_d711: call directory_accounting_date_original
L_d714: push ax
L_d715: push word [0x5b72]
L_d719: push word [0x5c02]
L_d71d: push word [host_log_file]
L_d721: call crt_fprintf
L_d724: add sp,0x10
L_d727: jmp near L_d7bb
L_d72a: push word [0x5b72]
L_d72e: push word [0x5b82]
L_d732: jmp short L_d7ac
L_d734: push word [0x5b7e]
L_d738: push si
L_d739: mov ax,0x5c58
L_d73c: push ax
L_d73d: push word [host_log_file]
L_d741: call crt_fprintf
L_d744: add sp,0x8
L_d747: jmp short L_d7bb
L_d749: push word [0x5b72]
L_d74d: push word [0x5b80]
L_d751: jmp short L_d7ac
L_d753: push word [0x5b7a]
L_d757: jmp short L_d738
L_d759: push word [bp+0x6]
L_d75c: push word [0x5b74]
L_d760: push si
L_d761: mov ax,0x5c62
L_d764: jmp short L_d7b0
L_d766: push word [host_log_file]
L_d76a: push word [0x5b72]
L_d76e: call crt_fputs
L_d771: pop bx
L_d772: jmp near L_d6e9
L_d775: push word [0x5b72]
L_d779: mov ax,0x5ac2
L_d77c: push ax
L_d77d: push word [0x5b78]
L_d781: push si
L_d782: push word [0x5b72]
L_d786: mov ax,0x5c6e
L_d789: jmp near L_d6ae
L_d78c: push word [host_message_count]
L_d790: push word [0x5b76]
L_d794: push si
L_d795: mov ax,0x5c4c
L_d798: jmp short L_d7b0
L_d79a: push word [0x5b72]
L_d79e: push word [0x5b7c]
L_d7a2: jmp short L_d7ac
L_d7a4: push word [0x5b72]
L_d7a8: push word [0x5b86]
L_d7ac: push si
L_d7ad: mov ax,0x5c12
L_d7b0: push ax
L_d7b1: push word [host_log_file]
L_d7b5: call crt_fprintf
L_d7b8: add sp,0xa
L_d7bb: pop si
L_d7bc: mov_load sp,bp
L_d7be: pop bp
L_d7bf: ret

host_status_tag:
        push bp
L_d7c1: mov_load bp,sp
L_d7c3: mov ax,[0x7a84]
L_d7c6: inc ax
L_d7c7: push ax
L_d7c8: push word [0x1f6e]
L_d7cc: push word [bp+0x4]
L_d7cf: call ui_write_string
L_d7d2: mov_load sp,bp
L_d7d4: pop bp
L_d7d5: ret

host_send_crlf:
        mov ax,0x7373
L_d7d9: push ax
L_d7da: call host_put_string
L_d7dd: pop bx
L_d7de: ret

host_more_prompt:
        push si
L_d7e0: call host_flush_input
L_d7e3: push word [0x5bca]
L_d7e7: call host_put_string
L_d7ea: pop bx
L_d7eb: call host_get_key
L_d7ee: mov_load si,ax
L_d7f0: mov ax,0x6
L_d7f3: push ax
L_d7f4: call host_send_backspaces
L_d7f7: pop bx
L_d7f8: mov_load ax,si
L_d7fa: pop si
L_d7fb: ret

host_send_number:
        push bp
L_d7fd: mov_load bp,sp
L_d7ff: push word [bp+0x4]
L_d802: mov ax,0x7376
L_d805: push ax
L_d806: mov ax,0xe414
L_d809: push ax
L_d80a: call crt_sprintf
L_d80d: mov_load sp,bp
L_d80f: mov ax,0xe414
L_d812: push ax
L_d813: call host_put_string
L_d816: pop bx
L_d817: mov_load sp,bp
L_d819: pop bp
L_d81a: ret

host_refresh_status_line:
        call host_draw_status_line
L_d81e: call host_status_show_user
L_d821: jmp near host_status_show_baud

host_status_show_user:
        push bp
L_d825: mov_load bp,sp
L_d827: sub sp,0x4
L_d82a: push word [0x5b66]
L_d82e: call host_status_tag
L_d831: pop bx
L_d832: mov ax,0x5ac2
L_d835: push ax
L_d836: call crt_strlen
L_d839: pop bx
L_d83a: cmp ax,strict word 0x18
L_d83d: ja short L_d850
L_d83f: mov ax,[0x7a84]
L_d842: add ax,strict word 0x37
L_d845: push ax
L_d846: push word [0x1f6c]
L_d84a: mov ax,0x5ac2
L_d84d: push ax
L_d84e: jmp short L_d87f
L_d850: mov al,[host_user_name]
L_d853: mov [bp-0x4],al
L_d856: mov byte [bp-0x3],0x2e
L_d85a: mov byte [bp-0x2],0x0
L_d85e: mov ax,[0x7a84]
L_d861: add ax,strict word 0x37
L_d864: push ax
L_d865: push word [0x1f6c]
L_d869: lea ax,[bp-0x4]
L_d86c: push ax
L_d86d: call ui_write_string
L_d870: mov ax,[0x7a84]
L_d873: add ax,strict word 0x39
L_d876: push ax
L_d877: push word [0x1f6c]
L_d87b: push word [host_last_name_ptr]
L_d87f: call ui_write_string
L_d882: mov_load sp,bp
L_d884: pop bp
L_d885: ret

host_status_show_baud:
        mov bx,[config_baud_index]
L_d88a: shl bx,1
L_d88c: push word [bx+0x29de]
L_d890: mov ax,0x7379
L_d893: push ax
L_d894: mov ax,0xe414
L_d897: push ax
L_d898: call crt_sprintf
L_d89b: add sp,0x6
L_d89e: mov ax,[0x7a84]
L_d8a1: add ax,strict word 0x2e
L_d8a4: push ax
L_d8a5: push word [0x1f6c]
L_d8a9: mov ax,0xe414
L_d8ac: push ax
L_d8ad: call ui_write_string
L_d8b0: ret

host_draw_status_line:
        mov ax,0x737f
L_d8b4: push ax
L_d8b5: call ui_status_message
L_d8b8: pop bx
L_d8b9: mov ax,[0x7a84]
L_d8bc: add ax,strict word 0xf
L_d8bf: push ax
L_d8c0: push word [0x1f6c]
L_d8c4: mov ax,0x737d
L_d8c7: push ax
L_d8c8: call ui_write_string
L_d8cb: mov ax,[0x7a84]
L_d8ce: add ax,strict word 0x11
L_d8d1: push ax
L_d8d2: push word [0x1f6c]
L_d8d6: push word [0x5b70]
L_d8da: call ui_write_string
L_d8dd: mov ax,[0x7a84]
L_d8e0: add ax,strict word 0x2c
L_d8e3: push ax
L_d8e4: push word [0x1f6c]
L_d8e8: mov ax,0x737d
L_d8eb: push ax
L_d8ec: call ui_write_string
L_d8ef: mov ax,[0x7a84]
L_d8f2: add ax,strict word 0x35
L_d8f5: push ax
L_d8f6: push word [0x1f6c]
L_d8fa: mov ax,0x737d
L_d8fd: push ax
L_d8fe: call ui_write_string
L_d901: ret

host_display_file:
        push bp
L_d903: mov_load bp,sp
L_d905: sub sp,0x164
L_d909: push di
L_d90a: push si
L_d90b: mov word [bp-0x2],0x0
L_d910: mov ax,0x7380
L_d913: push ax
L_d914: push word [bp+0x4]
L_d917: call crt_fopen
L_d91a: pop bx
L_d91b: pop bx
L_d91c: mov [host_display_file_handle],ax
L_d91f: or_load ax,ax
L_d921: jnz short L_d926
L_d923: jmp near L_da1a
L_d926: mov word [host_echo_to_history],0x0
L_d92c: mov ax,[host_page_lines]
L_d92f: dec ax
L_d930: mov [bp-0x4],ax
L_d933: call host_flush_input
L_d936: cmp word [bp+0x6],0x0
L_d93a: jnz short L_d93f
L_d93c: jmp near L_d9f7
L_d93f: push word [0x5c9c]
L_d943: call host_put_string
L_d946: pop bx
L_d947: jmp near L_d9f7
L_d94a: push bx
L_d94b: mov ax,0x15e
L_d94e: push ax
L_d94f: lea ax,[bp-0x164]
L_d953: push ax
L_d954: call crt_fgets
L_d957: add sp,0x6
L_d95a: or_load ax,ax
L_d95c: jz short L_d978
L_d95e: call host_check_ctrl_c
L_d961: or_load ax,ax
L_d963: jnz short L_d978
L_d965: lea ax,[bp-0x164]
L_d969: push ax
L_d96a: call crt_strlen
L_d96d: pop bx
L_d96e: mov_load si,ax
L_d970: dec si
L_d971: cmp byte [bp+si-0x164],0x1a
L_d976: jnz short L_d97b
L_d978: jmp near L_da04
L_d97b: mov ax,[bp-0x4]
L_d97e: inc word [bp-0x2]
L_d981: cmp [bp-0x2],ax
L_d984: jnz short L_d993
L_d986: mov word [bp-0x2],0x0
L_d98b: call host_more_prompt
L_d98e: cmp ax,strict word 0x3
L_d991: jz short L_da04
L_d993: push word [host_display_file_handle]
L_d997: call crt_getc
L_d99a: pop bx
L_d99b: mov_load di,ax
L_d99d: mov bx,[host_display_file_handle]
L_d9a1: test byte [bx+0x6],0x10
L_d9a5: jnz short L_d9ac
L_d9a7: cmp di,0x1a
L_d9aa: jnz short L_d9c5
L_d9ac: cmp byte [bp+si-0x164],0xa
L_d9b1: jnz short L_d9b9
L_d9b3: mov byte [bp+si-0x164],0x0
L_d9b8: dec si
L_d9b9: cmp byte [bp+si-0x164],0xd
L_d9be: jnz short L_d9c5
L_d9c0: mov byte [bp+si-0x164],0x0
L_d9c5: push word [host_display_file_handle]
L_d9c9: push di
L_d9ca: call crt_ungetc
L_d9cd: pop bx
L_d9ce: pop bx
L_d9cf: lea ax,[bp-0x164]
L_d9d3: push ax
L_d9d4: call host_put_string
L_d9d7: pop bx
L_d9d8: cmp word [host_connection_direct],0x0
L_d9dd: jnz short L_d9f7
L_d9df: call uart_carrier_detect
L_d9e2: or_load ax,ax
L_d9e4: jnz short L_d9f7
L_d9e6: cmp [host_local_session],ax
L_d9ea: jnz short L_d9f7
L_d9ec: mov ax,0xb
L_d9ef: push ax
L_d9f0: call host_log_event
L_d9f3: pop bx
L_d9f4: call host_disconnect
L_d9f7: mov bx,[host_display_file_handle]
L_d9fb: test byte [bx+0x6],0x10
L_d9ff: jnz short L_da04
L_da01: jmp near L_d94a
L_da04: push word [host_display_file_handle]
L_da08: call crt_fclose
L_da0b: pop bx
L_da0c: mov word [host_echo_to_history],0x1
L_da12: call host_reset_idle_timer
L_da15: mov ax,0x1
L_da18: jmp short L_da1c
L_da1a: sub_load ax,ax
L_da1c: pop si
L_da1d: pop di
L_da1e: mov_load sp,bp
L_da20: pop bp
L_da21: ret

host_ask_hangup_line:
        push bp
L_da23: mov_load bp,sp
L_da25: sub sp,0x4
L_da28: push di
L_da29: push si
L_da2a: mov word [bp-0x4],0x0
L_da2f: cmp word [host_connection_direct],0x0
L_da34: jnz short L_da44
L_da36: cmp word [host_local_session],0x0
L_da3b: jnz short L_da44
L_da3d: call uart_carrier_detect
L_da40: or_load ax,ax
L_da42: jnz short L_da47
L_da44: jmp near L_db01
L_da47: call host_flush_input
L_da4a: cmp word [bp+0x4],0x0
L_da4e: jz short L_da80
L_da50: push word [0x5bd8]
L_da54: call host_put_string
L_da57: pop bx
L_da58: call host_get_key
L_da5b: push ax
L_da5c: call aspect_serial_upper_byte
L_da5f: pop bx
L_da60: mov_load di,ax
L_da62: cmp di,0x59
L_da65: jz short L_da6c
L_da67: mov di,0x4e
L_da6a: jmp short L_da72
L_da6c: mov word [host_remote_shutdown],0x0
L_da72: push di
L_da73: call host_put_char
L_da76: pop bx
L_da77: push word [0x5bf6]
L_da7b: call host_put_string
L_da7e: jmp short L_daec
L_da80: push word [0x5bd8]
L_da84: call host_echo_string
L_da87: pop bx
L_da88: mov al,0x3f
L_da8a: push ax
L_da8b: call host_echo_char
L_da8e: pop bx
L_da8f: mov di,0x4e
L_da92: sub_load si,si
L_da94: cmp si,0x1e
L_da97: jnc short L_daed
L_da99: mov_load ax,si
L_da9b: mov cx,0x3
L_da9e: sub_load dx,dx
L_daa0: div cx
L_daa2: or_load dx,dx
L_daa4: jnz short L_daa9
L_daa6: call pcplus_flow_bell
L_daa9: call keyboard_poll
L_daac: or_load ax,ax
L_daae: jnz short L_dac6
L_dab0: call uart_carrier_detect
L_dab3: or_load ax,ax
L_dab5: jz short L_dac1
L_dab7: mov ax,0x9
L_daba: push ax
L_dabb: call ui_tick_delay
L_dabe: inc si
L_dabf: jmp short L_da94
L_dac1: mov di,0x4e
L_dac4: jmp short L_daed
L_dac6: call keyboard_read
L_dac9: and ax,0xdf
L_dacc: mov_load di,ax
L_dace: call host_reset_idle_timer
L_dad1: cmp di,0x1b
L_dad4: jnz short L_dade
L_dad6: mov ax,0x1
L_dad9: push ax
L_dada: call host_abort_to_main
L_dadd: pop bx
L_dade: cmp di,0x59
L_dae1: jz short L_dae6
L_dae3: mov di,0x4e
L_dae6: mov_load ax,di
L_dae8: push ax
L_dae9: call host_echo_char
L_daec: pop bx
L_daed: cmp di,0x4e
L_daf0: jnz short L_daf9
L_daf2: mov word [bp-0x4],0x1
L_daf7: jmp short L_db01
L_daf9: mov ax,0x1
L_dafc: push ax
L_dafd: call modem_hangup
L_db00: pop bx
L_db01: mov ax,[bp-0x4]
L_db04: pop si
L_db05: pop di
L_db06: mov_load sp,bp
L_db08: pop bp
L_db09: ret

host_redirect_console:
        push bp
L_db0b: mov_load bp,sp
L_db0d: push si
L_db0e: mov si,[bp+0x4]
L_db11: push si
L_db12: call host_redirect_to_device
L_db15: pop bx
L_db16: cmp ax,strict word 0xffff
L_db19: jz short L_db3d
L_db1b: mov ax,0x7383
L_db1e: push ax
L_db1f: push si
L_db20: call crt_strcmp
L_db23: pop bx
L_db24: pop bx
L_db25: or_load ax,ax
L_db27: jz short L_db2d
L_db29: sub_load ax,ax
L_db2b: jmp short L_db30
L_db2d: mov ax,0x1
L_db30: push ax
L_db31: push word [uart_ier_port]
L_db35: call crt_outp
L_db38: pop bx
L_db39: pop bx
L_db3a: mov ax,0x1
L_db3d: pop si
L_db3e: mov_load sp,bp
L_db40: pop bp
L_db41: ret

host_select_protocol:
        push si
L_db43: call host_flush_input
L_db46: mov ax,0x7387
L_db49: push ax
L_db4a: call help_resolve
L_db4d: pop bx
L_db4e: push ax
L_db4f: call phone_log_exists
L_db52: pop bx
L_db53: or_load ax,ax
L_db55: jz short L_db69
L_db57: sub_load ax,ax
L_db59: push ax
L_db5a: mov ax,0x7392
L_db5d: push ax
L_db5e: call help_resolve
L_db61: pop bx
L_db62: push ax
L_db63: call host_display_file
L_db66: pop bx
L_db67: jmp short L_db78
L_db69: push word [0x5b5c]
L_db6d: call host_put_string
L_db70: pop bx
L_db71: push word [0x5ba6]
L_db75: call host_put_string
L_db78: pop bx
L_db79: push word [0x5b42]
L_db7d: call host_read_menu_choice
L_db80: pop bx
L_db81: mov_load si,ax
L_db83: cmp si,0xc
L_db86: jl short L_db8d
L_db88: mov ax,0xffff
L_db8b: pop si
L_db8c: ret
L_db8d: call host_send_crlf
L_db90: mov_load ax,si
L_db92: shl si,1
L_db94: mov cx,[si+0x5a9e]
L_db98: mov [transfer_protocol],cx
L_db9c: pop si
L_db9d: ret

host_check_ctrl_c:
        push si
L_db9f: sub_load si,si
L_dba1: call keyboard_poll
L_dba4: or_load ax,ax
L_dba6: jz short L_dbb0
L_dba8: call host_local_key_command
L_dbab: mov_load si,ax
L_dbad: call host_reset_idle_timer
L_dbb0: or_load si,si
L_dbb2: jnz short L_dbc8
L_dbb4: cmp [uart_rx_count],si
L_dbb8: jz short L_dbc8
L_dbba: cmp [host_local_session],si
L_dbbe: jnz short L_dbc8
L_dbc0: call uart_receive_byte
L_dbc3: mov_load si,ax
L_dbc5: call host_reset_idle_timer
L_dbc8: cmp si,0x3
L_dbcb: jnz short L_dbd2
L_dbcd: mov ax,0x1
L_dbd0: pop si
L_dbd1: ret
L_dbd2: sub_load ax,ax
L_dbd4: pop si
L_dbd5: ret

host_read_menu_choice:
        push bp
L_dbd7: mov_load bp,sp
L_dbd9: sub sp,0x2
L_dbdc: push di
L_dbdd: push si
L_dbde: mov ax,0x739d
L_dbe1: push ax
L_dbe2: call host_put_string
L_dbe5: pop bx
L_dbe6: mov di,[bp+0x4]
L_dbe9: mov_load si,di
L_dbeb: call host_get_key
L_dbee: push ax
L_dbef: call aspect_serial_upper_byte
L_dbf2: pop bx
L_dbf3: mov [bp-0x1],al
L_dbf6: mov al,[si]
L_dbf8: cmp [bp-0x1],al
L_dbfb: jz short L_dc03
L_dbfd: inc si
L_dbfe: cmp byte [si],0x0
L_dc01: jnz short L_dbf6
L_dc03: cmp byte [si],0x0
L_dc06: jnz short L_dc0d
L_dc08: call host_send_bell
L_dc0b: jmp short L_dbe9
L_dc0d: mov al,[bp-0x1]
L_dc10: cbw
L_dc11: push ax
L_dc12: call host_put_char
L_dc15: pop bx
L_dc16: mov_load ax,si
L_dc18: sub_load ax,di
L_dc1a: pop si
L_dc1b: pop di
L_dc1c: mov_load sp,bp
L_dc1e: pop bp
L_dc1f: ret

host_put_char:
        push bp
L_dc21: mov_load bp,sp
L_dc23: cmp word [host_local_session],0x0
L_dc28: jnz short L_dc30
L_dc2a: push word [bp+0x4]
L_dc2d: call uart_transmit_byte
L_dc30: mov al,[bp+0x4]
L_dc33: push ax
L_dc34: call host_echo_char
L_dc37: pop bx
L_dc38: mov_load sp,bp
L_dc3a: pop bp
L_dc3b: ret

host_echo_char:
        push bp
L_dc3d: mov_load bp,sp
L_dc3f: push si
L_dc40: push word [screen_bottom_row]
L_dc44: sub_load ax,ax
L_dc46: push ax
L_dc47: mov al,[bp+0x4]
L_dc4a: push ax
L_dc4b: call chat_service_3d94
L_dc4e: add sp,0x6
L_dc51: cmp word [host_echo_to_history],0x0
L_dc56: jz short L_dc67
L_dc58: mov al,[bp+0x4]
L_dc5b: cbw
L_dc5c: push ax
L_dc5d: mov_load si,ax
L_dc5f: call terminal_history_character
L_dc62: push si
L_dc63: call terminal_log_character
L_dc66: pop bx
L_dc67: pop si
L_dc68: mov_load sp,bp
L_dc6a: pop bp
L_dc6b: ret

host_put_string:
        push bp
L_dc6d: mov_load bp,sp
L_dc6f: jmp short L_dc7c
L_dc71: inc word [bp+0x4]
L_dc74: mov al,[bx]
L_dc76: cbw
L_dc77: push ax
L_dc78: call host_put_char
L_dc7b: pop bx
L_dc7c: mov bx,[bp+0x4]
L_dc7f: cmp byte [bx],0x0
L_dc82: jnz short L_dc71
L_dc84: mov_load sp,bp
L_dc86: pop bp
L_dc87: ret

host_echo_string:
        push bp
L_dc89: mov_load bp,sp
L_dc8b: jmp short L_dc97
L_dc8d: inc word [bp+0x4]
L_dc90: mov al,[bx]
L_dc92: push ax
L_dc93: call host_echo_char
L_dc96: pop bx
L_dc97: mov bx,[bp+0x4]
L_dc9a: cmp byte [bx],0x0
L_dc9d: jnz short L_dc8d
L_dc9f: mov_load sp,bp
L_dca1: pop bp
L_dca2: ret

host_read_line:
        push bp
L_dca4: mov_load bp,sp
L_dca6: sub sp,0x2
L_dca9: push di
L_dcaa: push si
L_dcab: mov di,[bp+0x4]
L_dcae: sub_load si,si
L_dcb0: call host_get_key
L_dcb3: mov [bp-0x2],ax
L_dcb6: cmp ax,strict word 0xd
L_dcb9: jz short L_dcff
L_dcbb: cmp ax,strict word 0x8
L_dcbe: jnz short L_dcd0
L_dcc0: or_load si,si
L_dcc2: jng short L_dcb0
L_dcc4: dec si
L_dcc5: dec di
L_dcc6: push word [0x5bd2]
L_dcca: call host_put_string
L_dccd: pop bx
L_dcce: jmp short L_dcb0
L_dcd0: cmp [bp+0x6],si
L_dcd3: jnz short L_dcda
L_dcd5: call host_send_bell
L_dcd8: jmp short L_dcb0
L_dcda: or_load si,si
L_dcdc: jnz short L_dce3
L_dcde: cmp ax,strict word 0x20
L_dce1: jz short L_dcb0
L_dce3: mov al,[bp-0x2]
L_dce6: inc di
L_dce7: mov [di-0x1],al
L_dcea: inc si
L_dceb: cmp word [bp+0x8],0x0
L_dcef: jz short L_dcf6
L_dcf1: mov ax,0x2a
L_dcf4: jmp short L_dcf9
L_dcf6: mov ax,[bp-0x2]
L_dcf9: push ax
L_dcfa: call host_put_char
L_dcfd: jmp short L_dccd
L_dcff: mov byte [di],0x0
L_dd02: mov_load ax,si
L_dd04: pop si
L_dd05: pop di
L_dd06: mov_load sp,bp
L_dd08: pop bp
L_dd09: ret

host_logon_complete:
        call host_send_crlf
L_dd0d: mov word [host_sysop_logon],0x1
L_dd13: sub_load ax,ax
L_dd15: push ax
L_dd16: call aspect_clock_time_format
L_dd19: pop bx
L_dd1a: push ax
L_dd1b: mov ax,0x5b02
L_dd1e: push ax
L_dd1f: call crt_strcpy
L_dd22: pop bx
L_dd23: pop bx
L_dd24: call directory_accounting_date_original
L_dd27: push ax
L_dd28: mov ax,0x5b24
L_dd2b: push ax
L_dd2c: call crt_strcpy
L_dd2f: pop bx
L_dd30: pop bx
L_dd31: mov byte [host_current_time],0x0
L_dd36: call elapsed_timer_start
L_dd39: push word [0x5bea]
L_dd3d: mov ax,0x5ac2
L_dd40: push ax
L_dd41: call crt_strcmp
L_dd44: pop bx
L_dd45: pop bx
L_dd46: or_load ax,ax
L_dd48: jz short L_dd58
L_dd4a: mov word [host_sysop_logon],0x0
L_dd50: mov bx,[host_last_name_ptr]
L_dd54: mov byte [bx-0x1],0x20
L_dd58: mov ax,0x5ac2
L_dd5b: push ax
L_dd5c: mov ax,0x5ae2
L_dd5f: push ax
L_dd60: call crt_strcpy
L_dd63: pop bx
L_dd64: pop bx
L_dd65: mov ax,0x2
L_dd68: push ax
L_dd69: call host_log_event
L_dd6c: pop bx
L_dd6d: mov ax,[config_baud_index]
L_dd70: mov [host_caller_baud_index],ax
L_dd73: mov ax,0x73a0
L_dd76: push ax
L_dd77: call help_resolve
L_dd7a: pop bx
L_dd7b: push ax
L_dd7c: call phone_log_exists
L_dd7f: pop bx
L_dd80: or_load ax,ax
L_dd82: jz short L_dd95
L_dd84: sub_load ax,ax
L_dd86: push ax
L_dd87: mov ax,0x73ab
L_dd8a: push ax
L_dd8b: call help_resolve
L_dd8e: pop bx
L_dd8f: push ax
L_dd90: call host_display_file
L_dd93: pop bx
L_dd94: pop bx
L_dd95: call host_announce_new_mail
L_dd98: jmp near host_status_show_user

host_flush_input:
        push bp
L_dd9c: mov_load bp,sp
L_dd9e: cmp word [uart_rx_count],0x0
L_dda3: jnz short L_ddac
L_dda5: call keyboard_peek
L_dda8: or_load ax,ax
L_ddaa: jz short L_ddbe
L_ddac: call host_reset_idle_timer
L_ddaf: jmp short L_ddb4
L_ddb1: call keyboard_read
L_ddb4: call keyboard_peek
L_ddb7: or_load ax,ax
L_ddb9: jnz short L_ddb1
L_ddbb: call uart_clear_receive_buffer
L_ddbe: mov_load sp,bp
L_ddc0: pop bp
L_ddc1: ret

host_disconnect:
        push word [0x5bf8]
L_ddc6: call host_put_string
L_ddc9: pop bx
L_ddca: cmp word [host_connection_direct],0x0
L_ddcf: jnz short L_ddee
L_ddd1: cmp word [host_local_session],0x0
L_ddd6: jnz short L_ddee
L_ddd8: call uart_carrier_detect
L_dddb: or_load ax,ax
L_dddd: jz short L_ddee
L_dddf: mov ax,0xd
L_dde2: push ax
L_dde3: call ui_tick_delay
L_dde6: mov ax,0x1
L_dde9: push ax
L_ddea: call modem_hangup
L_dded: pop bx
L_ddee: call host_modem_rearm_if_pending
L_ddf1: mov ax,0x2
L_ddf4: push ax
L_ddf5: call host_abort_to_main
L_ddf8: pop bx
L_ddf9: ret

host_prompt_user_name:
        push bp
L_ddfb: mov_load bp,sp
L_ddfd: sub sp,0x2
L_de00: push di
L_de01: push si
L_de02: mov di,0x3f
L_de05: call host_flush_input
L_de08: mov word [bp-0x2],0x0
L_de0d: cmp di,0x59
L_de10: jnz short L_de15
L_de12: jmp near L_df3e
L_de15: inc word [bp-0x2]
L_de18: cmp word [bp-0x2],0x5
L_de1c: jng short L_de21
L_de1e: jmp near L_df3a
L_de21: mov ax,0x1e
L_de24: push ax
L_de25: sub_load ax,ax
L_de27: push ax
L_de28: mov cx,0x5ac2
L_de2b: push cx
L_de2c: call aspect_string_fill
L_de2f: add sp,0x6
L_de32: sub_load si,si
L_de34: inc si
L_de35: cmp si,0x5
L_de38: jng short L_de3d
L_de3a: jmp near L_df3a
L_de3d: push word [0x5bba]
L_de41: call host_put_string
L_de44: pop bx
L_de45: sub_load ax,ax
L_de47: push ax
L_de48: mov ax,0x1e
L_de4b: push ax
L_de4c: mov ax,0x5ac2
L_de4f: push ax
L_de50: call host_read_line
L_de53: add sp,0x6
L_de56: mov ax,0x5ac2
L_de59: push ax
L_de5a: call host_normalize_name_word
L_de5d: pop bx
L_de5e: mov [host_first_name_len],ax
L_de61: cmp ax,strict word 0x1
L_de64: jl short L_de34
L_de66: mov ax,0x5ac2
L_de69: push ax
L_de6a: call crt_strlen
L_de6d: pop bx
L_de6e: mov_load si,ax
L_de70: cmp si,0x1d
L_de73: jnl short L_de7a
L_de75: mov byte [si+0x5ac3],0x0
L_de7a: mov bx,[host_first_name_len]
L_de7e: mov byte [bx+0x5ac2],0x0
L_de83: push word [0x5bea]
L_de87: mov ax,0x5ac2
L_de8a: push ax
L_de8b: call crt_strcmp
L_de8e: pop bx
L_de8f: pop bx
L_de90: or_load ax,ax
L_de92: jz short L_dee9
L_de94: cmp word [host_first_name_len],0x1e
L_de99: jnl short L_dee9
L_de9b: mov ax,[host_first_name_len]
L_de9e: add ax,0x5ac3
L_dea1: mov [host_last_name_ptr],ax
L_dea4: sub_load si,si
L_dea6: jmp short L_dece
L_dea8: inc si
L_dea9: cmp si,0x5
L_deac: jng short L_deb1
L_deae: jmp near L_df3a
L_deb1: push word [0x5bbc]
L_deb5: call host_put_string
L_deb8: pop bx
L_deb9: sub_load ax,ax
L_debb: push ax
L_debc: mov ax,0x1e
L_debf: sub ax,[host_first_name_len]
L_dec3: push ax
L_dec4: push word [host_last_name_ptr]
L_dec8: call host_read_line
L_decb: add sp,0x6
L_dece: push word [host_last_name_ptr]
L_ded2: call host_normalize_name_word
L_ded5: pop bx
L_ded6: mov [host_last_name_len],ax
L_ded9: cmp ax,strict word 0x1
L_dedc: jc short L_dea8
L_dede: mov bx,[host_last_name_ptr]
L_dee2: mov_load si,ax
L_dee4: mov byte [bx+si],0x0
L_dee7: jmp short L_def2
L_dee9: mov ax,[host_first_name_len]
L_deec: add ax,0x5ac2
L_deef: mov [host_last_name_ptr],ax
L_def2: call host_send_crlf
L_def5: mov ax,0x5ac2
L_def8: push ax
L_def9: call host_put_string
L_defc: pop bx
L_defd: mov ax,0x20
L_df00: push ax
L_df01: call host_put_char
L_df04: pop bx
L_df05: push word [host_last_name_ptr]
L_df09: call host_put_string
L_df0c: pop bx
L_df0d: sub_load si,si
L_df0f: inc si
L_df10: cmp si,0x5
L_df13: jg short L_df3a
L_df15: push word [0x5ba8]
L_df19: call host_put_string
L_df1c: pop bx
L_df1d: push word [0x5baa]
L_df21: call host_put_string
L_df24: pop bx
L_df25: mov ax,0x5c7e
L_df28: push ax
L_df29: call host_prompt_choice
L_df2c: pop bx
L_df2d: mov_load di,ax
L_df2f: cmp di,0xd
L_df32: jz short L_df0f
L_df34: call host_send_crlf
L_df37: jmp near L_de0d
L_df3a: sub_load ax,ax
L_df3c: jmp short L_df41
L_df3e: mov ax,0x1
L_df41: pop si
L_df42: pop di
L_df43: mov_load sp,bp
L_df45: pop bp
L_df46: ret

host_check_user_password:
        push bp
L_df48: mov_load bp,sp
L_df4a: sub sp,0x64
L_df4d: push di
L_df4e: push si
L_df4f: mov byte [host_user_level],0xff
L_df54: mov ax,0x73b6
L_df57: push ax
L_df58: mov ax,0x73b8
L_df5b: push ax
L_df5c: call help_resolve
L_df5f: pop bx
L_df60: push ax
L_df61: call crt_fopen
L_df64: pop bx
L_df65: pop bx
L_df66: mov [host_user_file],ax
L_df69: or_load ax,ax
L_df6b: jnz short L_df70
L_df6d: jmp near L_e068
L_df70: jmp near L_e053
L_df73: push bx
L_df74: mov ax,0x50
L_df77: push ax
L_df78: lea ax,[bp-0x64]
L_df7b: push ax
L_df7c: call crt_fgets
L_df7f: add sp,0x6
L_df82: or_load ax,ax
L_df84: jnz short L_df89
L_df86: jmp near L_e060
L_df89: mov si,[host_last_name_ptr]
L_df8d: lea di,[bp-0x64]
L_df90: jmp short L_df99
L_df92: cmp byte [si],0x0
L_df95: jz short L_df9f
L_df97: inc si
L_df98: inc di
L_df99: mov al,[si]
L_df9b: cmp [di],al
L_df9d: jz short L_df92
L_df9f: cmp byte [si],0x0
L_dfa2: jnz short L_dfa9
L_dfa4: cmp byte [di],0x3b
L_dfa7: jz short L_dfac
L_dfa9: jmp near L_e053
L_dfac: mov si,0x5ac2
L_dfaf: jmp short L_dfb7
L_dfb1: cmp byte [si],0x0
L_dfb4: jz short L_dfbe
L_dfb6: inc si
L_dfb7: inc di
L_dfb8: mov al,[si]
L_dfba: cmp [di],al
L_dfbc: jz short L_dfb1
L_dfbe: cmp byte [si],0x0
L_dfc1: jnz short L_dfc8
L_dfc3: cmp byte [di],0x3b
L_dfc6: jz short L_dfcb
L_dfc8: jmp near L_e053
L_dfcb: push word [host_user_file]
L_dfcf: call crt_fclose
L_dfd2: pop bx
L_dfd3: inc di
L_dfd4: mov word [bp-0x8],0x3
L_dfd9: mov [bp-0x6],di
L_dfdc: mov ax,[bp-0x8]
L_dfdf: dec word [bp-0x8]
L_dfe2: or_load ax,ax
L_dfe4: jz short L_e040
L_dfe6: call host_flush_input
L_dfe9: push word [0x5bd4]
L_dfed: call host_put_string
L_dff0: pop bx
L_dff1: mov ax,0x1
L_dff4: push ax
L_dff5: mov ax,0x8
L_dff8: push ax
L_dff9: lea ax,[bp-0x12]
L_dffc: push ax
L_dffd: call host_read_line
L_e000: add sp,0x6
L_e003: lea ax,[bp-0x12]
L_e006: push ax
L_e007: call crt_strupr
L_e00a: pop bx
L_e00b: lea ax,[bp-0x12]
L_e00e: mov [bp-0x2],ax
L_e011: mov ax,[bp-0x6]
L_e014: mov [bp-0x4],ax
L_e017: mov si,[bp-0x2]
L_e01a: mov_load di,ax
L_e01c: jmp short L_e025
L_e01e: cmp byte [si],0x0
L_e021: jz short L_e02b
L_e023: inc si
L_e024: inc di
L_e025: mov al,[si]
L_e027: cmp [di],al
L_e029: jz short L_e01e
L_e02b: cmp byte [si],0x0
L_e02e: jnz short L_dfdc
L_e030: cmp byte [di],0x3b
L_e033: jnz short L_dfdc
L_e035: mov al,[di+0x1]
L_e038: mov [host_user_level],al
L_e03b: mov ax,0x1
L_e03e: jmp short L_e06a
L_e040: mov bx,[host_last_name_ptr]
L_e044: mov byte [bx-0x1],0x20
L_e048: mov ax,0x9
L_e04b: push ax
L_e04c: call host_log_event
L_e04f: pop bx
L_e050: call host_disconnect
L_e053: mov bx,[host_user_file]
L_e057: test byte [bx+0x6],0x10
L_e05b: jnz short L_e060
L_e05d: jmp near L_df73
L_e060: push word [host_user_file]
L_e064: call crt_fclose
L_e067: pop bx
L_e068: sub_load ax,ax
L_e06a: pop si
L_e06b: pop di
L_e06c: mov_load sp,bp
L_e06e: pop bp
L_e06f: ret

host_register_new_user:
        push bp
L_e071: mov_load bp,sp
L_e073: sub sp,0x14
L_e076: push si
L_e077: cmp word [host_new_users_allowed],0x0
L_e07c: jnz short L_e097
L_e07e: cmp word [host_local_session],0x0
L_e083: jnz short L_e097
L_e085: push word [0x5c06]
L_e089: call host_put_string
L_e08c: pop bx
L_e08d: mov byte [host_user_name],0x0
L_e092: sub_load ax,ax
L_e094: jmp near L_e19b
L_e097: cmp word [host_local_session],0x0
L_e09c: jnz short L_e0af
L_e09e: push word [0x5bea]
L_e0a2: mov ax,0x5ac2
L_e0a5: push ax
L_e0a6: call crt_strcmp
L_e0a9: pop bx
L_e0aa: pop bx
L_e0ab: or_load ax,ax
L_e0ad: jz short L_e08d
L_e0af: sub_load si,si
L_e0b1: inc si
L_e0b2: cmp si,0x5
L_e0b5: jg short L_e092
L_e0b7: push word [0x5bb2]
L_e0bb: call host_put_string
L_e0be: pop bx
L_e0bf: mov ax,0x1
L_e0c2: push ax
L_e0c3: mov ax,0x8
L_e0c6: push ax
L_e0c7: lea ax,[bp-0xa]
L_e0ca: push ax
L_e0cb: call host_read_line
L_e0ce: add sp,0x6
L_e0d1: or_load ax,ax
L_e0d3: jz short L_e0b1
L_e0d5: mov ax,0x3b
L_e0d8: push ax
L_e0d9: lea ax,[bp-0xa]
L_e0dc: push ax
L_e0dd: call crt_strchr
L_e0e0: pop bx
L_e0e1: pop bx
L_e0e2: or_load ax,ax
L_e0e4: jnz short L_e0b1
L_e0e6: sub_load si,si
L_e0e8: lea ax,[bp-0xa]
L_e0eb: push ax
L_e0ec: call crt_strupr
L_e0ef: pop bx
L_e0f0: push word [0x5c04]
L_e0f4: call host_put_string
L_e0f7: pop bx
L_e0f8: mov ax,0x1
L_e0fb: push ax
L_e0fc: mov ax,0x8
L_e0ff: push ax
L_e100: lea ax,[bp-0x14]
L_e103: push ax
L_e104: call host_read_line
L_e107: add sp,0x6
L_e10a: lea ax,[bp-0x14]
L_e10d: push ax
L_e10e: call crt_strupr
L_e111: pop bx
L_e112: lea ax,[bp-0x14]
L_e115: push ax
L_e116: lea ax,[bp-0xa]
L_e119: push ax
L_e11a: call crt_strcmp
L_e11d: pop bx
L_e11e: pop bx
L_e11f: or_load ax,ax
L_e121: jnz short L_e0b1
L_e123: cmp word [host_new_user_transfers],0x1
L_e128: sbb_load al,al
L_e12a: and al,0xff
L_e12c: add al,0x31
L_e12e: mov [host_user_level],al
L_e131: mov ax,0x73c3
L_e134: push ax
L_e135: mov ax,0x73c5
L_e138: push ax
L_e139: call help_resolve
L_e13c: pop bx
L_e13d: push ax
L_e13e: call crt_fopen
L_e141: pop bx
L_e142: pop bx
L_e143: mov [host_user_file],ax
L_e146: or_load ax,ax
L_e148: jz short L_e198
L_e14a: push ax
L_e14b: call crt_fclose
L_e14e: pop bx
L_e14f: mov ax,0x73d0
L_e152: push ax
L_e153: call help_resolve
L_e156: pop bx
L_e157: push ax
L_e158: call phone_log_prepare
L_e15b: pop bx
L_e15c: mov ax,0x73db
L_e15f: push ax
L_e160: mov ax,0x73de
L_e163: push ax
L_e164: call help_resolve
L_e167: pop bx
L_e168: push ax
L_e169: call crt_fopen
L_e16c: pop bx
L_e16d: pop bx
L_e16e: mov [host_user_file],ax
L_e171: mov al,[host_user_level]
L_e174: cbw
L_e175: push ax
L_e176: lea ax,[bp-0xa]
L_e179: push ax
L_e17a: mov ax,0x5ac2
L_e17d: push ax
L_e17e: push word [host_last_name_ptr]
L_e182: push word [0x5b92]
L_e186: push word [host_user_file]
L_e18a: call crt_fprintf
L_e18d: add sp,0xc
L_e190: push word [host_user_file]
L_e194: call crt_fclose
L_e197: pop bx
L_e198: mov ax,0x1
L_e19b: pop si
L_e19c: mov_load sp,bp
L_e19e: pop bp
L_e19f: ret

host_modem_rearm_if_pending:
        cmp word [host_modem_rearm_pending],0x0
L_e1a5: jz short L_e1be
L_e1a7: cmp word [host_connection_direct],0x0
L_e1ac: jnz short L_e1be
L_e1ae: call uart_carrier_detect
L_e1b1: or_load ax,ax
L_e1b3: jnz short L_e1be
L_e1b5: call modem_send_autoanswer
L_e1b8: mov word [host_modem_rearm_pending],0x0
L_e1be: ret

host_logon:
        push bp
L_e1c0: mov_load bp,sp
L_e1c2: sub sp,0x34
L_e1c5: push si
L_e1c6: sub_load si,si
L_e1c8: push word [0x5b64]
L_e1cc: call host_status_tag
L_e1cf: pop bx
L_e1d0: push word [0x5bf6]
L_e1d4: call host_put_string
L_e1d7: pop bx
L_e1d8: mov ax,0x1d7c
L_e1db: push ax
L_e1dc: call modem_send_original
L_e1df: pop bx
L_e1e0: lea ax,[bp-0x34]
L_e1e3: push ax
L_e1e4: mov cx,0x1d7c
L_e1e7: push cx
L_e1e8: call aspect_console_decode
L_e1eb: pop bx
L_e1ec: pop bx
L_e1ed: mov al,[0x1d66]
L_e1f0: push ax
L_e1f1: lea ax,[bp-0x34]
L_e1f4: push ax
L_e1f5: call host_strip_char
L_e1f8: pop bx
L_e1f9: pop bx
L_e1fa: lea ax,[bp-0x34]
L_e1fd: push ax
L_e1fe: call host_echo_string
L_e201: pop bx
L_e202: push word [0x5bf6]
L_e206: call host_put_string
L_e209: pop bx
L_e20a: call host_prompt_user_name
L_e20d: or_load ax,ax
L_e20f: jnz short L_e214
L_e211: call host_disconnect
L_e214: call host_check_user_password
L_e217: or_load ax,ax
L_e219: jnz short L_e229
L_e21b: call host_register_new_user
L_e21e: mov_load si,ax
L_e220: or_load si,si
L_e222: jnz short L_e229
L_e224: call host_disconnect
L_e227: jmp short L_e265
L_e229: mov ax,[config_baud_index]
L_e22c: mov [host_caller_baud_index],ax
L_e22f: mov ax,0x5ac2
L_e232: push ax
L_e233: mov ax,0x5ae2
L_e236: push ax
L_e237: call crt_strcpy
L_e23a: pop bx
L_e23b: pop bx
L_e23c: sub_load al,al
L_e23e: mov [0x2c7c],al
L_e241: mov [host_logon_time],al
L_e244: mov [host_logon_date],al
L_e247: mov [host_current_time],al
L_e24a: mov [host_current_date],al
L_e24d: or_load si,si
L_e24f: jz short L_e262
L_e251: sub_load ax,ax
L_e253: push ax
L_e254: mov ax,0x73e9
L_e257: push ax
L_e258: call help_resolve
L_e25b: pop bx
L_e25c: push ax
L_e25d: call host_display_file
L_e260: pop bx
L_e261: pop bx
L_e262: call host_logon_complete
L_e265: pop si
L_e266: mov_load sp,bp
L_e268: pop bp
L_e269: ret
; bytes REA does not decode as code
L_e26a: db 0x57,0x56,0xc7,0x06,0x32,0xe4,0x01,0x00,0xe8,0x26,0xfb,0xff,0x36,0xd6,0x5b,0xe8
        db 0xf0,0xf9,0x5b,0xb8,0x82,0x5c,0x50,0xe8,0x52,0xf9,0x5b,0x8b,0xf8,0xff,0x36,0x94
        db 0x5b,0xe8,0xde,0xf9,0x5b,0xb8,0x86,0x5c,0x50,0xe8,0x40,0xf9,0x5b,0x8b,0xf0,0x0b
        db 0xf6,0x74,0x53,0xe8,0x36,0xf5,0xe8,0xe3,0xf5,0x0b,0xff,0x75,0x0e,0xb8,0x2f,0x1c
        db 0x50,0xe8,0x1e,0x66,0x5b,0xc7,0x06,0x2a,0xe4,0x01,0x00,0x4e,0x75,0x23,0xc7,0x06
        db 0x30,0xe4,0x01,0x00,0xc7,0x06,0x5c,0xe4,0x01,0x00,0xff,0x36,0xea,0x5b,0xb8,0xc2
        db 0x5a,0x50,0xe8,0x99,0x9f,0x5b,0x5b,0xc6,0x06,0x38,0x5b,0x32,0xe8,0x31,0xfa,0xeb
        db 0x0f,0xc7,0x06,0x30,0xe4,0x00,0x00,0xc7,0x06,0x5c,0xe4,0x00,0x00,0xe8,0xd5,0xfe
        db 0xe8,0x0e,0xf2,0x5e,0x5f,0xc3,0xe8,0xcf,0xfa,0x5e,0x5f,0xc3

host_normalize_name_word:
        push bp
L_e2f7: mov_load bp,sp
L_e2f9: sub sp,0x6
L_e2fc: push di
L_e2fd: sub_load di,di
L_e2ff: mov ax,[bp+0x4]
L_e302: mov [bp-0x2],ax
L_e305: push ax
L_e306: call crt_strupr
L_e309: pop bx
L_e30a: mov bx,[bp-0x2]
L_e30d: jmp short L_e31a
L_e30f: cmp byte [bx],0x41
L_e312: jl short L_e319
L_e314: cmp byte [bx],0x5a
L_e317: jng short L_e31f
L_e319: inc bx
L_e31a: cmp byte [bx],0x0
L_e31d: jnz short L_e30f
L_e31f: mov_load dx,bx
L_e321: jmp short L_e339
L_e323: cmp byte [bx],0x41
L_e326: jl short L_e32d
L_e328: cmp byte [bx],0x5a
L_e32b: jng short L_e337
L_e32d: cmp byte [bx],0x27
L_e330: jz short L_e337
L_e332: cmp byte [bx],0x2d
L_e335: jnz short L_e33e
L_e337: inc di
L_e338: inc bx
L_e339: cmp byte [bx],0x0
L_e33c: jnz short L_e323
L_e33e: push dx
L_e33f: push word [bp+0x4]
L_e342: call crt_strcpy
L_e345: pop bx
L_e346: pop bx
L_e347: mov_load ax,di
L_e349: pop di
L_e34a: mov_load sp,bp
L_e34c: pop bp
L_e34d: ret

host_get_key:
        push si
L_e34f: cmp word [host_connection_direct],0x0
L_e354: jnz short L_e36e
L_e356: call uart_carrier_detect
L_e359: or_load ax,ax
L_e35b: jnz short L_e36e
L_e35d: cmp [host_local_session],ax
L_e361: jnz short L_e36e
L_e363: mov ax,0xb
L_e366: push ax
L_e367: call host_log_event
L_e36a: pop bx
L_e36b: call host_disconnect
L_e36e: call keyboard_poll
L_e371: or_load ax,ax
L_e373: jz short L_e383
L_e375: call host_reset_idle_timer
L_e378: call host_local_key_command
L_e37b: mov_load si,ax
L_e37d: or_load si,si
L_e37f: jz short L_e397
L_e381: pop si
L_e382: ret
L_e383: cmp word [uart_rx_count],0x0
L_e388: jz short L_e397
L_e38a: call host_reset_idle_timer
L_e38d: cmp word [host_local_session],0x0
L_e392: jz short L_e39c
L_e394: call uart_clear_receive_buffer
L_e397: call host_check_idle_timeout
L_e39a: jmp short L_e34f
L_e39c: call uart_receive_byte
L_e39f: and ax,strict word 0x7f
L_e3a2: pop si
L_e3a3: ret

host_send_backspaces:
        push bp
L_e3a5: mov_load bp,sp
L_e3a7: jmp short L_e3b1
L_e3a9: push word [0x5bd2]
L_e3ad: call host_put_string
L_e3b0: pop bx
L_e3b1: mov ax,[bp+0x4]
L_e3b4: dec word [bp+0x4]
L_e3b7: or_load ax,ax
L_e3b9: jnz short L_e3a9
L_e3bb: mov_load sp,bp
L_e3bd: pop bp
L_e3be: ret

host_swap_download_paths:
        push bp
L_e3c0: mov_load bp,sp
L_e3c2: sub sp,0x42
L_e3c5: mov ax,0x1ea0
L_e3c8: push ax
L_e3c9: lea cx,[bp-0x42]
L_e3cc: push cx
L_e3cd: call crt_strcpy
L_e3d0: pop bx
L_e3d1: pop bx
L_e3d2: mov ax,0x1db2
L_e3d5: push ax
L_e3d6: mov cx,0x1ea0
L_e3d9: push cx
L_e3da: call crt_strcpy
L_e3dd: pop bx
L_e3de: pop bx
L_e3df: lea ax,[bp-0x42]
L_e3e2: push ax
L_e3e3: mov ax,0x1db2
L_e3e6: push ax
L_e3e7: call crt_strcpy
L_e3ea: pop bx
L_e3eb: pop bx
L_e3ec: mov_load sp,bp
L_e3ee: pop bp
L_e3ef: ret

host_strip_char:
        push bp
L_e3f1: mov_load bp,sp
L_e3f3: push di
L_e3f4: push si
L_e3f5: mov si,[bp+0x4]
L_e3f8: mov_load di,si
L_e3fa: jmp short L_e408
L_e3fc: mov al,[si]
L_e3fe: cmp [bp+0x6],al
L_e401: jz short L_e407
L_e403: inc di
L_e404: mov [di-0x1],al
L_e407: inc si
L_e408: cmp byte [si],0x0
L_e40b: jnz short L_e3fc
L_e40d: mov byte [di],0x0
L_e410: pop si
L_e411: pop di
L_e412: mov_load sp,bp
L_e414: pop bp
L_e415: ret

host_screen_blanker:
        push bp
L_e417: mov_load bp,sp
L_e419: sub sp,0xc
L_e41c: push di
L_e41d: push si
L_e41e: push word [0x5bf0]
L_e422: call crt_strlen
L_e425: pop bx
L_e426: mov [bp-0x4],ax
L_e429: call display_snapshot
L_e42c: mov [bp-0xc],ax
L_e42f: mov [bp-0xa],dx
L_e432: sub_load ax,ax
L_e434: push ax
L_e435: push ax
L_e436: push word [0x7a8c]
L_e43a: call video_fill_cells_at
L_e43d: mov ax,[screen_columns_2]
L_e440: sub ax,[bp-0x4]
L_e443: cwd
L_e444: sub_load ax,dx
L_e446: sar ax,1
L_e448: mov_load si,ax
L_e44a: sub si,0x4
L_e44d: mov word [bp-0x2],0x21d
L_e452: mov di,[bp-0x2]
L_e455: jmp short L_e491
L_e457: call host_caller_present
L_e45a: or_load ax,ax
L_e45c: jnz short L_e498
L_e45e: cmp di,0x24
L_e461: jng short L_e489
L_e463: push ax
L_e464: push si
L_e465: push word [bp-0x4]
L_e468: call video_fill_cells_at
L_e46b: add si,0x100
L_e46f: cmp [0x7a84],si
L_e473: jnc short L_e479
L_e475: and si,0xff
L_e479: push si
L_e47a: push word [0x1f6e]
L_e47e: push word [0x5bf0]
L_e482: call ui_write_string
L_e485: sub_load di,di
L_e487: jmp short L_e491
L_e489: mov ax,0x1
L_e48c: push ax
L_e48d: call ui_tick_delay
L_e490: inc di
L_e491: call keyboard_peek
L_e494: or_load ax,ax
L_e496: jz short L_e457
L_e498: call keyboard_peek
L_e49b: or_load ax,ax
L_e49d: jz short L_e4a2
L_e49f: call keyboard_read
L_e4a2: push word [bp-0xa]
L_e4a5: push word [bp-0xc]
L_e4a8: call keymap_restore_screen
L_e4ab: pop si
L_e4ac: pop di
L_e4ad: mov_load sp,bp
L_e4af: pop bp
L_e4b0: ret

host_caller_present:
        cmp word [host_connection_direct],0x0
L_e4b6: jnz short L_e4c3
L_e4b8: call uart_carrier_detect
L_e4bb: or_load ax,ax
L_e4bd: jz short L_e4ca
L_e4bf: mov ax,0x1
L_e4c2: ret
L_e4c3: cmp word [uart_rx_count],0x0
L_e4c8: jmp short L_e4bd
L_e4ca: sub_load ax,ax
L_e4cc: ret

host_send_bell:
        cmp word [host_local_session],0x0
L_e4d2: jnz short L_e4db
L_e4d4: mov ax,0x7
L_e4d7: push ax
L_e4d8: call uart_transmit_byte
L_e4db: ret

host_print_connect_times:
        push bp
L_e4dd: mov_load bp,sp
L_e4df: push word [0x5bec]
L_e4e3: call host_put_string
L_e4e6: pop bx
L_e4e7: mov ax,0x5b02
L_e4ea: push ax
L_e4eb: call host_put_string
L_e4ee: pop bx
L_e4ef: push word [0x5bee]
L_e4f3: call host_put_string
L_e4f6: pop bx
L_e4f7: call host_update_time_strings
L_e4fa: mov ax,0x5b0e
L_e4fd: push ax
L_e4fe: call host_put_string
L_e501: pop bx
L_e502: cmp word [bp+0x4],0x0
L_e506: jnz short L_e50d
L_e508: mov byte [host_current_time],0x0
L_e50d: mov ax,0x5c8a
L_e510: push ax
L_e511: call host_put_string
L_e514: pop bx
L_e515: mov ax,0x2c7c
L_e518: push ax
L_e519: call host_put_string
L_e51c: pop bx
L_e51d: mov_load sp,bp
L_e51f: pop bp
L_e520: ret
; bytes REA does not decode as code
L_e521: db 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
