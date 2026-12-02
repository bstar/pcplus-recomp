; Recovered PCPlus 2.01 overlay 13: ranges no named module covers yet.
; Not original source: an exact, editable re-expression of original PCPlus 2.01
; bytes (SHA-256 6401ccfddaf3aa5fe923ddeb5a76423b9216880dff6be2891e38ffcce8716904). Each SECTION holds one range at its original address;
; the flat output is the ranges concatenated. Calls between sections use labels;
; ext_XXXX are unnamed services outside every range.
BITS 16
CPU 8086
%define terminal_render_character 0x0730
%define terminal_tab 0x0a8c
%define terminal_back_tab 0x0bc0
%define printer_toggle 0x1a76
%define screen_set_cursor 0x1bbe
%define attributes_normal 0x1c8c
%define attributes_preset 0x1caa
%define attributes_underline 0x1cce
%define attributes_blink 0x1ce4
%define attributes_reverse 0x1cf0
%define attributes_default_transform 0x1d6c
%define screen_cursor_right 0x1ea0
%define terminal_control_home 0x1f56
%define terminal_cursor_address_rowcol 0x1f70
%define terminal_cursor_set_row 0x1fa0
%define terminal_cursor_set_column 0x1fb2
%define csi_clear_tabs 0x246c
%define terminal_next_byte_thunk 0x2506
%define modes_screen_width 0x2a6e
%define screen_adjust_attribute_boundary 0x2adc
%define attribute_position_to_video 0x2b86
%define attribute_repair_write 0x2c3a
%define attribute_repair_advance 0x2cf2
%define erase_repair_attributes 0x2d98
%define modes_cursor_shape 0x2f78
%define screen_viewport_refresh 0x2fb8
%define terminal_toggle_duplex 0x3316
%define uart_send_cr 0x40c1
%define uart_header_byte 0x5ca0
%define erase_far_fill 0x63fa
%define ui_cursor_pop 0x6b42
%define ui_cursor_push 0x6b5a
%define text_fill_cells 0x6c20
%define text_write_bios 0x6c4a
%define text_write_packed 0x6cb4
%define ui_draw_frame 0x6fec
%define crt_sprintf 0x82b6
%define crt_atoi 0x984e
%define uart_transmit_byte 0xab0b
%define uart_transmit_string 0xabac
%define ansi_unread_byte 0xabde
%define printer_dedicated_controller 0xd0d0
%define csi_insert_character 0xd270
%define csi_delete_character 0xd440
%define csi_insert_line 0xd668
%define csi_delete_line 0xd73c
%define csi_erase_to_end 0xd8b6
%define terminal_clear_screen_home 0xda12
%define scroll_reverse_index 0xda84
%define terminal_set_tab 0xdac6
%define terminal_send_char_at_cursor 0xdb10
%define ansi_read_parameter 0xe3f2
%define ansi_parameter_transition 0xe4a2
%define ansi_dispatch_command 0xe4b2
%define terminal_id 0x1d18 ; DS global
%define config_duplex 0x1d1a ; DS global
%define terminal_attr_normal 0x1d32 ; DS global
%define terminal_attr_dim 0x1d36 ; DS global
%define attribute_current 0x1f70 ; DS global
%define screen_columns 0x3250 ; DS global
%define screen_viewport_active 0x3256 ; DS global
%define screen_right_column 0x3258 ; DS global
%define screen_cell_count 0x325c ; DS global
%define cursor_shape_flags 0x333e ; DS global
%define screen_cursor_cell 0x3346 ; DS global
%define screen_bottom_row 0x334a ; DS global
%define tvi_graphics_mode 0x372e ; DS global
%define tvi_keyboard_locked 0x3730 ; DS global
%define tvi_labels_visible 0x3732 ; DS global
%define screen_attribute_checks 0x3734 ; DS global
%define tvi_protect_write_mode 0x3736 ; DS global
%define printer_echo_enabled 0x3988 ; DS global
%define screen_cursor_row 0x399c ; DS global
%define screen_cursor_column 0x399e ; DS global
%define screen_attribute_plane 0x39c2 ; DS global
%define screen_flag_plane 0x39c4 ; DS global
%define snapshot_buffer_far 0x5dea ; DS global
%define screen_video_row_bytes 0x7a7a ; DS global
%define tvi_numeric_params 0xcb3c ; DS global
%define tvi_numeric_param_count 0xcb5c ; DS global
%define tvi_status_text_ptr 0xcd2a ; DS global
%define screen_viewport_enabled 0xcdfa ; DS global
%define screen_viewport_left 0xce2e ; DS global
%define screen_erase_attribute 0xd008 ; DS global
%include "encodings.inc"
%include "lift.inc"

SECTION recd0 start=0 vstart=0xecd0

terminal_tvi_noop_entry:
        ret
; bytes REA does not decode as code
L_ecd1: db 0x90

terminal_tvi_escape_dispatch:
        push bp
