; Recovered PCPlus 2.01 overlay 10: Host mode entry, wait-for-call and command handlers; first variant of the e530 window (docs/FEATURES.md F14).
; Not original source: an exact, editable re-expression of original PCPlus 2.01
; bytes (SHA-256 6401ccfddaf3aa5fe923ddeb5a76423b9216880dff6be2891e38ffcce8716904).
; Region: overlay 10, CS-relative [0xe530, 0xf0b0), file offset 83344, 2944 bytes.
; Names are analyst annotations (reconstruction/symbols.json for resident services);
; ext_XXXX are unnamed services outside this range.
BITS 16
CPU 8086
ORG 0xe530
%define directory_dial_reconfigure 0x03a7
%define terminal_clear_home 0x24e2
%define ui_status_message 0x3226
%define help_resolve 0x353d
%define phone_log_exists 0x3673
%define transfer_file_exists_in_dir 0x369a
%define directory_accounting_date_original 0x36d4
%define pcplus_flow_bell 0x3778
%define ui_wait_two_seconds 0x379e
%define ui_window_clear_draw 0x406f
%define meta_keys_program_service 0x433d
%define keyboard_service_46ba 0x46ba
%define phone_log_prepare 0x48a1
%define modem_send_original 0x48cc
%define aspect_clock_time_format 0x498b
%define modem_response_match_original 0x4a1d
%define host_abort_to_main 0x5933
%define dos_find_first 0x5b54
%define dos_find_next 0x5b68
%define keyboard_read 0x64fe
%define keyboard_poll 0x6530
%define ui_tick_delay 0x6b98
%define aspect_console_wait_second 0x6bb6
%define ui_write_string 0x6bf0
%define text_write_packed 0x6cb4
%define cursor_shape_show 0x6dca
%define cursor_shape_hide 0x6e5a
%define bios_read_tick_count 0x77fe
%define video_cell_offset 0x79c0
%define aspect_serial_upper_byte 0x8252
%define crt_strcpy 0x8268
%define crt_sprintf 0x82b6
%define crt_fclose 0x8318
%define crt_fopen 0x841a
%define crt_strcat 0x8bea
%define crt_strchr 0x8c2a
%define crt_getenv 0x8e12
%define crt_unlink 0x9086
%define crt_filelength 0x9580
%define aspect_string_fill 0x9736
%define crt_fprintf 0x9786
%define native_long_divide_value 0x9a1a
%define uart_carrier_detect 0xaa5c
%define uart_receive_byte 0xaa65
%define uart_transmit_string 0xabac
%define uart_clear_receive_buffer 0xabca
%define uart_set_baud_divisor 0xac27
%define host_waiting_key_command 0xd129
%define host_chat_mode 0xd166
%define host_reset_idle_timer 0xd35d
%define host_pause_if_menu_file 0xd482
%define host_print_goodbye 0xd4a1
%define host_read_key_in_set 0xd5e4
%define host_log_event 0xd610
%define host_status_tag 0xd7c0
%define host_send_crlf 0xd7d6
%define host_more_prompt 0xd7df
%define host_send_number 0xd7fc
%define host_refresh_status_line 0xd81b
%define host_status_show_baud 0xd886
%define host_draw_status_line 0xd8b1
%define host_display_file 0xd902
%define host_ask_hangup_line 0xda22
%define host_redirect_console 0xdb0a
%define host_select_protocol 0xdb42
%define host_check_ctrl_c 0xdb9e
%define host_put_string 0xdc6c
%define host_echo_string 0xdc88
%define host_read_line 0xdca3
%define host_flush_input 0xdd9b
%define host_disconnect 0xddc2
%define host_modem_rearm_if_pending 0xe1a0
%define host_get_key 0xe34e
%define host_swap_download_paths 0xe3bf
%define host_screen_blanker 0xe416
%define host_caller_present 0xe4b1
%define host_print_connect_times 0xe4dc
%define config_port_index 0x1b84 ; DS global
%define config_baud_index 0x1b86 ; DS global
%define config_duplex 0x1d1a ; DS global
%define config_alarm_time 0x1d42 ; DS global
%define status_line_hidden 0x1d46 ; DS global
%define host_connection_direct 0x1d78 ; DS global
%define host_detect_connect_speed 0x1d7a ; DS global
%define transfer_window 0x1f76 ; DS global
%define external_protocol_types 0x2038 ; DS global
%define help_context 0x397a ; DS global
%define host_mode_active 0x3986 ; DS global
%define transfer_protocol 0x3996 ; DS global
%define transfer_buffer 0x39c0 ; DS global
%define host_remote_shutdown 0x5ab8 ; DS global
%define host_menu_lines 0x5abc ; DS global
%define host_page_lines 0x5ac0 ; DS global
%define host_user_name 0x5ac2 ; DS global
%define host_last_caller_name 0x5ae2 ; DS global
%define host_logon_time 0x5b02 ; DS global
%define host_current_time 0x5b0e ; DS global
%define host_elapsed_text 0x5b1a ; DS global
%define host_user_level 0x5b38 ; DS global
%define crt_dos_version 0x7b24 ; DS global
%define uart_rx_count 0x8e20 ; DS global
%define uart_msr_port 0x8ffe ; DS global
%define host_user_file 0xe420 ; DS global
%define host_log_file 0xe422 ; DS global
%define host_display_file_handle 0xe424 ; DS global
%define host_msg_text_buf 0xe426 ; DS global
%define host_modem_rearm_pending 0xe42a ; DS global
%define host_saved_duplex 0xe42e ; DS global
%define host_local_session 0xe432 ; DS global
%define host_keep_line 0xe436 ; DS global
%define host_menu_file_present 0xe44e ; DS global
%define host_saved_baud_index 0xe456 ; DS global
%define host_caller_baud_index 0xe458 ; DS global
%define host_log_disabled 0xe45c ; DS global
%define host_message_count 0xe6e8 ; DS global
%define host_message_base_open 0xe6ea ; DS global
%define host_msg_file 0xe6ec ; DS global
%define host_hdr_file 0xe6ee ; DS global
%include "encodings.inc"
%include "lift.inc"

; bytes REA does not decode as code
L_e530: db 0xc3

host_open_message_base:
        mov word [transfer_buffer],0x9062
