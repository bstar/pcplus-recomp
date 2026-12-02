; Recovered PCPlus 2.01 overlay 17: ranges no named module covers yet.
; Not original source: an exact, editable re-expression of original PCPlus 2.01
; bytes (SHA-256 6401ccfddaf3aa5fe923ddeb5a76423b9216880dff6be2891e38ffcce8716904). Each SECTION holds one range at its original address;
; the flat output is the ranges concatenated. Calls between sections use labels;
; ext_XXXX are unnamed services outside every range.
BITS 16
CPU 8086
%define screen_set_cursor 0x1bbe
%define attributes_reset 0x24da
%define terminal_clear_home 0x24e2
%define ui_window_draw 0x4056
%define aspect_console_decode 0x4934
%define aspect_dispatch_read 0x4cb4
%define aspect_poll_escape 0x4e34
%define aspect_string_error 0x4efb
%define keyboard_read 0x64fe
%define keyboard_peek 0x651a
%define ui_write_string 0x6bf0
%define erase_scroll_down 0x6ec2
%define erase_scroll_up 0x6edc
%define program_get_ds 0x76b0
%define sound_tone 0x7722
%define elapsed_gettime 0x778c
%define crt_strcpy 0x8268
%define crt_sprintf 0x82b6
%define crt_memmove 0x85b4
%define crt_strchr 0x8c2a
%define crt_strlen 0x8d18
%define crt_itoa 0x8e6c
%define crt_fputs 0x8e88
%define crt_strupr 0x9128
%define native_string_far_copy 0x9286
%define crt_strcmp 0x9476
%define crt_memcmp 0x9ac0
%define crt_ltoa 0x9ae8
%define crt_ldiv_assign 0x9af2
%define crt_lmod_assign 0x9b12
%define aspect_long_multiply 0x9b90
%define crt_lshl_assign 0x9bb0
%define aspect_long_shift_right 0x9bcc
%define uart_transmit_byte 0xab0b
%define uart_clear_receive_buffer 0xabca
%define aspect_ops_float_transform 0xd408
%define aspect_ops_float_operand 0xd446
%define aspect_ops_metadata 0xd4a5
%define aspect_ops_store_result 0xd4b9
%define aspect_ops_load_first 0xd50f
%define aspect_script_file_status 0xd943
%define aspect_script_file_lookup 0xd956
%define aspect_operand_is_integer 0xdb10
%define aspect_operand_is_long 0xdb2b
%define aspect_word_divisible_by_ten 0xdb65
%define aspect_expr_boolean 0xdb7d
%define aspect_expr_signed 0xdbc6
%define aspect_expr_stage 0xdbdd
%define aspect_operand_read_integer 0xdc48
%define aspect_operand_read_long 0xdcc1
%define aspect_expr_read_float 0xdd26
%define aspect_string_bounded_integer 0xdd68
%define aspect_break_operand 0xdd9c
%define aspect_read_screen_row 0xddcd
%define aspect_read_screen_column 0xddd8
%define aspect_string_byte_operand 0xdde3
%define aspect_read_length_operand 0xde11
%define aspect_get_read_position 0xde27
%define aspect_string_store_integer 0xde3a
%define aspect_read_string_operand 0xdf04
%define aspect_read_string_writable 0xdf0b
%define aspect_commit_staged_string 0xe0a4
%define aspect_read_option_present 0xe0e4
%define aspect_flow_read_dword 0xe176
%define aspect_find_number_start 0xea7f
%define aspect_copy_string_result 0xf0b5
%define config_wide_terminal 0x1d2e ; DS global
%define terminal_attr_normal 0x1d32 ; DS global
%define screen_cursor_row 0x399c ; DS global
%define screen_cursor_column 0x399e ; DS global
%define aspect_scratch_string 0x4b06 ; DS global
%define screen_rows 0x7a74 ; DS global
%define aspect_failure_flag 0xd124 ; DS global
%define aspect_acc_integer 0xd474 ; DS global
%define aspect_acc_long 0xd476 ; DS global
%define aspect_float_arg0 0xe142 ; DS global
%define aspect_float_arg1 0xe144 ; DS global
%define aspect_format_arg_types 0xe146 ; DS global
%define aspect_float_args 0xe150 ; DS global
%define aspect_when_active_count 0xe2f8 ; DS global
%define aspect_when_disconnect_armed 0xe2fa ; DS global
%define aspect_operand_lookahead 0xe38c ; DS global
%define aspect_when_case_sensitive 0xe398 ; DS global
%define aspect_numeric_type 0xe3c0 ; DS global
%define aspect_result_type 0xe3c2 ; DS global
%include "encodings.inc"
%include "lift.inc"

SECTION re660 start=0 vstart=0xe660

aspect_cmd_atsay:
        push bp
