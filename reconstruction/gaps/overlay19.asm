; Recovered PCPlus 2.01 overlay 19: ranges no named module covers yet.
; Not original source: an exact, editable re-expression of original PCPlus 2.01
; bytes (SHA-256 6401ccfddaf3aa5fe923ddeb5a76423b9216880dff6be2891e38ffcce8716904). Each SECTION holds one range at its original address;
; the flat output is the ranges concatenated. Calls between sections use labels;
; ext_XXXX are unnamed services outside every range.
BITS 16
CPU 8086
%define directory_dial_reconfigure 0x03a7
%define csi_reset_terminal 0x20a4
%define terminal_reset_cursor_default 0x2518
%define terminal_reset_geometry_forced 0x280a
%define program_service_2eaa 0x2eaa
%define translation_table_load 0x35d7
%define translation_table_identity 0x3608
%define terminal_reset_underline_default 0x40c9
%define terminal_reset_underline_configured 0x40df
%define keyboard_service_46ba 0x46ba
%define aspect_console_decode 0x4934
%define aspect_dispatch_read 0x4cb4
%define aspect_string_error 0x4efb
%define display_geometry 0x6d1a
%define keyboard_set_typematic 0x78a2
%define crt_strcpy 0x8268
%define crt_memmove 0x85b4
%define crt_strlen 0x8d18
%define line_port_quiesce 0xadba
%define aspect_operand_read_integer 0xdc48
%define aspect_operand_read_long 0xdcc1
%define aspect_string_bounded_integer 0xdd68
%define aspect_set_decimal_integer 0xdda7
%define aspect_string_byte_operand 0xdde3
%define aspect_read_ascii_operand 0xddee
%define aspect_set_printable_integer 0xddf9
%define aspect_read_length_operand 0xde11
%define aspect_string_store_integer 0xde3a
%define aspect_long_var_address 0xde92
%define aspect_read_string_operand 0xdf04
%define aspect_string_store_result 0xe0cc
%define aspect_read_option_present 0xe0e4
%define aspect_set_boolean 0xe6bb
%define config_port_index 0x1b84 ; DS global
%define config_baud_index 0x1b86 ; DS global
%define config_parity 0x1b88 ; DS global
%define config_stop_bits 0x1b8a ; DS global
%define config_data_bits 0x1b8c ; DS global
%define dial_redial_pause 0x1b90 ; DS global
%define dial_cancel_char 0x1b96 ; DS global
%define transfer_flow_gate 0x1d1e ; DS global
%define terminal_cr_adds_lf 0x1d24 ; DS global
%define config_wide_terminal 0x1d2e ; DS global
%define terminal_attr_normal 0x1d32 ; DS global
%define terminal_attr_bold 0x1d34 ; DS global
%define terminal_attr_dim 0x1d36 ; DS global
%define terminal_attr_reverse 0x1d38 ; DS global
%define terminal_attr_underline 0x1d3a ; DS global
%define config_alarm_time 0x1d42 ; DS global
%define status_line_hidden 0x1d46 ; DS global
%define config_redisplay_bytes 0x1d4a ; DS global
%define translation_mode 0x1d64 ; DS global
%define host_idle_timeout_minutes 0x1e18 ; DS global
%define host_new_user_transfers 0x1e1c ; DS global
%define ascii_char_pacing 0x1f8c ; DS global
%define ascii_pace_char 0x1f8e ; DS global
%define ascii_line_pacing 0x1f90 ; DS global
%define ascii_recv_idle_timeout 0x1f9c ; DS global
%define kermit_packet_size 0x1f9e ; DS global
%define config_zm_window 0x1fb8 ; DS global
%define mouse_scale_x 0x2068 ; DS global
%define mouse_scale_y 0x206a ; DS global
%define clipboard_separator 0x206e ; DS global
%define status_line_mode_configured 0x3252 ; DS global
%define transfer_protocol 0x3996 ; DS global
%define translation_receive_mask 0x8e22 ; DS global
%define screen_erase_attribute 0xd008 ; DS global
%define aspect_abort_state 0xe378 ; DS global
%define aspect_float_decimals 0xe386 ; DS global
%include "encodings.inc"
%include "lift.inc"

SECTION re672 start=0 vstart=0xe672

aspect_set_ascii_dispatch:
        call aspect_dispatch_read
L_e675: mov_load bx,ax
L_e677: shl bx,1
L_e679: call word near [bx+0x4e74]
L_e67d: ret

aspect_set_host_dispatch:
        call aspect_dispatch_read
L_e681: mov_load bx,ax
L_e683: shl bx,1
L_e685: call word near [bx+0x4e46]
L_e689: ret

aspect_set_kermit_dispatch:
        call aspect_dispatch_read
L_e68d: mov_load bx,ax
L_e68f: shl bx,1
L_e691: call word near [bx+0x4e8c]
L_e695: ret

aspect_set_modem_dispatch:
        push si
L_e697: call aspect_dispatch_read
L_e69a: mov_load si,ax
L_e69c: cmp si,0xb
L_e69f: jnl short L_e6a7
L_e6a1: push si
L_e6a2: call aspect_set_modem_response
L_e6a5: pop si
L_e6a6: ret
L_e6a7: shl si,1
L_e6a9: call word near [si+0x4e44]
L_e6ad: pop si
L_e6ae: ret

aspect_set_zmodem_dispatch:
        call aspect_dispatch_read
L_e6b2: mov_load bx,ax
L_e6b4: shl bx,1
L_e6b6: call word near [bx+0x4ea0]
L_e6ba: ret

SECTION re6dd start=73 vstart=0xe6dd

aspect_set_directory_path:
        push bp
L_e6de: mov_load bp,sp
L_e6e0: push di
L_e6e1: push si
L_e6e2: mov si,[bp+0x6]
L_e6e5: push si
L_e6e6: push word [bp+0x4]
L_e6e9: call aspect_set_string_field
L_e6ec: cmp word [0xe38e],0x0
L_e6f1: jnz short L_e722
L_e6f3: push si
L_e6f4: call crt_strlen
L_e6f7: pop bx
L_e6f8: mov_load di,ax
L_e6fa: or_load di,di
L_e6fc: jz short L_e722
L_e6fe: mov ax,[bp+0x4]
L_e701: dec ax
L_e702: cmp_load ax,di
L_e704: jna short L_e722
L_e706: lea ax,[di-0x1]
L_e709: add_load si,ax
L_e70b: cmp byte [si],0x5c
L_e70e: jz short L_e722
L_e710: cmp byte [si],0x3a
L_e713: jz short L_e722
L_e715: mov ax,0x77ca
L_e718: push ax
L_e719: lea ax,[si+0x1]
L_e71c: push ax
L_e71d: call crt_strcpy
L_e720: pop bx
L_e721: pop bx
L_e722: pop si
L_e723: pop di
L_e724: mov_load sp,bp
L_e726: pop bp
L_e727: ret word 0x4