L_e537: mov word [host_message_base_open],0x1
L_e53d: mov ax,0x73f4
L_e540: push ax
L_e541: call host_open_hdr_file
L_e544: pop bx
L_e545: or_load ax,ax
L_e547: jnz short L_e56f
L_e549: mov ax,0x73f8
L_e54c: push ax
L_e54d: call host_open_hdr_file
L_e550: pop bx
L_e551: or_load ax,ax
L_e553: jz short L_e561
L_e555: mov ax,0x73fa
L_e558: push ax
L_e559: call host_open_hdr_file
L_e55c: pop bx
L_e55d: or_load ax,ax
L_e55f: jnz short L_e56f
L_e561: push word [0x5d2a]
L_e565: call host_echo_string
L_e568: pop bx
L_e569: mov word [host_message_base_open],0x0
L_e56f: mov ax,0x73fe
L_e572: push ax
L_e573: call host_open_msg_file
L_e576: pop bx
L_e577: or_load ax,ax
L_e579: jnz short L_e5a1
L_e57b: mov ax,0x7402
L_e57e: push ax
L_e57f: call host_open_msg_file
L_e582: pop bx
L_e583: or_load ax,ax
L_e585: jz short L_e593
L_e587: mov ax,0x7404
L_e58a: push ax
L_e58b: call host_open_msg_file
L_e58e: pop bx
L_e58f: or_load ax,ax
L_e591: jnz short L_e5a1
L_e593: push word [0x5d2c]
L_e597: call host_echo_string
L_e59a: pop bx
L_e59b: mov word [host_message_base_open],0x0
L_e5a1: mov ax,[transfer_buffer]
L_e5a4: add ah,0x2
L_e5a7: mov [host_msg_text_buf],ax
L_e5aa: cmp word [host_message_base_open],0x0
L_e5af: jz short L_e5ce
L_e5b1: mov ax,0x80
L_e5b4: cwd
L_e5b5: push dx
L_e5b6: push ax
L_e5b7: mov bx,[host_hdr_file]
L_e5bb: mov al,[bx+0x7]
L_e5be: sub_load ah,ah
L_e5c0: push ax
L_e5c1: call crt_filelength
L_e5c4: pop bx
L_e5c5: push dx
L_e5c6: push ax
L_e5c7: call native_long_divide_value
L_e5ca: mov [host_message_count],ax
L_e5cd: ret
L_e5ce: call ui_wait_two_seconds
L_e5d1: ret

host_close_message_base:
        push word [host_msg_file]
L_e5d6: call crt_fclose
L_e5d9: pop bx
L_e5da: push word [host_hdr_file]
L_e5de: call crt_fclose
L_e5e1: pop bx
L_e5e2: ret

host_open_hdr_file:
        push bp
L_e5e4: mov_load bp,sp
L_e5e6: push word [bp+0x4]
L_e5e9: mov ax,0x7408
L_e5ec: push ax
L_e5ed: call help_resolve
L_e5f0: pop bx
L_e5f1: push ax
L_e5f2: call crt_fopen
L_e5f5: pop bx
L_e5f6: pop bx
L_e5f7: mov [host_hdr_file],ax
L_e5fa: or_load ax,ax
L_e5fc: jz short L_e601
L_e5fe: mov ax,0x1
L_e601: mov_load sp,bp
L_e603: pop bp
L_e604: ret

host_open_msg_file:
        push bp
L_e606: mov_load bp,sp
L_e608: push word [bp+0x4]
L_e60b: mov ax,0x7413
L_e60e: push ax
L_e60f: call help_resolve
L_e612: pop bx
L_e613: push ax
L_e614: call crt_fopen
L_e617: pop bx
L_e618: pop bx
L_e619: mov [host_msg_file],ax
L_e61c: or_load ax,ax
L_e61e: jz short L_e623
L_e620: mov ax,0x1
L_e623: mov_load sp,bp
L_e625: pop bp
L_e626: ret

host_mode_enter:
        mov ax,[config_alarm_time]
L_e62a: mov [0xe428],ax
L_e62d: mov ax,[config_duplex]
L_e630: mov [host_saved_duplex],ax
L_e633: mov ax,[external_protocol_types+6]
L_e636: mov [0xe450],ax
L_e639: mov word [host_modem_rearm_pending],0x1
L_e63f: mov ax,0x1
L_e642: mov [external_protocol_types+6],ax
L_e645: mov [host_mode_active],ax
L_e648: mov word [help_context],0xe
L_e64e: cmp word [host_remote_shutdown],0x0
L_e653: jnz short L_e65b
L_e655: mov ax,[config_baud_index]
L_e658: mov [host_saved_baud_index],ax
L_e65b: mov word [host_log_file],0x0
L_e661: sub_load al,al
L_e663: mov [host_last_caller_name],al
L_e666: mov [host_user_name],al
L_e669: mov [host_elapsed_text],al
L_e66c: mov [host_current_time],al
L_e66f: mov [host_logon_time],al
L_e672: mov ax,[config_baud_index]
L_e675: mov [host_caller_baud_index],ax
L_e678: mov ax,0x1e
L_e67b: push ax
L_e67c: sub_load ax,ax
L_e67e: mov [host_remote_shutdown],ax
L_e681: mov [host_log_disabled],ax
L_e684: mov [config_duplex],ax
L_e687: mov [config_alarm_time],ax
L_e68a: mov [host_keep_line],ax
L_e68d: push ax
L_e68e: mov ax,0x5ac2
L_e691: push ax
L_e692: call aspect_string_fill
L_e695: add sp,0x6
L_e698: call host_swap_download_paths
L_e69b: mov ax,[status_line_hidden]
L_e69e: mov [0xe454],ax
L_e6a1: or_load ax,ax
L_e6a3: jz short L_e6a8
L_e6a5: call keyboard_service_46ba
L_e6a8: call host_draw_status_line
L_e6ab: push word [0x5b60]
L_e6af: call host_status_tag
L_e6b2: pop bx
L_e6b3: call host_reset_idle_timer
L_e6b6: call host_modem_rearm_if_pending
L_e6b9: call cursor_shape_show
L_e6bc: sub_load ax,ax
L_e6be: push ax
L_e6bf: call host_log_event
L_e6c2: pop bx
L_e6c3: call host_open_message_base
L_e6c6: jmp near uart_clear_receive_buffer

host_mode_exit:
        mov ax,[0xe428]