L_e661: mov_load bp,sp
L_e663: sub sp,0x2
L_e666: push di
L_e667: push si
L_e668: mov si,[aspect_scratch_string]
L_e66c: call aspect_get_read_position
L_e66f: mov_load di,ax
L_e671: call aspect_string_byte_operand
L_e674: mov [bp-0x2],ax
L_e677: call aspect_dispatch_read
L_e67a: mov [aspect_operand_lookahead],ax
L_e67d: mov cx,0xa
L_e680: cwd
L_e681: idiv cx
L_e683: mov_load ax,dx
L_e685: or_load ax,ax
L_e687: jz short L_e694
L_e689: dec ax
L_e68a: jz short L_e69b
L_e68c: dec ax
L_e68d: jz short L_e6ab
L_e68f: dec ax
L_e690: jz short L_e6bc
L_e692: jmp short L_e6c3
L_e694: call aspect_read_string_operand
L_e697: mov_load si,ax
L_e699: jmp short L_e6c3
L_e69b: mov_load ax,cx
L_e69d: push ax
L_e69e: push si
L_e69f: call aspect_operand_read_integer
L_e6a2: push ax
L_e6a3: call crt_itoa
L_e6a6: add sp,0x6
L_e6a9: jmp short L_e6c3
L_e6ab: mov_load ax,cx
L_e6ad: push ax
L_e6ae: push si
L_e6af: call aspect_operand_read_long
L_e6b2: push dx
L_e6b3: push ax
L_e6b4: call crt_ltoa
L_e6b7: add sp,0x8
L_e6ba: jmp short L_e6c3
L_e6bc: call aspect_expr_read_float
L_e6bf: push ax
L_e6c0: call aspect_float_to_scratch
L_e6c3: push di
L_e6c4: push word [bp-0x2]
L_e6c7: push si
L_e6c8: call ui_write_string
L_e6cb: pop si
L_e6cc: pop di
L_e6cd: mov_load sp,bp
L_e6cf: pop bp
L_e6d0: ret

aspect_cmd_box:
        push bp
L_e6d2: mov_load bp,sp
L_e6d4: sub sp,0x2
L_e6d7: push di
L_e6d8: push si
L_e6d9: call aspect_get_read_position
L_e6dc: mov_load di,ax
L_e6de: call aspect_get_read_position
L_e6e1: mov_load si,ax
L_e6e3: sub_load ax,ax
L_e6e5: push ax
L_e6e6: push di
L_e6e7: push si
L_e6e8: call aspect_string_byte_operand
L_e6eb: push ax
L_e6ec: mov [bp-0x2],ax
L_e6ef: call erase_scroll_up
L_e6f2: push di
L_e6f3: push si
L_e6f4: push word [bp-0x2]
L_e6f7: call ui_window_draw
L_e6fa: pop si
L_e6fb: pop di
L_e6fc: mov_load sp,bp
L_e6fe: pop bp
L_e6ff: ret

aspect_cmd_clear:
        call aspect_read_option_present
L_e703: or_load ax,ax
L_e705: jz short L_e710
L_e707: call aspect_string_byte_operand
L_e70a: mov [terminal_attr_normal],ax
L_e70d: call attributes_reset
L_e710: jmp near terminal_clear_home

aspect_cmd_computc:
        call aspect_operand_read_integer
L_e716: push ax
L_e717: call uart_transmit_byte
L_e71a: ret

aspect_cmd_dscroll:
        sub_load ax,ax
L_e71d: push ax
L_e71e: push word [screen_rows]
L_e722: call aspect_string_bounded_integer
L_e725: push ax
L_e726: call aspect_get_read_position
L_e729: push ax
L_e72a: call aspect_get_read_position
L_e72d: push ax
L_e72e: call aspect_string_byte_operand
L_e731: push ax
L_e732: call erase_scroll_down
L_e735: ret

aspect_cmd_fatsay:
        call aspect_get_read_position
L_e739: push ax
L_e73a: call aspect_string_byte_operand
L_e73d: push ax
L_e73e: call aspect_format_string
L_e741: push ax
L_e742: call ui_write_string
L_e745: ret

aspect_cmd_fstrfmt:
        push si
L_e747: call aspect_script_file_lookup
L_e74a: mov_load si,ax
L_e74c: push si
L_e74d: call aspect_format_string
L_e750: push ax
L_e751: call crt_fputs
L_e754: pop bx
L_e755: pop bx
L_e756: push si
L_e757: call aspect_script_file_status
L_e75a: pop si
L_e75b: ret

aspect_cmd_getcur:
        push word [screen_cursor_row]
L_e760: call aspect_string_store_integer
L_e763: push word [screen_cursor_column]
L_e767: call aspect_string_store_integer
L_e76a: ret

SECTION re79a start=267 vstart=0xe79a

aspect_cmd_key2ascii:
        push si
L_e79b: call aspect_operand_read_integer
L_e79e: mov_load si,ax
L_e7a0: push si
L_e7a1: cmp si,0x100
L_e7a5: jc short L_e7ac
L_e7a7: mov ax,0x7767
L_e7aa: jmp short L_e7af
L_e7ac: mov ax,0x7764
L_e7af: push ax
L_e7b0: call aspect_read_string_writable
L_e7b3: push ax
L_e7b4: call crt_sprintf
L_e7b7: add sp,0x6
L_e7ba: call aspect_commit_staged_string
L_e7bd: pop si
L_e7be: ret

aspect_cmd_keyget:
        push si
L_e7c0: call keyboard_read
L_e7c3: mov_load si,ax
L_e7c5: call aspect_read_option_present
L_e7c8: or_load ax,ax
L_e7ca: jz short L_e7d0
L_e7cc: push si
L_e7cd: call aspect_string_store_integer
L_e7d0: pop si
L_e7d1: ret

aspect_cmd_kflush:
        push bp
L_e7d3: mov_load bp,sp
L_e7d5: jmp short L_e7da
L_e7d7: call keyboard_read
L_e7da: call keyboard_peek
L_e7dd: or_load ax,ax
L_e7df: jnz short L_e7d7
L_e7e1: mov_load sp,bp
L_e7e3: pop bp
L_e7e4: ret

