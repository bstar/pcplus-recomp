; Recovered PCPlus 2.01 overlay 20: ranges no named module covers yet.
; Not original source: an exact, editable re-expression of original PCPlus 2.01
; bytes (SHA-256 6401ccfddaf3aa5fe923ddeb5a76423b9216880dff6be2891e38ffcce8716904). Each SECTION holds one range at its original address;
; the flat output is the ranges concatenated. Calls between sections use labels;
; ext_XXXX are unnamed services outside every range.
BITS 16
CPU 8086
%define directory_dial_reconfigure 0x03a7
%define terminal_log_character 0x09b6
%define ui_status_message 0x3226
%define sound_alert_until_key 0x3616
%define transfer_file_exists_in_dir 0x369a
%define session_path_test 0x3717
%define sound_beep 0x376d
%define screen_find_filename 0x3846
%define chat_service_3d94 0x3d94
%define ui_window_save 0x3fc7
%define ui_window_restore 0x4015
%define ui_error_message 0x427f
%define uart_carrier_ok 0x4861
%define phone_log_prepare 0x48a1
%define keyboard_read 0x64fe
%define keyboard_peek 0x651a
%define keyboard_poll 0x6530
%define ui_cursor_pop 0x6b42
%define ui_cursor_push 0x6b5a
%define aspect_end_wait_delay 0x6b72
%define aspect_console_wait_second 0x6bb6
%define ui_write_string 0x6bf0
%define cursor_shape_show 0x6dca
%define aspect_abort_yesno 0x6dde
%define screen_cursor_pack 0x6e66
%define erase_scroll_up 0x6edc
%define ui_printf 0x75e8
%define ui_draw_label_table 0x780e
%define dial_edit_number 0x7880
%define crt_strcpy 0x8268
%define crt_fclose 0x8318
%define crt_fopen 0x841a
%define crt_putc 0x8436
%define crt_fwrite 0x86ac
%define crt_strcat 0x8bea
%define crt_strlen 0x8d18
%define crt_getc 0x998a
%define crt_fgets 0x99a8
%define uart_receive_byte 0xaa65
%define uart_available 0xaad9
%define uart_transmit_byte 0xab0b
%define setup_line_apply_selector 0xf05c
%define config_port_index 0x1b84 ; DS global
%define config_baud_index 0x1b86 ; DS global
%define config_parity 0x1b88 ; DS global
%define config_stop_bits 0x1b8a ; DS global
%define config_data_bits 0x1b8c ; DS global
%define config_duplex 0x1d1a ; DS global
%define terminal_cr_adds_lf 0x1d24 ; DS global
%define status_line_hidden 0x1d46 ; DS global
%define transfer_window 0x1f76 ; DS global
%define ascii_send_echo 0x1f86 ; DS global
%define ascii_send_blank_expand 0x1f88 ; DS global
%define ascii_send_expand_tabs 0x1f8a ; DS global
%define ascii_char_pacing 0x1f8c ; DS global
%define ascii_pace_char 0x1f8e ; DS global
%define ascii_line_pacing 0x1f90 ; DS global
%define ascii_send_cr_mode 0x1f92 ; DS global
%define ascii_send_lf_mode 0x1f94 ; DS global
%define ascii_recv_cr_mode 0x1f96 ; DS global
%define ascii_recv_lf_mode 0x1f98 ; DS global
%define ascii_strip_high_bit 0x1f9a ; DS global
%define ascii_recv_idle_timeout 0x1f9c ; DS global
%define screen_bottom_row 0x334a ; DS global
%define help_context 0x397a ; DS global
%define uart_rx_count 0x8e20 ; DS global
%define menu_command_key 0xcffa ; DS global
%define aspect_failure_flag 0xd124 ; DS global
%include "encodings.inc"
%include "lift.inc"

SECTION re944 start=0 vstart=0xe944

ascii_transfer_start:
        push bp