L_e6cc: mov [config_alarm_time],ax
L_e6cf: mov ax,[host_saved_duplex]
L_e6d2: mov [config_duplex],ax
L_e6d5: mov ax,[0xe450]
L_e6d8: mov [external_protocol_types+6],ax
L_e6db: push word [0x5b62]
L_e6df: call host_status_tag
L_e6e2: pop bx
L_e6e3: mov ax,0x741e
L_e6e6: push ax
L_e6e7: call host_echo_string
L_e6ea: pop bx
L_e6eb: cmp word [host_remote_shutdown],0x0
L_e6f0: jnz short L_e738
L_e6f2: mov ax,[config_baud_index]
L_e6f5: cmp [host_saved_baud_index],ax
L_e6f9: jz short L_e71b
L_e6fb: cmp word [host_keep_line],0x0
L_e700: jnz short L_e71b
L_e702: mov bx,[host_saved_baud_index]
L_e706: mov [config_baud_index],bx
L_e70a: shl bx,1
L_e70c: shl bx,1
L_e70e: push word [bx+0x3272]
L_e712: push word [bx+0x3270]
L_e716: call uart_set_baud_divisor
L_e719: pop bx
L_e71a: pop bx
L_e71b: cmp word [host_connection_direct],0x0
L_e720: jnz short L_e738
L_e722: call uart_carrier_detect
L_e725: or_load ax,ax
L_e727: jnz short L_e738
L_e729: mov ax,0x1c2f
L_e72c: push ax
L_e72d: call modem_send_original
L_e730: pop bx
L_e731: mov ax,0x9
L_e734: push ax
L_e735: call ui_tick_delay
L_e738: call host_swap_download_paths
L_e73b: mov ax,0x1
L_e73e: push ax
L_e73f: call host_log_event
L_e742: pop bx
L_e743: call host_close_message_base
L_e746: push word [host_user_file]
L_e74a: call crt_fclose
L_e74d: pop bx
L_e74e: push word [host_display_file_handle]
L_e752: call crt_fclose
L_e755: pop bx
L_e756: call cursor_shape_show
L_e759: mov word [host_mode_active],0x0
L_e75f: call uart_clear_receive_buffer
L_e762: cmp word [0xe454],0x0
L_e767: jz short L_e76c
L_e769: call keyboard_service_46ba
L_e76c: ret

host_wait_for_call:
        cmp word [host_connection_direct],0x0
L_e772: jnz short L_e7a4
L_e774: call uart_carrier_detect
L_e777: or_load ax,ax
L_e779: jnz short L_e7a7
L_e77b: mov ax,[config_baud_index]
L_e77e: cmp [host_saved_baud_index],ax
L_e782: jz short L_e793
L_e784: mov ax,[host_saved_baud_index]
L_e787: mov [config_baud_index],ax
L_e78a: call directory_dial_reconfigure
L_e78d: mov word [host_modem_rearm_pending],0x1
L_e793: call host_modem_rearm_if_pending
L_e796: call aspect_console_wait_second
L_e799: call host_flush_input
L_e79c: call host_waiting_screen
L_e79f: call host_detect_connect_baud
L_e7a2: jmp short L_e7a7
L_e7a4: call host_waiting_screen
L_e7a7: call host_status_show_baud
L_e7aa: jmp near host_reset_idle_timer

host_cmd_shell:
        push bp
L_e7ae: mov_load bp,sp
L_e7b0: sub sp,0x6
L_e7b3: push si
L_e7b4: call host_shell_check_port
L_e7b7: or_load ax,ax
L_e7b9: jnz short L_e7be
L_e7bb: jmp near L_e850
L_e7be: cmp word [host_local_session],0x0
L_e7c3: jz short L_e7d0
L_e7c5: sub_load ax,ax
L_e7c7: push ax
L_e7c8: call host_local_shell
L_e7cb: pop bx
L_e7cc: sub_load si,si
L_e7ce: jmp short L_e819
L_e7d0: cmp word [host_connection_direct],0x0
L_e7d5: jnz short L_e802
L_e7d7: cmp word [0x2072],0x0
L_e7dc: jz short L_e802
L_e7de: push word [uart_msr_port]
L_e7e2: mov ax,0x7421
L_e7e5: push ax
L_e7e6: lea ax,[bp-0x6]
L_e7e9: push ax
L_e7ea: call crt_sprintf
L_e7ed: add sp,0x6
L_e7f0: sub_load ax,ax
L_e7f2: push ax
L_e7f3: push ax
L_e7f4: push ax
L_e7f5: lea ax,[bp-0x6]
L_e7f8: push ax
L_e7f9: mov ax,0x7425
L_e7fc: push ax
L_e7fd: call help_resolve
L_e800: jmp short L_e80f
L_e802: sub_load ax,ax
L_e804: push ax
L_e805: push ax
L_e806: push ax
L_e807: push ax
L_e808: mov ax,0x7432
L_e80b: push ax
L_e80c: call crt_getenv
L_e80f: pop bx
L_e810: push ax
L_e811: call meta_keys_program_service
L_e814: add sp,0xa
L_e817: mov_load si,ax
L_e819: call host_reset_idle_timer
L_e81c: call host_open_message_base
L_e81f: cmp word [host_local_session],0x0
L_e824: jnz short L_e831
L_e826: mov ax,0x743a
L_e829: push ax
L_e82a: call host_redirect_console
L_e82d: pop bx
L_e82e: call directory_dial_reconfigure
L_e831: call host_refresh_status_line
L_e834: or_load si,si
L_e836: jz short L_e84d
L_e838: push word [0x5bdc]
L_e83c: call host_put_string
L_e83f: pop bx
L_e840: push si
L_e841: call host_send_number
L_e844: pop bx
L_e845: push word [0x5bde]
L_e849: call host_put_string
L_e84c: pop bx
L_e84d: call host_send_crlf
L_e850: pop si
L_e851: mov_load sp,bp
L_e853: pop bp
L_e854: ret

host_local_shell:
        push bp
L_e856: mov_load bp,sp
L_e858: cmp word [bp+0x4],0x0
L_e85c: jz short L_e866
L_e85e: push word [0x5be4]
L_e862: call host_put_string
L_e865: pop bx
L_e866: call host_close_message_base
L_e869: mov ax,0x1
L_e86c: push ax
L_e86d: sub_load ax,ax
L_e86f: push ax
L_e870: push ax
L_e871: sub_load cx,cx
L_e873: push cx
L_e874: mov cx,0x743e
L_e877: push cx
L_e878: call crt_getenv
L_e87b: pop bx
L_e87c: push ax
L_e87d: call meta_keys_program_service
L_e880: mov_load sp,bp
L_e882: call host_open_message_base
L_e885: cmp word [bp+0x4],0x0
L_e889: jz short L_e893
L_e88b: push word [0x5be6]
L_e88f: call host_put_string
L_e892: pop bx
L_e893: mov_load sp,bp
L_e895: pop bp
L_e896: ret

host_cmd_abort_host:
        call uart_clear_receive_buffer
