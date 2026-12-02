; Recovered PCPlus 2.01 overlay 3: ranges no named module covers yet.
; Not original source: an exact, editable re-expression of original PCPlus 2.01
; bytes (SHA-256 6401ccfddaf3aa5fe923ddeb5a76423b9216880dff6be2891e38ffcce8716904). Each SECTION holds one range at its original address;
; the flat output is the ranges concatenated. Calls between sections use labels;
; ext_XXXX are unnamed services outside every range.
BITS 16
CPU 8086
%define uart_apply_line_settings 0x033e
%define uart_select_port_registers 0x0366
%define csi_reset_terminal 0x20a4
%define program_service_2eaa 0x2eaa
%define ui_status_message 0x3226
%define program_shutdown 0x335c
%define help_resolve 0x353d
%define translation_table_save 0x35a6
%define translation_table_load 0x35d7
%define translation_table_identity 0x3608
%define directory_accounting_date_original 0x36d4
%define sound_beep 0x376d
%define pcplus_flow_bell 0x3778
%define elapsed_update 0x37a5
%define modem_send_init 0x3a25
%define aspect_console_print_line 0x3abd
%define metadata_basename 0x3ea4
%define elapsed_timer_start 0x3f61
%define ui_window_save 0x3fc7
%define ui_window_restore 0x4015
%define ui_window_draw 0x4056
%define ui_window_clear_draw 0x406f
%define terminal_reset_underline_default 0x40c9
%define terminal_reset_underline_configured 0x40df
%define setup_apply_display_options 0x40f6
%define ui_error_message 0x427f
%define program_notice_tone 0x4288
%define meta_keys_program_service 0x433d
%define keyboard_service_46ba 0x46ba
%define keymap_restore_screen 0x4870
%define aspect_clock_time_format 0x498b
%define meta_editor_inverse 0x4a04
%define dos_query_current_drive 0x5cce
%define dos_get_current_dir 0x5cd5
%define keyboard_read 0x64fe
%define keyboard_poll 0x6530
%define dos_critical_error_install 0x6556
%define uart_detect_fifo 0x6b0a
%define ui_cursor_pop 0x6b42
%define ui_cursor_push 0x6b5a
%define ui_tick_delay 0x6b98
%define display_snapshot 0x6bbe
%define ui_write_string 0x6bf0
%define text_write_bios 0x6c4a
%define video_detect_adapter 0x6cd8
%define cursor_shape_show 0x6dca
%define cursor_shape_hide 0x6e5a
%define screen_cursor_pack 0x6e66
%define erase_scroll_up 0x6edc
%define terminal_reset_clear_video 0x6f60
%define display_baseline 0x6f76
%define program_service_7508 0x7508
%define aspect_path_change_directory 0x75ae
%define ui_printf 0x75e8
%define pcplus_screen_save 0x765c
%define pcplus_screen_restore 0x7682
%define program_get_ds 0x76b0
%define program_service_76ea 0x76ea
%define sound_tone 0x7722
%define ui_draw_label_table 0x780e
%define dial_read_key 0x7878
%define dial_edit_number 0x7880
%define keyboard_set_typematic 0x78a2
%define dos_disk_free_bytes 0x78ba
%define dos_alloc_far 0x78d2
%define path_drive_number 0x78f8
%define keyboard_detect_enhanced 0x7916
%define sound_calibrate_sweep_delay 0x793a
%define timer_calibrate_delay 0x7956
%define crt_strcpy 0x8268
%define crt_sprintf 0x82b6
%define crt_fclose 0x8318
%define crt_strrchr 0x83c6
%define crt_fopen 0x841a
%define crt_fread 0x845a
%define crt_fwrite 0x86ac
%define meta_keys_decimal32 0x89fa
%define crt_exit 0x8ad2
%define crt_intdos 0x8ba2
%define crt_strcat 0x8bea
%define crt_strlen 0x8d18
%define crt_strupr 0x9128
%define crt_strcmp 0x9476
%define crt_getcwd 0x94ba
%define crt_filelength 0x9580
%define environment_put_native 0x9600
%define uart_carrier_detect 0xaa5c
%define uart_transmit_byte 0xab0b
%define uart_clear_receive_buffer 0xabca
%define uart_install_interrupt 0xad65
%define uart_enable_interrupts 0xadeb
%define uart_save_state 0xae32
%define file_picker_choose 0xd0d0
%define file_viewer_prompt_parameters 0xde80
%define meta_keys_read_file 0xe1cc
%define meta_keys_write_file 0xe20b
%define meta_keys_set_defaults 0xe24a
%define meta_keys_edit_row 0xe294
%define config_port_index 0x1b84 ; DS global
%define terminal_id 0x1d18 ; DS global
%define config_wide_terminal 0x1d2e ; DS global
%define terminal_attr_normal 0x1d32 ; DS global
%define terminal_attr_bold 0x1d34 ; DS global
%define terminal_attr_dim 0x1d36 ; DS global
%define terminal_attr_reverse 0x1d38 ; DS global
%define terminal_attr_underline 0x1d3a ; DS global
%define status_line_hidden 0x1d46 ; DS global
%define config_redisplay_bytes 0x1d4a ; DS global
%define translation_mode 0x1d64 ; DS global
%define editor_command 0x1f22 ; DS global
%define attribute_current 0x1f70 ; DS global
%define transfer_window 0x1f76 ; DS global
%define mouse_scale_x 0x2068 ; DS global
%define mouse_scale_y 0x206a ; DS global
%define translation_file_name 0x324e ; DS global
%define status_line_mode_configured 0x3252 ; DS global
%define cursor_shape_flags 0x333e ; DS global
%define aspect_arena 0x3738 ; DS global
%define help_context 0x397a ; DS global
%define history_ring_start 0x4eba ; DS global
%define history_ring_head 0x4ebe ; DS global
%define history_cursor 0x4ec2 ; DS global
%define history_ring_end 0x4ec6 ; DS global
%define history_ring_wrapped 0x4ec8 ; DS global
%define terminal_history_size 0x4eca ; DS global
%define prm_path 0x5ec0 ; DS global
%define video_has_ega 0x7a6e ; DS global
%define video_has_vga 0x7a70 ; DS global
%define screen_columns_2 0x7a72 ; DS global
%define screen_rows 0x7a74 ; DS global
%define video_mono 0x7a86 ; DS global
%define translation_receive_mask 0x8e22 ; DS global
%define translation_file_stream 0x8fec ; DS global
%define status_line_mode 0xcee6 ; DS global
%define menu_command_key 0xcffa ; DS global
%define uart_configured_port 0xd10a ; DS global
%define startup_script_pending 0xd10c ; DS global
%define uart_irq_vector 0xd11e ; DS global
%include "encodings.inc"
%include "lift.inc"

SECTION rd4d0 start=0 vstart=0xd4d0

setup_launch_child:
        push bp