L_e945: mov_load bp,sp
L_e947: sub sp,0x38
L_e94a: push di
L_e94b: push si
L_e94c: call ui_cursor_push
L_e94f: sub_load ax,ax
L_e951: push ax
L_e952: sub_load cx,cx
L_e954: push cx
L_e955: call screen_find_filename
L_e958: pop bx
L_e959: pop bx
L_e95a: mov ax,0xce6a
L_e95d: push ax
L_e95e: lea ax,[bp-0x38]
L_e961: push ax
L_e962: call crt_strcpy
L_e965: pop bx
L_e966: pop bx
L_e967: mov ax,0x32ee
L_e96a: push ax
L_e96b: call ui_window_save
L_e96e: pop bx
L_e96f: mov [bp-0xc],ax
L_e972: mov [bp-0xa],dx
L_e975: mov si,0x2a92
L_e978: mov di,0x2aa4
L_e97b: cmp word [bp+0x6],0x0
L_e97f: jz short L_e987
L_e981: mov si,0x2ab8
L_e984: mov di,0x2ace
L_e987: cmp word [bp+0x4],0x0
L_e98b: jz short L_e998
L_e98d: mov ax,0xa09
L_e990: push ax
L_e991: push word [0x1f74]
L_e995: push si
L_e996: jmp short L_e9a1
L_e998: mov ax,0xa09
L_e99b: push ax
L_e99c: push word [0x1f74]
L_e9a0: push di
L_e9a1: call ui_write_string
L_e9a4: mov ax,0xc07
L_e9a7: push ax
L_e9a8: push word [0x1f74]
L_e9ac: mov ax,0x2a00
L_e9af: push ax
L_e9b0: call ui_write_string
L_e9b3: mov ax,0xc1e
L_e9b6: push ax
L_e9b7: push word [transfer_window]
L_e9bb: lea ax,[bp-0x38]
L_e9be: push ax
L_e9bf: push ax
L_e9c0: mov ax,0x2b
L_e9c3: push ax
L_e9c4: mov ax,0x3f9c
L_e9c7: push ax
L_e9c8: call dial_edit_number
L_e9cb: mov_load si,ax
L_e9cd: cmp si,0xffffffffffffffff
L_e9d0: jz short L_e9d6
L_e9d2: or_load si,si
L_e9d4: jnz short L_e9d9
L_e9d6: jmp near L_eaaa
L_e9d9: cmp word [bp+0x4],0x0
L_e9dd: jz short L_ea4b
L_e9df: sub_load ax,ax
L_e9e1: push ax
L_e9e2: mov ax,0xc06
L_e9e5: push ax
L_e9e6: mov ax,0xc4a
L_e9e9: push ax
L_e9ea: push word [0x1f74]
L_e9ee: call erase_scroll_up
L_e9f1: mov ax,0x77da
L_e9f4: push ax
L_e9f5: lea ax,[bp-0x38]
L_e9f8: push ax
L_e9f9: call crt_fopen
L_e9fc: pop bx
L_e9fd: pop bx
L_e9fe: mov_load si,ax
L_ea00: or_load si,si
L_ea02: jnz short L_ea1b
L_ea04: call sound_beep
L_ea07: mov ax,0xc07
L_ea0a: push ax
L_ea0b: push word [0x1f74]
L_ea0f: mov ax,0x2a2e
L_ea12: push ax
L_ea13: call ui_write_string
L_ea16: call aspect_console_wait_second
L_ea19: jmp short L_e9a4
L_ea1b: push si
L_ea1c: call crt_fclose
L_ea1f: pop bx
L_ea20: push word [bp-0xa]
L_ea23: push word [bp-0xc]
L_ea26: mov ax,0x32ee
L_ea29: push ax
L_ea2a: call ui_window_restore
L_ea2d: add sp,0x6
L_ea30: call ui_cursor_pop
L_ea33: cmp word [bp+0x4],0x1
L_ea37: jz short L_ea3c
L_ea39: jmp near L_eabf
L_ea3c: push word [bp+0x6]
L_ea3f: lea ax,[bp-0x38]
L_ea42: push ax
L_ea43: call ascii_send_file
L_ea46: pop bx
L_ea47: pop bx
L_ea48: jmp near L_ead3
L_ea4b: mov ax,0x77dc
L_ea4e: push ax
L_ea4f: lea ax,[bp-0x8]
L_ea52: push ax
L_ea53: call crt_strcpy
L_ea56: pop bx
L_ea57: pop bx
L_ea58: lea ax,[bp-0x38]
L_ea5b: push ax
L_ea5c: call transfer_file_exists_in_dir
L_ea5f: pop bx
L_ea60: or_load ax,ax
L_ea62: jz short L_ea20
L_ea64: call sound_beep
L_ea67: sub_load ax,ax
L_ea69: push ax
L_ea6a: mov ax,0xc06
L_ea6d: push ax
L_ea6e: mov ax,0xc49
L_ea71: push ax
L_ea72: push word [0x1f74]
L_ea76: call erase_scroll_up
L_ea79: mov ax,0xc07
L_ea7c: push ax
L_ea7d: push word [transfer_window]
L_ea81: mov ax,0x2c86
L_ea84: push ax
L_ea85: call ui_write_string
L_ea88: mov ax,0xc30
L_ea8b: push ax
L_ea8c: push word [0x1f74]
L_ea90: mov ax,0x1
L_ea93: push ax
L_ea94: call aspect_abort_yesno
L_ea97: or_load ax,ax
L_ea99: jz short L_ea20
L_ea9b: mov ax,0x77df
L_ea9e: push ax
L_ea9f: lea ax,[bp-0x8]
L_eaa2: push ax
L_eaa3: call crt_strcpy
L_eaa6: pop bx
L_eaa7: jmp near L_ea1f
L_eaaa: push word [bp-0xa]
L_eaad: push word [bp-0xc]
L_eab0: mov ax,0x32ee
L_eab3: push ax
L_eab4: call ui_window_restore
L_eab7: add sp,0x6
L_eaba: call ui_cursor_pop
L_eabd: jmp short L_ead3
L_eabf: push word [bp+0x6]
L_eac2: sub_load ax,ax
L_eac4: push ax
L_eac5: lea ax,[bp-0x8]
L_eac8: push ax
L_eac9: lea ax,[bp-0x38]
L_eacc: push ax
L_eacd: call ascii_receive_to_file
L_ead0: add sp,0x8
L_ead3: pop si
L_ead4: pop di
L_ead5: mov_load sp,bp
L_ead7: pop bp
L_ead8: ret