aspect_cmd_locate:
        push si
L_e7e6: call aspect_read_screen_row
L_e7e9: mov_load si,ax
L_e7eb: cmp word [config_wide_terminal],0x0
L_e7f0: jnz short L_e7f7
L_e7f2: call aspect_read_screen_column
L_e7f5: jmp short L_e801
L_e7f7: sub_load ax,ax
L_e7f9: push ax
L_e7fa: mov ax,0x83
L_e7fd: push ax
L_e7fe: call aspect_string_bounded_integer
L_e801: mov_load dx,ax
L_e803: mov_load ax,si
L_e805: call screen_set_cursor
L_e808: pop si
L_e809: ret

aspect_cmd_null:
        mov ax,0x4942
L_e80d: push ax
L_e80e: call aspect_read_string_operand
L_e811: push ax
L_e812: call crt_strcmp
L_e815: pop bx
L_e816: pop bx
L_e817: cmp ax,strict word 0x1
L_e81a: sbb_load ax,ax
L_e81c: neg ax
L_e81e: push ax
L_e81f: call aspect_string_store_integer
L_e822: ret

SECTION re844 start=404 vstart=0xe844

aspect_cmd_rflush:
        jmp near uart_clear_receive_buffer

aspect_cmd_scroll:
        sub_load ax,ax
L_e849: push ax
L_e84a: push word [screen_rows]
L_e84e: call aspect_string_bounded_integer
L_e851: push ax
L_e852: call aspect_get_read_position
L_e855: push ax
L_e856: call aspect_get_read_position
L_e859: push ax
L_e85a: call aspect_string_byte_operand
L_e85d: push ax
L_e85e: call erase_scroll_up
L_e861: ret

aspect_cmd_sound:
        mov ax,0x15
L_e865: push ax
L_e866: mov ax,0x7fff
L_e869: push ax
L_e86a: call aspect_string_bounded_integer
L_e86d: push ax
L_e86e: call aspect_break_operand
L_e871: push ax
L_e872: call sound_tone
L_e875: ret

aspect_cmd_strfmt:
        call aspect_read_string_writable
L_e879: push ax
L_e87a: call aspect_format_string
L_e87d: push ax
L_e87e: call aspect_copy_string_result
L_e881: ret

aspect_cmd_suspend:
        push bp
L_e883: mov_load bp,sp
L_e885: sub sp,0xc
L_e888: push di
L_e889: push si
L_e88a: sub_load ax,ax
L_e88c: push ax
L_e88d: mov cx,0x17
L_e890: push cx
L_e891: call aspect_string_bounded_integer
L_e894: mov_load di,ax
L_e896: sub_load ax,ax
L_e898: push ax
L_e899: mov ax,0x3b
L_e89c: push ax
L_e89d: call aspect_string_bounded_integer
L_e8a0: mov_load si,ax
L_e8a2: mov [bp-0x2],di
L_e8a5: mov [bp-0x4],si
L_e8a8: call aspect_poll_escape
L_e8ab: mov [aspect_failure_flag],ax
L_e8ae: or_load ax,ax
L_e8b0: jnz short L_e8c3
L_e8b2: lea ax,[bp-0xc]
L_e8b5: push ax
L_e8b6: call elapsed_gettime
L_e8b9: cmp [bp-0xa],di
L_e8bc: jnz short L_e8a8
L_e8be: cmp [bp-0x8],si
L_e8c1: jnz short L_e8a8
L_e8c3: pop si
L_e8c4: pop di
L_e8c5: mov_load sp,bp
L_e8c7: pop bp
L_e8c8: ret

aspect_cmd_cwhen:
        push si
L_e8ca: call aspect_when_slot
L_e8cd: mov_load si,ax
L_e8cf: cmp si,0x2
L_e8d2: jng short L_e8dc
L_e8d4: mov word [aspect_when_disconnect_armed],0x0
L_e8da: pop si
L_e8db: ret
L_e8dc: mov cx,0x56
L_e8df: imul cx
L_e8e1: mov_load bx,ax
L_e8e3: cmp word [bx-0x1e0c],0x0
L_e8e8: jz short L_e8fa
L_e8ea: mov_load ax,si
L_e8ec: imul cx
L_e8ee: mov_load bx,ax
L_e8f0: mov word [bx-0x1e0c],0x0
L_e8f6: dec word [aspect_when_active_count]
L_e8fa: pop si
L_e8fb: ret

aspect_cmd_when:
        push bp