L_d4d1: mov_load bp,sp
L_d4d3: sub sp,0x60
L_d4d6: push di
L_d4d7: push si
L_d4d8: mov si,[0x1d60]
L_d4dc: mov di,[terminal_attr_normal]
L_d4e0: mov ax,[terminal_id]
L_d4e3: mov [bp-0x2],ax
L_d4e6: mov ax,[translation_mode]
L_d4e9: mov [bp-0x4],ax
L_d4ec: mov ax,[status_line_hidden]
L_d4ef: mov [bp-0x6],ax
L_d4f2: mov ax,[0x1d48]
L_d4f5: mov [bp-0x8],ax
L_d4f8: call program_get_ds
L_d4fb: mov [bp-0x12],ax
L_d4fe: mov word [bp-0x14],0x1b84
L_d503: mov ax,0xa
L_d506: push ax
L_d507: lea ax,[bp-0x24]
L_d50a: push ax
L_d50b: push word [bp-0x12]
L_d50e: push word [bp-0x14]
L_d511: call meta_keys_decimal32
L_d514: add sp,0x8
L_d517: mov ax,0x5ec0
L_d51a: push ax
L_d51b: lea ax,[bp-0x60]
L_d51e: push ax
L_d51f: call crt_strcpy
L_d522: pop bx
L_d523: pop bx
L_d524: mov ax,0x5eaa
L_d527: push ax
L_d528: lea ax,[bp-0x60]
L_d52b: push ax
L_d52c: call crt_strcat
L_d52f: pop bx
L_d530: pop bx
L_d531: lea ax,[bp-0x24]
L_d534: push ax
L_d535: lea ax,[bp-0x60]
L_d538: push ax
L_d539: call crt_strcat
L_d53c: pop bx
L_d53d: pop bx
L_d53e: call display_snapshot
L_d541: mov [bp-0x10],ax
L_d544: mov [bp-0xe],dx
L_d547: sub_load ax,ax
L_d549: push ax
L_d54a: push ax
L_d54b: push ax
L_d54c: lea ax,[bp-0x60]
L_d54f: push ax
L_d550: mov ax,0x5eb3
L_d553: push ax
L_d554: call help_resolve
L_d557: pop bx
L_d558: push ax
L_d559: call meta_keys_program_service
L_d55c: add sp,0xa
L_d55f: push word [bp-0xe]
L_d562: push word [bp-0x10]
L_d565: call keymap_restore_screen
L_d568: call setup_apply_display_options
L_d56b: mov ax,[bp-0x4]
L_d56e: cmp [translation_mode],ax
L_d572: jz short L_d577
L_d574: call translation_apply_mode
L_d577: mov ax,[bp-0x6]
L_d57a: cmp [status_line_hidden],ax
L_d57e: jz short L_d58f
L_d580: cmp word [status_line_hidden],0x1
L_d585: sbb_load ax,ax
L_d587: neg ax
L_d589: mov [status_line_hidden],ax
L_d58c: call keyboard_service_46ba
L_d58f: mov ax,[bp-0x2]
L_d592: cmp [terminal_id],ax
L_d596: jnz short L_d5a7
L_d598: mov ax,[config_wide_terminal]
L_d59b: cmp [0x3254],ax
L_d59f: jnz short L_d5a7
L_d5a1: cmp di,[terminal_attr_normal]
L_d5a5: jz short L_d5af
L_d5a7: mov ax,0x1
L_d5aa: push ax
L_d5ab: call csi_reset_terminal
L_d5ae: pop bx
L_d5af: cmp si,[0x1d60]
L_d5b3: jz short L_d5c7
L_d5b5: cmp word [0x1d60],0x0
L_d5ba: jz short L_d5c0
L_d5bc: sub_load ax,ax
L_d5be: jmp short L_d5c3
L_d5c0: mov ax,0xffff
L_d5c3: push ax
L_d5c4: call keyboard_set_typematic
L_d5c7: cmp word [0x1d2c],0x0
L_d5cc: jz short L_d5d3
L_d5ce: call terminal_reset_underline_configured
L_d5d1: jmp short L_d5d6
L_d5d3: call terminal_reset_underline_default
L_d5d6: mov ax,[bp-0x8]
L_d5d9: cmp [0x1d48],ax
L_d5dd: jz short L_d5f2
L_d5df: cmp word [0x1d48],0x0
L_d5e4: jz short L_d5ed
L_d5e6: and byte [cursor_shape_flags],0xfe
L_d5eb: jmp short L_d5f2
L_d5ed: or byte [cursor_shape_flags],0x1
L_d5f2: pop si
L_d5f3: pop di
L_d5f4: mov_load sp,bp
L_d5f6: pop bp
L_d5f7: ret

setup_prm_load_or_create:
        call setup_prm_locate
L_d5fb: or_load ax,ax
L_d5fd: jnz short L_d603
L_d5ff: call setup_prm_create
L_d602: ret
L_d603: mov ax,0x5ec0
L_d606: push ax
L_d607: call setup_prm_load
L_d60a: pop bx
L_d60b: ret

setup_prm_create:
        push si
L_d60d: mov ax,0x5f06
L_d610: push ax
L_d611: mov ax,0x5ec0
L_d614: push ax
L_d615: call crt_fopen
L_d618: pop bx
L_d619: pop bx
L_d61a: mov_load si,ax
L_d61c: or_load si,si
L_d61e: jnz short L_d62d
L_d620: push word [0x6f3e]
L_d624: mov ax,0x1
L_d627: push ax
L_d628: call program_shutdown
L_d62b: pop bx
L_d62c: pop bx
L_d62d: push si
L_d62e: mov ax,0x1
L_d631: push ax
L_d632: mov ax,0x4f0
L_d635: push ax
L_d636: mov ax,0x1b84
L_d639: push ax
L_d63a: call crt_fwrite
L_d63d: add sp,0x8
L_d640: push si
L_d641: call crt_fclose
L_d644: pop bx
L_d645: pop si
L_d646: ret

setup_prm_locate:
        push bp
