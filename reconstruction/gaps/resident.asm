; Recovered PCPlus 2.01 resident code: ranges no named module covers yet.
; Not original source: an exact, editable re-expression of original PCPlus 2.01
; bytes (SHA-256 6401ccfddaf3aa5fe923ddeb5a76423b9216880dff6be2891e38ffcce8716904). Each SECTION holds one range at its original address;
; the flat output is the ranges concatenated. Calls between sections use labels;
; ext_XXXX are unnamed services outside every range.
BITS 16
CPU 8086
%define modem_hangup 0x0445
%define aspect_console_emit_byte 0x0610
%define terminal_render_character 0x0730
%define terminal_log_character 0x09b6
%define monitor_dispatch_key 0x1604
%define screen_set_cursor 0x1bbe
%define attributes_normal 0x1c8c
%define screen_linefeed 0x1d88
%define screen_cursor_right 0x1ea0
%define terminal_clear_home 0x24e2
%define terminal_reset_cursor_default 0x2518
%define chat_scroll 0x2530
%define terminal_reset_geometry 0x281c
%define program_service_2eaa 0x2eaa
%define modes_cursor_shape 0x2f78
%define screen_viewport_refresh 0x2fb8
%define ui_status_message 0x3226
%define help_resolve 0x353d
%define phone_log_exists 0x3673
%define sound_beep 0x376d
%define pcplus_flow_bell 0x3778
%define transfer_download_table_tail 0x3d51
%define transfer_download_case_block 0x3d53
%define ui_window_save 0x3fc7
%define ui_window_restore 0x4015
%define terminal_reset_underline_default 0x40c9
%define transfer_compuserve_bplus 0x413d
%define meta_keys_hook 0x414c
%define ui_error_message 0x427f
%define meta_keys_program_service 0x433d
%define files_copy_wrapper 0x4735
%define program_validate_name 0x4748
%define meta_keys_invoke 0x47b6
%define modem_send_original 0x48cc
%define meta_keys_aspect_service 0x4b1f
%define aspect_get_cancel_pending 0x4e6b
%define terminal_history_character 0x5832
%define host_mode_run 0x58ea
%define uart_header_byte 0x5ca0
%define erase_far_move 0x6412
%define viewport_copy 0x644c
%define snapshot_copy_original 0x64b8
%define keyboard_read 0x64fe
%define keyboard_peek 0x651a
%define aspect_end_wait_delay 0x6b72
%define ui_tick_delay 0x6b98
%define aspect_console_wait_second 0x6bb6
%define ui_write_string 0x6bf0
%define text_write_cell 0x6c5e
%define text_write_packed 0x6cb4
%define display_geometry 0x6d1a
%define cursor_shape_show 0x6dca
%define aspect_abort_yesno 0x6dde
%define cursor_shape_hide 0x6e5a
%define screen_cursor_pack 0x6e66
%define screen_cursor_output 0x6e78
%define erase_scroll_up 0x6edc
%define terminal_reset_clear_video 0x6f60
%define ui_read_byte 0x6fa0
%define ui_read_packed 0x6fd0
%define ui_draw_frame 0x6fec
%define program_service_758a 0x758a
%define aspect_path_change_directory 0x75ae
%define pcplus_screen_save 0x765c
%define pcplus_screen_restore 0x7682
%define program_service_76b4 0x76b4
%define sound_tone 0x7722
%define ui_cga_unblank 0x77ae
%define ui_cga_blank 0x77be
%define keyboard_normalize_bios 0x77d2
%define aspect_get_field 0x79d4
%define ui_coordinate_offset 0x7e02
%define sound_off 0x7fa0
%define sound_on 0x7fa7
%define sound_divisor 0x7fae
%define aspect_serial_upper_byte 0x8252
%define crt_strcpy 0x8268
%define crt_fclose 0x8318
%define crt_strrchr 0x83c6
%define files_close 0x868c
%define crt_fwrite 0x86ac
%define meta_keys_decimal32 0x89fa
%define crt_strcat 0x8bea
%define crt_strchr 0x8c2a
%define crt_fflush 0x8c54
%define crt_strlen 0x8d18
%define crt_itoa 0x8e6c
%define crt_longjmp 0x9065
%define crt_unlink 0x9086
%define files_putc 0x91a6
%define crt_return_zero_tail 0x9422
%define files_error_value 0x9435
%define program_map_error 0x9448
%define crt_atoi 0x984e
%define crt_rmdir_result_jump 0x9c51
%define files_seek 0xa22e
%define crt_lshr_core 0xa822
%define uart_carrier_detect 0xaa5c
%define uart_receive_byte 0xaa65
%define uart_transmit_byte 0xab0b
%define uart_set_baud_divisor 0xac27
%define uart_set_line_control 0xac5d
%define uart_install_interrupt 0xad65
%define uart_restore_interrupt 0xada4
%define line_port_quiesce 0xadba
%define uart_pic_mask_irq 0xadd6
%define uart_enable_interrupts 0xadeb
%define uart_wait_transmit_empty 0xae25
%define uart_restore_state 0xae69
%define overlay_invalidate_scan 0xaef7
%define overlay_invalidate_check_entry 0xaf18
%define overlay_load_read_and_relocate 0xb0cf
%define overlay_mark_loaded 0xb186
%define overlay_preload_and_start 0xb238
%define terminal_erase_to_end 0xba33
%define file_view_dialog 0xbb2f
%define transfer_ascii_start 0xbba7
%define directory_open_by_name 0xcd53
%define setup_write_prm_file 0xcda7
%define aspect_read_integer_operand 0xcdbf
%define redisplay_save_history_file 0xce07
%define config_port_index 0x1b84 ; DS global
%define config_baud_index 0x1b86 ; DS global
%define config_parity 0x1b88 ; DS global
%define config_stop_bits 0x1b8a ; DS global
%define config_data_bits 0x1b8c ; DS global
%define terminal_id 0x1d18 ; DS global
%define transfer_flow_gate 0x1d1e ; DS global
%define terminal_attr_normal 0x1d32 ; DS global
%define status_line_hidden 0x1d46 ; DS global
%define external_protocol_types 0x2038 ; DS global
%define mouse_scale_x 0x2068 ; DS global
%define mouse_scale_y 0x206a ; DS global
%define carrier_monitor_enabled 0x206c ; DS global
%define screen_columns 0x3250 ; DS global
%define screen_viewport_active 0x3256 ; DS global
%define screen_right_column 0x3258 ; DS global
%define cursor_shape_flags 0x333e ; DS global
%define screen_cursor_cell 0x3346 ; DS global
%define screen_bottom_row 0x334a ; DS global
%define aspect_arena 0x3738 ; DS global
%define carrier_last_state 0x3974 ; DS global
%define help_context 0x397a ; DS global
%define transfer_protocol 0x3996 ; DS global
%define screen_cursor_row 0x399c ; DS global
%define screen_cursor_column 0x399e ; DS global
%define filename_delimiters_ptr 0x46c8 ; DS global
%define aspect_script_file 0x4b02 ; DS global
%define host_echo_to_history 0x5aba ; DS global
%define host_user_name 0x5ac2 ; DS global
%define host_current_time 0x5b0e ; DS global
%define snapshot_buffer_far 0x5dea ; DS global
%define dos_saved_int24 0x5e0c ; DS global
%define screen_columns_2 0x7a72 ; DS global
%define screen_rows 0x7a74 ; DS global
%define screen_video_row_bytes 0x7a7a ; DS global
%define sound_sweep_step_delay 0x7ac2 ; DS global
%define delay_loops_per_tick 0x7ac4 ; DS global
%define crt_exit_routine 0x7ac8 ; DS global
%define crt_heap_top_segment 0x7ae0 ; DS global
%define crt_heap_floor_segment 0x7ae2 ; DS global
%define crt_saved_int0 0x7b0e ; DS global
%define crt_errno 0x7b1c ; DS global
%define crt_umask 0x7b1e ; DS global
%define crt_psp_segment 0x7b22 ; DS global
%define crt_dos_version 0x7b24 ; DS global
%define crt_doserrno 0x7b27 ; DS global
%define crt_nfile 0x7b29 ; DS global
%define crt_argc 0x7b3f ; DS global
%define crt_argv 0x7b41 ; DS global
%define crt_envp 0x7b43 ; DS global
%define crt_program_path 0x7b45 ; DS global
%define crt_extra_vector_saved 0x7b4c ; DS global
%define crt_extra_vector_num 0x7b4d ; DS global
%define crt_extra_vector_old 0x7b4e ; DS global
%define crt_amblksiz 0x7b54 ; DS global
%define crt_last_iob 0x7caa ; DS global
%define crt_strtok_next 0x7cac ; DS global
%define crt_fmode 0x7dc2 ; DS global
%define crt_open_stream_count 0x7dd2 ; DS global
%define uart_rx_count 0x8e20 ; DS global
%define translation_receive_mask 0x8e22 ; DS global
%define crt_fp_signature 0x8e24 ; DS global
%define crt_read_hook 0x8e26 ; DS global
%define printf_stream 0x8f70 ; DS global
%define crt_output_upper 0x8f74 ; DS global
%define printf_size_modifier 0x8f76 ; DS global
%define crt_output_plus 0x8f78 ; DS global
%define printf_left_justify 0x8f7a ; DS global
%define printf_arg_ptr 0x8f7c ; DS global
%define crt_output_has_prec 0x8f80 ; DS global
%define printf_char_count 0x8f84 ; DS global
%define crt_output_error 0x8f86 ; DS global
%define printf_precision 0x8f88 ; DS global
%define crt_output_text 0x8f8c ; DS global
%define printf_width 0x8f8e ; DS global
%define crt_output_radix_alt 0x8f90 ; DS global
%define printf_pad_char 0x8f92 ; DS global
%define crt_sprintf_stream 0x8fe0 ; DS global
%define uart_lcr_port 0x8fee ; DS global
%define uart_mcr_port 0x8ff4 ; DS global
%define uart_msr_port 0x8ffe ; DS global
%define uart_lsr_port 0x900a ; DS global
%define uart_data_port 0x9012 ; DS global
%define uart_ier_port 0x901a ; DS global
%define uart_base_port 0x9022 ; DS global
%define transfer_file_dos_date 0xcd3a ; DS global
%define transfer_file_dos_time 0xcd76 ; DS global
%define screen_viewport_enabled 0xcdfa ; DS global
%define screen_viewport_left 0xce2e ; DS global
%define clipboard_work_name 0xce6a ; DS global
%define menu_command_key 0xcffa ; DS global
%define uart_configured_port 0xd10a ; DS global
%define startup_script_pending 0xd10c ; DS global
%define uart_irq_vector 0xd11e ; DS global
%define aspect_failure_flag 0xd124 ; DS global
%define aspect_when_disconnect_armed 0xe2fa ; DS global
%define aspect_abort_state 0xe378 ; DS global
%define aspect_when_fire_count 0xe382 ; DS global
%define aspect_when_case_sensitive 0xe398 ; DS global
%define host_sysop_logon 0xe430 ; DS global
%define host_local_session 0xe432 ; DS global
%define host_log_disabled 0xe45c ; DS global
%include "encodings.inc"
%include "lift.inc"

SECTION r0000 start=0 vstart=0x0000
; bytes REA does not decode as code
L_0000: db 0x5b,0x59,0x4f,0x20,0x44,0x55,0x44,0x45,0x5d,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90
        db 0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x90,0x5b,0x45,0x4e,0x44,0x20,0x59,0x4f,0x5d

program_start:
        push bp
L_02d1: mov_load bp,sp
L_02d3: push di
L_02d4: push si
L_02d5: mov di,[bp+0x4]
L_02d8: mov_load si,di
L_02da: shl si,1
L_02dc: jmp short L_0324
L_02de: mov bx,[bp+0x6]
L_02e1: mov bx,[bx+si]
L_02e3: cmp byte [bx],0x2f
L_02e6: jnz short L_0321
L_02e8: mov bx,[bp+0x6]
L_02eb: mov bx,[bx+si]
L_02ed: mov al,[bx+0x1]
L_02f0: cbw
L_02f1: push ax
L_02f2: call aspect_serial_upper_byte
L_02f5: pop bx
L_02f6: sub ax,strict word 0x42
L_02f9: jz short L_0302
L_02fb: sub ax,strict word 0x4
L_02fe: jz short L_030a
L_0300: jmp short L_0321
L_0302: mov word [0x398e],0x1
L_0308: jmp short L_0321
L_030a: mov word [startup_script_pending],0x1
L_0310: mov bx,[bp+0x6]
L_0313: mov ax,[bx+si]
L_0315: inc ax
L_0316: inc ax
L_0317: push ax
L_0318: mov ax,0xce6a
L_031b: push ax
L_031c: call crt_strcpy
L_031f: pop bx
L_0320: pop bx
L_0321: dec si
L_0322: dec si
L_0323: dec di
L_0324: or_load di,di
L_0326: jnz short L_02de
L_0328: call startup_display_init
L_032b: call startup_open_port_and_tables
L_032e: call startup_allocate_far_workspace
L_0331: call startup_terminal_setup
L_0334: call terminal_main_loop
L_0337: pop si
L_0338: pop di
L_0339: mov_load sp,bp
L_033b: pop bp
L_033c: ret

program_null_hook:
        ret

uart_apply_line_settings:
        mov bx,[config_baud_index]
L_0342: shl bx,1
L_0344: shl bx,1
L_0346: push word [bx+0x3272]
L_034a: push word [bx+0x3270]
L_034e: call uart_set_baud_divisor
L_0351: pop bx
L_0352: pop bx
L_0353: push word [config_stop_bits]
L_0357: push word [config_data_bits]
L_035b: push word [config_parity]
L_035f: call uart_set_line_control
L_0362: add sp,0x6
L_0365: ret

uart_select_port_registers:
        mov bx,[config_port_index]
L_036a: shl bx,1
L_036c: mov ax,[bx+0x1d08]
L_0370: add ax,strict word 0x8
L_0373: mov [uart_irq_vector],ax
L_0376: mov ax,[bx+0x1cf8]
L_037a: mov [uart_base_port],ax
L_037d: mov [uart_data_port],ax
L_0380: mov_load cx,ax
L_0382: inc ax
L_0383: mov [uart_ier_port],ax
L_0386: mov_load ax,cx
L_0388: add cx,0x3
L_038b: mov [uart_lcr_port],cx
L_038f: mov_load cx,ax
L_0391: add ax,strict word 0x4
L_0394: mov [uart_mcr_port],ax
L_0397: mov_load ax,cx
L_0399: add cx,0x5
L_039c: mov [uart_lsr_port],cx
L_03a0: add ax,strict word 0x6
L_03a3: mov [uart_msr_port],ax
L_03a6: ret

directory_dial_reconfigure:
        push si
L_03a8: mov bx,[config_port_index]
L_03ac: shl bx,1
L_03ae: mov si,[bx+0x1cf8]
L_03b2: cmp word [0x325e],0x2
L_03b7: jnz short L_03be
L_03b9: push si
L_03ba: call uart_disable_fifo
L_03bd: pop bx
L_03be: call uart_pic_mask_irq
L_03c1: push word [uart_irq_vector]
L_03c5: call uart_restore_interrupt
L_03c8: pop bx
L_03c9: call uart_select_port_registers
L_03cc: call uart_apply_line_settings
L_03cf: push word [uart_irq_vector]
L_03d3: call uart_install_interrupt
L_03d6: pop bx
L_03d7: call uart_enable_interrupts
L_03da: mov ax,[uart_configured_port]
L_03dd: cmp [config_port_index],ax
L_03e1: jz short L_03ed
L_03e3: push si
L_03e4: call uart_detect_fifo
L_03e7: pop bx
L_03e8: mov [0x325e],ax
L_03eb: jmp short L_03f2
L_03ed: push si
L_03ee: call uart_detect_fifo
L_03f1: pop bx
L_03f2: mov ax,[config_port_index]
L_03f5: mov [uart_configured_port],ax
L_03f8: mov ax,0x1
L_03fb: push ax
L_03fc: call ui_tick_delay
L_03ff: pop si
L_0400: ret

SECTION r04c8 start=1025 vstart=0x04c8

uart_transfer_line_mode:
        push bp
L_04c9: mov_load bp,sp
L_04cb: cmp word [bp+0x4],0x0
L_04cf: jz short L_04fe
L_04d1: mov ax,[0x3978]
L_04d4: mov [translation_receive_mask],ax
L_04d7: mov ax,[0x901e]
L_04da: mov [config_parity],ax
L_04dd: mov cx,[0x9028]
L_04e1: mov [config_data_bits],cx
L_04e5: mov cx,[0x902e]
L_04e9: mov [config_stop_bits],cx
L_04ed: mov cx,[0x1d1c]
L_04f1: mov [0x3354],cx
L_04f5: or_load ax,ax
L_04f7: jz short L_0530
L_04f9: call uart_wait_transmit_empty
L_04fc: jmp short L_0530
L_04fe: mov ax,[translation_receive_mask]
L_0501: mov [0x3978],ax
L_0504: mov ax,[config_parity]
L_0507: mov [0x901e],ax
L_050a: mov ax,[config_data_bits]
L_050d: mov [0x9028],ax
L_0510: mov ax,[config_stop_bits]
L_0513: mov [0x902e],ax
L_0516: sub_load ax,ax
L_0518: mov [config_parity],ax
L_051b: mov [0x3354],ax
L_051e: mov word [config_data_bits],0x8
L_0524: mov word [config_stop_bits],0x1
L_052a: mov word [translation_receive_mask],0xff
L_0530: call uart_apply_line_settings
L_0533: call uart_enable_interrupts
L_0536: mov_load sp,bp
L_0538: pop bp
L_0539: ret

SECTION r0566 start=1139 vstart=0x0566

terminal_main_loop:
        push bp
L_0567: mov_load bp,sp
L_0569: push si
L_056a: push word [0x4188]
L_056e: call help_resolve
L_0571: add sp,0x2
L_0574: push ax
L_0575: call phone_log_exists
L_0578: add sp,0x2
L_057b: or_load ax,ax
L_057d: jz short L_0589
L_057f: push word [0x4188]
L_0583: sub_load ax,ax
L_0585: push ax
L_0586: call meta_keys_aspect_service
L_0589: cmp word [startup_script_pending],0x0
L_058e: jz short L_059a
L_0590: mov ax,0xce6a
L_0593: push ax
L_0594: sub_load ax,ax
L_0596: push ax
L_0597: call meta_keys_aspect_service
L_059a: call word near [0xcb30]
L_059e: call terminal_check_carrier_change
L_05a1: cmp word [uart_rx_count],0x0
L_05a6: jz short L_05db
L_05a8: call uart_receive_byte
L_05ab: mov_load bx,ax
L_05ad: mov al,[bx-0x2ff6]
L_05b1: sub_load ah,ah
L_05b3: mov_load si,ax
L_05b5: push si
L_05b6: call aspect_console_emit_byte
L_05b9: add sp,0x2
L_05bc: cmp word [0x373c],0x0
L_05c1: jz short L_05db
L_05c3: cmp si,0x1b
L_05c6: jz short L_05db
L_05c8: cmp si,0x8
L_05cb: jz short L_05db
L_05cd: cmp word [0x3740],0x0
L_05d2: jnz short L_05db
L_05d4: push si
L_05d5: call aspect_recorder_note_received
L_05d8: add sp,0x2
L_05db: cmp word [0x7a60],0x0
L_05e0: jz short L_05fe
L_05e2: cmp word [0x1d6e],0x0
L_05e7: jz short L_05fe
L_05e9: sub_load ax,ax
L_05eb: mov [0x7a60],ax
L_05ee: mov [0x7a62],ax
L_05f1: mov al,[0x1d70]
L_05f4: cbw
L_05f5: mov [menu_command_key],ax
L_05f8: call monitor_dispatch_key
L_05fb: jmp short L_059e
L_05fd: nop
L_05fe: call keyboard_peek
L_0601: or_load ax,ax
L_0603: jz short L_059e
L_0605: mov word [help_context],0xffff
L_060b: call keyboard_read
L_060e: jmp short L_05f5

SECTION r0a3a start=1309 vstart=0x0a3a

terminal_read_coded_column:
        call uart_header_byte
L_0a3d: mov [screen_cursor_column],ax
L_0a40: mov ax,0xfffa
L_0a43: sub ax,[screen_cursor_column]
L_0a47: cwd
L_0a48: xor_load ax,dx
L_0a4a: sub_load ax,dx
L_0a4c: mov cx,0x4
L_0a4f: sar ax,cl
L_0a51: xor_load ax,dx
L_0a53: sub_load ax,dx
L_0a55: mov_load cx,ax
L_0a57: shl ax,1
L_0a59: add_load ax,cx
L_0a5b: shl ax,1
L_0a5d: add [screen_cursor_column],ax
L_0a61: ret

SECTION r0a8b start=1349 vstart=0x0a8b
L_0a8b: nop

SECTION r0ca2 start=1350 vstart=0x0ca2

terminal_cursor_default_shape:
        cmp word [0x9056],0x0
L_0ca7: jz short L_0cb2
L_0ca9: call terminal_reset_cursor_default
L_0cac: mov word [0x3976],0x0
L_0cb2: ret
; bytes REA does not decode as code
L_0cb3: db 0x90

terminal_cursor_alternate_shape:
        cmp word [0x9056],0x0
L_0cb9: jz short L_0cd0
L_0cbb: or byte [cursor_shape_flags],0x2
L_0cc0: push word [cursor_shape_flags]
L_0cc4: call modes_cursor_shape
L_0cc7: add sp,0x2
L_0cca: mov word [0x3976],0x1
L_0cd0: ret
; bytes REA does not decode as code
L_0cd1: db 0x90

SECTION r0dad start=1398 vstart=0x0dad
; bytes REA does not decode as code
L_0dad: db 0x90

config_block_swap:
        push bp
L_0daf: mov_load bp,sp
L_0db1: cmp word [bp+0x4],0x0
L_0db5: jz short L_0dc6
L_0db7: push word [aspect_arena+2]
L_0dbb: push word [aspect_arena]
L_0dbf: mov ax,0x9062
L_0dc2: push ds
L_0dc3: push ax
L_0dc4: jmp short L_0dd3
L_0dc6: mov ax,0x9062
L_0dc9: push ds
L_0dca: push ax
L_0dcb: push word [aspect_arena+2]
L_0dcf: push word [aspect_arena]
L_0dd3: mov ax,0x1d65
L_0dd6: push ax
L_0dd7: call erase_far_move
L_0dda: mov_load sp,bp
L_0ddc: pop bp
L_0ddd: ret

terminal_check_carrier_change:
        call uart_carrier_detect
L_0de1: cmp ax,[carrier_last_state]
L_0de5: jz short L_0e05
L_0de7: call uart_carrier_detect
L_0dea: mov [carrier_last_state],ax
L_0ded: call screen_viewport_refresh
L_0df0: cmp word [carrier_last_state],0x0
L_0df5: jnz short L_0e05
L_0df7: cmp word [0x333a],0x0
L_0dfc: jz short L_0e05
L_0dfe: mov ax,0x1
L_0e01: push ax
L_0e02: call phone_log_record_call
L_0e05: ret

transfer_select_and_run:
        push bp
L_0e07: mov_load bp,sp
L_0e09: push di
L_0e0a: push si
L_0e0b: mov di,[bp+0x4]
L_0e0e: mov byte [clipboard_work_name],0x0
L_0e13: mov ax,0x1
L_0e16: push ax
L_0e17: call config_block_swap
L_0e1a: add sp,0x2
L_0e1d: push di
L_0e1e: call transfer_protocol_menu
L_0e21: add sp,0x2
L_0e24: mov_load si,ax
L_0e26: cmp si,0xffffffffffffffff
L_0e29: jz short L_0e3b
L_0e2b: mov [transfer_protocol],si
L_0e2f: or_load di,di
L_0e31: jz short L_0e38
L_0e33: call transfer_download_dispatch
L_0e36: jmp short L_0e3b
L_0e38: call transfer_upload_dispatch
L_0e3b: sub_load ax,ax
L_0e3d: push ax
L_0e3e: call config_block_swap
L_0e41: add sp,0x2
L_0e44: call word near [0xcb30]
L_0e48: pop si
L_0e49: pop di
L_0e4a: mov_load sp,bp
L_0e4c: pop bp
L_0e4d: ret

SECTION r0e61 start=1559 vstart=0x0e61
L_0e61: nop

SECTION r0e70 start=1560 vstart=0x0e70
; bytes REA does not decode as code
L_0e70: db 0x83,0x3e,0x20,0x90,0x00,0x74,0x03,0xe8,0x12,0x0e,0xc3,0x90,0x83,0x3e,0x20,0x90
        db 0x00,0x74,0x17,0xb8,0x1f,0x00,0x50,0xe8,0x81,0x9c,0xff,0x36,0x9e,0x39,0xe8,0x7a
        db 0x9c,0xff,0x36,0x9c,0x39,0xe8,0x73,0x9c,0xc3,0x90,0x83,0x3e,0x2a,0x1d,0x02,0x75
        db 0x13,0xc7,0x06,0x96,0x39,0x08,0x00,0xe8,0x93,0x32,0xff,0x36,0x3e,0x33,0xe8,0xc7
        db 0x20,0x83,0xc4,0x02,0x83,0x3e,0x2a,0x1d,0x01,0x75,0x0a,0xb8,0x3e,0x39,0x50,0xe8
        db 0x0a,0x3a,0x83,0xc4,0x02,0x83,0x3e,0x2a,0x1d,0x00,0x75,0x11,0x83,0x3e,0xf6,0x8f
        db 0x00,0x74,0x0a,0xb8,0x05,0x00,0x50,0xe8,0x56,0xf8,0x83,0xc4,0x02,0xc3,0x83,0x3e
        db 0x26,0x90,0x00,0x74,0x03,0xe8,0xb8,0x0f,0xc3,0x90

SECTION r0f3d start=1682 vstart=0x0f3d
L_0f3d: nop

SECTION r0fb0 start=1683 vstart=0x0fb0

terminal_control_formfeed:
        push bp
L_0fb1: mov_load bp,sp
L_0fb3: cmp word [terminal_id],0x14
L_0fb8: jl short L_0fc0
L_0fba: call screen_cursor_right
L_0fbd: jmp short L_0fec
; bytes REA does not decode as code
L_0fbf: db 0x90
L_0fc0: cmp word [0x8ff8],0x0
L_0fc5: jz short L_0fcc
L_0fc7: call screen_linefeed
L_0fca: jmp short L_0fec
L_0fcc: cmp word [0x8ff6],0x0
L_0fd1: jz short L_0fd8
L_0fd3: call terminal_formfeed_profile_6_7
L_0fd6: jmp short L_0fec
L_0fd8: cmp word [0xd122],0x0
L_0fdd: jnz short L_0fc7
L_0fdf: cmp word [0x9020],0x0
L_0fe4: jz short L_0fe9
L_0fe6: call attributes_normal
L_0fe9: call terminal_clear_home
L_0fec: mov ax,0xc
L_0fef: push ax
L_0ff0: call terminal_history_character
L_0ff3: mov ax,0xc
L_0ff6: push ax
L_0ff7: call terminal_log_character
L_0ffa: add sp,0x2
L_0ffd: mov_load sp,bp
L_0fff: pop bp
L_1000: ret
; bytes REA does not decode as code
L_1001: db 0x90

SECTION r1040 start=1765 vstart=0x1040
; bytes REA does not decode as code
L_1040: db 0x83,0x3e,0xe8,0x8f,0x00,0x74,0x0d,0xc7,0x06,0x04,0xce,0x01,0x00,0xc7,0x06,0xfc
        db 0xcd,0x00,0x00,0xc3,0x83,0x3e,0x20,0x90,0x00,0x74,0x08,0xb8,0x01,0x00,0x50,0x50
        db 0xe8,0x64,0xa9,0xc3,0x83,0x3e,0xe8,0x8f,0x00,0x74,0x0d,0xc7,0x06,0x04,0xce,0x00
        db 0x00,0xc7,0x06,0xfc,0xcd,0x01,0x00,0xc3,0x83,0x3e,0x26,0x90,0x00,0x74,0x05,0xe8
        db 0x0a,0x0c,0xc3,0x90,0x83,0x3e,0x20,0x90,0x00,0x74,0x0a,0x2b,0xc0,0x50,0xb8,0x01
        db 0x00,0x50,0xe8,0x32,0xa9,0xc3,0x56,0x83,0x3e,0x26,0x90,0x00,0x74,0x1a,0xe8,0x99
        db 0xf9,0x83,0x3e,0x9e,0x39,0x00,0x7d,0x06,0xc7,0x06,0x9e,0x39,0x00,0x00,0xa1,0x9c
        db 0x39,0x8b,0x16,0x9e,0x39,0xeb,0x12,0x90,0x83,0x3e,0x20,0x90,0x00,0x74,0x0d,0xe8
        db 0xde,0x4b,0x8b,0xf0,0xe8,0xd9,0x4b,0x8b,0xd6,0xe8,0xf2,0x0a,0x5e,0xc3,0x83,0x3e
        db 0x0c,0x90,0x00,0x74,0x19,0x83,0x3e,0x56,0x90,0x00,0x75,0x12,0x83,0x3e,0x18,0x1d
        db 0x20,0x74,0x0b,0xc7,0x06,0x88,0x39,0x00,0x00,0xe8,0x8a,0x09,0xc3,0x90,0x83,0x3e
        db 0x20,0x90,0x00,0x74,0x06,0xc7,0x06,0x22,0x1d,0x01,0x00,0xc3,0x83,0x3e,0x20,0x90
        db 0x00,0x74,0x06,0xc7,0x06,0x22,0x1d,0x00,0x00,0xc3,0x83,0x3e,0x0c,0x90,0x00,0x74
        db 0x19,0x83,0x3e,0x56,0x90,0x00,0x75,0x12,0x83,0x3e,0x18,0x1d,0x20,0x74,0x0b,0xc7
        db 0x06,0x88,0x39,0x01,0x00,0xe8,0x4e,0x09,0xc3,0x90,0x83,0x3e,0x20,0x90,0x00,0x74
        db 0x0b,0xb8,0x01,0x00,0x50,0xb8,0x02,0x00,0x50,0xe8,0x8b,0xa8,0xc3,0x90,0x83,0x3e
        db 0x26,0x90,0x00,0x74,0x05,0xe8,0xe8,0x0c,0xc3,0x90,0x83,0x3e,0x20,0x90,0x00,0x74
        db 0x0a,0x2b,0xc0,0x50,0xb8,0x02,0x00,0x50,0xe8,0x6c,0xa8,0xc3,0x83,0x3e,0x56,0x90
        db 0x00,0x75,0x29,0x83,0x3e,0x48,0x90,0x00,0x75,0x22,0x83,0x3e,0x18,0x1d,0x1c,0x74
        db 0x1b,0x83,0x3e,0x4c,0x90,0x00,0x75,0x14,0x83,0x3e,0x20,0x90,0x00,0x74,0x10,0xb8
        db 0x01,0x00,0x50,0xb8,0x04,0x00,0x50,0xe8,0x3d,0xa8,0xc3,0x90,0xe8,0xf9,0x0b,0xc3
        db 0x83,0x3e,0x26,0x90,0x00,0x74,0x05,0xe8,0xc0,0x5c,0xc3,0x90,0x83,0x3e,0x20,0x90
        db 0x00,0x74,0x03,0xe8,0x56,0x0d,0xc3,0x90

SECTION r123c start=2125 vstart=0x123c
; bytes REA does not decode as code
L_123c: db 0x83,0x3e,0x20,0x90,0x00,0x74,0x03,0xe8,0xea,0x0b,0xc3,0x90

SECTION r127d start=2137 vstart=0x127d
; bytes REA does not decode as code
L_127d: db 0x90,0x83,0x3e,0x20,0x90,0x00,0x74,0x0b,0xb8,0x01,0x00,0x50,0xb8,0x08,0x00,0x50
        db 0xe8,0x37,0xa7,0xc3,0x90,0x83,0x3e,0x20,0x90,0x00,0x74,0x0b,0x2b,0xc0,0x50,0xb8
        db 0x08,0x00,0x50,0xe8,0x24,0xa7,0xc3,0x83,0x3e,0xf6,0x8f,0x00,0x74,0x03,0xe8,0x82
        db 0x0b,0xc3,0x90,0x83,0x3e,0x0c,0x90,0x00,0x74,0x05,0xe8,0x9c,0x0c,0xc3,0x90,0x83
        db 0x3e,0x20,0x90,0x00,0x74,0x03,0xe8,0xf5,0xa6,0xc3,0x90

SECTION r12d1 start=2212 vstart=0x12d1
; bytes REA does not decode as code
L_12d1: db 0x90,0x56,0xe8,0x29,0xa8,0x8b,0xf0,0xff,0x16,0x30,0xcb,0xe8,0xeb,0x5a,0xf7,0xc6
        db 0x02,0x00,0x74,0x03,0xe8,0xff,0xa7,0x8b,0xc6,0xa8,0x01,0x74,0x11,0x83,0x3e,0x02
        db 0x4b,0x00,0x75,0x0a,0xb8,0x6a,0xce,0x50,0x2b,0xc0,0x50,0xe8,0x20,0x38,0x5e,0xc3
        db 0x90

SECTION r130f start=2261 vstart=0x130f
L_130f: nop

SECTION r132e start=2262 vstart=0x132e
; bytes REA does not decode as code
L_132e: db 0xb8,0x01,0x00,0x50,0xe8,0x10,0xf1,0x83,0xc4,0x02,0xb8,0x01,0x00,0x50,0xe8,0x20
        db 0xa8,0xc3,0xb8,0x07,0x00,0x50,0x2b,0xc0,0x50,0xe8,0xda,0x2d,0xc3,0x90,0xe9,0x90
        db 0xa6,0x90,0xb8,0x01,0x00,0x50,0xe8,0x57,0xfa,0x83,0xc4,0x02,0xe8,0x8d,0x45,0x2b
        db 0xc0,0x50,0xe8,0x4b,0xfa,0x83,0xc4,0x02,0xc3,0x90

SECTION r1373 start=2320 vstart=0x1373
L_1373: nop

SECTION r1a75 start=2321 vstart=0x1a75
L_1a75: nop

SECTION r1bbd start=2322 vstart=0x1bbd
L_1bbd: nop

SECTION r1c66 start=2323 vstart=0x1c66

terminal_reset_cursor_state:
        sub_load ax,ax
L_1c68: mov [0x39a4],ax
L_1c6b: mov [0x39a2],ax
L_1c6e: mov [0x39a0],ax
L_1c71: mov [screen_cursor_row],ax
L_1c74: mov [screen_cursor_column],ax
L_1c77: mov [0x3348],ax
L_1c7a: mov [0x3344],ax
L_1c7d: mov [screen_cursor_cell],ax
L_1c80: push ax
L_1c81: call screen_cursor_output
L_1c84: mov word [screen_viewport_active],0x1
L_1c8a: ret
; bytes REA does not decode as code
L_1c8b: db 0x90

SECTION r1e2f start=2361 vstart=0x1e2f
L_1e2f: nop

SECTION r1e9f start=2362 vstart=0x1e9f
L_1e9f: nop

SECTION r1f55 start=2363 vstart=0x1f55
L_1f55: nop

SECTION r1f6f start=2364 vstart=0x1f6f
L_1f6f: nop

SECTION r1fa0 start=2365 vstart=0x1fa0

terminal_cursor_set_row:
        push si
L_1fa1: call uart_header_byte
L_1fa4: mov_load si,ax
L_1fa6: lea ax,[si-0x20]
L_1fa9: mov dx,[screen_cursor_column]
L_1fad: call screen_set_cursor
L_1fb0: pop si
L_1fb1: ret

terminal_cursor_set_column:
        push si
L_1fb3: call uart_header_byte
L_1fb6: mov_load si,ax
L_1fb8: lea dx,[si-0x20]
L_1fbb: mov ax,[screen_cursor_row]
L_1fbe: call screen_set_cursor
L_1fc1: pop si
L_1fc2: ret
L_1fc3: nop

SECTION r20a3 start=2401 vstart=0x20a3
L_20a3: nop

SECTION r24e1 start=2402 vstart=0x24e1
L_24e1: nop

SECTION r2506 start=2403 vstart=0x2506

terminal_next_byte_thunk:
        jmp near uart_header_byte
L_2509: nop

SECTION r2517 start=2407 vstart=0x2517
L_2517: nop

SECTION r27e9 start=2408 vstart=0x27e9
L_27e9: nop

SECTION r280a start=2409 vstart=0x280a

terminal_reset_geometry_forced:
        push bp
L_280b: mov_load bp,sp
L_280d: mov ax,0x1
L_2810: push ax
L_2811: push word [bp+0x4]
L_2814: call terminal_reset_geometry
L_2817: mov_load sp,bp
L_2819: pop bp
L_281a: ret
; bytes REA does not decode as code
L_281b: db 0x90

SECTION r2a35 start=2427 vstart=0x2a35
L_2a35: nop

SECTION r2c0c start=2428 vstart=0x2c0c

screen_cell_read_byte:
        push bp
L_2c0d: mov_load bp,sp
L_2c0f: push di
L_2c10: push si
L_2c11: mov si,[bp+0x4]
L_2c14: cmp word [screen_viewport_enabled],0x0
L_2c19: jz short L_2c2c
L_2c1b: cmp word [si],0x0
L_2c1e: jnz short L_2c2c
L_2c20: mov bx,[si+0x6]
L_2c23: les di,word [snapshot_buffer_far]
L_2c27: mov al,[es:bx+di]
L_2c2a: jmp short L_2c32
L_2c2c: push word [si+0x6]
L_2c2f: call ui_read_byte
L_2c32: pop si
L_2c33: pop di
L_2c34: mov_load sp,bp
L_2c36: pop bp
L_2c37: ret word 0x2

SECTION r2c72 start=2474 vstart=0x2c72

screen_cell_read_word:
        push bp
L_2c73: mov_load bp,sp
L_2c75: push di
L_2c76: push si
L_2c77: mov si,[bp+0x4]
L_2c7a: cmp word [screen_viewport_enabled],0x0
L_2c7f: jz short L_2c9e
L_2c81: cmp word [si],0x0
L_2c84: jnz short L_2c9e
L_2c86: mov bx,[si+0x6]
L_2c89: les di,word [snapshot_buffer_far]
L_2c8d: mov ah,[es:bx+di]
L_2c90: sub_load al,al
L_2c92: add_load bx,di
L_2c94: mov cl,[es:bx+0x1]
L_2c98: sub_load ch,ch
L_2c9a: or_load ax,cx
L_2c9c: jmp short L_2ca4
L_2c9e: push word [si+0x6]
L_2ca1: call ui_read_packed
L_2ca4: pop si
L_2ca5: pop di
L_2ca6: mov_load sp,bp
L_2ca8: pop bp
L_2ca9: ret word 0x2

screen_cell_write_word:
        push bp
L_2cad: mov_load bp,sp
L_2caf: push di
L_2cb0: push si
L_2cb1: mov si,[bp+0x4]
L_2cb4: cmp word [screen_viewport_enabled],0x0
L_2cb9: jz short L_2ce0
L_2cbb: cmp word [si],0x0
L_2cbe: jnz short L_2ce0
L_2cc0: mov di,[bp+0x6]
L_2cc3: mov_load ax,di
L_2cc5: mov_load al,ah
L_2cc7: mov bx,[si+0x6]
L_2cca: mov_load cx,di
L_2ccc: les di,word [snapshot_buffer_far]
L_2cd0: mov [es:bx+di],al
L_2cd3: mov di,[si+0x6]
L_2cd6: les bx,word [snapshot_buffer_far]
L_2cda: mov [es:bx+di+0x1],cl
L_2cde: jmp short L_2ce9
L_2ce0: push word [bp+0x6]
L_2ce3: push word [si+0x6]
L_2ce6: call text_write_packed
L_2ce9: pop si
L_2cea: pop di
L_2ceb: mov_load sp,bp
L_2ced: pop bp
L_2cee: ret word 0x4
; bytes REA does not decode as code
L_2cf1: db 0x90

SECTION r2d37 start=2602 vstart=0x2d37
L_2d37: nop

SECTION r3250 start=2603 vstart=0x3250

program_exit_prompt:
        push bp
L_3251: mov_load bp,sp
L_3253: sub sp,0x4
L_3256: push si
L_3257: mov ax,0x329e
L_325a: push ax
L_325b: call ui_window_save
L_325e: pop bx
L_325f: mov_load si,ax
L_3261: mov [bp-0x2],dx
L_3264: mov ax,0x307
L_3267: push ax
L_3268: push word [0x1f7e]
L_326c: push word [0x42b8]
L_3270: call ui_write_string
L_3273: mov ax,0x31a
L_3276: push ax
L_3277: push word [0x1f7c]
L_327b: mov ax,0x1
L_327e: push ax
L_327f: call aspect_abort_yesno
L_3282: or_load ax,ax
L_3284: jz short L_3303
L_3286: cmp word [0x1d5e],0x2
L_328b: jnz short L_32d4
L_328d: call uart_carrier_detect
L_3290: or_load ax,ax
L_3292: jz short L_32d4
L_3294: call pcplus_flow_bell
L_3297: mov ax,0x307
L_329a: push ax
L_329b: push word [0x1f7e]
L_329f: push word [0x42ba]
L_32a3: call ui_write_string
L_32a6: mov ax,0x31a
L_32a9: push ax
L_32aa: push word [0x1f7c]
L_32ae: mov ax,0x1
L_32b1: push ax
L_32b2: call aspect_abort_yesno
L_32b5: or_load ax,ax
L_32b7: jnz short L_32c5
L_32b9: mov ax,0x4713
L_32bc: push ax
L_32bd: sub_load ax,ax
L_32bf: push ax
L_32c0: call program_shutdown
L_32c3: pop bx
L_32c4: pop bx
L_32c5: mov ax,0x1
L_32c8: push ax
L_32c9: call modem_hangup
L_32cc: pop bx
L_32cd: mov ax,0x1
L_32d0: push ax
L_32d1: call phone_log_record_call
L_32d4: cmp word [0x1d5e],0x0
L_32d9: jz short L_32f7
L_32db: call uart_carrier_detect
L_32de: or_load ax,ax
L_32e0: jz short L_32ea
L_32e2: mov ax,0x1
L_32e5: push ax
L_32e6: call modem_hangup
L_32e9: pop bx
L_32ea: mov ax,0x4714
L_32ed: push ax
L_32ee: mov ax,0x1
L_32f1: push ax
L_32f2: call program_shutdown
L_32f5: pop bx
L_32f6: pop bx
L_32f7: mov ax,0x4715
L_32fa: push ax
L_32fb: sub_load ax,ax
L_32fd: push ax
L_32fe: call program_shutdown
L_3301: pop bx
L_3302: pop bx
L_3303: push word [bp-0x2]
L_3306: push si
L_3307: mov ax,0x329e
L_330a: push ax
L_330b: call ui_window_restore
L_330e: add sp,0x6
L_3311: pop si
L_3312: mov_load sp,bp
L_3314: pop bp
L_3315: ret

SECTION r332e start=2801 vstart=0x332e
; bytes REA does not decode as code
L_332e: db 0xe8,0x29,0x38,0x83,0x3e,0x24,0x1d,0x01,0x1b,0xc0,0xf7,0xd8,0xa3,0x24,0x1d,0x0b
        db 0xc0,0x74,0x0a,0xb8,0x12,0x00,0x50,0xff,0x36,0xbc,0x42,0xeb,0x08,0xb8,0x12,0x00
        db 0x50,0xff,0x36,0xbe,0x42,0xe8,0x65,0xfe,0x5b,0x5b,0xe8,0xe7,0x37,0xc3

program_shutdown:
        push bp
L_335d: mov_load bp,sp
L_335f: mov ax,0xcf44
L_3362: push ax
L_3363: call aspect_path_change_directory
L_3366: cmp word [bp+0x4],0x0
L_336a: jz short L_3387
L_336c: cmp word [0x325e],0x2
L_3371: jnz short L_3381
L_3373: mov bx,[config_port_index]
L_3377: shl bx,1
L_3379: push word [bx+0x1cf8]
L_337d: call uart_disable_fifo
L_3380: pop bx
L_3381: call line_port_quiesce
L_3384: call uart_restore_state
L_3387: push word [uart_irq_vector]
L_338b: call uart_restore_interrupt
L_338e: pop bx
L_338f: call terminal_reset_underline_default
L_3392: call program_service_758a
L_3395: sub_load ax,ax
L_3397: push ax
L_3398: call program_service_76b4
L_339b: mov ax,[0xcf36]
L_339e: cmp [screen_rows],ax
L_33a2: jnz short L_33ad
L_33a4: mov ax,[0xcf42]
L_33a7: cmp [screen_columns_2],ax
L_33ab: jz short L_33be
L_33ad: mov ax,0x1
L_33b0: push ax
L_33b1: push word [0xcf36]
L_33b5: push word [0xcf38]
L_33b9: call program_service_2eaa
L_33bc: mov_load sp,bp
L_33be: mov ax,0x7
L_33c1: push ax
L_33c2: call terminal_reset_clear_video
L_33c5: mov ax,0x5
L_33c8: push ax
L_33c9: call modes_cursor_shape
L_33cc: pop bx
L_33cd: mov ax,0x200
L_33d0: push ax
L_33d1: mov ax,0xf
L_33d4: push ax
L_33d5: push word [bp+0x6]
L_33d8: call ui_write_string
L_33db: mov ax,0x3
L_33de: push ax
L_33df: sub_load ax,ax
L_33e1: push ax
L_33e2: call screen_cursor_pack
L_33e5: call cursor_shape_show
L_33e8: sub_load ax,ax
L_33ea: push ax
L_33eb: call crt_exit
L_33ee: pop bx
L_33ef: mov_load sp,bp
L_33f1: pop bp
L_33f2: ret

snapshot_prepare_screen:
        cmp word [screen_viewport_enabled],0x0
L_33f8: jz short L_3445
L_33fa: cmp word [screen_viewport_active],0x0
L_33ff: jz short L_3405
L_3401: sub_load ax,ax
L_3403: jmp short L_3408
L_3405: mov ax,0x1
L_3408: push ax
L_3409: call viewport_copy
L_340c: cmp word [status_line_hidden],0x0
L_3411: jnz short L_3445
L_3413: cmp word [screen_viewport_active],0x0
L_3418: jz short L_342e
L_341a: sub_load ax,ax
L_341c: push ax
L_341d: mov ax,[screen_columns_2]
L_3420: add ax,[0x7a84]
L_3424: push ax
L_3425: mov ax,[screen_right_column]
L_3428: add ax,[0x7a84]
L_342c: jmp short L_343d
L_342e: sub_load ax,ax
L_3430: push ax
L_3431: push word [0x7a84]
L_3435: mov ax,[0x7a84]
L_3438: add ax,[screen_viewport_left]
L_343c: dec ax
L_343d: push ax
L_343e: push word [0x1f6c]
L_3442: call chat_scroll
L_3445: ret

SECTION r369a start=3081 vstart=0x369a

transfer_file_exists_in_dir:
        push bp
L_369b: mov_load bp,sp
L_369d: sub sp,0x42
L_36a0: mov byte [bp-0x42],0x0
L_36a4: push word [bp+0x4]
L_36a7: call session_path_test
L_36aa: pop bx
L_36ab: or_load ax,ax
L_36ad: jz short L_36bc
L_36af: mov ax,0x1ea0
L_36b2: push ax
L_36b3: lea ax,[bp-0x42]
L_36b6: push ax
L_36b7: call crt_strcpy
L_36ba: pop bx
L_36bb: pop bx
L_36bc: push word [bp+0x4]
L_36bf: lea ax,[bp-0x42]
L_36c2: push ax
L_36c3: call crt_strcat
L_36c6: pop bx
L_36c7: pop bx
L_36c8: lea ax,[bp-0x42]
L_36cb: push ax
L_36cc: call phone_log_exists
L_36cf: pop bx
L_36d0: mov_load sp,bp
L_36d2: pop bp
L_36d3: ret

SECTION r3717 start=3139 vstart=0x3717

session_path_test:
        push bp
L_3718: mov_load bp,sp
L_371a: mov ax,0x5c
L_371d: push ax
L_371e: push word [bp+0x4]
L_3721: call crt_strrchr
L_3724: pop bx
L_3725: pop bx
L_3726: or_load ax,ax
L_3728: jnz short L_373f
L_372a: mov ax,0x3a
L_372d: push ax
L_372e: push word [bp+0x4]
L_3731: call crt_strrchr
L_3734: pop bx
L_3735: pop bx
L_3736: or_load ax,ax
L_3738: jnz short L_373f
L_373a: mov ax,0x1
L_373d: jmp short L_3741
L_373f: sub_load ax,ax
L_3741: mov_load sp,bp
L_3743: pop bp
L_3744: ret

SECTION r378b start=3185 vstart=0x378b

sound_alarm_if_enabled:
        cmp word [0x1d3e],0x0
L_3790: jz short L_379d
L_3792: mov ax,0xdc
L_3795: push ax
L_3796: mov ax,0x1
L_3799: push ax
L_379a: call sound_tone
L_379d: ret

ui_wait_two_seconds:
        call aspect_console_wait_second
L_37a1: call aspect_console_wait_second
L_37a4: ret

SECTION r3846 start=3211 vstart=0x3846

screen_find_filename:
        push bp
L_3847: mov_load bp,sp
L_3849: push word [bp+0x6]
L_384c: push word [bp+0x6]
L_384f: push word [bp+0x4]
L_3852: call screen_scan_for_filename
L_3855: mov_load sp,bp
L_3857: pop bp
L_3858: ret

screen_scan_for_filename:
        push bp
L_385a: mov_load bp,sp
L_385c: sub sp,0x90
L_3860: push di
L_3861: push si
L_3862: mov word [bp-0xa],0x1
L_3867: mov ax,[screen_columns]
L_386a: cmp ax,0x84
L_386d: jna short L_3872
L_386f: mov ax,0x84
L_3872: mov [bp-0x6],ax
L_3875: cmp word [0x1d6c],0x0
L_387a: jnz short L_387f
L_387c: jmp near L_3972
L_387f: sub_load al,al
L_3881: mov si,[bp-0x6]
L_3884: mov [bp+si-0x8f],al
L_3888: mov [bp-0x90],al
L_388c: mov [clipboard_work_name],al
L_388f: mov word [bp-0x4],0x0
L_3894: cmp word [bp+0x4],0x0
L_3898: jnz short L_38b3
L_389a: cmp word [bp+0x6],0x0
L_389e: jnz short L_38b3
L_38a0: cmp word [bp+0x8],0x0
L_38a4: jnz short L_38b3
L_38a6: mov ax,[screen_bottom_row]
L_38a9: mov [bp-0x2],ax
L_38ac: mov word [bp-0xa],0x0
L_38b1: jmp short L_38bb
L_38b3: mov al,[bp+0x5]
L_38b6: sub_load ah,ah
L_38b8: mov [bp-0x2],ax
L_38bb: cmp word [bp+0x8],0x1
L_38bf: sbb_load ax,ax
L_38c1: and al,0xfe
L_38c3: inc ax
L_38c4: mov [bp+0x8],ax
L_38c7: cmp word [bp+0x6],0x1
L_38cb: sbb_load ax,ax
L_38cd: and al,0xfe
L_38cf: inc ax
L_38d0: mov [bp+0x6],ax
L_38d3: dec ax
L_38d4: jnz short L_38db
L_38d6: mov ax,[screen_bottom_row]
L_38d9: jmp short L_38de
L_38db: mov ax,0xffff
L_38de: mov [bp-0x8],ax
L_38e1: call ui_cga_blank
L_38e4: lea si,[bp-0x8f]
L_38e8: push si
L_38e9: mov ax,[screen_video_row_bytes]
L_38ec: imul word [bp-0x2]
L_38ef: mov dx,[0x7a78]
L_38f3: push dx
L_38f4: push ax
L_38f5: push word [bp-0x6]
L_38f8: call snapshot_copy_original
L_38fb: mov_load di,ax
L_38fd: call ui_cga_unblank
L_3900: cmp word [bp-0xa],0x0
L_3904: jz short L_3918
L_3906: mov word [bp-0xa],0x0
L_390b: mov al,[bp+0x4]
L_390e: sub_load ah,ah
L_3910: mov_load di,ax
L_3912: lea si,[bp+di-0x8f]
L_3916: jmp short L_3922
L_3918: cmp word [bp+0x8],0xffffffffffffffff
L_391c: jnz short L_3922
L_391e: lea si,[bp+di-0x90]
L_3922: mov di,[bp-0x4]
L_3925: jmp short L_393a
L_3927: cmp byte [si],0x2e
L_392a: jnz short L_3937
L_392c: push si
L_392d: call screen_extract_filename_at_dot
L_3930: pop bx
L_3931: mov_load di,ax
L_3933: or_load di,di
L_3935: jnz short L_393f
L_3937: add si,[bp+0x8]
L_393a: cmp byte [si],0x0
L_393d: jnz short L_3927
L_393f: mov ax,[bp-0x8]
L_3942: mov cx,[bp+0x6]
L_3945: add [bp-0x2],cx
L_3948: cmp [bp-0x2],ax
L_394b: jz short L_3954
L_394d: mov [bp-0x4],di
L_3950: or_load di,di
L_3952: jz short L_38e1
L_3954: or_load di,di
L_3956: jz short L_3972
L_3958: mov al,[bp-0x2]
L_395b: sub al,[bp+0x6]
L_395e: mov_load ah,al
L_3960: sub_load al,al
L_3962: lea cx,[bp-0x90]
L_3966: sub_load di,cx
L_3968: mov_load cx,di
L_396a: dec cl
L_396c: sub_load ch,ch
L_396e: or_load ax,cx
L_3970: jmp short L_3975
L_3972: mov ax,0xffff
L_3975: pop si
L_3976: pop di
L_3977: mov_load sp,bp
L_3979: pop bp
L_397a: ret

screen_extract_filename_at_dot:
        push bp
L_397c: mov_load bp,sp
L_397e: sub sp,0x4
L_3981: push di
L_3982: push si
L_3983: mov si,[bp+0x4]
L_3986: mov al,[si+0x1]
L_3989: push ax
L_398a: call filename_char_is_delimiter
L_398d: pop bx
L_398e: or_load ax,ax
L_3990: jnz short L_39f4
L_3992: dec si
L_3993: mov al,[si]
L_3995: push ax
L_3996: call filename_char_is_delimiter
L_3999: pop bx
L_399a: or_load ax,ax
L_399c: jz short L_3992
L_399e: mov di,[bp+0x4]
L_39a1: inc si
L_39a2: sub_load di,si
L_39a4: cmp di,0x8
L_39a7: jg short L_39f4
L_39a9: cmp di,0x1
L_39ac: jl short L_39f4
L_39ae: push di
L_39af: mov [bp-0x4],si
L_39b2: push si
L_39b3: mov ax,0xce6a
L_39b6: push ax
L_39b7: call files_copy_wrapper
L_39ba: add sp,0x6
L_39bd: mov byte [di-0x3196],0x2e
L_39c2: mov_load ax,si
L_39c4: inc di
L_39c5: add_load ax,di
L_39c7: mov_load si,ax
L_39c9: mov word [bp-0x2],0x0
L_39ce: jmp short L_39df
L_39d0: cmp word [bp-0x2],0x3
L_39d4: jnl short L_39ea
L_39d6: lodsb
L_39d7: mov [di-0x3196],al
L_39db: inc di
L_39dc: inc word [bp-0x2]
L_39df: mov al,[si]
L_39e1: push ax
L_39e2: call filename_char_is_delimiter
L_39e5: pop bx
L_39e6: or_load ax,ax
L_39e8: jz short L_39d0
L_39ea: mov byte [di-0x3196],0x0
L_39ef: mov ax,[bp-0x4]
L_39f2: jmp short L_39f6
L_39f4: sub_load ax,ax
L_39f6: pop si
L_39f7: pop di
L_39f8: mov_load sp,bp
L_39fa: pop bp
L_39fb: ret

filename_char_is_delimiter:
        push bp
L_39fd: mov_load bp,sp
L_39ff: cmp byte [bp+0x4],0x21
L_3a03: jc short L_3a1e
L_3a05: cmp byte [bp+0x4],0x7e
L_3a09: ja short L_3a1e
L_3a0b: mov al,[bp+0x4]
L_3a0e: sub_load ah,ah
L_3a10: push ax
L_3a11: push word [filename_delimiters_ptr]
L_3a15: call crt_strchr
L_3a18: pop bx
L_3a19: pop bx
L_3a1a: or_load ax,ax
L_3a1c: jz short L_3a21
L_3a1e: mov ax,0x1
L_3a21: mov_load sp,bp
L_3a23: pop bp
L_3a24: ret

SECTION r3a55 start=3690 vstart=0x3a55

transfer_run_external_program:
        push bp
L_3a56: mov_load bp,sp
L_3a58: sub sp,0x50
L_3a5b: push si
L_3a5c: mov si,[bp+0x4]
L_3a5f: push si
L_3a60: call program_validate_name
L_3a63: pop bx
L_3a64: or_load ax,ax
L_3a66: jz short L_3a6d
L_3a68: mov ax,0x1
L_3a6b: jmp short L_3ab8
L_3a6d: mov bx,[transfer_protocol]
L_3a71: shl bx,1
L_3a73: push word [bx+0x2d82]
L_3a77: call external_tool_parameters
L_3a7a: pop bx
L_3a7b: or_load ax,ax
L_3a7d: jnz short L_3a68
L_3a7f: push si
L_3a80: lea ax,[bp-0x50]
L_3a83: push ax
L_3a84: call crt_strcpy
L_3a87: pop bx
L_3a88: pop bx
L_3a89: mov ax,0x474d
L_3a8c: push ax
L_3a8d: lea ax,[bp-0x50]
L_3a90: push ax
L_3a91: call crt_strcat
L_3a94: pop bx
L_3a95: pop bx
L_3a96: mov ax,0xce6a
L_3a99: push ax
L_3a9a: lea ax,[bp-0x50]
L_3a9d: push ax
L_3a9e: call crt_strcat
L_3aa1: pop bx
L_3aa2: pop bx
L_3aa3: mov ax,0x1
L_3aa6: push ax
L_3aa7: sub_load cx,cx
L_3aa9: push cx
L_3aaa: push ax
L_3aab: sub_load ax,ax
L_3aad: push ax
L_3aae: lea ax,[bp-0x50]
L_3ab1: push ax
L_3ab2: call meta_keys_program_service
L_3ab5: add sp,0xa
L_3ab8: pop si
L_3ab9: mov_load sp,bp
L_3abb: pop bp
L_3abc: ret

SECTION r3af8 start=3794 vstart=0x3af8

files_receive_timestamp:
        push bp
L_3af9: mov_load bp,sp
L_3afb: sub sp,0x50
L_3afe: push si
L_3aff: cmp word [transfer_file_dos_date],0x0
L_3b04: jz short L_3b51
L_3b06: mov ax,0xceea
L_3b09: push ax
L_3b0a: lea ax,[bp-0x50]
L_3b0d: push ax
L_3b0e: call crt_strcpy
L_3b11: pop bx
L_3b12: pop bx
L_3b13: push word [bp+0x4]
L_3b16: lea ax,[bp-0x50]
L_3b19: push ax
L_3b1a: call crt_strcat
L_3b1d: pop bx
L_3b1e: pop bx
L_3b1f: mov ax,0x8000
L_3b22: push ax
L_3b23: lea ax,[bp-0x50]
L_3b26: push ax
L_3b27: call crt_open
L_3b2a: pop bx
L_3b2b: pop bx
L_3b2c: mov_load si,ax
L_3b2e: mov word [bp-0xe],0x5701
L_3b33: mov [bp-0xc],si
L_3b36: mov ax,[transfer_file_dos_time]
L_3b39: mov [bp-0xa],ax
L_3b3c: mov ax,[transfer_file_dos_date]
L_3b3f: mov [bp-0x8],ax
L_3b42: lea ax,[bp-0xe]
L_3b45: push ax
L_3b46: push ax
L_3b47: call crt_intdos
L_3b4a: pop bx
L_3b4b: pop bx
L_3b4c: push si
L_3b4d: call files_close
L_3b50: pop bx
L_3b51: pop si
L_3b52: mov_load sp,bp
L_3b54: pop bp
L_3b55: ret

metadata_stat_file:
        push bp
L_3b57: mov_load bp,sp
L_3b59: sub sp,0x50
L_3b5c: push si
L_3b5d: mov ax,0xceea
L_3b60: push ax
L_3b61: lea ax,[bp-0x50]
L_3b64: push ax
L_3b65: call crt_strcpy
L_3b68: pop bx
L_3b69: pop bx
L_3b6a: push word [bp+0x4]
L_3b6d: lea ax,[bp-0x50]
L_3b70: push ax
L_3b71: call crt_strcat
L_3b74: pop bx
L_3b75: pop bx
L_3b76: sub_load ax,ax
L_3b78: push ax
L_3b79: lea ax,[bp-0x50]
L_3b7c: push ax
L_3b7d: call crt_open
L_3b80: pop bx
L_3b81: pop bx
L_3b82: mov_load si,ax
L_3b84: mov word [bp-0xe],0x5700
L_3b89: mov [bp-0xc],si
L_3b8c: lea ax,[bp-0xe]
L_3b8f: push ax
L_3b90: push ax
L_3b91: call crt_intdos
L_3b94: pop bx
L_3b95: pop bx
L_3b96: mov ax,[bp-0xa]
L_3b99: mov [transfer_file_dos_time],ax
L_3b9c: mov ax,[bp-0x8]
L_3b9f: mov [transfer_file_dos_date],ax
L_3ba2: push si
L_3ba3: call files_close
L_3ba6: pop bx
L_3ba7: pop si
L_3ba8: mov_load sp,bp
L_3baa: pop bp
L_3bab: ret

transfer_upload_dispatch:
        mov ax,[transfer_protocol]
L_3baf: dec ax
L_3bb0: cmp ax,strict word 0x11
L_3bb3: jna short L_3bb8
L_3bb5: jmp near L_3c62
L_3bb8: shl ax,1
L_3bba: xchg ax,bx
L_3bbb: jmp word near [cs:bx+0x3bc0]
L_3bc0: in al,byte 0x3b
L_3bc2: in al,dx
L_3bc3: cmp_load si,sp
L_3bc5: cmp ax,[bx+si]
L_3bc7: cmp al,0x5
L_3bc9: cmp al,0xd
L_3bcb: cmp al,0x15
L_3bcd: cmp al,0x1d
L_3bcf: cmp al,0x21
L_3bd1: cmp al,0x29
L_3bd3: cmp al,0x5
L_3bd5: cmp al,0x31
L_3bd7: cmp al,0x5
L_3bd9: cmp al,0x3d
L_3bdb: cmp al,0x41
L_3bdd: cmp al,0x46
L_3bdf: cmp al,0x4f
L_3be1: cmp al,0x58
L_3be3: cmp al,0x2b
; not reproducible as 8086 code; REA reads 3be5 as: rcl byte [bx+si-0x48],byte 0x6
L_3be5: db 0xc0,0x50,0xb8,0x06
L_3be9: add bl,ch
L_3beb: push cs
L_3bec: sub_load ax,ax
L_3bee: push ax
L_3bef: mov ax,0x2
L_3bf2: jmp short L_3c37
L_3bf4: sub_load ax,ax
L_3bf6: push ax
L_3bf7: mov ax,0x4
L_3bfa: push ax
L_3bfb: call transfer_telink_send
L_3bfe: jmp short L_3c60
L_3c00: sub_load ax,ax
L_3c02: push ax
L_3c03: jmp short L_3c37
L_3c05: sub_load ax,ax
L_3c07: push ax
L_3c08: call transfer_batch_send
L_3c0b: jmp short L_3c61
L_3c0d: sub_load ax,ax
L_3c0f: push ax
L_3c10: push ax
L_3c11: call transfer_external_hook
L_3c14: ret
L_3c15: sub_load ax,ax
L_3c17: push ax
L_3c18: mov ax,0x1
L_3c1b: jmp short L_3c5c
L_3c1d: call transfer_compuserve_bplus
L_3c20: ret
L_3c21: sub_load ax,ax
L_3c23: push ax
L_3c24: mov ax,0x8
L_3c27: jmp short L_3c37
L_3c29: sub_load ax,ax
L_3c2b: push ax
L_3c2c: mov ax,0xe
L_3c2f: jmp short L_3c37
L_3c31: sub_load ax,ax
L_3c33: push ax
L_3c34: mov ax,0x14
L_3c37: push ax
L_3c38: call transfer_xmodem_family
L_3c3b: jmp short L_3c60
L_3c3d: sub_load ax,ax
L_3c3f: jmp short L_3c49
L_3c41: mov ax,0x1
L_3c44: jmp short L_3c49
L_3c46: mov ax,0x2
L_3c49: push ax
L_3c4a: call transfer_external_upload
L_3c4d: jmp short L_3c61
L_3c4f: sub_load ax,ax
L_3c51: push ax
L_3c52: push ax
L_3c53: call zm_transfer_start
L_3c56: jmp short L_3c60
L_3c58: mov ax,0x1
L_3c5b: push ax
L_3c5c: push ax
L_3c5d: call transfer_ascii_start
L_3c60: pop bx
L_3c61: pop bx
L_3c62: ret

transfer_external_upload:
        push bp
L_3c64: mov_load bp,sp
L_3c66: mov bx,[bp+0x4]
L_3c69: shl bx,1
L_3c6b: cmp word [bx+0x2038],0x1
L_3c70: jnz short L_3c83
L_3c72: mov cl,0x4
L_3c74: mov ax,[bp+0x4]
L_3c77: shl ax,cl
L_3c79: add ax,0x1fd7
L_3c7c: push ax
L_3c7d: call transfer_run_external_program
L_3c80: pop bx
L_3c81: jmp short L_3c9d
L_3c83: sub_load ax,ax
L_3c85: push ax
L_3c86: mov bx,[bp+0x4]
L_3c89: shl bx,1
L_3c8b: push word [bx+0x2038]
L_3c8f: mov cl,0x4
L_3c91: mov ax,[bp+0x4]
L_3c94: shl ax,cl
L_3c96: add ax,0x1fd7
L_3c99: push ax
L_3c9a: call meta_keys_invoke
L_3c9d: mov_load sp,bp
L_3c9f: pop bp
L_3ca0: ret

transfer_external_download:
        push bp
L_3ca2: mov_load bp,sp
L_3ca4: mov bx,[bp+0x4]
L_3ca7: shl bx,1
L_3ca9: cmp word [bx+0x2038],0x1
L_3cae: jnz short L_3cc1
L_3cb0: mov cl,0x4
L_3cb2: mov ax,[bp+0x4]
L_3cb5: shl ax,cl
L_3cb7: add ax,0x2007
L_3cba: push ax
L_3cbb: call transfer_run_external_program
L_3cbe: pop bx
L_3cbf: jmp short L_3cdc
L_3cc1: mov ax,0x1
L_3cc4: push ax
L_3cc5: mov bx,[bp+0x4]
L_3cc8: shl bx,1
L_3cca: push word [bx+0x2038]
L_3cce: mov cl,0x4
L_3cd0: mov ax,[bp+0x4]
L_3cd3: shl ax,cl
L_3cd5: add ax,0x2007
L_3cd8: push ax
L_3cd9: call meta_keys_invoke
L_3cdc: mov_load sp,bp
L_3cde: pop bp
L_3cdf: ret

transfer_download_dispatch:
        mov ax,[transfer_protocol]
L_3ce3: dec ax
L_3ce4: cmp ax,strict word 0x11
L_3ce7: jna short L_3cec
L_3ce9: jmp near L_3d93
L_3cec: shl ax,1
L_3cee: xchg ax,bx
L_3cef: jmp word near [cs:bx+0x3cf4]
L_3cf4: sbb [di],bh
L_3cf6: sbb al,0x3d
L_3cf8: sbb [di],bh
L_3cfa: and al,0x3d
L_3cfc: sub al,0x3d
L_3cfe: xor [di],bh
L_3d00: cmp di,[di]
L_3d02: inc ax
L_3d03: cmp ax,0x3d44
L_3d06: dec sp
L_3d07: cmp ax,0x3d2c
L_3d0a: push sp
L_3d0b: cmp ax,0x3d5c
; jump table
L_3d0e: dw L_3d69,L_3d6d
L_3d12: jc short transfer_download_table_tail
L_3d14: jpo short transfer_download_case_block
L_3d16: xchg di,[di]
L_3d18: call transfer_modem7_receive
L_3d1b: ret
L_3d1c: sub_load ax,ax
L_3d1e: push ax
L_3d1f: mov ax,0x3
L_3d22: jmp short L_3d63
L_3d24: sub_load ax,ax
L_3d26: push ax
L_3d27: mov ax,0x1
L_3d2a: jmp short L_3d63
L_3d2c: call transfer_ymodem_batch_receive
L_3d2f: ret
L_3d30: mov ax,0x1
L_3d33: push ax
L_3d34: sub_load ax,ax
L_3d36: push ax
L_3d37: call transfer_external_hook
L_3d3a: ret
L_3d3b: sub_load ax,ax
L_3d3d: push ax
L_3d3e: jmp short L_3d8d
L_3d40: call transfer_compuserve_bplus
L_3d43: ret
L_3d44: sub_load ax,ax
L_3d46: push ax
L_3d47: mov ax,0x9
L_3d4a: jmp short L_3d63
L_3d4c: sub_load ax,ax
L_3d4e: push ax
L_3d4f: mov ax,0xf
L_3d52: jmp short L_3d63
L_3d54: sub_load ax,ax
L_3d56: push ax
L_3d57: mov ax,0x15
L_3d5a: jmp short L_3d63
L_3d5c: mov ax,0x474f
L_3d5f: push ax
L_3d60: mov ax,0x17
L_3d63: push ax
L_3d64: call transfer_xmodem_family
L_3d67: jmp short L_3d91
L_3d69: sub_load ax,ax
L_3d6b: jmp short L_3d75
L_3d6d: mov ax,0x1
L_3d70: jmp short L_3d75
L_3d72: mov ax,0x2
L_3d75: push ax
L_3d76: call transfer_external_download
L_3d79: jmp short L_3d92
L_3d7b: sub_load ax,ax
L_3d7d: push ax
L_3d7e: mov ax,0x1
L_3d81: push ax
L_3d82: call zm_transfer_start
L_3d85: jmp short L_3d91
L_3d87: mov ax,0x1
L_3d8a: push ax
L_3d8b: sub_load ax,ax
L_3d8d: push ax
L_3d8e: call transfer_ascii_start
L_3d91: pop bx
L_3d92: pop bx
L_3d93: ret

SECTION r3ed9 start=4462 vstart=0x3ed9

path_split_directory:
        push bp
L_3eda: mov_load bp,sp
L_3edc: sub sp,0x6
L_3edf: push di
L_3ee0: push si
L_3ee1: mov si,[bp+0x4]
L_3ee4: mov di,0xceea
L_3ee7: mov byte [di],0x0
L_3eea: mov ax,0x5c
L_3eed: push ax
L_3eee: push si
L_3eef: call crt_strrchr
L_3ef2: pop bx
L_3ef3: pop bx
L_3ef4: mov [bp-0x4],ax
L_3ef7: or_load ax,ax
L_3ef9: jz short L_3f0a
L_3efb: mov [bp-0x2],si
L_3efe: cmp [bp-0x4],si
L_3f01: jz short L_3f36
L_3f03: lodsb
L_3f04: inc di
L_3f05: mov [di-0x1],al
L_3f08: jmp short L_3efe
L_3f0a: mov [bp-0x6],di
L_3f0d: mov ax,0x3a
L_3f10: push ax
L_3f11: push si
L_3f12: call crt_strrchr
L_3f15: pop bx
L_3f16: pop bx
L_3f17: mov [bp-0x4],ax
L_3f1a: or_load ax,ax
L_3f1c: jz short L_3f30
L_3f1e: mov [bp-0x2],si
L_3f21: mov di,[bp-0x6]
L_3f24: cmp [bp-0x4],si
L_3f27: jz short L_3f36
L_3f29: lodsb
L_3f2a: inc di
L_3f2b: mov [di-0x1],al
L_3f2e: jmp short L_3f24
L_3f30: mov di,[bp-0x6]
L_3f33: mov si,[bp-0x2]
L_3f36: cmp word [bp-0x4],0x0
L_3f3a: jz short L_3f45
L_3f3c: mov al,[si]
L_3f3e: inc di
L_3f3f: mov [di-0x1],al
L_3f42: mov byte [di],0x0
L_3f45: pop si
L_3f46: pop di
L_3f47: mov_load sp,bp
L_3f49: pop bp
L_3f4a: ret

keyboard_escape_pressed:
        call keyboard_peek
L_3f4e: or_load ax,ax
L_3f50: jz short L_3f5e
L_3f52: call keyboard_read
L_3f55: cmp ax,strict word 0x1b
L_3f58: jnz short L_3f5e
L_3f5a: mov ax,0x1
L_3f5d: ret
L_3f5e: sub_load ax,ax
L_3f60: ret

SECTION r3fb0 start=4598 vstart=0x3fb0

screen_clear_full_window:
        sub_load ax,ax
L_3fb2: push ax
L_3fb3: push ax
L_3fb4: mov ah,[screen_bottom_row]
L_3fb8: sub_load al,al
L_3fba: or ax,[screen_right_column]
L_3fbe: push ax
L_3fbf: push word [terminal_attr_normal]
L_3fc3: call chat_scroll
L_3fc6: ret

SECTION r4056 start=4621 vstart=0x4056

ui_window_draw:
        push bp
L_4057: mov_load bp,sp
L_4059: push word [bp+0x8]
L_405c: push word [bp+0x6]
L_405f: push word [bp+0x4]
L_4062: push word [0x3352]
L_4066: call ui_draw_frame
L_4069: mov_load sp,bp
L_406b: pop bp
L_406c: ret word 0x6

ui_window_clear_draw:
        push bp
L_4070: mov_load bp,sp
L_4072: sub_load ax,ax
L_4074: push ax
L_4075: push word [bp+0x8]
L_4078: push word [bp+0x6]
L_407b: push word [bp+0x4]
L_407e: call erase_scroll_up
L_4081: push word [bp+0x8]
L_4084: push word [bp+0x6]
L_4087: push word [bp+0x4]
L_408a: push word [0x3352]
L_408e: call ui_draw_frame
L_4091: mov_load sp,bp
L_4093: pop bp
L_4094: ret word 0x6

SECTION r40c1 start=4686 vstart=0x40c1

uart_send_cr:
        mov ax,0xd
L_40c4: push ax
L_40c5: call uart_transmit_byte
L_40c8: ret

SECTION r40f6 start=4694 vstart=0x40f6

setup_apply_display_options:
        mov ax,[mouse_scale_x]
L_40f9: mov [0x7a50],ax
L_40fc: mov ax,[mouse_scale_y]
L_40ff: mov [0x7a52],ax
L_4102: mov ax,[0x1d1c]
L_4105: mov [0x3354],ax
L_4108: mov ax,[transfer_flow_gate]
L_410b: mov [0x3356],ax
L_410e: mov ax,[0x1d22]
L_4111: mov [0x9016],ax
L_4114: mov ax,[0x1d44]
L_4117: mov [0x7a92],ax
L_411a: mov ax,[0x1d3c]
L_411d: mov [0x7a94],ax
L_4120: call display_geometry
L_4123: ret

transfer_external_hook:
        push bp
L_4125: mov_load bp,sp
L_4127: mov ax,0x4751
L_412a: push ax
L_412b: push word [bp+0x6]
L_412e: push word [bp+0x4]
L_4131: sub_load ax,ax
L_4133: push ax
L_4134: call meta_keys_hook
L_4137: mov_load sp,bp
L_4139: pop bp
L_413a: ret word 0x4
; bytes REA does not decode as code
L_413d: db 0xb8,0x5c,0x47,0x50,0x2b,0xc0,0x50,0x2b,0xc9,0x51,0x50,0xe8,0x01,0x00,0xc3

SECTION r456a start=4780 vstart=0x456a

dos_critical_error_handler:
        push bp
L_456b: mov_load bp,sp
L_456d: push si
L_456e: push word [bp+0x4]
L_4571: call dos_critical_error_message
L_4574: pop bx
L_4575: mov_load si,ax
L_4577: cmp si,0x2
L_457a: jnz short L_45cd
L_457c: cmp word [0x7b4a],0x0
L_4581: jz short L_4592
L_4583: mov word [aspect_failure_flag],0x1
L_4589: mov ax,0xf7
L_458c: push ax
L_458d: call crt_exit
L_4590: jmp short L_45cc
L_4592: cmp [0x325e],si
L_4596: jnz short L_45a6
L_4598: mov bx,[config_port_index]
L_459c: shl bx,1
L_459e: push word [bx+0x1cf8]
L_45a2: call uart_disable_fifo
L_45a5: pop bx
L_45a6: call line_port_quiesce
L_45a9: call uart_restore_state
L_45ac: push word [uart_irq_vector]
L_45b0: call uart_restore_interrupt
L_45b3: pop bx
L_45b4: mov ax,0x7
L_45b7: push ax
L_45b8: call terminal_reset_clear_video
L_45bb: mov ax,0x3
L_45be: push ax
L_45bf: sub_load ax,ax
L_45c1: push ax
L_45c2: call screen_cursor_pack
L_45c5: mov ax,0x1
L_45c8: push ax
L_45c9: call crt_quick_exit
L_45cc: pop bx
L_45cd: mov_load ax,si
L_45cf: pop si
L_45d0: mov_load sp,bp
L_45d2: pop bp
L_45d3: ret

dos_critical_error_message:
        push bp
L_45d5: mov_load bp,sp
L_45d7: sub sp,0x1e
L_45da: push si
L_45db: mov ax,[bp+0x4]
L_45de: cmp ax,strict word 0xc
L_45e1: ja short L_4605
L_45e3: shl ax,1
L_45e5: xchg ax,bx
L_45e6: jmp word near [cs:bx+0x45eb]
; jump table
L_45eb: dw L_461b,L_4605,L_4621,L_4605,L_4605,L_4605,L_4605,L_4605,L_4605,L_4627,L_462d,L_4633,L_4639
L_4605: push word [bp+0x4]
L_4608: mov ax,0x43ca
L_460b: push ax
L_460c: lea ax,[bp-0x1e]
L_460f: push ax
L_4610: call crt_sprintf
L_4613: add sp,0x6
L_4616: lea si,[bp-0x1e]
L_4619: jmp short L_463d
L_461b: mov si,[0x477a]
L_461f: jmp short L_463d
L_4621: mov si,[0x4776]
L_4625: jmp short L_463d
L_4627: mov si,[0x4778]
L_462b: jmp short L_463d
L_462d: mov si,[0x477e]
L_4631: jmp short L_463d
L_4633: mov si,[0x477c]
L_4637: jmp short L_463d
L_4639: mov si,[0x4780]
L_463d: push si
L_463e: call dos_critical_error_prompt
L_4641: pop bx
L_4642: pop si
L_4643: mov_load sp,bp
L_4645: pop bp
L_4646: ret

dos_critical_error_prompt:
        push bp
L_4648: mov_load bp,sp
L_464a: sub sp,0x15a
L_464e: push si
L_464f: call sound_beep
L_4652: lea ax,[bp-0x15a]
L_4656: push ax
L_4657: push word [0x7a82]
L_465b: push word [screen_columns]
L_465f: call pcplus_screen_save
L_4662: push word [bp+0x4]
L_4665: mov ax,0x43e6
L_4668: push ax
L_4669: lea ax,[bp-0x52]
L_466c: push ax
L_466d: call crt_sprintf
L_4670: add sp,0x6
L_4673: lea ax,[bp-0x52]
L_4676: push ax
L_4677: call ui_status_message
L_467a: pop bx
L_467b: jmp short L_468a
L_467d: sub ax,strict word 0x9
L_4680: jz short L_469b
L_4682: sub ax,0x2cae
L_4685: jz short L_46a0
L_4687: call sound_beep
L_468a: call keyboard_read
L_468d: push ax
L_468e: call aspect_serial_upper_byte
L_4691: pop bx
L_4692: sub ax,strict word 0x49
L_4695: jnz short L_467d
L_4697: sub_load si,si
L_4699: jmp short L_46a3
L_469b: mov si,0x1
L_469e: jmp short L_46a3
L_46a0: mov si,0x2
L_46a3: lea ax,[bp-0x15a]
L_46a7: push ax
L_46a8: push word [0x7a82]
L_46ac: push word [screen_columns]
L_46b0: call pcplus_screen_restore
L_46b3: mov_load ax,si
L_46b5: pop si
L_46b6: mov_load sp,bp
L_46b8: pop bp
L_46b9: ret

SECTION r4861 start=5116 vstart=0x4861

uart_carrier_ok:
        cmp word [carrier_monitor_enabled],0x0
L_4866: jz short L_486c
L_4868: call uart_carrier_detect
L_486b: ret
L_486c: mov ax,0x1
L_486f: ret

SECTION r48a1 start=5131 vstart=0x48a1

phone_log_prepare:
        push bp
L_48a2: mov_load bp,sp
L_48a4: push si
L_48a5: mov ax,0x2
L_48a8: push ax
L_48a9: sub_load ax,ax
L_48ab: push ax
L_48ac: push ax
L_48ad: mov ax,0x4782
L_48b0: push ax
L_48b1: push word [bp+0x4]
L_48b4: call crt_fopen
L_48b7: pop bx
L_48b8: pop bx
L_48b9: push ax
L_48ba: mov_load si,ax
L_48bc: call crt_fseek
L_48bf: add sp,0x8
L_48c2: push si
L_48c3: call crt_fclose
L_48c6: pop bx
L_48c7: pop si
L_48c8: mov_load sp,bp
L_48ca: pop bp
L_48cb: ret

SECTION r4a04 start=5174 vstart=0x4a04

meta_editor_inverse:
        push bp
L_4a05: mov_load bp,sp
L_4a07: mov al,[bp+0x4]
L_4a0a: and ax,strict word 0x7
L_4a0d: mov cl,0x4
L_4a0f: shl ax,cl
L_4a11: mov dl,[bp+0x4]
L_4a14: and dx,0x70
L_4a17: sar dx,cl
L_4a19: or_load ax,dx
L_4a1b: pop bp
L_4a1c: ret

SECTION r4aa7 start=5199 vstart=0x4aa7

ui_field_key_filter:
        push bp
L_4aa8: mov_load bp,sp
L_4aaa: mov bx,[bp+0x4]
L_4aad: mov ax,[bx]
L_4aaf: cmp ax,strict word 0x2e
L_4ab2: jz short L_4ac7
L_4ab4: ja short L_4abe
L_4ab6: sub al,0xd
L_4ab8: jz short L_4ac2
L_4aba: sub al,0x13
L_4abc: jz short L_4ac7
L_4abe: sub_load ax,ax
L_4ac0: pop bp
L_4ac1: ret
L_4ac2: mov ax,0x63
L_4ac5: pop bp
L_4ac6: ret
L_4ac7: mov ax,0xff9d
L_4aca: pop bp
L_4acb: ret

ui_field_key_filter_ext:
        push bp
L_4acd: mov_load bp,sp
L_4acf: push si
L_4ad0: mov si,[bp+0x4]
L_4ad3: mov dx,[si]
L_4ad5: mov_load ax,dx
L_4ad7: sub ax,strict word 0x9
L_4ada: jz short L_4afe
L_4adc: sub ax,strict word 0x4
L_4adf: jz short L_4b06
L_4ae1: sub ax,strict word 0x13
L_4ae4: jz short L_4b0b
L_4ae6: sub ax,strict word 0xe
L_4ae9: jz short L_4b0b
L_4aeb: sub ax,0xed2
L_4aee: jz short L_4afe
L_4af0: sub ax,0x3500
L_4af3: jz short L_4afe
L_4af5: sub ax,0x3200
L_4af8: jz short L_4afe
L_4afa: sub_load ax,ax
L_4afc: jmp short L_4b0e
L_4afe: mov word [si],0xd
L_4b02: mov_load ax,dx
L_4b04: jmp short L_4b0e
L_4b06: mov ax,0x63
L_4b09: jmp short L_4b0e
L_4b0b: mov ax,0xff9d
L_4b0e: pop si
L_4b0f: mov_load sp,bp
L_4b11: pop bp
L_4b12: ret
; bytes REA does not decode as code
L_4b13: db 0x00,0xe8,0x64,0x78,0x50,0x2b,0xc0,0x50,0xe8,0x01,0x00,0xc3

SECTION r4cb4 start=5319 vstart=0x4cb4

aspect_dispatch_read:
        push si
L_4cb5: mov bx,[aspect_script_file]
L_4cb9: dec word [bx+0x2]
L_4cbc: mov bx,[aspect_script_file]
L_4cc0: cmp word [bx+0x2],0x0
L_4cc4: jl short L_4cd0
L_4cc6: mov si,[bx]
L_4cc8: inc word [bx]
L_4cca: mov al,[si]
L_4ccc: sub_load ah,ah
L_4cce: pop si
L_4ccf: ret
L_4cd0: push bx
L_4cd1: call crt_filbuf
L_4cd4: pop bx
L_4cd5: pop si
L_4cd6: ret

terminal_remote_script_line:
        push bp
L_4cd8: mov_load bp,sp
L_4cda: sub sp,0x8a
L_4cde: push di
L_4cdf: push si
L_4ce0: mov word [bp-0x2],0x0
L_4ce5: cmp word [aspect_script_file],0x0
L_4cea: jnz short L_4cf3
L_4cec: cmp word [0x1d62],0x0
L_4cf1: jnz short L_4cf6
L_4cf3: jmp near L_4dd4
L_4cf6: sub_load di,di
L_4cf8: mov si,[bp-0x4]
L_4cfb: jmp short L_4d29
L_4cfd: call uart_header_byte
L_4d00: mov_load si,ax
L_4d02: mov [bp+di-0x8a],al
L_4d06: inc di
L_4d07: cmp si,0xd
L_4d0a: jz short L_4d2f
L_4d0c: cmp si,0xffffffffffffffff
L_4d0f: jz short L_4d2f
L_4d11: cmp si,0x20
L_4d14: jl short L_4d1b
L_4d16: cmp si,0x7f
L_4d19: jng short L_4d21
L_4d1b: cmp word [bp-0x2],0x0
L_4d1f: jz short L_4d2f
L_4d21: cmp si,0x22
L_4d24: jnz short L_4d29
L_4d26: inc word [bp-0x2]
L_4d29: cmp di,0x82
L_4d2d: jl short L_4cfd
L_4d2f: cmp si,0xd
L_4d32: jz short L_4d4a
L_4d34: inc si
L_4d35: jz short L_4d40
L_4d37: cmp di,0x82
L_4d3b: jz short L_4d40
L_4d3d: jmp near L_4de3
L_4d40: mov ax,0x6e
L_4d43: push ax
L_4d44: call aspect_string_error
L_4d47: jmp near L_4de3
L_4d4a: mov ax,0x4eac
L_4d4d: push ax
L_4d4e: lea ax,[bp+di-0x8a]
L_4d52: push ax
L_4d53: call crt_strcpy
L_4d56: pop bx
L_4d57: pop bx
L_4d58: mov ax,0x4994
L_4d5b: push ax
L_4d5c: mov ax,0x49a8
L_4d5f: push ax
L_4d60: call crt_strcpy
L_4d63: pop bx
L_4d64: pop bx
L_4d65: mov ax,0x4eae
L_4d68: push ax
L_4d69: mov ax,0x49a0
L_4d6c: push ax
L_4d6d: call help_resolve
L_4d70: pop bx
L_4d71: push ax
L_4d72: call crt_fopen
L_4d75: pop bx
L_4d76: pop bx
L_4d77: mov_load si,ax
L_4d79: or_load si,si
L_4d7b: jz short L_4d40
L_4d7d: push si
L_4d7e: mov ax,0x49ae
L_4d81: push ax
L_4d82: call crt_fputs
L_4d85: pop bx
L_4d86: pop bx
L_4d87: push si
L_4d88: lea ax,[bp-0x8a]
L_4d8c: push ax
L_4d8d: call crt_fputs
L_4d90: pop bx
L_4d91: pop bx
L_4d92: push si
L_4d93: mov ax,0x49ba
L_4d96: push ax
L_4d97: call crt_fputs
L_4d9a: pop bx
L_4d9b: pop bx
L_4d9c: push si
L_4d9d: call crt_fclose
L_4da0: pop bx
L_4da1: mov ax,0x49a0
L_4da4: push ax
L_4da5: mov cx,0x1
L_4da8: push cx
L_4da9: call meta_keys_aspect_service
L_4dac: mov ax,0x49a0
L_4daf: push ax
L_4db0: call help_resolve
L_4db3: pop bx
L_4db4: push ax
L_4db5: call crt_unlink
L_4db8: pop bx
L_4db9: mov ax,0x499a
L_4dbc: push ax
L_4dbd: mov ax,0x49a8
L_4dc0: push ax
L_4dc1: call crt_strcpy
L_4dc4: pop bx
L_4dc5: pop bx
L_4dc6: mov ax,0x49a0
L_4dc9: push ax
L_4dca: call help_resolve
L_4dcd: pop bx
L_4dce: push ax
L_4dcf: call crt_unlink
L_4dd2: jmp short L_4de2
L_4dd4: cmp word [0x8ff6],0x0
L_4dd9: jz short L_4de3
L_4ddb: mov ax,0x4
L_4dde: push ax
L_4ddf: call terminal_render_character
L_4de2: pop bx
L_4de3: pop si
L_4de4: pop di
L_4de5: mov_load sp,bp
L_4de7: pop bp
L_4de8: ret

aspect_poll_events:
        call terminal_check_carrier_change
L_4dec: cmp word [aspect_when_disconnect_armed],0x0
L_4df1: jz short L_4e01
L_4df3: call uart_carrier_detect
L_4df6: or_load ax,ax
L_4df8: jnz short L_4e01
L_4dfa: mov ax,0x3
L_4dfd: push ax
L_4dfe: call aspect_when_trigger
L_4e01: mov word [help_context],0xffff
L_4e07: cmp word [0xe380],0x0
L_4e0c: jnz short L_4e31
L_4e0e: call keyboard_peek
L_4e11: or_load ax,ax
L_4e13: jz short L_4e31
L_4e15: call keyboard_read
L_4e18: mov [menu_command_key],ax
L_4e1b: cmp ax,strict word 0x1b
L_4e1e: jnz short L_4e2e
L_4e20: call aspect_get_cancel_pending
L_4e23: or_load ax,ax
L_4e25: jz short L_4e31
L_4e27: call aspect_when_abort
L_4e2a: mov ax,0x1
L_4e2d: ret
L_4e2e: call monitor_dispatch_key
L_4e31: sub_load ax,ax
L_4e33: ret

aspect_poll_escape:
        mov word [menu_command_key],0x0
L_4e3a: call aspect_poll_events
L_4e3d: or_load ax,ax
L_4e3f: jnz short L_4e67
L_4e41: cmp word [menu_command_key],0x1b
L_4e46: jz short L_4e67
L_4e48: cmp [0xe380],ax
L_4e4c: jz short L_4e64
L_4e4e: call keyboard_peek
L_4e51: or_load ax,ax
L_4e53: jz short L_4e64
L_4e55: call keyboard_peek
L_4e58: push ax
L_4e59: call keyboard_normalize_bios
L_4e5c: cmp ax,strict word 0x1b
L_4e5f: jz short L_4e67
L_4e61: call keyboard_read
L_4e64: sub_load ax,ax
L_4e66: ret
L_4e67: mov ax,0x1
L_4e6a: ret

SECTION r4ebc start=5758 vstart=0x4ebc

aspect_when_abort:
        push bp
L_4ebd: mov_load bp,sp
L_4ebf: sub sp,0x52
L_4ec2: cmp word [0xe384],0x0
L_4ec7: jz short L_4ee7
L_4ec9: push word [aspect_script_file]
L_4ecd: call crt_ftell
L_4ed0: pop bx
L_4ed1: push dx
L_4ed2: push ax
L_4ed3: mov ax,0x495c
L_4ed6: push ax
L_4ed7: lea ax,[bp-0x52]
L_4eda: push ax
L_4edb: call crt_sprintf
L_4ede: add sp,0x8
L_4ee1: lea bx,[bp-0x52]
L_4ee4: call ui_error_message
L_4ee7: mov ax,0xffff
L_4eea: mov [aspect_abort_state],ax
L_4eed: push ax
L_4eee: mov ax,0xe3ac
L_4ef1: push ax
L_4ef2: call crt_longjmp
L_4ef5: pop bx
L_4ef6: pop bx
L_4ef7: mov_load sp,bp
L_4ef9: pop bp
L_4efa: ret

aspect_string_error:
        push bp
L_4efc: mov_load bp,sp
L_4efe: sub sp,0x52
L_4f01: push di
L_4f02: push si
L_4f03: cmp word [aspect_abort_state],0xffffffffffffffff
L_4f08: jz short L_4f80
L_4f0a: mov si,[bp+0x4]
L_4f0d: cmp si,0x64
L_4f10: jc short L_4f1c
L_4f12: mov_load bx,si
L_4f14: shl bx,1
L_4f16: mov di,[bx+0x4a1e]
L_4f1a: jmp short L_4f24
L_4f1c: mov_load bx,si
L_4f1e: shl bx,1
L_4f20: mov di,[bx+0x4ade]
L_4f24: cmp word [aspect_script_file],0x0
L_4f29: jz short L_4f54
L_4f2b: cmp word [0xe384],0x0
L_4f30: jz short L_4f54
L_4f32: push di
L_4f33: push word [aspect_script_file]
L_4f37: call crt_ftell
L_4f3a: pop bx
L_4f3b: sub ax,strict word 0x1
L_4f3e: sbb dx,0x0
L_4f41: push dx
L_4f42: push ax
L_4f43: push si
L_4f44: mov ax,0x4ab8
L_4f47: push ax
L_4f48: lea ax,[bp-0x52]
L_4f4b: push ax
L_4f4c: call crt_sprintf
L_4f4f: add sp,0xc
L_4f52: jmp short L_4f64
L_4f54: push di
L_4f55: push si
L_4f56: mov ax,0x4ad2
L_4f59: push ax
L_4f5a: lea ax,[bp-0x52]
L_4f5d: push ax
L_4f5e: call crt_sprintf
L_4f61: add sp,0x8
L_4f64: lea bx,[bp-0x52]
L_4f67: call ui_error_message
L_4f6a: cmp word [aspect_script_file],0x0
L_4f6f: jz short L_4f80
L_4f71: cmp si,0x64
L_4f74: jnc short L_4f7d
L_4f76: call aspect_get_cancel_pending
L_4f79: or_load ax,ax
L_4f7b: jz short L_4f80
L_4f7d: call aspect_when_abort
L_4f80: pop si
L_4f81: pop di
L_4f82: mov_load sp,bp
L_4f84: pop bp
L_4f85: ret word 0x2

aspect_error_code_106:
        mov ax,0x6a
L_4f8b: push ax
L_4f8c: call aspect_string_error
L_4f8f: ret

aspect_error_code_111:
        mov ax,0x6f
L_4f93: push ax
L_4f94: call aspect_string_error
L_4f97: ret
L_4f98: mov ax,0x4942
L_4f9b: push ax
L_4f9c: sub_load ax,ax
L_4f9e: push ax
L_4f9f: call program_shutdown
L_4fa2: pop bx
L_4fa3: pop bx
L_4fa4: ret
L_4fa5: sub_load ax,ax
L_4fa7: push ax
L_4fa8: call terminal_erase_to_end
L_4fab: ret
L_4fac: mov ax,0x1
L_4faf: push ax
L_4fb0: call terminal_erase_to_end
L_4fb3: ret

SECTION r4ff6 start=6006 vstart=0x4ff6

aspect_cmd_download:
        mov ax,0x1
L_4ff9: push ax
L_4ffa: call aspect_transfer_select
L_4ffd: ret
L_4ffe: mov ax,0x1
L_5001: push ax
L_5002: call config_block_swap
L_5005: pop bx
L_5006: call host_mode_run
L_5009: mov [aspect_failure_flag],ax
L_500c: sub_load ax,ax
L_500e: push ax
L_500f: call config_block_swap
L_5012: pop bx
L_5013: jmp near screen_viewport_refresh
L_5016: call aspect_string_read
L_5019: push ax
L_501a: call directory_open_by_name
L_501d: pop bx
L_501e: cmp ax,strict word 0x1
L_5021: sbb_load ax,ax
L_5023: neg ax
L_5025: mov [aspect_failure_flag],ax
L_5028: ret

SECTION r5058 start=6057 vstart=0x5058

aspect_cmd_keyload:
        call aspect_string_read
L_505b: push ax
L_505c: mov ax,0x21d8
L_505f: push ax
L_5060: call crt_strcpy
L_5063: pop bx
L_5064: pop bx
L_5065: call keymap_select_key_file
L_5068: cmp ax,strict word 0x1
L_506b: sbb_load ax,ax
L_506d: neg ax
L_506f: mov [aspect_failure_flag],ax
L_5072: ret
L_5073: call aspect_console_read_pause
L_5076: push ax
L_5077: call aspect_end_wait_delay
L_507a: ret

SECTION r50aa start=6092 vstart=0x50aa

aspect_cmd_stub_group:
        jmp near setup_write_prm_file
L_50ad: mov ax,0x4942
L_50b0: push ax
L_50b1: mov ax,0x1
L_50b4: push ax
L_50b5: call program_shutdown
L_50b8: pop bx
L_50b9: pop bx
L_50ba: ret
L_50bb: call aspect_string_read
L_50be: push ax
L_50bf: call redisplay_save_history_file
L_50c2: pop bx
L_50c3: mov [aspect_failure_flag],ax
L_50c6: ret

SECTION r5157 start=6121 vstart=0x5157

aspect_cmd_upload:
        sub_load ax,ax
L_5159: push ax
L_515a: call aspect_transfer_select
L_515d: ret
L_515e: call aspect_read_integer_operand
L_5161: mov [menu_command_key],ax
L_5164: cmp ax,0x6c00
L_5167: jz short L_516c
L_5169: call monitor_dispatch_key
L_516c: ret
L_516d: call aspect_read_integer_operand
L_5170: push ax
L_5171: call terminal_render_character
L_5174: pop bx
L_5175: ret

SECTION r517f start=6152 vstart=0x517f

aspect_cmd_string_arg:
        call aspect_string_read
L_5182: push ax
L_5183: call file_view_dialog
L_5186: pop bx
L_5187: ret

SECTION r5345 start=6161 vstart=0x5345
; bytes REA does not decode as code
L_5345: db 0xe8,0x77,0x7a,0x50,0xe8,0xc4,0xb2,0x5b,0xc3

aspect_when_match_char:
        push bp
L_534f: mov_load bp,sp
L_5351: sub sp,0x2
L_5354: push di
L_5355: push si
L_5356: cmp word [aspect_when_case_sensitive],0x0
L_535b: jnz short L_5367
L_535d: push word [bp+0x4]
L_5360: call aspect_serial_upper_byte
L_5363: pop bx
L_5364: mov [bp+0x4],ax
L_5367: sub_load di,di
L_5369: mov [bp-0x2],di
L_536c: mov_load si,di
L_536e: jmp short L_53b4
L_5370: cmp word [si-0x1e0c],0x0
L_5375: jz short L_53b0
L_5377: mov bx,[si-0x1e0c]
L_537b: mov al,[bx]
L_537d: sub_load ah,ah
L_537f: cmp ax,[bp+0x4]
L_5382: jz short L_539f
L_5384: mov al,[si-0x1e5f]
L_5388: cmp ax,[bp+0x4]
L_538b: jnz short L_5392
L_538d: mov ax,0x1
L_5390: jmp short L_5394
L_5392: sub_load ax,ax
L_5394: add_load ax,si
L_5396: add ax,0xe1a1
L_5399: mov [si-0x1e0c],ax
L_539d: jmp short L_53b0
L_539f: inc word [si-0x1e0c]
L_53a3: mov bx,[si-0x1e0c]
L_53a7: cmp byte [bx],0x0
L_53aa: jnz short L_53b0
L_53ac: push di
L_53ad: call aspect_when_trigger
L_53b0: add si,0x56
L_53b3: inc di
L_53b4: cmp si,0xac
L_53b8: jng short L_5370
L_53ba: pop si
L_53bb: pop di
L_53bc: mov_load sp,bp
L_53be: pop bp
L_53bf: ret word 0x2

aspect_when_trigger:
        push bp
L_53c3: mov_load bp,sp
L_53c5: push di
L_53c6: push si
L_53c7: mov si,[bp+0x4]
L_53ca: mov_load ax,si
L_53cc: mov cx,0x56
L_53cf: imul cx
L_53d1: mov_load bx,ax
L_53d3: cmp byte [bx-0x1e60],0x32
L_53d8: jnz short L_53e8
L_53da: mov_load ax,si
L_53dc: imul cx
L_53de: add ax,0xe1ca
L_53e1: push ax
L_53e2: call modem_send_original
L_53e5: pop bx
L_53e6: jmp short L_5409
L_53e8: inc word [aspect_when_fire_count]
L_53ec: mov_load ax,si
L_53ee: imul cx
L_53f0: mov_load bx,ax
L_53f2: push word [bx-0x1e34]
L_53f6: push word [bx-0x1e36]
L_53fa: mov_load di,bx
L_53fc: call aspect_flow_call
L_53ff: cmp byte [di-0x1e60],0xc8
L_5404: jnz short L_5409
L_5406: call aspect_flow_push_frame
L_5409: cmp si,0x2
L_540c: jg short L_5423
L_540e: mov_load ax,si
L_5410: mov cx,0x56
L_5413: imul cx
L_5415: mov_load bx,ax
L_5417: add bx,0xe1a1
L_541b: mov_load si,ax
L_541d: mov [si-0x1e0c],bx
L_5421: jmp short L_5429
L_5423: mov word [aspect_when_disconnect_armed],0x0
L_5429: pop si
L_542a: pop di
L_542b: mov_load sp,bp
L_542d: pop bp
L_542e: ret word 0x2

SECTION r546c start=6397 vstart=0x546c
; bytes REA does not decode as code
L_546c: db 0x83,0x3e,0x8e,0xe3,0x00,0x75,0x11,0xb8,0x01,0x00,0x50,0xb8,0xc8,0x00,0x50,0xe8
        db 0x4d,0x79,0x50,0xe8,0xb9,0x78,0x5b,0xc3,0xe8,0x54,0x72,0x50,0xe8,0x70,0x79,0xc3

aspect_transfer_select:
        push bp
L_548d: mov_load bp,sp
L_548f: push si
L_5490: call cursor_shape_hide
L_5493: mov ax,0x1
L_5496: push ax
L_5497: call config_block_swap
L_549a: pop bx
L_549b: mov si,[external_protocol_types+6]
L_549f: call aspect_dispatch_read
L_54a2: mov cx,0x6
L_54a5: imul cx
L_54a7: mov_load bx,ax
L_54a9: mov ax,[bx+0x4ddc]
L_54ad: mov [transfer_protocol],ax
L_54b0: push word [bp+0x4]
L_54b3: call word near [bx+0x4dda]
L_54b7: mov [external_protocol_types+6],si
L_54bb: sub_load ax,ax
L_54bd: push ax
L_54be: call config_block_swap
L_54c1: pop bx
L_54c2: call cursor_shape_show
L_54c5: pop si
L_54c6: mov_load sp,bp
L_54c8: pop bp
L_54c9: ret word 0x2
; bytes REA does not decode as code
L_54cc: db 0xe8,0x6e,0xec,0xa3,0x24,0xd1,0xc2,0x02,0x00

aspect_xfer_kermit:
        push bp
L_54d6: mov_load bp,sp
L_54d8: cmp word [bp+0x4],0x0
L_54dc: jz short L_54e6
L_54de: mov ax,0x1
L_54e1: push ax
L_54e2: sub_load ax,ax
L_54e4: jmp short L_54ed
L_54e6: mov ax,0x2
L_54e9: push ax
L_54ea: call aspect_string_read
L_54ed: push ax
L_54ee: call transfer_external_hook
L_54f1: mov [aspect_failure_flag],ax
L_54f4: mov_load sp,bp
L_54f6: pop bp
L_54f7: ret word 0x2

aspect_xfer_modem7:
        push bp
L_54fb: mov_load bp,sp
L_54fd: push word [bp+0x4]
L_5500: mov ax,0x6
L_5503: push ax
L_5504: call aspect_xfer_batch_engine
L_5507: mov_load sp,bp
L_5509: pop bp
L_550a: ret word 0x2

aspect_xfer_sealink:
        push bp
L_550e: mov_load bp,sp
L_5510: cmp word [bp+0x4],0x0
L_5514: jz short L_5524
L_5516: mov ax,0x2c7c
L_5519: push ax
L_551a: mov ax,0x17
L_551d: push ax
L_551e: call transfer_xmodem_family
L_5521: pop bx
L_5522: jmp short L_552b
L_5524: call aspect_string_read
L_5527: push ax
L_5528: call transfer_batch_send
L_552b: pop bx
L_552c: mov_load sp,bp
L_552e: pop bp
L_552f: ret word 0x2

aspect_xfer_telink:
        push bp
L_5533: mov_load bp,sp
L_5535: push word [bp+0x4]
L_5538: mov ax,0x4
L_553b: push ax
L_553c: call aspect_xfer_batch_engine
L_553f: mov_load sp,bp
L_5541: pop bp
L_5542: ret word 0x2

aspect_xfer_ymodem:
        push bp
L_5546: mov_load bp,sp
L_5548: cmp word [bp+0x4],0x0
L_554c: jz short L_5553
L_554e: call transfer_ymodem_batch_receive
L_5551: jmp short L_555b
L_5553: call aspect_string_read
L_5556: push ax
L_5557: call transfer_batch_send
L_555a: pop bx
L_555b: mov_load sp,bp
L_555d: pop bp
L_555e: ret word 0x2

aspect_xfer_block_engine:
        push bp
L_5562: mov_load bp,sp
L_5564: call aspect_string_read
L_5567: push ax
L_5568: push word [bp+0x4]
L_556b: call transfer_xmodem_family
L_556e: pop bx
L_556f: pop bx
L_5570: mov_load sp,bp
L_5572: pop bp
L_5573: ret word 0x2

aspect_xfer_batch_engine:
        push bp
L_5577: mov_load bp,sp
L_5579: cmp word [bp+0x6],0x0
L_557d: jz short L_5584
L_557f: call transfer_modem7_receive
L_5582: jmp short L_5590
L_5584: call aspect_string_read
L_5587: push ax
L_5588: push word [bp+0x4]
L_558b: call transfer_telink_send
L_558e: pop bx
L_558f: pop bx
L_5590: mov_load sp,bp
L_5592: pop bp
L_5593: ret word 0x4

aspect_xfer_xmodem_1k:
        push bp
L_5597: mov_load bp,sp
L_5599: cmp word [bp+0x4],0x1
L_559d: sbb_load ax,ax
L_559f: add ax,strict word 0x3
L_55a2: push ax
L_55a3: call aspect_xfer_block_engine
L_55a6: mov_load sp,bp
L_55a8: pop bp
L_55a9: ret word 0x2

aspect_xfer_xmodem_1k_g:
        push bp
L_55ad: mov_load bp,sp
L_55af: cmp word [bp+0x4],0x1
L_55b3: sbb_load ax,ax
L_55b5: add ax,strict word 0xf
L_55b8: push ax
L_55b9: call aspect_xfer_block_engine
L_55bc: mov_load sp,bp
L_55be: pop bp
L_55bf: ret word 0x2

aspect_xfer_ascii_engine:
        push bp
L_55c3: mov_load bp,sp
L_55c5: cmp word [bp+0x6],0x0
L_55c9: jz short L_55e1
L_55cb: push word [bp+0x4]
L_55ce: sub_load ax,ax
L_55d0: push ax
L_55d1: mov ax,0x4eb2
L_55d4: push ax
L_55d5: call aspect_string_read
L_55d8: push ax
L_55d9: call transfer_ascii_receive
L_55dc: add sp,0x8
L_55df: jmp short L_55ed
L_55e1: push word [bp+0x4]
L_55e4: call aspect_string_read
L_55e7: push ax
L_55e8: call transfer_ascii_send
L_55eb: pop bx
L_55ec: pop bx
L_55ed: call screen_viewport_refresh
L_55f0: mov_load sp,bp
L_55f2: pop bp
L_55f3: ret word 0x4

aspect_xfer_ascii:
        push bp
L_55f7: mov_load bp,sp
L_55f9: push word [bp+0x4]
L_55fc: sub_load ax,ax
L_55fe: push ax
L_55ff: call aspect_xfer_ascii_engine
L_5602: mov_load sp,bp
L_5604: pop bp
L_5605: ret word 0x2

aspect_xfer_raw_ascii:
        push bp
L_5609: mov_load bp,sp
L_560b: push word [bp+0x4]
L_560e: mov ax,0x1
L_5611: push ax
L_5612: call aspect_xfer_ascii_engine
L_5615: mov_load sp,bp
L_5617: pop bp
L_5618: ret word 0x2

aspect_xfer_imodem:
        push bp
L_561c: mov_load bp,sp
L_561e: cmp word [bp+0x4],0x1
L_5622: sbb_load ax,ax
L_5624: add ax,strict word 0x15
L_5627: push ax
L_5628: call aspect_xfer_block_engine
L_562b: mov_load sp,bp
L_562d: pop bp
L_562e: ret word 0x2

aspect_xfer_wxmodem:
        push bp
L_5632: mov_load bp,sp
L_5634: cmp word [bp+0x4],0x1
L_5638: sbb_load ax,ax
L_563a: add ax,strict word 0x9
L_563d: push ax
L_563e: call aspect_xfer_block_engine
L_5641: mov_load sp,bp
L_5643: pop bp
L_5644: ret word 0x2

aspect_xfer_xmodem:
        push bp
L_5648: mov_load bp,sp
L_564a: cmp word [bp+0x4],0x1
L_564e: sbb_load ax,ax
L_5650: inc ax
L_5651: push ax
L_5652: call aspect_xfer_block_engine
L_5655: mov_load sp,bp
L_5657: pop bp
L_5658: ret word 0x2

aspect_xfer_zmodem:
        push bp
L_565c: mov_load bp,sp
L_565e: push si
L_565f: cmp word [bp+0x4],0x0
L_5663: jz short L_5669
L_5665: sub_load si,si
L_5667: jmp short L_566e
L_5669: call aspect_string_read
L_566c: mov_load si,ax
L_566e: push si
L_566f: push word [bp+0x4]
L_5672: call zm_transfer_start
L_5675: pop bx
L_5676: pop bx
L_5677: pop si
L_5678: mov_load sp,bp
L_567a: pop bp
L_567b: ret word 0x2

SECTION r58ea start=6927 vstart=0x58ea
; bytes REA does not decode as code
L_58ea: db 0xb8,0x38,0xe4,0x50,0xe8,0x57,0x37,0x5b,0xa3,0x5a,0xe4,0x0b,0xc0,0x75,0x05,0xe8
        db 0x77,0x75,0xeb,0x2b,0x3d,0x01,0x00,0x75,0x07,0xe8,0x79,0x75,0xb8,0x01,0x00,0xc3
        db 0x83,0x3e,0x1a,0x1e,0x00,0x74,0x0d,0x83,0x3e,0x32,0xe4,0x00,0x75,0x06,0xe8,0x64
        db 0x75,0x2b,0xc0,0xc3,0xe8,0xfa,0x75,0xff,0x36,0x68,0x5b,0xe8,0xe7,0x75,0x5b,0xe8
        db 0x6b,0x75,0xe8,0x74,0x75,0xe8,0x59,0x75,0xc3

host_abort_to_main:
        push bp
L_5934: mov_load bp,sp
L_5936: cmp byte [host_current_time],0x0
L_593b: jnz short L_5940
L_593d: call host_format_session_time
L_5940: sub_load ax,ax
L_5942: mov [host_log_disabled],ax
L_5945: mov [host_sysop_logon],ax
L_5948: mov [host_local_session],ax
L_594b: mov byte [host_user_name],0x0
L_5950: mov ax,0x1
L_5953: mov [0x5ab6],ax
L_5956: mov [host_echo_to_history],ax
L_5959: call terminal_clear_home
L_595c: push word [bp+0x4]
L_595f: mov ax,0xe438
L_5962: push ax
L_5963: call crt_longjmp
L_5966: pop bx
L_5967: pop bx
L_5968: mov_load sp,bp
L_596a: pop bp
L_596b: ret

host_send_file:
        push bp
L_596d: mov_load bp,sp
L_596f: sub sp,0x42
L_5972: push si
L_5973: lea ax,[bp-0x42]
L_5976: push ax
L_5977: call host_announce_send
L_597a: pop bx
L_597b: or_load ax,ax
L_597d: jnz short L_5982
L_597f: jmp near L_5a4f
L_5982: mov si,[transfer_protocol]
L_5986: cmp si,0x6
L_5989: jnz short L_5999
L_598b: mov ax,0x2
L_598e: push ax
L_598f: lea ax,[bp-0x42]
L_5992: push ax
L_5993: call transfer_external_hook
L_5996: jmp near L_5a32
L_5999: cmp si,0x4
L_599c: jnz short L_59a6
L_599e: lea ax,[bp-0x42]
L_59a1: push ax
L_59a2: sub_load ax,ax
L_59a4: jmp short L_5a23
L_59a6: cmp si,0x3
L_59a9: jnz short L_59b8
L_59ab: lea ax,[bp-0x42]
L_59ae: push ax
L_59af: mov ax,0x4
L_59b2: push ax
L_59b3: call transfer_telink_send
L_59b6: jmp short L_5a27
L_59b8: cmp si,0x9
L_59bb: jnz short L_59c6
L_59bd: lea ax,[bp-0x42]
L_59c0: push ax
L_59c1: mov ax,0x8
L_59c4: jmp short L_5a23
L_59c6: cmp si,0xc
L_59c9: jnz short L_59d4
L_59cb: lea ax,[bp-0x42]
L_59ce: push ax
L_59cf: mov ax,0x14
L_59d2: jmp short L_5a23
L_59d4: cmp si,0x7
L_59d7: jnz short L_59f8
L_59d9: push word [0x5bae]
L_59dd: call host_output_string
L_59e0: pop bx
L_59e1: mov ax,0x5d7e
L_59e4: push ax
L_59e5: call host_print_prefixed_message
L_59e8: pop bx
L_59e9: call aspect_console_wait_second
L_59ec: sub_load ax,ax
L_59ee: push ax
L_59ef: lea ax,[bp-0x42]
L_59f2: push ax
L_59f3: call transfer_ascii_send
L_59f6: jmp short L_5a27
L_59f8: cmp si,0x11
L_59fb: jnz short L_5a09
L_59fd: lea ax,[bp-0x42]
L_5a00: push ax
L_5a01: sub_load ax,ax
L_5a03: push ax
L_5a04: call zm_transfer_start
L_5a07: jmp short L_5a27
L_5a09: cmp si,0x2
L_5a0c: jnz short L_5a17
L_5a0e: lea ax,[bp-0x42]
L_5a11: push ax
L_5a12: mov ax,0x2
L_5a15: jmp short L_5a23
L_5a17: cmp si,0xa
L_5a1a: jnz short L_5a2a
L_5a1c: lea ax,[bp-0x42]
L_5a1f: push ax
L_5a20: mov ax,0xe
L_5a23: push ax
L_5a24: call transfer_xmodem_family
L_5a27: pop bx
L_5a28: jmp short L_5a31
L_5a2a: lea ax,[bp-0x42]
L_5a2d: push ax
L_5a2e: call transfer_batch_send
L_5a31: pop bx
L_5a32: cmp word [aspect_failure_flag],0x0
L_5a37: jz short L_5a42
L_5a39: cmp si,0x7
L_5a3c: jz short L_5a42
L_5a3e: sub_load dx,dx
L_5a40: jmp short L_5a45
L_5a42: mov dx,0x1
L_5a45: lea ax,[bp-0x42]
L_5a48: push ax
L_5a49: push dx
L_5a4a: call host_report_send_result
L_5a4d: pop bx
L_5a4e: pop bx
L_5a4f: pop si
L_5a50: mov_load sp,bp
L_5a52: pop bp
L_5a53: ret

host_receive_file:
        push bp
L_5a55: mov_load bp,sp
L_5a57: sub sp,0x6a
L_5a5a: push si
L_5a5b: lea ax,[bp-0x28]
L_5a5e: push ax
L_5a5f: lea ax,[bp-0x6a]
L_5a62: push ax
L_5a63: call host_announce_receive
L_5a66: pop bx
L_5a67: pop bx
L_5a68: or_load ax,ax
L_5a6a: jnz short L_5a6f
L_5a6c: jmp near L_5b4e
L_5a6f: mov si,[transfer_protocol]
L_5a73: cmp si,0x6
L_5a76: jnz short L_5a85
L_5a78: mov ax,0x1
L_5a7b: push ax
L_5a7c: sub_load ax,ax
L_5a7e: push ax
L_5a7f: call transfer_external_hook
L_5a82: jmp near L_5b2c
L_5a85: cmp si,0x5
L_5a88: jz short L_5a8f
L_5a8a: cmp si,0xb
L_5a8d: jnz short L_5a92
L_5a8f: jmp near L_5b29
L_5a92: cmp si,0x4
L_5a95: jnz short L_5aa7
L_5a97: lea ax,[bp-0x6a]
L_5a9a: push ax
L_5a9b: mov ax,0x1
L_5a9e: push ax
L_5a9f: call transfer_xmodem_family
L_5aa2: pop bx
L_5aa3: pop bx
L_5aa4: jmp near L_5b2c
L_5aa7: cmp si,0xd
L_5aaa: jnz short L_5ab5
L_5aac: mov ax,0x5d80
L_5aaf: push ax
L_5ab0: mov ax,0x17
L_5ab3: jmp short L_5a9e
L_5ab5: cmp si,0x7
L_5ab8: jnz short L_5ad9
L_5aba: push word [0x5bb0]
L_5abe: call host_output_string
L_5ac1: pop bx
L_5ac2: sub_load ax,ax
L_5ac4: push ax
L_5ac5: mov ax,0x1
L_5ac8: push ax
L_5ac9: mov ax,0x5d82
L_5acc: push ax
L_5acd: lea ax,[bp-0x6a]
L_5ad0: push ax
L_5ad1: call transfer_ascii_receive
L_5ad4: add sp,0x8
L_5ad7: jmp short L_5b2c
L_5ad9: cmp si,0x9
L_5adc: jnz short L_5ae7
L_5ade: lea ax,[bp-0x6a]
L_5ae1: push ax
L_5ae2: mov ax,0x9
L_5ae5: jmp short L_5a9e
L_5ae7: cmp si,0xc
L_5aea: jnz short L_5af5
L_5aec: lea ax,[bp-0x6a]
L_5aef: push ax
L_5af0: mov ax,0x15
L_5af3: jmp short L_5a9e
L_5af5: cmp si,0x11
L_5af8: jnz short L_5b07
L_5afa: lea ax,[bp-0x6a]
L_5afd: push ax
L_5afe: mov ax,0x1
L_5b01: push ax
L_5b02: call zm_transfer_start
L_5b05: jmp short L_5aa2
L_5b07: cmp si,0x2
L_5b0a: jnz short L_5b15
L_5b0c: lea ax,[bp-0x6a]
L_5b0f: push ax
L_5b10: mov ax,0x3
L_5b13: jmp short L_5a9e
L_5b15: cmp si,0xa
L_5b18: jnz short L_5b24
L_5b1a: lea ax,[bp-0x6a]
L_5b1d: push ax
L_5b1e: mov ax,0xf
L_5b21: jmp near L_5a9e
L_5b24: call transfer_modem7_receive
L_5b27: jmp short L_5b2c
L_5b29: call transfer_ymodem_batch_receive
L_5b2c: cmp word [aspect_failure_flag],0x0
L_5b31: jz short L_5b3c
L_5b33: cmp si,0x7
L_5b36: jz short L_5b3c
L_5b38: sub_load dx,dx
L_5b3a: jmp short L_5b3f
L_5b3c: mov dx,0x1
L_5b3f: lea ax,[bp-0x28]
L_5b42: push ax
L_5b43: lea ax,[bp-0x6a]
L_5b46: push ax
L_5b47: push dx
L_5b48: call host_report_receive_result
L_5b4b: add sp,0x6
L_5b4e: pop si
L_5b4f: mov_load sp,bp
L_5b51: pop bp
L_5b52: ret
; bytes REA does not decode as code
L_5b53: db 0x00

SECTION r5c41 start=7545 vstart=0x5c41
; bytes REA does not decode as code
L_5c41: db 0x00

SECTION r5c9f start=7546 vstart=0x5c9f
; bytes REA does not decode as code
L_5c9f: db 0x00

SECTION r5ce8 start=7547 vstart=0x5ce8

crt_printf_core:
        push bp
L_5ce9: mov_load bp,sp
L_5ceb: sub sp,0x15e
L_5cef: push di
L_5cf0: push si
L_5cf1: lea ax,[bp-0x15e]
L_5cf5: mov [crt_output_text],ax
L_5cf8: cmp word [0x4b00],0x0
L_5cfd: jnz short L_5d04
L_5cff: mov ax,[bp+0x8]
L_5d02: jmp short L_5d07
L_5d04: mov ax,0xe150
L_5d07: mov [printf_arg_ptr],ax
L_5d0a: mov ax,[bp+0x4]
L_5d0d: mov [printf_stream],ax
L_5d10: mov word [crt_output_error],0x0
L_5d16: mov word [printf_char_count],0x0
L_5d1c: mov si,[bp+0x6]
L_5d1f: cmp byte [si],0x0
L_5d22: jnz short L_5d27
L_5d24: jmp near L_5eb3
L_5d27: cmp byte [si],0x25
L_5d2a: jz short L_5d2f
L_5d2c: jmp near L_5e39
L_5d2f: mov word [printf_precision],0x1
L_5d35: sub_load ax,ax
L_5d37: mov [crt_output_plus],ax
L_5d3a: mov [crt_output_upper],ax
L_5d3d: mov [0x8f82],ax
L_5d40: mov [printf_size_modifier],ax
L_5d43: mov [crt_output_has_prec],ax
L_5d46: mov [0x8f7e],ax
L_5d49: mov [0x8f72],ax
L_5d4c: mov [0x8f6e],ax
L_5d4f: mov [printf_left_justify],ax
L_5d52: mov word [printf_pad_char],0x20
L_5d58: cmp byte [si+0x1],0x30
L_5d5c: jnz short L_5d99
L_5d5e: inc si
L_5d5f: mov word [printf_pad_char],0x30
L_5d65: jmp short L_5d99
L_5d67: cmp byte [si],0x2d
L_5d6a: jnz short L_5d72
L_5d6c: inc word [printf_left_justify]
L_5d70: jmp short L_5d99
L_5d72: cmp byte [si],0x2b
L_5d75: jnz short L_5d83
L_5d77: inc word [crt_output_plus]
L_5d7b: mov word [0x8f7e],0x0
L_5d81: jmp short L_5d99
L_5d83: cmp byte [si],0x20
L_5d86: jnz short L_5d95
L_5d88: cmp word [crt_output_plus],0x0
L_5d8d: jnz short L_5d99
L_5d8f: inc word [0x8f7e]
L_5d93: jmp short L_5d99
L_5d95: inc word [0x8f6e]
L_5d99: inc si
L_5d9a: mov al,[si]
L_5d9c: push ax
L_5d9d: call crt_output_is_flag
L_5da0: pop bx
L_5da1: or_load ax,ax
L_5da3: jnz short L_5d67
L_5da5: push si
L_5da6: mov ax,0x8f8e
L_5da9: push ax
L_5daa: call crt_output_parse_width
L_5dad: pop bx
L_5dae: pop bx
L_5daf: mov_load si,ax
L_5db1: cmp word [printf_width],0x0
L_5db6: jnl short L_5dc0
L_5db8: inc word [printf_left_justify]
L_5dbc: neg word [printf_width]
L_5dc0: cmp byte [si],0x2e
L_5dc3: jnz short L_5de7
L_5dc5: inc word [crt_output_has_prec]
L_5dc9: inc si
L_5dca: push si
L_5dcb: mov ax,0x8f88
L_5dce: push ax
L_5dcf: call crt_output_parse_width
L_5dd2: pop bx
L_5dd3: pop bx
L_5dd4: mov_load si,ax
L_5dd6: cmp word [printf_precision],0x0
L_5ddb: jnl short L_5de7
L_5ddd: mov word [printf_precision],0x1
L_5de3: dec word [crt_output_has_prec]
L_5de7: cmp byte [si],0x6c
L_5dea: jnz short L_5df3
L_5dec: mov word [printf_size_modifier],0x2
L_5df2: inc si
L_5df3: cmp byte [si],0x0
L_5df6: jnz short L_5dfb
L_5df8: jmp near L_5eb3
L_5dfb: mov al,[si]
L_5dfd: cbw
L_5dfe: mov_load dx,ax
L_5e00: cmp dx,0x58
L_5e03: jnz short L_5e0c
L_5e05: inc word [crt_output_upper]
L_5e09: mov dx,0x78
L_5e0c: mov_load ax,dx
L_5e0e: cmp ax,strict word 0x78
L_5e11: jz short L_5e79
L_5e13: ja short L_5e31
L_5e15: sub al,0x25
L_5e17: jz short L_5e41
L_5e19: sub al,0x3e
L_5e1b: jz short L_5e4a
L_5e1d: dec al
L_5e1f: jz short L_5e60
L_5e21: sub al,0x5
L_5e23: jz short L_5e60
L_5e25: sub al,0x6
L_5e27: jz short L_5e4f
L_5e29: sub al,0x4
L_5e2b: jz short L_5e54
L_5e2d: sub al,0x2
L_5e2f: jz short L_5e5c
L_5e31: cmp word [printf_size_modifier],0x0
L_5e36: jz short L_5e39
L_5e38: dec si
L_5e39: lea di,[si+0x1]
L_5e3c: mov [bp+0x6],si
L_5e3f: jmp short L_5e84
L_5e41: mov ax,0x25
L_5e44: push ax
L_5e45: call crt_output_char
L_5e48: jmp short L_5e6d
L_5e4a: mov ax,0x1
L_5e4d: jmp short L_5e56
L_5e4f: mov ax,0x8
L_5e52: jmp short L_5e69
L_5e54: sub_load ax,ax
L_5e56: push ax
L_5e57: call crt_output_string
L_5e5a: jmp short L_5e6d
L_5e5c: inc word [0x8f82]
L_5e60: mov word [0x8f6e],0x0
L_5e66: mov ax,0xa
L_5e69: push ax
L_5e6a: call crt_printf_integer
L_5e6d: pop bx
L_5e6e: cmp word [crt_output_error],0x0
L_5e73: jnz short L_5e9d
L_5e75: inc si
L_5e76: jmp near L_5d1f
L_5e79: mov ax,0x10
L_5e7c: jmp short L_5e69
L_5e7e: cmp byte [di],0x25
L_5e81: jz short L_5e89
L_5e83: inc di
L_5e84: cmp byte [di],0x0
L_5e87: jnz short L_5e7e
L_5e89: mov_load ax,di
L_5e8b: sub_load di,si
L_5e8d: push di
L_5e8e: push ds
L_5e8f: push si
L_5e90: mov_load di,ax
L_5e92: call crt_output_buffer
L_5e95: add sp,0x6
L_5e98: mov_load si,di
L_5e9a: jmp near L_5d1f
L_5e9d: cmp word [printf_char_count],0x0
L_5ea2: jnz short L_5ec4
L_5ea4: mov bx,[printf_stream]
L_5ea8: test byte [bx+0x6],0x20
L_5eac: jz short L_5ec4
L_5eae: mov ax,0xffff
L_5eb1: jmp short L_5ec7
L_5eb3: cmp word [printf_char_count],0x0
L_5eb8: jnz short L_5ec4
L_5eba: mov bx,[printf_stream]
L_5ebe: test byte [bx+0x6],0x20
L_5ec2: jnz short L_5eae
L_5ec4: mov ax,[printf_char_count]
L_5ec7: pop si
L_5ec8: pop di
L_5ec9: mov_load sp,bp
L_5ecb: pop bp
L_5ecc: ret

crt_printf_integer:
        push bp
L_5ece: mov_load bp,sp
L_5ed0: sub sp,0x14
L_5ed3: push di
L_5ed4: push si
L_5ed5: cmp word [bp+0x4],0xa
L_5ed9: jz short L_5edf
L_5edb: inc word [0x8f82]
L_5edf: cmp word [printf_size_modifier],0x2
L_5ee4: jz short L_5f1d
L_5ee6: cmp word [printf_size_modifier],0x10
L_5eeb: jz short L_5f1d
L_5eed: cmp word [0x8f82],0x0
L_5ef2: jz short L_5efe
L_5ef4: mov bx,[printf_arg_ptr]
L_5ef8: mov ax,[bx]
L_5efa: sub_load dx,dx
L_5efc: jmp short L_5f05
L_5efe: mov bx,[printf_arg_ptr]
L_5f02: mov ax,[bx]
L_5f04: cwd
L_5f05: mov [bp-0x8],ax
L_5f08: mov [bp-0x6],dx
L_5f0b: cmp word [0x4b00],0x1
L_5f10: sbb_load ax,ax
L_5f12: and al,0xfa
L_5f14: add ax,strict word 0x8
L_5f17: add [printf_arg_ptr],ax
L_5f1b: jmp short L_5f43
L_5f1d: cmp word [0x4b00],0x0
L_5f22: jz short L_5f2f
L_5f24: mov bx,[printf_arg_ptr]
L_5f28: add word [printf_arg_ptr],0x8
L_5f2d: jmp short L_5f38
L_5f2f: mov bx,[printf_arg_ptr]
L_5f33: add word [printf_arg_ptr],0x4
L_5f38: mov ax,[bx]
L_5f3a: mov dx,[bx+0x2]
L_5f3d: mov [bp-0x8],ax
L_5f40: mov [bp-0x6],dx
L_5f43: cmp word [0x8f6e],0x0
L_5f48: jz short L_5f59
L_5f4a: mov_load ax,dx
L_5f4c: or ax,[bp-0x8]
L_5f4f: jz short L_5f59
L_5f51: mov ax,[bp+0x4]
L_5f54: mov [crt_output_radix_alt],ax
L_5f57: jmp short L_5f5f
L_5f59: mov word [crt_output_radix_alt],0x0
L_5f5f: mov si,[crt_output_text]
L_5f63: cmp word [0x8f82],0x0
L_5f68: jnz short L_5f8a
L_5f6a: or_load dx,dx
L_5f6c: jnl short L_5f8a
L_5f6e: cmp word [bp+0x4],0xa
L_5f72: jnz short L_5f83
L_5f74: inc si
L_5f75: mov byte [si-0x1],0x2d
L_5f79: neg word [bp-0x8]
L_5f7c: adc word [bp-0x6],0x0
L_5f80: neg word [bp-0x6]
L_5f83: mov word [bp-0x4],0x1
L_5f88: jmp short L_5f8f
L_5f8a: mov word [bp-0x4],0x0
L_5f8f: push word [bp+0x4]
L_5f92: lea ax,[bp-0x14]
L_5f95: mov [bp-0x2],ax
L_5f98: push ax
L_5f99: push word [bp-0x6]
L_5f9c: push word [bp-0x8]
L_5f9f: call meta_keys_decimal32
L_5fa2: add sp,0x8
L_5fa5: cmp word [crt_output_has_prec],0x0
L_5faa: jz short L_5fc8
L_5fac: lea ax,[bp-0x14]
L_5faf: push ax
L_5fb0: call crt_strlen
L_5fb3: pop bx
L_5fb4: mov di,[printf_precision]
L_5fb8: sub_load di,ax
L_5fba: mov_load ax,di
L_5fbc: dec di
L_5fbd: or_load ax,ax
L_5fbf: jng short L_5fc8
L_5fc1: inc si
L_5fc2: mov byte [si-0x1],0x30
L_5fc6: jmp short L_5fba
L_5fc8: mov bx,[bp-0x2]
L_5fcb: mov al,[bx]
L_5fcd: mov [si],al
L_5fcf: cmp word [crt_output_upper],0x0
L_5fd4: jz short L_5fdd
L_5fd6: cmp al,0x61
L_5fd8: jl short L_5fdd
L_5fda: sub byte [si],0x20
L_5fdd: inc si
L_5fde: mov bx,[bp-0x2]
L_5fe1: inc word [bp-0x2]
L_5fe4: cmp byte [bx],0x0
L_5fe7: jnz short L_5fc8
L_5fe9: cmp word [0x8f82],0x0
L_5fee: jnz short L_6004
L_5ff0: mov ax,[0x8f7e]
L_5ff3: or ax,[crt_output_plus]
L_5ff7: jz short L_6004
L_5ff9: cmp word [bp-0x4],0x0
L_5ffd: jnz short L_6004
L_5fff: mov dx,0x1
L_6002: jmp short L_6006
L_6004: sub_load dx,dx
L_6006: push dx
L_6007: call crt_output_number
L_600a: pop bx
L_600b: pop si
L_600c: pop di
L_600d: mov_load sp,bp
L_600f: pop bp
L_6010: ret

crt_output_string:
        push bp
L_6012: mov_load bp,sp
L_6014: sub sp,0xa
L_6017: push di
L_6018: push si
L_6019: cmp word [bp+0x4],0x0
L_601d: jz short L_603d
L_601f: mov si,0x1
L_6022: mov ax,[printf_arg_ptr]
L_6025: mov [bp-0xa],ax
L_6028: mov word [bp-0x8],ds
L_602b: cmp [0x4b00],si
L_602f: sbb_load ax,ax
L_6031: and al,0xfa
L_6033: add ax,strict word 0x8
L_6036: add [printf_arg_ptr],ax
L_603a: jmp near L_60cd
L_603d: cmp word [printf_size_modifier],0x10
L_6042: jnz short L_605c
L_6044: mov bx,[printf_arg_ptr]
L_6048: add word [printf_arg_ptr],0x4
L_604d: mov ax,[bx]
L_604f: mov dx,[bx+0x2]
L_6052: mov_load si,ax
L_6054: mov [bp-0x8],dx
L_6057: mov bx,[bp-0x2]
L_605a: jmp short L_6077
L_605c: mov bx,[printf_arg_ptr]
L_6060: mov bx,[bx]
L_6062: mov_load si,bx
L_6064: mov word [bp-0x8],ds
L_6067: cmp word [0x4b00],0x1
L_606c: sbb_load ax,ax
L_606e: and al,0xfa
L_6070: add ax,strict word 0x8
L_6073: add [printf_arg_ptr],ax
L_6077: cmp word [printf_size_modifier],0x10
L_607c: jnz short L_608a
L_607e: mov ax,[bp-0x8]
L_6081: or_load ax,si
L_6083: jnz short L_6096
L_6085: mov ax,0x5dd6
L_6088: jmp short L_6091
L_608a: or_load bx,bx
L_608c: jnz short L_6096
L_608e: mov ax,0x5ddd
L_6091: mov_load si,ax
L_6093: mov word [bp-0x8],ds
L_6096: mov ax,[bp-0x8]
L_6099: mov_load bx,si
L_609b: mov es,ax
L_609d: sub_load cx,cx
L_609f: cmp [crt_output_has_prec],cx
L_60a3: jz short L_60bc
L_60a5: mov [bp-0xa],si
L_60a8: mov_load si,cx
L_60aa: cmp [printf_precision],si
L_60ae: jng short L_60cd
L_60b0: mov_load di,bx
L_60b2: inc bx
L_60b3: cmp byte [es:di],0x0
L_60b7: jz short L_60cd
L_60b9: inc si
L_60ba: jmp short L_60aa
L_60bc: mov [bp-0xa],si
L_60bf: mov_load si,cx
L_60c1: mov_load di,bx
L_60c3: inc bx
L_60c4: cmp byte [es:di],0x0
L_60c8: jz short L_60cd
L_60ca: inc si
L_60cb: jmp short L_60c1
L_60cd: mov di,[printf_width]
L_60d1: sub_load di,si
L_60d3: cmp word [printf_left_justify],0x0
L_60d8: jnz short L_60df
L_60da: push di
L_60db: call crt_output_pad
L_60de: pop bx
L_60df: push si
L_60e0: push word [bp-0x8]
L_60e3: push word [bp-0xa]
L_60e6: call crt_output_buffer
L_60e9: add sp,0x6
L_60ec: cmp word [printf_left_justify],0x0
L_60f1: jz short L_60f8
L_60f3: push di
L_60f4: call crt_output_pad
L_60f7: pop bx
L_60f8: pop si
L_60f9: pop di
L_60fa: mov_load sp,bp
L_60fc: pop bp
L_60fd: ret

crt_output_char:
        push bp
L_60ff: mov_load bp,sp
L_6101: push si
L_6102: cmp word [crt_output_error],0x0
L_6107: jnz short L_6147
L_6109: mov bx,[printf_stream]
L_610d: dec word [bx+0x2]
L_6110: mov bx,[printf_stream]
L_6114: cmp word [bx+0x2],0x0
L_6118: jl short L_612f
L_611a: mov al,[bp+0x4]
L_611d: mov bx,[bx]
L_611f: mov [bx],al
L_6121: mov bx,[printf_stream]
L_6125: mov si,[bx]
L_6127: inc word [bx]
L_6129: mov al,[si]
L_612b: sub_load ah,ah
L_612d: jmp short L_6138
L_612f: push bx
L_6130: push word [bp+0x4]
L_6133: call files_putc
L_6136: pop bx
L_6137: pop bx
L_6138: mov_load si,ax
L_613a: inc si
L_613b: jnz short L_6143
L_613d: inc word [crt_output_error]
L_6141: jmp short L_6147
L_6143: inc word [printf_char_count]
L_6147: pop si
L_6148: mov_load sp,bp
L_614a: pop bp
L_614b: ret

crt_output_pad:
        push bp
L_614d: mov_load bp,sp
L_614f: push di
L_6150: push si
L_6151: cmp word [crt_output_error],0x0
L_6156: jnz short L_61b1
L_6158: mov di,[bp+0x4]
L_615b: or_load di,di
L_615d: jng short L_61b1
L_615f: jmp short L_619c
L_6161: mov bx,[printf_stream]
L_6165: dec word [bx+0x2]
L_6168: mov bx,[printf_stream]
L_616c: cmp word [bx+0x2],0x0
L_6170: jl short L_6189
L_6172: mov al,[printf_pad_char]
L_6175: mov bx,[bx]
L_6177: mov [bx],al
L_6179: mov bx,[printf_stream]
L_617d: mov ax,[bx]
L_617f: inc word [bx]
L_6181: mov_load bx,ax
L_6183: mov al,[bx]
L_6185: sub_load ah,ah
L_6187: jmp short L_6193
L_6189: push bx
L_618a: push word [printf_pad_char]
L_618e: call files_putc
L_6191: pop bx
L_6192: pop bx
L_6193: mov_load si,ax
L_6195: inc si
L_6196: jnz short L_619c
L_6198: inc word [crt_output_error]
L_619c: mov_load ax,di
L_619e: dec di
L_619f: or_load ax,ax
L_61a1: jg short L_6161
L_61a3: cmp word [crt_output_error],0x0
L_61a8: jnz short L_61b1
L_61aa: mov ax,[bp+0x4]
L_61ad: add [printf_char_count],ax
L_61b1: pop si
L_61b2: pop di
L_61b3: mov_load sp,bp
L_61b5: pop bp
L_61b6: ret

crt_output_buffer:
        push bp
L_61b8: mov_load bp,sp
L_61ba: sub sp,0x2
L_61bd: push di
L_61be: push si
L_61bf: mov ax,[bp+0x8]
L_61c2: mov [bp-0x2],ax
L_61c5: cmp word [crt_output_error],0x0
L_61ca: jnz short L_622c
L_61cc: jmp short L_6215
L_61ce: mov bx,[printf_stream]
L_61d2: dec word [bx+0x2]
L_61d5: mov bx,[printf_stream]
L_61d9: cmp word [bx+0x2],0x0
L_61dd: jl short L_61fb
L_61df: les bx,word [bp+0x4]
L_61e2: mov al,[es:bx]
L_61e5: mov bx,[printf_stream]
L_61e9: mov bx,[bx]
L_61eb: mov [bx],al
L_61ed: mov bx,[printf_stream]
L_61f1: mov si,[bx]
L_61f3: inc word [bx]
L_61f5: mov al,[si]
L_61f7: sub_load ah,ah
L_61f9: jmp short L_6209
L_61fb: push bx
L_61fc: les bx,word [bp+0x4]
L_61ff: mov al,[es:bx]
L_6202: cbw
L_6203: push ax
L_6204: call files_putc
L_6207: pop bx
L_6208: pop bx
L_6209: mov_load di,ax
L_620b: inc di
L_620c: jnz short L_6212
L_620e: inc word [crt_output_error]
L_6212: inc word [bp+0x4]
L_6215: mov ax,[bp-0x2]
L_6218: dec word [bp-0x2]
L_621b: or_load ax,ax
L_621d: jnz short L_61ce
L_621f: cmp [crt_output_error],ax
L_6223: jnz short L_622c
L_6225: mov ax,[bp+0x8]
L_6228: add [printf_char_count],ax
L_622c: pop si
L_622d: pop di
L_622e: mov_load sp,bp
L_6230: pop bp
L_6231: ret

crt_output_number:
        push bp
L_6233: mov_load bp,sp
L_6235: sub sp,0x6
L_6238: push di
L_6239: push si
L_623a: mov si,[crt_output_text]
L_623e: sub_load ax,ax
L_6240: mov [bp-0x4],ax
L_6243: mov [bp-0x6],ax
L_6246: cmp word [printf_pad_char],0x30
L_624b: jnz short L_6265
L_624d: cmp [crt_output_has_prec],ax
L_6251: jz short L_6265
L_6253: cmp [0x8f72],ax
L_6257: jz short L_625f
L_6259: cmp [0x8f8a],ax
L_625d: jnz short L_6265
L_625f: mov word [printf_pad_char],0x20
L_6265: push si
L_6266: call crt_strlen
L_6269: pop bx
L_626a: mov_load di,ax
L_626c: mov ax,[printf_width]
L_626f: sub ax,[bp+0x4]
L_6272: sub_load ax,di
L_6274: mov [bp-0x2],ax
L_6277: cmp word [printf_left_justify],0x0
L_627c: jnz short L_6292
L_627e: cmp byte [si],0x2d
L_6281: jnz short L_6292
L_6283: cmp word [printf_pad_char],0x30
L_6288: jnz short L_6292
L_628a: lodsb
L_628b: cbw
L_628c: push ax
L_628d: call crt_output_char
L_6290: pop bx
L_6291: dec di
L_6292: cmp word [printf_pad_char],0x30
L_6297: jz short L_62a6
L_6299: cmp word [bp-0x2],0x0
L_629d: jng short L_62a6
L_629f: cmp word [printf_left_justify],0x0
L_62a4: jz short L_62c3
L_62a6: cmp word [bp+0x4],0x0
L_62aa: jz short L_62b4
L_62ac: mov word [bp-0x6],0x1
L_62b1: call crt_output_sign
L_62b4: cmp word [crt_output_radix_alt],0x0
L_62b9: jz short L_62c3
L_62bb: mov word [bp-0x4],0x1
L_62c0: call crt_output_radix_prefix
L_62c3: cmp word [printf_left_justify],0x0
L_62c8: jnz short L_62f0
L_62ca: push word [bp-0x2]
L_62cd: call crt_output_pad
L_62d0: pop bx
L_62d1: cmp word [bp+0x4],0x0
L_62d5: jz short L_62e0
L_62d7: cmp word [bp-0x6],0x0
L_62db: jnz short L_62e0
L_62dd: call crt_output_sign
L_62e0: cmp word [crt_output_radix_alt],0x0
L_62e5: jz short L_62f0
L_62e7: cmp word [bp-0x4],0x0
L_62eb: jnz short L_62f0
L_62ed: call crt_output_radix_prefix
L_62f0: push di
L_62f1: push ds
L_62f2: push si
L_62f3: call crt_output_buffer
L_62f6: add sp,0x6
L_62f9: cmp word [printf_left_justify],0x0
L_62fe: jz short L_630d
L_6300: mov word [printf_pad_char],0x20
L_6306: push word [bp-0x2]
L_6309: call crt_output_pad
L_630c: pop bx
L_630d: pop si
L_630e: pop di
L_630f: mov_load sp,bp
L_6311: pop bp
L_6312: ret

crt_output_sign:
        cmp word [crt_output_plus],0x1
L_6318: sbb_load ax,ax
L_631a: and al,0xf5
L_631c: add ax,strict word 0x2b
L_631f: push ax
L_6320: call crt_output_char
L_6323: pop bx
L_6324: ret

crt_output_radix_prefix:
        mov ax,0x30
L_6328: push ax
L_6329: call crt_output_char
L_632c: pop bx
L_632d: cmp word [crt_output_radix_alt],0x10
L_6332: jnz short L_6346
L_6334: cmp word [crt_output_upper],0x1
L_6339: sbb_load ax,ax
L_633b: and ax,strict word 0x20
L_633e: add ax,strict word 0x58
L_6341: push ax
L_6342: call crt_output_char
L_6345: pop bx
L_6346: ret

crt_output_parse_width:
        push bp
L_6348: mov_load bp,sp
L_634a: sub sp,0x4
L_634d: push si
L_634e: mov si,[bp+0x6]
L_6351: mov word [bp-0x4],0x1
L_6356: cmp byte [si],0x2a
L_6359: jnz short L_637e
L_635b: cmp word [0x4b00],0x0
L_6360: jz short L_636d
L_6362: mov bx,[printf_arg_ptr]
L_6366: add word [printf_arg_ptr],0x8
L_636b: jmp short L_6376
L_636d: mov bx,[printf_arg_ptr]
L_6371: add word [printf_arg_ptr],0x2
L_6376: mov ax,[bx]
L_6378: mov [bp-0x2],ax
L_637b: inc si
L_637c: jmp short L_63c6
L_637e: cmp byte [si],0x2d
L_6381: jnz short L_6389
L_6383: mov word [bp-0x4],0xffff
L_6388: inc si
L_6389: mov word [bp-0x2],0x0
L_638e: cmp byte [si],0x30
L_6391: jl short L_63c6
L_6393: cmp byte [si],0x39
L_6396: jg short L_63c6
L_6398: cmp word [crt_output_has_prec],0x0
L_639d: jnz short L_63aa
L_639f: cmp byte [si],0x30
L_63a2: jnz short L_63aa
L_63a4: mov word [printf_pad_char],0x30
L_63aa: mov ax,0xa
L_63ad: imul word [bp-0x2]
L_63b0: mov_load cx,ax
L_63b2: lodsb
L_63b3: cbw
L_63b4: add_load cx,ax
L_63b6: sub cx,0x30
L_63b9: mov [bp-0x2],cx
L_63bc: cmp byte [si],0x30
L_63bf: jl short L_63c6
L_63c1: cmp byte [si],0x39
L_63c4: jng short L_63aa
L_63c6: mov ax,[bp-0x4]
L_63c9: imul word [bp-0x2]
L_63cc: mov bx,[bp+0x4]
L_63cf: mov [bx],ax
L_63d1: mov_load ax,si
L_63d3: pop si
L_63d4: mov_load sp,bp
L_63d6: pop bp
L_63d7: ret

crt_output_is_flag:
        push bp
L_63d9: mov_load bp,sp
L_63db: push si
L_63dc: mov si,0x5de4
L_63df: cmp byte [si],0x0
L_63e2: jz short L_63f3
L_63e4: mov al,[bp+0x4]
L_63e7: cmp [si],al
L_63e9: jz short L_63ee
L_63eb: inc si
L_63ec: jmp short L_63df
L_63ee: mov ax,0x1
L_63f1: jmp short L_63f5
L_63f3: sub_load ax,ax
L_63f5: pop si
L_63f6: mov_load sp,bp
L_63f8: pop bp
L_63f9: ret

SECTION r644b start=9357 vstart=0x644b
; bytes REA does not decode as code
L_644b: db 0x00

SECTION r64fd start=9358 vstart=0x64fd
; bytes REA does not decode as code
L_64fd: db 0x00

SECTION r6553 start=9359 vstart=0x6553
; bytes REA does not decode as code
L_6553: db 0x00,0xb7,0x0f

dos_critical_error_install:
        push ds
L_6557: mov al,0x24
L_6559: mov ah,0x35
L_655b: int byte 0x21
L_655d: mov [dos_saved_int24],bx
L_6561: mov word [dos_saved_int24+2],es
L_6565: mov ax,cs
L_6567: mov ds,ax
L_6569: mov dx,0x6585
L_656c: mov al,0x24
L_656e: mov ah,0x25
L_6570: int byte 0x21
L_6572: pop ds
L_6573: ret
L_6574: push ds
L_6575: mov dx,[dos_saved_int24]
L_6579: mov ds,word [dos_saved_int24+2]
L_657d: mov al,0x24
L_657f: mov ah,0x25
L_6581: int byte 0x21
L_6583: pop ds
L_6584: ret
L_6585: push ds
L_6586: push es
L_6587: push ss
L_6588: push si
L_6589: push bx
L_658a: push cx
L_658b: push dx
L_658c: push di
L_658d: mov ax,[cs:0x6554]
L_6591: mov ds,ax
L_6593: cmp word [0x7b4a],0x0
L_6598: jz short L_65bd
L_659a: mov word [0x5e10],ss
L_659e: mov [0x5e12],sp
L_65a2: cli
L_65a3: mov ss,word [cs:0x6a1a]
L_65a8: mov sp,[cs:0x6a18]
L_65ad: sti
L_65ae: call dos_critical_error_handler
L_65b1: cli
L_65b2: mov ss,word [0x5e10]
L_65b6: mov sp,[0x5e12]
L_65ba: sti
L_65bb: jmp short L_65c1
L_65bd: sti
L_65be: call dos_critical_error_handler
L_65c1: pop di
L_65c2: pop dx
L_65c3: pop cx
L_65c4: pop bx
L_65c5: pop si
L_65c6: pop ss
L_65c7: pop es
L_65c8: pop ds
L_65c9: iret

SECTION r6a17 start=9478 vstart=0x6a17
; bytes REA does not decode as code
L_6a17: db 0x00

SECTION r6b0a start=9479 vstart=0x6b0a

uart_detect_fifo:
        push bp
L_6b0b: mov_load bp,sp
L_6b0d: mov dx,[bp+0x4]
L_6b10: add dx,0x2
L_6b13: in al,dx
L_6b14: mov_load bl,al
L_6b16: mov al,0x1
L_6b18: out dx,al
L_6b19: in al,dx
L_6b1a: and al,0x80
L_6b1c: cmp al,0x80
L_6b1e: jz short L_6b25
L_6b20: xor_load ax,ax
L_6b22: jmp short L_6b31
; bytes REA does not decode as code
L_6b24: db 0x90
L_6b25: mov ax,0x1
L_6b28: and bl,0x80
L_6b2b: cmp bl,0x80
L_6b2e: jz short L_6b31
L_6b30: inc ax
L_6b31: pop bp
L_6b32: ret

uart_disable_fifo:
        push bp
L_6b34: mov_load bp,sp
L_6b36: mov dx,[bp+0x4]
L_6b39: add dx,0x2
L_6b3c: mov al,0x0
L_6b3e: out dx,al
L_6b3f: pop bp
L_6b40: ret
; bytes REA does not decode as code
L_6b41: db 0x00

SECTION r6b59 start=9535 vstart=0x6b59
; bytes REA does not decode as code
L_6b59: db 0x00

SECTION r6b71 start=9536 vstart=0x6b71
; bytes REA does not decode as code
L_6b71: db 0x00

SECTION r6c1f start=9537 vstart=0x6c1f
; bytes REA does not decode as code
L_6c1f: db 0x00

SECTION r6c83 start=9538 vstart=0x6c83
; bytes REA does not decode as code
L_6c83: db 0x00

SECTION r6cb3 start=9539 vstart=0x6cb3
; bytes REA does not decode as code
L_6cb3: db 0x00

SECTION r6ddd start=9540 vstart=0x6ddd
; bytes REA does not decode as code
L_6ddd: db 0x00

SECTION r6e59 start=9541 vstart=0x6e59
; bytes REA does not decode as code
L_6e59: db 0x00

SECTION r6e77 start=9542 vstart=0x6e77
; bytes REA does not decode as code
L_6e77: db 0x00

SECTION r6edb start=9543 vstart=0x6edb
; bytes REA does not decode as code
L_6edb: db 0x00

SECTION r6ef5 start=9544 vstart=0x6ef5
; bytes REA does not decode as code
L_6ef5: db 0x00

SECTION r6f3d start=9545 vstart=0x6f3d
; bytes REA does not decode as code
L_6f3d: db 0x00

SECTION r6f5f start=9546 vstart=0x6f5f
; bytes REA does not decode as code
L_6f5f: db 0x00

SECTION r6fcf start=9547 vstart=0x6fcf
; bytes REA does not decode as code
L_6fcf: db 0x00

SECTION r6feb start=9548 vstart=0x6feb
; bytes REA does not decode as code
L_6feb: db 0x00

SECTION r732d start=9549 vstart=0x732d
; bytes REA does not decode as code
L_732d: db 0x00

SECTION r7589 start=9550 vstart=0x7589
; bytes REA does not decode as code
L_7589: db 0x00

SECTION r765b start=9551 vstart=0x765b
; bytes REA does not decode as code
L_765b: db 0x00

SECTION r76b3 start=9552 vstart=0x76b3
; bytes REA does not decode as code
L_76b3: db 0x00

SECTION r76e8 start=9553 vstart=0x76e8
; bytes REA does not decode as code
L_76e8: db 0x90,0x00

SECTION r774d start=9555 vstart=0x774d
; bytes REA does not decode as code
L_774d: db 0x00

SECTION r775a start=9556 vstart=0x775a

sound_sweep_rising:
        mov bx,0x3e8
L_775d: mov cx,0x64
L_7760: call sound_sweep
L_7763: ret

sound_sweep_falling:
        mov bx,0x64
L_7767: mov cx,0x3e8
L_776a: call sound_sweep
L_776d: ret

SECTION r77ad start=9576 vstart=0x77ad
; bytes REA does not decode as code
L_77ad: db 0x00

SECTION r77bd start=9577 vstart=0x77bd
; bytes REA does not decode as code
L_77bd: db 0x00

SECTION r77fd start=9578 vstart=0x77fd
; bytes REA does not decode as code
L_77fd: db 0x00

SECTION r780e start=9579 vstart=0x780e

ui_draw_label_table:
        push bp
L_780f: mov_load bp,sp
L_7811: push si
L_7812: jmp short L_7825
L_7814: push word [bx]
L_7816: mov si,[bx+0x2]
L_7819: push word [si]
L_781b: push word [bx+0x4]
L_781e: call ui_write_string
L_7821: add word [bp+0x4],0x6
L_7825: mov bx,[bp+0x4]
L_7828: cmp word [bx+0x4],0x0
L_782c: jnz short L_7814
L_782e: pop si
L_782f: mov_load sp,bp
L_7831: pop bp
L_7832: ret word 0x2
; bytes REA does not decode as code
L_7835: db 0x00

SECTION r789f start=9619 vstart=0x789f
; bytes REA does not decode as code
L_789f: db 0x0c,0x00,0x00,0x8b,0xdc,0x8b,0x5f,0x02,0xb8,0x05,0x03,0x83,0xfb,0xff,0x74,0x05
        db 0xcd,0x16,0xc2,0x02,0x00,0xbb,0x0b,0x01,0xeb,0xf6,0x00

SECTION r78d2 start=9646 vstart=0x78d2

dos_alloc_far:
        mov_load bx,sp
L_78d4: mov bx,[bx+0x2]
L_78d7: shr bx,1
L_78d9: shr bx,1
L_78db: shr bx,1
L_78dd: shr bx,1
L_78df: inc bx
L_78e0: mov ah,0x48
L_78e2: int byte 0x21
L_78e4: jc short L_78ed
L_78e6: mov_load dx,ax
L_78e8: xor_load ax,ax
L_78ea: ret word 0x2
L_78ed: mov ah,0x59
L_78ef: mov bx,0x0
L_78f2: int byte 0x21
L_78f4: xor_load dx,dx
L_78f6: jmp short L_78e8

path_drive_number:
        mov_load bx,sp
L_78fa: mov bx,[bx+0x2]
L_78fd: mov al,[bx]
L_78ff: cmp al,0x0
L_7901: jz short L_7912
L_7903: cmp byte [bx+0x1],0x3a
L_7907: jnz short L_7912
L_7909: and ax,0xdf
L_790c: sub ax,strict word 0x40
L_790f: ret word 0x2
L_7912: xor_load ax,ax
L_7914: jmp short L_790f

SECTION r793a start=9714 vstart=0x793a

sound_calibrate_sweep_delay:
        mov ax,[delay_loops_per_tick]
L_793d: xor_load dx,dx
L_793f: mov bx,0x13
L_7942: div bx
L_7944: cmp ax,strict word 0x8
L_7947: jng short L_7951
L_7949: cmp ax,strict word 0x23
L_794c: ja short L_7951
L_794e: add ax,strict word 0x5
L_7951: mov [sound_sweep_step_delay],ax
L_7954: ret
L_7955: add dl,bh
L_7957: in al,byte 0x21
L_7959: push ax
L_795a: mov al,0xfe
L_795c: out byte 0x21,al
L_795e: sti
L_795f: xor_load ax,ax
L_7961: mov_load dx,ax
L_7963: mov es,ax
L_7965: mov bx,0x46c
L_7968: mov cx,[es:bx]
L_796b: cmp cx,[es:bx]
L_796e: jz short L_796b
L_7970: mov cx,[es:bx]
L_7973: add ax,strict word 0x1
L_7976: adc dx,0x0
L_7979: cmp cx,[es:bx]
L_797c: jz short L_7973
L_797e: mov bx,0x37
L_7981: div bx
L_7983: mov [delay_loops_per_tick],ax
L_7986: pop ax
L_7987: cli
L_7988: out byte 0x21,al
L_798a: jmp short L_798c
L_798c: sti
L_798d: ret

SECTION r79bf start=9798 vstart=0x79bf
; bytes REA does not decode as code
L_79bf: db 0x00

SECTION r79d3 start=9799 vstart=0x79d3
; bytes REA does not decode as code
L_79d3: db 0x00

SECTION r7d12 start=9800 vstart=0x7d12
; bytes REA does not decode as code
L_7d12: db 0x0e,0x00

ui_put_cell_at:
        push bp
L_7d15: mov_load bp,sp
L_7d17: push word [bp+0x8]
L_7d1a: call screen_cursor_output
L_7d1d: mov dx,[bp+0x8]
L_7d20: call ui_coordinate_offset
L_7d23: push word [bp+0x6]
L_7d26: push word [bp+0x4]
L_7d29: push ax
L_7d2a: call text_write_cell
L_7d2d: pop bp
L_7d2e: ret word 0x6
; bytes REA does not decode as code
L_7d31: db 0x00

SECTION r7db0 start=9832 vstart=0x7db0

ui_edit_integer_field:
        push bp
L_7db1: mov_load bp,sp
L_7db3: sub sp,0x52
L_7db6: push si
L_7db7: sub_load si,si
L_7db9: cmp word [bp+0x4],0xffffffffffffffff
L_7dbd: jz short L_7dd2
L_7dbf: mov ax,0xa
L_7dc2: push ax
L_7dc3: lea ax,[bp-0x52]
L_7dc6: push ax
L_7dc7: push word [bp+0x4]
L_7dca: call crt_itoa
L_7dcd: add sp,0x6
L_7dd0: mov_load si,ax
L_7dd2: push word [bp+0xa]
L_7dd5: push word [bp+0x8]
L_7dd8: lea ax,[bp-0x52]
L_7ddb: push ax
L_7ddc: push si
L_7ddd: push word [bp+0x6]
L_7de0: sub_load ax,ax
L_7de2: push ax
L_7de3: mov ax,0x8000
L_7de6: push ax
L_7de7: call aspect_get_field
L_7dea: inc ax
L_7deb: jnz short L_7df2
L_7ded: mov ax,0xffff
L_7df0: jmp short L_7dfa
L_7df2: lea ax,[bp-0x52]
L_7df5: push ax
L_7df6: call crt_atoi
L_7df9: pop bx
L_7dfa: pop si
L_7dfb: mov_load sp,bp
L_7dfd: pop bp
L_7dfe: ret word 0x8
; bytes REA does not decode as code
L_7e01: db 0x00

SECTION r7e33 start=9914 vstart=0x7e33
; bytes REA does not decode as code
L_7e33: db 0x00

SECTION r7e71 start=9915 vstart=0x7e71
; bytes REA does not decode as code
L_7e71: db 0x00

SECTION r7f49 start=9916 vstart=0x7f49
; bytes REA does not decode as code
L_7f49: db 0x00

SECTION r7f61 start=9917 vstart=0x7f61
; bytes REA does not decode as code
L_7f61: db 0x00

SECTION r7f8f start=9918 vstart=0x7f8f
; bytes REA does not decode as code
L_7f8f: db 0x00

SECTION r7f91 start=9919 vstart=0x7f91
; bytes REA does not decode as code
L_7f91: db 0x00

SECTION r7fb7 start=9920 vstart=0x7fb7
; bytes REA does not decode as code
L_7fb7: db 0x00

sound_sweep:
        push di
L_7fb9: push si
L_7fba: mov_load di,cx
L_7fbc: call sound_divisor
L_7fbf: call sound_on
L_7fc2: mov si,0x1
L_7fc5: cmp_load bx,cx
L_7fc7: jng short L_7fcb
L_7fc9: neg si
L_7fcb: call sound_divisor
L_7fce: mov cx,[sound_sweep_step_delay]
L_7fd2: loop short L_7fd2
L_7fd4: cmp_load bx,di
L_7fd6: jz short L_7fdc
L_7fd8: add_load bx,si
L_7fda: jmp short L_7fcb
L_7fdc: call sound_off
L_7fdf: pop si
L_7fe0: pop di
L_7fe1: ret

SECTION r7fff start=9963 vstart=0x7fff
; bytes REA does not decode as code
L_7fff: db 0x00,0x8b,0xdc,0x1e,0x07,0x8b,0x5f,0x02,0x26,0x8b,0x07,0x3d,0x1f,0x00,0x7e,0x12
        db 0x3d,0xff,0x00,0x77,0x0a,0x3d,0x30,0x00,0x7c,0x12,0x3d,0x39,0x00,0x77,0x0d,0x33
        db 0xc0,0xc3,0x3d,0x1b,0x00,0x75,0xf8,0xb8,0xff,0xff,0xeb,0xf5,0xe8,0x20,0xf7,0xb8
        db 0x9d,0xff,0xeb,0xed,0x00

SECTION r8071 start=10016 vstart=0x8071
; bytes REA does not decode as code
L_8071: db 0x00

SECTION r8099 start=10017 vstart=0x8099
; bytes REA does not decode as code
L_8099: db 0x00

SECTION r815c start=10018 vstart=0x815c

crt_startup:
        mov ah,0x30
L_815e: int byte 0x21
L_8160: cmp al,0x2
L_8162: jnc short L_8169
L_8164: xor_load ax,ax
L_8166: push es
L_8167: push ax
L_8168: retf
L_8169: mov di,0xfb7
L_816c: mov si,[0x2]
L_8170: sub_load si,di
L_8172: cmp si,0x1000
L_8176: jc short L_817b
L_8178: mov si,0x1000
L_817b: cli
L_817c: mov ss,di
L_817e: add sp,0xeaae
L_8182: sti
L_8183: jnc short L_8195
L_8185: push ss
L_8186: pop ds
L_8187: call crt_ff_msgbanner
L_818a: xor_load ax,ax
L_818c: push ax
L_818d: call crt_nmsg_write
L_8190: mov ax,0x4cff
L_8193: int byte 0x21
L_8195: mov_load ax,si
L_8197: mov cl,0x4
L_8199: shl ax,cl
L_819b: dec ax
L_819c: mov [ss:0x7aca],ax
L_81a0: mov bx,0x7acc
L_81a3: mov word [ss:bx],ss
L_81a6: and sp,0xfffffffffffffffe
L_81a9: mov [ss:bx+0x4],sp
L_81ad: mov ax,0xfffe
L_81b0: push ax
L_81b1: mov [ss:bx+0xa],sp
L_81b5: not ax
L_81b7: push ax
L_81b8: mov [ss:bx+0x6],sp
L_81bc: mov [ss:bx+0x8],sp
L_81c0: mov [ss:0x7ac6],sp
L_81c5: add_load si,di
L_81c7: mov [0x2],si
L_81cb: mov bx,es
L_81cd: sub_load bx,si
L_81cf: neg bx
L_81d1: mov ah,0x4a
L_81d3: int byte 0x21
L_81d5: mov word [ss:0x7b22],ds
L_81da: push ss
L_81db: pop es
L_81dc: cld
L_81dd: mov di,0x8f02
L_81e0: mov cx,0xeab0
L_81e3: sub_load cx,di
L_81e5: xor_load ax,ax
L_81e7: rep stosb
L_81e9: push ss
L_81ea: pop ds
L_81eb: mov cx,[0x8e32]
L_81ef: jcxz short L_81f3
L_81f1: call cx
L_81f3: call crt_setenvp
L_81f6: call crt_setargv
L_81f9: xor_load bp,bp
L_81fb: call crt_cinit
L_81fe: push ss
L_81ff: pop ds
L_8200: push word [crt_envp]
L_8204: push word [crt_argv]
L_8208: push word [crt_argc]
L_820c: call program_start
L_820f: push ax
L_8210: call crt_exit
L_8213: ret
; bytes REA does not decode as code
L_8214: db 0x2e,0xa1,0x43,0x82,0x8e,0xd8,0xb8,0x03,0x00,0x36,0xc7,0x06,0xc8,0x7a,0xd2,0x8a

crt_amsg_exit:
        push ax
L_8225: call crt_ff_msgbanner
L_8228: call crt_nmsg_write
L_822b: cmp word [ss:0x8e24],0xd6d6
L_8232: jnz short L_823b
L_8234: pop ax
L_8235: push ax
L_8236: call word near [ss:0x8e28]
L_823b: mov ax,0xff
L_823e: push ax
L_823f: call word near [crt_exit_routine]
L_8243: mov bh,0xf
L_8245: add [di-0x75],dl
L_8248: in al,dx
L_8249: mov ax,[bp+0x4]
L_824c: sub ax,strict word 0x20
L_824f: pop bp
L_8250: ret
; bytes REA does not decode as code
L_8251: db 0x90

SECTION r829a start=10264 vstart=0x829a

crt_inp:
        push bp
L_829b: mov_load bp,sp
L_829d: mov dx,[bp+0x4]
L_82a0: in al,dx
L_82a1: xor_load ah,ah
L_82a3: mov_load sp,bp
L_82a5: pop bp
L_82a6: ret
; bytes REA does not decode as code
L_82a7: db 0x00

crt_outp:
        push bp
L_82a9: mov_load bp,sp
L_82ab: mov dx,[bp+0x4]
L_82ae: mov al,[bp+0x6]
L_82b1: out dx,al
L_82b2: mov ah,0x0
L_82b4: pop bp
L_82b5: ret

crt_sprintf:
        push bp
L_82b7: mov_load bp,sp
L_82b9: sub sp,0x2
L_82bc: push di
L_82bd: push si
L_82be: mov byte [crt_sprintf_stream+6],0x42
L_82c3: mov ax,[bp+0x4]
L_82c6: mov [crt_sprintf_stream+4],ax
L_82c9: mov si,0x8fe0
L_82cc: mov [si],ax
L_82ce: mov word [crt_sprintf_stream+2],0x7fff
L_82d4: lea ax,[bp+0x8]
L_82d7: push ax
L_82d8: push word [bp+0x6]
L_82db: mov_load ax,si
L_82dd: push ax
L_82de: call crt_printf_core
L_82e1: add sp,0x6
L_82e4: mov_load di,ax
L_82e6: dec word [crt_sprintf_stream+2]
L_82ea: js short L_82fa
L_82ec: mov bx,[crt_sprintf_stream]
L_82f0: inc word [crt_sprintf_stream]
L_82f4: mov byte [bx],0x0
L_82f7: jmp short L_8304
; bytes REA does not decode as code
L_82f9: db 0x90
L_82fa: push si
L_82fb: sub_load ax,ax
L_82fd: push ax
L_82fe: call files_putc
L_8301: add sp,0x4
L_8304: mov_load ax,di
L_8306: pop si
L_8307: pop di
L_8308: mov_load sp,bp
L_830a: pop bp
L_830b: ret

SECTION r83f1 start=10378 vstart=0x83f1
; bytes REA does not decode as code
L_83f1: db 0x00

crt_fopen_share:
        push bp
L_83f3: mov_load bp,sp
L_83f5: push si
L_83f6: call crt_get_free_stream
L_83f9: mov_load si,ax
L_83fb: or_load si,si
L_83fd: jnz short L_8404
L_83ff: sub_load ax,ax
L_8401: jmp short L_8414
; bytes REA does not decode as code
L_8403: db 0x90
L_8404: push si
L_8405: push word [bp+0x8]
L_8408: push word [bp+0x6]
L_840b: push word [bp+0x4]
L_840e: call crt_open_stream
L_8411: add sp,0x8
L_8414: pop si
L_8415: mov_load sp,bp
L_8417: pop bp
L_8418: ret
; bytes REA does not decode as code
L_8419: db 0x90

crt_fopen:
        push bp
L_841b: mov_load bp,sp
L_841d: sub_load ax,ax
L_841f: push ax
L_8420: push word [bp+0x6]
L_8423: push word [bp+0x4]
L_8426: call crt_fopen_share
L_8429: mov_load sp,bp
L_842b: pop bp
L_842c: ret
; bytes REA does not decode as code
L_842d: db 0x90

crt_putchar:
        push bp
L_842f: mov_load bp,sp
L_8431: mov bx,0x7b72
L_8434: jmp short L_843c

crt_putc:
        push bp
L_8437: mov_load bp,sp
L_8439: mov bx,[bp+0x6]
L_843c: dec word [bx+0x2]
L_843f: js short L_844f
L_8441: inc word [bx]
L_8443: mov bx,[bx]
L_8445: mov al,[bp+0x4]
L_8448: mov [bx-0x1],al
L_844b: xor_load ah,ah
L_844d: jmp short L_8458
L_844f: push bx
L_8450: push word [bp+0x4]
L_8453: call files_putc
L_8456: pop bx
L_8457: pop bx
L_8458: pop bp
L_8459: ret

crt_fread:
        push bp
L_845b: mov_load bp,sp
L_845d: sub sp,0x4
L_8460: push si
L_8461: push di
L_8462: mov ax,[bp+0x6]
L_8465: mul word [bp+0x8]
L_8468: mov_load cx,ax
L_846a: jcxz short L_84c8
L_846c: mov [bp-0x2],ax
L_846f: mov bx,[bp+0x4]
L_8472: mov si,[bp+0xa]
L_8475: mov di,0x7c0a
L_8478: mov_load ax,si
L_847a: sub ax,0x7b6a
L_847d: add_load di,ax
L_847f: test byte [si+0x6],0xc
L_8483: jnz short L_848a
L_8485: test byte [di],0x1
L_8488: jz short L_848f
L_848a: mov ax,[di+0x2]
L_848d: jmp short L_8492
L_848f: mov ax,0x200
L_8492: mov [bp-0x4],ax
L_8495: test byte [si+0x6],0xc
L_8499: jnz short L_84a0
L_849b: test byte [di],0x1
L_849e: jz short L_84ce
L_84a0: mov ax,[si+0x2]
L_84a3: or_load ax,ax
L_84a5: jz short L_84ce
L_84a7: cmp_load ax,cx
L_84a9: jna short L_84ad
L_84ab: mov_load ax,cx
L_84ad: push ax
L_84ae: push bx
L_84af: push cx
L_84b0: push ax
L_84b1: push word [si]
L_84b3: push bx
L_84b4: call files_copy_wrapper
L_84b7: add sp,0x6
L_84ba: pop cx
L_84bb: pop bx
L_84bc: pop ax
L_84bd: sub_load cx,ax
L_84bf: sub [si+0x2],ax
L_84c2: add_load bx,ax
L_84c4: add [si],ax
L_84c6: jmp short L_84ca
L_84c8: jmp short L_8534
L_84ca: jcxz short L_8523
L_84cc: jmp short L_8495
L_84ce: cmp cx,[bp-0x4]
L_84d1: jc short L_84ff
L_84d3: xor_load dx,dx
L_84d5: mov_load ax,cx
L_84d7: div word [bp-0x4]
L_84da: mov_load ax,cx
L_84dc: sub_load ax,dx
L_84de: push bx
L_84df: push cx
L_84e0: push ax
L_84e1: push bx
L_84e2: xor_load ax,ax
L_84e4: mov al,[si+0x7]
L_84e7: push ax
L_84e8: call crt_read
L_84eb: add sp,0x6
L_84ee: pop cx
L_84ef: pop bx
L_84f0: or_load ax,ax
L_84f2: jz short L_8519
L_84f4: cmp ax,strict word 0xffff
L_84f7: jz short L_851f
L_84f9: sub_load cx,ax
L_84fb: add_load bx,ax
L_84fd: jmp short L_84ca
L_84ff: push bx
L_8500: push cx
L_8501: push si
L_8502: call crt_filbuf
L_8505: pop cx
L_8506: pop cx
L_8507: pop bx
L_8508: cmp ax,strict word 0xffff
L_850b: jz short L_8523
L_850d: mov [bx],al
L_850f: inc bx
L_8510: dec cx
L_8511: mov ax,[di+0x2]
L_8514: mov [bp-0x4],ax
L_8517: jmp short L_84ca
L_8519: or byte [si+0x6],0x10
L_851d: jmp short L_8523
L_851f: or byte [si+0x6],0x20
L_8523: jcxz short L_8531
L_8525: mov ax,[bp-0x2]
L_8528: sub_load ax,cx
L_852a: xor_load dx,dx
L_852c: div word [bp+0x6]
L_852f: jmp short L_8534
L_8531: mov ax,[bp+0x8]
L_8534: pop di
L_8535: pop si
L_8536: mov_load sp,bp
L_8538: pop bp
L_8539: ret

crt_fseek:
        push bp
L_853b: mov_load bp,sp
L_853d: push si
L_853e: mov si,[bp+0x4]
L_8541: test byte [si+0x6],0x83
L_8545: jz short L_8553
L_8547: cmp word [bp+0xa],0x2
L_854b: jg short L_8553
L_854d: cmp word [bp+0xa],0x0
L_8551: jnl short L_855c
L_8553: mov word [crt_errno],0x16
L_8559: jmp short L_85a7
; bytes REA does not decode as code
L_855b: db 0x90
L_855c: and byte [si+0x6],0xef
L_8560: cmp word [bp+0xa],0x1
L_8564: jnz short L_8578
L_8566: push si
L_8567: call crt_ftell
L_856a: add sp,0x2
L_856d: add [bp+0x6],ax
L_8570: adc [bp+0x8],dx
L_8573: mov word [bp+0xa],0x0
L_8578: push si
L_8579: call crt_fflush
L_857c: add sp,0x2
L_857f: test byte [si+0x6],0x80
L_8583: jz short L_8589
L_8585: and byte [si+0x6],0xfc
L_8589: push word [bp+0xa]
L_858c: push word [bp+0x8]
L_858f: push word [bp+0x6]
L_8592: mov al,[si+0x7]
L_8595: sub_load ah,ah
L_8597: push ax
L_8598: call files_seek
L_859b: add sp,0x8
L_859e: cmp ax,strict word 0xffff
L_85a1: jnz short L_85ac
L_85a3: cmp_load dx,ax
L_85a5: jnz short L_85ac
L_85a7: mov ax,0xffff
L_85aa: jmp short L_85ae
L_85ac: sub_load ax,ax
L_85ae: pop si
L_85af: mov_load sp,bp
L_85b1: pop bp
L_85b2: ret
; bytes REA does not decode as code
L_85b3: db 0x90

SECTION r85fc start=10829 vstart=0x85fc

crt_ffree:
        push bp
L_85fd: mov_load bp,sp
L_85ff: push si
L_8600: les si,word [bp+0x4]
L_8603: mov cx,es
L_8605: jcxz short L_860c
L_8607: or byte [es:si-0x2],0x1
L_860c: pop si
L_860d: pop bp
L_860e: ret

crt_fmalloc:
        push bp
L_8610: mov_load bp,sp
L_8612: push si
L_8613: push di
L_8614: mov cx,[bp+0x4]
L_8617: cmp cx,0xffffffffffffffe8
L_861a: ja short L_8685
L_861c: push ds
L_861d: mov ax,[0x7db6]
L_8620: or_load ax,ax
L_8622: jz short L_866c
L_8624: mov di,0xa2ec
L_8627: mov si,[0x7dbe]
L_862b: lds bx,word [0x7db8]
L_862f: push ds
L_8630: push si
L_8631: push di
L_8632: call di
L_8634: pop di
L_8635: pop si
L_8636: jnc short L_8663
L_8638: mov dx,ds
L_863a: lds bx,word [bx+0xc]
L_863d: cmp_load dx,si
L_863f: jnz short L_8630
L_8641: pop ax
L_8642: pop ds
L_8643: push ds
L_8644: les si,word [0x7db8]
L_8648: mov si,[es:si+0x12]
L_864c: lds bx,word [0x7db4]
L_8650: mov dx,ds
L_8652: cmp_load dx,ax
L_8654: jnz short L_862f
L_8656: pop ds
L_8657: push ds
L_8658: cmp di,0x92ac
L_865c: jz short L_866c
L_865e: mov di,0x92ac
L_8661: jmp short L_8627
L_8663: pop si
L_8664: cmp di,0xa2ec
L_8668: jz short L_8679
L_866a: jmp short L_8676
L_866c: pop es
L_866d: push es
L_866e: mov di,0x7db4
L_8671: call crt_far_heap_add_segment
L_8674: jc short L_8684
L_8676: call crt_heap_find_free_block
L_8679: pop ds
L_867a: mov [0x7dba],dx
L_867e: mov [0x7db8],bx
L_8682: jmp short L_8688
L_8684: pop ds
L_8685: xor_load ax,ax
L_8687: cwd
L_8688: pop di
L_8689: pop si
L_868a: pop bp
L_868b: ret

SECTION r87ad start=10973 vstart=0x87ad
; bytes REA does not decode as code
L_87ad: db 0x00

crt_sopen:
        push bp
L_87af: mov_load bp,sp
L_87b1: sub sp,0x4
L_87b4: xor_load bh,bh
L_87b6: cmp byte [crt_dos_version],0x3
L_87bb: jc short L_87c0
L_87bd: mov bh,[bp+0x8]
L_87c0: mov ax,[bp+0xa]
L_87c3: mov [bp+0x8],ax
L_87c6: jmp short L_87d0

crt_open:
        push bp
L_87c9: mov_load bp,sp
L_87cb: sub sp,0x4
L_87ce: xor_load bh,bh
L_87d0: mov [bp-0x2],bh
L_87d3: mov ax,[bp+0x6]
L_87d6: mov_load cx,ax
L_87d8: mov byte [bp-0x4],0x0
L_87dc: test ax,0x8000
L_87df: jnz short L_87f1
L_87e1: test ax,0x4000
L_87e4: jnz short L_87ed
L_87e6: test byte [crt_fmode+1],0x80
L_87eb: jnz short L_87f1
L_87ed: mov byte [bp-0x4],0x80
L_87f1: mov dx,[bp+0x4]
L_87f4: and al,0x3
L_87f6: or_load al,bh
L_87f8: mov ah,0x3d
L_87fa: int byte 0x21
L_87fc: jnc short L_8810
L_87fe: cmp ax,strict word 0x2
L_8801: jnz short L_880c
L_8803: test cx,0x100
L_8807: jz short L_880c
L_8809: jmp near L_88ab
L_880c: stc
L_880d: jmp near files_error_value
L_8810: xchg ax,bx
L_8811: mov_load ax,cx
L_8813: and ax,0x500
L_8816: cmp ax,0x500
L_8819: jnz short L_8824
L_881b: mov ah,0x3e
L_881d: int byte 0x21
L_881f: mov ax,0x1100
L_8822: jmp short L_880c
L_8824: mov byte [bp-0x3],0x1
L_8828: mov ax,0x4400
L_882b: int byte 0x21
L_882d: test dl,0x80
L_8830: jz short L_8836
L_8832: or byte [bp-0x4],0x40
L_8836: test byte [bp-0x4],0x40
L_883a: jz short L_883f
L_883c: jmp near L_8912
L_883f: mov ax,[bp+0x6]
L_8842: test ax,0x200
L_8845: jz short L_8863
L_8847: test ax,0x3
L_884a: jz short L_8855
L_884c: xor_load cx,cx
L_884e: mov ah,0x40
L_8850: int byte 0x21
L_8852: jmp near L_8912
L_8855: mov ah,0x3e
L_8857: int byte 0x21
L_8859: mov dx,[bp+0x4]
L_885c: mov ax,0x4300
L_885f: int byte 0x21
L_8861: jmp short L_88c8
L_8863: test byte [bp-0x4],0x80
L_8867: jnz short L_886c
L_8869: jmp near L_8912
L_886c: test ax,0x2
L_886f: jnz short L_8874
L_8871: jmp near L_8912
L_8874: mov cx,0xffff
L_8877: mov_load dx,cx
L_8879: mov ax,0x4202
L_887c: int byte 0x21
L_887e: neg cx
L_8880: lea dx,[bp-0x1]
L_8883: mov ah,0x3f
L_8885: int byte 0x21
L_8887: or_load ax,ax
L_8889: jz short L_88a0
L_888b: cmp byte [bp-0x1],0x1a
L_888f: jnz short L_88a0
L_8891: neg cx
L_8893: mov_load dx,cx
L_8895: mov ax,0x4202
L_8898: int byte 0x21
L_889a: xor_load cx,cx
L_889c: mov ah,0x40
L_889e: int byte 0x21
L_88a0: xor_load cx,cx
L_88a2: mov_load dx,cx
L_88a4: mov ax,0x4200
L_88a7: int byte 0x21
L_88a9: jmp short L_8912
L_88ab: mov byte [bp-0x3],0x0
L_88af: mov cx,[bp+0x8]
L_88b2: call crt_umask_create_attr
L_88b5: mov [bp+0x8],cx
L_88b8: test byte [bp-0x2],0xff
L_88bc: jnz short L_88c5
L_88be: test word [bp+0x6],0x2
L_88c3: jnz short L_88c8
L_88c5: and cl,0xfe
L_88c8: mov dx,[bp+0x4]
L_88cb: mov ah,0x3c
L_88cd: int byte 0x21
L_88cf: jnc short L_88d4
L_88d1: jmp near files_error_value
L_88d4: xchg ax,bx
L_88d5: test byte [bp-0x2],0xff
L_88d9: jnz short L_88e2
L_88db: test word [bp+0x6],0x2
L_88e0: jnz short L_8912
L_88e2: mov ah,0x3e
L_88e4: int byte 0x21
L_88e6: mov al,[bp+0x6]
L_88e9: and al,0x3
L_88eb: or al,[bp-0x2]
L_88ee: mov dx,[bp+0x4]
L_88f1: mov ah,0x3d
L_88f3: int byte 0x21
L_88f5: jc short L_88d1
L_88f7: xchg ax,bx
L_88f8: test byte [bp-0x3],0x1
L_88fc: jnz short L_8912
L_88fe: test word [bp+0x8],0x1
L_8903: jz short L_8912
L_8905: or cl,0x1
L_8908: mov dx,[bp+0x4]
L_890b: mov ax,0x4301
L_890e: int byte 0x21
L_8910: jc short L_88d1
L_8912: test byte [bp-0x4],0x40
L_8916: jnz short L_8955
L_8918: mov dx,[bp+0x4]
L_891b: mov ax,0x4300
L_891e: int byte 0x21
L_8920: mov_load ax,cx
L_8922: xor_load cl,cl
L_8924: and ax,strict word 0x1
L_8927: jz short L_892b
L_8929: mov cl,0x10
L_892b: test word [bp+0x6],0x8
L_8930: jz short L_8935
L_8932: or cl,0x20
L_8935: cmp bx,[crt_nfile]
L_8939: jc short L_8945
L_893b: mov ah,0x3e
L_893d: int byte 0x21
L_893f: mov ax,0x1800
L_8942: jmp near L_880c
L_8945: or cl,[bp-0x4]
L_8948: or cl,0x1
L_894b: mov [bx+0x7b2b],cl
L_894f: mov_load ax,bx
L_8951: mov_load sp,bp
L_8953: pop bp
L_8954: ret
L_8955: xor_load cl,cl
L_8957: jmp short L_8935

crt_umask_create_attr:
        mov ax,[crt_umask]
L_895c: not ax
L_895e: and_load ax,cx
L_8960: xor_load cx,cx
L_8962: test al,0x80
L_8964: jnz short L_8969
L_8966: or cl,0x1
L_8969: ret

SECTION r89f9 start=11418 vstart=0x89f9
L_89f9: nop

SECTION r8a04 start=11419 vstart=0x8a04

crt_cinit:
        mov ax,0x3500
L_8a07: int byte 0x21
L_8a09: mov [crt_saved_int0],bx
L_8a0d: mov word [crt_saved_int0+2],es
L_8a11: push cs
L_8a12: pop ds
L_8a13: mov ax,0x2500
L_8a16: mov dx,0x8214
L_8a19: int byte 0x21
L_8a1b: push ss
L_8a1c: pop ds
L_8a1d: cmp word [0x8e36],0x0
L_8a22: jz short L_8a5a
L_8a24: mov word [0x8e38],cs
L_8a28: mov word [0x8e40],cs
L_8a2c: mov es,word [crt_psp_segment]
L_8a30: mov si,[es:0x2c]
L_8a35: lds ax,word [0x8e3a]
L_8a39: mov dx,ds
L_8a3b: xor_load bx,bx
L_8a3d: call word far [ss:0x8e36]
L_8a42: jnc short L_8a49
L_8a44: push ss
L_8a45: pop ds
L_8a46: jmp near crt_abort_no_floating_point
L_8a49: lds ax,word [ss:0x8e3e]
L_8a4e: mov dx,ds
L_8a50: mov bx,0x3
L_8a53: call word far [ss:0x8e36]
L_8a58: push ss
L_8a59: pop ds
L_8a5a: mov es,word [crt_psp_segment]
L_8a5e: mov cx,[es:0x2c]
L_8a63: jcxz short L_8aa3
L_8a65: mov es,cx
L_8a67: xor_load di,di
L_8a69: cmp byte [es:di],0x0
L_8a6d: jz short L_8aa3
L_8a6f: mov cx,0xd
L_8a72: mov si,0x7b00
L_8a75: repe cmpsb
L_8a77: jz short L_8a84
L_8a79: mov cx,0x7fff
L_8a7c: xor_load ax,ax
L_8a7e: repne scasb
L_8a80: jnz short L_8aa3
L_8a82: jmp short L_8a69
L_8a84: push es
L_8a85: push ds
L_8a86: pop es
L_8a87: pop ds
L_8a88: mov_load si,di
L_8a8a: mov di,0x7b2b
L_8a8d: mov cl,0x4
L_8a8f: lodsb
L_8a90: sub al,0x41
L_8a92: jc short L_8aa1
L_8a94: shl al,cl
L_8a96: xchg ax,dx
L_8a97: lodsb
L_8a98: sub al,0x41
L_8a9a: jc short L_8aa1
L_8a9c: or_load al,dl
L_8a9e: stosb
L_8a9f: jmp short L_8a8f
L_8aa1: push ss
L_8aa2: pop ds
L_8aa3: mov bx,0x4
L_8aa6: and byte [bx+0x7b2b],0xbf
L_8aab: mov ax,0x4400
L_8aae: int byte 0x21
L_8ab0: jc short L_8abc
L_8ab2: test dl,0x80
L_8ab5: jz short L_8abc
L_8ab7: or byte [bx+0x7b2b],0x40
L_8abc: dec bx
L_8abd: jns short L_8aa6
L_8abf: mov si,0x8e42
L_8ac2: mov di,0x8e42
L_8ac5: call crt_call_far_table
L_8ac8: mov si,0x8e42
L_8acb: mov di,0x8e42
L_8ace: call crt_call_near_table
L_8ad1: ret

crt_exit:
        push bp
L_8ad3: mov_load bp,sp
L_8ad5: xor_load cx,cx
L_8ad7: jmp short crt_doexit

crt_quick_exit:
        push bp
L_8ada: mov_load bp,sp
L_8adc: mov cx,0x1
L_8adf: jmp short crt_doexit
; bytes REA does not decode as code
L_8ae1: db 0x55,0x8b,0xec,0x56,0x57,0xb9,0x00,0x01,0xeb,0x08,0x55,0x8b,0xec,0x56,0x57,0xb9
        db 0x01,0x01

crt_doexit:
        push cx
L_8af4: or_load cl,cl
L_8af6: jnz short L_8b16
L_8af8: mov si,0x8fe8
L_8afb: mov di,0x8fe8
L_8afe: call crt_call_near_table
L_8b01: mov si,0x8e42
L_8b04: mov di,0x8e44
L_8b07: call crt_call_near_table
L_8b0a: cmp word [crt_fp_signature],0xd6d6
L_8b10: jnz short L_8b16
L_8b12: call word near [0x8e2a]
L_8b16: mov si,0x8e44
L_8b19: mov di,0x8e44
L_8b1c: call crt_call_near_table
L_8b1f: mov si,0x8e44
L_8b22: mov di,0x8e44
L_8b25: call crt_call_far_table
L_8b28: call program_null_hook
L_8b2b: or_load ax,ax
L_8b2d: jz short L_8b40
L_8b2f: pop ax
L_8b30: or_load ah,ah
L_8b32: push ax
L_8b33: jnz short L_8b40
L_8b35: cmp word [bp+0x4],0x0
L_8b39: jnz short L_8b40
L_8b3b: mov word [bp+0x4],0xff
L_8b40: call crt_restore_vectors
L_8b43: pop ax
L_8b44: or_load ah,ah
L_8b46: jnz short L_8b4f
L_8b48: mov ax,[bp+0x4]
L_8b4b: mov ah,0x4c
L_8b4d: int byte 0x21
L_8b4f: pop di
L_8b50: pop si
L_8b51: pop bp
L_8b52: ret

crt_restore_vectors:
        mov cx,[0x8e38]
L_8b57: jcxz short L_8b60
L_8b59: mov bx,0x2
L_8b5c: call word far [0x8e36]
L_8b60: push ds
L_8b61: lds dx,word [crt_saved_int0]
L_8b65: mov ax,0x2500
L_8b68: int byte 0x21
L_8b6a: pop ds
L_8b6b: cmp byte [crt_extra_vector_saved],0x0
L_8b70: jz short L_8b7f
L_8b72: push ds
L_8b73: mov al,[crt_extra_vector_num]
L_8b76: lds dx,word [crt_extra_vector_old]
L_8b7a: mov ah,0x25
L_8b7c: int byte 0x21
L_8b7e: pop ds
L_8b7f: ret

crt_call_near_table:
        cmp_load si,di
L_8b82: jnc short L_8b8e
L_8b84: dec di
L_8b85: dec di
L_8b86: mov cx,[di]
L_8b88: jcxz short crt_call_near_table
L_8b8a: call cx
L_8b8c: jmp short crt_call_near_table
L_8b8e: ret

crt_call_far_table:
        cmp_load si,di
L_8b91: jnc short L_8ba1
L_8b93: sub di,0x4
L_8b96: mov ax,[di]
L_8b98: or ax,[di+0x2]
L_8b9b: jz short crt_call_far_table
L_8b9d: call word far [di]
L_8b9f: jmp short crt_call_far_table
L_8ba1: ret

crt_intdos:
        push bp
L_8ba3: mov_load bp,sp
L_8ba5: push si
L_8ba6: push di
L_8ba7: mov di,[bp+0x4]
L_8baa: mov ax,[di]
L_8bac: mov bx,[di+0x2]
L_8baf: mov cx,[di+0x4]
L_8bb2: mov dx,[di+0x6]
L_8bb5: mov si,[di+0x8]
L_8bb8: mov di,[di+0xa]
L_8bbb: int byte 0x21
L_8bbd: push di
L_8bbe: mov di,[bp+0x6]
L_8bc1: mov [di],ax
L_8bc3: mov [di+0x2],bx
L_8bc6: mov [di+0x4],cx
L_8bc9: mov [di+0x6],dx
L_8bcc: mov [di+0x8],si
L_8bcf: pop word [di+0xa]
L_8bd2: jc short L_8bd8
L_8bd4: xor_load si,si
L_8bd6: jmp short L_8be0
L_8bd8: call crt_map_dos_error_byte
L_8bdb: mov si,0x1
L_8bde: mov ax,[di]
L_8be0: mov [di+0xc],si
L_8be3: pop di
L_8be4: pop si
L_8be5: mov_load sp,bp
L_8be7: pop bp
L_8be8: ret
; bytes REA does not decode as code
L_8be9: db 0x00

SECTION r8c29 start=11905 vstart=0x8c29
; bytes REA does not decode as code
L_8c29: db 0x00

SECTION r8cc6 start=11906 vstart=0x8cc6
; bytes REA does not decode as code
L_8cc6: db 0xb8,0x01,0x00,0x50,0xe8,0x01,0x00,0xc3

files_flush_all:
        push bp
L_8ccf: mov_load bp,sp
L_8cd1: sub sp,0x2
L_8cd4: push di
L_8cd5: push si
L_8cd6: mov si,0x7b6a
L_8cd9: sub_load di,di
L_8cdb: mov [bp-0x2],di
L_8cde: jmp short L_8ce8
L_8ce0: mov word [bp-0x2],0xffff
L_8ce5: add si,0x8
L_8ce8: cmp [crt_last_iob],si
L_8cec: jc short L_8d02
L_8cee: test byte [si+0x6],0x83
L_8cf2: jz short L_8ce5
L_8cf4: push si
L_8cf5: call crt_fflush
L_8cf8: add sp,0x2
L_8cfb: inc ax
L_8cfc: jz short L_8ce0
L_8cfe: inc di
L_8cff: jmp short L_8ce5
; bytes REA does not decode as code
L_8d01: db 0x90
L_8d02: cmp word [bp+0x4],0x1
L_8d06: jnz short L_8d0c
L_8d08: mov_load ax,di
L_8d0a: jmp short L_8d0f
L_8d0c: mov ax,[bp-0x2]
L_8d0f: pop si
L_8d10: pop di
L_8d11: mov_load sp,bp
L_8d13: pop bp
L_8d14: ret word 0x2
; bytes REA does not decode as code
L_8d17: db 0x90

SECTION r8d33 start=11988 vstart=0x8d33
; bytes REA does not decode as code
L_8d33: db 0x00

SECTION r8d48 start=11989 vstart=0x8d48

crt_uldiv:
        push bp
L_8d49: mov_load bp,sp
L_8d4b: push bx
L_8d4c: push si
L_8d4d: mov ax,[bp+0xa]
L_8d50: or_load ax,ax
L_8d52: jnz short L_8d69
L_8d54: mov cx,[bp+0x8]
L_8d57: mov ax,[bp+0x6]
L_8d5a: xor_load dx,dx
L_8d5c: div cx
L_8d5e: mov_load bx,ax
L_8d60: mov ax,[bp+0x4]
L_8d63: div cx
L_8d65: mov_load dx,bx
L_8d67: jmp short L_8da1
L_8d69: mov_load cx,ax
L_8d6b: mov bx,[bp+0x8]
L_8d6e: mov dx,[bp+0x6]
L_8d71: mov ax,[bp+0x4]
L_8d74: shr cx,1
L_8d76: rcr bx,1
L_8d78: shr dx,1
L_8d7a: rcr ax,1
L_8d7c: or_load cx,cx
L_8d7e: jnz short L_8d74
L_8d80: div bx
L_8d82: mov_load si,ax
L_8d84: mul word [bp+0xa]
L_8d87: xchg ax,cx
L_8d88: mov ax,[bp+0x8]
L_8d8b: mul si
L_8d8d: add_load dx,cx
L_8d8f: jc short L_8d9d
L_8d91: cmp dx,[bp+0x6]
L_8d94: ja short L_8d9d
L_8d96: jc short L_8d9e
L_8d98: cmp ax,[bp+0x4]
L_8d9b: jna short L_8d9e
L_8d9d: dec si
L_8d9e: xor_load dx,dx
L_8da0: xchg ax,si
L_8da1: pop si
L_8da2: pop bx
L_8da3: pop bp
L_8da4: ret word 0x8
; bytes REA does not decode as code
L_8da7: db 0x00

crt_ulrem:
        push bp
L_8da9: mov_load bp,sp
L_8dab: push bx
L_8dac: mov ax,[bp+0xa]
L_8daf: or_load ax,ax
L_8db1: jnz short L_8dc8
L_8db3: mov cx,[bp+0x8]
L_8db6: mov ax,[bp+0x6]
L_8db9: xor_load dx,dx
L_8dbb: div cx
L_8dbd: mov ax,[bp+0x4]
L_8dc0: div cx
L_8dc2: mov_load ax,dx
L_8dc4: xor_load dx,dx
L_8dc6: jmp short L_8e0d
L_8dc8: mov_load cx,ax
L_8dca: mov bx,[bp+0x8]
L_8dcd: mov dx,[bp+0x6]
L_8dd0: mov ax,[bp+0x4]
L_8dd3: shr cx,1
L_8dd5: rcr bx,1
L_8dd7: shr dx,1
L_8dd9: rcr ax,1
L_8ddb: or_load cx,cx
L_8ddd: jnz short L_8dd3
L_8ddf: div bx
L_8de1: mov_load cx,ax
L_8de3: mul word [bp+0xa]
L_8de6: xchg ax,cx
L_8de7: mul word [bp+0x8]
L_8dea: add_load dx,cx
L_8dec: jc short L_8dfa
L_8dee: cmp dx,[bp+0x6]
L_8df1: ja short L_8dfa
L_8df3: jc short L_8e00
L_8df5: cmp ax,[bp+0x4]
L_8df8: jna short L_8e00
L_8dfa: sub ax,[bp+0x8]
L_8dfd: sbb dx,[bp+0xa]
L_8e00: sub ax,[bp+0x4]
L_8e03: sbb dx,[bp+0x6]
L_8e06: neg dx
L_8e08: neg ax
L_8e0a: sbb dx,0x0
L_8e0d: pop bx
L_8e0e: pop bp
L_8e0f: ret word 0x8

SECTION r8e6b start=12191 vstart=0x8e6b
L_8e6b: nop

SECTION r8e87 start=12192 vstart=0x8e87
; bytes REA does not decode as code
L_8e87: db 0x00

crt_fputs:
        push bp
L_8e89: mov_load bp,sp
L_8e8b: sub sp,0x2
L_8e8e: push di
L_8e8f: push si
L_8e90: push word [bp+0x4]
L_8e93: call crt_strlen
L_8e96: add sp,0x2
L_8e99: mov_load di,ax
L_8e9b: push word [bp+0x6]
L_8e9e: call crt_stbuf
L_8ea1: add sp,0x2
L_8ea4: mov_load si,ax
L_8ea6: push word [bp+0x6]
L_8ea9: push di
L_8eaa: mov ax,0x1
L_8ead: push ax
L_8eae: push word [bp+0x4]
L_8eb1: call crt_fwrite
L_8eb4: add sp,0x8
L_8eb7: mov [bp-0x2],ax
L_8eba: push word [bp+0x6]
L_8ebd: push si
L_8ebe: call crt_ftbuf
L_8ec1: add sp,0x4
L_8ec4: cmp [bp-0x2],di
L_8ec7: jnz short L_8ece
L_8ec9: sub_load ax,ax
L_8ecb: jmp short L_8ed1
; bytes REA does not decode as code
L_8ecd: db 0x90
L_8ece: mov ax,0xffff
L_8ed1: pop si
L_8ed2: pop di
L_8ed3: mov_load sp,bp
L_8ed5: pop bp
L_8ed6: ret
; bytes REA does not decode as code
L_8ed7: db 0x90

crt_ftell:
        push bp
L_8ed9: mov_load bp,sp
L_8edb: sub sp,0xe
L_8ede: push di
L_8edf: push si
L_8ee0: mov si,[bp+0x4]
L_8ee3: mov_load ax,si
L_8ee5: sub ax,0x7b6a
L_8ee8: add ax,0x7c0a
L_8eeb: mov [bp-0xe],ax
L_8eee: mov al,[si+0x7]
L_8ef1: sub_load ah,ah
L_8ef3: mov [bp-0xa],ax
L_8ef6: cmp word [si+0x2],0x0
L_8efa: jnl short L_8f01
L_8efc: mov word [si+0x2],0x0
L_8f01: mov ax,0x1
L_8f04: push ax
L_8f05: sub_load ax,ax
L_8f07: push ax
L_8f08: push ax
L_8f09: push word [bp-0xa]
L_8f0c: call files_seek
L_8f0f: add sp,0x8
L_8f12: mov [bp-0x4],ax
L_8f15: mov [bp-0x2],dx
L_8f18: or_load dx,dx
L_8f1a: jnl short L_8f24
L_8f1c: mov ax,0xffff
L_8f1f: cwd
L_8f20: jmp near L_9042
; bytes REA does not decode as code
L_8f23: db 0x90
L_8f24: test byte [si+0x6],0x8
L_8f28: jnz short L_8f48
L_8f2a: mov bx,[bp-0xe]
L_8f2d: test byte [bx],0x1
L_8f30: jnz short L_8f48
L_8f32: mov ax,[si+0x2]
L_8f35: cwd
L_8f36: mov_load cx,ax
L_8f38: mov_load bx,dx
L_8f3a: mov ax,[bp-0x4]
L_8f3d: mov dx,[bp-0x2]
L_8f40: sub_load ax,cx
L_8f42: sbb_load dx,bx
L_8f44: jmp near L_9042
; bytes REA does not decode as code
L_8f47: db 0x90
L_8f48: mov ax,[si]
L_8f4a: sub ax,[si+0x4]
L_8f4d: mov [bp-0x8],ax
L_8f50: test byte [si+0x6],0x3
L_8f54: jz short L_8f84
L_8f56: mov bx,[bp-0xa]
L_8f59: test byte [bx+0x7b2b],0x80
L_8f5e: jz short L_8f73
L_8f60: mov di,[si+0x4]
L_8f63: jmp short L_8f6f
; bytes REA does not decode as code
L_8f65: db 0x90
L_8f66: cmp byte [di],0xa
L_8f69: jnz short L_8f6e
L_8f6b: inc word [bp-0x8]
L_8f6e: inc di
L_8f6f: cmp [si],di
L_8f71: ja short L_8f66
L_8f73: mov ax,[bp-0x2]
L_8f76: or ax,[bp-0x4]
L_8f79: jnz short L_8f92
L_8f7b: mov ax,[bp-0x8]
L_8f7e: sub_load dx,dx
L_8f80: jmp near L_9042
; bytes REA does not decode as code
L_8f83: db 0x90
L_8f84: test byte [si+0x6],0x80
L_8f88: jnz short L_8f73
L_8f8a: mov word [crt_errno],0x16
L_8f90: jmp short L_8f1c
L_8f92: test byte [si+0x6],0x1
L_8f96: jnz short L_8f9b
L_8f98: jmp near L_9036
L_8f9b: cmp word [si+0x2],0x0
L_8f9f: jnz short L_8faa
L_8fa1: mov word [bp-0x8],0x0
L_8fa6: jmp near L_9036
; bytes REA does not decode as code
L_8fa9: db 0x90
L_8faa: mov ax,[si]
L_8fac: sub ax,[si+0x4]
L_8faf: add ax,[si+0x2]
L_8fb2: mov [bp-0xc],ax
L_8fb5: mov bx,[bp-0xa]
L_8fb8: test byte [bx+0x7b2b],0x80
L_8fbd: jz short L_902b
L_8fbf: mov cx,0x2
L_8fc2: push cx
L_8fc3: sub_load cx,cx
L_8fc5: push cx
L_8fc6: push cx
L_8fc7: push bx
L_8fc8: call files_seek
L_8fcb: add sp,0x8
L_8fce: cmp ax,[bp-0x4]
L_8fd1: jnz short L_9002
L_8fd3: cmp dx,[bp-0x2]
L_8fd6: jnz short L_9002
L_8fd8: mov ax,[bp-0xc]
L_8fdb: add ax,[si+0x4]
L_8fde: mov [bp-0x6],ax
L_8fe1: mov di,[si+0x4]
L_8fe4: jmp short L_8fef
L_8fe6: cmp byte [di],0xa
L_8fe9: jnz short L_8fee
L_8feb: inc word [bp-0xc]
L_8fee: inc di
L_8fef: cmp [bp-0x6],di
L_8ff2: ja short L_8fe6
L_8ff4: mov bx,[bp-0xe]
L_8ff7: test byte [bx],0x20
L_8ffa: jz short L_902b
L_8ffc: inc word [bp-0xc]
L_8fff: jmp short L_902b
; bytes REA does not decode as code
L_9001: db 0x90
L_9002: sub_load ax,ax
L_9004: push ax
L_9005: push word [bp-0x2]
L_9008: push word [bp-0x4]
L_900b: push word [bp-0xa]
L_900e: call files_seek
L_9011: add sp,0x8
L_9014: mov bx,[bp-0xe]
L_9017: mov ax,[bx+0x2]
L_901a: mov [bp-0xc],ax
L_901d: mov bx,[bp-0xa]
L_9020: test byte [bx+0x7b2b],0x4
L_9025: jz short L_902b
L_9027: inc ax
L_9028: mov [bp-0xc],ax
L_902b: mov ax,[bp-0xc]
L_902e: sub_load dx,dx
L_9030: sub [bp-0x4],ax
L_9033: sbb [bp-0x2],dx
L_9036: mov ax,[bp-0x4]
L_9039: mov dx,[bp-0x2]
L_903c: add ax,[bp-0x8]
L_903f: adc dx,0x0
L_9042: pop si
L_9043: pop di
L_9044: mov_load sp,bp
L_9046: pop bp
L_9047: ret

SECTION r9093 start=12641 vstart=0x9093
; bytes REA does not decode as code
L_9093: db 0x00

crt_filbuf:
        push bp
L_9095: mov_load bp,sp
L_9097: push si
L_9098: push di
L_9099: mov si,[bp+0x4]
L_909c: mov al,[si+0x6]
L_909f: test al,0x83
L_90a1: jz short L_90fb
L_90a3: test al,0x40
L_90a5: jnz short L_90fb
L_90a7: test al,0x2
L_90a9: jnz short L_90ec
L_90ab: or al,0x1
L_90ad: mov [si+0x6],al
L_90b0: mov_load di,si
L_90b2: sub di,0x7b6a
L_90b6: add di,0x7c0a
L_90ba: test al,0xc
L_90bc: jnz short L_90c8
L_90be: test byte [di],0x1
L_90c1: jnz short L_90c8
L_90c3: push si
L_90c4: call files_allocate_buffer
L_90c7: pop ax
L_90c8: mov ax,[si+0x4]
L_90cb: mov [si],ax
L_90cd: push word [di+0x2]
L_90d0: push ax
L_90d1: xor_load bx,bx
L_90d3: mov bl,[si+0x7]
L_90d6: push bx
L_90d7: call crt_read
L_90da: add sp,0x6
L_90dd: or_load ax,ax
L_90df: jz short L_90f2
L_90e1: cmp ax,strict word 0xffff
L_90e4: jnz short L_9100
L_90e6: or byte [si+0x6],0x20
L_90ea: jmp short L_90f6
L_90ec: or byte [si+0x6],0x20
L_90f0: jmp short L_90fb
L_90f2: or byte [si+0x6],0x10
L_90f6: mov word [si+0x2],0x0
L_90fb: mov ax,0xffff
L_90fe: jmp short L_9124
L_9100: mov bh,[bx+0x7b2b]
L_9104: and bh,0x82
L_9107: cmp bh,0x82
L_910a: jnz short L_9117
L_910c: mov bh,[si+0x6]
L_910f: test bh,0x82
L_9112: jnz short L_9117
L_9114: or byte [di],0x20
L_9117: dec ax
L_9118: mov [si+0x2],ax
L_911b: mov bx,[si]
L_911d: xor_load ax,ax
L_911f: mov al,[bx]
L_9121: inc bx
L_9122: mov [si],bx
L_9124: pop di
L_9125: pop si
L_9126: pop bp
L_9127: ret

SECTION r92a4 start=12790 vstart=0x92a4

crt_free:
        jmp near crt_heap_free_block
; bytes REA does not decode as code
L_92a7: db 0x00

crt_malloc:
        jmp near crt_nmalloc
; bytes REA does not decode as code
L_92ab: db 0x00

crt_heap_grow:
        push cx
L_92ad: push di
L_92ae: test byte [bx+0x2],0x1
L_92b2: jz short L_9317
L_92b4: call crt_heap_find_last
L_92b7: mov_load di,si
L_92b9: mov ax,[si]
L_92bb: test al,0x1
L_92bd: jz short L_92c2
L_92bf: sub_load cx,ax
L_92c1: dec cx
L_92c2: inc cx
L_92c3: inc cx
L_92c4: mov si,[bx+0x4]
L_92c7: or_load si,si
L_92c9: jz short L_9317
L_92cb: add_load cx,si
L_92cd: jnc short L_92d8
L_92cf: xor_load ax,ax
L_92d1: mov dx,0xfff0
L_92d4: jcxz short L_9306
L_92d6: jmp short L_9317
L_92d8: push ss
L_92d9: pop es
L_92da: mov ax,[es:0x7b54]
L_92de: cmp ax,0x2000
L_92e1: jz short L_92f9
L_92e3: mov dx,0x8000
L_92e6: cmp_load dx,ax
L_92e8: jc short L_92f0
L_92ea: shr dx,1
L_92ec: jnz short L_92e6
L_92ee: jmp short L_9312
L_92f0: cmp dx,0x8
L_92f3: jc short L_9312
L_92f5: shl dx,1
L_92f7: mov_load ax,dx
L_92f9: dec ax
L_92fa: mov_load dx,ax
L_92fc: add_load ax,cx
L_92fe: jnc short L_9302
L_9300: xor_load ax,ax
L_9302: not dx
L_9304: and_load ax,dx
L_9306: push dx
L_9307: call crt_heap_resize_block
L_930a: pop dx
L_930b: jnc short L_931a
L_930d: cmp dx,0xfffffffffffffff0
L_9310: jz short L_9317
L_9312: mov ax,0x10
L_9315: jmp short L_92f9
L_9317: stc
L_9318: jmp short L_9335
L_931a: mov_load dx,ax
L_931c: sub dx,[bx+0x4]
L_931f: mov [bx+0x4],ax
L_9322: mov [bx+0x8],di
L_9325: mov si,[bx+0xa]
L_9328: dec dx
L_9329: mov [si],dx
L_932b: inc dx
L_932c: add_load si,dx
L_932e: mov word [si],0xfffe
L_9332: mov [bx+0xa],si
L_9335: pop di
L_9336: pop cx
L_9337: ret

crt_heap_resize_block:
        mov_load dx,ax
L_933a: test byte [bx+0x2],0x4
L_933e: jz short L_934f
L_9340: dec dx
L_9341: mov si,[bx+0x4]
L_9344: dec si
L_9345: cmp_load dx,si
L_9347: jc short L_934e
L_9349: cmp [bx-0x2],dx
L_934c: jnc short L_9384
L_934e: inc dx
L_934f: push bx
L_9350: push cx
L_9351: mov si,ds
L_9353: mov es,si
L_9355: mov cl,0x4
L_9357: shr ax,cl
L_9359: jnz short L_935e
L_935b: mov ax,0x1000
L_935e: test byte [bx+0x2],0x4
L_9362: jz short L_936e
L_9364: add_load ax,si
L_9366: mov bx,[crt_psp_segment]
L_936a: sub_load ax,bx
L_936c: mov es,bx
L_936e: mov_load bx,ax
L_9370: mov ah,0x4a
L_9372: int byte 0x21
L_9374: pop cx
L_9375: pop bx
L_9376: jc short L_9388
L_9378: mov_load ax,dx
L_937a: test byte [bx+0x2],0x4
L_937e: jz short L_9384
L_9380: dec dx
L_9381: mov [bx-0x2],dx
L_9384: clc
L_9385: jmp short L_9388
; bytes REA does not decode as code
L_9387: db 0xf9
L_9388: ret

crt_heap_find_last:
        push di
L_938a: mov si,[bx+0x8]
L_938d: cmp si,[bx+0xa]
L_9390: jnz short L_9395
L_9392: mov si,[bx+0x6]
L_9395: lodsw
L_9396: cmp ax,strict word 0xfffe
L_9399: jz short L_93a3
L_939b: mov_load di,si
L_939d: and al,0xfe
L_939f: add_load si,ax
L_93a1: jmp short L_9395
L_93a3: dec di
L_93a4: dec di
L_93a5: mov_load si,di
L_93a7: pop di
L_93a8: ret
; bytes REA does not decode as code
L_93a9: db 0x00

SECTION r93c9 start=13052 vstart=0x93c9
; bytes REA does not decode as code
L_93c9: db 0x00

crt_call_optional_hook:
        mov cx,[0x8e44]
L_93ce: jcxz short L_93d2
L_93d0: jmp cx
L_93d2: mov ax,0xffff
L_93d5: mov word [crt_errno],0x16
L_93db: jmp near files_error_value

SECTION r9428 start=13073 vstart=0x9428

crt_dos_result_tail:
        jnc short crt_return_zero_tail
L_942a: push ax
L_942b: call program_map_error
L_942e: pop ax
L_942f: xor_load ah,ah
L_9431: mov_load sp,bp
L_9433: pop bp
L_9434: ret

SECTION r9442 start=13086 vstart=0x9442

crt_map_dos_error_byte:
        xor_load ah,ah
L_9444: call program_map_error
L_9447: ret

SECTION r9475 start=13092 vstart=0x9475
; bytes REA does not decode as code
L_9475: db 0x00

SECTION r94a1 start=13093 vstart=0x94a1
; bytes REA does not decode as code
L_94a1: db 0x00

crt_isatty:
        push bp
L_94a3: mov_load bp,sp
L_94a5: xor_load ax,ax
L_94a7: mov bx,[bp+0x4]
L_94aa: cmp bx,[crt_nfile]
L_94ae: jnc short L_94b8
L_94b0: test byte [bx+0x7b2b],0x40
L_94b5: jz short L_94b8
L_94b7: inc ax
L_94b8: pop bp
L_94b9: ret

crt_getcwd:
        push bp
L_94bb: mov_load bp,sp
L_94bd: push word [bp+0x6]
L_94c0: push word [bp+0x4]
L_94c3: sub_load ax,ax
L_94c5: push ax
L_94c6: call crt_getdcwd
L_94c9: mov_load sp,bp
L_94cb: pop bp
L_94cc: ret
; bytes REA does not decode as code
L_94cd: db 0x90

crt_getdcwd:
        push bp
L_94cf: mov_load bp,sp
L_94d1: sub sp,0x122
L_94d5: push di
L_94d6: push si
L_94d7: mov si,[bp+0x8]
L_94da: lea di,[bp-0x122]
L_94de: cmp word [bp+0x4],0x0
L_94e2: jnz short L_94ea
L_94e4: call dos_get_current_drive
L_94e7: mov [bp+0x4],ax
L_94ea: mov al,[bp+0x4]
L_94ed: add al,0x40
L_94ef: mov [di],al
L_94f1: inc di
L_94f2: mov byte [di],0x3a
L_94f5: inc di
L_94f6: mov byte [di],0x5c
L_94f9: inc di
L_94fa: mov byte [bp-0xd],0x47
L_94fe: mov al,[bp+0x4]
L_9501: mov [bp-0x8],al
L_9504: mov [bp-0x6],di
L_9507: lea ax,[bp-0x1c]
L_950a: push ax
L_950b: lea cx,[bp-0xe]
L_950e: push cx
L_950f: call crt_intdos
L_9512: add sp,0x4
L_9515: cmp word [bp-0x10],0x0
L_9519: jz short L_952c
L_951b: mov word [crt_errno],0xd
L_9521: mov ax,[bp-0x1c]
L_9524: mov [crt_doserrno],ax
L_9527: sub_load ax,ax
L_9529: jmp short L_957a
; bytes REA does not decode as code
L_952b: db 0x90
L_952c: lea ax,[bp-0x122]
L_9530: push ax
L_9531: call crt_strlen
L_9534: add sp,0x2
L_9537: inc ax
L_9538: mov [bp-0x1e],ax
L_953b: mov di,[bp+0x6]
L_953e: or_load di,di
L_9540: jnz short L_9561
L_9542: cmp_load ax,si
L_9544: jng short L_9548
L_9546: mov_load si,ax
L_9548: push si
L_9549: call crt_malloc
L_954c: add sp,0x2
L_954f: mov_load di,ax
L_9551: or_load di,di
L_9553: jnz short L_955e
L_9555: mov word [crt_errno],0xc
L_955b: jmp short L_957a
; bytes REA does not decode as code
L_955d: db 0x90
L_955e: mov [bp+0x6],di
L_9561: cmp [bp-0x1e],si
L_9564: jng short L_956e
L_9566: mov word [crt_errno],0x22
L_956c: jmp short L_9527
L_956e: lea ax,[bp-0x122]
L_9572: push ax
L_9573: push di
L_9574: call crt_strcpy
L_9577: add sp,0x4
L_957a: pop si
L_957b: pop di
L_957c: mov_load sp,bp
L_957e: pop bp
L_957f: ret

crt_filelength:
        push bp
L_9581: mov_load bp,sp
L_9583: sub sp,0x8
L_9586: push si
L_9587: mov si,[bp+0x4]
L_958a: or_load si,si
L_958c: jl short L_9594
L_958e: cmp [crt_nfile],si
L_9592: jg short L_95a0
L_9594: mov word [crt_errno],0x9
L_959a: mov ax,0xffff
L_959d: cwd
L_959e: jmp short L_95fb
L_95a0: mov ax,0x1
L_95a3: push ax
L_95a4: sub_load ax,ax
L_95a6: push ax
L_95a7: push ax
L_95a8: push si
L_95a9: call files_seek
L_95ac: add sp,0x8
L_95af: mov [bp-0x8],ax
L_95b2: mov [bp-0x6],dx
L_95b5: cmp ax,strict word 0xffff
L_95b8: jnz short L_95c6
L_95ba: cmp_load dx,ax
L_95bc: jnz short L_95c6
L_95be: mov [bp-0x4],ax
L_95c1: mov [bp-0x2],ax
L_95c4: jmp short L_95f5
L_95c6: mov ax,0x2
L_95c9: push ax
L_95ca: sub_load ax,ax
L_95cc: push ax
L_95cd: push ax
L_95ce: push si
L_95cf: call files_seek
L_95d2: add sp,0x8
L_95d5: mov [bp-0x4],ax
L_95d8: mov [bp-0x2],dx
L_95db: cmp ax,[bp-0x8]
L_95de: jnz short L_95e5
L_95e0: cmp dx,[bp-0x6]
L_95e3: jz short L_95f5
L_95e5: sub_load ax,ax
L_95e7: push ax
L_95e8: push word [bp-0x6]
L_95eb: push word [bp-0x8]
L_95ee: push si
L_95ef: call files_seek
L_95f2: add sp,0x8
L_95f5: mov ax,[bp-0x4]
L_95f8: mov dx,[bp-0x2]
L_95fb: pop si
L_95fc: mov_load sp,bp
L_95fe: pop bp
L_95ff: ret

SECTION r9735 start=13444 vstart=0x9735
L_9735: nop

SECTION r9763 start=13445 vstart=0x9763
; bytes REA does not decode as code
L_9763: db 0x00

SECTION r9786 start=13446 vstart=0x9786

crt_fprintf:
        push bp
L_9787: mov_load bp,sp
L_9789: sub sp,0x4
L_978c: push di
L_978d: push si
L_978e: mov si,[bp+0x4]
L_9791: push si
L_9792: call crt_stbuf
L_9795: add sp,0x2
L_9798: mov_load di,ax
L_979a: lea ax,[bp+0x8]
L_979d: push ax
L_979e: push word [bp+0x6]
L_97a1: push si
L_97a2: call crt_printf_core
L_97a5: add sp,0x6
L_97a8: mov [bp-0x4],ax
L_97ab: push si
L_97ac: push di
L_97ad: call crt_ftbuf
L_97b0: add sp,0x4
L_97b3: mov ax,[bp-0x4]
L_97b6: pop si
L_97b7: pop di
L_97b8: mov_load sp,bp
L_97ba: pop bp
L_97bb: ret

crt_strtok:
        push bp
L_97bd: mov_load bp,sp
L_97bf: sub sp,0x20
L_97c2: push si
L_97c3: mov_load dx,di
L_97c5: push ss
L_97c6: pop es
L_97c7: mov cx,0x10
L_97ca: xor_load ax,ax
L_97cc: lea di,[bp-0x20]
L_97cf: rep stosw
L_97d1: mov si,[bp+0x6]
L_97d4: lodsb
L_97d5: or_load al,al
L_97d7: jz short L_97ed
L_97d9: mov_load di,ax
L_97db: mov_load cx,ax
L_97dd: mov al,0x1
L_97df: and cl,0x7
L_97e2: shl al,cl
L_97e4: mov cl,0x3
L_97e6: shr di,cl
L_97e8: or [bp+di-0x20],al
L_97eb: jmp short L_97d4
L_97ed: mov si,[bp+0x4]
L_97f0: or_load si,si
L_97f2: jnz short L_97f8
L_97f4: mov si,[crt_strtok_next]
L_97f8: lodsb
L_97f9: and ax,0xff
L_97fc: jnz short L_9805
L_97fe: dec si
L_97ff: mov [crt_strtok_next],si
L_9803: jmp short L_9846
L_9805: mov_load di,ax
L_9807: mov_load cx,ax
L_9809: mov al,0x1
L_980b: and cl,0x7
L_980e: shl al,cl
L_9810: mov cl,0x3
L_9812: shr di,cl
L_9814: and al,[bp+di-0x20]
L_9817: jnz short L_97f8
L_9819: lea ax,[si-0x1]
L_981c: mov [crt_strtok_next],ax
L_981f: lodsb
L_9820: and ax,0xff
L_9823: jnz short L_982a
L_9825: lea ax,[si-0x1]
L_9828: jmp short L_9842
L_982a: mov_load di,ax
L_982c: mov_load cx,ax
L_982e: mov al,0x1
L_9830: and cl,0x7
L_9833: shl al,cl
L_9835: mov cl,0x3
L_9837: shr di,cl
L_9839: and al,[bp+di-0x20]
L_983c: jz short L_981f
L_983e: mov [si-0x1],ah
L_9841: xchg ax,si
L_9842: xchg ax,[crt_strtok_next]
L_9846: mov_load di,dx
L_9848: pop si
L_9849: mov_load sp,bp
L_984b: pop bp
L_984c: ret
; bytes REA does not decode as code
L_984d: db 0x00

SECTION r9851 start=13646 vstart=0x9851
; bytes REA does not decode as code
L_9851: db 0x00

SECTION r9887 start=13647 vstart=0x9887
; bytes REA does not decode as code
L_9887: db 0x00

SECTION r98b0 start=13648 vstart=0x98b0

crt_rewind:
        push bp
L_98b1: mov_load bp,sp
L_98b3: push di
L_98b4: push si
L_98b5: mov si,[bp+0x4]
L_98b8: mov al,[si+0x7]
L_98bb: sub_load ah,ah
L_98bd: mov_load di,ax
L_98bf: push si
L_98c0: call crt_fflush
L_98c3: add sp,0x2
L_98c6: and byte [di+0x7b2b],0xfd
L_98cb: and byte [si+0x6],0xcf
L_98cf: test byte [si+0x6],0x80
L_98d3: jz short L_98dd
L_98d5: mov al,[si+0x6]
L_98d8: and al,0xfc
L_98da: mov [si+0x6],al
L_98dd: sub_load ax,ax
L_98df: push ax
L_98e0: push ax
L_98e1: push ax
L_98e2: push di
L_98e3: call files_seek
L_98e6: add sp,0x8
L_98e9: pop si
L_98ea: pop di
L_98eb: mov_load sp,bp
L_98ed: pop bp
L_98ee: ret
; bytes REA does not decode as code
L_98ef: db 0x90

crt_ungetc:
        push bp
L_98f1: mov_load bp,sp
L_98f3: push di
L_98f4: push si
L_98f5: mov si,[bp+0x4]
L_98f8: mov di,[bp+0x6]
L_98fb: cmp si,0xffffffffffffffff
L_98fe: jz short L_9912
L_9900: test byte [di+0x6],0x1
L_9904: jnz short L_9918
L_9906: test byte [di+0x6],0x80
L_990a: jz short L_9912
L_990c: test byte [di+0x6],0x2
L_9910: jz short L_9918
L_9912: mov ax,0xffff
L_9915: jmp short L_9949
; bytes REA does not decode as code
L_9917: db 0x90
L_9918: cmp word [di+0x4],0x0
L_991c: jnz short L_9925
L_991e: push di
L_991f: call files_allocate_buffer
L_9922: add sp,0x2
L_9925: mov ax,[di]
L_9927: cmp [di+0x4],ax
L_992a: jnz short L_9934
L_992c: cmp word [di+0x2],0x0
L_9930: jnz short L_9912
L_9932: inc word [di]
L_9934: inc word [di+0x2]
L_9937: mov_load ax,si
L_9939: dec word [di]
L_993b: mov bx,[di]
L_993d: mov [bx],al
L_993f: and byte [di+0x6],0xef
L_9943: or byte [di+0x6],0x1
L_9947: sub_load ah,ah
L_9949: pop si
L_994a: pop di
L_994b: mov_load sp,bp
L_994d: pop bp
L_994e: ret
; bytes REA does not decode as code
L_994f: db 0x90

SECTION r9982 start=13808 vstart=0x9982

crt_getchar:
        push bp
L_9983: mov_load bp,sp
L_9985: mov bx,0x7b6a
L_9988: jmp short L_9990

crt_getc:
        push bp
L_998b: mov_load bp,sp
L_998d: mov bx,[bp+0x4]
L_9990: dec word [bx+0x2]
L_9993: js short L_99a0
L_9995: inc word [bx]
L_9997: mov bx,[bx]
L_9999: mov al,[bx-0x1]
L_999c: xor_load ah,ah
L_999e: jmp short L_99a5
L_99a0: push bx
L_99a1: call crt_filbuf
L_99a4: pop bx
L_99a5: pop bp
L_99a6: ret
; bytes REA does not decode as code
L_99a7: db 0x00

crt_fgets:
        push bp
L_99a9: mov_load bp,sp
L_99ab: push si
L_99ac: push di
L_99ad: mov dx,[bp+0x6]
L_99b0: or_load dx,dx
L_99b2: jng short L_9a07
L_99b4: dec dx
L_99b5: mov bx,[bp+0x8]
L_99b8: push ds
L_99b9: pop es
L_99ba: mov di,[bp+0x4]
L_99bd: or_load dx,dx
L_99bf: jz short L_9a10
L_99c1: mov cx,[bx+0x2]
L_99c4: jcxz short L_99e4
L_99c6: cmp_load cx,dx
L_99c8: jna short L_99cc
L_99ca: mov_load cx,dx
L_99cc: mov si,[bx]
L_99ce: mov ah,0xa
L_99d0: push cx
L_99d1: nop
L_99d2: lodsb
L_99d3: stosb
L_99d4: cmp_load al,ah
L_99d6: loopne short L_99d2
L_99d8: pop ax
L_99d9: mov [bx],si
L_99db: jz short L_9a0b
L_99dd: sub [bx+0x2],ax
L_99e0: sub_load dx,ax
L_99e2: jmp short L_99bd
L_99e4: push es
L_99e5: push bx
L_99e6: push dx
L_99e7: push bx
L_99e8: call crt_filbuf
L_99eb: pop dx
L_99ec: pop dx
L_99ed: pop bx
L_99ee: pop es
L_99ef: cmp ax,strict word 0xffff
L_99f2: jz short L_99fc
L_99f4: stosb
L_99f5: cmp al,0xa
L_99f7: jz short L_9a10
L_99f9: dec dx
L_99fa: jmp short L_99bd
L_99fc: cmp di,[bp+0x4]
L_99ff: jz short L_9a07
L_9a01: test byte [bx+0x6],0x20
L_9a05: jz short L_9a10
L_9a07: xor_load ax,ax
L_9a09: jmp short L_9a16
L_9a0b: sub_load ax,cx
L_9a0d: sub [bx+0x2],ax
L_9a10: xor_load ax,ax
L_9a12: stosb
L_9a13: mov ax,[bp+0x4]
L_9a16: pop di
L_9a17: pop si
L_9a18: pop bp
L_9a19: ret

SECTION r9abf start=13960 vstart=0x9abf
; bytes REA does not decode as code
L_9abf: db 0x00

SECTION r9ae7 start=13961 vstart=0x9ae7
; bytes REA does not decode as code
L_9ae7: db 0x00

SECTION r9b11 start=13962 vstart=0x9b11
; bytes REA does not decode as code
L_9b11: db 0x00

SECTION r9b31 start=13963 vstart=0x9b31
; bytes REA does not decode as code
L_9b31: db 0x00

SECTION r9b35 start=13964 vstart=0x9b35
; bytes REA does not decode as code
L_9b35: db 0x00

SECTION r9baf start=13965 vstart=0x9baf
; bytes REA does not decode as code
L_9baf: db 0x00

SECTION r9c47 start=13966 vstart=0x9c47
; bytes REA does not decode as code
L_9c47: db 0x55,0x8b,0xec,0xb4,0x3b

SECTION r9c54 start=13971 vstart=0x9c54

crt_rmdir:
        push bp
L_9c55: mov_load bp,sp
L_9c57: mov ah,0x3a
L_9c59: mov dx,[bp+0x4]
L_9c5c: int byte 0x21
L_9c5e: jnc short crt_rmdir_result_jump
L_9c60: cmp ax,strict word 0x10
L_9c63: jnz short crt_rmdir_result_jump
L_9c65: xchg ax,dx
L_9c66: xchg ax,bx
L_9c67: mov al,[bx]
L_9c69: inc bx
L_9c6a: cmp al,0x0
L_9c6c: jz short L_9c78
L_9c6e: cmp al,0x3f
L_9c70: jz short L_9c76
L_9c72: cmp al,0x2a
L_9c74: jnz short L_9c67
L_9c76: mov dl,0x3
L_9c78: xchg ax,dx
L_9c79: stc
L_9c7a: jmp short crt_rmdir_result_jump

SECTION r9d27 start=14011 vstart=0x9d27
; bytes REA does not decode as code
L_9d27: db 0x00

crt_ulong_shr_assign:
        push bp
L_9d29: mov_load bp,sp
L_9d2b: push bx
L_9d2c: mov bx,[bp+0x4]
L_9d2f: mov ax,[bx]
L_9d31: mov dx,[bx+0x2]
L_9d34: mov cx,[bp+0x6]
L_9d37: call crt_lshr_core
L_9d3a: mov [bx],ax
L_9d3c: mov [bx+0x2],dx
L_9d3f: pop bx
L_9d40: pop bp
L_9d41: ret word 0x4

crt_tolower_raw:
        push bp
L_9d45: mov_load bp,sp
L_9d47: mov ax,[bp+0x4]
L_9d4a: add ax,strict word 0x20
L_9d4d: pop bp
L_9d4e: ret
; bytes REA does not decode as code
L_9d4f: db 0x90

crt_tolower:
        push bp
L_9d51: mov_load bp,sp
L_9d53: mov bx,[bp+0x4]
L_9d56: test byte [bx+0x7caf],0x1
L_9d5b: jz short L_9d62
L_9d5d: lea ax,[bx+0x20]
L_9d60: jmp short L_9d64
L_9d62: mov_load ax,bx
L_9d64: pop bp
L_9d65: ret

SECTION r9d73 start=14074 vstart=0x9d73
; bytes REA does not decode as code
L_9d73: db 0x90

crt_nmsg_text:
        push bp
L_9d75: mov_load bp,sp
L_9d77: push si
L_9d78: push di
L_9d79: push ds
L_9d7a: pop es
L_9d7b: mov dx,[bp+0x4]
L_9d7e: mov si,0x8e4e
L_9d81: lodsw
L_9d82: cmp_load ax,dx
L_9d84: jz short L_9d96
L_9d86: inc ax
L_9d87: xchg ax,si
L_9d88: jz short L_9d96
L_9d8a: xchg ax,di
L_9d8b: xor_load ax,ax
L_9d8d: mov cx,0xffff
L_9d90: repne scasb
L_9d92: mov_load si,di
L_9d94: jmp short L_9d81
L_9d96: xchg ax,si
L_9d97: pop di
L_9d98: pop si
L_9d99: mov_load sp,bp
L_9d9b: pop bp
L_9d9c: ret word 0x2

crt_nmsg_write:
        push bp
L_9da0: mov_load bp,sp
L_9da2: push di
L_9da3: push word [bp+0x4]
L_9da6: call crt_nmsg_text
L_9da9: or_load ax,ax
L_9dab: jz short L_9dcd
L_9dad: xchg ax,dx
L_9dae: mov_load di,dx
L_9db0: xor_load ax,ax
L_9db2: mov cx,0xffff
L_9db5: repne scasb
L_9db7: not cx
L_9db9: dec cx
L_9dba: mov bx,0x2
L_9dbd: cmp word [crt_fp_signature],0xd6d6
L_9dc3: jnz short L_9dc9
L_9dc5: call word near [crt_read_hook]
L_9dc9: mov ah,0x40
L_9dcb: int byte 0x21
L_9dcd: pop di
L_9dce: mov_load sp,bp
L_9dd0: pop bp
L_9dd1: ret word 0x2

crt_ff_msgbanner:
        push bp
L_9dd5: mov_load bp,sp
L_9dd7: mov ax,0xfc
L_9dda: push ax
L_9ddb: call crt_nmsg_write
L_9dde: cmp word [0x7db0],0x0
L_9de3: jz short L_9de9
L_9de5: call word near [0x7db0]
L_9de9: mov ax,0xff
L_9dec: push ax
L_9ded: call crt_nmsg_write
L_9df0: mov_load sp,bp
L_9df2: pop bp
L_9df3: ret

crt_setargv:
        pop word [0x7db2]
L_9df8: mov ah,0x30
L_9dfa: int byte 0x21
L_9dfc: mov [crt_dos_version],ax
L_9dff: mov dx,0x1
L_9e02: cmp al,0x2
L_9e04: jz short L_9e2f
L_9e06: mov es,word [crt_psp_segment]
L_9e0a: mov es,word [es:0x2c]
L_9e0f: mov word [crt_program_path+2],es
L_9e13: xor_load ax,ax
L_9e15: cwd
L_9e16: mov cx,0x8000
L_9e19: xor_load di,di
L_9e1b: repne scasb
L_9e1d: scasb
L_9e1e: jnz short L_9e1b
L_9e20: inc di
L_9e21: inc di
L_9e22: mov [crt_program_path],di
L_9e26: mov cx,0xffff
L_9e29: repne scasb
L_9e2b: not cx
L_9e2d: mov_load dx,cx
L_9e2f: mov di,0x1
L_9e32: mov si,0x81
L_9e35: mov ds,word [crt_psp_segment]
L_9e39: lodsb
L_9e3a: cmp al,0x20
L_9e3c: jz short L_9e39
L_9e3e: cmp al,0x9
L_9e40: jz short L_9e39
L_9e42: cmp al,0xd
L_9e44: jz short L_9eb5
L_9e46: or_load al,al
L_9e48: jz short L_9eb5
L_9e4a: inc di
L_9e4b: dec si
L_9e4c: lodsb
L_9e4d: cmp al,0x20
L_9e4f: jz short L_9e39
L_9e51: cmp al,0x9
L_9e53: jz short L_9e39
L_9e55: cmp al,0xd
L_9e57: jz short L_9eb5
L_9e59: or_load al,al
L_9e5b: jz short L_9eb5
L_9e5d: cmp al,0x22
L_9e5f: jz short L_9e85
L_9e61: cmp al,0x5c
L_9e63: jz short L_9e68
L_9e65: inc dx
L_9e66: jmp short L_9e4c
L_9e68: xor_load cx,cx
L_9e6a: inc cx
L_9e6b: lodsb
L_9e6c: cmp al,0x5c
L_9e6e: jz short L_9e6a
L_9e70: cmp al,0x22
L_9e72: jz short L_9e78
L_9e74: add_load dx,cx
L_9e76: jmp short L_9e4b
L_9e78: mov_load ax,cx
L_9e7a: shr cx,1
L_9e7c: adc_load dx,cx
L_9e7e: test al,0x1
L_9e80: jnz short L_9e4c
L_9e82: jmp short L_9e85
L_9e84: dec si
L_9e85: lodsb
L_9e86: cmp al,0xd
L_9e88: jz short L_9eb5
L_9e8a: or_load al,al
L_9e8c: jz short L_9eb5
L_9e8e: cmp al,0x22
L_9e90: jz short L_9e4c
L_9e92: cmp al,0x5c
L_9e94: jz short L_9e99
L_9e96: inc dx
L_9e97: jmp short L_9e85
L_9e99: xor_load cx,cx
L_9e9b: inc cx
L_9e9c: lodsb
L_9e9d: cmp al,0x5c
L_9e9f: jz short L_9e9b
L_9ea1: cmp al,0x22
L_9ea3: jz short L_9ea9
L_9ea5: add_load dx,cx
L_9ea7: jmp short L_9e84
L_9ea9: mov_load ax,cx
L_9eab: shr cx,1
L_9ead: adc_load dx,cx
L_9eaf: test al,0x1
L_9eb1: jnz short L_9e85
L_9eb3: jmp short L_9e4c
L_9eb5: push ss
L_9eb6: pop ds
L_9eb7: mov [crt_argc],di
L_9ebb: add_load dx,di
L_9ebd: inc di
L_9ebe: shl di,1
L_9ec0: add_load dx,di
L_9ec2: inc dx
L_9ec3: and dl,0xfe
L_9ec6: sub_load sp,dx
L_9ec8: mov_load ax,sp
L_9eca: mov [crt_argv],ax
L_9ecd: mov_load bx,ax
L_9ecf: add_load di,bx
L_9ed1: push ss
L_9ed2: pop es
L_9ed3: mov [ss:bx],di
L_9ed6: inc bx
L_9ed7: inc bx
L_9ed8: lds si,word [crt_program_path]
L_9edc: lodsb
L_9edd: stosb
L_9ede: or_load al,al
L_9ee0: jnz short L_9edc
L_9ee2: mov ds,word [ss:0x7b22]
L_9ee7: mov si,0x81
L_9eea: jmp short L_9eef
L_9eec: xor_load ax,ax
L_9eee: stosb
L_9eef: lodsb
L_9ef0: cmp al,0x20
L_9ef2: jz short L_9eef
L_9ef4: cmp al,0x9
L_9ef6: jz short L_9eef
L_9ef8: cmp al,0xd
L_9efa: jz short L_9f78
L_9efc: or_load al,al
L_9efe: jz short L_9f78
L_9f00: mov [ss:bx],di
L_9f03: inc bx
L_9f04: inc bx
L_9f05: dec si
L_9f06: lodsb
L_9f07: cmp al,0x20
L_9f09: jz short L_9eec
L_9f0b: cmp al,0x9
L_9f0d: jz short L_9eec
L_9f0f: cmp al,0xd
L_9f11: jz short L_9f75
L_9f13: or_load al,al
L_9f15: jz short L_9f75
L_9f17: cmp al,0x22
L_9f19: jz short L_9f42
L_9f1b: cmp al,0x5c
L_9f1d: jz short L_9f22
L_9f1f: stosb
L_9f20: jmp short L_9f06
L_9f22: xor_load cx,cx
L_9f24: inc cx
L_9f25: lodsb
L_9f26: cmp al,0x5c
L_9f28: jz short L_9f24
L_9f2a: cmp al,0x22
L_9f2c: jz short L_9f34
L_9f2e: mov al,0x5c
L_9f30: rep stosb
L_9f32: jmp short L_9f05
L_9f34: mov al,0x5c
L_9f36: shr cx,1
L_9f38: rep stosb
L_9f3a: jnc short L_9f42
L_9f3c: mov al,0x22
L_9f3e: stosb
L_9f3f: jmp short L_9f06
L_9f41: dec si
L_9f42: lodsb
L_9f43: cmp al,0xd
L_9f45: jz short L_9f75
L_9f47: or_load al,al
L_9f49: jz short L_9f75
L_9f4b: cmp al,0x22
L_9f4d: jz short L_9f06
L_9f4f: cmp al,0x5c
L_9f51: jz short L_9f56
L_9f53: stosb
L_9f54: jmp short L_9f42
L_9f56: xor_load cx,cx
L_9f58: inc cx
L_9f59: lodsb
L_9f5a: cmp al,0x5c
L_9f5c: jz short L_9f58
L_9f5e: cmp al,0x22
L_9f60: jz short L_9f68
L_9f62: mov al,0x5c
L_9f64: rep stosb
L_9f66: jmp short L_9f41
L_9f68: mov al,0x5c
L_9f6a: shr cx,1
L_9f6c: rep stosb
L_9f6e: jnc short L_9f06
L_9f70: mov al,0x22
L_9f72: stosb
L_9f73: jmp short L_9f42
L_9f75: xor_load ax,ax
L_9f77: stosb
L_9f78: push ss
L_9f79: pop ds
L_9f7a: mov word [bx],0x0
L_9f7e: jmp word near [0x7db2]

crt_setenvp:
        push bp
L_9f83: mov_load bp,sp
L_9f85: push ds
L_9f86: mov es,word [crt_psp_segment]
L_9f8a: mov bx,[es:0x2c]
L_9f8f: mov es,bx
L_9f91: xor_load ax,ax
L_9f93: xor_load si,si
L_9f95: xor_load di,di
L_9f97: mov cx,0xffff
L_9f9a: or_load bx,bx
L_9f9c: jz short L_9fac
L_9f9e: cmp byte [es:0x0],0x0
L_9fa4: jz short L_9fac
L_9fa6: repne scasb
L_9fa8: inc si
L_9fa9: scasb
L_9faa: jnz short L_9fa6
L_9fac: mov_load ax,di
L_9fae: inc ax
L_9faf: and al,0xfe
L_9fb1: inc si
L_9fb2: mov_load di,si
L_9fb4: shl si,1
L_9fb6: mov cx,0x9
L_9fb9: call crt_startup_alloc_or_abort
L_9fbc: push ax
L_9fbd: mov_load ax,si
L_9fbf: call crt_startup_alloc_or_abort
L_9fc2: mov [crt_envp],ax
L_9fc5: push es
L_9fc6: push ds
L_9fc7: pop es
L_9fc8: pop ds
L_9fc9: mov_load cx,di
L_9fcb: mov_load bx,ax
L_9fcd: xor_load si,si
L_9fcf: pop di
L_9fd0: dec cx
L_9fd1: jcxz short L_9ff9
L_9fd3: mov ax,[si]
L_9fd5: cmp ax,[ss:0x7b00]
L_9fda: jnz short L_9fec
L_9fdc: push cx
L_9fdd: push si
L_9fde: push di
L_9fdf: mov di,0x7b00
L_9fe2: mov cx,0x6
L_9fe5: repe cmpsw
L_9fe7: pop di
L_9fe8: pop si
L_9fe9: pop cx
L_9fea: jz short L_9ff1
L_9fec: mov [es:bx],di
L_9fef: inc bx
L_9ff0: inc bx
L_9ff1: lodsb
L_9ff2: stosb
L_9ff3: or_load al,al
L_9ff5: jnz short L_9ff1
L_9ff7: loop short L_9fd3
L_9ff9: mov [es:bx],cx
L_9ffc: pop ds
L_9ffd: pop bp
L_9ffe: ret
; bytes REA does not decode as code
L_9fff: db 0x00

SECTION ra02a start=14727 vstart=0xa02a

crt_get_free_stream:
        push di
L_a02b: push si
L_a02c: mov si,0x7b6a
L_a02f: sub_load di,di
L_a031: jmp short L_a037
; bytes REA does not decode as code
L_a033: db 0x90
L_a034: add si,0x8
L_a037: cmp [crt_last_iob],si
L_a03b: jc short L_a059
L_a03d: test byte [si+0x6],0x83
L_a041: jnz short L_a034
L_a043: mov word [si+0x2],0x0
L_a048: mov byte [si+0x6],0x0
L_a04c: sub_load ax,ax
L_a04e: mov [si+0x4],ax
L_a051: mov [si],ax
L_a053: mov byte [si+0x7],0xff
L_a057: mov_load di,si
L_a059: mov_load ax,di
L_a05b: pop si
L_a05c: pop di
L_a05d: ret

crt_open_stream:
        push bp
L_a05f: mov_load bp,sp
L_a061: sub sp,0x8
L_a064: push di
L_a065: push si
L_a066: mov bx,[bp+0x6]
L_a069: mov al,[bx]
L_a06b: cbw
L_a06c: cmp ax,strict word 0x77
L_a06f: jz short L_a0b6
L_a071: ja short L_a07b
L_a073: sub al,0x61
L_a075: jz short L_a0c0
L_a077: sub al,0x11
L_a079: jz short L_a080
L_a07b: sub_load ax,ax
L_a07d: jmp near L_a13e
L_a080: sub_load si,si
L_a082: mov byte [bp-0x4],0x1
L_a086: mov word [bp-0x2],0x1
L_a08b: inc word [bp+0x6]
L_a08e: mov bx,[bp+0x6]
L_a091: cmp byte [bx],0x0
L_a094: jz short L_a0f0
L_a096: cmp word [bp-0x2],0x0
L_a09a: jz short L_a0f0
L_a09c: mov al,[bx]
L_a09e: cbw
L_a09f: cmp ax,strict word 0x74
L_a0a2: jz short L_a0d8
L_a0a4: ja short L_a0ae
L_a0a6: sub al,0x2b
L_a0a8: jz short L_a0c6
L_a0aa: sub al,0x37
L_a0ac: jz short L_a0e4
L_a0ae: mov word [bp-0x2],0x0
L_a0b3: jmp short L_a08b
; bytes REA does not decode as code
L_a0b5: db 0x90
L_a0b6: mov si,0x301
L_a0b9: mov byte [bp-0x4],0x2
L_a0bd: jmp short L_a086
; bytes REA does not decode as code
L_a0bf: db 0x90
L_a0c0: mov si,0x109
L_a0c3: jmp short L_a0b9
; bytes REA does not decode as code
L_a0c5: db 0x90
L_a0c6: test si,0x2
L_a0ca: jnz short L_a0ae
L_a0cc: or si,0x2
L_a0cf: and si,0xfffffffffffffffe
L_a0d2: mov byte [bp-0x4],0x80
L_a0d6: jmp short L_a08b
L_a0d8: test si,0xc000
L_a0dc: jnz short L_a0ae
L_a0de: or si,0x4000
L_a0e2: jmp short L_a08b
L_a0e4: test si,0xc000
L_a0e8: jnz short L_a0ae
L_a0ea: or si,0x8000
L_a0ee: jmp short L_a08b
L_a0f0: mov ax,0x1a4
L_a0f3: push ax
L_a0f4: push word [bp+0x8]
L_a0f7: push si
L_a0f8: push word [bp+0x4]
L_a0fb: call crt_sopen
L_a0fe: add sp,0x8
L_a101: mov [bp-0x6],ax
L_a104: or_load ax,ax
L_a106: jnl short L_a10b
L_a108: jmp near L_a07b
L_a10b: inc word [crt_open_stream_count]
L_a10f: mov di,[bp+0xa]
L_a112: mov_load ax,di
L_a114: sub ax,0x7b6a
L_a117: add ax,0x7c0a
L_a11a: mov [bp-0x8],ax
L_a11d: mov al,[bp-0x4]
L_a120: mov [di+0x6],al
L_a123: mov bx,[bp-0x8]
L_a126: mov byte [bx],0x0
L_a129: sub_load ax,ax
L_a12b: mov [di+0x2],ax
L_a12e: mov [bx+0x4],ax
L_a131: mov [di],ax
L_a133: mov [di+0x4],ax
L_a136: mov al,[bp-0x6]
L_a139: mov [di+0x7],al
L_a13c: mov_load ax,di
L_a13e: pop si
L_a13f: pop di
L_a140: mov_load sp,bp
L_a142: pop bp
L_a143: ret

crt_read:
        push bp
L_a145: mov_load bp,sp
L_a147: sub sp,0x2
L_a14a: mov bx,[bp+0x4]
L_a14d: cmp bx,[crt_nfile]
L_a151: jc short L_a159
L_a153: stc
L_a154: mov ax,0x900
L_a157: jmp short L_a1c1
L_a159: xor_load ax,ax
L_a15b: mov cx,[bp+0x8]
L_a15e: jcxz short L_a1c1
L_a160: test byte [bx+0x7b2b],0x2
L_a165: jnz short L_a1c1
L_a167: cmp word [crt_fp_signature],0xd6d6
L_a16d: jnz short L_a173
L_a16f: call word near [crt_read_hook]
L_a173: mov cx,[bp+0x8]
L_a176: mov dx,[bp+0x6]
L_a179: mov ah,0x3f
L_a17b: int byte 0x21
L_a17d: jnc short L_a183
L_a17f: mov ah,0x9
L_a181: jmp short L_a1c1
L_a183: test byte [bx+0x7b2b],0x80
L_a188: jz short L_a1c1
L_a18a: and byte [bx+0x7b2b],0xfb
L_a18f: push si
L_a190: push di
L_a191: cld
L_a192: mov_load si,dx
L_a194: mov_load di,dx
L_a196: mov_load cx,ax
L_a198: jcxz short L_a1bf
L_a19a: mov ah,0xd
L_a19c: cmp byte [si],0xa
L_a19f: jnz short L_a1a6
L_a1a1: or byte [bx+0x7b2b],0x4
L_a1a6: lodsb
L_a1a7: cmp_load al,ah
L_a1a9: jz short L_a1c4
L_a1ab: cmp al,0x1a
L_a1ad: jnz short L_a1b6
L_a1af: or byte [bx+0x7b2b],0x2
L_a1b4: jmp short L_a1bb
L_a1b6: mov [di],al
L_a1b8: inc di
L_a1b9: loop short L_a1a6
L_a1bb: mov_load ax,di
L_a1bd: sub_load ax,dx
L_a1bf: pop di
L_a1c0: pop si
L_a1c1: jmp near files_error_value
L_a1c4: cmp cx,0x1
L_a1c7: jz short L_a1d0
L_a1c9: cmp byte [si],0xa
L_a1cc: jz short L_a1b9
L_a1ce: jmp short L_a1b6
L_a1d0: test byte [bx+0x7b2b],0x40
L_a1d5: jz short L_a1ef
L_a1d7: mov ax,0x4400
L_a1da: int byte 0x21
L_a1dc: test dx,0x20
L_a1e0: jnz short L_a1eb
L_a1e2: lea dx,[bp-0x1]
L_a1e5: mov ah,0x3f
L_a1e7: int byte 0x21
L_a1e9: jc short L_a1bf
L_a1eb: mov al,0xa
L_a1ed: jmp short L_a21b
L_a1ef: mov byte [bp-0x1],0x0
L_a1f3: lea dx,[bp-0x1]
L_a1f6: mov ah,0x3f
L_a1f8: int byte 0x21
L_a1fa: jc short L_a1bf
L_a1fc: or_load ax,ax
L_a1fe: jz short L_a219
L_a200: cmp word [bp+0x8],0x1
L_a204: jz short L_a225
L_a206: mov cx,0xffff
L_a209: mov_load dx,cx
L_a20b: mov ax,0x4201
L_a20e: int byte 0x21
L_a210: mov cx,0x1
L_a213: cmp byte [bp-0x1],0xa
L_a217: jz short L_a220
L_a219: mov al,0xd
L_a21b: mov dx,[bp+0x6]
L_a21e: jmp short L_a1b6
L_a220: mov dx,[bp+0x6]
L_a223: jmp short L_a1b9
L_a225: cmp byte [bp-0x1],0xa
L_a229: jnz short L_a206
L_a22b: jmp short L_a1eb
; bytes REA does not decode as code
L_a22d: db 0x00

SECTION ra2a8 start=15243 vstart=0xa2a8

crt_far_heap_add_segment:
        mov_load dx,cx
L_a2aa: add dx,0x27
L_a2ad: and dl,0xf0
L_a2b0: mov_load bx,dx
L_a2b2: neg bx
L_a2b4: neg bx
L_a2b6: cmc
L_a2b7: rcr bx,1
L_a2b9: shr bx,1
L_a2bb: shr bx,1
L_a2bd: shr bx,1
L_a2bf: mov ah,0x48
L_a2c1: int byte 0x21
L_a2c3: jc short L_a2eb
L_a2c5: cmp ax,[crt_heap_floor_segment]
L_a2c9: jna short L_a2bf
L_a2cb: cmp ax,[crt_heap_top_segment]
L_a2cf: jna short L_a2d4
L_a2d1: mov [crt_heap_top_segment],ax
L_a2d4: mov ds,ax
L_a2d6: xor_load bx,bx
L_a2d8: mov ax,[es:di+0xc]
L_a2dc: mov [bx+0x2],ax
L_a2df: mov_load ax,dx
L_a2e1: call crt_heap_init_segment
L_a2e4: call crt_far_heap_link_segment
L_a2e7: clc
L_a2e8: jmp short L_a2eb
; bytes REA does not decode as code
L_a2ea: db 0xf9
L_a2eb: ret

crt_heap_find_free_block:
        inc cx
L_a2ed: and cl,0xfe
L_a2f0: push bx
L_a2f1: cld
L_a2f2: mov si,[bx+0x8]
L_a2f5: mov bx,[bx+0xa]
L_a2f8: xor_load di,di
L_a2fa: jmp short L_a31f
L_a2fc: mov_load ax,bx
L_a2fe: pop bx
L_a2ff: test al,0x1
L_a301: jnz short L_a345
L_a303: push bx
L_a304: mov si,[bx+0x6]
L_a307: mov bx,[bx+0x8]
L_a30a: cmp_load bx,si
L_a30c: jz short L_a344
L_a30e: dec bx
L_a30f: xor_load di,di
L_a311: jmp short L_a31f
; bytes REA does not decode as code
L_a313: db 0x90
L_a314: lea dx,[si-0x2]
L_a317: cmp_load dx,bx
L_a319: jnc short L_a2fc
L_a31b: add_load si,ax
L_a31d: jc short L_a342
L_a31f: lodsw
L_a320: test al,0x1
L_a322: jz short L_a314
L_a324: mov_load di,si
L_a326: dec ax
L_a327: cmp_load ax,cx
L_a329: jnc short L_a34e
L_a32b: add_load si,ax
L_a32d: jc short L_a342
L_a32f: mov_load dx,ax
L_a331: lodsw
L_a332: test al,0x1
L_a334: jz short L_a314
L_a336: add_load ax,dx
L_a338: add ax,strict word 0x2
L_a33b: mov_load si,di
L_a33d: mov [si-0x2],ax
L_a340: jmp short L_a326
L_a342: mov_load ax,ax
L_a344: pop bx
L_a345: mov ax,[bx+0x6]
L_a348: mov [bx+0x8],ax
L_a34b: stc
L_a34c: jmp short L_a367
L_a34e: pop bx
L_a34f: mov [si-0x2],cx
L_a352: jz short L_a35d
L_a354: add_load di,cx
L_a356: sub_load ax,cx
L_a358: dec ax
L_a359: mov [di],ax
L_a35b: sub_load di,cx
L_a35d: add_load di,cx
L_a35f: mov [bx+0x8],di
L_a362: mov_load ax,si
L_a364: mov dx,ds
L_a366: clc
L_a367: ret

SECTION ra647 start=15435 vstart=0xa647
; bytes REA does not decode as code
L_a647: db 0x00

crt_abort_no_floating_point:
        mov ax,0x2
L_a64b: jmp near crt_amsg_exit

SECTION ra66a start=15442 vstart=0xa66a

crt_stbuf:
        push bp
L_a66b: mov_load bp,sp
L_a66d: push si
L_a66e: push di
L_a66f: mov si,[bp+0x4]
L_a672: mov bx,0x7dcc
L_a675: cmp si,0x7b72
L_a679: jz short L_a68d
L_a67b: mov bx,0x7dce
L_a67e: cmp si,0x7b7a
L_a682: jz short L_a68d
L_a684: mov bx,0x7dd0
L_a687: cmp si,0x7b8a
L_a68b: jnz short L_a6d5
L_a68d: mov_load di,si
L_a68f: sub di,0x7b6a
L_a693: add di,0x7c0a
L_a697: test byte [si+0x6],0xc
L_a69b: jnz short L_a6d5
L_a69d: test byte [di],0x1
L_a6a0: jnz short L_a6d5
L_a6a2: mov ax,[bx]
L_a6a4: or_load ax,ax
L_a6a6: jz short L_a6c3
L_a6a8: mov [si+0x4],ax
L_a6ab: mov [si],ax
L_a6ad: mov word [si+0x2],0x200
L_a6b2: mov word [di+0x2],0x200
L_a6b7: or byte [si+0x6],0x2
L_a6bb: mov byte [di],0x11
L_a6be: mov ax,0x1
L_a6c1: jmp short L_a6d7
L_a6c3: push bx
L_a6c4: mov ax,0x200
L_a6c7: push ax
L_a6c8: call crt_malloc
L_a6cb: pop bx
L_a6cc: pop bx
L_a6cd: or_load ax,ax
L_a6cf: jz short L_a6d5
L_a6d1: mov [bx],ax
L_a6d3: jmp short L_a6a8
L_a6d5: xor_load ax,ax
L_a6d7: pop di
L_a6d8: pop si
L_a6d9: pop bp
L_a6da: ret

crt_ftbuf:
        push bp
L_a6dc: mov_load bp,sp
L_a6de: push si
L_a6df: push di
L_a6e0: mov si,[bp+0x6]
L_a6e3: mov_load di,si
L_a6e5: sub di,0x7b6a
L_a6e9: add di,0x7c0a
L_a6ed: test byte [di],0x10
L_a6f0: jz short L_a715
L_a6f2: xor_load bx,bx
L_a6f4: mov bl,[si+0x7]
L_a6f7: test byte [bx+0x7b2b],0x40
L_a6fc: jz short L_a715
L_a6fe: push si
L_a6ff: call crt_fflush
L_a702: pop ax
L_a703: cmp word [bp+0x4],0x0
L_a707: jz short L_a715
L_a709: xor_load ax,ax
L_a70b: mov [di],al
L_a70d: mov [di+0x2],ax
L_a710: mov [si],ax
L_a712: mov [si+0x4],ax
L_a715: pop di
L_a716: pop si
L_a717: pop bp
L_a718: ret
; bytes REA does not decode as code
L_a719: db 0x00

files_allocate_buffer:
        push bp
L_a71b: mov_load bp,sp
L_a71d: push si
L_a71e: mov si,[bp+0x4]
L_a721: mov ax,0x200
L_a724: push ax
L_a725: call crt_malloc
L_a728: pop cx
L_a729: mov_load bx,si
L_a72b: sub bx,0x7b6a
L_a72f: add bx,0x7c0a
L_a733: or_load ax,ax
L_a735: jz short L_a742
L_a737: or byte [si+0x6],0x8
L_a73b: mov word [bx+0x2],0x200
L_a740: jmp short L_a74e
L_a742: or byte [si+0x6],0x4
L_a746: mov word [bx+0x2],0x1
L_a74b: lea ax,[bx+0x1]
L_a74e: mov [si],ax
L_a750: mov [si+0x4],ax
L_a753: mov word [si+0x2],0x0
L_a758: pop si
L_a759: pop bp
L_a75a: ret
; bytes REA does not decode as code
L_a75b: db 0x00

crt_heap_free_block:
        push bp
L_a75d: mov_load bp,sp
L_a75f: push si
L_a760: mov bx,[bp+0x4]
L_a763: mov si,0x7acc
L_a766: cmp [si+0x6],bx
L_a769: jnc short L_a778
L_a76b: dec bx
L_a76c: dec bx
L_a76d: or byte [bx],0x1
L_a770: cmp [si+0x8],bx
L_a773: jna short L_a778
L_a775: mov [si+0x8],bx
L_a778: pop si
L_a779: mov_load sp,bp
L_a77b: pop bp
L_a77c: ret

crt_nmalloc:
        push bp
L_a77e: mov_load bp,sp
L_a780: push si
L_a781: push di
L_a782: mov cx,[bp+0x4]
L_a785: cmp cx,0xffffffffffffffe8
L_a788: ja short L_a79c
L_a78a: mov bx,0x7acc
L_a78d: call crt_heap_find_free_block
L_a790: jnc short L_a7a1
L_a792: call crt_heap_grow
L_a795: jc short L_a79c
L_a797: call crt_heap_find_free_block
L_a79a: jnc short L_a7a1
L_a79c: xor_load ax,ax
L_a79e: cwd
L_a79f: jmp short L_a7a1
L_a7a1: pop di
L_a7a2: pop si
L_a7a3: pop bp
L_a7a4: ret
; bytes REA does not decode as code
L_a7a5: db 0x00

dos_get_current_drive:
        mov ah,0x19
L_a7a8: int byte 0x21
L_a7aa: mov ah,0x0
L_a7ac: inc ax
L_a7ad: ret

dos_set_current_drive:
        push bp
L_a7af: mov_load bp,sp
L_a7b1: mov dl,[bp+0x4]
L_a7b4: dec dx
L_a7b5: mov ah,0xe
L_a7b7: int byte 0x21
L_a7b9: mov ah,0x19
L_a7bb: int byte 0x21
L_a7bd: inc ax
L_a7be: cmp al,[bp+0x4]
L_a7c1: mov ax,0xffff
L_a7c4: jnz short L_a7c7
L_a7c6: inc ax
L_a7c7: pop bp
L_a7c8: ret
; bytes REA does not decode as code
L_a7c9: db 0x00

environment_realloc:
        jmp near crt_nrealloc
; bytes REA does not decode as code
L_a7cd: db 0x00

SECTION ra822 start=15798 vstart=0xa822
; bytes REA does not decode as code
L_a822: db 0x32,0xed,0xe3,0x06,0xd1,0xea,0xd1,0xd8,0xe2,0xfa,0xc3,0x00

crt_startup_alloc_or_abort:
        push bx
L_a82f: push es
L_a830: push cx
L_a831: mov cx,0x400
L_a834: xchg cx,[crt_amblksiz]
L_a838: push cx
L_a839: push ax
L_a83a: call crt_malloc
L_a83d: pop bx
L_a83e: pop word [crt_amblksiz]
L_a842: pop cx
L_a843: mov dx,ds
L_a845: or_load ax,ax
L_a847: jz short L_a84c
L_a849: pop es
L_a84a: pop bx
L_a84b: ret
L_a84c: mov_load ax,cx
L_a84e: jmp near crt_amsg_exit
; bytes REA does not decode as code
L_a851: db 0x00

crt_far_heap_link_segment:
        mov ax,[es:di+0x2]
L_a856: or_load ax,ax
L_a858: jnz short L_a863
L_a85a: mov word [es:di+0x2],ds
L_a85e: mov [es:di],bx
L_a861: jmp short L_a877
L_a863: push es
L_a864: les si,word [es:di+0x8]
L_a868: mov word [es:si+0xe],ds
L_a86c: mov [es:si+0xc],bx
L_a870: mov word [bx+0x12],es
L_a873: mov [bx+0x10],si
L_a876: pop es
L_a877: mov word [es:di+0xa],ds
L_a87b: mov [es:di+0x8],bx
L_a87f: mov word [es:di+0x6],ds
L_a883: mov [es:di+0x4],bx
L_a887: ret

crt_heap_init_segment:
        push es
L_a889: push di
L_a88a: mov_load di,ax
L_a88c: add_load di,bx
L_a88e: mov [bx+0x4],di
L_a891: dec di
L_a892: dec di
L_a893: sub ax,strict word 0x16
L_a896: lea si,[bx+0x14]
L_a899: mov word [di],0xfffe
L_a89d: mov [bx+0xa],di
L_a8a0: dec ax
L_a8a1: mov [si],ax
L_a8a3: mov word [bx],ds
L_a8a5: mov_load ax,si
L_a8a7: mov dx,ds
L_a8a9: mov es,dx
L_a8ab: lea di,[bx+0x6]
L_a8ae: cld
L_a8af: stosw
L_a8b0: stosw
L_a8b1: inc di
L_a8b2: inc di
L_a8b3: xor_load ax,ax
L_a8b5: stosw
L_a8b6: stosw
L_a8b7: stosw
L_a8b8: stosw
L_a8b9: pop di
L_a8ba: pop es
L_a8bb: ret

SECTION ra8d3 start=15952 vstart=0xa8d3
; bytes REA does not decode as code
L_a8d3: db 0x00

SECTION ra930 start=15953 vstart=0xa930

crt_nrealloc:
        push bp
L_a931: mov_load bp,sp
L_a933: push si
L_a934: push di
L_a935: mov si,[bp+0x4]
L_a938: mov cx,[bp+0x6]
L_a93b: or_load si,si
L_a93d: jz short L_a981
L_a93f: jcxz short L_a988
L_a941: push word [si-0x2]
L_a944: mov bx,0x7acc
L_a947: push cx
L_a948: call crt_heap_expand_block
L_a94b: pop cx
L_a94c: jc short L_a957
L_a94e: mov_load ax,si
L_a950: and byte [si-0x2],0xfe
L_a954: pop cx
L_a955: jmp short L_a98f
L_a957: push bx
L_a958: push cx
L_a959: call crt_nmalloc
L_a95c: pop cx
L_a95d: pop bx
L_a95e: pop cx
L_a95f: and cl,0xfe
L_a962: or_load ax,ax
L_a964: jz short L_a97a
L_a966: mov_load di,ax
L_a968: mov ax,ds
L_a96a: mov es,ax
L_a96c: cld
L_a96d: push di
L_a96e: push si
L_a96f: shr cx,1
L_a971: rep movsw
L_a973: call crt_heap_free_block
L_a976: pop cx
L_a977: pop ax
L_a978: jmp short L_a98f
L_a97a: call crt_heap_expand_block
L_a97d: xor_load ax,ax
L_a97f: jmp short L_a98f
L_a981: push cx
L_a982: call crt_nmalloc
L_a985: pop cx
L_a986: jmp short L_a98f
L_a988: push si
L_a989: call crt_heap_free_block
L_a98c: pop cx
L_a98d: xor_load ax,ax
L_a98f: pop di
L_a990: pop si
L_a991: pop bp
L_a992: ret
; bytes REA does not decode as code
L_a993: db 0x00

crt_heap_expand_block:
        push bp
L_a995: mov_load bp,sp
L_a997: sub sp,0x2
L_a99a: push si
L_a99b: push di
L_a99c: cld
L_a99d: mov word [bp-0x2],0x0
L_a9a2: inc cx
L_a9a3: jz short L_a9aa
L_a9a5: and cl,0xfe
L_a9a8: jmp short L_a9ab
L_a9aa: dec cx
L_a9ab: dec si
L_a9ac: dec si
L_a9ad: mov_load di,si
L_a9af: lodsw
L_a9b0: push ax
L_a9b1: and al,0xfe
L_a9b3: mov [di],ax
L_a9b5: mov_load dx,ax
L_a9b7: cmp_load dx,cx
L_a9b9: jnc short L_aa23
L_a9bb: add_load si,ax
L_a9bd: jc short L_aa19
L_a9bf: lodsw
L_a9c0: test al,0x1
L_a9c2: jz short L_a9cc
L_a9c4: add_load dx,ax
L_a9c6: inc dx
L_a9c7: mov [di],dx
L_a9c9: dec ax
L_a9ca: jmp short L_a9b7
L_a9cc: cmp ax,strict word 0xfffe
L_a9cf: jnz short L_aa12
L_a9d1: test byte [bx+0x2],0x1
L_a9d5: jz short L_aa12
L_a9d7: lea ax,[di+0x4]
L_a9da: add_load ax,cx
L_a9dc: jnc short L_a9e5
L_a9de: mov word [bp-0x2],0x1
L_a9e3: sub_load cx,ax
L_a9e5: inc word [di]
L_a9e7: cmp di,[bx+0x8]
L_a9ea: jnc short L_a9ef
L_a9ec: mov [bx+0x8],di
L_a9ef: push dx
L_a9f0: push si
L_a9f1: call crt_heap_grow
L_a9f4: pop si
L_a9f5: pop dx
L_a9f6: jnc short L_aa09
L_a9f8: mov word [bp-0x2],0x1
L_a9fd: cmp cx,0x10
L_aa00: jc short L_aa12
L_aa02: shr cx,1
L_aa04: adc cx,0x0
L_aa07: jmp short L_a9ef
L_aa09: dec word [di]
L_aa0b: lea si,[di+0x2]
L_aa0e: mov_load ax,dx
L_aa10: jmp short L_a9b7
L_aa12: mov ax,0x1
L_aa15: dec si
L_aa16: dec si
L_aa17: jmp short L_aa3c
L_aa19: pop dx
L_aa1a: stc
L_aa1b: jmp short L_aa56
L_aa1d: inc si
L_aa1e: inc si
L_aa1f: add_load si,cx
L_aa21: jmp short L_aa3c
L_aa23: mov ax,[bp-0x2]
L_aa26: mov_load si,di
L_aa28: jz short L_aa1d
L_aa2a: or_load ax,ax
L_aa2c: jnz short L_aa3c
L_aa2e: mov [di],cx
L_aa30: inc si
L_aa31: inc si
L_aa32: add_load si,cx
L_aa34: jc short L_aa19
L_aa36: sub_load dx,cx
L_aa38: dec dx
L_aa39: mov [si],dx
L_aa3b: dec dx
L_aa3c: pop cx
L_aa3d: xchg ax,cx
L_aa3e: and ax,strict word 0x1
L_aa41: and word [di],0xfffffffffffffffe
L_aa44: or [di],ax
L_aa46: mov dx,[bx+0x8]
L_aa49: cmp_load di,dx
L_aa4b: jnc short L_aa54
L_aa4d: cmp_load si,dx
L_aa4f: jna short L_aa54
L_aa51: mov [bx+0x8],di
L_aa54: neg cx
L_aa56: pop di
L_aa57: pop si
L_aa58: mov_load sp,bp
L_aa5a: pop bp
L_aa5b: ret

SECTION raea7 start=16253 vstart=0xaea7
; bytes REA does not decode as code
L_aea7: db 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0xb7,0x0f,0x00,0x00,0x00,0x00,0x00
        db 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0xf9,0xc3,0x00,0x00,0x00,0x00,0x00
        db 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00

overlay_dos_set_vector:
        mov ah,0x25
L_aed2: int byte 0x21
L_aed4: ret

overlay_dos_get_vector:
        mov ah,0x35
L_aed7: int byte 0x21
L_aed9: ret

overlay_swap_vector:
        call overlay_dos_get_vector
L_aedd: call overlay_dos_set_vector
L_aee0: ret
; bytes REA does not decode as code
L_aee1: db 0x33,0xd2,0xd1,0xe0,0xd1,0xd2,0xfe,0xc9,0x75,0xf8,0xc3,0xd1,0xea,0xd1,0xd8,0xfe
        db 0xc9,0x75,0xf8,0xc3

overlay_invalidate_overlapping:
        xor_load si,si
; not reproducible as 8086 code; REA reads aef7 as: mov cx,[es:si+0x6]
L_aef7: db 0x26,0x8b,0x8c,0x06,0x00
L_aefc: inc cx
L_aefd: jz short L_af2d
; not reproducible as 8086 code; REA reads aeff as: mov dx,[es:si+0xa]; REA reads af04 as: mov ax,[es:di+0xa]
L_aeff: db 0x26,0x8b,0x94,0x0a,0x00,0x26,0x8b,0x85,0x0a,0x00
L_af09: push ax
L_af0a: sub_load ax,dx
L_af0c: pop ax
L_af0d: jnc short overlay_invalidate_check_entry
L_af0f: mov_load ax,dx
; not reproducible as 8086 code; REA reads af11 as: mov dx,[es:di+0xc]
L_af11: db 0x26,0x8b,0x95,0x0c,0x00
L_af16: jmp short L_af1d
; not reproducible as 8086 code; REA reads af18 as: mov dx,[es:si+0xc]
L_af18: db 0x26,0x8b,0x94,0x0c,0x00
L_af1d: sub_load ax,dx
L_af1f: jnc short L_af28
; not reproducible as 8086 code; REA reads af21 as: and word [es:si+0x6],0x7fff
L_af21: db 0x26,0x81,0xa4,0x06,0x00,0xff,0x7f
L_af28: add si,0x10
L_af2b: jmp short overlay_invalidate_scan
L_af2d: ret
; bytes REA does not decode as code
L_af2e: db 0x00,0x00,0xcb,0x8b,0xec,0xc7,0x46,0x0e,0xff,0xff,0xb0,0x00,0xcf

overlay_close_file:
        push ds
L_af3c: push bx
L_af3d: mov bx,0xb4e
L_af40: mov ds,bx
L_af42: test word [0x8c],0xffff
L_af48: jz short L_af5c
L_af4a: push ax
L_af4b: mov bx,[0x2]
L_af4f: push dx
L_af50: mov ah,0x3e
L_af52: int byte 0x21
L_af54: pop dx
L_af55: pop ax
L_af56: mov word [0x8c],0x0
L_af5c: pop bx
L_af5d: pop ds
L_af5e: retf

overlay_open_file:
        mov bx,[0x8c]
L_af63: or_load al,al
L_af65: jnz short L_af6f
; not reproducible as 8086 code; REA reads af67 as: cmp bx,[es:di+0xe]
L_af67: db 0x26,0x3b,0x9d,0x0e,0x00
L_af6c: jnz short L_af6f
L_af6e: ret
L_af6f: call word 0xaec:word 0x7b
; not reproducible as 8086 code; REA reads af74 as: mov bx,[es:di+0xe]
L_af74: db 0x26,0x8b,0x9d,0x0e,0x00
L_af79: mov [0x8e],bx
L_af7d: push ax
L_af7e: mov si,[0x8e]
L_af82: mov di,0xa8
L_af85: es lodsb
L_af87: mov [di],al
L_af89: inc di
L_af8a: or_load al,al
L_af8c: jnz short L_af85
L_af8e: pop ax
L_af8f: push es
L_af90: push ds
L_af91: pop es
L_af92: call overlay_resolve_file_path
L_af95: pop es
L_af96: or_load al,al
L_af98: jz short L_af9c
L_af9a: stc
L_af9b: ret
L_af9c: mov al,[0x1]
L_af9f: xor_load si,si
L_afa1: push dx
L_afa2: mov ah,0x3d
L_afa4: mov dx,0xa8
L_afa7: int byte 0x21
L_afa9: pop dx
L_afaa: jc short L_afb0
L_afac: mov [0x2],ax
L_afaf: ret
L_afb0: mov al,0x1
L_afb2: or_load si,si
L_afb4: jz short L_afb8
L_afb6: inc al
L_afb8: jmp short L_af7d

overlay_seek:
; not reproducible as 8086 code; REA reads afba as: mov bx,[es:di+0x10]
L_afba: db 0x26,0x8b,0x9d,0x10,0x00
L_afbf: add_load bx,dx
; not reproducible as 8086 code; REA reads afc1 as: mov ax,[es:di+0x12]
L_afc1: db 0x26,0x8b,0x85,0x12,0x00
L_afc6: adc ax,strict word 0x0
L_afc9: mov cx,0x4
L_afcc: shl bx,1
L_afce: rcl ax,1
L_afd0: loop short L_afcc
L_afd2: mov_load cx,ax
L_afd4: mov_load dx,bx
L_afd6: mov bx,[0x2]
L_afda: mov al,0x0
L_afdc: push dx
L_afdd: mov ah,0x42
L_afdf: int byte 0x21
L_afe1: pop dx
L_afe2: ret

overlay_read_paragraphs:
        push ax
L_afe4: push dx
L_afe5: mov ax,0x10
L_afe8: mul cx
L_afea: mov cx,0xfff0
L_afed: div cx
L_afef: mov_load cx,dx
L_aff1: pop dx
L_aff2: pop bx
L_aff3: or_load ax,ax
L_aff5: jnz short L_b000
L_aff7: or_load cx,cx
L_aff9: jnz short L_affc
L_affb: ret
L_affc: push ax
L_affd: push ax
L_affe: jmp short L_b006
L_b000: dec ax
L_b001: push ax
L_b002: push cx
L_b003: mov cx,0xfff0
L_b006: push dx
L_b007: push bx
L_b008: mov ax,[0x2]
L_b00b: push cx
L_b00c: push ds
L_b00d: mov ds,bx
L_b00f: mov_load bx,ax
L_b011: xor_load si,si
L_b013: push dx
L_b014: mov ah,0x3f
L_b016: int byte 0x21
L_b018: pop dx
L_b019: pop ds
L_b01a: pop cx
L_b01b: jc short L_b025
L_b01d: or_load si,si
L_b01f: jnz short L_b025
L_b021: cmp_load ax,cx
L_b023: jz short L_b028
L_b025: stc
L_b026: jmp short L_b029
L_b028: clc
L_b029: pop bx
L_b02a: pop dx
L_b02b: pop cx
L_b02c: pop ax
L_b02d: jc short L_b035
L_b02f: add bx,0xfff
L_b033: jmp short L_aff3
L_b035: mov al,0x3
L_b037: or_load si,si
L_b039: jz short L_b03d
L_b03b: inc al
L_b03d: stc
L_b03e: ret
; bytes REA does not decode as code
L_b03f: db 0x43,0x6f,0x70,0x79,0x72,0x69,0x67,0x68,0x74,0x20,0x28,0x43,0x29,0x20,0x31,0x39
        db 0x38,0x34,0x2c,0x20,0x31,0x39,0x38,0x35,0x2c,0x20,0x31,0x39,0x38,0x36,0x20,0x62
        db 0x79,0x20,0x50,0x68,0x6f,0x65,0x6e,0x69,0x78,0x20,0x53,0x6f,0x66,0x74,0x77,0x61
        db 0x72,0x65,0x20,0x41,0x73,0x73,0x6f,0x63,0x69,0x61,0x74,0x65,0x73,0x20,0x4c,0x74
        db 0x64,0x2e

overlay_load_image:
        push ds
L_b082: mov al,0x24
L_b084: push cs
L_b085: pop ds
L_b086: mov dx,0x71
L_b089: call overlay_swap_vector
L_b08c: pop ds
L_b08d: push bx
L_b08e: push es
L_b08f: mov ax,0xb73
L_b092: mov es,ax
L_b094: mov al,0x0
L_b096: push di
L_b097: call overlay_open_file
L_b09a: pop di
L_b09b: jnc short L_b0a0
L_b09d: jmp short L_b0f5
; bytes REA does not decode as code
L_b09f: db 0x90
L_b0a0: push bx
; not reproducible as 8086 code; REA reads b0a1 as: mov bx,[es:di+0xe]
L_b0a1: db 0x26,0x8b,0x9d,0x0e,0x00
L_b0a6: mov [0x8c],bx
L_b0aa: pop bx
; not reproducible as 8086 code; REA reads b0ab as: mov dx,[es:di+0x8]
L_b0ab: db 0x26,0x8b,0x95,0x08,0x00
L_b0b0: add dx,0x3
L_b0b3: shr dx,1
L_b0b5: shr dx,1
L_b0b7: call overlay_seek
; not reproducible as 8086 code; REA reads b0ba as: mov cx,[es:di+0x14]; REA reads b0bf as: mov ax,[es:di+0xc]; REA reads b0c4 as: sub ax,[es:di+0xa]
L_b0ba: db 0x26,0x8b,0x8d,0x14,0x00,0x26,0x8b,0x85,0x0c,0x00,0x26,0x2b,0x85,0x0a,0x00
L_b0c9: cmp_load ax,cx
L_b0cb: jnc short overlay_load_read_and_relocate
L_b0cd: mov_load cx,ax
; not reproducible as 8086 code; REA reads b0cf as: mov ax,[es:di+0xa]
L_b0cf: db 0x26,0x8b,0x85,0x0a,0x00
L_b0d4: xor_load dx,dx
L_b0d6: call overlay_read_paragraphs
L_b0d9: jc short L_b096
L_b0db: xor_load dx,dx
L_b0dd: call overlay_seek
; not reproducible as 8086 code; REA reads b0e0 as: mov cx,[es:di+0x8]
L_b0e0: db 0x26,0x8b,0x8d,0x08,0x00
L_b0e5: xor_load bx,bx
L_b0e7: jcxz short L_b0f5
L_b0e9: mov dx,[es:0x0]
L_b0ee: push es
L_b0ef: call overlay_apply_relocations
L_b0f2: pop es
L_b0f3: jc short L_b096
L_b0f5: pushf
L_b0f6: pop cx
L_b0f7: pop ds
L_b0f8: pop dx
L_b0f9: mov al,0x24
L_b0fb: call overlay_dos_set_vector
L_b0fe: push cx
L_b0ff: popf
L_b100: mov ax,0xb4e
L_b103: mov ds,ax
L_b105: ret

overlay_apply_relocations:
        or_load bx,bx
L_b108: jnz short L_b12c
L_b10a: push cx
L_b10b: push dx
L_b10c: mov ax,ds
L_b10e: mov dx,0x4
L_b111: cmp cx,0x20
L_b114: jna short L_b119
L_b116: mov cx,0x20
L_b119: push cx
L_b11a: add cx,0x3
L_b11d: shr cx,1
L_b11f: shr cx,1
L_b121: call overlay_read_paragraphs
L_b124: pop bx
L_b125: pop dx
L_b126: pop cx
L_b127: jc short L_b151
L_b129: mov si,0x4
L_b12c: dec bx
L_b12d: mov bp,[si]
L_b12f: mov ax,[si+0x2]
L_b132: or_load bp,bp
L_b134: jnz short L_b13a
L_b136: or_load ax,ax
L_b138: jz short L_b14c
L_b13a: push es
L_b13b: push dx
L_b13c: push word [es:0x0]
L_b141: add_load ax,dx
L_b143: mov es,ax
L_b145: pop dx
L_b146: add [es:bp+0x0],dx
L_b14a: pop dx
L_b14b: pop es
L_b14c: add si,0x4
L_b14f: loop short overlay_apply_relocations
L_b151: ret

overlay_manager_jump:
        jmp word 0xaec:word 0x297

overlay_ensure_loaded:
        cld
L_b158: push bp
L_b159: push ds
L_b15a: push es
L_b15b: mov bx,0xb4e
L_b15e: mov ds,bx
L_b160: mov bx,0xb73
L_b163: mov es,bx
L_b165: mov [0x90],ah
L_b169: mov ax,0x10
L_b16c: dec cx
L_b16d: mul cx
L_b16f: mov_load di,ax
; not reproducible as 8086 code; REA reads b171 as: test word [es:di+0x6],0x8000
L_b171: db 0x26,0xf7,0x85,0x06,0x00,0x00,0x80
L_b178: jnz short overlay_mark_loaded
L_b17a: push cx
L_b17b: call overlay_invalidate_overlapping
L_b17e: pop cx
L_b17f: call overlay_load_image
L_b182: jc short L_b19a
L_b184: jmp short overlay_mark_loaded
; not reproducible as 8086 code; REA reads b186 as: or word [es:di+0x6],0x8000; REA reads b18d as: mov cx,[es:di+0x6]
L_b186: db 0x26,0x81,0x8d,0x06,0x00,0x00,0x80,0x26,0x8b,0x8d,0x06,0x00
L_b192: and cx,0x1fff
L_b196: jnz short L_b169
L_b198: jmp short L_b1a5
L_b19a: test byte [0x90],0xff
L_b19f: jnz short L_b1a4
L_b1a1: call overlay_fatal_exit
L_b1a4: stc
L_b1a5: call overlay_noop
L_b1a8: pop es
L_b1a9: pop ds
L_b1aa: pop bp
L_b1ab: retf

overlay_call_inline_number:
        pushf
L_b1ad: push ax
L_b1ae: push bx
L_b1af: push cx
L_b1b0: push dx
L_b1b1: push bp
L_b1b2: push si
L_b1b3: push di
L_b1b4: push ds
L_b1b5: push es
L_b1b6: mov_load bp,sp
L_b1b8: mov ax,0xb73
L_b1bb: mov es,ax
L_b1bd: mov ax,[bp+0x16]
L_b1c0: mov ds,ax
L_b1c2: mov si,[bp+0x14]
L_b1c5: add word [bp+0x14],0x2
L_b1c9: mov cx,[si]
L_b1cb: mov ax,0xb4e
L_b1ce: mov ds,ax
L_b1d0: mov ah,0x0
L_b1d2: call word 0xaec:word 0x292
L_b1d7: pop es
L_b1d8: pop ds
L_b1d9: pop di
L_b1da: pop si
L_b1db: pop bp
L_b1dc: pop dx
L_b1dd: pop cx
L_b1de: pop bx
L_b1df: pop ax
L_b1e0: popf
L_b1e1: retf

overlay_manager_start:
        cli
L_b1e3: mov di,es
L_b1e5: mov si,ss
L_b1e7: mov_load cx,sp
L_b1e9: mov dx,0xb73
L_b1ec: mov es,dx
L_b1ee: mov ss,word [es:0x4]
L_b1f3: mov sp,0x100
L_b1f6: sti
L_b1f7: mov es,di
L_b1f9: push si
L_b1fa: push cx
L_b1fb: push ax
L_b1fc: push ds
L_b1fd: push es
L_b1fe: mov word [cs:0x6e],es
L_b203: mov ax,0xb4e
L_b206: mov ds,ax
L_b208: call overlay_init_environment
L_b20b: mov ax,0xb73
L_b20e: mov es,ax
L_b210: mov ax,cs
L_b212: sub ax,[es:0x0]
L_b217: mov [es:0x0],ax
L_b21b: cmp byte [0x0],0xff
L_b220: jz short L_b22e
L_b222: push dx
L_b223: mov ah,0x9
L_b225: mov dx,0x18e
L_b228: int byte 0x21
L_b22a: pop dx
L_b22b: call overlay_fatal_exit
L_b22e: mov dx,0xb73
L_b231: mov es,dx
L_b233: xor_load di,di
L_b235: mov cx,0x1
; not reproducible as 8086 code; REA reads b238 as: mov ax,[es:di+0x6]
L_b238: db 0x26,0x8b,0x85,0x06,0x00
L_b23d: inc ax
L_b23e: jz short L_b25f
; not reproducible as 8086 code; REA reads b240 as: test word [es:di+0x6],0x4000
L_b240: db 0x26,0xf7,0x85,0x06,0x00,0x00,0x40
L_b247: jz short L_b259
L_b249: push di
L_b24a: push cx
L_b24b: mov ah,0x0
L_b24d: call word 0xaec:word 0x292
L_b252: pop cx
L_b253: pop di
L_b254: jnc short L_b259
L_b256: call overlay_fatal_exit
L_b259: inc cx
L_b25a: add di,0x10
L_b25d: jmp short overlay_preload_and_start
L_b25f: pop es
L_b260: pop ds
L_b261: pop ax
L_b262: pop cx
L_b263: pop bx
L_b264: cli
L_b265: mov_load sp,cx
L_b267: mov ss,bx
L_b269: sti
L_b26a: jmp word 0x0:word 0x815c
; bytes REA does not decode as code
L_b26f: db 0x00

overlay_prompt_path_prefix:
        mov ah,0x9
L_b272: mov dx,0x1d4
L_b275: int byte 0x21
L_b277: mov ah,0xa
L_b279: mov dx,0xf8
L_b27c: int byte 0x21
L_b27e: mov ah,0x9
L_b280: mov dx,0x245
L_b283: int byte 0x21
L_b285: mov al,[0xfa]
L_b288: cmp al,0x2e
L_b28a: jz short L_b2b4
L_b28c: mov bl,[0xf9]
L_b290: xor_load bh,bh
L_b292: mov byte [bx+0xfa],0x0
L_b297: xor_load si,si
L_b299: mov al,[si+0xfa]
L_b29d: test al,0xff
L_b29f: jz short L_b2b2
L_b2a1: cmp al,0x7b
L_b2a3: jnc short L_b2af
L_b2a5: cmp al,0x61
L_b2a7: jc short L_b2af
L_b2a9: and al,0xdf
L_b2ab: mov [si+0xfa],al
L_b2af: inc si
L_b2b0: jmp short L_b299
L_b2b2: clc
L_b2b3: ret
L_b2b4: stc
L_b2b5: ret

overlay_is_path_separator:
        cmp al,0x3a
L_b2b8: jz short L_b2c4
L_b2ba: cmp al,0x2f
L_b2bc: jz short L_b2c4
L_b2be: cmp al,0x5c
L_b2c0: jz short L_b2c4
L_b2c2: mov al,0x5c
L_b2c4: ret

overlay_prepend_path:
        mov ds,bp
L_b2c7: push si
L_b2c8: xor_load dx,dx
L_b2ca: lodsb
L_b2cb: inc dx
L_b2cc: or_load al,al
L_b2ce: jz short L_b2d8
L_b2d0: cmp al,0x20
L_b2d2: jz short L_b2d8
L_b2d4: cmp al,0x3b
L_b2d6: jnz short L_b2ca
L_b2d8: dec dx
L_b2d9: pop si
L_b2da: mov bx,es
L_b2dc: mov ds,bp
L_b2de: push si
L_b2df: add_load si,dx
L_b2e1: dec si
L_b2e2: lodsb
L_b2e3: mov ds,bx
L_b2e5: call overlay_is_path_separator
L_b2e8: mov ah,0x0
L_b2ea: jnz short L_b2ef
L_b2ec: inc ah
L_b2ee: dec dx
L_b2ef: mov si,0xa8
L_b2f2: push si
L_b2f3: add si,0x4f
L_b2f6: mov_load di,si
L_b2f8: inc dx
L_b2f9: sub_load si,dx
L_b2fb: mov cx,0x50
L_b2fe: sub_load cx,dx
L_b300: dec dx
L_b301: std
L_b302: rep movsb
L_b304: cld
L_b305: pop di
L_b306: pop si
L_b307: mov ds,bp
L_b309: mov_load cx,dx
L_b30b: rep movsb
L_b30d: mov ds,bx
L_b30f: mov [di],al
L_b311: mov_load al,ah
L_b313: mov ah,0x0
L_b315: add_load si,ax
L_b317: ret

overlay_next_path_entry:
        cmp byte [0x92],0x1
L_b31d: jna short L_b348
L_b31f: mov si,[0x97]
L_b323: or_load si,si
L_b325: jz short L_b348
L_b327: push ds
L_b328: mov ax,[0x93]
L_b32b: mov ds,ax
L_b32d: lodsb
L_b32e: cmp al,0x3b
L_b330: jz short L_b32d
L_b332: cmp al,0x20
L_b334: jz short L_b32d
L_b336: dec si
L_b337: test byte [si],0xff
L_b33a: mov bp,ds
L_b33c: pop ds
L_b33d: jz short L_b348
L_b33f: call overlay_prepend_path
L_b342: mov [0x97],si
L_b346: clc
L_b347: ret
L_b348: stc
L_b349: ret

overlay_use_program_directory:
        mov di,0xa8
L_b34d: mov cx,0xffff
L_b350: mov al,0x0
L_b352: repne scasb
L_b354: sub di,0x5
L_b357: mov si,0x9f
L_b35a: mov cx,0x4
L_b35d: repe cmpsb
L_b35f: jz short L_b372
L_b361: mov si,[0x99]
L_b365: mov dx,[0xa3]
L_b369: mov bp,[0x93]
L_b36d: mov ds,bp
L_b36f: jmp near L_b2da
L_b372: mov si,[0x99]
L_b376: push ds
L_b377: mov ds,word [0x93]
L_b37b: mov di,0xa8
L_b37e: mov cx,0x50
L_b381: rep movsb
L_b383: pop ds
L_b384: ret

overlay_report_open_error:
        push ax
L_b386: mov ah,0x9
L_b388: mov dx,0x1b8
L_b38b: int byte 0x21
L_b38d: pop ax
L_b38e: mov dx,0x221
L_b391: cmp al,0x3
L_b393: jc short L_b398
L_b395: mov dx,0x232
L_b398: mov ah,0x9
L_b39a: int byte 0x21
L_b39c: test byte [0xa7],0xff
L_b3a1: jz short L_b3b7
L_b3a3: mov si,0xfa
L_b3a6: call overlay_print_asciiz
L_b3a9: dec si
L_b3aa: mov al,[si]
L_b3ac: call overlay_is_path_separator
L_b3af: jz short L_b3b7
L_b3b1: mov dl,0x5c
L_b3b3: mov ah,0x2
L_b3b5: int byte 0x21
L_b3b7: mov si,0xa8

overlay_print_asciiz:
        mov dl,[si]
L_b3bc: or_load dl,dl
L_b3be: jz short L_b3c9
L_b3c0: push si
L_b3c1: mov ah,0x2
L_b3c3: int byte 0x21
L_b3c5: pop si
L_b3c6: inc si
L_b3c7: jmp short overlay_print_asciiz
L_b3c9: ret

overlay_resolve_file_path:
        cld
L_b3cb: or_load al,al
L_b3cd: jz short L_b3d3
L_b3cf: cmp al,0x5
L_b3d1: jnz short L_b3ec
L_b3d3: mov byte [0xa5],0x0
L_b3d8: mov byte [0xa6],0x0
L_b3dd: mov byte [0xa7],0x0
L_b3e2: mov bx,[0x95]
L_b3e6: mov [0x97],bx
L_b3ea: jmp short L_b431
L_b3ec: test byte [0xa5],0xff
L_b3f1: jnz short L_b415
L_b3f3: cmp byte [0x92],0x3
L_b3f8: jc short L_b40a
L_b3fa: test byte [0xa6],0xff
L_b3ff: jnz short L_b40a
L_b401: call overlay_use_program_directory
L_b404: inc byte [0xa6]
L_b408: jmp short L_b431
L_b40a: call overlay_next_path_entry
L_b40d: jnc short L_b431
L_b40f: inc byte [0xa5]
L_b413: jmp short L_b429
L_b415: test byte [0x90],0xff
L_b41a: jnz short L_b434
L_b41c: call overlay_report_open_error
L_b41f: mov byte [0xa7],0x1
L_b424: call overlay_prompt_path_prefix
L_b427: jc short L_b434
L_b429: mov bp,ds
L_b42b: mov si,0xfa
L_b42e: call overlay_prepend_path
L_b431: mov al,0x0
L_b433: ret
L_b434: mov al,0x1
L_b436: ret

overlay_skip_spaces:
        mov al,0x20
L_b439: repe scasb
L_b43b: dec di
L_b43c: ret

overlay_init_environment:
        mov ah,0x30
L_b43f: int byte 0x21
L_b441: mov [0x92],al
L_b444: cmp al,0x2
L_b446: jnc short L_b44b
L_b448: jmp near L_b4cb
L_b44b: mov byte [0x0],0xff
L_b450: cmp al,0x3
L_b452: jnc short L_b456
L_b454: jmp short L_b45a
L_b456: mov al,0x20
L_b458: jmp short L_b45c
L_b45a: xor_load al,al
L_b45c: mov [0x1],al
L_b45f: mov bx,[es:0x2c]
L_b464: mov [0x93],bx
L_b468: mov es,bx
L_b46a: xor_load di,di
L_b46c: cld
L_b46d: test byte [es:di],0xff
L_b471: jz short L_b497
L_b473: mov si,0x9b
L_b476: mov cx,0x4
L_b479: repe cmpsb
L_b47b: mov cx,0xffff
L_b47e: jz short L_b486
L_b480: mov al,0x0
L_b482: repne scasb
L_b484: jmp short L_b46d
L_b486: call overlay_skip_spaces
L_b489: cmp byte [es:di],0x3d
L_b48d: jnz short L_b480
L_b48f: inc di
L_b490: call overlay_skip_spaces
L_b493: mov [0x95],di
L_b497: cmp byte [0x92],0x2
L_b49c: jna short L_b4cb
L_b49e: xor_load di,di
L_b4a0: mov cx,0xffff
L_b4a3: mov al,0x0
L_b4a5: cmp [es:di],al
L_b4a8: jz short L_b4ae
L_b4aa: repne scasb
L_b4ac: jmp short L_b4a5
L_b4ae: add di,0x3
L_b4b1: mov [0x99],di
L_b4b5: xor_load dx,dx
L_b4b7: mov al,[es:di]
L_b4ba: inc di
L_b4bb: inc dx
L_b4bc: cmp al,0x0
L_b4be: jz short L_b4cb
L_b4c0: call overlay_is_path_separator
L_b4c3: jnz short L_b4b7
L_b4c5: mov [0xa3],dx
L_b4c9: jmp short L_b4b7
L_b4cb: ret

overlay_noop:
        ret

overlay_fatal_exit:
        call word 0xaec:word 0x7b
L_b4d2: mov al,0xff
L_b4d4: mov ah,0x4c
L_b4d6: int byte 0x21
L_b4d8: ret
; bytes REA does not decode as code
L_b4d9: db 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
        db 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
        db 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
        db 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
        db 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
        db 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
        db 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
        db 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
        db 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x90,0x00,0x00,0x00,0x02
        db 0x00,0xfc,0x08,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
        db 0x00,0x00,0x50,0x41,0x54,0x48,0x2e,0x45,0x58,0x45,0x00,0x00,0x00,0x00,0x00,0x00
        db 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
        db 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
        db 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
        db 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
        db 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x42
        db 0x00,0x41,0x3a,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
        db 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
        db 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
        db 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
        db 0x00,0x00,0x00,0x00,0x50,0x4c,0x49,0x4e,0x4b,0x38,0x36,0x20,0x4f,0x76,0x65,0x72
        db 0x6c,0x61,0x79,0x20,0x4c,0x6f,0x61,0x64,0x65,0x72,0x3a,0x20,0x73,0x74,0x61,0x63
        db 0x6b,0x20,0x75,0x6e,0x64,0x65,0x72,0x66,0x6c,0x6f,0x77,0x20,0x24,0x50,0x4c,0x49
        db 0x4e,0x4b,0x38,0x36,0x20,0x4f,0x76,0x65,0x72,0x6c,0x61,0x79,0x20,0x4c,0x6f,0x61
        db 0x64,0x65,0x72,0x3a,0x20,0x73,0x74,0x61,0x63,0x6b,0x20,0x6f,0x76,0x65,0x72,0x66
        db 0x6c,0x6f,0x77,0x20,0x24,0x50,0x4c,0x49,0x4e,0x4b,0x38,0x36,0x20,0x4f,0x76,0x65
        db 0x72,0x6c,0x61,0x79,0x20,0x4c,0x6f,0x61,0x64,0x65,0x72,0x3a,0x20,0x64,0x6f,0x73
        db 0x20,0x32,0x2e,0x30,0x20,0x72,0x65,0x71,0x75,0x69,0x72,0x65,0x64,0x20,0x24,0x0d
        db 0x0a,0x50,0x4c,0x49,0x4e,0x4b,0x38,0x36,0x20,0x4f,0x76,0x65,0x72,0x6c,0x61,0x79
        db 0x20,0x4c,0x6f,0x61,0x64,0x65,0x72,0x20,0x2d,0x20,0x24,0x2e,0x0d,0x0a,0x45,0x6e
        db 0x74,0x65,0x72,0x20,0x66,0x69,0x6c,0x65,0x20,0x6e,0x61,0x6d,0x65,0x20,0x70,0x72
        db 0x65,0x66,0x69,0x78,0x20,0x28,0x58,0x3a,0x20,0x6f,0x72,0x20,0x70,0x61,0x74,0x68
        db 0x20,0x6e,0x61,0x6d,0x65,0x2f,0x29,0x20,0x6f,0x72,0x20,0x27,0x2e,0x27,0x20,0x74
        db 0x6f,0x20,0x71,0x75,0x69,0x74,0x3d,0x3e,0x24,0x46,0x61,0x74,0x61,0x6c,0x20,0x65
        db 0x72,0x72,0x6f,0x72,0x20,0x2d,0x20,0x24,0x43,0x61,0x6e,0x27,0x74,0x20,0x66,0x69
        db 0x6e,0x64,0x20,0x66,0x69,0x6c,0x65,0x20,0x24,0x44,0x69,0x73,0x6b,0x20,0x49,0x2f
        db 0x4f,0x20,0x65,0x72,0x72,0x6f,0x72,0x20,0x69,0x6e,0x20,0x24,0x0d,0x0a,0x24,0x00
        db 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0xec,0x0a,0x00,0x00,0xe2,0x1e,0x00,0x00,0x00
        db 0x00,0x0d,0x0d,0x4d,0x0d,0x08,0x02,0x2e,0x0e,0x00,0x00,0x40,0x00,0x01,0x00,0x00
        db 0x00,0x4d,0x0d,0x94,0x0d,0x08,0x02,0x6e,0x0e,0x00,0x00,0x47,0x00,0x01,0x00,0x00
        db 0x00,0x4d,0x0d,0x45,0x0e,0x08,0x02,0xb5,0x0e,0x00,0x00,0xf8,0x00,0x01,0x00,0x00
        db 0x00,0x4d,0x0d,0x3b,0x0e,0x08,0x02,0xad,0x0f,0x00,0x00,0xee,0x00,0x04,0x00,0x00
        db 0x00,0x3b,0x0e,0xe0,0x0e,0x08,0x02,0x9b,0x10,0x00,0x00,0xa5,0x00,0x04,0x00,0x00
        db 0x00,0x3b,0x0e,0x39,0x0f,0x08,0x02,0x40,0x11,0x00,0x00,0xfe,0x00,0x04,0x00,0x00
        db 0x00,0x3b,0x0e,0xb0,0x0e,0x08,0x02,0x3e,0x12,0x00,0x00,0x75,0x00,0x04,0x00,0x00
        db 0x00,0x3b,0x0e,0x9b,0x0e,0x08,0x02,0xb3,0x12,0x00,0x00,0x60,0x00,0x00,0x00,0x00
        db 0x00,0x0d,0x0d,0x53,0x0e,0x08,0x02,0x13,0x13,0x00,0x00,0x46,0x01,0x09,0x00,0x00
        db 0x00,0x53,0x0e,0x0b,0x0f,0x08,0x02,0x59,0x14,0x00,0x00,0xb8,0x00,0x09,0x00,0x00
        db 0x00,0x53,0x0e,0x1a,0x0f,0x08,0x02,0x11,0x15,0x00,0x00,0xc7,0x00,0x00,0x00,0x00
        db 0x00,0x0d,0x0d,0xcd,0x0e,0x08,0x02,0xd8,0x15,0x00,0x00,0xc0,0x01,0x0c,0x00,0x00
        db 0x00,0xcd,0x0e,0xb7,0x0f,0x08,0x02,0x98,0x17,0x00,0x00,0xea,0x00,0x0c,0x00,0x00
        db 0x00,0xcd,0x0e,0x4e,0x0f,0x08,0x02,0x82,0x18,0x00,0x00,0x81,0x00,0x00,0x00,0x00
        db 0x00,0x0d,0x0d,0xb2,0x0e,0x08,0x02,0x03,0x19,0x00,0x00,0xa5,0x01,0x00,0x00,0x00
        db 0x00,0x0d,0x0d,0x66,0x0e,0x08,0x02,0xa8,0x1a,0x00,0x00,0x59,0x01,0x10,0x00,0x00
        db 0x00,0x66,0x0e,0x4c,0x0f,0x08,0x02,0x01,0x1c,0x00,0x00,0xe6,0x00,0x10,0x00,0x00
        db 0x00,0x66,0x0e,0x34,0x0f,0x08,0x02,0xe7,0x1c,0x00,0x00,0xce,0x00,0x10,0x00,0x00
        db 0x00,0x66,0x0e,0x25,0x0f,0x08,0x02,0xb5,0x1d,0x00,0x00,0xbf,0x00,0x10,0x00,0x00
        db 0x00,0x66,0x0e,0x2a,0x0f,0x08,0x02,0x74,0x1e,0x00,0x00,0xc4,0x00,0x00,0x00,0x00
        db 0x00,0x0d,0x0d,0x0e,0x0f,0x08,0x02,0x38,0x1f,0x00,0x00,0x01,0x02,0x15,0x00,0x00
        db 0x00,0x0e,0x0f,0x10,0x0f,0x08,0x02,0x39,0x21,0x00,0x00,0x02,0x00,0x16,0x00,0x00
        db 0x00,0x10,0x0f,0x55,0x0f,0x08,0x02,0x3b,0x21,0x00,0x00,0x45,0x00,0x16,0x00,0x00
        db 0x00,0x10,0x0f,0x53,0x0f,0x08,0x02,0x80,0x21,0x00,0x00,0x43,0x00,0x15,0x00,0x00
        db 0x00,0x0e,0x0f,0x51,0x0f,0x08,0x02,0xc3,0x21,0x00,0x00,0x43,0x00,0x15,0x00,0x00
        db 0x00,0x0e,0x0f,0x53,0x0f,0x08,0x02,0x06,0x22,0x00,0x00,0x45,0x00,0x15,0x00,0x00
        db 0x00,0x0e,0x0f,0x3d,0x0f,0x08,0x02,0x4b,0x22,0x00,0x00,0x2f,0x00,0x00,0x00,0x00
        db 0x00,0x0d,0x0d,0x32,0x0e,0x08,0x02,0x7a,0x22,0x00,0x00,0x25,0x01,0x1c,0x00,0x00
        db 0x00,0x32,0x0e,0x04,0x0f,0x08,0x02,0x9f,0x23,0x00,0x00,0xd2,0x00,0x1c,0x00,0x00
        db 0x00,0x32,0x0e,0xcb,0x0e,0x08,0x02,0x71,0x24,0x00,0x00,0x99,0x00,0x00,0x00,0x00
        db 0x00,0x0d,0x0d,0x97,0x0d,0x08,0x02,0x0a,0x25,0x00,0x00,0x8a,0x00,0x00,0x60,0x03
        db 0x00,0xb7,0x0f,0xe2,0x1e,0x08,0x02,0x94,0x25,0x00,0x00,0xab,0x0e,0xff,0xff,0x50
        db 0x43,0x50,0x4c,0x55,0x53,0x2e,0x45,0x58,0x45,0x00

startup_allocate_far_workspace:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_b948: db 0x08,0x00,0xea,0xc9,0xe7,0x00,0x00

startup_display_init:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_b954: db 0x03,0x00,0xea,0xa6,0xd7,0x00,0x00

startup_open_port_and_tables:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_b960: db 0x03,0x00,0xea,0x02,0xd9,0x00,0x00

startup_terminal_setup:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_b96c: db 0x03,0x00,0xea,0xbe,0xd9,0x00,0x00

ansi_escape_entry:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_b978: db 0x0e,0x00
L_b97a: overlay_trampoline 0xecd2,14

ovl_ibm3101_escape_dispatch:
L_b986: overlay_trampoline 0xeeb0,14
L_b992: overlay_trampoline 0xf02e,14

ovl_adm_escape_dispatch:
L_b99e: overlay_trampoline 0xf12c,14

ovl_h19_escape_dispatch:
L_b9aa: overlay_trampoline 0xf1a4,14

ovl_adds_escape_dispatch:
L_b9b6: overlay_trampoline 0xf276,14

ovl_dg_rs_sequence_dispatch:
L_b9c2: overlay_trampoline 0xf3b6,14
; bytes REA does not decode as code
L_b9ce: db 0xea,0x4c,0xf4,0x00,0x00

keyboard_hotkey_overlay_entry:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_b9d8: db 0x1f,0x00
L_b9da: overlay_trampoline 0xd0d0,20
L_b9e6: overlay_trampoline 0xefde,12
; bytes REA does not decode as code
L_b9f2: db 0xea,0xd0,0xd0,0x00,0x00

terminal_insert_character_cell:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_b9fc: db 0x0c,0x00,0xea,0x70,0xd2,0x00,0x00

terminal_delete_character_cell:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_ba08: db 0x0c,0x00
L_ba0a: overlay_trampoline 0xd440,31
L_ba16: overlay_trampoline 0xd662,3

ovl_ui_elapsed_time_window:
L_ba22: overlay_trampoline 0xdb04,3
L_ba2e: overlay_trampoline 0xdb99,12
L_ba3a: overlay_trampoline 0xd8b6,3
; bytes REA does not decode as code
L_ba46: db 0xea,0x34,0xdc,0x00,0x00

terminal_formfeed_profile_6_7:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_ba50: db 0x0c,0x00
L_ba52: overlay_trampoline 0xda12,3

ovl_ui_show_info_screen:
L_ba5e: overlay_trampoline 0xdcd5,3

ovl_setup_launch_child:
L_ba6a: overlay_trampoline 0xd4d0,3

ovl_terminal_screen_pause:
L_ba76: overlay_trampoline 0xdd7e,3
; bytes REA does not decode as code
L_ba82: db 0xea,0xc8,0xdd,0x00,0x00

SECTION rba93 start=19293 vstart=0xba93

screen_viewport_leave_notice:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_ba98: db 0x0c,0x00
L_ba9a: overlay_trampoline 0xdc9e,3
L_baa6: overlay_trampoline 0xdf44,15
; bytes REA does not decode as code
L_bab2: db 0xea,0x4e,0xd3,0x00,0x00

screen_viewport_enter_notice:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_babc: db 0x0c,0x00
L_babe: overlay_trampoline 0xdce0,15
; bytes REA does not decode as code
L_baca: db 0xea,0x28,0xe8,0x00,0x00

aspect_recorder_note_received:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_bad4: db 0x0c,0x00,0xea,0x28,0xdb,0x00,0x00

aspect_recorder_capture_key:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_bae0: db 0x0c,0x00,0xea,0x5e,0xdb,0x00,0x00

keymap_select_key_file:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_baec: db 0x03,0x00
L_baee: overlay_trampoline 0xe18a,16
L_bafa: overlay_trampoline 0xe1b4,4
; bytes REA does not decode as code
L_bb06: db 0xea,0xd0,0xd4,0x00,0x00

transfer_protocol_menu:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_bb10: db 0x10,0x00

ovl_transfer_protocol_menu_ov16:
L_bb12: overlay_trampoline 0xe359,16
; bytes REA does not decode as code
L_bb1e: db 0xea,0x7a,0xe5,0x00,0x00

capture_log_toggle:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_bb28: db 0x10,0x00,0xea,0xa4,0xe5,0x00,0x00

SECTION rbb3b start=19449 vstart=0xbb3b
; bytes REA does not decode as code
L_bb3b: db 0x9a,0xec,0x02,0xec,0x0a,0x0d,0x00
L_bb42: overlay_trampoline 0xecd2,15
; bytes REA does not decode as code
L_bb4e: db 0xea,0x30,0xd8,0x00,0x00

render_font_output:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_bb58: db 0x0d,0x00,0xea,0x12,0xf4,0x00,0x00

phone_log_record_call:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_bb64: db 0x04,0x00,0xea,0xa9,0xe2,0x00,0x00

SECTION rbb77 start=19497 vstart=0xbb77
; bytes REA does not decode as code
L_bb77: db 0x9a,0xec,0x02,0xec,0x0a,0x0d,0x00,0xea,0x5a,0xf8,0x00,0x00

zm_transfer_start:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_bb88: db 0x1c,0x00

ovl_printer_dedicated_controller_2:
L_bb8a: overlay_trampoline 0xd0d0,13

ovl_terminal_escape_noop:
L_bb96: overlay_trampoline 0xecd0,14
L_bba2: overlay_trampoline 0xecd0,20
; bytes REA does not decode as code
L_bbae: db 0xea,0x44,0xe9,0x00,0x00

transfer_xmodem_family:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_bbb8: db 0x15,0x00,0xea,0xd0,0xd0,0x00,0x00

external_tool_parameters:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_bbc4: db 0x03,0x00,0xea,0x80,0xde,0x00,0x00

transfer_modem7_receive:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_bbd0: db 0x15,0x00,0xea,0x78,0xe8,0x00,0x00

transfer_telink_send:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_bbdc: db 0x15,0x00,0xea,0x48,0xec,0x00,0x00

transfer_batch_send:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_bbe8: db 0x15,0x00,0xea,0x94,0xd3,0x00,0x00

transfer_ymodem_batch_receive:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_bbf4: db 0x15,0x00
L_bbf6: overlay_trampoline 0xd55c,16
L_bc02: overlay_trampoline 0xda1c,19
L_bc0e: overlay_trampoline 0xea1c,17

ovl_aspect_op_shift_right:
L_bc1a: overlay_trampoline 0xece7,17
L_bc26: overlay_trampoline 0xe713,16
L_bc32: overlay_trampoline 0xd349,18
L_bc3e: overlay_trampoline 0xe8ef,16
L_bc4a: overlay_trampoline 0xd3f2,18
L_bc56: overlay_trampoline 0xe7a4,19
L_bc62: overlay_trampoline 0xea24,16

ovl_aspect_builtin_mono:
L_bc6e: overlay_trampoline 0xda24,17

ovl_aspect_cmd_cwhen:
L_bc7a: overlay_trampoline 0xe8c9,17
L_bc86: overlay_trampoline 0xe862,19
L_bc92: overlay_trampoline 0xea2c,16
L_bc9e: overlay_trampoline 0xda28,17

ovl_aspect_cmd_keyget:
L_bcaa: overlay_trampoline 0xe7bf,17
L_bcb6: overlay_trampoline 0xe79a,19
L_bcc2: overlay_trampoline 0xe67e,16
L_bcce: overlay_trampoline 0xda32,18
L_bcda: overlay_trampoline 0xe689,18
L_bce6: overlay_trampoline 0xe8f7,19
L_bcf2: overlay_trampoline 0xea41,16

ovl_aspect_builtin_d_baud:
L_bcfe: overlay_trampoline 0xda59,16

ovl_aspect_ops_decrement:
L_bd0a: overlay_trampoline 0xd774,17

ovl_aspect_cmd_kflush:
L_bd16: overlay_trampoline 0xe7d2,17
L_bd22: overlay_trampoline 0xef42,18

ovl_aspect_cmd_kload:
L_bd2e: overlay_trampoline 0xe7cf,18
L_bd3a: overlay_trampoline 0xe69a,17
L_bd46: overlay_trampoline 0xef9c,19
L_bd52: overlay_trampoline 0xe68a,16
L_bd5e: overlay_trampoline 0xda6a,16

ovl_aspect_builtin_h_baud:
L_bd6a: overlay_trampoline 0xda72,19
L_bd76: overlay_trampoline 0xea49,16

ovl_aspect_ops_greater_equal:
L_bd82: overlay_trampoline 0xd6b9,17
L_bd8e: overlay_trampoline 0xef1d,19
L_bd9a: overlay_trampoline 0xea51,12
L_bda6: overlay_trampoline 0xd668,17
L_bdb2: overlay_trampoline 0xe7e5,16

ovl_aspect_builtin_d_ldate:
L_bdbe: overlay_trampoline 0xdaa2,18
L_bdca: overlay_trampoline 0xe6a6,17
L_bdd6: overlay_trampoline 0xe876,18
L_bde2: overlay_trampoline 0xe6b9,17
L_bdee: overlay_trampoline 0xefca,18
L_bdfa: overlay_trampoline 0xe7ea,19
L_be06: overlay_trampoline 0xea75,16
L_be12: overlay_trampoline 0xdaa6,12
L_be1e: overlay_trampoline 0xd73c,19
L_be2a: overlay_trampoline 0xea8c,16
L_be36: overlay_trampoline 0xdaaa,12
L_be42: overlay_trampoline 0xd844,17

ovl_aspect_op_divide:
L_be4e: overlay_trampoline 0xec2a,17
L_be5a: overlay_trampoline 0xefd7,19
L_be66: overlay_trampoline 0xee5f,18
L_be72: overlay_trampoline 0xe988,16
L_be7e: overlay_trampoline 0xdaae,12
L_be8a: overlay_trampoline 0xd85e,19
L_be96: overlay_trampoline 0xee67,16

ovl_aspect_ops_greater:
L_bea2: overlay_trampoline 0xd6f8,19
L_beae: overlay_trampoline 0xe696,17
L_beba: overlay_trampoline 0xefe3,16

ovl_aspect_builtin_d_note:
L_bec6: overlay_trampoline 0xdab2,18
L_bed2: overlay_trampoline 0xf1fc,19
L_bede: overlay_trampoline 0xee6f,17
L_beea: overlay_trampoline 0xeff8,17
L_bef6: overlay_trampoline 0xeb0e,19

ovl_aspect_set_mousex:
L_bf02: overlay_trampoline 0xea5d,19
L_bf0e: overlay_trampoline 0xee7b,17
L_bf1a: overlay_trampoline 0xf297,16

ovl_aspect_builtin_d_phone:
L_bf26: overlay_trampoline 0xdab6,18

ovl_aspect_cmd_box:
L_bf32: overlay_trampoline 0xe6d1,17
L_bf3e: overlay_trampoline 0xf00d,19

ovl_aspect_set_mousey:
L_bf4a: overlay_trampoline 0xea65,19

ovl_aspect_set_host_message:
L_bf56: overlay_trampoline 0xee83,19
L_bf62: overlay_trampoline 0xea6d,16

ovl_aspect_builtin_d_pword:
L_bf6e: overlay_trampoline 0xdaba,17

ovl_aspect_cmd_dscroll:
L_bf7a: overlay_trampoline 0xe71b,17
L_bf86: overlay_trampoline 0xf02f,3
L_bf92: overlay_trampoline 0xd5f8,19
L_bf9e: overlay_trampoline 0xee8f,17
L_bfaa: overlay_trampoline 0xf07f,18
L_bfb6: overlay_trampoline 0xe863,16

ovl_aspect_builtin_d_script:
L_bfc2: overlay_trampoline 0xdabe,19
L_bfce: overlay_trampoline 0xea94,16

ovl_aspect_builtin_date:
L_bfda: overlay_trampoline 0xdac2,17
L_bfe6: overlay_trampoline 0xed0b,19
L_bff2: overlay_trampoline 0xeaad,17
L_bffe: overlay_trampoline 0xee4a,19

ovl_aspect_set_host_shellboot:
L_c00a: overlay_trampoline 0xeeb4,19

ovl_aspect_set_port:
L_c016: overlay_trampoline 0xeac4,19
L_c022: overlay_trampoline 0xeeac,17
L_c02e: overlay_trampoline 0xf08b,18
L_c03a: overlay_trampoline 0xe6f1,17
L_c046: overlay_trampoline 0xee6c,16
L_c052: overlay_trampoline 0xdac5,18
L_c05e: overlay_trampoline 0xe700,19

ovl_aspect_set_protect:
L_c06a: overlay_trampoline 0xeb38,19
L_c076: overlay_trampoline 0xeebc,17
L_c082: overlay_trampoline 0xee8b,16
L_c08e: overlay_trampoline 0xdac9,17

ovl_aspect_cmd_suspend:
L_c09a: overlay_trampoline 0xe882,17
L_c0a6: overlay_trampoline 0xeebf,19
L_c0b2: overlay_trampoline 0xeb40,16
L_c0be: overlay_trampoline 0xd372,18
L_c0ca: overlay_trampoline 0xeafa,16
L_c0d6: overlay_trampoline 0xdadb,19

ovl_aspect_set_host_uldir:
L_c0e2: overlay_trampoline 0xeed6,19
L_c0ee: overlay_trampoline 0xeb6a,16

ovl_aspect_ops_equal:
L_c0fa: overlay_trampoline 0xd5fe,16
L_c106: overlay_trampoline 0xdadf,19

ovl_aspect_set_modem_autoansoff:
L_c112: overlay_trampoline 0xef1c,19
L_c11e: overlay_trampoline 0xeb76,18

ovl_aspect_cmd_termreset:
L_c12a: overlay_trampoline 0xe900,18

ovl_aspect_cmd_metakey:
L_c136: overlay_trampoline 0xe873,18
L_c142: overlay_trampoline 0xe709,16
L_c14e: overlay_trampoline 0xdae3,19
L_c15a: overlay_trampoline 0xef28,17
L_c166: overlay_trampoline 0xe736,19
L_c172: overlay_trampoline 0xeb7e,16
L_c17e: overlay_trampoline 0xdae7,17
L_c18a: overlay_trampoline 0xf287,16

ovl_aspect_builtin_h_elapsed:
L_c196: overlay_trampoline 0xdaeb,19
L_c1a2: overlay_trampoline 0xeba4,18
L_c1ae: overlay_trampoline 0xe8a0,18
L_c1ba: overlay_trampoline 0xeb0a,16
L_c1c6: overlay_trampoline 0xd3f9,19
; bytes REA does not decode as code
L_c1d2: db 0xea,0x34,0xef,0x00,0x00

aspect_dispatch_initialize:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_c1dc: db 0x02,0x00
L_c1de: overlay_trampoline 0xd6ea,16

ovl_aspect_builtin_h_name:
L_c1ea: overlay_trampoline 0xdaef,16
L_c1f6: overlay_trampoline 0xd401,18
L_c202: overlay_trampoline 0xeb14,19

ovl_aspect_set_remotecmd:
L_c20e: overlay_trampoline 0xebac,19
; bytes REA does not decode as code
L_c21a: db 0xea,0x3c,0xef,0x00,0x00

aspect_dispatch_open:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_c224: db 0x02,0x00
L_c226: overlay_trampoline 0xd770,16

ovl_aspect_builtin_h_offline:
L_c232: overlay_trampoline 0xdaf3,19
L_c23e: overlay_trampoline 0xe660,19
L_c24a: overlay_trampoline 0xef56,17
L_c256: overlay_trampoline 0xec32,19
L_c262: overlay_trampoline 0xebb4,18
; bytes REA does not decode as code
L_c26e: db 0xea,0x09,0xe9,0x00,0x00

aspect_dispatch_finish:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_c278: db 0x02,0x00
L_c27a: overlay_trampoline 0xd804,18
L_c286: overlay_trampoline 0xeb2c,19

ovl_aspect_set_modem_dialcmnd:
L_c292: overlay_trampoline 0xef5e,19
L_c29e: overlay_trampoline 0xebbc,16

ovl_aspect_builtin_h_online:
L_c2aa: overlay_trampoline 0xdaf7,18
L_c2b6: overlay_trampoline 0xeb3d,19
L_c2c2: overlay_trampoline 0xef6a,16

ovl_aspect_builtin_null:
L_c2ce: overlay_trampoline 0xdafb,17
L_c2da: overlay_trampoline 0xec3a,19
; bytes REA does not decode as code
L_c2e6: db 0xea,0xee,0xeb,0x00,0x00

aspect_dispatch_cleanup:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_c2f0: db 0x02,0x00
L_c2f2: overlay_trampoline 0xd88e,18
L_c2fe: overlay_trampoline 0xeb52,19

ovl_aspect_set_modem_dropdtr:
L_c30a: overlay_trampoline 0xef76,19
L_c316: overlay_trampoline 0xebf6,17
L_c322: overlay_trampoline 0xec70,16

ovl_aspect_builtin_time0:
L_c32e: overlay_trampoline 0xdaff,16

ovl_aspect_parameter_load_numeric:
L_c33a: overlay_trampoline 0xd20d,19

ovl_aspect_set_modem_hangup:
L_c346: overlay_trampoline 0xef7e,19
L_c352: overlay_trampoline 0xec02,16
L_c35e: overlay_trampoline 0xd1f2,16

ovl_aspect_ops_not_equal:
L_c36a: overlay_trampoline 0xd737,16
L_c376: overlay_trampoline 0xdb07,2
L_c382: overlay_trampoline 0xd8b5,19
L_c38e: overlay_trampoline 0xe7ce,18

ovl_aspect_set_modem_sendcr:
L_c39a: overlay_trampoline 0xefb0,19

ovl_aspect_set_softflow:
L_c3a6: overlay_trampoline 0xec1a,19
L_c3b2: overlay_trampoline 0xef8a,16

ovl_aspect_ops_logical_not:
L_c3be: overlay_trampoline 0xd5c7,16

ovl_aspect_parameter_load_string:
L_c3ca: overlay_trampoline 0xd263,18
L_c3d6: overlay_trampoline 0xefe8,19

ovl_aspect_set_modem_maxdial:
L_c3e2: overlay_trampoline 0xef96,19

ovl_aspect_set_alarm:
L_c3ee: overlay_trampoline 0xe7d6,19
L_c3fa: overlay_trampoline 0xec2f,18
L_c406: overlay_trampoline 0xe92a,17
L_c412: overlay_trampoline 0xe80a,19

ovl_aspect_set_modem_sendcr_2:
L_c41e: overlay_trampoline 0xefb0,19
L_c42a: overlay_trampoline 0xe7de,17

ovl_aspect_cmd_floor:
L_c436: overlay_trampoline 0xeb6f,17
L_c442: overlay_trampoline 0xeca1,19
L_c44e: overlay_trampoline 0xec56,18

ovl_aspect_cmd_vidrest:
L_c45a: overlay_trampoline 0xea5d,18
L_c466: overlay_trampoline 0xebce,19

ovl_aspect_set_statline:
L_c472: overlay_trampoline 0xec37,19
L_c47e: overlay_trampoline 0xe672,16

ovl_aspect_ops_logical_or:
L_c48a: overlay_trampoline 0xd5d9,19
L_c496: overlay_trampoline 0xefc7,18

ovl_aspect_cmd_vidsave:
L_c4a2: overlay_trampoline 0xea8e,18
L_c4ae: overlay_trampoline 0xec25,19

ovl_aspect_set_ascii_blankex:
L_c4ba: overlay_trampoline 0xefe1,19
L_c4c6: overlay_trampoline 0xe7e6,18
L_c4d2: overlay_trampoline 0xe8ac,19
L_c4de: overlay_trampoline 0xec77,18
L_c4ea: overlay_trampoline 0xec3b,19

ovl_aspect_set_termbold:
L_c4f6: overlay_trampoline 0xec7f,19

ovl_aspect_set_atime:
L_c502: overlay_trampoline 0xe7ee,19
L_c50e: overlay_trampoline 0xefe9,18
L_c51a: overlay_trampoline 0xec51,19

ovl_aspect_set_termdim:
L_c526: overlay_trampoline 0xec95,19

ovl_aspect_set_backspace:
L_c532: overlay_trampoline 0xe808,19
L_c53e: overlay_trampoline 0xf003,17
L_c54a: overlay_trampoline 0xe8fc,18
L_c556: overlay_trampoline 0xec99,19

ovl_aspect_set_baud:
L_c562: overlay_trampoline 0xe81f,19

ovl_aspect_set_termnorm:
L_c56e: overlay_trampoline 0xecab,19
L_c57a: overlay_trampoline 0xf00b,18
L_c586: overlay_trampoline 0xe8be,19

ovl_aspect_set_termrev:
L_c592: overlay_trampoline 0xecc7,19
L_c59e: overlay_trampoline 0xe895,17

ovl_aspect_op_xor:
L_c5aa: overlay_trampoline 0xed3d,17
L_c5b6: overlay_trampoline 0xe746,19
L_c5c2: overlay_trampoline 0xf013,16

ovl_aspect_parameter_push_numeric:
L_c5ce: overlay_trampoline 0xd1b8,18
L_c5da: overlay_trampoline 0xec80,16

ovl_aspect_builtin_col:
L_c5e6: overlay_trampoline 0xd9a7,19

ovl_aspect_set_ascii_echo:
L_c5f2: overlay_trampoline 0xf030,19
L_c5fe: overlay_trampoline 0xe8a7,19
L_c60a: overlay_trampoline 0xecdd,16

ovl_aspect_parameter_push_string:
L_c616: overlay_trampoline 0xd1ea,19
L_c622: overlay_trampoline 0xf038,17
L_c62e: overlay_trampoline 0xe823,19

ovl_aspect_set_callog:
L_c63a: overlay_trampoline 0xe8bd,19
L_c646: overlay_trampoline 0xecf3,17
L_c652: overlay_trampoline 0xeae1,16
L_c65e: overlay_trampoline 0xd9ab,3
L_c66a: overlay_trampoline 0xe42b,18
L_c676: overlay_trampoline 0xea3c,19

ovl_aspect_set_cdinxfer:
L_c682: overlay_trampoline 0xe8c5,19
L_c68e: overlay_trampoline 0xf052,18
L_c69a: overlay_trampoline 0xecce,19
L_c6a6: overlay_trampoline 0xed45,16

ovl_aspect_builtin_d_duplex:
L_c6b2: overlay_trampoline 0xd9b0,18
L_c6be: overlay_trampoline 0xea4d,16

ovl_aspect_ops_less_equal:
L_c6ca: overlay_trampoline 0xd63b,19
L_c6d6: overlay_trampoline 0xe8cd,16

ovl_aspect_builtin_d_entry:
L_c6e2: overlay_trampoline 0xd9b5,19

ovl_aspect_set_ascii_tabex:
L_c6ee: overlay_trampoline 0xf068,19
L_c6fa: overlay_trampoline 0xed76,16

ovl_aspect_builtin_d_mode:
L_c706: overlay_trampoline 0xd9b9,19
L_c712: overlay_trampoline 0xe8e4,17
L_c71e: overlay_trampoline 0xf280,19

ovl_aspect_set_ulinefont:
L_c72a: overlay_trampoline 0xed90,19
L_c736: overlay_trampoline 0xf070,17

ovl_aspect_op_add:
L_c742: overlay_trampoline 0xebb1,17
L_c74e: overlay_trampoline 0xe75c,19

ovl_aspect_set_cr:
L_c75a: overlay_trampoline 0xe8fa,19
L_c766: overlay_trampoline 0xedad,16

ovl_aspect_builtin_d_parity:
L_c772: overlay_trampoline 0xd9be,19
L_c77e: overlay_trampoline 0xf078,18
L_c78a: overlay_trampoline 0xe660,16

ovl_aspect_builtin_d_port:
L_c796: overlay_trampoline 0xd9c3,19
L_c7a2: overlay_trampoline 0xe91c,18
L_c7ae: overlay_trampoline 0xe721,19

ovl_aspect_set_ulxproto2:
L_c7ba: overlay_trampoline 0xedb9,19
L_c7c6: overlay_trampoline 0xf080,18
L_c7d2: overlay_trampoline 0xe8ce,17
L_c7de: overlay_trampoline 0xe76b,17
L_c7ea: overlay_trampoline 0xebe2,16

ovl_aspect_builtin_d_proto:
L_c7f6: overlay_trampoline 0xd9c8,19

ovl_aspect_set_ulxproto3:
L_c802: overlay_trampoline 0xedc5,19

ovl_aspect_set_decimal:
L_c80e: overlay_trampoline 0xe93d,19
L_c81a: overlay_trampoline 0xf088,18

ovl_aspect_set_translate:
L_c826: overlay_trampoline 0xed45,19
L_c832: overlay_trampoline 0xf0a7,16

ovl_aspect_builtin_d_stopbit:
L_c83e: overlay_trampoline 0xd9d5,19
L_c84a: overlay_trampoline 0xedd1,16
L_c856: overlay_trampoline 0xd317,16

ovl_aspect_ops_logical_and:
L_c862: overlay_trampoline 0xd5a2,19
L_c86e: overlay_trampoline 0xe953,19
L_c87a: overlay_trampoline 0xf0c5,17
L_c886: overlay_trampoline 0xf28f,16

ovl_aspect_builtin_d_term:
L_c892: overlay_trampoline 0xd9da,19
L_c89e: overlay_trampoline 0xede7,16
L_c8aa: overlay_trampoline 0xd339,18
L_c8b6: overlay_trampoline 0xed85,19

ovl_aspect_set_kermit_eolchar:
L_c8c2: overlay_trampoline 0xf0e4,19

ovl_aspect_set_dldir:
L_c8ce: overlay_trampoline 0xe95b,19
L_c8da: overlay_trampoline 0xee23,18
L_c8e6: overlay_trampoline 0xecf1,16

ovl_aspect_builtin_d_total:
L_c8f2: overlay_trampoline 0xd9df,17
L_c8fe: overlay_trampoline 0xea1d,18
L_c90a: overlay_trampoline 0xecfa,16

ovl_aspect_builtin_h_level:
L_c916: overlay_trampoline 0xd9e3,19
L_c922: overlay_trampoline 0xee2b,17
L_c92e: overlay_trampoline 0xe844,19

ovl_aspect_set_dlxproto1:
L_c93a: overlay_trampoline 0xe967,19
L_c946: overlay_trampoline 0xf0fb,17
L_c952: overlay_trampoline 0xea4b,18
L_c95e: overlay_trampoline 0xed8c,16

ovl_aspect_builtin_row:
L_c96a: overlay_trampoline 0xd9e8,19
L_c976: overlay_trampoline 0xee37,19

ovl_aspect_set_dlxproto2:
L_c982: overlay_trampoline 0xe973,19
L_c98e: overlay_trampoline 0xf103,17
L_c99a: overlay_trampoline 0xea5f,18

ovl_aspect_cmd_getvattr:
L_c9a6: overlay_trampoline 0xea23,18
L_c9b2: overlay_trampoline 0xe8e3,17
L_c9be: overlay_trampoline 0xe660,19
L_c9ca: overlay_trampoline 0xee3f,19

ovl_aspect_set_dlxproto3:
L_c9d6: overlay_trampoline 0xe97f,19
L_c9e2: overlay_trampoline 0xf120,16

ovl_aspect_builtin_scrncols:
L_c9ee: overlay_trampoline 0xd9ec,18
L_c9fa: overlay_trampoline 0xea30,19

ovl_aspect_set_dropdtr:
L_ca06: overlay_trampoline 0xe98b,19

ovl_aspect_set_wrap:
L_ca12: overlay_trampoline 0xee47,19
L_ca1e: overlay_trampoline 0xf13e,17
L_ca2a: overlay_trampoline 0xe6d1,16

ovl_aspect_builtin_scrnrows:
L_ca36: overlay_trampoline 0xd9f0,17
L_ca42: overlay_trampoline 0xeeff,19
L_ca4e: overlay_trampoline 0xf155,18
L_ca5a: overlay_trampoline 0xe67b,16

ovl_aspect_ops_less:
L_ca66: overlay_trampoline 0xd67a,18
L_ca72: overlay_trampoline 0xf203,16

ovl_aspect_builtin_termbold:
L_ca7e: overlay_trampoline 0xd9f4,19

ovl_aspect_set_writeprot:
L_ca8a: overlay_trampoline 0xee4f,19
L_ca96: overlay_trampoline 0xe993,19

ovl_aspect_set_kermit_startchar:
L_caa2: overlay_trampoline 0xf16b,19
L_caae: overlay_trampoline 0xee57,16
L_caba: overlay_trampoline 0xd27d,16

ovl_aspect_builtin_termdim:
L_cac6: overlay_trampoline 0xd9f8,18
L_cad2: overlay_trampoline 0xe759,19

ovl_aspect_set_editor:
L_cade: overlay_trampoline 0xe99b,19
L_caea: overlay_trampoline 0xf181,16
L_caf6: overlay_trampoline 0xd282,19
L_cb02: overlay_trampoline 0xe9a7,16

ovl_aspect_builtin_termnorm:
L_cb0e: overlay_trampoline 0xd9fc,16
L_cb1a: overlay_trampoline 0xd307,19
L_cb26: overlay_trampoline 0xe6af,18
L_cb32: overlay_trampoline 0xe764,19
L_cb3e: overlay_trampoline 0xf191,16

ovl_aspect_builtin_termrev:
L_cb4a: overlay_trampoline 0xda00,17
L_cb56: overlay_trampoline 0xe847,18
L_cb62: overlay_trampoline 0xe950,16
L_cb6e: overlay_trampoline 0xd310,18
L_cb7a: overlay_trampoline 0xe76e,19
L_cb86: overlay_trampoline 0xe9be,16

ovl_aspect_builtin_termuline:
L_cb92: overlay_trampoline 0xda04,18
L_cb9e: overlay_trampoline 0xe962,16
L_cbaa: overlay_trampoline 0xd39f,19

ovl_aspect_set_exitcdhigh:
L_cbb6: overlay_trampoline 0xe9c6,19

ovl_aspect_set_zmodem_sendcrash:
L_cbc2: overlay_trampoline 0xf199,19

ovl_aspect_set_zmodem_errdetect:
L_cbce: overlay_trampoline 0xf189,19
L_cbda: overlay_trampoline 0xe9ce,16
L_cbe6: overlay_trampoline 0xda08,16

ovl_aspect_ops_increment:
L_cbf2: overlay_trampoline 0xd7aa,18
L_cbfe: overlay_trampoline 0xe975,17
L_cc0a: overlay_trampoline 0xeb67,19
L_cc16: overlay_trampoline 0xf1a1,18
L_cc22: overlay_trampoline 0xe681,18
L_cc2e: overlay_trampoline 0xed69,19
L_cc3a: overlay_trampoline 0xe9e3,16

ovl_aspect_builtin_connected:
L_cc46: overlay_trampoline 0xda36,16

ovl_aspect_ops_assign:
L_cc52: overlay_trampoline 0xd7e0,18
L_cc5e: overlay_trampoline 0xed94,17
L_cc6a: overlay_trampoline 0xe700,16
L_cc76: overlay_trampoline 0xda0c,19

ovl_aspect_set_extproto2:
L_cc82: overlay_trampoline 0xe9ea,19
L_cc8e: overlay_trampoline 0xf1a9,16

ovl_aspect_ops_assign_chained:
L_cc9a: overlay_trampoline 0xd7e7,18
L_cca6: overlay_trampoline 0xed9c,16
L_ccb2: overlay_trampoline 0xda10,18
L_ccbe: overlay_trampoline 0xe784,19

ovl_aspect_set_extproto3:
L_ccca: overlay_trampoline 0xe9f2,19
L_ccd6: overlay_trampoline 0xe9fa,18
L_cce2: overlay_trampoline 0xe791,18
L_ccee: overlay_trampoline 0xe9cd,16

ovl_aspect_builtin_found:
L_ccfa: overlay_trampoline 0xda14,19
L_cd06: overlay_trampoline 0xea14,17
L_cd12: overlay_trampoline 0xecc3,16

ovl_aspect_builtin_fromddir:
L_cd1e: overlay_trampoline 0xda18,17
L_cd2a: overlay_trampoline 0xeaf4,17
L_cd36: overlay_trampoline 0xec04,4
; bytes REA does not decode as code
L_cd42: db 0xea,0xb6,0xdd,0x00,0x00

ac_call_flush:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_cd4c: db 0x10,0x00
L_cd4e: overlay_trampoline 0xe0a4,8
; bytes REA does not decode as code
L_cd5a: db 0xea,0x3f,0xe7,0x00,0x00

aspect_string_option_flag:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_cd64: db 0x10,0x00,0xea,0xe4,0xe0,0x00,0x00

transfer_ascii_receive:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_cd70: db 0x14,0x00,0xea,0xd9,0xea,0x00,0x00

transfer_ascii_send:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_cd7c: db 0x14,0x00,0xea,0xb9,0xec,0x00,0x00

aspect_serial_read_timeout:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_cd88: db 0x11,0x00,0xea,0xf5,0xe9,0x00,0x00

aspect_flow_call:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_cd94: db 0x10,0x00,0xea,0xd6,0xd2,0x00,0x00

aspect_flow_push_frame:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_cda0: db 0x10,0x00
L_cda2: overlay_trampoline 0xd2f9,3
; bytes REA does not decode as code
L_cdae: db 0xea,0x0c,0xd6,0x00,0x00

ac_call_engine:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_cdb8: db 0x04,0x00
L_cdba: overlay_trampoline 0xe182,16

ovl_aspect_operand_read_integer:
L_cdc6: overlay_trampoline 0xdc48,16
; bytes REA does not decode as code
L_cdd2: db 0xea,0x68,0xdd,0x00,0x00

aspect_console_read_pause:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_cddc: db 0x10,0x00,0xea,0x9c,0xdd,0x00,0x00

aspect_string_length_operand:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_cde8: db 0x10,0x00
L_cdea: overlay_trampoline 0xde11,4
L_cdf6: overlay_trampoline 0xdcdb,16
L_ce02: overlay_trampoline 0xde3a,15
; bytes REA does not decode as code
L_ce0e: db 0xea,0xbd,0xd8,0x00,0x00

aspect_expr_integer_address:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_ce18: db 0x10,0x00,0xea,0x4d,0xde,0x00,0x00

aspect_string_read:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_ce24: db 0x10,0x00,0xea,0x04,0xdf,0x00,0x00

ac_call_read_second:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_ce30: db 0x10,0x00
L_ce32: overlay_trampoline 0xdf0b,11
; bytes REA does not decode as code
L_ce3e: db 0xea,0x57,0xe6,0x00,0x00

host_announce_send:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_ce48: db 0x0a,0x00
L_ce4a: overlay_trampoline 0xebaa,11
; bytes REA does not decode as code
L_ce56: db 0xea,0xd0,0xe6,0x00,0x00

host_report_send_result:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_ce60: db 0x0a,0x00

ovl_host_download_done:
L_ce62: overlay_trampoline 0xec12,10

ovl_host_cmd_shell:
L_ce6e: overlay_trampoline 0xe7ad,10

ovl_host_mode_enter:
L_ce7a: overlay_trampoline 0xe627,10
L_ce86: overlay_trampoline 0xe6c9,9

ovl_host_command_loop:
L_ce92: overlay_trampoline 0xd4fb,10
L_ce9e: overlay_trampoline 0xe76d,9

ovl_host_logon:
L_ceaa: overlay_trampoline 0xe1bf,10

ovl_host_cmd_abort_host:
L_ceb6: overlay_trampoline 0xe897,10

ovl_host_cmd_none:
L_cec2: overlay_trampoline 0xe8ea,10

ovl_host_cmd_files:
L_cece: overlay_trampoline 0xe8eb,10

ovl_host_cmd_goodbye:
L_ceda: overlay_trampoline 0xea45,10

ovl_host_cmd_help:
L_cee6: overlay_trampoline 0xea6f,10

ovl_host_cmd_page_sysop:
L_cef2: overlay_trampoline 0xea91,10
; bytes REA does not decode as code
L_cefe: db 0xea,0x19,0xeb,0x00,0x00

host_print_prefixed_message:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_cf08: db 0x09,0x00

ovl_host_prompt_choice:
L_cf0a: overlay_trampoline 0xd5ce,9

ovl_host_status_tag:
L_cf16: overlay_trampoline 0xd7c0,9
; bytes REA does not decode as code
L_cf22: db 0xea,0xb1,0xd8,0x00,0x00

host_announce_receive:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_cf2c: db 0x0a,0x00,0xea,0x45,0xec,0x00,0x00

host_output_string:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_cf38: db 0x09,0x00,0xea,0x6c,0xdc,0x00,0x00

host_report_receive_result:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_cf44: db 0x0a,0x00,0xea,0xed,0xec,0x00,0x00

host_format_session_time:
        call word 0xaec:word 0x2ec
; bytes REA does not decode as code
L_cf50: db 0x09,0x00
L_cf52: overlay_trampoline 0xd4cc,5

ovl_dial_manual_number:
L_cf5e: overlay_trampoline 0xe3b0,5

ovl_dial_queue_from_marked:
L_cf6a: overlay_trampoline 0xe48e,5

ovl_dial_queue_single_entry:
L_cf76: overlay_trampoline 0xe4c8,5
L_cf82: overlay_trampoline 0xe4ea,8
L_cf8e: overlay_trampoline 0xe92a,6

ovl_directory_edit_record:
L_cf9a: overlay_trampoline 0xe3b0,6
L_cfa6: overlay_trampoline 0xf323,7

ovl_directory_erase_entries:
L_cfb2: overlay_trampoline 0xe3b0,7

ovl_directory_edit_dialing_codes:
L_cfbe: overlay_trampoline 0xe49d,7

ovl_directory_write_listing:
L_cfca: overlay_trampoline 0xe74f,7
L_cfd6: overlay_trampoline 0xe9ed,8

ovl_dial_manual_number_2:
L_cfe2: overlay_trampoline 0xe3b0,5

ovl_dial_parse_selection_list:
L_cfee: overlay_trampoline 0xe423,5
L_cffa: overlay_trampoline 0xe556,10
L_d006: overlay_trampoline 0xf05e,11
L_d012: overlay_trampoline 0xe6f2,10
L_d01e: overlay_trampoline 0xe855,11

ovl_host_msg_read_all:
L_d02a: overlay_trampoline 0xe729,11

ovl_host_msg_read_mine:
L_d036: overlay_trampoline 0xe732,11

ovl_host_msg_search:
L_d042: overlay_trampoline 0xe748,11

ovl_host_msg_read_by_number:
L_d04e: overlay_trampoline 0xe7ac,11
L_d05a: overlay_trampoline 0xe7f7,13
L_d066: overlay_trampoline 0xf47c,24
L_d072: overlay_trampoline 0xf100,27

ovl_imodem_receive_file:
L_d07e: overlay_trampoline 0xf0e0,27
L_d08a: overlay_trampoline 0xf2b1,25

ovl_sealink_receive_batch:
L_d096: overlay_trampoline 0xf0e0,26

ovl_transfer_drain_until_quiet:
L_d0a2: overlay_trampoline 0xf0e0,23
L_d0ae: overlay_trampoline 0xf100,29

ovl_zr_entry:
L_d0ba: overlay_trampoline 0xe320,30
; bytes REA does not decode as code
L_d0c6: db 0xea,0x20,0xe3,0x00,0x00,0x00,0x00,0x00,0x00,0x00