L_e8fd: mov_load bp,sp
L_e8ff: sub sp,0x4
L_e902: push di
L_e903: push si
L_e904: call aspect_when_slot
L_e907: mov_load si,ax
L_e909: cmp si,0x2
L_e90c: jg short L_e938
L_e90e: mov ax,0x28
L_e911: push ax
L_e912: cmp word [aspect_when_case_sensitive],0x0
L_e917: jnz short L_e923
L_e919: call aspect_read_string_operand
L_e91c: push ax
L_e91d: call crt_strupr
L_e920: pop bx
L_e921: jmp short L_e926
L_e923: call aspect_read_string_operand
L_e926: push ax
L_e927: mov_load ax,si
L_e929: mov cx,0x56
L_e92c: imul cx
L_e92e: add ax,0xe1a1
L_e931: push ax
L_e932: call crt_memmove
L_e935: add sp,0x6
L_e938: call aspect_dispatch_read
L_e93b: mov_load di,ax
L_e93d: cmp di,0x32
L_e940: jnz short L_e95d
L_e942: mov ax,0x28
L_e945: push ax
L_e946: call aspect_read_string_operand
L_e949: push ax
L_e94a: mov_load ax,si
L_e94c: mov cx,0x56
L_e94f: imul cx
L_e951: add ax,0xe1ca
L_e954: push ax
L_e955: call crt_memmove
L_e958: add sp,0x6
L_e95b: jmp short L_e983
L_e95d: call aspect_dispatch_read
L_e960: mov_load di,ax
L_e962: call aspect_flow_read_dword
L_e965: mov_load cx,ax
L_e967: mov_load ax,si
L_e969: mov bx,0x56
L_e96c: mov [bp-0x4],cx
L_e96f: mov [bp-0x2],dx
L_e972: imul bx
L_e974: mov_load bx,ax
L_e976: mov_load ax,cx
L_e978: mov dx,[bp-0x2]
L_e97b: mov [bx-0x1e36],ax
L_e97f: mov [bx-0x1e34],dx
L_e983: mov_load ax,si
L_e985: mov cx,0x56
L_e988: imul cx
L_e98a: mov_load bx,ax
L_e98c: mov_load ax,di
L_e98e: mov [bx-0x1e60],al
L_e992: sub_load al,al
L_e994: mov [bx-0x1e0e],al
L_e998: mov [bx-0x1e37],al
L_e99c: cmp si,0x2
L_e99f: jg short L_e9d3
L_e9a1: mov_load ax,si
L_e9a3: imul cx
L_e9a5: mov_load cx,ax
L_e9a7: add ax,0xe1a1
L_e9aa: push ax
L_e9ab: push ax
L_e9ac: mov_load di,cx
L_e9ae: call aspect_console_decode
L_e9b1: pop bx
L_e9b2: pop bx
L_e9b3: cmp word [di-0x1e0c],0x0
L_e9b8: jnz short L_e9be
L_e9ba: inc word [aspect_when_active_count]
L_e9be: mov_load ax,si
L_e9c0: mov cx,0x56
L_e9c3: imul cx
L_e9c5: mov_load bx,ax
L_e9c7: add bx,0xe1a1
L_e9cb: mov_load si,ax
L_e9cd: mov [si-0x1e0c],bx
L_e9d1: jmp short L_e9d9
L_e9d3: mov word [aspect_when_disconnect_armed],0x1
L_e9d9: pop si
L_e9da: pop di
L_e9db: mov_load sp,bp
L_e9dd: pop bp
L_e9de: ret

aspect_when_slot:
        call aspect_read_option_present
L_e9e2: or_load ax,ax
L_e9e4: jz short L_e9f1
L_e9e6: sub_load ax,ax
L_e9e8: push ax
L_e9e9: mov ax,0x2
L_e9ec: push ax
L_e9ed: call aspect_string_bounded_integer
L_e9f0: ret
L_e9f1: mov ax,0x3
L_e9f4: ret

SECTION rea1d start=837 vstart=0xea1d

aspect_cmd_atof:
        push si
L_ea1e: call aspect_read_string_operand
L_ea21: mov_load si,ax
L_ea23: sub_load ax,ax
L_ea25: mov [aspect_numeric_type],ax
L_ea28: mov [aspect_result_type],ax
L_ea2b: push si
L_ea2c: mov ax,0x1
L_ea2f: push ax
L_ea30: call aspect_find_number_start
L_ea33: mov [aspect_float_arg0],ax
L_ea36: mov ax,0x5
L_ea39: push ax
L_ea3a: call aspect_ops_float_transform
L_ea3d: mov ax,0x2
L_ea40: mov [aspect_numeric_type],ax
L_ea43: mov [aspect_result_type],ax
L_ea46: call aspect_ops_store_result
L_ea49: pop si
L_ea4a: ret

SECTION reae1 start=883 vstart=0xeae1

aspect_cmd_ftoa:
        call aspect_expr_read_float
L_eae4: push ax
L_eae5: call aspect_float_to_scratch
L_eae8: call aspect_read_string_writable
L_eaeb: push ax
L_eaec: push word [aspect_scratch_string]
L_eaf0: call aspect_copy_string_result
L_eaf3: ret

SECTION reb38 start=902 vstart=0xeb38

aspect_float_to_scratch:
        push bp
L_eb39: mov_load bp,sp
L_eb3b: mov ax,0x8
L_eb3e: push ax
L_eb3f: push word [bp+0x4]
L_eb42: mov ax,0xe150
L_eb45: push ax
L_eb46: call crt_memmove
L_eb49: mov_load sp,bp
L_eb4b: mov word [aspect_float_arg0],0x7779
L_eb51: mov ax,[aspect_scratch_string]
L_eb54: mov [aspect_float_arg1],ax
L_eb57: mov ax,0xad
L_eb5a: push ax
L_eb5b: call aspect_ops_float_transform
L_eb5e: call aspect_scratch_length_check
L_eb61: mov_load sp,bp
L_eb63: pop bp
L_eb64: ret word 0x2

aspect_cmd_ceil:
        mov ax,0x10
L_eb6a: push ax
L_eb6b: call aspect_float_unary_op
L_eb6e: ret

aspect_cmd_floor:
        mov ax,0x3e
L_eb72: push ax
L_eb73: call aspect_float_unary_op
L_eb76: ret