aspect_set_string_field:
        push bp
L_e72b: mov_load bp,sp
L_e72d: push di
L_e72e: push si
L_e72f: cmp word [0xe38e],0x0
L_e734: jnz short L_e764
L_e736: call aspect_read_string_operand
L_e739: mov_load di,ax
L_e73b: push di
L_e73c: call crt_strlen
L_e73f: pop bx
L_e740: cmp ax,[bp+0x4]
L_e743: jna short L_e74c
L_e745: mov ax,0x3
L_e748: push ax
L_e749: call aspect_string_error
L_e74c: push word [bp+0x4]
L_e74f: push di
L_e750: push word [bp+0x6]
L_e753: call crt_memmove
L_e756: add sp,0x6
L_e759: mov bx,[bp+0x4]
L_e75c: mov si,[bp+0x6]
L_e75f: mov byte [bx+si],0x0
L_e762: jmp short L_e76a
L_e764: push word [bp+0x6]
L_e767: call aspect_string_store_result
L_e76a: pop si
L_e76b: pop di
L_e76c: mov_load sp,bp
L_e76e: pop bp
L_e76f: ret word 0x4

aspect_set_external_protocol:
        push bp
L_e773: mov_load bp,sp
L_e775: mov ax,0x9
L_e778: imul word [bp+0x4]
L_e77b: add ax,0x1fbc
L_e77e: push ax
L_e77f: mov ax,0x8
L_e782: push ax
L_e783: call aspect_set_string_field
L_e786: mov ax,[bp+0x4]
L_e789: shl ax,1
L_e78b: add ax,0x2038
L_e78e: push ax
L_e78f: call aspect_set_boolean
L_e792: mov_load sp,bp
L_e794: pop bp
L_e795: ret word 0x2

aspect_set_mouse_scale:
        push bp
L_e799: mov_load bp,sp
L_e79b: cmp word [0xe38e],0x0
L_e7a0: jnz short L_e7c0
L_e7a2: mov ax,0x1
L_e7a5: push ax
L_e7a6: mov ax,0x3e7
L_e7a9: push ax
L_e7aa: call aspect_string_bounded_integer
L_e7ad: mov bx,[bp+0x4]
L_e7b0: mov [bx],ax
L_e7b2: mov ax,[mouse_scale_x]
L_e7b5: mov [0x7a50],ax
L_e7b8: mov ax,[mouse_scale_y]
L_e7bb: mov [0x7a52],ax
L_e7be: jmp short L_e7c8
L_e7c0: mov bx,[bp+0x4]
L_e7c3: push word [bx]
L_e7c5: call aspect_string_store_integer
L_e7c8: mov_load sp,bp
L_e7ca: pop bp
L_e7cb: ret word 0x2

aspect_set_abortdl:
        mov ax,0x2040
L_e7d1: push ax
L_e7d2: call aspect_set_boolean
L_e7d5: ret

aspect_set_alarm:
        mov ax,0x1d40
L_e7d9: push ax
L_e7da: call aspect_set_boolean
L_e7dd: ret

aspect_set_ansi8bit:
        mov ax,0x1d30
L_e7e1: push ax
L_e7e2: call aspect_set_boolean
L_e7e5: ret

aspect_set_aspdebug:
        mov ax,0xe384
L_e7e9: push ax
L_e7ea: call aspect_set_boolean
L_e7ed: ret

aspect_set_atime:
        cmp word [0xe38e],0x0
L_e7f3: jnz short L_e800
L_e7f5: mov ax,0x4
L_e7f8: push ax
L_e7f9: call aspect_set_decimal_integer
L_e7fc: mov [config_alarm_time],ax
L_e7ff: ret
L_e800: push word [config_alarm_time]
L_e804: call aspect_string_store_integer
L_e807: ret

aspect_set_backspace:
        cmp word [0xe38e],0x0
L_e80d: jnz short L_e816
L_e80f: call aspect_dispatch_read
L_e812: mov [0x1d26],al
L_e815: ret
L_e816: mov al,[0x1d26]
L_e819: cbw
L_e81a: push ax
L_e81b: call aspect_string_store_integer
L_e81e: ret

aspect_set_baud:
        push bp
L_e820: mov_load bp,sp
L_e822: sub sp,0x4
L_e825: push di
L_e826: push si
L_e827: cmp word [0xe38e],0x0
L_e82c: jnz short L_e875
L_e82e: call aspect_operand_read_long
L_e831: mov [bp-0x4],ax
L_e834: mov [bp-0x2],dx
L_e837: sub_load di,di
L_e839: mov si,0x3270
L_e83c: jmp short L_e851
L_e83e: mov ax,[si]
L_e840: mov dx,[si+0x2]
L_e843: cmp [bp-0x4],ax
L_e846: jnz short L_e84d
L_e848: cmp [bp-0x2],dx
L_e84b: jz short L_e857
L_e84d: add si,0x4
L_e850: inc di
L_e851: cmp si,0x3294
L_e855: jc short L_e83e
L_e857: cmp di,0x9
L_e85a: jnl short L_e865
L_e85c: mov [config_baud_index],di
L_e860: call directory_dial_reconfigure
L_e863: jmp short L_e88f
L_e865: cmp word [0xe37c],0x0
L_e86a: jz short L_e88f
L_e86c: mov ax,0x1
L_e86f: push ax
L_e870: call aspect_string_error
L_e873: jmp short L_e88f
L_e875: call aspect_long_var_address
L_e878: mov_load si,ax
L_e87a: mov bx,[config_baud_index]
L_e87e: shl bx,1
L_e880: shl bx,1
L_e882: mov ax,[bx+0x3270]
L_e886: mov dx,[bx+0x3272]
L_e88a: mov [si],ax
L_e88c: mov [si+0x2],dx
L_e88f: pop si
L_e890: pop di
L_e891: mov_load sp,bp
L_e893: pop bp
L_e894: ret

aspect_set_blockcur:
        mov ax,0x1d48