L_d648: mov_load bp,sp
L_d64a: sub sp,0x76
L_d64d: push di
L_d64e: push si
L_d64f: mov ax,0x5f09
L_d652: push ax
L_d653: mov ax,0x5f0b
L_d656: push ax
L_d657: call crt_fopen
L_d65a: pop bx
L_d65b: pop bx
L_d65c: mov_load di,ax
L_d65e: or_load di,di
L_d660: jz short L_d69e
L_d662: mov ax,0x40
L_d665: push ax
L_d666: mov ax,0x5ec0
L_d669: push ax
L_d66a: call crt_getcwd
L_d66d: pop bx
L_d66e: pop bx
L_d66f: mov ax,0x5ec0
L_d672: push ax
L_d673: call crt_strlen
L_d676: pop bx
L_d677: mov_load si,ax
L_d679: cmp byte [si+0x5ebf],0x5c
L_d67e: jz short L_d68d
L_d680: mov ax,0x5f16
L_d683: push ax
L_d684: mov ax,0x5ec0
L_d687: push ax
L_d688: call crt_strcat
L_d68b: pop bx
L_d68c: pop bx
L_d68d: mov ax,0x5f18
L_d690: push ax
L_d691: mov ax,0x5ec0
L_d694: push ax
L_d695: call crt_strcat
L_d698: pop bx
L_d699: pop bx
L_d69a: push di
L_d69b: jmp near L_d723
L_d69e: mov ax,0x5f23
L_d6a1: push ax
L_d6a2: call help_resolve
L_d6a5: pop bx
L_d6a6: push ax
L_d6a7: mov ax,0x5ec0
L_d6aa: push ax
L_d6ab: call crt_strcpy
L_d6ae: pop bx
L_d6af: pop bx
L_d6b0: mov ax,0x5f2e
L_d6b3: push ax
L_d6b4: mov ax,0x5ec0
L_d6b7: push ax
L_d6b8: call crt_fopen
L_d6bb: pop bx
L_d6bc: pop bx
L_d6bd: mov_load si,ax
L_d6bf: or_load si,si
L_d6c1: jz short L_d72c
L_d6c3: mov al,[si+0x7]
L_d6c6: sub_load ah,ah
L_d6c8: push ax
L_d6c9: call crt_filelength
L_d6cc: pop bx
L_d6cd: cmp ax,0x4f0
L_d6d0: jnz short L_d6d6
L_d6d2: or_load dx,dx
L_d6d4: jz short L_d6dd
L_d6d6: push si
L_d6d7: call crt_fclose
L_d6da: pop bx
L_d6db: jmp short L_d72c
L_d6dd: cmp byte [prm_path+1],0x3a
L_d6e2: jz short L_d722
L_d6e4: mov byte [bp-0xd],0x19
L_d6e8: lea ax,[bp-0x1c]
L_d6eb: push ax
L_d6ec: lea cx,[bp-0xe]
L_d6ef: push cx
L_d6f0: call crt_intdos
L_d6f3: pop bx
L_d6f4: pop bx
L_d6f5: mov al,[bp-0x1c]
L_d6f8: mov [bp-0x76],al
L_d6fb: add al,0x41
L_d6fd: mov [bp-0x76],al
L_d700: mov byte [bp-0x75],0x3a
L_d704: mov byte [bp-0x74],0x0
L_d708: mov ax,0x5ec0
L_d70b: push ax
L_d70c: lea cx,[bp-0x76]
L_d70f: push cx
L_d710: call crt_strcat
L_d713: pop bx
L_d714: pop bx
L_d715: lea ax,[bp-0x76]
L_d718: push ax
L_d719: mov ax,0x5ec0
L_d71c: push ax
L_d71d: call crt_strcpy
L_d720: pop bx
L_d721: pop bx
L_d722: push si
L_d723: call crt_fclose
L_d726: pop bx
L_d727: mov ax,0x1
L_d72a: jmp short L_d72e
L_d72c: sub_load ax,ax
L_d72e: pop si
L_d72f: pop di
L_d730: mov_load sp,bp
L_d732: pop bp
L_d733: ret

setup_prm_load:
        push bp
L_d735: mov_load bp,sp
L_d737: push si
L_d738: mov ax,0x5f30
L_d73b: push ax
L_d73c: push word [bp+0x4]
L_d73f: call crt_fopen
L_d742: pop bx
L_d743: pop bx
L_d744: mov_load si,ax
L_d746: or_load si,si
L_d748: jnz short L_d757
L_d74a: push word [0x6f40]
L_d74e: mov ax,0x1
L_d751: push ax
L_d752: call program_shutdown
L_d755: pop bx
L_d756: pop bx
L_d757: push si
L_d758: mov ax,0x1
L_d75b: push ax
L_d75c: mov ax,0x4f0
L_d75f: push ax
L_d760: mov ax,0x1b84
L_d763: push ax
L_d764: call crt_fread
L_d767: add sp,0x8
L_d76a: or_load ax,ax
L_d76c: jnz short L_d798
L_d76e: push si
L_d76f: call crt_fclose
L_d772: pop bx
L_d773: mov ax,0x5f33
L_d776: push ax
L_d777: push word [bp+0x4]
L_d77a: call crt_fopen
L_d77d: pop bx
L_d77e: pop bx
L_d77f: mov_load si,ax
L_d781: or_load si,si
L_d783: jz short L_d798
L_d785: push si
L_d786: mov ax,0x1
L_d789: push ax
L_d78a: mov ax,0x4f0
L_d78d: push ax
L_d78e: mov ax,0x1b84
L_d791: push ax
L_d792: call crt_fwrite
L_d795: add sp,0x8
L_d798: or_load si,si
L_d79a: jz short L_d7a1
L_d79c: push si
L_d79d: call crt_fclose
L_d7a0: pop bx
L_d7a1: pop si
L_d7a2: mov_load sp,bp
L_d7a4: pop bp
L_d7a5: ret

startup_splash_screen:
        push bp
L_d7a7: mov_load bp,sp
L_d7a9: sub sp,0x2
L_d7ac: push di
L_d7ad: push si
L_d7ae: call timer_calibrate_delay
L_d7b1: call sound_calibrate_sweep_delay
L_d7b4: call video_detect_adapter
L_d7b7: mov ax,0x1
L_d7ba: push ax
L_d7bb: call keyboard_detect_enhanced
L_d7be: mov si,0x39c6
L_d7c1: jmp short L_d7c6
L_d7c3: dec byte [si]
L_d7c5: inc si
L_d7c6: cmp byte [si],0x0
L_d7c9: jnz short L_d7c3
L_d7cb: mov ax,0x39c6
L_d7ce: push ax
L_d7cf: push word [0x5f52]
L_d7d3: call crt_strcmp
L_d7d6: pop bx
L_d7d7: pop bx
L_d7d8: or_load ax,ax
L_d7da: jnz short L_d7ed
L_d7dc: mov ax,0x39c6
L_d7df: push ax
L_d7e0: push word [0x5f88]
L_d7e4: call crt_strcmp
L_d7e7: pop bx
L_d7e8: pop bx
L_d7e9: or_load ax,ax
L_d7eb: jz short L_d800
L_d7ed: mov ax,0x4d
L_d7f0: push ax
L_d7f1: mov ax,0x3e8
L_d7f4: push ax
L_d7f5: call sound_tone
L_d7f8: mov ax,0x7
L_d7fb: push ax
L_d7fc: call crt_exit
L_d7ff: pop bx
L_d800: mov word [0x7a6a],0x7
L_d806: cmp word [video_mono],0x0
L_d80b: jz short L_d810
L_d80d: call screen_force_monochrome_attributes
L_d810: mov ax,0x7
L_d813: push ax
L_d814: call terminal_reset_clear_video
L_d817: call setup_prm_load_or_create
L_d81a: mov ax,0x7
L_d81d: push ax
L_d81e: call terminal_reset_clear_video
L_d821: call setup_apply_display_options
L_d824: mov ax,[screen_rows]
L_d827: mov [0xcf36],ax
L_d82a: mov ax,[screen_columns_2]
L_d82d: mov [0xcf42],ax
L_d830: cmp word [0x1d4c],0x0
L_d835: jz short L_d83a
L_d837: call display_baseline
L_d83a: call cursor_shape_hide
L_d83d: cmp word [0x398e],0x0
L_d842: jz short L_d847
L_d844: call screen_force_monochrome_attributes
L_d847: cmp word [0x1d60],0x0
L_d84c: jz short L_d854
L_d84e: sub_load ax,ax
L_d850: push ax
L_d851: call keyboard_set_typematic
L_d854: call terminal_reset_underline_configured
L_d857: sub_load ax,ax
L_d859: push ax
L_d85a: push word [mouse_scale_x]
L_d85e: push word [mouse_scale_y]
L_d862: call program_service_76ea
L_d865: cmp word [video_mono],0x0
L_d86a: jz short L_d872
L_d86c: mov word [0x374a],0x70
L_d872: sub_load ax,ax
L_d874: push ax
L_d875: sub_load cx,cx
L_d877: push cx
L_d878: mov cx,[0x7a84]
L_d87c: or cl,0xb
L_d87f: push cx
L_d880: push word [0x374a]
L_d884: call erase_scroll_up
L_d887: mov word [bp-0x2],0x0
L_d88c: mov si,0x6
L_d88f: jmp short L_d8ac
L_d891: mov di,0xf
L_d894: push word [bp-0x2]
L_d897: push si
L_d898: call screen_cursor_pack
L_d89b: cmp si,0xc
L_d89e: jnl short L_d8a4
L_d8a0: mov di,[0x374a]
L_d8a4: mov al,0xdf
L_d8a6: push ax
L_d8a7: push di
L_d8a8: call text_write_bios
L_d8ab: inc si
L_d8ac: cmp [screen_columns_2],si
L_d8b0: jg short L_d891
L_d8b2: add word [bp-0x2],0x2
L_d8b6: cmp word [bp-0x2],0x9
L_d8ba: jl short L_d88c
L_d8bc: cmp word [video_mono],0x0
L_d8c1: jz short L_d8d4
L_d8c3: sub_load ax,ax
L_d8c5: push ax
L_d8c6: push ax
L_d8c7: mov ax,[0x7a84]
L_d8ca: or al,0xb
L_d8cc: push ax
L_d8cd: push word [0x374a]
L_d8d1: call erase_scroll_up
L_d8d4: mov ax,0x5f36
L_d8d7: push ax
L_d8d8: call ui_draw_label_table
L_d8db: mov ax,0x2cda
L_d8de: push ax
L_d8df: call crt_strlen
L_d8e2: pop bx
L_d8e3: cwd
L_d8e4: sub_load ax,dx
L_d8e6: sar ax,1
L_d8e8: sub ax,strict word 0x2d
L_d8eb: neg ax
L_d8ed: or ah,0x16
L_d8f0: push ax
L_d8f1: push word [0x3746]
L_d8f5: mov ax,0x2cda
L_d8f8: push ax
L_d8f9: call ui_write_string
L_d8fc: pop si
L_d8fd: pop di
L_d8fe: mov_load sp,bp
L_d900: pop bp
L_d901: ret