ascii_receive_to_file:
        push bp
L_eada: mov_load bp,sp
L_eadc: sub sp,0x4c
L_eadf: push di
L_eae0: push si
L_eae1: mov ax,[terminal_cr_adds_lf]
L_eae4: mov [bp-0xa],ax
L_eae7: sub_load ax,ax
L_eae9: mov [bp-0x8],ax
L_eaec: mov [terminal_cr_adds_lf],ax
L_eaef: sub_load al,al
L_eaf1: mov [bp-0x1],al
L_eaf4: mov [bp-0x4c],al
L_eaf7: cmp word [status_line_hidden],0x0
L_eafc: jnz short L_eb06
L_eafe: mov ax,0x2ae6
L_eb01: push ax
L_eb02: call ui_status_message
L_eb05: pop bx
L_eb06: push word [bp+0x4]
L_eb09: call session_path_test
L_eb0c: pop bx
L_eb0d: or_load ax,ax
L_eb0f: jz short L_eb1e
L_eb11: mov ax,0x1ea0
L_eb14: push ax
L_eb15: lea ax,[bp-0x4c]
L_eb18: push ax
L_eb19: call crt_strcpy
L_eb1c: pop bx
L_eb1d: pop bx
L_eb1e: push word [bp+0x4]
L_eb21: lea ax,[bp-0x4c]
L_eb24: push ax
L_eb25: call crt_strcat
L_eb28: pop bx
L_eb29: pop bx
L_eb2a: mov bx,[bp+0x6]
L_eb2d: cmp byte [bx],0x61
L_eb30: jnz short L_eb40
L_eb32: cmp word [bp+0xa],0x0
L_eb36: jnz short L_eb40
L_eb38: lea ax,[bp-0x4c]
L_eb3b: push ax
L_eb3c: call phone_log_prepare
L_eb3f: pop bx
L_eb40: push word [bp+0x6]
L_eb43: lea ax,[bp-0x4c]
L_eb46: push ax
L_eb47: call crt_fopen
L_eb4a: pop bx
L_eb4b: pop bx
L_eb4c: mov [bp-0x6],ax
L_eb4f: or_load ax,ax
L_eb51: jnz short L_eb5d
L_eb53: lea bx,[0x2b3a]
L_eb57: call ui_error_message
L_eb5a: jmp near L_ecb3
L_eb5d: call cursor_shape_show
L_eb60: mov di,[bp-0x4]
L_eb63: call uart_carrier_ok
L_eb66: or_load ax,ax
L_eb68: jnz short L_eb6d
L_eb6a: jmp near L_eca6
L_eb6d: call keyboard_poll
L_eb70: or_load ax,ax
L_eb72: jz short L_eb9e
L_eb74: call keyboard_read
L_eb77: mov [menu_command_key],ax
L_eb7a: cmp ax,strict word 0x1b
L_eb7d: jnz short L_eb82
L_eb7f: jmp near L_eca6
L_eb82: push ax
L_eb83: call uart_transmit_byte
L_eb86: cmp word [config_duplex],0x0
L_eb8b: jz short L_eb9e
L_eb8d: push word [screen_bottom_row]
L_eb91: sub_load ax,ax
L_eb93: push ax
L_eb94: mov al,[menu_command_key]
L_eb97: push ax
L_eb98: call chat_service_3d94
L_eb9b: add sp,0x6
L_eb9e: cmp word [ascii_recv_idle_timeout],0x0
L_eba3: jz short L_ebd5
L_eba5: cmp word [bp+0x8],0x0
L_eba9: jnz short L_ebd5
L_ebab: sub_load si,si
L_ebad: jmp short L_ebc4
L_ebaf: mov ax,0x1
L_ebb2: push ax
L_ebb3: call uart_available
L_ebb6: mov_load di,ax
L_ebb8: or_load di,di
L_ebba: jnl short L_ebca
L_ebbc: call keyboard_peek
L_ebbf: or_load ax,ax
L_ebc1: jnz short L_eb63
L_ebc3: inc si
L_ebc4: cmp [ascii_recv_idle_timeout],si
L_ebc8: jg short L_ebaf
L_ebca: cmp di,0xffffffffffffffff
L_ebcd: jnz short L_ebda
L_ebcf: call sound_alert_until_key
L_ebd2: jmp near L_eca6
L_ebd5: call uart_receive_byte
L_ebd8: mov_load di,ax
L_ebda: cmp di,0xffffffffffffffff
L_ebdd: jnz short L_ebe2
L_ebdf: jmp near L_ec92
L_ebe2: cmp word [ascii_strip_high_bit],0x0
L_ebe7: jz short L_ebf2
L_ebe9: cmp word [bp+0xa],0x0
L_ebed: jnz short L_ebf2
L_ebef: and di,0x7f
L_ebf2: cmp word [bp+0xa],0x0
L_ebf6: jnz short L_ec00
L_ebf8: mov al,[di-0x2ff6]
L_ebfc: sub_load ah,ah
L_ebfe: mov_load di,ax
L_ec00: cmp di,0xd
L_ec03: jg short L_ec62
L_ec05: cmp word [bp+0xa],0x0
L_ec09: jnz short L_ec62
L_ec0b: or_load di,di
L_ec0d: jnz short L_ec15
L_ec0f: mov byte [bp-0x1],0x0
L_ec13: jmp short L_ec92
L_ec15: cmp di,0xa
L_ec18: jnz short L_ec35
L_ec1a: mov byte [bp-0x1],0x0
L_ec1e: cmp word [ascii_recv_lf_mode],0x1
L_ec23: jz short L_ec92
L_ec25: cmp word [ascii_recv_lf_mode],0x2
L_ec2a: jnz short L_ec66
L_ec2c: push word [bp-0x6]
L_ec2f: call ascii_receive_put_crlf
L_ec32: pop bx
L_ec33: jmp short L_ec92
L_ec35: cmp di,0xd
L_ec38: jnz short L_ec62
L_ec3a: cmp word [bp+0x8],0x0
L_ec3e: jz short L_ec46
L_ec40: cmp byte [bp-0x1],0x0
L_ec44: jnz short L_eca6
L_ec46: mov byte [bp-0x1],0x1
L_ec4a: inc word [bp-0x8]
L_ec4d: push word [bp-0x8]
L_ec50: call ascii_show_line_count
L_ec53: pop bx
L_ec54: cmp word [ascii_recv_cr_mode],0x1
L_ec59: jz short L_ec92
L_ec5b: cmp word [ascii_recv_cr_mode],0x2
L_ec60: jmp short L_ec2a
L_ec62: mov byte [bp-0x1],0x0
L_ec66: push word [bp-0x6]
L_ec69: push di
L_ec6a: call crt_putc
L_ec6d: pop bx
L_ec6e: pop bx
L_ec6f: cmp_load ax,di
L_ec71: jz short L_ec7c
L_ec73: mov bx,[bp-0x6]
L_ec76: test byte [bx+0x6],0x20
L_ec7a: jnz short L_ec9f
L_ec7c: cmp word [bp+0x8],0x0
L_ec80: jnz short L_ec92
L_ec82: push word [screen_bottom_row]
L_ec86: sub_load ax,ax
L_ec88: push ax
L_ec89: mov_load ax,di
L_ec8b: push ax
L_ec8c: call chat_service_3d94
L_ec8f: add sp,0x6
L_ec92: cmp word [uart_rx_count],0x0
L_ec97: jz short L_ec9c
L_ec99: jmp near L_eb9e
L_ec9c: jmp near L_eb63
L_ec9f: lea bx,[0x2b5a]
L_eca3: call ui_error_message
L_eca6: push word [bp-0x6]
L_eca9: call crt_fclose
L_ecac: pop bx
L_ecad: mov ax,[bp-0xa]
L_ecb0: mov [terminal_cr_adds_lf],ax
L_ecb3: pop si
L_ecb4: pop di
L_ecb5: mov_load sp,bp
L_ecb7: pop bp
L_ecb8: ret