L_e898: push ax
L_e899: call aspect_set_boolean
L_e89c: cmp word [0xe38e],0x0
L_e8a1: jnz short L_e8a6
L_e8a3: call terminal_reset_cursor_default
L_e8a6: ret

SECTION re8bd start=531 vstart=0xe8bd

aspect_set_callog:
        mov ax,0x1d6a
L_e8c0: push ax
L_e8c1: call aspect_set_boolean
L_e8c4: ret

aspect_set_cdinxfer:
        mov ax,0x206c
L_e8c8: push ax
L_e8c9: call aspect_set_boolean
L_e8cc: ret

aspect_set_chatmode:
        cmp word [0xe38e],0x0
L_e8d2: jnz short L_e8db
L_e8d4: call aspect_dispatch_read
L_e8d7: mov [0x1d76],al
L_e8da: ret
L_e8db: mov al,[0x1d76]
L_e8de: cbw
L_e8df: push ax
L_e8e0: call aspect_string_store_integer
L_e8e3: ret

aspect_set_clipchar:
        cmp word [0xe38e],0x0
L_e8e9: jnz short L_e8f2
L_e8eb: call aspect_string_byte_operand
L_e8ee: mov [clipboard_separator],ax
L_e8f1: ret
L_e8f2: push word [clipboard_separator]
L_e8f6: call aspect_string_store_integer
L_e8f9: ret

aspect_set_cr:
        cmp word [0xe38e],0x0
L_e8ff: jnz short L_e914
L_e901: call aspect_dispatch_read
L_e904: cmp ax,strict word 0x2
L_e907: jnz short L_e90e
L_e909: mov ax,0x1
L_e90c: jmp short L_e910
L_e90e: sub_load ax,ax
L_e910: mov [terminal_cr_adds_lf],ax
L_e913: ret
L_e914: push word [terminal_cr_adds_lf]
L_e918: call aspect_string_store_integer
L_e91b: ret

aspect_set_databits:
        cmp word [0xe38e],0x0
L_e921: jnz short L_e935
L_e923: mov ax,0x7
L_e926: push ax
L_e927: mov ax,0x8
L_e92a: push ax
L_e92b: call aspect_string_bounded_integer
L_e92e: mov [config_data_bits],ax
L_e931: call directory_dial_reconfigure
L_e934: ret
L_e935: push word [config_data_bits]
L_e939: call aspect_string_store_integer
L_e93c: ret

aspect_set_decimal:
        cmp word [0xe38e],0x0
L_e942: jnz short L_e94b
L_e944: call aspect_read_length_operand
L_e947: mov [aspect_float_decimals],ax
L_e94a: ret
L_e94b: push word [aspect_float_decimals]
L_e94f: call aspect_string_store_integer
L_e952: ret

SECTION re95b start=681 vstart=0xe95b

aspect_set_dldir:
        mov ax,0x1ea0
L_e95e: push ax
L_e95f: mov ax,0x40
L_e962: push ax
L_e963: call aspect_set_directory_path
L_e966: ret

aspect_set_dlxproto1:
        mov ax,0x2007
L_e96a: push ax
L_e96b: mov ax,0xf
L_e96e: push ax
L_e96f: call aspect_set_string_field
L_e972: ret

aspect_set_dlxproto2:
        mov ax,0x2017
L_e976: push ax
L_e977: mov ax,0xf
L_e97a: push ax
L_e97b: call aspect_set_string_field
L_e97e: ret

aspect_set_dlxproto3:
        mov ax,0x2027
L_e982: push ax
L_e983: mov ax,0xf
L_e986: push ax
L_e987: call aspect_set_string_field
L_e98a: ret

aspect_set_dropdtr:
        mov ax,0x1d72
L_e98e: push ax
L_e98f: call aspect_set_boolean
L_e992: ret

SECTION re99b start=737 vstart=0xe99b

aspect_set_editor:
        mov ax,0x1f22
L_e99e: push ax
L_e99f: mov ax,0x40
L_e9a2: push ax
L_e9a3: call aspect_set_string_field
L_e9a6: ret

aspect_set_emulation:
        mov ax,0x1d18
L_e9aa: push ax
L_e9ab: call aspect_set_boolean
L_e9ae: cmp word [0xe38e],0x0
L_e9b3: jnz short L_e9bd
L_e9b5: mov ax,0x1
L_e9b8: push ax
L_e9b9: call csi_reset_terminal
L_e9bc: pop bx
L_e9bd: ret

aspect_set_enq:
        mov ax,0x1d2a
L_e9c1: push ax
L_e9c2: call aspect_set_boolean
L_e9c5: ret

aspect_set_exitcdhigh:
        mov ax,0x1d5e
L_e9c9: push ax
L_e9ca: call aspect_set_boolean
L_e9cd: ret

aspect_set_explode:
        mov ax,0x1d3c
L_e9d1: push ax
L_e9d2: call aspect_set_boolean
L_e9d5: cmp word [0xe38e],0x0
L_e9da: jnz short L_e9e2
L_e9dc: mov ax,[0x1d3c]
L_e9df: mov [0x7a94],ax
L_e9e2: ret

aspect_set_extproto1:
        sub_load ax,ax
L_e9e5: push ax
L_e9e6: call aspect_set_external_protocol
L_e9e9: ret

aspect_set_extproto2:
        mov ax,0x1
L_e9ed: push ax
L_e9ee: call aspect_set_external_protocol
L_e9f1: ret

aspect_set_extproto3:
        mov ax,0x2
L_e9f5: push ax
L_e9f6: call aspect_set_external_protocol
L_e9f9: ret

aspect_set_fastkbd:
        mov ax,0x1d60
L_e9fd: push ax
L_e9fe: call aspect_set_boolean
L_ea01: cmp word [0xe38e],0x0
L_ea06: jnz short L_ea13
L_ea08: cmp word [0x1d60],0x1
L_ea0d: sbb_load ax,ax
L_ea0f: push ax
L_ea10: call keyboard_set_typematic
L_ea13: ret

SECTION rea24 start=858 vstart=0xea24

aspect_set_fnlookup:
        mov ax,0x1d6c
L_ea27: push ax
L_ea28: call aspect_set_boolean
L_ea2b: ret

aspect_set_hardflow:
        mov ax,0x1d1e
L_ea2f: push ax
L_ea30: call aspect_set_boolean
L_ea33: cmp word [0xe38e],0x0
L_ea38: jnz short L_ea40
L_ea3a: mov ax,[transfer_flow_gate]
L_ea3d: mov [0x3356],ax
L_ea40: ret