L_ecd3: mov_load bp,sp
L_ecd5: sub sp,0x12
L_ecd8: push di
L_ecd9: push si
L_ecda: call uart_header_byte
L_ecdd: mov_load si,ax
L_ecdf: or_load si,si
L_ece1: jz short L_ecda
L_ece3: mov word [0x3340],0x0
L_ece9: jmp near L_f226
L_ecec: call terminal_cursor_address_rowcol
L_ecef: pop si
L_ecf0: pop di
L_ecf1: mov_load sp,bp
L_ecf3: pop bp
L_ecf4: ret
; bytes REA does not decode as code
L_ecf5: db 0x90
L_ecf6: call attributes_normal
L_ecf9: call terminal_tvi_set_video_attribute
L_ecfc: jmp near L_f098
; bytes REA does not decode as code
L_ecff: db 0x90
L_ed00: cmp word [0x903e],0x0
L_ed05: jnz short L_ed0a
L_ed07: jmp near L_f2f2
L_ed0a: mov word [tvi_numeric_param_count],0x0
L_ed10: call terminal_tvi_read_decimal_param
L_ed13: call terminal_tvi_read_decimal_param
L_ed16: mov ax,[tvi_numeric_params]
L_ed19: dec ax
L_ed1a: mov dx,[tvi_numeric_params+2]
L_ed1e: dec dx
L_ed1f: call screen_set_cursor
L_ed22: pop si
L_ed23: pop di
L_ed24: mov_load sp,bp
L_ed26: pop bp
L_ed27: ret
L_ed28: mov ax,0x1
L_ed2b: push ax
L_ed2c: call csi_erase_to_end
L_ed2f: pop si
L_ed30: pop di
L_ed31: mov_load sp,bp
L_ed33: pop bp
L_ed34: ret
; bytes REA does not decode as code
L_ed35: db 0x90
L_ed36: sub_load ax,ax
L_ed38: jmp short L_ed2b
L_ed3a: mov word [tvi_protect_write_mode],0x0
L_ed40: cmp word [0x9056],0x0
L_ed45: jnz short L_ed4a
L_ed47: jmp near L_f2f2
L_ed4a: call attributes_normal
L_ed4d: pop si
L_ed4e: pop di
L_ed4f: mov_load sp,bp
L_ed51: pop bp
L_ed52: ret
; bytes REA does not decode as code
L_ed53: db 0x90
L_ed54: mov word [tvi_protect_write_mode],0x1
L_ed5a: cmp word [0x9056],0x0
L_ed5f: jnz short L_ed64
L_ed61: jmp near L_f2f2
L_ed64: call attributes_preset
L_ed67: jmp near L_f2f2
L_ed6a: cmp word [terminal_id],0x19
L_ed6f: jz short L_ed7f
L_ed71: cmp word [terminal_id],0x1c
L_ed76: jz short L_ed7f
L_ed78: cmp word [terminal_id],0x1d
L_ed7d: jnz short L_ed86
L_ed7f: mov ax,0x3b
L_ed82: push ax
L_ed83: jmp near L_eed6
L_ed86: call terminal_clear_screen_home
L_ed89: call attributes_normal
L_ed8c: mov word [tvi_protect_write_mode],0x0
L_ed92: call terminal_tvi_protect_mode_off
L_ed95: sub_load ax,ax
L_ed97: mov dx,[screen_flag_plane]
L_ed9b: mov cx,[screen_cell_count]
L_ed9f: push di
L_eda0: mov_load di,dx
L_eda2: push ds
L_eda3: pop es
L_eda4: rep stosb
L_eda6: pop di
L_eda7: mov al,[screen_erase_attribute]
L_edaa: sub_load ah,ah
L_edac: mov dx,[screen_attribute_plane]
L_edb0: mov cx,[screen_cell_count]
L_edb4: push di
L_edb5: mov_load di,dx
L_edb7: rep stosb
L_edb9: pop di
L_edba: jmp near L_f2f2
; bytes REA does not decode as code
L_edbd: db 0x90
L_edbe: cmp word [0x9018],0x0
L_edc3: jz short L_edea
L_edc5: call terminal_clear_screen_home
L_edc8: call attributes_preset
L_edcb: mov word [tvi_protect_write_mode],0x0
L_edd1: call terminal_tvi_protect_mode_off
L_edd4: mov ax,0x1
L_edd7: mov dx,[screen_flag_plane]
L_eddb: mov cx,[screen_cell_count]
L_eddf: push di
L_ede0: mov_load di,dx
L_ede2: push ds
L_ede3: pop es
L_ede4: rep stosb
L_ede6: pop di
L_ede7: jmp near L_ef62
L_edea: cmp word [tvi_protect_write_mode],0x1
L_edef: sbb_load ax,ax
L_edf1: inc ax
L_edf2: mov [bp-0x10],ax
L_edf5: mov word [tvi_protect_write_mode],0x1
L_edfb: mov ax,0x3b
L_edfe: push ax
L_edff: call terminal_tvi_clear_screen
L_ee02: add sp,0x2
L_ee05: cmp word [bp-0x10],0x1
L_ee09: sbb_load ax,ax
L_ee0b: inc ax
L_ee0c: mov [tvi_protect_write_mode],ax
L_ee0f: cmp word [0x904c],0x0
L_ee14: jnz short L_ee19
L_ee16: jmp near L_f2f2
L_ee19: call terminal_tvi_protect_mode_off
L_ee1c: jmp near L_f2f2
; bytes REA does not decode as code
L_ee1f: db 0x90
L_ee20: call terminal_tvi_protect_mode_on
L_ee23: jmp near L_f2f2
L_ee26: cmp word [0x9004],0x0
L_ee2b: jnz short L_ee30
L_ee2d: jmp near L_f2f2
L_ee30: mov word [tvi_graphics_mode],0x1
L_ee36: jmp near L_ed4a
; bytes REA does not decode as code
L_ee39: db 0x90
L_ee3a: cmp word [0x9004],0x0
L_ee3f: jnz short L_ee44
L_ee41: jmp near L_f2f2
L_ee44: mov word [tvi_graphics_mode],0x0
L_ee4a: jmp near L_f2f2
; bytes REA does not decode as code
L_ee4d: db 0x90
L_ee4e: call csi_insert_character
L_ee51: jmp near L_f2f2
L_ee54: call csi_delete_character
L_ee57: jmp near L_f2f2
L_ee5a: call csi_insert_line
L_ee5d: jmp near L_f2f2
L_ee60: call csi_delete_line
L_ee63: jmp near L_f2f2
L_ee66: cmp word [0x9018],0x0
L_ee6b: jz short L_ee98
L_ee6d: call uart_header_byte
L_ee70: mov_load si,ax
L_ee72: dec ax
L_ee73: dec ax
L_ee74: jz short L_ee30
L_ee76: dec ax
L_ee77: jz short L_ee44
L_ee79: call attributes_normal
L_ee7c: mov ax,[tvi_graphics_mode]
L_ee7f: mov [bp-0x4],ax
L_ee82: mov word [tvi_graphics_mode],0x1
L_ee88: push si
L_ee89: call terminal_render_character
L_ee8c: add sp,0x2
L_ee8f: mov ax,[bp-0x4]
L_ee92: mov [tvi_graphics_mode],ax
L_ee95: jmp near L_f2f2
L_ee98: cmp word [0x904c],0x0
L_ee9d: jnz short L_eea2
L_ee9f: jmp near L_f2f2
L_eea2: call terminal_tvi_cursor_rect_op
L_eea5: jmp near L_f2f2
L_eea8: cmp word [0x903e],0x0
L_eead: jnz short L_eeb2
L_eeaf: jmp near L_f2f2
L_eeb2: mov ax,0x7532
L_eeb5: push ax
L_eeb6: call uart_transmit_string
L_eeb9: call uart_send_cr
L_eebc: jmp near L_f2f2
; bytes REA does not decode as code
L_eebf: db 0x90
L_eec0: cmp word [0x9018],0x0
L_eec5: jnz short L_eed5
L_eec7: cmp word [terminal_id],0x19
L_eecc: jl short L_eedc
L_eece: cmp word [terminal_id],0x1c
L_eed3: jg short L_eedc
L_eed5: push si
L_eed6: call terminal_tvi_clear_screen
L_eed9: jmp near L_f0ef
L_eedc: call terminal_next_byte_thunk
L_eedf: jmp near L_f2f2
L_eee2: mov word [tvi_keyboard_locked],0x0
L_eee8: jmp near L_f2f2
; bytes REA does not decode as code
L_eeeb: db 0x90
L_eeec: mov word [tvi_keyboard_locked],0x1
L_eef2: jmp near L_f2f2
; bytes REA does not decode as code
L_eef5: db 0x90
L_eef6: cmp word [0x903e],0x0
L_eefb: jz short L_ef04
L_eefd: call terminal_tvi_set_cursor_style
L_ef00: jmp near L_f2f2
; bytes REA does not decode as code
L_ef03: db 0x90
L_ef04: cmp word [terminal_id],0x20
L_ef09: jnz short L_ef0e
L_ef0b: jmp near L_f2f2
L_ef0e: call printer_dedicated_controller
L_ef11: jmp near L_f2f2
L_ef14: mov ax,[screen_cursor_row]
L_ef17: add ax,strict word 0x20
L_ef1a: push ax
L_ef1b: call uart_transmit_byte
L_ef1e: mov ax,[screen_cursor_column]
L_ef21: add ax,strict word 0x20
L_ef24: push ax
L_ef25: call uart_transmit_byte
L_ef28: jmp short L_eeb9
L_ef2a: cmp word [0x9018],0x0
L_ef2f: jz short L_ef7e
L_ef31: call uart_header_byte
L_ef34: mov_load si,ax
L_ef36: cmp si,0x30
L_ef39: jnz short L_ef6c
L_ef3b: mov ax,[screen_attribute_plane]
L_ef3e: mov [bp-0x10],ax
L_ef41: add ax,[screen_cell_count]
L_ef45: mov [bp-0x12],ax
L_ef48: mov bx,[bp-0x10]
L_ef4b: and byte [bx],0x7f
L_ef4e: inc word [bp-0x10]
L_ef51: mov ax,[bp-0x12]
L_ef54: cmp [bp-0x10],ax
L_ef57: jc short L_ef48
L_ef59: call terminal_tvi_set_video_attribute
L_ef5c: mov al,[attribute_current]
L_ef5f: mov [screen_erase_attribute],al
L_ef62: sub_load ax,ax
L_ef64: push ax
L_ef65: call erase_repair_attributes
L_ef68: jmp near L_f2f2
; bytes REA does not decode as code
L_ef6b: db 0x90
L_ef6c: cmp si,0x31
L_ef6f: jz short L_ef74
L_ef71: jmp near L_eedc
L_ef74: call terminal_tvi_label_line_toggle
L_ef77: pop si
L_ef78: pop di
L_ef79: mov_load sp,bp
L_ef7b: pop bp
L_ef7c: ret
; bytes REA does not decode as code
L_ef7d: db 0x90
L_ef7e: mov word [printer_echo_enabled],0x1
L_ef84: call printer_toggle
L_ef87: jmp near L_f2f2
L_ef8a: mov word [config_duplex],0x1
L_ef90: call uart_header_byte
L_ef93: mov_load si,ax
L_ef95: cmp si,0x48
L_ef98: jnz short L_efa0
L_ef9a: mov word [config_duplex],0x0
L_efa0: call terminal_toggle_duplex
L_efa3: call screen_viewport_refresh
L_efa6: jmp near L_f2f2
; bytes REA does not decode as code
L_efa9: db 0x90
L_efaa: call terminal_back_tab
L_efad: jmp near L_f2f2
L_efb0: cmp word [0x9018],0x0
L_efb5: jz short L_efba
L_efb7: call terminal_send_char_at_cursor
L_efba: cmp word [0x9048],0x0
L_efbf: jnz short L_efc8
L_efc1: cmp word [0x9056],0x0
L_efc6: jz short L_efd2
L_efc8: mov ax,0x7535
L_efcb: push ax
L_efcc: call uart_transmit_string
L_efcf: call uart_send_cr
L_efd2: cmp word [0x904c],0x0
L_efd7: jnz short L_efdc
L_efd9: jmp near L_f2f2
L_efdc: mov ax,0x753b
L_efdf: jmp near L_eeb5
L_efe2: cmp word [0x903e],0x0
L_efe7: jnz short L_efec
L_efe9: jmp near L_f2f2
L_efec: sub_load ax,ax
L_efee: mov [0x1d22],ax
L_eff1: mov [0xd004],ax
L_eff4: jmp near L_f2f2
; bytes REA does not decode as code
L_eff7: db 0x90
L_eff8: cmp word [0x903e],0x0
L_effd: jnz short L_f002
L_efff: jmp near L_f2f2
L_f002: mov word [0xd004],0x1
L_f008: cmp word [screen_attribute_checks],0x0
L_f00d: jz short L_f012
L_f00f: jmp near L_f2f2
L_f012: mov word [0x1d22],0x1
L_f018: jmp near L_f2f2
; bytes REA does not decode as code
L_f01b: db 0x90
L_f01c: mov di,[screen_cursor_column]
L_f020: shl di,1
L_f022: jmp short L_f028
L_f024: add di,[screen_video_row_bytes]
L_f028: mov ax,0xf00
L_f02b: sub ax,[screen_video_row_bytes]
L_f02f: cmp_load ax,di
L_f031: jg short L_f036
L_f033: jmp near L_f2f2
L_f036: mov ax,[terminal_attr_dim]
L_f039: or ah,0x20
L_f03c: push ax
L_f03d: push di
L_f03e: call text_write_packed
L_f041: mov_load bx,di
L_f043: sar bx,1
L_f045: add bx,[screen_flag_plane]
L_f049: or byte [bx],0x1
L_f04c: jmp short L_f024
L_f04e: cmp word [0x903e],0x0
L_f053: jnz short L_f058
L_f055: jmp near L_f2f2
L_f058: mov ax,[screen_cursor_column]
L_f05b: inc ax
L_f05c: push ax
L_f05d: mov ax,[screen_cursor_row]
L_f060: inc ax
L_f061: push ax
L_f062: mov ax,0x7545
L_f065: push ax
L_f066: lea ax,[bp-0xe]
L_f069: push ax
L_f06a: call crt_sprintf
L_f06d: add sp,0x8
L_f070: lea ax,[bp-0xe]
L_f073: push ax
L_f074: call uart_transmit_string
L_f077: jmp near L_f2f2
L_f07a: call terminal_tab
L_f07d: jmp near L_f2f2
L_f080: cmp word [0xcd36],0x0
L_f085: jz short L_f09e
L_f087: mov bx,[screen_cursor_cell]
L_f08b: add bx,[screen_attribute_plane]
L_f08f: mov al,[bx]
L_f091: cbw
L_f092: mov [attribute_current],ax
L_f095: call attributes_reverse
L_f098: call terminal_tvi_write_attribute_cell
L_f09b: jmp near L_f2f2
L_f09e: call scroll_reverse_index
L_f0a1: jmp near L_f2f2
L_f0a4: call attributes_normal
L_f0a7: jmp short L_f098
; bytes REA does not decode as code
L_f0a9: db 0x90
L_f0aa: mov bx,[screen_cursor_cell]
L_f0ae: add bx,[screen_attribute_plane]
L_f0b2: mov al,[bx]
L_f0b4: cbw
L_f0b5: mov [attribute_current],ax
L_f0b8: call attributes_underline
L_f0bb: jmp short L_f098
; bytes REA does not decode as code
L_f0bd: db 0x90
L_f0be: mov word [0x372c],0x1
L_f0c4: jmp near L_f2f2
; bytes REA does not decode as code
L_f0c7: db 0x90
L_f0c8: mov word [0x372c],0x0
L_f0ce: jmp near L_f2f2
; bytes REA does not decode as code
L_f0d1: db 0x90
L_f0d2: mov word [0x399a],0x0
L_f0d8: call terminal_tvi_program_function_key
L_f0db: jmp near L_f2f2
L_f0de: cmp word [0x903e],0x0
L_f0e3: jnz short L_f0e8
L_f0e5: jmp near L_f2f2
L_f0e8: mov ax,0x2
L_f0eb: push ax
L_f0ec: call csi_clear_tabs
L_f0ef: add sp,0x2
L_f0f2: jmp near L_f2f2
; bytes REA does not decode as code
L_f0f5: db 0x90
L_f0f6: call terminal_set_tab
L_f0f9: jmp near L_f2f2
L_f0fc: sub_load ax,ax
L_f0fe: jmp short L_f0eb
L_f100: cmp word [0x903e],0x0
L_f105: jz short L_f10a
L_f107: jmp near L_f2f2
L_f10a: jmp short L_f0e8
L_f10c: cmp word [terminal_id],0x20
L_f111: jnz short L_f116
L_f113: jmp near L_f2f2
L_f116: mov word [printer_echo_enabled],0x0
L_f11c: jmp near L_ef84
; bytes REA does not decode as code
L_f11f: db 0x90
L_f120: cmp word [0x9004],0x0
L_f125: jnz short L_f12a
L_f127: jmp near L_f2f2
L_f12a: call uart_header_byte
L_f12d: jmp near L_f2f2
L_f130: cmp word [0x904c],0x0
L_f135: jz short L_f13a
L_f137: call terminal_next_byte_thunk
L_f13a: cmp word [0x9018],0x0
L_f13f: jnz short L_f14b
L_f141: cmp word [0x903e],0x0
L_f146: jnz short L_f14b
L_f148: jmp near L_f2f2
L_f14b: cmp word [0x3254],0x0
L_f150: jz short L_f158
L_f152: mov ax,0x64
L_f155: jmp short L_f15b
; bytes REA does not decode as code
L_f157: db 0x90
L_f158: mov ax,0x2e
L_f15b: push ax
L_f15c: call terminal_tvi_read_status_text
L_f15f: jmp short L_f0ef
; bytes REA does not decode as code
L_f161: db 0x90
L_f162: cmp word [0x9018],0x0
L_f167: jnz short L_f177
L_f169: cmp word [0x903e],0x0
L_f16e: jnz short L_f177
L_f170: cmp word [0x904c],0x0
L_f175: jz short L_f18a
L_f177: cmp word [0x3254],0x0
L_f17c: jz short L_f184
L_f17e: mov ax,0x83
L_f181: jmp short L_f15b
; bytes REA does not decode as code
L_f183: db 0x90
L_f184: mov ax,0x4f
L_f187: jmp short L_f15b
; bytes REA does not decode as code
L_f189: db 0x90
L_f18a: cmp word [0x9048],0x0
L_f18f: jz short L_f184
L_f191: mov ax,0x50
L_f194: jmp short L_f15b
L_f196: cmp word [0x9056],0x0
L_f19b: jz short L_f1a0
L_f19d: jmp near L_f2f2
L_f1a0: mov word [0x399a],0x1
L_f1a6: jmp near L_efa3
; bytes REA does not decode as code
L_f1a9: db 0x90
L_f1aa: mov word [0x399a],0x0
L_f1b0: jmp near L_efa3
; bytes REA does not decode as code
L_f1b3: db 0x90
L_f1b4: call terminal_control_home
L_f1b7: jmp near L_f2f2
L_f1ba: cmp word [0x904c],0x0
L_f1bf: jz short L_f206
L_f1c1: call uart_header_byte
L_f1c4: mov_load di,ax
L_f1c6: cmp di,0x3d
L_f1c9: jz short L_f1ce
L_f1cb: call ansi_unread_byte
L_f1ce: sub_load ax,ax
L_f1d0: mov [tvi_numeric_param_count],ax
L_f1d3: mov [tvi_numeric_params],ax
L_f1d6: mov [0xceac],ax
L_f1d9: mov di,0x44
L_f1dc: jmp short L_f1f3
L_f1de: jna short L_f1e3
L_f1e0: jmp near L_f2f2
L_f1e3: sub al,0x44
L_f1e5: jz short L_f1ee
L_f1e7: sub al,0x8
L_f1e9: jz short L_f200
L_f1eb: jmp near L_f2f2
L_f1ee: call ansi_read_parameter
L_f1f1: mov_load di,ax
L_f1f3: mov_load ax,di
L_f1f5: cmp ax,strict word 0x53
L_f1f8: jnz short L_f1de
L_f1fa: call ansi_parameter_transition
L_f1fd: jmp short L_f1f1
; bytes REA does not decode as code
L_f1ff: db 0x90
L_f200: call ansi_dispatch_command
L_f203: jmp short L_f1f1
; bytes REA does not decode as code
L_f205: db 0x90
L_f206: cmp word [terminal_id],0x19
L_f20b: jz short L_f210
L_f20d: jmp near L_f2f2
L_f210: call terminal_cursor_set_row
L_f213: jmp near L_f2f2
L_f216: cmp word [terminal_id],0x19
L_f21b: jz short L_f220
L_f21d: jmp near L_f2f2
L_f220: call terminal_cursor_set_column
L_f223: jmp near L_f2f2
L_f226: sub ax,strict word 0x20
L_f229: cmp ax,strict word 0x5b
L_f22c: jna short L_f231
L_f22e: jmp near L_f2f2
L_f231: shl ax,1
L_f233: xchg ax,bx
L_f234: jmp word near [cs:bx-0xdc6]
; bytes REA does not decode as code
L_f239: db 0x90,0xa8,0xee,0xc0,0xee,0xe2,0xee,0xec,0xee,0x26,0xee,0x3a,0xee,0x20,0xee,0x19
        db 0xee,0x3a,0xed,0x54,0xed,0x86,0xed,0x6a,0xed,0xbe,0xed,0xf2,0xf2,0xd5,0xee,0xf2
        db 0xf2,0xde,0xf0,0xf6,0xf0,0xfc,0xf0,0x00,0xf1,0xf2,0xf2,0xf2,0xf2,0xf2,0xf2,0xf2
        db 0xf2,0xf2,0xf2,0xf2,0xf2,0xd5,0xee,0xd5,0xee,0xf2,0xf2,0xec,0xec,0xf2,0xf2,0x14
        db 0xef,0x0c,0xf1,0x2a,0xef,0xf2,0xf2,0xf2,0xf2,0x8a,0xef,0x5a,0xee,0x30,0xf1,0xf6
        db 0xec,0x66,0xee,0xaa,0xef,0xf2,0xf2,0xf2,0xf2,0xf2,0xf2,0xb0,0xef,0xe2,0xef,0xf8
        db 0xef,0xf2,0xf2,0x4e,0xee,0x60,0xee,0xf2,0xf2,0x36,0xed,0xf2,0xf2,0x1c,0xf0,0x54
        db 0xee,0xf2,0xf2,0x28,0xed,0xf2,0xf2,0xba,0xf1,0xf2,0xf2,0x16,0xf2,0xf2,0xf2,0xf2
        db 0xf2,0xf6,0xee,0x00,0xed,0x4e,0xf0,0xf2,0xf2,0xf2,0xf2,0x20,0xf1,0x62,0xf1,0x96
        db 0xf1,0xaa,0xf1,0x7a,0xf0,0x80,0xf0,0xa4,0xf0,0xaa,0xf0,0xa4,0xf0,0xf2,0xf2,0xf2
        db 0xf2,0xf2,0xf2,0xbe,0xf0,0xc8,0xf0,0xf2,0xf2,0x36,0xed,0xf2,0xf2,0xf2,0xf2,0xf2
        db 0xf2,0xf2,0xf2,0x28,0xed,0xd2,0xf0,0xb4,0xf1