ascii_send_file:
        push bp
L_ecba: mov_load bp,sp
L_ecbc: sub sp,0x90
L_ecc0: push di
L_ecc1: push si
L_ecc2: mov ax,[terminal_cr_adds_lf]
L_ecc5: mov [bp-0x8],ax
L_ecc8: sub_load ax,ax
L_ecca: mov [bp-0x6],ax
L_eccd: mov [terminal_cr_adds_lf],ax
L_ecd0: mov ax,0x77e2
L_ecd3: push ax
L_ecd4: push word [bp+0x4]
L_ecd7: call crt_fopen
L_ecda: pop bx
L_ecdb: pop bx
L_ecdc: mov [bp-0x4],ax
L_ecdf: or_load ax,ax
L_ece1: jnz short L_ecf3
L_ece3: lea bx,[0x2b3a]
L_ece7: call ui_error_message
L_ecea: mov word [aspect_failure_flag],0x1
L_ecf0: jmp near L_ef21
L_ecf3: cmp word [status_line_hidden],0x0
L_ecf8: jnz short L_ed02
L_ecfa: mov ax,0x2b10
L_ecfd: push ax
L_ecfe: call ui_status_message
L_ed01: pop bx
L_ed02: mov word [aspect_failure_flag],0x0
L_ed08: cmp word [bp+0x6],0x0
L_ed0c: jnz short L_ed11
L_ed0e: jmp near L_edaa
L_ed11: mov di,[bp-0x4]
L_ed14: call uart_carrier_ok
L_ed17: or_load ax,ax
L_ed19: jnz short L_ed1e
L_ed1b: jmp near L_ef11
L_ed1e: call keyboard_poll
L_ed21: or_load ax,ax
L_ed23: jz short L_ed30
L_ed25: call keyboard_read
L_ed28: cmp ax,strict word 0x1b
L_ed2b: jnz short L_ed30
L_ed2d: jmp near L_ef0b
L_ed30: push di
L_ed31: call crt_getc
L_ed34: pop bx
L_ed35: mov_load si,ax
L_ed37: test byte [di+0x6],0x10
L_ed3b: jz short L_ed40
L_ed3d: jmp near L_ef11
L_ed40: push si
L_ed41: call ascii_send_paced_byte
L_ed44: pop bx
L_ed45: cmp word [ascii_send_echo],0x0
L_ed4a: jz short L_ed61
L_ed4c: push word [screen_bottom_row]
L_ed50: sub_load ax,ax
L_ed52: push ax
L_ed53: mov_load ax,si
L_ed55: push ax
L_ed56: call chat_service_3d94
L_ed59: add sp,0x6
L_ed5c: push si
L_ed5d: call terminal_log_character
L_ed60: pop bx
L_ed61: cmp word [ascii_line_pacing],0x0
L_ed66: jz short L_ed78
L_ed68: cmp si,0xd
L_ed6b: jnz short L_ed78
L_ed6d: mov ax,0x64
L_ed70: imul word [ascii_line_pacing]
L_ed74: push ax
L_ed75: call aspect_end_wait_delay
L_ed78: call ascii_wait_pace_char
L_ed7b: cmp word [uart_rx_count],0x0
L_ed80: jz short L_ed14
L_ed82: call uart_receive_byte
L_ed85: mov_load si,ax
L_ed87: or_load si,si
L_ed89: jz short L_ed7b
L_ed8b: cmp si,0x3
L_ed8e: jnz short L_ed93
L_ed90: jmp near L_ef0b
L_ed93: push word [screen_bottom_row]
L_ed97: sub_load ax,ax
L_ed99: push ax
L_ed9a: mov_load ax,si
L_ed9c: push ax
L_ed9d: call chat_service_3d94
L_eda0: add sp,0x6
L_eda3: push si
L_eda4: call terminal_log_character
L_eda7: pop bx
L_eda8: jmp short L_ed7b
L_edaa: call uart_carrier_ok
L_edad: or_load ax,ax
L_edaf: jz short L_edc7
L_edb1: push word [bp-0x4]
L_edb4: mov ax,0x86
L_edb7: push ax
L_edb8: lea ax,[bp-0x90]
L_edbc: push ax
L_edbd: call crt_fgets
L_edc0: add sp,0x6
L_edc3: or_load ax,ax
L_edc5: jnz short L_edca
L_edc7: jmp near L_ef11
L_edca: call keyboard_poll
L_edcd: or_load ax,ax
L_edcf: jz short L_eddc
L_edd1: call keyboard_read
L_edd4: cmp ax,strict word 0x1b
L_edd7: jnz short L_eddc
L_edd9: jmp near L_ef0b
L_eddc: cmp byte [bp-0x90],0xd
L_ede1: jnz short L_ee06
L_ede3: cmp word [ascii_send_blank_expand],0x0
L_ede8: jz short L_ee06
L_edea: lea ax,[bp-0x90]
L_edee: push ax
L_edef: call crt_strlen
L_edf2: pop bx
L_edf3: cmp ax,strict word 0x3
L_edf6: jnc short L_ee06
L_edf8: mov ax,0x77e5
L_edfb: push ax
L_edfc: lea ax,[bp-0x90]
L_ee00: push ax
L_ee01: call crt_strcpy
L_ee04: pop bx
L_ee05: pop bx
L_ee06: lea di,[bp-0x90]
L_ee0a: jmp near L_eeae
L_ee0d: cmp word [ascii_strip_high_bit],0x0
L_ee12: jz short L_ee17
L_ee14: and byte [di],0x7f
L_ee17: mov al,[di]
L_ee19: cbw
L_ee1a: cmp ax,strict word 0x1a
L_ee1d: jz short L_ee84
L_ee1f: ja short L_ee61
L_ee21: sub al,0x9
L_ee23: jz short L_ee2f
L_ee25: dec al
L_ee27: jz short L_ee4b
L_ee29: sub al,0x3
L_ee2b: jz short L_ee66
L_ee2d: jmp short L_ee61
L_ee2f: cmp word [ascii_send_expand_tabs],0x0
L_ee34: jz short L_ee61
L_ee36: sub_load si,si
L_ee38: mov [bp-0x2],di
L_ee3b: cmp si,0x8
L_ee3e: jnl short L_ee84
L_ee40: mov ax,0x20
L_ee43: push ax
L_ee44: call ascii_send_paced_byte
L_ee47: pop bx
L_ee48: inc si
L_ee49: jmp short L_ee3b
L_ee4b: cmp word [ascii_send_lf_mode],0x1
L_ee50: jz short L_ee84
L_ee52: cmp word [ascii_send_lf_mode],0x2
L_ee57: jnz short L_ee61
L_ee59: mov ax,0xd
L_ee5c: push ax
L_ee5d: call ascii_send_paced_byte
L_ee60: pop bx
L_ee61: mov al,[di]
L_ee63: cbw
L_ee64: jmp short L_ee7f
L_ee66: cmp word [ascii_send_cr_mode],0x1
L_ee6b: jz short L_ee84
L_ee6d: mov al,[di]
L_ee6f: cbw
L_ee70: push ax
L_ee71: call ascii_send_paced_byte
L_ee74: pop bx
L_ee75: cmp word [ascii_send_cr_mode],0x2
L_ee7a: jnz short L_ee84
L_ee7c: mov ax,0xa
L_ee7f: push ax
L_ee80: call ascii_send_paced_byte
L_ee83: pop bx
L_ee84: cmp word [ascii_send_echo],0x0
L_ee89: jz short L_eead
L_ee8b: cmp byte [di],0x1a
L_ee8e: jz short L_eead
L_ee90: cmp byte [di],0x1b
L_ee93: jz short L_eead
L_ee95: push word [screen_bottom_row]
L_ee99: sub_load ax,ax
L_ee9b: push ax
L_ee9c: mov al,[di]
L_ee9e: push ax
L_ee9f: call chat_service_3d94
L_eea2: add sp,0x6
L_eea5: mov al,[di]
L_eea7: cbw
L_eea8: push ax
L_eea9: call terminal_log_character
L_eeac: pop bx
L_eead: inc di
L_eeae: cmp byte [di],0x0
L_eeb1: jz short L_eeb6
L_eeb3: jmp near L_ee0d
L_eeb6: inc word [bp-0x6]
L_eeb9: push word [bp-0x6]
L_eebc: call ascii_show_line_count
L_eebf: pop bx
L_eec0: cmp byte [bp-0x90],0x1a
L_eec5: jz short L_ef11
L_eec7: cmp word [ascii_line_pacing],0x0
L_eecc: jz short L_eed9
L_eece: mov ax,0x64
L_eed1: imul word [ascii_line_pacing]
L_eed5: push ax
L_eed6: call aspect_end_wait_delay
L_eed9: call ascii_wait_pace_char
L_eedc: cmp word [uart_rx_count],0x0
L_eee1: jnz short L_eee6
L_eee3: jmp near L_edaa
L_eee6: call uart_receive_byte
L_eee9: mov_load si,ax
L_eeeb: or_load si,si
L_eeed: jz short L_eedc
L_eeef: cmp si,0x3
L_eef2: jz short L_ef0b
L_eef4: push word [screen_bottom_row]
L_eef8: sub_load ax,ax
L_eefa: push ax
L_eefb: mov_load ax,si
L_eefd: push ax
L_eefe: call chat_service_3d94
L_ef01: add sp,0x6
L_ef04: push si
L_ef05: call terminal_log_character
L_ef08: pop bx
L_ef09: jmp short L_eedc
L_ef0b: mov word [aspect_failure_flag],0x1
L_ef11: mov ax,[bp-0x8]
L_ef14: mov [terminal_cr_adds_lf],ax
L_ef17: push word [bp-0x4]
L_ef1a: call crt_fclose
L_ef1d: pop bx
L_ef1e: call sound_alert_until_key
L_ef21: pop si
L_ef22: pop di
L_ef23: mov_load sp,bp
L_ef25: pop bp
L_ef26: ret