aspect_set_insmode:
        mov ax,0x372c
L_ea44: push ax
L_ea45: call aspect_set_boolean
L_ea48: ret

SECTION rea51 start=895 vstart=0xea51

aspect_set_logfile:
        mov ax,0x1e1e
L_ea54: push ax
L_ea55: mov ax,0x40
L_ea58: push ax
L_ea59: call aspect_set_string_field
L_ea5c: ret

aspect_set_mousex:
        mov ax,0x2068
L_ea60: push ax
L_ea61: call aspect_set_mouse_scale
L_ea64: ret

aspect_set_mousey:
        mov ax,0x206a
L_ea68: push ax
L_ea69: call aspect_set_mouse_scale
L_ea6c: ret

SECTION rea75 start=923 vstart=0xea75

aspect_set_pulldnkey:
        cmp word [0xe38e],0x0
L_ea7a: jnz short L_ea83
L_ea7c: call aspect_set_printable_integer
L_ea7f: mov [0x1d70],al
L_ea82: ret
L_ea83: mov al,[0x1d70]
L_ea86: cbw
L_ea87: push ax
L_ea88: call aspect_string_store_integer
L_ea8b: ret

aspect_set_pulldnmenu:
        mov ax,0x1d6e
L_ea8f: push ax
L_ea90: call aspect_set_boolean
L_ea93: ret

aspect_set_parity:
        cmp word [0xe38e],0x0
L_ea99: jnz short L_eaa5
L_ea9b: call aspect_dispatch_read
L_ea9e: mov [config_parity],ax
L_eaa1: call directory_dial_reconfigure
L_eaa4: ret
L_eaa5: push word [config_parity]
L_eaa9: call aspect_string_store_integer
L_eaac: ret

SECTION reac4 start=979 vstart=0xeac4

aspect_set_port:
        cmp word [0xe38e],0x0
L_eac9: jnz short L_eb07
L_eacb: call line_port_quiesce
L_eace: call aspect_dispatch_read
L_ead1: mov [config_port_index],ax
L_ead4: call aspect_read_option_present
L_ead7: or_load ax,ax
L_ead9: jz short L_eb03
L_eadb: call aspect_operand_read_integer
L_eade: mov bx,[config_port_index]
L_eae2: shl bx,1
L_eae4: mov [bx+0x1cf8],ax
L_eae8: call aspect_read_option_present
L_eaeb: or_load ax,ax
L_eaed: jz short L_eb03
L_eaef: sub_load ax,ax
L_eaf1: push ax
L_eaf2: mov ax,0x7
L_eaf5: push ax
L_eaf6: call aspect_string_bounded_integer
L_eaf9: mov bx,[config_port_index]
L_eafd: shl bx,1
L_eaff: mov [bx+0x1d08],ax
L_eb03: call directory_dial_reconfigure
L_eb06: ret
L_eb07: mov ax,[config_port_index]
L_eb0a: inc ax
L_eb0b: push ax
L_eb0c: call aspect_string_store_integer
L_eb0f: call aspect_read_option_present
L_eb12: or_load ax,ax
L_eb14: jz short L_eb37
L_eb16: mov bx,[config_port_index]
L_eb1a: shl bx,1
L_eb1c: push word [bx+0x1cf8]
L_eb20: call aspect_string_store_integer
L_eb23: call aspect_read_option_present
L_eb26: or_load ax,ax
L_eb28: jz short L_eb37
L_eb2a: mov bx,[config_port_index]
L_eb2e: shl bx,1
L_eb30: push word [bx+0x1d08]
L_eb34: call aspect_string_store_integer
L_eb37: ret

aspect_set_protect:
        mov ax,0x3734
L_eb3b: push ax
L_eb3c: call aspect_set_boolean
L_eb3f: ret

aspect_set_protocol:
        cmp word [0xe38e],0x0
L_eb45: jnz short L_eb59
L_eb47: call aspect_dispatch_read
L_eb4a: mov cx,0x6
L_eb4d: imul cx
L_eb4f: mov_load bx,ax
L_eb51: mov ax,[bx+0x4ddc]
L_eb55: mov [transfer_protocol],ax
L_eb58: ret
L_eb59: mov ax,0x6
L_eb5c: imul word [transfer_protocol]
L_eb60: mov_load bx,ax
L_eb62: push word [bx+0x4dd8]
L_eb66: call aspect_string_store_integer
L_eb69: ret

aspect_set_prtname:
        mov ax,0x1d50
L_eb6d: push ax
L_eb6e: mov ax,0xc
L_eb71: push ax
L_eb72: call aspect_set_string_field
L_eb75: ret

aspect_set_rangechk:
        mov ax,0xe37c
L_eb79: push ax
L_eb7a: call aspect_set_boolean
L_eb7d: ret

aspect_set_redisplay:
        cmp word [0xe38e],0x0
L_eb83: jnz short L_eb98
L_eb85: mov ax,0x1
L_eb88: push ax
L_eb89: mov ax,0x3f
L_eb8c: push ax
L_eb8d: call aspect_string_bounded_integer
L_eb90: mov cl,0xa
L_eb92: shl ax,cl
L_eb94: mov [config_redisplay_bytes],ax
L_eb97: ret
L_eb98: mov cl,0xa
L_eb9a: mov ax,[config_redisplay_bytes]
L_eb9d: shr ax,cl
L_eb9f: push ax
L_eba0: call aspect_string_store_integer
L_eba3: ret

aspect_set_relaxed:
        mov ax,0x203e
L_eba7: push ax
L_eba8: call aspect_set_boolean
L_ebab: ret

aspect_set_remotecmd:
        mov ax,0x1d62
L_ebaf: push ax
L_ebb0: call aspect_set_boolean
L_ebb3: ret

SECTION rebbc start=1219 vstart=0xebbc

aspect_set_screen:
        push bp
L_ebbd: mov_load bp,sp
L_ebbf: sub sp,0x2
L_ebc2: cmp word [0xe38e],0x0
L_ebc7: jz short L_ebcf
L_ebc9: mov ax,[status_line_mode_configured]
L_ebcc: mov [bp-0x2],ax
L_ebcf: lea ax,[bp-0x2]
L_ebd2: push ax
L_ebd3: call aspect_set_boolean
L_ebd6: cmp word [0xe38e],0x0
L_ebdb: jnz short L_ebea
L_ebdd: sub_load ax,ax
L_ebdf: push ax
L_ebe0: push word [0x1d4e]
L_ebe4: push word [bp-0x2]
L_ebe7: call program_service_2eaa
L_ebea: mov_load sp,bp
L_ebec: pop bp
L_ebed: ret