startup_initialize_services:
        push si
L_d903: mov ax,0x1828
L_d906: push ax
L_d907: mov ax,0x8f
L_d90a: push ax
L_d90b: push word [0x2e9c]
L_d90f: call ui_write_string
L_d912: mov ax,0x7b82
L_d915: push ax
L_d916: call crt_fclose
L_d919: pop bx
L_d91a: mov ax,0xcf44
L_d91d: push ax
L_d91e: call dos_format_current_directory
L_d921: pop bx
L_d922: mov ax,0x600e
L_d925: push ax
L_d926: push word [translation_file_name]
L_d92a: call help_resolve
L_d92d: pop bx
L_d92e: push ax
L_d92f: call crt_fopen
L_d932: pop bx
L_d933: pop bx
L_d934: mov [translation_file_stream],ax
L_d937: or_load ax,ax
L_d939: jnz short L_d943
L_d93b: call translation_table_identity
L_d93e: call translation_table_save
L_d941: jmp short L_d94b
L_d943: push ax
L_d944: call crt_fclose
L_d947: pop bx
L_d948: call translation_apply_mode
L_d94b: call elapsed_timer_start
L_d94e: mov ax,0x1ea0
L_d951: push ax
L_d952: call path_drive_number
L_d955: mov_load si,ax
L_d957: cmp si,0x1
L_d95a: jl short L_d961
L_d95c: cmp si,0x3
L_d95f: jng short L_d965
L_d961: push si
L_d962: call dos_disk_free_bytes
L_d965: call uart_select_port_registers
L_d968: call uart_save_state
L_d96b: call uart_apply_line_settings
L_d96e: push word [uart_irq_vector]
L_d972: call uart_install_interrupt
L_d975: pop bx
L_d976: call uart_enable_interrupts
L_d979: mov bx,[config_port_index]
L_d97d: shl bx,1
L_d97f: push word [bx+0x1cf8]
L_d983: call uart_detect_fifo
L_d986: pop bx
L_d987: mov [0x325e],ax
L_d98a: mov ax,[config_port_index]
L_d98d: mov [uart_configured_port],ax
L_d990: mov ax,0x1
L_d993: push ax
L_d994: call program_service_7508
L_d997: call dos_critical_error_install
L_d99a: call uart_carrier_detect
L_d99d: or_load ax,ax
L_d99f: jz short L_d9a8
L_d9a1: cmp word [0x1b98],0x0
L_d9a6: jz short L_d9b9
L_d9a8: mov si,[0x3356]
L_d9ac: mov word [0x3356],0x0
L_d9b2: call modem_send_init
L_d9b5: mov [0x3356],si
L_d9b9: call meta_keys_normalize_and_load
L_d9bc: pop si
L_d9bd: ret

startup_configure_display:
        mov ax,[config_redisplay_bytes]