L_f2f2: pop si
L_f2f3: pop di
L_f2f4: mov_load sp,bp
L_f2f6: pop bp
L_f2f7: ret

terminal_tvi_set_video_attribute:
        push si
L_f2f9: call attributes_normal
L_f2fc: call uart_header_byte
L_f2ff: mov_load si,ax
L_f301: cmp ax,strict word 0x7e
L_f304: jz short L_f37c
L_f306: ja short L_f320
L_f308: cmp al,0x3c
L_f30a: jz short L_f376
L_f30c: jg short L_f342
L_f30e: cmp al,0x34
L_f310: jz short L_f376
L_f312: jg short L_f334
L_f314: sub al,0x20
L_f316: jz short L_f368
L_f318: sub al,0x10
L_f31a: jz short L_f36e
L_f31c: sub al,0x2
L_f31e: jz short L_f397
L_f320: mov_load ax,si
L_f322: mov cx,0x2
L_f325: cwd
L_f326: idiv cx
L_f328: or_load dx,dx
L_f32a: jz short L_f39a
L_f32c: call attributes_default_transform
L_f32f: jmp short L_f39a
; bytes REA does not decode as code
L_f331: db 0x90,0x90,0x90
L_f334: sub al,0x36
L_f336: jz short L_f37c
L_f338: sub al,0x2
L_f33a: jz short L_f382
L_f33c: sub al,0x2
L_f33e: jz short L_f388
L_f340: jmp short L_f320
L_f342: cmp al,0x74
L_f344: jz short L_f376
L_f346: jg short L_f356
L_f348: sub al,0x3e
L_f34a: jz short L_f37c
L_f34c: sub al,0x32
L_f34e: jz short L_f38e
L_f350: sub al,0x2
L_f352: jz short L_f394
L_f354: jmp short L_f320
L_f356: sub al,0x76
L_f358: jz short L_f37c
L_f35a: sub al,0x2
L_f35c: jz short L_f382
L_f35e: sub al,0x2
L_f360: jz short L_f388
L_f362: sub al,0x2
L_f364: jz short L_f376
L_f366: jmp short L_f320
L_f368: call ansi_unread_byte
L_f36b: pop si
L_f36c: ret
; bytes REA does not decode as code
L_f36d: db 0x90
L_f36e: mov ax,[terminal_attr_normal]
L_f371: mov [attribute_current],ax
L_f374: pop si
L_f375: ret
L_f376: call attributes_reverse
L_f379: pop si
L_f37a: ret
; bytes REA does not decode as code
L_f37b: db 0x90
L_f37c: call attributes_reverse
L_f37f: jmp short L_f397
; bytes REA does not decode as code
L_f381: db 0x90
L_f382: call attributes_underline
L_f385: pop si
L_f386: ret
; bytes REA does not decode as code
L_f387: db 0x90
L_f388: call attributes_underline
L_f38b: jmp short L_f397
; bytes REA does not decode as code
L_f38d: db 0x90
L_f38e: call attributes_preset
L_f391: pop si
L_f392: ret
; bytes REA does not decode as code
L_f393: db 0x90
L_f394: call attributes_preset
L_f397: call attributes_blink
L_f39a: pop si
L_f39b: ret