aspect_set_scroll:
        mov ax,0x1d22
L_ebf1: push ax
L_ebf2: call aspect_set_boolean
L_ebf5: ret

aspect_set_snapshot:
        mov ax,0x1e5f
L_ebf9: push ax
L_ebfa: mov ax,0x40
L_ebfd: push ax
L_ebfe: call aspect_set_string_field
L_ec01: ret

aspect_set_snow:
        mov ax,0x1d44
L_ec05: push ax
L_ec06: call aspect_set_boolean
L_ec09: cmp word [0xe38e],0x0
L_ec0e: jnz short L_ec19
L_ec10: mov ax,[0x1d44]
L_ec13: mov [0x7a92],ax
L_ec16: call display_geometry
L_ec19: ret

aspect_set_softflow:
        mov ax,0x1d1c
L_ec1d: push ax
L_ec1e: call aspect_set_boolean
L_ec21: cmp word [0xe38e],0x0
L_ec26: jnz short L_ec2e
L_ec28: mov ax,[0x1d1c]
L_ec2b: mov [0x3354],ax
L_ec2e: ret

aspect_set_sound:
        mov ax,0x1d3e
L_ec32: push ax
L_ec33: call aspect_set_boolean
L_ec36: ret

aspect_set_statline:
        cmp word [0xe38e],0x0
L_ec3c: jnz short L_ec48
L_ec3e: call aspect_dispatch_read
L_ec41: mov [status_line_hidden],ax
L_ec44: call keyboard_service_46ba
L_ec47: ret
L_ec48: cmp word [status_line_hidden],0x1
L_ec4d: sbb_load ax,ax
L_ec4f: neg ax
L_ec51: push ax
L_ec52: call aspect_string_store_integer
L_ec55: ret

aspect_set_stopbits:
        cmp word [0xe38e],0x0
L_ec5b: jnz short L_ec6f
L_ec5d: mov ax,0x1
L_ec60: push ax
L_ec61: mov ax,0x2
L_ec64: push ax
L_ec65: call aspect_string_bounded_integer
L_ec68: mov [config_stop_bits],ax
L_ec6b: call directory_dial_reconfigure
L_ec6e: ret
L_ec6f: push word [config_stop_bits]
L_ec73: call aspect_string_store_integer
L_ec76: ret

SECTION rec7f start=1406 vstart=0xec7f

aspect_set_termbold:
        cmp word [0xe38e],0x0
L_ec84: jnz short L_ec8d
L_ec86: call aspect_string_byte_operand
L_ec89: mov [terminal_attr_bold],ax
L_ec8c: ret
L_ec8d: push word [terminal_attr_bold]
L_ec91: call aspect_string_store_integer
L_ec94: ret

aspect_set_termdim:
        cmp word [0xe38e],0x0
L_ec9a: jnz short L_eca3
L_ec9c: call aspect_string_byte_operand
L_ec9f: mov [terminal_attr_dim],ax
L_eca2: ret
L_eca3: push word [terminal_attr_dim]
L_eca7: call aspect_string_store_integer
L_ecaa: ret

aspect_set_termnorm:
        cmp word [0xe38e],0x0
L_ecb0: jnz short L_ecbf
L_ecb2: call aspect_string_byte_operand
L_ecb5: mov [terminal_attr_normal],ax
L_ecb8: mov al,[terminal_attr_normal]
L_ecbb: mov [screen_erase_attribute],al
L_ecbe: ret
L_ecbf: push word [terminal_attr_normal]
L_ecc3: call aspect_string_store_integer
L_ecc6: ret

aspect_set_termrev:
        cmp word [0xe38e],0x0
L_eccc: jnz short L_ecd5
L_ecce: call aspect_string_byte_operand
L_ecd1: mov [terminal_attr_reverse],ax
L_ecd4: ret
L_ecd5: push word [terminal_attr_reverse]
L_ecd9: call aspect_string_store_integer
L_ecdc: ret

aspect_set_termuline:
        cmp word [0xe38e],0x0
L_ece2: jnz short L_eceb
L_ece4: call aspect_string_byte_operand
L_ece7: mov [terminal_attr_underline],ax
L_ecea: ret
L_eceb: push word [terminal_attr_underline]
L_ecef: call aspect_string_store_integer
L_ecf2: ret

aspect_set_termwidth:
        push si
L_ecf4: cmp word [0xe38e],0x0
L_ecf9: jnz short L_ed33
L_ecfb: call aspect_operand_read_integer
L_ecfe: mov_load si,ax
L_ed00: cmp si,0x50
L_ed03: jz short L_ed1c
L_ed05: cmp si,0x84
L_ed09: jz short L_ed1c
L_ed0b: mov ax,0x1
L_ed0e: push ax
L_ed0f: call aspect_string_error
L_ed12: cmp word [aspect_abort_state],0x0
L_ed17: jz short L_ed1c
L_ed19: mov si,0x50
L_ed1c: cmp si,0x84
L_ed20: jnz short L_ed27
L_ed22: mov ax,0x1
L_ed25: jmp short L_ed29
L_ed27: sub_load ax,ax
L_ed29: mov [config_wide_terminal],ax
L_ed2c: push ax
L_ed2d: call terminal_reset_geometry_forced
L_ed30: pop bx
L_ed31: pop si
L_ed32: ret
L_ed33: cmp word [config_wide_terminal],0x1
L_ed38: sbb_load ax,ax
L_ed3a: and al,0xcc
L_ed3c: add ax,0x84
L_ed3f: push ax
L_ed40: call aspect_string_store_integer
L_ed43: pop si
L_ed44: ret

aspect_set_translate:
        mov ax,0x1d64
L_ed48: push ax
L_ed49: call aspect_set_boolean
L_ed4c: cmp word [0xe38e],0x0
L_ed51: jnz short L_ed75
L_ed53: mov word [translation_receive_mask],0xff
L_ed59: cmp word [translation_mode],0x1
L_ed5e: jnz short L_ed65
L_ed60: call translation_table_load
L_ed63: jmp short L_ed68
L_ed65: call translation_table_identity
L_ed68: cmp word [translation_mode],0x2
L_ed6d: jnz short L_ed75
L_ed6f: mov word [translation_receive_mask],0x7f
L_ed75: ret

SECTION red90 start=1653 vstart=0xed90

aspect_set_ulinefont:
        mov ax,0x1d2c