L_e89a: push word [0x5bda]
L_e89e: call host_put_string
L_e8a1: pop bx
L_e8a2: call host_get_key
L_e8a5: push ax
L_e8a6: call aspect_serial_upper_byte
L_e8a9: pop bx
L_e8aa: cmp ax,strict word 0x59
L_e8ad: jnz short L_e8e9
L_e8af: cmp word [host_local_session],0x0
L_e8b4: jnz short L_e8bc
L_e8b6: mov word [host_remote_shutdown],0x1
L_e8bc: mov ax,0x5
L_e8bf: push ax
L_e8c0: call host_log_event
L_e8c3: pop bx
L_e8c4: push word [0x5bc2]
L_e8c8: call host_put_string
L_e8cb: pop bx
L_e8cc: call aspect_console_wait_second
L_e8cf: push word [0x5bf6]
L_e8d3: call uart_transmit_string
L_e8d6: mov ax,0x1
L_e8d9: push ax
L_e8da: call host_ask_hangup_line
L_e8dd: pop bx
L_e8de: mov [host_keep_line],ax
L_e8e1: mov ax,0x1
L_e8e4: push ax
L_e8e5: call host_abort_to_main
L_e8e8: pop bx
L_e8e9: ret

host_cmd_none:
        ret

host_cmd_files:
        push bp
L_e8ec: mov_load bp,sp
L_e8ee: sub sp,0x44
L_e8f1: push di
L_e8f2: push si
L_e8f3: mov ax,0x7446
L_e8f6: push ax
L_e8f7: call help_resolve
L_e8fa: pop bx
L_e8fb: push ax
L_e8fc: call phone_log_exists
L_e8ff: pop bx
L_e900: mov_load si,ax
L_e902: cmp byte [host_user_level],0x32
L_e907: jz short L_e90d
L_e909: or_load si,si
L_e90b: jnz short L_e920
L_e90d: call host_send_crlf
L_e910: mov ax,0x2cb0
L_e913: push ax
L_e914: call host_put_string
L_e917: pop bx
L_e918: mov ax,0x7451
L_e91b: push ax
L_e91c: call host_put_string
L_e91f: pop bx
L_e920: cmp byte [host_user_level],0x32
L_e925: jnz short L_e94e
L_e927: sub_load ax,ax
L_e929: push ax
L_e92a: mov cx,0x40
L_e92d: push cx
L_e92e: lea cx,[bp-0x44]
L_e931: push cx
L_e932: call host_read_line
L_e935: add sp,0x6
L_e938: or_load ax,ax
L_e93a: jz short L_e941
L_e93c: lea ax,[bp-0x44]
L_e93f: jmp short L_e944
L_e941: mov ax,0x7456
L_e944: push ax
L_e945: mov ax,0xce6a
L_e948: push ax
L_e949: call crt_strcpy
L_e94c: jmp short L_e9ad
L_e94e: or_load si,si
L_e950: jz short L_e964
L_e952: mov ax,0x1
L_e955: push ax
L_e956: mov ax,0x745a
L_e959: push ax
L_e95a: call help_resolve
L_e95d: pop bx
L_e95e: push ax
L_e95f: call host_display_file
L_e962: jmp short L_e9ad
L_e964: mov ax,0x1de5
L_e967: push ax
L_e968: mov ax,0xce6a
L_e96b: push ax
L_e96c: call crt_strcpy
L_e96f: pop bx
L_e970: pop bx
L_e971: sub_load ax,ax
L_e973: push ax
L_e974: mov cx,0xd
L_e977: push cx
L_e978: lea cx,[bp-0x44]
L_e97b: push cx
L_e97c: call host_read_line
L_e97f: add sp,0x6
L_e982: or_load ax,ax
L_e984: jz short L_e9a2
L_e986: mov ax,0x5c
L_e989: push ax
L_e98a: lea ax,[bp-0x44]
L_e98d: push ax
L_e98e: call crt_strchr
L_e991: pop bx
L_e992: pop bx
L_e993: or_load ax,ax
L_e995: jnz short L_e9af
L_e997: cmp byte [bp-0x43],0x3a
L_e99b: jz short L_e9af
L_e99d: lea ax,[bp-0x44]
L_e9a0: jmp short L_e9a5
L_e9a2: mov ax,0x7465
L_e9a5: push ax
L_e9a6: mov ax,0xce6a
L_e9a9: push ax
L_e9aa: call crt_strcat
L_e9ad: pop bx
L_e9ae: pop bx
L_e9af: cmp byte [host_user_level],0x32
L_e9b4: jz short L_e9bd
L_e9b6: or_load si,si
L_e9b8: jz short L_e9bd
L_e9ba: jmp near L_ea3f
L_e9bd: mov di,[host_page_lines]
L_e9c1: dec di
L_e9c2: mov si,0x1
L_e9c5: push si
L_e9c6: call dos_find_first
L_e9c9: pop bx
L_e9ca: or_load ax,ax
L_e9cc: jz short L_ea2c
L_e9ce: push word [0x5c9c]
L_e9d2: call host_put_string
L_e9d5: pop bx
L_e9d6: mov [bp-0x2],di
L_e9d9: cmp byte [0xce4d],0x3c
L_e9de: jz short L_ea01
L_e9e0: mov ax,0xce3e
L_e9e3: push ax
L_e9e4: call host_put_string
L_e9e7: pop bx
L_e9e8: call host_send_crlf
L_e9eb: call host_check_ctrl_c
L_e9ee: or_load ax,ax
L_e9f0: jnz short L_ea0d
L_e9f2: inc si
L_e9f3: cmp_load si,di
L_e9f5: jnz short L_ea01
L_e9f7: sub_load si,si
L_e9f9: call host_more_prompt
L_e9fc: cmp ax,strict word 0x3
L_e9ff: jz short L_ea0d
L_ea01: mov ax,0x2
L_ea04: push ax
L_ea05: call dos_find_next
L_ea08: pop bx
L_ea09: or_load ax,ax
L_ea0b: jnz short L_e9d9
L_ea0d: or_load si,si
L_ea0f: jng short L_ea3f
L_ea11: cmp word [host_menu_file_present],0x0
L_ea16: jnz short L_ea24
L_ea18: mov ax,[host_page_lines]
L_ea1b: sub ax,[host_menu_lines]
L_ea1f: dec ax
L_ea20: cmp_load ax,si
L_ea22: jnl short L_ea3f
L_ea24: call host_send_crlf
L_ea27: call host_more_prompt
L_ea2a: jmp short L_ea3f
L_ea2c: push word [0x5bf8]
L_ea30: call host_put_string
L_ea33: pop bx
L_ea34: push word [0x5bb8]
L_ea38: call host_put_string
L_ea3b: pop bx
L_ea3c: call host_pause_if_menu_file
L_ea3f: pop si
L_ea40: pop di
L_ea41: mov_load sp,bp
L_ea43: pop bp
L_ea44: ret