terminal_tvi_read_decimal_param:
        push bp
L_f39d: mov_load bp,sp
L_f39f: sub sp,0x4
L_f3a2: push di
L_f3a3: push si
L_f3a4: sub_load di,di
L_f3a6: jmp short L_f3b1
L_f3a8: cmp si,0x3a
L_f3ab: jnl short L_f3bb
L_f3ad: mov [bp+di-0x4],al
L_f3b0: inc di
L_f3b1: call uart_header_byte
L_f3b4: mov_load si,ax
L_f3b6: cmp si,0x2f
L_f3b9: jg short L_f3a8
L_f3bb: cmp si,0x52
L_f3be: jz short L_f3c5
L_f3c0: cmp si,0x43
L_f3c3: jnz short L_f3c9
L_f3c5: or_load di,di
L_f3c7: jz short L_f3e6
L_f3c9: cmp si,0x20
L_f3cc: jz short L_f3b1
L_f3ce: or_load si,si
L_f3d0: jz short L_f3b1
L_f3d2: cmp si,0x7f
L_f3d5: jz short L_f3b1
L_f3d7: cmp si,0x1b
L_f3da: jnz short L_f3eb
L_f3dc: call ansi_unread_byte
L_f3df: pop si
L_f3e0: pop di
L_f3e1: mov_load sp,bp
L_f3e3: pop bp
L_f3e4: ret
; bytes REA does not decode as code
L_f3e5: db 0x90
L_f3e6: mov byte [bp+di-0x4],0x31
L_f3ea: inc di
L_f3eb: or_load di,di
L_f3ed: jz short L_f40b
L_f3ef: mov byte [bp+di-0x4],0x0
L_f3f3: lea ax,[bp-0x4]
L_f3f6: push ax
L_f3f7: call crt_atoi
L_f3fa: add sp,0x2
L_f3fd: mov bx,[tvi_numeric_param_count]
L_f401: shl bx,1
L_f403: mov [bx-0x34c4],ax
L_f407: inc word [tvi_numeric_param_count]
L_f40b: pop si
L_f40c: pop di
L_f40d: mov_load sp,bp
L_f40f: pop bp
L_f410: ret
; bytes REA does not decode as code
L_f411: db 0x90