aspect_float_unary_op:
        push bp
L_eb78: mov_load bp,sp
L_eb7a: call aspect_ops_load_first
L_eb7d: call aspect_dispatch_read
L_eb80: mov [aspect_operand_lookahead],ax
L_eb83: push ax
L_eb84: call aspect_operand_is_integer
L_eb87: or_load ax,ax
L_eb89: jz short L_eb8f
L_eb8b: sub_load ax,ax
L_eb8d: jmp short L_eb9f
L_eb8f: push word [aspect_operand_lookahead]
L_eb93: call aspect_operand_is_long
L_eb96: cmp ax,strict word 0x1
L_eb99: sbb_load ax,ax
L_eb9b: and ax,strict word 0x1
L_eb9e: inc ax
L_eb9f: mov [aspect_result_type],ax
L_eba2: push word [bp+0x4]
L_eba5: call aspect_ops_float_transform
L_eba8: call aspect_ops_store_result
L_ebab: mov_load sp,bp
L_ebad: pop bp
L_ebae: ret word 0x2

aspect_op_add:
        call aspect_ops_load_first
L_ebb4: cmp word [aspect_numeric_type],0x0
L_ebb9: jnz short L_ebc4
L_ebbb: call aspect_operand_read_integer
L_ebbe: add [aspect_acc_integer],ax
L_ebc2: jmp short L_ebde
L_ebc4: cmp word [aspect_numeric_type],0x1
L_ebc9: jnz short L_ebd8
L_ebcb: call aspect_expr_signed
L_ebce: add [aspect_acc_long],ax
L_ebd2: adc [aspect_acc_long+2],dx
L_ebd6: jmp short L_ebde
L_ebd8: sub_load ax,ax
L_ebda: push ax
L_ebdb: call aspect_ops_float_operand
L_ebde: call aspect_ops_store_result
L_ebe1: ret

aspect_op_and:
        call aspect_ops_load_first
L_ebe5: cmp word [aspect_numeric_type],0x0
L_ebea: jnz short L_ebf5
L_ebec: call aspect_operand_read_integer
L_ebef: and [aspect_acc_integer],ax
L_ebf3: jmp short L_ec00
L_ebf5: call aspect_expr_signed
L_ebf8: and [aspect_acc_long],ax
L_ebfc: and [aspect_acc_long+2],dx
L_ec00: call aspect_ops_store_result
L_ec03: ret

aspect_op_not:
        call aspect_ops_metadata
L_ec07: cmp word [aspect_numeric_type],0x0
L_ec0c: jnz short L_ec18
L_ec0e: call aspect_operand_read_integer
L_ec11: not ax
L_ec13: mov [aspect_acc_integer],ax
L_ec16: jmp short L_ec26
L_ec18: call aspect_expr_signed
L_ec1b: not ax
L_ec1d: not dx
L_ec1f: mov [aspect_acc_long],ax
L_ec22: mov [aspect_acc_long+2],dx
L_ec26: call aspect_ops_store_result
L_ec29: ret

aspect_op_divide:
        mov ax,0x26
L_ec2d: push ax
L_ec2e: call aspect_op_divide_common
L_ec31: ret

aspect_op_modulo:
        mov ax,0x7b
L_ec35: push ax
L_ec36: call aspect_op_divide_common
L_ec39: ret

aspect_op_multiply:
        call aspect_ops_load_first
L_ec3d: cmp word [aspect_numeric_type],0x0
L_ec42: jnz short L_ec50
L_ec44: call aspect_operand_read_integer
L_ec47: imul word [aspect_acc_integer]
L_ec4b: mov [aspect_acc_integer],ax
L_ec4e: jmp short L_ec6c
L_ec50: cmp word [aspect_numeric_type],0x1
L_ec55: jnz short L_ec65
L_ec57: call aspect_expr_signed
L_ec5a: push dx
L_ec5b: push ax
L_ec5c: mov ax,0xd476
L_ec5f: push ax
L_ec60: call aspect_long_multiply
L_ec63: jmp short L_ec6c
L_ec65: mov ax,0x7d
L_ec68: push ax
L_ec69: call aspect_ops_float_operand
L_ec6c: call aspect_ops_store_result
L_ec6f: ret

aspect_op_negate:
        call aspect_ops_load_first
L_ec73: cmp word [aspect_numeric_type],0x0
L_ec78: jnz short L_ec80
L_ec7a: neg word [aspect_acc_integer]
L_ec7e: jmp short L_ec9d
L_ec80: cmp word [aspect_numeric_type],0x1
L_ec85: jnz short L_ec96
L_ec87: neg word [aspect_acc_long]
L_ec8b: adc word [aspect_acc_long+2],0x0
L_ec90: neg word [aspect_acc_long+2]
L_ec94: jmp short L_ec9d
L_ec96: mov ax,0x7e
L_ec99: push ax
L_ec9a: call aspect_ops_float_transform
L_ec9d: call aspect_ops_store_result
L_eca0: ret

aspect_op_or:
        call aspect_ops_load_first
L_eca4: cmp word [aspect_numeric_type],0x0
L_eca9: jnz short L_ecb4
L_ecab: call aspect_operand_read_integer
L_ecae: or [aspect_acc_integer],ax
L_ecb2: jmp short L_ecbf
L_ecb4: call aspect_expr_signed
L_ecb7: or [aspect_acc_long],ax
L_ecbb: or [aspect_acc_long+2],dx
L_ecbf: call aspect_ops_store_result
L_ecc2: ret