ascii_wait_pace_char:
        push si
L_ef28: cmp word [ascii_pace_char],0x0
L_ef2d: jz short L_ef62
L_ef2f: cmp word [uart_rx_count],0x0
L_ef34: jz short L_ef5a
L_ef36: call uart_receive_byte
L_ef39: mov_load si,ax
L_ef3b: or_load si,si
L_ef3d: jz short L_ef2f
L_ef3f: push word [screen_bottom_row]
L_ef43: sub_load ax,ax
L_ef45: push ax
L_ef46: mov_load ax,si
L_ef48: push ax
L_ef49: call chat_service_3d94
L_ef4c: add sp,0x6
L_ef4f: cmp [ascii_pace_char],si
L_ef53: jz short L_ef62
L_ef55: push si
L_ef56: call terminal_log_character
L_ef59: pop bx
L_ef5a: call keyboard_peek
L_ef5d: cmp ax,0x11b
L_ef60: jnz short L_ef2f
L_ef62: pop si
L_ef63: ret

ascii_char_pacing_delay:
        cmp word [ascii_char_pacing],0x0
L_ef69: jz short L_ef72
L_ef6b: push word [ascii_char_pacing]
L_ef6f: call aspect_end_wait_delay
L_ef72: ret

ascii_receive_put_crlf:
        push bp