SECTION rf47b start=1858 vstart=0xf47b
L_f47b: nop

SECTION rf50a start=1859 vstart=0xf50a

terminal_tvi_cursor_rect_op:
        push bp
L_f50b: mov_load bp,sp
L_f50d: sub sp,0x2
L_f510: push di
L_f511: push si
L_f512: mov si,[screen_right_column]
L_f516: mov word [bp-0x2],0x0
L_f51b: call ui_cursor_push
L_f51e: call uart_header_byte
L_f521: mov_load di,ax
L_f523: add di,[screen_cursor_column]
L_f527: sub di,0x20
L_f52a: cmp word [screen_viewport_enabled],0x0
L_f52f: jz short L_f546
L_f531: cmp word [screen_viewport_active],0x0
L_f536: jz short L_f540
L_f538: mov si,[screen_columns]
L_f53c: dec si
L_f53d: jmp short L_f546
; bytes REA does not decode as code
L_f53f: db 0x90
L_f540: mov ax,[screen_viewport_left]
L_f543: mov [bp-0x2],ax
L_f546: cmp_load si,di
L_f548: jnl short L_f54c
L_f54a: mov_load di,si
L_f54c: call uart_header_byte
L_f54f: mov_load si,ax
L_f551: add si,[screen_cursor_row]
L_f555: sub si,0x20
L_f558: cmp [screen_bottom_row],si
L_f55c: jnl short L_f562
L_f55e: mov si,[screen_bottom_row]
L_f562: cmp [screen_cursor_row],si
L_f566: jz short L_f595
L_f568: cmp [screen_cursor_column],di
L_f56c: jz short L_f595
L_f56e: mov al,[screen_cursor_column]
L_f571: mov cl,[bp-0x2]
L_f574: sub_load al,cl
L_f576: mov ah,[screen_cursor_row]
L_f57a: push ax
L_f57b: mov_load ax,di
L_f57d: sub_load al,cl
L_f57f: sub_load ah,ah
L_f581: mov_load cx,si
L_f583: mov_load ch,cl
L_f585: sub_load cl,cl
L_f587: or_load ax,cx
L_f589: push ax
L_f58a: push word [attribute_current]
L_f58e: push word [0x7ab2]
L_f592: call ui_draw_frame
L_f595: call ui_cursor_pop
L_f598: pop si
L_f599: pop di
L_f59a: mov_load sp,bp
L_f59c: pop bp
L_f59d: ret

terminal_tvi_protect_mode_on:
        push si
L_f59f: mov word [screen_attribute_checks],0x1
L_f5a5: mov word [0x1d22],0x0
L_f5ab: mov bx,[screen_cursor_cell]
L_f5af: mov si,[screen_flag_plane]
L_f5b3: test byte [bx+si],0x81
L_f5b6: jz short L_f5c0
L_f5b8: mov ax,0x1
L_f5bb: push ax
L_f5bc: push bx
L_f5bd: call screen_adjust_attribute_boundary
L_f5c0: pop si
L_f5c1: ret

terminal_tvi_protect_mode_off:
        mov word [screen_attribute_checks],0x0
L_f5c8: cmp word [0x903e],0x0
L_f5cd: jz short L_f5d6
L_f5cf: mov ax,[0xd004]
L_f5d2: mov [0x1d22],ax
L_f5d5: ret
L_f5d6: mov ax,0x1
L_f5d9: mov [0x1d22],ax
L_f5dc: ret
; bytes REA does not decode as code
L_f5dd: db 0x90

terminal_tvi_program_function_key:
        push bp