L_ed93: push ax
L_ed94: call aspect_set_boolean
L_ed97: cmp word [0xe38e],0x0
L_ed9c: jnz short L_edac
L_ed9e: cmp word [0x1d2c],0x0
L_eda3: jz short L_eda9
L_eda5: call terminal_reset_underline_configured
L_eda8: ret
L_eda9: call terminal_reset_underline_default
L_edac: ret

aspect_set_ulxproto1:
        mov ax,0x1fd7
L_edb0: push ax
L_edb1: mov ax,0xf
L_edb4: push ax
L_edb5: call aspect_set_string_field
L_edb8: ret

aspect_set_ulxproto2:
        mov ax,0x1fe7
L_edbc: push ax
L_edbd: mov ax,0xf
L_edc0: push ax
L_edc1: call aspect_set_string_field
L_edc4: ret

aspect_set_ulxproto3:
        mov ax,0x1ff7
L_edc8: push ax
L_edc9: mov ax,0xf
L_edcc: push ax
L_edcd: call aspect_set_string_field
L_edd0: ret

SECTION ree23 start=1718 vstart=0xee23

aspect_set_vidstart:
        mov ax,0x1d4c
L_ee26: push ax
L_ee27: call aspect_set_boolean
L_ee2a: ret

SECTION ree47 start=1726 vstart=0xee47

aspect_set_wrap:
        mov ax,0x1d20
L_ee4a: push ax
L_ee4b: call aspect_set_boolean
L_ee4e: ret

aspect_set_writeprot:
        mov ax,0x3736
L_ee52: push ax
L_ee53: call aspect_set_boolean
L_ee56: ret

aspect_set_xferkey:
        mov ax,0x1d74
L_ee5a: push ax
L_ee5b: call aspect_set_boolean
L_ee5e: ret

aspect_set_host_autobaud:
        mov ax,0x1d7a
L_ee62: push ax
L_ee63: call aspect_set_boolean
L_ee66: ret

aspect_set_host_connection:
        mov ax,0x1d78
L_ee6a: push ax
L_ee6b: call aspect_set_boolean
L_ee6e: ret

aspect_set_host_dldir:
        mov ax,0x1de5
L_ee72: push ax
L_ee73: mov ax,0x32
L_ee76: push ax
L_ee77: call aspect_set_directory_path
L_ee7a: ret

aspect_set_host_goodbye:
        mov ax,0x1e1a
L_ee7e: push ax
L_ee7f: call aspect_set_boolean
L_ee82: ret

aspect_set_host_message:
        mov ax,0x1d7c
L_ee86: push ax
L_ee87: mov ax,0x32
L_ee8a: push ax
L_ee8b: call aspect_set_string_field
L_ee8e: ret

aspect_set_host_newuserlvl:
        cmp word [0xe38e],0x0
L_ee94: jnz short L_eea4
L_ee96: sub_load ax,ax
L_ee98: push ax
L_ee99: mov ax,0x1
L_ee9c: push ax
L_ee9d: call aspect_string_bounded_integer
L_eea0: mov [host_new_user_transfers],ax
L_eea3: ret
L_eea4: push word [host_new_user_transfers]
L_eea8: call aspect_string_store_integer
L_eeab: ret

aspect_set_host_systype:
        mov ax,0x1db0
L_eeaf: push ax
L_eeb0: call aspect_set_boolean
L_eeb3: ret

aspect_set_host_shellboot:
        mov ax,0x2072
L_eeb7: push ax
L_eeb8: call aspect_set_boolean
L_eebb: ret

aspect_set_host_timeout:
        cmp word [0xe38e],0x0
L_eec1: jnz short L_eece
L_eec3: mov ax,0x3
L_eec6: push ax
L_eec7: call aspect_set_decimal_integer
L_eeca: mov [host_idle_timeout_minutes],ax
L_eecd: ret
L_eece: push word [host_idle_timeout_minutes]
L_eed2: call aspect_string_store_integer
L_eed5: ret

aspect_set_host_uldir:
        mov ax,0x1db2
L_eed9: push ax
L_eeda: mov ax,0x32
L_eedd: push ax
L_eede: call aspect_set_directory_path
L_eee1: ret

aspect_set_modem_response:
        push bp
L_eee3: mov_load bp,sp
L_eee5: sub sp,0x10
L_eee8: push si
L_eee9: lea ax,[bp-0x10]
L_eeec: push ax
L_eeed: mov cl,0x4
L_eeef: mov dx,[bp+0x4]
L_eef2: shl dx,cl
L_eef4: add dx,0x1c48
L_eef8: push dx
L_eef9: mov_load si,dx
L_eefb: call aspect_encode_control_string
L_eefe: pop bx
L_eeff: pop bx
L_ef00: lea ax,[bp-0x10]
L_ef03: push ax
L_ef04: mov cx,0xf
L_ef07: push cx
L_ef08: call aspect_set_string_field
L_ef0b: push si
L_ef0c: lea ax,[bp-0x10]
L_ef0f: push ax
L_ef10: call aspect_console_decode
L_ef13: pop bx
L_ef14: pop bx
L_ef15: pop si
L_ef16: mov_load sp,bp
L_ef18: pop bp
L_ef19: ret word 0x2

aspect_set_modem_autoansoff:
        mov ax,0x1c2f
L_ef1f: push ax
L_ef20: mov ax,0x18
L_ef23: push ax
L_ef24: call aspect_set_string_field
L_ef27: ret

aspect_set_modem_autoanson:
        mov ax,0x1c16
L_ef2b: push ax
L_ef2c: mov ax,0x18
L_ef2f: push ax
L_ef30: call aspect_set_string_field
L_ef33: ret

aspect_set_modem_autobaud:
        mov ax,0x1b92
L_ef37: push ax
L_ef38: call aspect_set_boolean
L_ef3b: ret

aspect_set_modem_callpause:
        cmp word [0xe38e],0x0
L_ef41: jnz short L_ef4e
L_ef43: mov ax,0x3
L_ef46: push ax
L_ef47: call aspect_set_decimal_integer
L_ef4a: mov [dial_redial_pause],ax
L_ef4d: ret
L_ef4e: push word [dial_redial_pause]
L_ef52: call aspect_string_store_integer
L_ef55: ret

aspect_set_modem_cdhighinit:
        mov ax,0x1b98
L_ef59: push ax
L_ef5a: call aspect_set_boolean
L_ef5d: ret

aspect_set_modem_dialcmnd:
        mov ax,0x1bcb