L_d9c1: mov [terminal_history_size],ax
L_d9c4: call terminal_history_allocate
L_d9c7: or_load ax,ax
L_d9c9: jnz short L_d9e1
L_d9cb: mov ax,0x3aca
L_d9ce: push ax
L_d9cf: call dos_alloc_far
L_d9d2: mov [aspect_arena],ax
L_d9d5: mov [aspect_arena+2],dx
L_d9d9: mov_load ax,dx
L_d9db: or ax,[aspect_arena]
L_d9df: jnz short L_d9ee
L_d9e1: push word [0x2e9e]
L_d9e5: mov ax,0x1
L_d9e8: push ax
L_d9e9: call program_shutdown
L_d9ec: pop bx
L_d9ed: pop bx
L_d9ee: mov ax,[terminal_attr_normal]
L_d9f1: mov [attribute_current],ax
L_d9f4: mov al,[0x1d26]
L_d9f7: mov [0x903c],al
L_d9fa: mov ax,0x2d1c
L_d9fd: push ax
L_d9fe: call environment_put_native
L_da01: pop bx
L_da02: cmp word [startup_script_pending],0x0
L_da07: jnz short L_da1e
L_da09: call pcplus_flow_bell
L_da0c: mov ax,0x1819
L_da0f: push ax
L_da10: mov ax,0xf
L_da13: push ax
L_da14: push word [0x2ea0]
L_da18: call ui_write_string
L_da1b: call keyboard_read
L_da1e: cmp word [video_has_ega],0x0
L_da23: jz short L_da32
L_da25: cmp word [video_has_vga],0x0
L_da2a: jnz short L_da32
L_da2c: mov word [0x1d4e],0x2b
L_da32: cmp word [0xcf42],0x50
L_da37: jnz short L_da4f
L_da39: mov ax,[0xcf36]
L_da3c: cmp ax,strict word 0x32
L_da3f: jz short L_daa8
L_da41: ja short L_da4f
L_da43: sub al,0x19
L_da45: jz short L_daa0
L_da47: sub al,0x3
L_da49: jz short L_daa8
L_da4b: sub al,0xf
L_da4d: jz short L_daa8
L_da4f: mov word [0xcf38],0x0
L_da55: mov ax,0x1
L_da58: push ax
L_da59: push word [0x1d4e]
L_da5d: push word [0x1d4c]
L_da61: call program_service_2eaa
L_da64: add sp,0x6
L_da67: cmp word [screen_rows],0x19
L_da6c: jl short L_da75
L_da6e: cmp word [screen_columns_2],0x50
L_da73: jnl short L_da8d
L_da75: lea bx,[0x2c12]
L_da79: call ui_error_message
L_da7c: mov ax,0x1
L_da7f: push ax
L_da80: sub_load ax,ax
L_da82: push ax
L_da83: mov ax,0x1
L_da86: push ax
L_da87: call program_service_2eaa
L_da8a: add sp,0x6
L_da8d: cmp word [status_line_mode_configured],0x0
L_da92: jnz short L_dab0
L_da94: cmp word [0xcf38],0x0
L_da99: jz short L_dab0
L_da9b: mov ax,[0xcf38]
L_da9e: jmp short L_dab3
L_daa0: mov word [0xcf38],0x1
L_daa6: jmp short L_da55
L_daa8: mov word [0xcf38],0x2
L_daae: jmp short L_da55
L_dab0: mov ax,[status_line_mode_configured]
L_dab3: mov [status_line_mode],ax
L_dab6: cmp word [status_line_hidden],0x1
L_dabb: sbb_load ax,ax
L_dabd: neg ax
L_dabf: mov [status_line_hidden],ax
L_dac2: call keyboard_service_46ba
L_dac5: cmp word [config_wide_terminal],0x1
L_daca: sbb_load ax,ax
L_dacc: neg ax
L_dace: mov [0x3254],ax
L_dad1: mov ax,0x1
L_dad4: push ax
L_dad5: call csi_reset_terminal
L_dad8: pop bx
L_dad9: sub_load ax,ax
L_dadb: push ax
L_dadc: push ax
L_dadd: call screen_cursor_pack
L_dae0: call uart_carrier_detect
L_dae3: or_load ax,ax
L_dae5: jnz short L_daef
L_dae7: push word [0x2ea2]
L_daeb: call aspect_console_print_line
L_daee: pop bx
L_daef: call cursor_shape_show
L_daf2: call uart_carrier_detect
L_daf5: or_load ax,ax
L_daf7: jnz short L_db03
L_daf9: mov ax,0x9
L_dafc: push ax
L_dafd: call ui_tick_delay
L_db00: call uart_clear_receive_buffer
L_db03: ret

ui_elapsed_time_window:
        push bp
L_db05: mov_load bp,sp
L_db07: sub sp,0x8
L_db0a: push si
L_db0b: mov word [help_context],0xa
L_db11: mov ax,0x3294
L_db14: push ax
L_db15: call ui_window_save
L_db18: pop bx
L_db19: mov_load si,ax
L_db1b: mov [bp-0x6],dx
L_db1e: mov ax,0xa2f
L_db21: push ax
L_db22: push word [0x1f7c]
L_db26: call directory_accounting_date_original
L_db29: push ax
L_db2a: call ui_write_string
L_db2d: call uart_carrier_detect
L_db30: or_load ax,ax
L_db32: jz short L_db42
L_db34: mov ax,0xc1b
L_db37: push ax
L_db38: push word [0x1f7c]
L_db3c: push word [0x2ea4]
L_db40: jmp short L_db79
L_db42: mov ax,0xc1b
L_db45: push ax
L_db46: push word [0x1f7c]
L_db4a: push word [0x2ea6]
L_db4e: jmp short L_db79
L_db50: call uart_carrier_detect
L_db53: or_load ax,ax
L_db55: jz short L_db5a
L_db57: call elapsed_update
L_db5a: mov ax,0xa1e
L_db5d: push ax
L_db5e: push word [0x1f7c]
L_db62: sub_load ax,ax
L_db64: push ax
L_db65: call aspect_clock_time_format
L_db68: pop bx
L_db69: push ax
L_db6a: call ui_write_string
L_db6d: mov ax,0xc33
L_db70: push ax
L_db71: push word [0x1f7c]
L_db75: mov ax,0x2c7c
L_db78: push ax
L_db79: call ui_write_string
L_db7c: call keyboard_poll
L_db7f: or_load ax,ax
L_db81: jz short L_db50
L_db83: call keyboard_read
L_db86: push word [bp-0x6]
L_db89: push si
L_db8a: mov ax,0x3294
L_db8d: push ax
L_db8e: call ui_window_restore
L_db91: add sp,0x6
L_db94: pop si
L_db95: mov_load sp,bp
L_db97: pop bp
L_db98: ret

ui_change_directory_dialog:
        push bp
L_db9a: mov_load bp,sp
L_db9c: sub sp,0x4a
L_db9f: push di
L_dba0: push si
L_dba1: call cursor_shape_hide
L_dba4: mov word [help_context],0x2
L_dbaa: mov ax,0x32a8
L_dbad: push ax
L_dbae: call ui_window_save
L_dbb1: pop bx
L_dbb2: mov_load di,ax
L_dbb4: mov [bp-0x6],dx
L_dbb7: lea ax,[bp-0x4a]
L_dbba: push ax
L_dbbb: call dos_format_current_directory
L_dbbe: pop bx
L_dbbf: lea ax,[bp-0x4a]
L_dbc2: push ax
L_dbc3: push word [0x2ea8]
L_dbc7: push word [0x1f7c]
L_dbcb: mov ax,0x503
L_dbce: push ax
L_dbcf: call ui_printf
L_dbd2: add sp,0x8
L_dbd5: mov [bp-0x8],di
L_dbd8: jmp short L_dbf0
L_dbda: or_load si,si
L_dbdc: jz short L_dc20
L_dbde: lea ax,[bp-0x4a]
L_dbe1: push ax
L_dbe2: call aspect_path_change_directory
L_dbe5: or_load ax,ax
L_dbe7: jz short L_dc20
L_dbe9: mov bx,[0x2eac]
L_dbed: call ui_error_message
L_dbf0: mov ax,0x703
L_dbf3: push ax
L_dbf4: push word [0x1f7c]
L_dbf8: push word [0x2eaa]
L_dbfc: call ui_write_string
L_dbff: mov ax,0x70d
L_dc02: push ax
L_dc03: push word [0x1f7e]
L_dc07: lea ax,[bp-0x4a]
L_dc0a: push ax
L_dc0b: sub_load ax,ax
L_dc0d: push ax
L_dc0e: mov ax,0x3e
L_dc11: push ax
L_dc12: mov ax,0x3f9c
L_dc15: push ax
L_dc16: call dial_edit_number
L_dc19: mov_load si,ax
L_dc1b: cmp si,0xffffffffffffffff
L_dc1e: jnz short L_dbda
L_dc20: push word [bp-0x6]
L_dc23: push di
L_dc24: mov ax,0x32a8
L_dc27: push ax
L_dc28: call ui_window_restore
L_dc2b: add sp,0x6
L_dc2e: pop si
L_dc2f: pop di
L_dc30: mov_load sp,bp
L_dc32: pop bp
L_dc33: ret

SECTION rdc4d start=1892 vstart=0xdc4d

screen_force_monochrome_attributes:
        mov ax,0x7