L_ef74: mov_load bp,sp
L_ef76: push word [bp+0x4]
L_ef79: mov ax,0xd
L_ef7c: push ax
L_ef7d: call crt_putc
L_ef80: pop bx
L_ef81: pop bx
L_ef82: push word [bp+0x4]
L_ef85: mov ax,0xa
L_ef88: push ax
L_ef89: call crt_putc
L_ef8c: pop bx
L_ef8d: pop bx
L_ef8e: push word [screen_bottom_row]
L_ef92: sub_load ax,ax
L_ef94: push ax
L_ef95: mov cl,0xd
L_ef97: push cx
L_ef98: call chat_service_3d94
L_ef9b: mov_load sp,bp
L_ef9d: push word [screen_bottom_row]
L_efa1: sub_load ax,ax
L_efa3: push ax
L_efa4: mov al,0xa
L_efa6: push ax
L_efa7: call chat_service_3d94
L_efaa: mov_load sp,bp
L_efac: pop bp
L_efad: ret

ascii_show_line_count:
        push bp
L_efaf: mov_load bp,sp
L_efb1: cmp word [status_line_hidden],0x0
L_efb6: jnz short L_efca
L_efb8: push word [bp+0x4]
L_efbb: mov ax,0x2b4e
L_efbe: push ax
L_efbf: push word [0x1f6c]
L_efc3: push word [0x7a84]
L_efc7: call ui_printf
L_efca: mov_load sp,bp
L_efcc: pop bp
L_efcd: ret