L_ef61: push ax
L_ef62: mov ax,0x18
L_ef65: push ax
L_ef66: call aspect_set_string_field
L_ef69: ret

aspect_set_modem_dialsuffix:
        mov ax,0x1be4
L_ef6d: push ax
L_ef6e: mov ax,0x18
L_ef71: push ax
L_ef72: call aspect_set_string_field
L_ef75: ret

aspect_set_modem_dropdtr:
        mov ax,0x1b94
L_ef79: push ax
L_ef7a: call aspect_set_boolean
L_ef7d: ret

aspect_set_modem_hangup:
        mov ax,0x1bfd
L_ef81: push ax
L_ef82: mov ax,0x18
L_ef85: push ax
L_ef86: call aspect_set_string_field
L_ef89: ret

aspect_set_modem_init:
        mov ax,0x1b9c
L_ef8d: push ax
L_ef8e: mov ax,0x2e
L_ef91: push ax
L_ef92: call aspect_set_string_field
L_ef95: ret

aspect_set_modem_maxdial:
        cmp word [0xe38e],0x0
L_ef9b: jnz short L_efa8
L_ef9d: mov ax,0x3
L_efa0: push ax
L_efa1: call aspect_set_decimal_integer
L_efa4: mov [0x1b9a],ax
L_efa7: ret
L_efa8: push word [0x1b9a]
L_efac: call aspect_string_store_integer
L_efaf: ret

aspect_set_modem_sendcr:
        cmp word [0xe38e],0x0
L_efb5: jnz short L_efbe
L_efb7: call aspect_dispatch_read
L_efba: mov [dial_cancel_char],al
L_efbd: ret
L_efbe: mov al,[dial_cancel_char]
L_efc1: cbw
L_efc2: push ax
L_efc3: call aspect_string_store_integer
L_efc6: ret

aspect_set_modem_waitcnct:
        cmp word [0xe38e],0x0
L_efcc: jnz short L_efd9
L_efce: mov ax,0x3
L_efd1: push ax
L_efd2: call aspect_set_decimal_integer
L_efd5: mov [0x1b8e],ax
L_efd8: ret
L_efd9: push word [0x1b8e]
L_efdd: call aspect_string_store_integer
L_efe0: ret

aspect_set_ascii_blankex:
        mov ax,0x1f88
L_efe4: push ax
L_efe5: call aspect_set_boolean
L_efe8: ret

aspect_set_ascii_charpace:
        cmp word [0xe38e],0x0
L_efee: jnz short L_effb
L_eff0: mov ax,0x3
L_eff3: push ax
L_eff4: call aspect_set_decimal_integer
L_eff7: mov [ascii_char_pacing],ax
L_effa: ret
L_effb: push word [ascii_char_pacing]
L_efff: call aspect_string_store_integer
L_f002: ret

aspect_set_ascii_dn_cr:
        mov ax,0x1f96
L_f006: push ax
L_f007: call aspect_set_boolean
L_f00a: ret

aspect_set_ascii_dn_lf:
        mov ax,0x1f98
L_f00e: push ax
L_f00f: call aspect_set_boolean
L_f012: ret

aspect_set_ascii_dn_to:
        cmp word [0xe38e],0x0
L_f018: jnz short L_f028
L_f01a: sub_load ax,ax
L_f01c: push ax
L_f01d: mov ax,0x7530
L_f020: push ax
L_f021: call aspect_string_bounded_integer
L_f024: mov [ascii_recv_idle_timeout],ax
L_f027: ret
L_f028: push word [ascii_recv_idle_timeout]
L_f02c: call aspect_string_store_integer
L_f02f: ret

aspect_set_ascii_echo:
        mov ax,0x1f86
L_f033: push ax
L_f034: call aspect_set_boolean
L_f037: ret

aspect_set_ascii_linepace:
        cmp word [0xe38e],0x0
L_f03d: jnz short L_f04a
L_f03f: mov ax,0x2
L_f042: push ax
L_f043: call aspect_set_decimal_integer
L_f046: mov [ascii_line_pacing],ax
L_f049: ret
L_f04a: push word [ascii_line_pacing]
L_f04e: call aspect_string_store_integer
L_f051: ret

aspect_set_ascii_pacechar:
        cmp word [0xe38e],0x0
L_f057: jnz short L_f060
L_f059: call aspect_string_byte_operand
L_f05c: mov [ascii_pace_char],ax
L_f05f: ret
L_f060: push word [ascii_pace_char]
L_f064: call aspect_string_store_integer
L_f067: ret

aspect_set_ascii_tabex:
        mov ax,0x1f8a
L_f06b: push ax
L_f06c: call aspect_set_boolean
L_f06f: ret

aspect_set_ascii_up_cr:
        mov ax,0x1f92
L_f073: push ax
L_f074: call aspect_set_boolean
L_f077: ret

aspect_set_ascii_up_lf:
        mov ax,0x1f94
L_f07b: push ax
L_f07c: call aspect_set_boolean
L_f07f: ret

aspect_set_ascii_8strip:
        mov ax,0x1f9a
L_f083: push ax
L_f084: call aspect_set_boolean
L_f087: ret

aspect_set_kermit_8quote:
        cmp word [0xe38e],0x0
L_f08d: jnz short L_f09e
L_f08f: mov ax,0x21
L_f092: push ax
L_f093: mov ax,0x7e
L_f096: push ax
L_f097: call aspect_string_bounded_integer
L_f09a: mov [0x1fa7],al
L_f09d: ret
L_f09e: mov al,[0x1fa7]
L_f0a1: cbw
L_f0a2: push ax
L_f0a3: call aspect_string_store_integer
L_f0a6: ret

aspect_set_kermit_blockcheck:
        cmp word [0xe38e],0x0
L_f0ac: jnz short L_f0bd
L_f0ae: mov ax,0x1
L_f0b1: push ax
L_f0b2: mov ax,0x3
L_f0b5: push ax
L_f0b6: call aspect_string_bounded_integer
L_f0b9: mov [0x1faa],ax
L_f0bc: ret
L_f0bd: push word [0x1faa]
L_f0c1: call aspect_string_store_integer
L_f0c4: ret

aspect_set_kermit_cquote:
        cmp word [0xe38e],0x0