L_dc50: mov [0x1f7c],ax
L_dc53: mov [0x3746],ax
L_dc56: mov [0x1f78],ax
L_dc59: mov [0x1f74],ax
L_dc5c: mov [0x1f68],ax
L_dc5f: mov [0x1f64],ax
L_dc62: mov [0x3754],ax
L_dc65: mov [0x3752],ax
L_dc68: mov [0x3750],ax
L_dc6b: mov [0x374e],ax
L_dc6e: mov [0x374c],ax
L_dc71: mov [terminal_attr_normal],ax
L_dc74: mov [attribute_current],ax
L_dc77: mov [terminal_attr_dim],ax
L_dc7a: mov [0x7a6a],ax
L_dc7d: mov [0x2058],ax
L_dc80: mov ax,0xf
L_dc83: mov [0x1f7e],ax
L_dc86: mov [0x1f84],ax
L_dc89: mov [0x3748],ax
L_dc8c: mov [0x1f66],ax
L_dc8f: mov [0x1f6a],ax
L_dc92: mov [transfer_window],ax
L_dc95: mov [0x1f7a],ax
L_dc98: mov [terminal_attr_bold],ax
L_dc9b: mov [0x205e],ax
L_dc9e: mov [0x205c],ax
L_dca1: mov word [terminal_attr_underline],0x1
L_dca7: mov ax,0x70
L_dcaa: mov [0x1f6c],ax
L_dcad: mov [0x374a],ax
L_dcb0: mov [0x1f6e],ax
L_dcb3: mov [terminal_attr_reverse],ax
L_dcb6: mov [0x1f82],ax
L_dcb9: mov [0x1f80],ax
L_dcbc: mov [0x2066],ax
L_dcbf: mov [0x2064],ax
L_dcc2: mov [0x2062],ax
L_dcc5: mov [0x2060],ax
L_dcc8: mov [0x205a],ax
L_dccb: mov [0x2056],ax
L_dcce: mov [0x2054],ax
L_dcd1: mov [0x2052],ax
L_dcd4: ret

ui_show_info_screen:
        push bp
L_dcd6: mov_load bp,sp
L_dcd8: sub sp,0x4
L_dcdb: push si
L_dcdc: call ui_cursor_push
L_dcdf: call cursor_shape_hide
L_dce2: call display_snapshot
L_dce5: mov_load si,ax
L_dce7: mov [bp-0x2],dx
L_dcea: mov ax,0x5
L_dced: push ax
L_dcee: mov ax,0xd3d
L_dcf1: push ax
L_dcf2: push word [0x374c]
L_dcf6: call ui_window_clear_draw
L_dcf9: mov ax,0xb02
L_dcfc: push ax
L_dcfd: mov ax,0x151a
L_dd00: push ax
L_dd01: push word [0x374e]
L_dd05: call ui_window_clear_draw
L_dd08: mov ax,0xc2b
L_dd0b: push ax
L_dd0c: mov ax,0x134e
L_dd0f: push ax
L_dd10: push word [0x3750]
L_dd14: call ui_window_clear_draw
L_dd17: mov ax,0x1115
L_dd1a: push ax
L_dd1b: mov ax,0x1634
L_dd1e: push ax
L_dd1f: push word [0x3752]
L_dd23: call ui_window_clear_draw
L_dd26: mov ax,0x5f6c
L_dd29: push ax
L_dd2a: call ui_draw_label_table
L_dd2d: cmp byte [0x332e],0x0
L_dd32: jz short L_dd61
L_dd34: mov ax,0x23c
L_dd37: push ax
L_dd38: mov ax,0x54c
L_dd3b: push ax
L_dd3c: push word [0x3754]
L_dd40: call ui_window_clear_draw
L_dd43: mov ax,0x33e
L_dd46: push ax
L_dd47: push word [0x3754]
L_dd4b: mov ax,0x31a2
L_dd4e: push ax
L_dd4f: call ui_write_string
L_dd52: mov ax,0x440
L_dd55: push ax
L_dd56: push word [0x3754]
L_dd5a: mov ax,0x332e
L_dd5d: push ax
L_dd5e: call ui_write_string
L_dd61: push word [0x2eb2]
L_dd65: call ui_status_message
L_dd68: pop bx
L_dd69: call keyboard_read
L_dd6c: push word [bp-0x2]
L_dd6f: push si
L_dd70: call keymap_restore_screen
L_dd73: call ui_cursor_pop
L_dd76: call cursor_shape_show
L_dd79: pop si
L_dd7a: mov_load sp,bp
L_dd7c: pop bp
L_dd7d: ret

terminal_screen_pause:
        push bp
L_dd7f: mov_load bp,sp
L_dd81: sub sp,0x108
L_dd85: mov ax,0x13
L_dd88: push ax
L_dd89: call uart_transmit_byte
L_dd8c: call cursor_shape_hide
L_dd8f: lea ax,[bp-0x108]
L_dd93: push ax
L_dd94: push word [0x7a82]
L_dd98: push word [screen_columns_2]
L_dd9c: call pcplus_screen_save
L_dd9f: push word [0x2eb4]
L_dda3: call ui_status_message
L_dda6: pop bx
L_dda7: call keyboard_read
L_ddaa: lea ax,[bp-0x108]
L_ddae: push ax
L_ddaf: push word [0x7a82]
L_ddb3: push word [screen_columns_2]
L_ddb7: call pcplus_screen_restore
L_ddba: call cursor_shape_show
L_ddbd: mov ax,0x11
L_ddc0: push ax
L_ddc1: call uart_transmit_byte
L_ddc4: mov_load sp,bp
L_ddc6: pop bp
L_ddc7: ret

editor_launch_external:
        push bp
L_ddc9: mov_load bp,sp
L_ddcb: sub sp,0x50
L_ddce: cmp byte [editor_command],0x0
L_ddd3: jnz short L_ddde
L_ddd5: mov bx,[0x2eb6]
L_ddd9: call ui_error_message
L_dddc: jmp short L_de28
L_ddde: mov ax,0x1f22
L_dde1: push ax
L_dde2: call metadata_basename
L_dde5: pop bx
L_dde6: push ax
L_dde7: call file_viewer_prompt_parameters
L_ddea: pop bx
L_ddeb: or_load ax,ax
L_dded: jnz short L_de28
L_ddef: mov ax,0x1f22
L_ddf2: push ax
L_ddf3: lea ax,[bp-0x50]
L_ddf6: push ax
L_ddf7: call crt_strcpy
L_ddfa: pop bx
L_ddfb: pop bx
L_ddfc: mov ax,0x6011
L_ddff: push ax
L_de00: lea ax,[bp-0x50]
L_de03: push ax
L_de04: call crt_strcat
L_de07: pop bx
L_de08: pop bx
L_de09: mov ax,0xce6a
L_de0c: push ax
L_de0d: lea ax,[bp-0x50]
L_de10: push ax
L_de11: call crt_strcat
L_de14: pop bx
L_de15: pop bx
L_de16: mov ax,0x1
L_de19: push ax
L_de1a: sub_load cx,cx
L_de1c: push cx
L_de1d: push ax
L_de1e: sub_load ax,ax
L_de20: push ax
L_de21: lea ax,[bp-0x50]
L_de24: push ax
L_de25: call meta_keys_program_service
L_de28: mov_load sp,bp
L_de2a: pop bp
L_de2b: ret