host_cmd_goodbye:
        mov ax,0x3
L_ea48: push ax
L_ea49: call host_log_event
L_ea4c: pop bx
L_ea4d: cmp word [0x1e1a],0x2
L_ea52: jnz short L_ea69
L_ea54: cmp word [host_local_session],0x0
L_ea59: jnz short L_ea69
L_ea5b: mov word [host_keep_line],0x1
L_ea61: mov ax,0x2
L_ea64: push ax
L_ea65: call host_abort_to_main
L_ea68: pop bx
L_ea69: call host_print_goodbye
L_ea6c: jmp near host_disconnect

host_cmd_help:
        mov ax,0x1
L_ea72: push ax
L_ea73: mov ax,0x7469
L_ea76: push ax
L_ea77: call help_resolve
L_ea7a: pop bx
L_ea7b: push ax
L_ea7c: call host_display_file
L_ea7f: pop bx
L_ea80: pop bx
L_ea81: or_load ax,ax
L_ea83: jnz short L_ea90
L_ea85: push word [0x5bd0]
L_ea89: call host_put_string
L_ea8c: pop bx
L_ea8d: call host_pause_if_menu_file
L_ea90: ret

host_cmd_page_sysop:
        push si
L_ea92: cmp word [host_local_session],0x0
L_ea97: jz short L_eaa3
L_ea99: push word [0x5bc0]
L_ea9d: call host_put_string
L_eaa0: pop bx
L_eaa1: pop si
L_eaa2: ret
L_eaa3: mov ax,0x6
L_eaa6: push ax
L_eaa7: call host_log_event
L_eaaa: pop bx
L_eaab: call host_flush_input
L_eaae: push word [0x5ba2]
L_eab2: call host_put_string
L_eab5: pop bx
L_eab6: push word [0x5b5e]
L_eaba: call host_status_tag
L_eabd: pop bx
L_eabe: call aspect_console_wait_second
L_eac1: call host_reset_idle_timer
L_eac4: sub_load si,si
L_eac6: cmp si,0xa
L_eac9: jnl short L_eb04
L_eacb: call pcplus_flow_bell
L_eace: call keyboard_poll
L_ead1: or_load ax,ax
L_ead3: jnz short L_eaef
L_ead5: cmp [uart_rx_count],ax
L_ead9: jz short L_eae6
L_eadb: call host_reset_idle_timer
L_eade: call uart_receive_byte
L_eae1: cmp ax,strict word 0x3
L_eae4: jz short L_eb04
L_eae6: call aspect_console_wait_second
L_eae9: call host_reset_idle_timer
L_eaec: inc si
L_eaed: jmp short L_eac6
L_eaef: call keyboard_read
L_eaf2: cmp ax,0x3b00
L_eaf5: jnz short L_eb04
L_eaf7: push word [0x5b66]
L_eafb: call host_status_tag
L_eafe: pop bx
L_eaff: call host_chat_mode
L_eb02: pop si
L_eb03: ret
L_eb04: push word [0x5b66]
L_eb08: call host_status_tag
L_eb0b: pop bx
L_eb0c: push word [0x5ba4]
L_eb10: call host_put_string
L_eb13: pop bx
L_eb14: call host_pause_if_menu_file
L_eb17: pop si
L_eb18: ret

host_cmd_time:
        sub_load ax,ax
L_eb1b: push ax
L_eb1c: call host_print_connect_times
L_eb1f: pop bx
L_eb20: jmp near host_pause_if_menu_file

host_shell_check_port:
        push bp
L_eb24: mov_load bp,sp
L_eb26: sub sp,0x2
L_eb29: push si
L_eb2a: cmp word [host_local_session],0x0
L_eb2f: jnz short L_eb97
L_eb31: cmp word [config_port_index],0x0
L_eb36: jnz short L_eb3d
L_eb38: mov ax,0x7474
L_eb3b: jmp short L_eb79
L_eb3d: cmp word [config_port_index],0x1
L_eb42: jnz short L_eb49
L_eb44: mov ax,0x7479
L_eb47: jmp short L_eb79
L_eb49: cmp byte [crt_dos_version],0x3
L_eb4e: jc short L_eb83
L_eb50: jnz short L_eb59
L_eb52: cmp byte [crt_dos_version+1],0x1e
L_eb57: jc short L_eb83
L_eb59: cmp word [config_port_index],0x3
L_eb5e: jg short L_eb83
L_eb60: cmp word [config_port_index],0x2
L_eb65: jnz short L_eb6c
L_eb67: mov ax,0x747e
L_eb6a: jmp short L_eb79
L_eb6c: mov si,[bp-0x2]
L_eb6f: cmp word [config_port_index],0x3
L_eb74: jnz short L_eb80
L_eb76: mov ax,0x7483
L_eb79: push ax
L_eb7a: call host_redirect_console
L_eb7d: pop bx
L_eb7e: mov_load si,ax
L_eb80: inc si
L_eb81: jnz short L_eb8f
L_eb83: push word [0x5b98]
L_eb87: call host_put_string
L_eb8a: pop bx
L_eb8b: sub_load ax,ax
L_eb8d: jmp short L_eba5
L_eb8f: push word [0x5b6c]
L_eb93: call ui_status_message
L_eb96: pop bx
L_eb97: mov ax,0x4
L_eb9a: push ax
L_eb9b: call host_log_event
L_eb9e: pop bx
L_eb9f: call host_close_message_base
L_eba2: mov ax,0x1
L_eba5: pop si
L_eba6: mov_load sp,bp
L_eba8: pop bp
L_eba9: ret

host_cmd_download:
        push bp
L_ebab: mov_load bp,sp
L_ebad: push si
L_ebae: call host_transfers_allowed
L_ebb1: or_load ax,ax
L_ebb3: jnz short L_ebb9
L_ebb5: sub_load ax,ax
L_ebb7: jmp short L_ec0d
L_ebb9: call host_select_protocol
L_ebbc: mov_load si,ax
L_ebbe: cmp si,0xffffffffffffffff
L_ebc1: jz short L_ebb5
L_ebc3: sub_load ax,ax
L_ebc5: push ax
L_ebc6: push word [bp+0x4]
L_ebc9: call host_prompt_transfer_name
L_ebcc: pop bx
L_ebcd: pop bx
L_ebce: or_load ax,ax
L_ebd0: jz short L_ebb5
L_ebd2: cmp word [transfer_protocol],0x7
L_ebd7: jz short L_ec07
L_ebd9: push word [0x5b8a]
L_ebdd: call host_put_string
L_ebe0: pop bx
L_ebe1: shl si,1
L_ebe3: push word [si+0x5b44]
L_ebe7: call host_put_string
L_ebea: pop bx
L_ebeb: cmp word [transfer_protocol],0x6
L_ebf0: jz short L_ebf8
L_ebf2: push word [0x5b8c]
L_ebf6: jmp short L_ebfc
L_ebf8: push word [0x5b8e]
L_ebfc: call host_put_string
L_ebff: pop bx
L_ec00: mov ax,0x24
L_ec03: push ax
L_ec04: call ui_tick_delay
L_ec07: call cursor_shape_hide
L_ec0a: mov ax,0x1
L_ec0d: pop si
L_ec0e: mov_load sp,bp
L_ec10: pop bp
L_ec11: ret