L_f5df: mov_load bp,sp
L_f5e1: sub sp,0x8e
L_f5e5: push di
L_f5e6: push si
L_f5e7: call uart_header_byte
L_f5ea: mov_load si,ax
L_f5ec: cmp si,0x7f
L_f5ef: jnz short L_f5f4
L_f5f1: jmp near L_f853
L_f5f4: mov word [bp-0x2],0x8
L_f5f9: cmp si,0x28
L_f5fc: jnz short L_f61c
L_f5fe: cmp word [0x3254],0x0
L_f603: jz short L_f616
L_f605: mov ax,0x82
L_f608: push ax
L_f609: call terminal_tvi_read_status_text
L_f60c: add sp,0x2
L_f60f: pop si
L_f610: pop di
L_f611: mov_load sp,bp
L_f613: pop bp
L_f614: ret
; bytes REA does not decode as code
L_f615: db 0x90
L_f616: mov ax,0x4e
L_f619: jmp short L_f608
; bytes REA does not decode as code
L_f61b: db 0x90
L_f61c: mov [bp-0x4],si
L_f61f: sub_load di,di
L_f621: call uart_header_byte
L_f624: mov_load si,ax
L_f626: cmp si,0xd
L_f629: jz short L_f63a
L_f62b: cmp si,0x7f
L_f62e: jz short L_f63a
L_f630: mov [bp+di-0x8a],al
L_f634: inc di
L_f635: cmp di,0x8
L_f638: jl short L_f621
L_f63a: cmp si,0x7f
L_f63d: jz short L_f642
L_f63f: mov si,0xd
L_f642: mov byte [bp+di-0x8a],0x0
L_f647: cmp si,0xd
L_f64a: jz short L_f64f
L_f64c: jmp near L_f6f8
L_f64f: cmp word [bp-0x4],0x2f
L_f653: jng short L_f687
L_f655: cmp word [bp-0x4],0x40
L_f659: jnl short L_f687
L_f65b: mov bx,[bp-0x4]
L_f65e: mov_load ax,bx
L_f660: shl bx,1
L_f662: shl bx,1
L_f664: shl bx,1
L_f666: add_load bx,ax
L_f668: lea di,[bp-0x8a]
L_f66c: lea si,[bx-0x3566]
L_f670: push ss
L_f671: pop es
L_f672: mov cx,0xffff
L_f675: xor_load ax,ax
L_f677: repne scasb
L_f679: not cx
L_f67b: sub_load di,cx
L_f67d: xchg di,si
L_f67f: shr cx,1
L_f681: rep movsw
L_f683: adc_load cx,cx
L_f685: rep movsb
L_f687: cmp word [bp-0x4],0x28
L_f68b: jnz short L_f6bb
L_f68d: mov bx,0xcc4a
L_f690: add bx,0x9
L_f693: mov byte [bx-0x9],0x0
L_f697: cmp bx,0xcc92
L_f69b: jc short L_f690
L_f69d: lea di,[bp-0x8a]
L_f6a1: mov si,0xcc4a
L_f6a4: push ss
L_f6a5: pop es
L_f6a6: mov cx,0xffff
L_f6a9: xor_load ax,ax
L_f6ab: repne scasb
L_f6ad: not cx
L_f6af: sub_load di,cx
L_f6b1: xchg di,si
L_f6b3: shr cx,1
L_f6b5: rep movsw
L_f6b7: adc_load cx,cx
L_f6b9: rep movsb
L_f6bb: mov word [tvi_labels_visible],0x0
L_f6c1: mov dx,0xcc4a
L_f6c4: mov ax,0x7553
L_f6c7: mov cx,0x1
L_f6ca: mov_load di,ax
L_f6cc: mov_load si,dx
L_f6ce: push ds
L_f6cf: pop es
L_f6d0: shr cx,1
L_f6d2: sbb_load ax,ax
L_f6d4: cmp_load cx,cx
L_f6d6: repe cmpsw
L_f6d8: jnz short L_f6de
L_f6da: sub_load cx,ax
L_f6dc: repe cmpsb
L_f6de: jz short L_f6e6
L_f6e0: mov word [tvi_labels_visible],0x1
L_f6e6: add dx,0x9
L_f6e9: cmp dx,0xcc92
L_f6ed: jc short L_f6c4
L_f6ef: call screen_viewport_refresh
L_f6f2: pop si
L_f6f3: pop di
L_f6f4: mov_load sp,bp
L_f6f6: pop bp
L_f6f7: ret
L_f6f8: cmp word [bp-0x4],0x3f
L_f6fc: jg short L_f701
L_f6fe: jmp near L_f79f
L_f701: cmp word [bp-0x4],0x48
L_f705: jl short L_f70a
L_f707: jmp near L_f79f
L_f70a: cmp byte [bp-0x8a],0x0
L_f70f: jz short L_f746
L_f711: mov bx,[bp-0x4]
L_f714: mov_load ax,bx
L_f716: shl bx,1
L_f718: shl bx,1
L_f71a: shl bx,1
L_f71c: add_load bx,ax
L_f71e: add bx,0xc976
L_f722: mov [bp-0x8c],bx
L_f726: lea di,[bp-0x8a]
L_f72a: mov_load si,bx
L_f72c: push ss
L_f72d: pop es
L_f72e: mov cx,0xffff
L_f731: xor_load ax,ax
L_f733: repne scasb
L_f735: not cx
L_f737: sub_load di,cx
L_f739: xchg di,si
L_f73b: shr cx,1
L_f73d: rep movsw
L_f73f: adc_load cx,cx
L_f741: rep movsb
L_f743: jmp short L_f773
; bytes REA does not decode as code
L_f745: db 0x90
L_f746: mov bx,[bp-0x4]
L_f749: mov_load ax,bx
L_f74b: shl bx,1
L_f74d: shl bx,1
L_f74f: shl bx,1
L_f751: add_load bx,ax
L_f753: mov_load ax,bx
L_f755: add bx,0xc976
L_f759: mov [bp-0x8c],bx
L_f75d: mov byte [bx],0x1
L_f760: mov_load bx,ax
L_f762: mov cl,[bp-0x4]
L_f765: mov [bx-0x3689],cl
L_f769: mov byte [bx-0x3688],0xd
L_f76e: mov byte [bx-0x3687],0x0
L_f773: mov bx,[bp-0x4]
L_f776: mov_load ax,bx
L_f778: shl bx,1
L_f77a: add_load bx,ax
L_f77c: shl bx,1
L_f77e: shl bx,1
L_f780: lea si,[bx+0x3138]
L_f784: push ds
L_f785: pop es
L_f786: mov di,[bp-0x8c]
L_f78a: mov cx,0xffff
L_f78d: xor_load ax,ax
L_f78f: repne scasb
L_f791: not cx
L_f793: sub_load di,cx
L_f795: xchg di,si
L_f797: shr cx,1
L_f799: rep movsw
L_f79b: adc_load cx,cx
L_f79d: rep movsb
L_f79f: cmp word [bp-0x4],0x47
L_f7a3: jg short L_f7a8
L_f7a5: jmp near L_f853
L_f7a8: cmp word [bp-0x4],0x50
L_f7ac: jl short L_f7b1
L_f7ae: jmp near L_f853
L_f7b1: cmp byte [bp-0x8a],0x0
L_f7b6: jz short L_f7ec
L_f7b8: mov bx,[bp-0x4]
L_f7bb: mov_load ax,bx
L_f7bd: shl bx,1
L_f7bf: shl bx,1
L_f7c1: shl bx,1
L_f7c3: add_load bx,ax
L_f7c5: add bx,0xc92e
L_f7c9: mov [bp-0x8e],bx
L_f7cd: lea di,[bp-0x8a]
L_f7d1: mov_load si,bx
L_f7d3: push ss
L_f7d4: pop es
L_f7d5: mov cx,0xffff
L_f7d8: xor_load ax,ax
L_f7da: repne scasb
L_f7dc: not cx
L_f7de: sub_load di,cx
L_f7e0: xchg di,si
L_f7e2: shr cx,1
L_f7e4: rep movsw
L_f7e6: adc_load cx,cx
L_f7e8: rep movsb
L_f7ea: jmp short L_f819
L_f7ec: mov bx,[bp-0x4]
L_f7ef: mov_load ax,bx
L_f7f1: shl bx,1
L_f7f3: shl bx,1
L_f7f5: shl bx,1
L_f7f7: add_load bx,ax
L_f7f9: mov_load ax,bx
L_f7fb: add bx,0xc92e
L_f7ff: mov [bp-0x8e],bx
L_f803: mov byte [bx],0x1
L_f806: mov_load bx,ax
L_f808: mov cl,[bp-0x4]
L_f80b: mov [bx-0x36d1],cl
L_f80f: mov byte [bx-0x36d0],0xd
L_f814: mov byte [bx-0x36cf],0x0
L_f819: mov cx,0x30
L_f81c: cmp word [bp-0x4],0x49
L_f820: jng short L_f825
L_f822: mov cx,0x24
L_f825: mov bx,[bp-0x4]
L_f828: sub_load bx,cx
L_f82a: mov_load ax,bx
L_f82c: shl bx,1
L_f82e: add_load bx,ax
L_f830: shl bx,1
L_f832: shl bx,1
L_f834: lea si,[bx+0x3378]
L_f838: push ds
L_f839: pop es
L_f83a: mov di,[bp-0x8e]
L_f83e: mov cx,0xffff
L_f841: xor_load ax,ax
L_f843: repne scasb
L_f845: not cx
L_f847: sub_load di,cx
L_f849: xchg di,si
L_f84b: shr cx,1
L_f84d: rep movsw
L_f84f: adc_load cx,cx
L_f851: rep movsb
L_f853: pop si
L_f854: pop di
L_f855: mov_load sp,bp
L_f857: pop bp
L_f858: ret
; bytes REA does not decode as code
L_f859: db 0x90