ascii_send_paced_byte:
        push bp
L_efcf: mov_load bp,sp
L_efd1: push word [bp+0x4]
L_efd4: call uart_transmit_byte
L_efd7: call ascii_char_pacing_delay
L_efda: mov_load sp,bp
L_efdc: pop bp
L_efdd: ret

setup_line_settings_popup:
        push bp
L_efdf: mov_load bp,sp
L_efe1: sub sp,0x8
L_efe4: push di
L_efe5: push si
L_efe6: mov word [help_context],0x12
L_efec: mov ax,0x3316
L_efef: push ax
L_eff0: call ui_window_save
L_eff3: pop bx
L_eff4: mov_load di,ax
L_eff6: mov [bp-0x6],dx
L_eff9: call setup_show_line_settings
L_effc: mov ax,0x24e6
L_efff: push ax
L_f000: call ui_draw_label_table
L_f003: push word [0x24de]
L_f007: call ui_status_message
L_f00a: pop bx
L_f00b: mov ax,0x12
L_f00e: push ax
L_f00f: mov ax,0x43
L_f012: push ax
L_f013: call screen_cursor_pack
L_f016: call cursor_shape_show
L_f019: call keyboard_read
L_f01c: mov_load si,ax
L_f01e: cmp si,0x1b
L_f021: jz short L_f045
L_f023: cmp si,0x1f00
L_f027: jz short L_f033
L_f029: push si
L_f02a: call setup_line_apply_selector
L_f02d: pop bx
L_f02e: call setup_show_line_settings
L_f031: jmp short L_f019
L_f033: mov ax,0x1243
L_f036: push ax
L_f037: push word [0x1f68]
L_f03b: push word [0x24e0]
L_f03f: call ui_write_string
L_f042: call setup_save_line_settings
L_f045: call directory_dial_reconfigure
L_f048: push word [bp-0x6]
L_f04b: push di
L_f04c: mov ax,0x3316
L_f04f: push ax
L_f050: call ui_window_restore
L_f053: add sp,0x6
L_f056: pop si
L_f057: pop di
L_f058: mov_load sp,bp
L_f05a: pop bp
L_f05b: ret