aspect_op_shift_left:
        call aspect_ops_load_first
L_ecc6: cmp word [aspect_numeric_type],0x0
L_eccb: jnz short L_ecd8
L_eccd: call aspect_operand_read_integer
L_ecd0: mov_load cx,ax
L_ecd2: shl word [aspect_acc_integer],cl
L_ecd6: jmp short L_ece3
L_ecd8: call aspect_expr_signed
L_ecdb: push ax
L_ecdc: mov ax,0xd476
L_ecdf: push ax
L_ece0: call crt_lshl_assign
L_ece3: call aspect_ops_store_result
L_ece6: ret

aspect_op_shift_right:
        call aspect_ops_load_first
L_ecea: cmp word [aspect_numeric_type],0x0
L_ecef: jnz short L_ecfc
L_ecf1: call aspect_operand_read_integer
L_ecf4: mov_load cx,ax
L_ecf6: sar word [aspect_acc_integer],cl
L_ecfa: jmp short L_ed07
L_ecfc: call aspect_expr_signed
L_ecff: push ax
L_ed00: mov ax,0xd476
L_ed03: push ax
L_ed04: call aspect_long_shift_right
L_ed07: call aspect_ops_store_result
L_ed0a: ret

aspect_op_subtract:
        call aspect_ops_load_first
L_ed0e: cmp word [aspect_numeric_type],0x0
L_ed13: jnz short L_ed1e
L_ed15: call aspect_operand_read_integer
L_ed18: sub [aspect_acc_integer],ax
L_ed1c: jmp short L_ed39
L_ed1e: cmp word [aspect_numeric_type],0x1
L_ed23: jnz short L_ed32
L_ed25: call aspect_expr_signed
L_ed28: sub [aspect_acc_long],ax
L_ed2c: sbb [aspect_acc_long+2],dx
L_ed30: jmp short L_ed39
L_ed32: mov ax,0xb5
L_ed35: push ax
L_ed36: call aspect_ops_float_operand
L_ed39: call aspect_ops_store_result
L_ed3c: ret

aspect_op_xor:
        call aspect_ops_load_first
L_ed40: cmp word [aspect_numeric_type],0x0
L_ed45: jnz short L_ed50
L_ed47: call aspect_operand_read_integer
L_ed4a: xor [aspect_acc_integer],ax
L_ed4e: jmp short L_ed5b
L_ed50: call aspect_expr_signed
L_ed53: xor [aspect_acc_long],ax
L_ed57: xor [aspect_acc_long+2],dx
L_ed5b: call aspect_ops_store_result
L_ed5e: ret

aspect_op_divide_common:
        push bp
L_ed60: mov_load bp,sp
L_ed62: sub sp,0x4
L_ed65: push di
L_ed66: push si
L_ed67: sub_load si,si
L_ed69: call aspect_ops_load_first
L_ed6c: cmp [aspect_numeric_type],si
L_ed70: jnz short L_eda2
L_ed72: call aspect_operand_read_integer
L_ed75: mov_load di,ax
L_ed77: or_load di,di
L_ed79: jz short L_ed9a
L_ed7b: cmp word [bp+0x4],0x26
L_ed7f: jnz short L_ed8d
L_ed81: mov ax,[aspect_acc_integer]
L_ed84: cwd
L_ed85: idiv di
L_ed87: mov [aspect_acc_integer],ax
L_ed8a: jmp near L_ee2d
L_ed8d: mov ax,[aspect_acc_integer]
L_ed90: cwd
L_ed91: idiv di
L_ed93: mov [aspect_acc_integer],dx
L_ed97: jmp near L_ee2d
L_ed9a: call aspect_divide_by_zero
L_ed9d: mov_load si,ax
L_ed9f: jmp near L_ee2d
L_eda2: cmp word [aspect_numeric_type],0x1
L_eda7: jnz short L_edd3
L_eda9: call aspect_expr_signed
L_edac: mov [bp-0x2],dx
L_edaf: or_load dx,ax
L_edb1: jz short L_ed9a
L_edb3: cmp word [bp+0x4],0x26
L_edb7: jnz short L_edc6
L_edb9: push word [bp-0x2]
L_edbc: push ax
L_edbd: mov ax,0xd476
L_edc0: push ax
L_edc1: call crt_ldiv_assign
L_edc4: jmp short L_ee2d
L_edc6: push word [bp-0x2]
L_edc9: push ax
L_edca: mov ax,0xd476
L_edcd: push ax
L_edce: call crt_lmod_assign
L_edd1: jmp short L_ee2d
L_edd3: call aspect_expr_stage
L_edd6: mov al,[aspect_format_arg_types+1]
L_edd9: sub_load ah,ah
L_eddb: push ax
L_eddc: call aspect_operand_is_integer
L_eddf: or_load ax,ax
L_ede1: jz short L_edea
L_ede3: cmp word [aspect_float_args+8],0x1
L_ede8: jmp short L_ee1a
L_edea: mov al,[aspect_format_arg_types+1]
L_eded: sub_load ah,ah
L_edef: push ax
L_edf0: call aspect_operand_is_long
L_edf3: or_load ax,ax
L_edf5: jz short L_ee05
L_edf7: mov ax,[aspect_float_args+10]
L_edfa: or ax,[aspect_float_args+8]
L_edfe: jnz short L_ee1e
L_ee00: mov si,0x1
L_ee03: jmp short L_ee1e
L_ee05: mov ax,0x8
L_ee08: push ax
L_ee09: mov ax,0xe128
L_ee0c: push ax
L_ee0d: mov ax,0xe158
L_ee10: push ax
L_ee11: call crt_memcmp
L_ee14: add sp,0x6
L_ee17: cmp ax,strict word 0x1
L_ee1a: sbb_load si,si
L_ee1c: neg si
L_ee1e: or_load si,si
L_ee20: jnz short L_ee2a
L_ee22: push word [bp+0x4]
L_ee25: call aspect_ops_float_transform
L_ee28: jmp short L_ee2d
L_ee2a: call aspect_divide_by_zero
L_ee2d: or_load si,si
L_ee2f: jnz short L_ee34
L_ee31: call aspect_ops_store_result
L_ee34: pop si
L_ee35: pop di
L_ee36: mov_load sp,bp
L_ee38: pop bp
L_ee39: ret word 0x2