terminal_tvi_clear_screen:
        push bp
L_f85b: mov_load bp,sp
L_f85d: sub sp,0x10
L_f860: push di
L_f861: push si
L_f862: mov di,[bp+0x4]
L_f865: cmp di,0x2e
L_f868: jnz short L_f88a
L_f86a: cmp word [0x903e],0x0
L_f86f: jnz short L_f882
L_f871: cmp word [0x9018],0x0
L_f876: jnz short L_f882
L_f878: call terminal_tvi_set_cursor_style
L_f87b: pop si
L_f87c: pop di
L_f87d: mov_load sp,bp
L_f87f: pop bp
L_f880: ret
; bytes REA does not decode as code
L_f881: db 0x90
L_f882: call uart_header_byte
L_f885: mov [bp-0x3],al
L_f888: jmp short L_f88e
L_f88a: mov byte [bp-0x3],0x20
L_f88e: cmp di,0x21
L_f891: jnz short L_f89c
L_f893: call terminal_tvi_set_video_attribute
L_f896: mov al,[attribute_current]
L_f899: mov [bp-0x1],al
L_f89c: sub_load ax,ax
L_f89e: mov [bp-0xc],ax
L_f8a1: mov [bp-0xe],ax
L_f8a4: lea ax,[bp-0x10]
L_f8a7: push ax
L_f8a8: call attribute_position_to_video
L_f8ab: cmp word [screen_attribute_checks],0x0
L_f8b0: jnz short L_f8b5
L_f8b2: jmp near L_f974
L_f8b5: cmp di,0x3a
L_f8b8: jnz short L_f8cc
L_f8ba: cmp word [tvi_protect_write_mode],0x0
L_f8bf: jz short L_f8cc
L_f8c1: cmp word [0x904c],0x0
L_f8c6: jnz short L_f8cc
L_f8c8: sub_load dx,dx
L_f8ca: jmp short L_f8cf
L_f8cc: mov dx,0x1
L_f8cf: sub_load si,si
L_f8d1: cmp [screen_cell_count],si
L_f8d5: jz short L_f948
L_f8d7: mov [bp-0x6],dx
L_f8da: cmp word [bp-0x6],0x0
L_f8de: jz short L_f90e
L_f8e0: mov bx,[screen_flag_plane]
L_f8e4: test byte [bx+si],0x81
L_f8e7: jnz short L_f937
L_f8e9: cmp di,0x21
L_f8ec: jnz short L_f91e
L_f8ee: or byte [bx+si],0x80
L_f8f1: mov al,[bp-0x1]
L_f8f4: mov bx,[screen_attribute_plane]
L_f8f8: mov [bx+si],al
L_f8fa: inc word [bp-0xa]
L_f8fd: mov al,[terminal_attr_normal]
L_f900: push ax
L_f901: lea ax,[bp-0x10]
L_f904: push ax
L_f905: call attribute_repair_write
L_f908: dec word [bp-0xa]
L_f90b: jmp short L_f91e
; bytes REA does not decode as code
L_f90d: db 0x90
L_f90e: mov bx,[screen_flag_plane]
L_f912: and byte [bx+si],0x7f
L_f915: mov bx,[screen_flag_plane]
L_f919: test byte [bx+si],0x1
L_f91c: jnz short L_f937
L_f91e: mov al,[bp-0x3]
L_f921: push ax
L_f922: lea ax,[bp-0x10]
L_f925: push ax
L_f926: call attribute_repair_write
L_f929: cmp word [tvi_protect_write_mode],0x0
L_f92e: jz short L_f937
L_f930: mov bx,[screen_flag_plane]
L_f934: or byte [bx+si],0x1
L_f937: lea ax,[bp-0x10]
L_f93a: push ax
L_f93b: call attribute_repair_advance
L_f93e: inc si
L_f93f: cmp [screen_cell_count],si
L_f943: ja short L_f8da
L_f945: mov dx,[bp-0x6]
L_f948: or_load dx,dx
L_f94a: jz short L_f96a
L_f94c: cmp di,0x2e
L_f94f: jnz short L_f958
L_f951: cmp word [tvi_protect_write_mode],0x0
L_f956: jnz short L_f96a
L_f958: cmp di,0x21
L_f95b: jz short L_f960
L_f95d: jmp near L_fa31
L_f960: cmp word [screen_attribute_checks],0x0
L_f965: jnz short L_f96a
L_f967: jmp near L_fa31
L_f96a: sub_load ax,ax
L_f96c: push ax
L_f96d: call erase_repair_attributes
L_f970: jmp near L_fa31
; bytes REA does not decode as code
L_f973: db 0x90
L_f974: mov si,[bp+0x4]
L_f977: cmp si,0x21
L_f97a: jnz short L_f98f
L_f97c: mov al,[bp-0x1]
L_f97f: sub_load ah,ah
L_f981: mov dx,[screen_attribute_plane]
L_f985: mov cx,[screen_cell_count]
L_f989: mov_load di,dx
L_f98b: push ds
L_f98c: pop es
L_f98d: rep stosb
L_f98f: cmp word [tvi_protect_write_mode],0x1
L_f994: sbb_load al,al
L_f996: inc al
L_f998: mov [bp-0x1],al
L_f99b: cmp si,0x21
L_f99e: jnz short L_f9a4
L_f9a0: or byte [bp-0x1],0x80
L_f9a4: mov al,[bp-0x1]
L_f9a7: sub_load ah,ah
L_f9a9: mov dx,[screen_flag_plane]
L_f9ad: mov cx,[screen_cell_count]
L_f9b1: mov_load di,dx
L_f9b3: push ds
L_f9b4: pop es
L_f9b5: rep stosb
L_f9b7: cmp si,0x21
L_f9ba: jnz short L_f9c2
L_f9bc: mov al,[terminal_attr_normal]
L_f9bf: jmp short L_f9c5
; bytes REA does not decode as code
L_f9c1: db 0x90
L_f9c2: mov al,[screen_erase_attribute]
L_f9c5: mov [bp-0x4],al
L_f9c8: cmp si,0x2e
L_f9cb: jnz short L_f9df
L_f9cd: cmp word [tvi_protect_write_mode],0x0
L_f9d2: jz short L_f9df
L_f9d4: mov al,[terminal_attr_dim]
L_f9d7: xor al,[bp-0x4]
L_f9da: and al,0x7
L_f9dc: xor [bp-0x4],al
L_f9df: mov ah,[bp-0x3]
L_f9e2: sub_load al,al
L_f9e4: mov_load di,ax
L_f9e6: mov al,[bp-0x4]
L_f9e9: sub_load ah,ah
L_f9eb: or_load di,ax
L_f9ed: mov word [bp-0x2],0x0
L_f9f2: mov ax,[screen_video_row_bytes]
L_f9f5: imul word [0x334c]
L_f9f9: mov_load si,ax
L_f9fb: or_load si,si
L_f9fd: jz short L_fa1a
L_f9ff: mov [bp-0x8],si
L_fa02: mov si,[bp-0x2]
L_fa05: mov [bp-0x6],di
L_fa08: push di
L_fa09: push si
L_fa0a: push word [screen_columns]
L_fa0e: call text_fill_cells
L_fa11: add si,[screen_video_row_bytes]
L_fa15: cmp si,[bp-0x8]
L_fa18: jc short L_fa08
L_fa1a: cmp word [screen_viewport_enabled],0x0
L_fa1f: jz short L_fa31
L_fa21: push word [snapshot_buffer_far+2]
L_fa25: push word [snapshot_buffer_far]
L_fa29: push di
L_fa2a: push word [screen_cell_count]
L_fa2e: call erase_far_fill
L_fa31: call terminal_control_home
L_fa34: pop si
L_fa35: pop di
L_fa36: mov_load sp,bp
L_fa38: pop bp
L_fa39: ret