host_download_done:
        push bp
L_ec13: mov_load bp,sp
L_ec15: call host_reset_idle_timer
L_ec18: call cursor_shape_show
L_ec1b: cmp word [bp+0x4],0x0
L_ec1f: jz short L_ec36
L_ec21: push word [0x5bf2]
L_ec25: call host_put_string
L_ec28: pop bx
L_ec29: push word [bp+0x6]
L_ec2c: mov ax,0x7
L_ec2f: push ax
L_ec30: call host_log_event
L_ec33: pop bx
L_ec34: jmp short L_ec3d
L_ec36: push word [0x5bf4]
L_ec3a: call host_put_string
L_ec3d: pop bx
L_ec3e: call host_refresh_status_line
L_ec41: mov_load sp,bp
L_ec43: pop bp
L_ec44: ret

host_cmd_upload:
        push bp
L_ec46: mov_load bp,sp
L_ec48: push di
L_ec49: call host_transfers_allowed
L_ec4c: or_load ax,ax
L_ec4e: jnz short L_ec55
L_ec50: sub_load ax,ax
L_ec52: jmp near L_ece8
L_ec55: call host_select_protocol
L_ec58: mov_load di,ax
L_ec5a: cmp di,0xffffffffffffffff
L_ec5d: jz short L_ec50
L_ec5f: mov ax,[transfer_protocol]
L_ec62: cmp ax,strict word 0xc
L_ec65: jz short L_ecc4
L_ec67: ja short L_ec75
L_ec69: sub al,0x4
L_ec6b: jz short L_ecc4
L_ec6d: sub al,0x3
L_ec6f: jz short L_ecc4
L_ec71: sub al,0x2
L_ec73: jz short L_ecc4
L_ec75: push word [0x5be0]
L_ec79: call host_put_string
L_ec7c: pop bx
L_ec7d: sub_load ax,ax
L_ec7f: push ax
L_ec80: mov ax,0xd
L_ec83: push ax
L_ec84: push word [bp+0x4]
L_ec87: call host_read_line
L_ec8a: add sp,0x6
L_ec8d: push word [0x5bbe]
L_ec91: call host_put_string
L_ec94: pop bx
L_ec95: sub_load ax,ax
L_ec97: push ax
L_ec98: mov ax,0x28
L_ec9b: push ax
L_ec9c: push word [bp+0x6]
L_ec9f: call host_read_line
L_eca2: add sp,0x6
L_eca5: push word [0x5b8a]
L_eca9: call host_put_string
L_ecac: pop bx
L_ecad: shl di,1
L_ecaf: push word [di+0x5b44]
L_ecb3: call host_put_string
L_ecb6: pop bx
L_ecb7: cmp word [transfer_protocol],0x6
L_ecbc: jz short L_ecd7
L_ecbe: push word [0x5b8c]
L_ecc2: jmp short L_ecdb
L_ecc4: mov ax,0x1
L_ecc7: push ax
L_ecc8: push word [bp+0x4]
L_eccb: call host_prompt_transfer_name
L_ecce: pop bx
L_eccf: pop bx
L_ecd0: or_load ax,ax
L_ecd2: jnz short L_ec8d
L_ecd4: jmp near L_ec50
L_ecd7: push word [0x5b8e]
L_ecdb: call host_put_string
L_ecde: pop bx
L_ecdf: call cursor_shape_hide
L_ece2: call aspect_console_wait_second
L_ece5: mov ax,0x1
L_ece8: pop di
L_ece9: mov_load sp,bp
L_eceb: pop bp
L_ecec: ret

host_upload_done:
        push bp
L_ecee: mov_load bp,sp
L_ecf0: push si
L_ecf1: call host_reset_idle_timer
L_ecf4: call cursor_shape_show
L_ecf7: cmp word [bp+0x4],0x0
L_ecfb: jz short L_ed6b
L_ecfd: push word [0x5bf2]
L_ed01: call host_put_string
L_ed04: pop bx
L_ed05: mov ax,0x7488
L_ed08: push ax
L_ed09: mov ax,0x748a
L_ed0c: push ax
L_ed0d: call help_resolve
L_ed10: pop bx
L_ed11: push ax
L_ed12: call crt_fopen
L_ed15: pop bx
L_ed16: pop bx
L_ed17: mov_load si,ax
L_ed19: or_load si,si
L_ed1b: jz short L_ed73
L_ed1d: push si
L_ed1e: call crt_fclose
L_ed21: pop bx
L_ed22: mov ax,0x7495
L_ed25: push ax
L_ed26: call help_resolve
L_ed29: pop bx
L_ed2a: push ax
L_ed2b: call phone_log_prepare
L_ed2e: pop bx
L_ed2f: mov ax,0x74a0
L_ed32: push ax
L_ed33: mov ax,0x74a2
L_ed36: push ax
L_ed37: call help_resolve
L_ed3a: pop bx
L_ed3b: push ax
L_ed3c: call crt_fopen
L_ed3f: pop bx
L_ed40: pop bx
L_ed41: mov_load si,ax
L_ed43: push word [bp+0x8]
L_ed46: mov ax,0x5ac2
L_ed49: push ax
L_ed4a: push word [bp+0x6]
L_ed4d: mov ax,0x1
L_ed50: push ax
L_ed51: call aspect_clock_time_format
L_ed54: pop bx
L_ed55: push ax
L_ed56: call directory_accounting_date_original
L_ed59: push ax
L_ed5a: push word [0x5c00]
L_ed5e: push si
L_ed5f: call crt_fprintf
L_ed62: add sp,0xe
L_ed65: push si
L_ed66: call crt_fclose
L_ed69: jmp short L_ed72
L_ed6b: push word [0x5bf4]
L_ed6f: call host_put_string
L_ed72: pop bx
L_ed73: call host_refresh_status_line
L_ed76: pop si
L_ed77: mov_load sp,bp
L_ed79: pop bp
L_ed7a: ret

host_transfers_allowed:
        push bp