aspect_divide_by_zero:
        mov ax,0x2
L_ee3f: push ax
L_ee40: call aspect_string_error
L_ee43: call aspect_expr_boolean
L_ee46: mov ax,0x1
L_ee49: ret

aspect_cmd_mempeek:
        push bp
L_ee4b: mov_load bp,sp
L_ee4d: sub sp,0x4
L_ee50: call aspect_operand_read_integer
L_ee53: mov [bp-0x2],ax
L_ee56: call aspect_operand_read_integer
L_ee59: mov [bp-0x4],ax
L_ee5c: les bx,word [bp-0x4]
L_ee5f: mov al,[es:bx]
L_ee62: sub_load ah,ah
L_ee64: push ax
L_ee65: call aspect_string_store_integer
L_ee68: mov_load sp,bp
L_ee6a: pop bp
L_ee6b: ret

aspect_cmd_mempoke:
        push bp
L_ee6d: mov_load bp,sp
L_ee6f: sub sp,0x4
L_ee72: call aspect_operand_read_integer
L_ee75: mov [bp-0x2],ax
L_ee78: call aspect_operand_read_integer
L_ee7b: mov [bp-0x4],ax
L_ee7e: call aspect_string_byte_operand
L_ee81: les bx,word [bp-0x4]
L_ee84: mov [es:bx],al
L_ee87: mov_load sp,bp
L_ee89: pop bp
L_ee8a: ret

aspect_cmd_memread:
        push bp
L_ee8c: mov_load bp,sp
L_ee8e: sub sp,0x2
L_ee91: push di
L_ee92: push si
L_ee93: call aspect_operand_read_integer
L_ee96: mov_load si,ax
L_ee98: call aspect_operand_read_integer
L_ee9b: mov_load di,ax
L_ee9d: call aspect_read_string_writable
L_eea0: mov [bp-0x2],ax
L_eea3: call aspect_read_length_operand
L_eea6: push ax
L_eea7: push word [bp-0x2]
L_eeaa: call program_get_ds
L_eead: push ax
L_eeae: push di
L_eeaf: push si
L_eeb0: call native_string_far_copy
L_eeb3: add sp,0xa
L_eeb6: call aspect_commit_staged_string
L_eeb9: pop si
L_eeba: pop di
L_eebb: mov_load sp,bp
L_eebd: pop bp
L_eebe: ret

aspect_cmd_memwrite:
        push bp
L_eec0: mov_load bp,sp
L_eec2: sub sp,0x2
L_eec5: push di
L_eec6: push si
L_eec7: call aspect_operand_read_integer
L_eeca: mov_load si,ax
L_eecc: call aspect_operand_read_integer
L_eecf: mov_load di,ax
L_eed1: call aspect_read_string_operand
L_eed4: mov [bp-0x2],ax
L_eed7: call aspect_read_length_operand
L_eeda: push ax
L_eedb: push di
L_eedc: push si
L_eedd: push word [bp-0x2]
L_eee0: call program_get_ds
L_eee3: push ax
L_eee4: call native_string_far_copy
L_eee7: add sp,0xa
L_eeea: pop si
L_eeeb: pop di
L_eeec: mov_load sp,bp
L_eeee: pop bp
L_eeef: ret

SECTION rf102 start=1854 vstart=0xf102

aspect_format_string:
        push bp