L_f0ca: jnz short L_f0db
L_f0cc: mov ax,0x20
L_f0cf: push ax
L_f0d0: mov ax,0x7f
L_f0d3: push ax
L_f0d4: call aspect_string_bounded_integer
L_f0d7: mov [0x1fa6],al
L_f0da: ret
L_f0db: mov al,[0x1fa6]
L_f0de: cbw
L_f0df: push ax
L_f0e0: call aspect_string_store_integer
L_f0e3: ret

aspect_set_kermit_eolchar:
        cmp word [0xe38e],0x0
L_f0e9: jnz short L_f0f2
L_f0eb: call aspect_read_ascii_operand
L_f0ee: mov [0x1fa8],al
L_f0f1: ret
L_f0f2: mov al,[0x1fa8]
L_f0f5: cbw
L_f0f6: push ax
L_f0f7: call aspect_string_store_integer
L_f0fa: ret

aspect_set_kermit_filetype:
        mov ax,0x1fac
L_f0fe: push ax
L_f0ff: call aspect_set_boolean
L_f102: ret

aspect_set_kermit_handshake:
        cmp word [0xe38e],0x0
L_f108: jnz short L_f118
L_f10a: sub_load ax,ax
L_f10c: push ax
L_f10d: mov ax,0x1f
L_f110: push ax
L_f111: call aspect_string_bounded_integer
L_f114: mov [0x1fae],ax
L_f117: ret
L_f118: push word [0x1fae]
L_f11c: call aspect_string_store_integer
L_f11f: ret

aspect_set_kermit_packsize:
        cmp word [0xe38e],0x0
L_f125: jnz short L_f136
L_f127: mov ax,0x14
L_f12a: push ax
L_f12b: mov ax,0x400
L_f12e: push ax
L_f12f: call aspect_string_bounded_integer
L_f132: mov [kermit_packet_size],ax
L_f135: ret
L_f136: push word [kermit_packet_size]
L_f13a: call aspect_string_store_integer
L_f13d: ret

aspect_set_kermit_padchar:
        cmp word [0xe38e],0x0
L_f143: jnz short L_f14c
L_f145: call aspect_read_ascii_operand
L_f148: mov [0x1fa0],al
L_f14b: ret
L_f14c: mov al,[0x1fa0]
L_f14f: cbw
L_f150: push ax
L_f151: call aspect_string_store_integer
L_f154: ret

aspect_set_kermit_padnum:
        cmp word [0xe38e],0x0
L_f15a: jnz short L_f163
L_f15c: call aspect_read_ascii_operand
L_f15f: mov [0x1fa4],ax
L_f162: ret
L_f163: push word [0x1fa4]
L_f167: call aspect_string_store_integer
L_f16a: ret

aspect_set_kermit_startchar:
        cmp word [0xe38e],0x0
L_f170: jnz short L_f179
L_f172: call aspect_read_ascii_operand
L_f175: mov [0x1fa2],ax
L_f178: ret
L_f179: push word [0x1fa2]
L_f17d: call aspect_string_store_integer
L_f180: ret

aspect_set_zmodem_autodload:
        mov ax,0x1fb0
L_f184: push ax
L_f185: call aspect_set_boolean
L_f188: ret

aspect_set_zmodem_errdetect:
        mov ax,0x1fba
L_f18c: push ax
L_f18d: call aspect_set_boolean
L_f190: ret

aspect_set_zmodem_recvcrash:
        mov ax,0x1fb4
L_f194: push ax
L_f195: call aspect_set_boolean
L_f198: ret

aspect_set_zmodem_sendcrash:
        mov ax,0x1fb6
L_f19c: push ax
L_f19d: call aspect_set_boolean
L_f1a0: ret

aspect_set_zmodem_timestamp:
        mov ax,0x1fb2
L_f1a4: push ax
L_f1a5: call aspect_set_boolean
L_f1a8: ret

aspect_set_zmodem_txmethod:
        push bp
L_f1aa: mov_load bp,sp
L_f1ac: sub sp,0x2
L_f1af: cmp word [0xe38e],0x0
L_f1b4: jz short L_f1c0
L_f1b6: mov cl,0xa
L_f1b8: mov ax,[config_zm_window]
L_f1bb: sar ax,cl
L_f1bd: mov [bp-0x2],ax
L_f1c0: lea ax,[bp-0x2]
L_f1c3: push ax
L_f1c4: call aspect_set_boolean
L_f1c7: cmp word [0xe38e],0x0
L_f1cc: jnz short L_f1d8
L_f1ce: mov cl,0xa
L_f1d0: mov ax,[bp-0x2]
L_f1d3: shl ax,cl
L_f1d5: mov [config_zm_window],ax
L_f1d8: mov_load sp,bp
L_f1da: pop bp
L_f1db: ret

aspect_encode_control_string:
        push bp
L_f1dd: mov_load bp,sp
L_f1df: sub sp,0x2
L_f1e2: push si
L_f1e3: mov si,[bp+0x6]
L_f1e6: mov bx,[bp+0x4]
L_f1e9: inc word [bp+0x4]
L_f1ec: mov al,[bx]
L_f1ee: mov [bp-0x1],al
L_f1f1: or_load al,al
L_f1f3: jz short L_f241
L_f1f5: cmp al,0xff
L_f1f7: jnz short L_f20c
L_f1f9: mov ax,0x2
L_f1fc: push ax
L_f1fd: mov ax,0x77cc
L_f200: push ax
L_f201: push si
L_f202: call crt_memmove
L_f205: add sp,0x6
L_f208: inc si
L_f209: inc si
L_f20a: jmp short L_f1e6
L_f20c: cmp byte [bp-0x1],0x20
L_f210: jnc short L_f222
L_f212: inc si
L_f213: mov byte [si-0x1],0x5e
L_f217: mov al,[bp-0x1]
L_f21a: add al,0x40
L_f21c: inc si
L_f21d: mov [si-0x1],al
L_f220: jmp short L_f1e6
L_f222: cmp byte [bp-0x1],0x5e
L_f226: jnz short L_f23c
L_f228: mov ax,0x3
L_f22b: push ax
L_f22c: mov ax,0x77cf
L_f22f: push ax
L_f230: push si
L_f231: call crt_memmove
L_f234: add sp,0x6
L_f237: add si,0x3
L_f23a: jmp short L_f1e6
L_f23c: mov al,[bp-0x1]
L_f23f: jmp short L_f21c
L_f241: mov byte [si],0x0
L_f244: pop si
L_f245: mov_load sp,bp
L_f247: pop bp
L_f248: ret
; bytes REA does not decode as code
L_f249: db 0x00,0x00,0x00,0x00,0x00,0x00,0x00