SECTION rdef8 start=2371 vstart=0xdef8

translation_apply_mode:
        call translation_table_identity
L_defb: mov word [translation_receive_mask],0xff
L_df01: cmp word [translation_mode],0x1
L_df06: jnz short L_df0c
L_df08: call translation_table_load
L_df0b: ret
L_df0c: cmp word [translation_mode],0x2
L_df11: jnz short L_df19
L_df13: mov word [translation_receive_mask],0x7f
L_df19: ret

dos_format_current_directory:
        push bp
L_df1b: mov_load bp,sp
L_df1d: call dos_query_current_drive
L_df20: add ax,strict word 0x41
L_df23: push ax
L_df24: mov ax,0x6015
L_df27: push ax
L_df28: push word [bp+0x4]
L_df2b: call crt_sprintf
L_df2e: mov_load sp,bp
L_df30: mov ax,[bp+0x4]
L_df33: add ax,strict word 0x3
L_df36: push ax
L_df37: sub_load ax,ax
L_df39: push ax
L_df3a: call dos_get_current_dir
L_df3d: pop bx
L_df3e: pop bx
L_df3f: mov_load sp,bp
L_df41: pop bp
L_df42: ret
; bytes REA does not decode as code
L_df43: db 0x00

meta_keys_editor_dialog:
        push bp
L_df45: mov_load bp,sp
L_df47: sub sp,0xa
L_df4a: push di
L_df4b: push si
L_df4c: push word [0x1f7c]
L_df50: call meta_editor_inverse
L_df53: pop bx
L_df54: mov_load di,ax
L_df56: mov word [help_context],0x14
L_df5c: call cursor_shape_hide
L_df5f: mov ax,0x601a
L_df62: push ax
L_df63: call ui_window_save
L_df66: pop bx
L_df67: mov [bp-0xa],ax
L_df6a: mov [bp-0x8],dx
L_df6d: mov ax,0x107
L_df70: push ax
L_df71: mov ax,0x34c
L_df74: push ax
L_df75: push word [0x1f7c]
L_df79: call ui_window_draw
L_df7c: mov ax,0x221a
L_df7f: push ax
L_df80: call ui_status_message
L_df83: pop bx
L_df84: mov ax,0x2298
L_df87: push ax
L_df88: call ui_draw_label_table
L_df8b: sub_load si,si
L_df8d: push si
L_df8e: call meta_keys_draw_rows
L_df91: pop bx
L_df92: call cursor_shape_show
L_df95: mov ax,0x11
L_df98: push ax
L_df99: mov ax,0xc
L_df9c: push ax
L_df9d: call screen_cursor_pack
L_dfa0: mov word [0x7a50],0x2710
L_dfa6: call dial_read_key
L_dfa9: mov [menu_command_key],ax
L_dfac: mov ax,[mouse_scale_x]
L_dfaf: mov [0x7a50],ax
L_dfb2: cmp word [menu_command_key],0x60
L_dfb7: jna short L_dfc5
L_dfb9: cmp word [menu_command_key],0x7b
L_dfbe: jnc short L_dfc5
L_dfc0: xor byte [menu_command_key],0x20
L_dfc5: mov ax,[menu_command_key]
L_dfc8: sub ax,strict word 0x9
L_dfcb: jz short L_dffb
L_dfcd: sub ax,strict word 0x12
L_dfd0: jnz short L_dfd5
L_dfd2: jmp near L_e084
L_dfd5: sub ax,strict word 0x28
L_dfd8: jz short L_e019
L_dfda: sub ax,strict word 0x9
L_dfdd: jz short L_e022
L_dfdf: sub ax,strict word 0x6
L_dfe2: jz short L_e053
L_dfe4: dec ax
L_dfe5: jz short L_e027
L_dfe7: sub ax,0xead
L_dfea: jz short L_e02c
L_dfec: sub ax,0x3900
L_dfef: jz short L_e02c
L_dff1: sub ax,0x800
L_dff4: jz short L_dffb
L_dff6: call sound_beep
L_dff9: jmp short L_df95
L_dffb: push word [0x1f7c]
L_dfff: push si
L_e000: call meta_keys_draw_row
L_e003: pop bx
L_e004: pop bx
L_e005: cmp si,0x9
L_e008: jnz short L_e00e
L_e00a: sub_load si,si
L_e00c: jmp short L_e00f
L_e00e: inc si
L_e00f: push di
L_e010: push si
L_e011: call meta_keys_draw_row
L_e014: pop bx
L_e015: pop bx
L_e016: jmp near L_df95
L_e019: call meta_keys_set_defaults
L_e01c: push si
L_e01d: call meta_keys_draw_rows
L_e020: jmp short L_e015
L_e022: call meta_keys_load_prompt
L_e025: jmp short L_e01c
L_e027: call meta_keys_save
L_e02a: jmp short L_e01c
L_e02c: push word [0x1f7c]
L_e030: push si
L_e031: call meta_keys_draw_row
L_e034: pop bx
L_e035: pop bx
L_e036: or_load si,si
L_e038: jnz short L_e03f
L_e03a: mov si,0x9
L_e03d: jmp short L_e00f
L_e03f: dec si
L_e040: jmp short L_e00f
L_e042: push word [0x1f7c]
L_e046: push si
L_e047: call meta_keys_draw_row
L_e04a: pop bx
L_e04b: pop bx
L_e04c: cmp si,0x9
L_e04f: jnz short L_e06b
L_e051: sub_load si,si
L_e053: push di
L_e054: push si
L_e055: call meta_keys_draw_row
L_e058: pop bx
L_e059: pop bx
L_e05a: push si
L_e05b: call meta_keys_edit_row
L_e05e: pop bx
L_e05f: sub ax,strict word 0x9
L_e062: jz short L_e042
L_e064: sub ax,0xef7
L_e067: jz short L_e06e
L_e069: jmp short L_e00f
L_e06b: inc si
L_e06c: jmp short L_e053
L_e06e: push word [0x1f7c]
L_e072: push si
L_e073: call meta_keys_draw_row
L_e076: pop bx
L_e077: pop bx
L_e078: or_load si,si
L_e07a: jnz short L_e081
L_e07c: mov si,0x9
L_e07f: jmp short L_e053
L_e081: dec si
L_e082: jmp short L_e053
L_e084: push word [bp-0x8]
L_e087: push word [bp-0xa]
L_e08a: mov ax,0x601a
L_e08d: push ax
L_e08e: call ui_window_restore
L_e091: add sp,0x6
L_e094: pop si
L_e095: pop di
L_e096: mov_load sp,bp
L_e098: pop bp
L_e099: ret

meta_keys_draw_rows:
        push bp
L_e09b: mov_load bp,sp
L_e09d: sub sp,0x2
L_e0a0: push di
L_e0a1: push si
L_e0a2: push word [0x1f7c]
L_e0a6: call meta_editor_inverse
L_e0a9: pop bx
L_e0aa: mov [bp-0x2],ax
L_e0ad: sub_load si,si
L_e0af: cmp [bp+0x4],si
L_e0b2: jnz short L_e0b9
L_e0b4: mov di,[bp-0x2]
L_e0b7: jmp short L_e0bd
L_e0b9: mov di,[0x1f7c]
L_e0bd: push di
L_e0be: push si
L_e0bf: call meta_keys_draw_row
L_e0c2: pop bx
L_e0c3: pop bx
L_e0c4: inc si
L_e0c5: cmp si,0xa
L_e0c8: jl short L_e0af
L_e0ca: pop si
L_e0cb: pop di
L_e0cc: mov_load sp,bp
L_e0ce: pop bp
L_e0cf: ret