L_ed7c: mov_load bp,sp
L_ed7e: cmp byte [host_user_level],0x30
L_ed83: jnz short L_ed99
L_ed85: push word [0x5bce]
L_ed89: call host_put_string
L_ed8c: pop bx
L_ed8d: mov ax,0x5c9e
L_ed90: push ax
L_ed91: call host_put_string
L_ed94: pop bx
L_ed95: sub_load ax,ax
L_ed97: jmp short L_eda9
L_ed99: cmp word [host_local_session],0x0
L_ed9e: jz short L_eda6
L_eda0: push word [0x5bc0]
L_eda4: jmp short L_ed91
L_eda6: mov ax,0x1
L_eda9: mov_load sp,bp
L_edab: pop bp
L_edac: ret

host_detect_connect_baud:
        push si
L_edae: cmp word [host_detect_connect_speed],0x0
L_edb3: jz short L_eddf
L_edb5: call aspect_console_wait_second
L_edb8: mov ax,0x1
L_edbb: push ax
L_edbc: call modem_response_match_original
L_edbf: pop bx
L_edc0: cmp word [uart_rx_count],0x0
L_edc5: jz short L_eddf
L_edc7: sub_load ax,ax
L_edc9: push ax
L_edca: call modem_response_match_original
L_edcd: pop bx
L_edce: mov_load si,ax
L_edd0: cmp si,0xffffffffffffffff
L_edd3: jz short L_edc0
L_edd5: cmp si,0x6
L_edd8: jnl short L_edc0
L_edda: push si
L_eddb: call host_set_caller_baud
L_edde: pop bx
L_eddf: pop si
L_ede0: ret

host_set_caller_baud:
        push bp
L_ede2: mov_load bp,sp
L_ede4: mov ax,[bp+0x4]
L_ede7: mov [config_baud_index],ax
L_edea: call directory_dial_reconfigure
L_eded: mov word [host_modem_rearm_pending],0x1
L_edf3: call host_modem_rearm_if_pending
L_edf6: mov_load sp,bp
L_edf8: pop bp
L_edf9: ret

host_prompt_transfer_name:
        push bp
L_edfb: mov_load bp,sp
L_edfd: push si
L_edfe: call host_send_crlf
L_ee01: mov si,[bp+0x4]
L_ee04: push word [0x5be0]
L_ee08: call host_put_string
L_ee0b: pop bx
L_ee0c: sub_load ax,ax
L_ee0e: push ax
L_ee0f: mov ax,0x40
L_ee12: push ax
L_ee13: push si
L_ee14: call host_read_line
L_ee17: add sp,0x6
L_ee1a: cmp byte [si],0x0
L_ee1d: jnz short L_ee22
L_ee1f: jmp near L_eed4
L_ee22: mov ax,0x5c
L_ee25: push ax
L_ee26: push si
L_ee27: call crt_strchr
L_ee2a: pop bx
L_ee2b: pop bx
L_ee2c: or_load ax,ax
L_ee2e: jnz short L_ee36
L_ee30: cmp byte [si+0x1],0x3a
L_ee34: jnz short L_ee47
L_ee36: cmp byte [host_user_level],0x32
L_ee3b: jz short L_ee47
L_ee3d: push word [0x5b9c]
L_ee41: call host_put_string
L_ee44: pop bx
L_ee45: jmp short L_ee04
L_ee47: cmp word [bp+0x6],0x0
L_ee4b: jz short L_ee83
L_ee4d: push si
L_ee4e: call transfer_file_exists_in_dir
L_ee51: pop bx
L_ee52: or_load ax,ax
L_ee54: jz short L_eecf
L_ee56: push word [0x5bc6]
L_ee5a: call host_put_string
L_ee5d: pop bx
L_ee5e: cmp byte [host_user_level],0x32
L_ee63: jnz short L_ee04
L_ee65: call host_send_crlf
L_ee68: mov ax,0x2c86
L_ee6b: push ax
L_ee6c: call host_put_string
L_ee6f: pop bx
L_ee70: mov ax,0x5c7e
L_ee73: push ax
L_ee74: call host_read_key_in_set
L_ee77: pop bx
L_ee78: cmp ax,strict word 0x59
L_ee7b: jnz short L_ee04
L_ee7d: push si
L_ee7e: call crt_unlink
L_ee81: jmp short L_eece
L_ee83: cmp byte [host_user_level],0x32
L_ee88: jnz short L_ee94
L_ee8a: push si
L_ee8b: mov ax,0xce6a
L_ee8e: push ax
L_ee8f: call crt_strcpy
L_ee92: jmp short L_eea9
L_ee94: mov ax,0x1de5
L_ee97: push ax
L_ee98: mov ax,0xce6a
L_ee9b: push ax
L_ee9c: call crt_strcpy
L_ee9f: pop bx
L_eea0: pop bx
L_eea1: push si
L_eea2: mov ax,0xce6a
L_eea5: push ax
L_eea6: call crt_strcat
L_eea9: pop bx
L_eeaa: pop bx
L_eeab: sub_load ax,ax
L_eead: push ax
L_eeae: call dos_find_first
L_eeb1: pop bx
L_eeb2: or_load ax,ax
L_eeb4: jnz short L_eec5
L_eeb6: mov ax,0x74ad
L_eeb9: push ax
L_eeba: call host_put_string
L_eebd: pop bx
L_eebe: push word [0x5bb8]
L_eec2: jmp near L_ee41
L_eec5: mov ax,0xce6a
L_eec8: push ax
L_eec9: push si
L_eeca: call crt_strcpy
L_eecd: pop bx
L_eece: pop bx
L_eecf: mov ax,0x1
L_eed2: jmp short L_eed6
L_eed4: sub_load ax,ax
L_eed6: pop si
L_eed7: mov_load sp,bp
L_eed9: pop bp
L_eeda: ret

host_waiting_screen:
        push bp