terminal_tvi_label_line_toggle:
        call uart_header_byte
L_fa3d: mov cx,0x2
L_fa40: cwd
L_fa41: idiv cx
L_fa43: or_load dx,dx
L_fa45: jz short L_fa4d
L_fa47: mov word [tvi_labels_visible],0x0
L_fa4d: jmp near screen_viewport_refresh

terminal_tvi_set_cursor_style:
        call uart_header_byte
L_fa53: sub ax,strict word 0x30
L_fa56: cmp ax,strict word 0xb
L_fa59: ja short L_fac2
L_fa5b: shl ax,1
L_fa5d: xchg ax,bx
L_fa5e: jmp word near [cs:bx-0x59c]
; bytes REA does not decode as code
L_fa63: db 0x90,0x7c,0xfa,0x84,0xfa,0x98,0xfa,0xa0,0xfa,0xa0,0xfa,0x98,0xfa,0xc2,0xfa,0xc2
        db 0xfa,0xc2,0xfa,0xc2,0xfa,0xa8,0xfa,0xb6,0xfa
L_fa7c: and byte [cursor_shape_flags],0xfb
L_fa81: jmp short L_fac2
; bytes REA does not decode as code
L_fa83: db 0x90
L_fa84: or byte [cursor_shape_flags],0x4
L_fa89: cmp word [0x9004],0x0
L_fa8e: jz short L_fac2
L_fa90: and byte [cursor_shape_flags],0xfe
L_fa95: jmp short L_fac2
; bytes REA does not decode as code
L_fa97: db 0x90
L_fa98: or byte [cursor_shape_flags],0x4
L_fa9d: jmp short L_fa90
; bytes REA does not decode as code
L_fa9f: db 0x90
L_faa0: or byte [cursor_shape_flags],0x5
L_faa5: jmp short L_fac2
; bytes REA does not decode as code
L_faa7: db 0x90
L_faa8: cmp word [0x903e],0x0
L_faad: jz short L_facc
L_faaf: sub_load ax,ax
L_fab1: push ax
L_fab2: call modes_screen_width
L_fab5: ret
L_fab6: cmp word [0x903e],0x0
L_fabb: jz short L_facc
L_fabd: mov ax,0x1
L_fac0: jmp short L_fab1
L_fac2: push word [cursor_shape_flags]
L_fac6: call modes_cursor_shape
L_fac9: add sp,0x2
L_facc: ret
; bytes REA does not decode as code
L_facd: db 0x90

terminal_tvi_write_attribute_cell:
        push si
L_facf: mov al,0x20
L_fad1: push ax
L_fad2: push word [terminal_attr_normal]
L_fad6: call text_write_bios
L_fad9: mov bx,[screen_cursor_cell]
L_fadd: mov si,[screen_flag_plane]
L_fae1: or byte [bx+si],0x80
L_fae4: mov al,[attribute_current]
L_fae7: mov bx,[screen_cursor_cell]
L_faeb: mov si,[screen_attribute_plane]
L_faef: mov [bx+si],al
L_faf1: mov ax,0x1
L_faf4: push ax
L_faf5: call erase_repair_attributes
L_faf8: call screen_cursor_right
L_fafb: pop si
L_fafc: ret
; bytes REA does not decode as code
L_fafd: db 0x90

terminal_tvi_read_status_text:
        push bp
L_faff: mov_load bp,sp
L_fb01: push di
L_fb02: push si
L_fb03: sub_load di,di
L_fb05: mov word [tvi_status_text_ptr],0xcc9e
L_fb0b: jmp short L_fb42
; bytes REA does not decode as code
L_fb0d: db 0x90
L_fb0e: call uart_header_byte
L_fb11: mov_load si,ax
L_fb13: cmp si,0xd
L_fb16: jz short L_fb48
L_fb18: cmp si,0x1b
L_fb1b: jnz short L_fb2b
L_fb1d: call uart_header_byte
L_fb20: cmp ax,strict word 0x47
L_fb23: jnz short L_fb42
L_fb25: call uart_header_byte
L_fb28: mov si,0x20
L_fb2b: cmp si,0xffffffffffffffff
L_fb2e: jz short L_fb48
L_fb30: cmp [screen_columns],di
L_fb34: jc short L_fb42
L_fb36: mov_load ax,si
L_fb38: mov bx,[tvi_status_text_ptr]
L_fb3c: mov [bx],al
L_fb3e: inc word [tvi_status_text_ptr]
L_fb42: inc di
L_fb43: cmp [bp+0x4],di
L_fb46: jnl short L_fb0e
L_fb48: mov bx,[tvi_status_text_ptr]
L_fb4c: mov byte [bx],0x0
L_fb4f: cmp word [0x9018],0x0
L_fb54: jnz short L_fb5d
L_fb56: cmp word [0x399a],0x0
L_fb5b: jz short L_fb66
L_fb5d: mov word [0x399a],0x1
L_fb63: call screen_viewport_refresh
L_fb66: pop si
L_fb67: pop di
L_fb68: mov_load sp,bp
L_fb6a: pop bp
L_fb6b: ret
; bytes REA does not decode as code
L_fb6c: db 0x00,0x00,0x00,0x00