L_f103: mov_load bp,sp
L_f105: sub sp,0x56
L_f108: push di
L_f109: push si
L_f10a: call aspect_dispatch_read
L_f10d: mov_load di,ax
L_f10f: call aspect_read_string_operand
L_f112: push ax
L_f113: lea ax,[bp-0x56]
L_f116: push ax
L_f117: call crt_strcpy
L_f11a: pop bx
L_f11b: pop bx
L_f11c: cmp di,0x1
L_f11f: jnz short L_f12a
L_f121: lea ax,[bp-0x56]
L_f124: push ax
L_f125: call aspect_format_has_float
L_f128: jmp short L_f12c
L_f12a: mov_load ax,di
L_f12c: mov [bp-0x4],ax
L_f12f: mov si,0xe150
L_f132: mov word [bp-0x2],0xe146
L_f137: jmp short L_f185
L_f139: mov [aspect_operand_lookahead],di
L_f13d: mov bx,[bp-0x2]
L_f140: mov [bx],al
L_f142: push di
L_f143: call aspect_word_divisible_by_ten
L_f146: or_load ax,ax
L_f148: jz short L_f151
L_f14a: call aspect_read_string_operand
L_f14d: mov [si],ax
L_f14f: jmp short L_f17f
L_f151: push di
L_f152: call aspect_operand_is_integer
L_f155: or_load ax,ax
L_f157: jz short L_f15e
L_f159: call aspect_operand_read_integer
L_f15c: jmp short L_f14d
L_f15e: push di
L_f15f: call aspect_operand_is_long
L_f162: or_load ax,ax
L_f164: jz short L_f170
L_f166: call aspect_operand_read_long
L_f169: mov [si],ax
L_f16b: mov [si+0x2],dx
L_f16e: jmp short L_f17f
L_f170: mov ax,0x8
L_f173: push ax
L_f174: call aspect_expr_read_float
L_f177: push ax
L_f178: push si
L_f179: call crt_memmove
L_f17c: add sp,0x6
L_f17f: add si,0x8
L_f182: inc word [bp-0x2]
L_f185: call aspect_dispatch_read
L_f188: mov_load di,ax
L_f18a: cmp di,0xff
L_f18e: jnz short L_f139
L_f190: cmp word [bp-0x4],0x0
L_f194: jnz short L_f1ad
L_f196: inc word [0x4b00]
L_f19a: lea ax,[bp-0x56]
L_f19d: push ax
L_f19e: push word [aspect_scratch_string]
L_f1a2: call crt_sprintf
L_f1a5: pop bx
L_f1a6: pop bx
L_f1a7: dec word [0x4b00]
L_f1ab: jmp short L_f1c0
L_f1ad: lea ax,[bp-0x56]
L_f1b0: mov [aspect_float_arg0],ax
L_f1b3: mov ax,[aspect_scratch_string]
L_f1b6: mov [aspect_float_arg1],ax
L_f1b9: mov ax,0xad
L_f1bc: push ax
L_f1bd: call aspect_ops_float_transform
L_f1c0: call aspect_scratch_length_check
L_f1c3: mov ax,[aspect_scratch_string]
L_f1c6: pop si
L_f1c7: pop di
L_f1c8: mov_load sp,bp
L_f1ca: pop bp
L_f1cb: ret

aspect_format_has_float:
        push bp
L_f1cd: mov_load bp,sp
L_f1cf: sub sp,0x2
L_f1d2: push si
L_f1d3: mov si,[bp+0x4]
L_f1d6: cmp byte [si],0x0
L_f1d9: jnz short L_f1de
L_f1db: jmp near L_f262
L_f1de: inc si
L_f1df: cmp byte [si-0x1],0x25
L_f1e3: jnz short L_f1d6
L_f1e5: mov al,[si]
L_f1e7: sub_load ah,ah
L_f1e9: push ax
L_f1ea: mov ax,0x777c
L_f1ed: push ax
L_f1ee: call crt_strchr
L_f1f1: pop bx
L_f1f2: pop bx
L_f1f3: or_load ax,ax
L_f1f5: jz short L_f1f8
L_f1f7: inc si
L_f1f8: sub_load dx,dx
L_f1fa: cmp byte [si],0x0
L_f1fd: jz short L_f22a
L_f1ff: cmp dx,0x2
L_f202: jnl short L_f22a
L_f204: cmp byte [si],0x2a
L_f207: jnz short L_f217
L_f209: inc si
L_f20a: or_load dx,dx
L_f20c: jnz short L_f214
L_f20e: cmp byte [si],0x2e
L_f211: jnz short L_f214
L_f213: inc si
L_f214: inc dx
L_f215: jmp short L_f1fa
L_f217: cmp byte [si],0x2d
L_f21a: jnz short L_f21d
L_f21c: inc si
L_f21d: mov bl,[si]
L_f21f: sub_load bh,bh
L_f221: test byte [bx+0x7caf],0x4
L_f226: jz short L_f20a
L_f228: jmp short L_f21c
L_f22a: cmp byte [si],0x0
L_f22d: jz short L_f242
L_f22f: mov al,[si]
L_f231: sub_load ah,ah
L_f233: push ax
L_f234: mov ax,0x7781
L_f237: push ax
L_f238: call crt_strchr
L_f23b: pop bx
L_f23c: pop bx
L_f23d: or_load ax,ax
L_f23f: jz short L_f242
L_f241: inc si
L_f242: cmp byte [si],0x0
L_f245: jz short L_f259
L_f247: mov al,[si]
L_f249: sub_load ah,ah
L_f24b: push ax
L_f24c: mov ax,0x7787
L_f24f: push ax
L_f250: call crt_strchr
L_f253: pop bx
L_f254: pop bx
L_f255: or_load ax,ax
L_f257: jnz short L_f25d
L_f259: inc si
L_f25a: jmp near L_f1d6
L_f25d: mov ax,0x1
L_f260: jmp short L_f264
L_f262: sub_load ax,ax
L_f264: pop si
L_f265: mov_load sp,bp
L_f267: pop bp
L_f268: ret word 0x2

aspect_scratch_length_check:
        push word [aspect_scratch_string]
L_f26f: call crt_strlen
L_f272: pop bx
L_f273: cmp ax,0x100
L_f276: jc short L_f27f
L_f278: mov ax,0x6c
L_f27b: push ax
L_f27c: call aspect_string_error
L_f27f: ret

SECTION rf4b6 start=2236 vstart=0xf4b6
; bytes REA does not decode as code
L_f4b6: db 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