meta_keys_load_prompt:
        push bp
L_e0d1: mov_load bp,sp
L_e0d3: sub sp,0x4
L_e0d6: push di
L_e0d7: push si
L_e0d8: mov ax,0x6024
L_e0db: push ax
L_e0dc: call ui_window_save
L_e0df: pop bx
L_e0e0: mov_load si,ax
L_e0e2: mov [bp-0x2],dx
L_e0e5: mov ax,0x903
L_e0e8: push ax
L_e0e9: push word [0x1f7c]
L_e0ed: mov ax,0x2224
L_e0f0: push ax
L_e0f1: call ui_write_string
L_e0f4: mov ax,0x911
L_e0f7: push ax
L_e0f8: push word [0x1f7e]
L_e0fc: mov ax,0xce6a
L_e0ff: push ax
L_e100: sub_load ax,ax
L_e102: push ax
L_e103: mov ax,0x8
L_e106: push ax
L_e107: mov ax,0x4aa7
L_e10a: push ax
L_e10b: call dial_edit_number
L_e10e: mov_load di,ax
L_e110: cmp di,0xffffffffffffffff
L_e113: jnz short L_e125
L_e115: push word [bp-0x2]
L_e118: push si
L_e119: mov ax,0x6024
L_e11c: push ax
L_e11d: call ui_window_restore
L_e120: add sp,0x6
L_e123: jmp short L_e168
L_e125: or_load di,di
L_e127: jnz short L_e134
L_e129: mov ax,0x602e
L_e12c: push ax
L_e12d: call file_picker_choose
L_e130: or_load ax,ax
L_e132: jz short L_e115
L_e134: mov ax,0xce6a
L_e137: push ax
L_e138: mov ax,0x21d8
L_e13b: push ax
L_e13c: call crt_strcpy
L_e13f: pop bx
L_e140: pop bx
L_e141: call meta_keys_normalize_and_load
L_e144: push word [bp-0x2]
L_e147: push si
L_e148: mov ax,0x6024
L_e14b: push ax
L_e14c: call ui_window_restore
L_e14f: add sp,0x6
L_e152: mov ax,0x21d8
L_e155: push ax
L_e156: mov ax,0x665e
L_e159: push ax
L_e15a: push word [0x1f7c]
L_e15e: mov ax,0x215
L_e161: push ax
L_e162: call ui_printf
L_e165: add sp,0x8
L_e168: pop si
L_e169: pop di
L_e16a: mov_load sp,bp
L_e16c: pop bp
L_e16d: ret

meta_keys_save:
        mov ax,0x21d8
L_e171: push ax
L_e172: call meta_keys_write_file
L_e175: pop bx
L_e176: or_load ax,ax
L_e178: jz short L_e182
L_e17a: mov ax,0x2282
L_e17d: push ax
L_e17e: call program_notice_tone
L_e181: ret
L_e182: lea bx,[0x2270]
L_e186: call ui_error_message
L_e189: ret

meta_keys_normalize_and_load:
        push si
L_e18b: mov ax,0x21d8
L_e18e: push ax
L_e18f: call crt_strupr
L_e192: pop bx
L_e193: mov ax,0x2e
L_e196: push ax
L_e197: mov ax,0x21d8
L_e19a: push ax
L_e19b: call crt_strrchr
L_e19e: pop bx
L_e19f: pop bx
L_e1a0: or_load ax,ax
L_e1a2: jnz short L_e1b1
L_e1a4: mov ax,0x6032
L_e1a7: push ax
L_e1a8: mov ax,0x21d8
L_e1ab: push ax
L_e1ac: call crt_strcat
L_e1af: pop bx
L_e1b0: pop bx
L_e1b1: mov ax,0x21d8
L_e1b4: push ax
L_e1b5: call meta_keys_read_file
L_e1b8: pop bx
L_e1b9: mov_load si,ax
L_e1bb: or_load si,si
L_e1bd: jnz short L_e1ca
L_e1bf: call meta_keys_set_defaults
L_e1c2: mov ax,0x21d8
L_e1c5: push ax
L_e1c6: call meta_keys_write_file
L_e1c9: pop bx
L_e1ca: pop si
L_e1cb: ret

SECTION re3a5 start=3095 vstart=0xe3a5

meta_keys_draw_row:
        push bp
L_e3a6: mov_load bp,sp
L_e3a8: push di
L_e3a9: push si
L_e3aa: mov ax,0x36
L_e3ad: imul word [bp+0x4]
L_e3b0: mov_load bx,ax
L_e3b2: mov si,[bx+0x3756]
L_e3b6: shl si,1
L_e3b8: push word [si+0x2290]
L_e3bc: mov ax,0x6644
L_e3bf: push ax
L_e3c0: push word [bp+0x6]
L_e3c3: mov ah,[bp+0x4]
L_e3c6: add ah,0x6
L_e3c9: sub_load al,al
L_e3cb: mov_load cx,ax
L_e3cd: mov al,0x11
L_e3cf: push ax
L_e3d0: mov_load si,cx
L_e3d2: mov_load di,bx
L_e3d4: call ui_printf
L_e3d7: add sp,0x8
L_e3da: add di,0x3758
L_e3de: push di
L_e3df: mov ax,0x6690
L_e3e2: push ax
L_e3e3: push word [bp+0x6]
L_e3e6: or si,0x19
L_e3e9: push si
L_e3ea: call ui_printf
L_e3ed: add sp,0x8
L_e3f0: pop si
L_e3f1: pop di
L_e3f2: mov_load sp,bp
L_e3f4: pop bp
L_e3f5: ret

terminal_history_allocate:
        cmp word [terminal_history_size],0x0
L_e3fb: jnz short L_e401
L_e3fd: mov ax,0xffff
L_e400: ret
L_e401: push word [terminal_history_size]
L_e405: call dos_alloc_far
L_e408: mov [history_ring_start],ax
L_e40b: mov [0x4ebc],dx
L_e40f: mov_load ax,dx
L_e411: or ax,[history_ring_start]
L_e415: jnz short L_e425
L_e417: shr word [terminal_history_size],1
L_e41b: cmp word [terminal_history_size],0x1000
L_e421: jnc short L_e401
L_e423: jmp short L_e3fd
L_e425: call terminal_history_reset
L_e428: sub_load ax,ax
L_e42a: ret

terminal_history_reset:
        mov word [history_ring_wrapped],0x0
L_e431: mov byte [0x4ecc],0x2
L_e436: mov ax,[history_ring_start]
L_e439: mov [history_ring_head],ax
L_e43c: add ax,[terminal_history_size]
L_e440: mov [history_ring_end],ax
L_e443: mov ax,[0x4ebc]
L_e446: mov [history_cursor+2],ax
L_e449: mov [0x4ec0],ax
L_e44c: ret
; bytes REA does not decode as code
L_e44d: db 0x00,0x00,0x00