L_eedc: mov_load bp,sp
L_eede: sub sp,0xa
L_eee1: push di
L_eee2: push si
L_eee3: mov di,[0x1f74]
L_eee7: mov si,[transfer_window]
L_eeeb: call cursor_shape_hide
L_eeee: call uart_clear_receive_buffer
L_eef1: push word [0x5b6a]
L_eef5: call host_status_tag
L_eef8: pop bx
L_eef9: call terminal_clear_home
L_eefc: mov ax,0x414
L_eeff: push ax
L_ef00: mov ax,0xf3d
L_ef03: push ax
L_ef04: push word [0x1f74]
L_ef08: call ui_window_clear_draw
L_ef0b: mov ax,0x523
L_ef0e: push ax
L_ef0f: push di
L_ef10: mov ax,0x5cae
L_ef13: push ax
L_ef14: call ui_write_string
L_ef17: mov ax,0x71c
L_ef1a: push ax
L_ef1b: push di
L_ef1c: mov ax,0x5cba
L_ef1f: push ax
L_ef20: call ui_write_string
L_ef23: mov ax,0x81c
L_ef26: push ax
L_ef27: push di
L_ef28: mov ax,0x5cc0
L_ef2b: push ax
L_ef2c: call ui_write_string
L_ef2f: mov ax,0x91b
L_ef32: push ax
L_ef33: push di
L_ef34: mov ax,0x5cc6
L_ef37: push ax
L_ef38: call ui_write_string
L_ef3b: mov ax,0xa19
L_ef3e: push ax
L_ef3f: push di
L_ef40: mov ax,0x5cce
L_ef43: push ax
L_ef44: call ui_write_string
L_ef47: mov ax,0xb1a
L_ef4a: push ax
L_ef4b: push di
L_ef4c: mov ax,0x5cd8
L_ef4f: push ax
L_ef50: call ui_write_string
L_ef53: mov ax,0xc19
L_ef56: push ax
L_ef57: push di
L_ef58: mov ax,0x5ce0
L_ef5b: push ax
L_ef5c: call ui_write_string
L_ef5f: mov ax,0xe19
L_ef62: push ax
L_ef63: push di
L_ef64: mov ax,0x5cea
L_ef67: push ax
L_ef68: call ui_write_string
L_ef6b: cmp byte [host_last_caller_name],0x0
L_ef70: jz short L_efe5
L_ef72: cmp byte [host_user_level],0x0
L_ef77: jl short L_efe5
L_ef79: mov ax,0x722
L_ef7c: push ax
L_ef7d: push si
L_ef7e: mov ax,0x5ae2
L_ef81: push ax
L_ef82: call ui_write_string
L_ef85: mov ax,0x822
L_ef88: push ax
L_ef89: push si
L_ef8a: mov bx,[host_caller_baud_index]
L_ef8e: shl bx,1
L_ef90: push word [bx+0x29de]
L_ef94: call ui_write_string
L_ef97: mov_load ax,si
L_ef99: mov_load cl,al
L_ef9b: mov ch,[host_user_level]
L_ef9f: push cx
L_efa0: mov ax,0x922
L_efa3: push ax
L_efa4: call video_cell_offset
L_efa7: push ax
L_efa8: call text_write_packed
L_efab: mov ax,0xa22
L_efae: push ax
L_efaf: push si
L_efb0: mov ax,0x2c7c
L_efb3: push ax
L_efb4: call ui_write_string
L_efb7: mov ax,0xb22
L_efba: push ax
L_efbb: push si
L_efbc: mov ax,0x5b02
L_efbf: push ax
L_efc0: call ui_write_string
L_efc3: mov ax,0xb2e
L_efc6: push ax
L_efc7: push si
L_efc8: mov ax,0x5b24
L_efcb: push ax
L_efcc: call ui_write_string
L_efcf: mov ax,0xc22
L_efd2: push ax
L_efd3: push si
L_efd4: mov ax,0x5b0e
L_efd7: push ax
L_efd8: call ui_write_string
L_efdb: mov ax,0xc2e
L_efde: push ax
L_efdf: push si
L_efe0: mov ax,0x5b2e
L_efe3: jmp short L_efed
L_efe5: mov ax,0x722
L_efe8: push ax
L_efe9: push si
L_efea: mov ax,0x5cf4
L_efed: push ax
L_efee: call ui_write_string
L_eff1: jmp short L_f041
L_eff3: call host_waiting_key_command
L_eff6: mov ax,0xe2e
L_eff9: push ax
L_effa: push si
L_effb: call directory_accounting_date_original
L_effe: push ax
L_efff: call ui_write_string
L_f002: mov ax,0xe22
L_f005: push ax
L_f006: push si
L_f007: sub_load ax,ax
L_f009: push ax
L_f00a: call aspect_clock_time_format
L_f00d: pop bx
L_f00e: push ax
L_f00f: call ui_write_string
L_f012: call bios_read_tick_count
L_f015: mov [bp-0x4],ax
L_f018: mov [bp-0x2],dx
L_f01b: sub ax,[bp-0x8]
L_f01e: sbb dx,[bp-0x6]
L_f021: or_load dx,dx
L_f023: jg short L_f03e
L_f025: jl short L_f02c
L_f027: cmp ax,0xca8
L_f02a: ja short L_f03e
L_f02c: mov ax,[bp-0x4]
L_f02f: mov dx,[bp-0x2]
L_f032: cmp [bp-0x6],dx
L_f035: jl short L_f04a
L_f037: jg short L_f03e
L_f039: cmp [bp-0x8],ax
L_f03c: jna short L_f04a
L_f03e: call host_screen_blanker
L_f041: call bios_read_tick_count
L_f044: mov [bp-0x8],ax
L_f047: mov [bp-0x6],dx
L_f04a: call host_caller_present
L_f04d: or_load ax,ax
L_f04f: jz short L_eff3
L_f051: call terminal_clear_home
L_f054: call cursor_shape_show
L_f057: pop si
L_f058: pop di
L_f059: mov_load sp,bp
L_f05b: pop bp
L_f05c: ret
; bytes REA does not decode as code
L_f05d: db 0x00

host_ctty_device:
        mov_load bx,sp
L_f060: mov dx,[bx+0x2]
L_f063: mov ax,0x3d02
L_f066: int byte 0x21
L_f068: jc short L_f07a
L_f06a: mov_load bx,ax
L_f06c: mov ax,0x4400
L_f06f: int byte 0x21
L_f071: test dl,0x50
L_f074: jnz short L_f07f
L_f076: mov ah,0x3e
L_f078: int byte 0x21
L_f07a: mov ax,0xffff
L_f07d: jmp short L_f0a9
L_f07f: xor_load dh,dh
L_f081: or dl,0x3
L_f084: mov ax,0x4401
L_f087: int byte 0x21
L_f089: push bx
L_f08a: mov cx,0x3
L_f08d: xor_load bx,bx
L_f08f: mov ah,0x3e
L_f091: int byte 0x21
L_f093: inc bx
L_f094: loop short L_f08f
L_f096: pop bx
L_f097: mov ah,0x45
L_f099: int byte 0x21
L_f09b: mov ah,0x45
L_f09d: int byte 0x21
L_f09f: mov ah,0x45
L_f0a1: int byte 0x21
L_f0a3: mov ah,0x3e
L_f0a5: int byte 0x21
L_f0a7: xor_load ax,ax
L_f0a9: ret
; bytes REA does not decode as code
L_f0aa: db 0x00,0x00,0x00,0x00,0x00,0x00