SECTION rf1fa start=1816 vstart=0xf1fa

setup_show_line_settings:
        push bp
L_f1fb: mov_load bp,sp
L_f1fd: sub sp,0x2
L_f200: mov ax,[config_parity]
L_f203: or_load ax,ax
L_f205: jz short L_f215
L_f207: dec ax
L_f208: jz short L_f21b
L_f20a: dec ax
L_f20b: jz short L_f221
L_f20d: dec ax
L_f20e: jz short L_f227
L_f210: dec ax
L_f211: jz short L_f22d
L_f213: jmp short L_f231
L_f215: mov byte [bp-0x1],0x4e
L_f219: jmp short L_f231
L_f21b: mov byte [bp-0x1],0x4f
L_f21f: jmp short L_f231
L_f221: mov byte [bp-0x1],0x45
L_f225: jmp short L_f231
L_f227: mov byte [bp-0x1],0x4d
L_f22b: jmp short L_f231
L_f22d: mov byte [bp-0x1],0x53
L_f231: mov ax,[config_port_index]
L_f234: inc ax
L_f235: push ax
L_f236: push word [config_stop_bits]
L_f23a: push word [config_data_bits]
L_f23e: mov al,[bp-0x1]
L_f241: cbw
L_f242: push ax
L_f243: mov bx,[config_baud_index]
L_f247: shl bx,1
L_f249: push word [bx+0x29de]
L_f24d: push word [0x24e4]
L_f251: push word [0x1f6a]
L_f255: mov ax,0x31f
L_f258: push ax
L_f259: call ui_printf
L_f25c: mov_load sp,bp
L_f25e: pop bp
L_f25f: ret

setup_save_line_settings:
        push si
L_f261: mov ax,0x77ea
L_f264: push ax
L_f265: mov ax,0x5ec0
L_f268: push ax
L_f269: call crt_fopen
L_f26c: pop bx
L_f26d: pop bx
L_f26e: mov_load si,ax
L_f270: or_load si,si
L_f272: jz short L_f28e
L_f274: push si
L_f275: mov ax,0x1
L_f278: push ax
L_f279: mov ax,0xa
L_f27c: push ax
L_f27d: mov ax,0x1b84
L_f280: push ax
L_f281: call crt_fwrite
L_f284: add sp,0x8
L_f287: push si
L_f288: call crt_fclose
L_f28b: pop bx
L_f28c: pop si
L_f28d: ret
L_f28e: mov bx,[0x24e2]
L_f292: call ui_error_message
L_f295: pop si
L_f296: ret
; bytes REA does not decode as code
L_f297: db 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
