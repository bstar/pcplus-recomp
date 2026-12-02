; Recovered PCPlus 2.01 overlay 16: ranges no named module covers yet.
; Not original source: an exact, editable re-expression of original PCPlus 2.01
; bytes (SHA-256 6401ccfddaf3aa5fe923ddeb5a76423b9216880dff6be2891e38ffcce8716904). Each SECTION holds one range at its original address;
; the flat output is the ranges concatenated. Calls between sections use labels;
; ext_XXXX are unnamed services outside every range.
BITS 16
CPU 8086
%define help_resolve 0x353d
%define directory_accounting_date_original 0x36d4
%define sound_beep 0x376d
%define pcplus_flow_bell 0x3778
%define ui_window_save 0x3fc7
%define ui_window_restore 0x4015
%define ui_error_message 0x427f
%define meta_keys_program_service 0x433d
%define phone_log_prepare 0x48a1
%define aspect_clock_time_format 0x498b
%define aspect_dispatch_read 0x4cb4
%define aspect_error_code_106 0x4f88
%define aspect_error_code_111 0x4f90
%define keyboard_read 0x64fe
%define keyboard_peek 0x651a
%define ui_cursor_pop 0x6b42
%define ui_cursor_push 0x6b5a
%define ui_tick_delay 0x6b98
%define ui_write_string 0x6bf0
%define cursor_shape_show 0x6dca
%define screen_cursor_pack 0x6e66
%define ui_printf 0x75e8
%define ui_draw_label_table 0x780e
%define dial_read_key 0x7878
%define dial_edit_number 0x7880
%define dos_disk_free_bytes 0x78ba
%define path_drive_number 0x78f8
%define aspect_serial_upper_byte 0x8252
%define crt_strcpy 0x8268
%define crt_fclose 0x8318
%define crt_fopen 0x841a
%define crt_fread 0x845a
%define crt_memmove 0x85b4
%define uart_carrier_detect 0xaa5c
%define aspect_stack_push_word 0xd0f2
%define aspect_stack_push_dword 0xd110
%define aspect_stack_push_eight 0xd134
%define aspect_stack_push_string 0xd157
%define aspect_operand_frame_plus 0xd19e
%define aspect_operand_frame_minus 0xd1a6
%define aspect_operand_is_integer 0xdb10
%define aspect_operand_is_long 0xdb2b
%define aspect_expr_boolean 0xdb7d
%define aspect_expr_signed 0xdbc6
%define aspect_expr_stage 0xdbdd
%define aspect_operand_read_integer 0xdc48
%define aspect_operand_read_long 0xdcc1
%define aspect_string_bounded_integer 0xdd68
%define aspect_integer_var_address 0xde4d
%define aspect_long_var_address 0xde92
%define aspect_float_var_address 0xdecb
%define aspect_read_string_operand 0xdf04
%define aspect_read_string_writable 0xdf0b
%define aspect_commit_staged_string 0xe0a4
%define aspect_operand_next_token 0xe0f1
%define aspect_flow_read_word 0xe129
%define terminal_attr_normal 0x1d32 ; DS global
%define terminal_attr_bold 0x1d34 ; DS global
%define terminal_attr_dim 0x1d36 ; DS global
%define terminal_attr_reverse 0x1d38 ; DS global
%define terminal_attr_underline 0x1d3a ; DS global
%define transfer_window 0x1f76 ; DS global
%define help_context 0x397a ; DS global
%define capture_enabled 0x398a ; DS global
%define capture_paused 0x398c ; DS global
%define transfer_protocol 0x3996 ; DS global
%define screen_cursor_row 0x399c ; DS global
%define screen_cursor_column 0x399e ; DS global
%define aspect_from_dial_directory 0x4afe ; DS global
%define aspect_script_file 0x4b02 ; DS global
%define host_user_level 0x5b38 ; DS global
%define screen_columns_2 0x7a72 ; DS global
%define screen_rows 0x7a74 ; DS global
%define screen_last_column 0x7a7e ; DS global
%define screen_last_row 0x7a80 ; DS global
%define video_mono 0x7a86 ; DS global
%define capture_file 0xd114 ; DS global
%define aspect_acc_integer 0xd474 ; DS global
%define aspect_acc_long 0xd476 ; DS global
%define aspect_float_request 0xe114 ; DS global
%define aspect_float_request_op 0xe13e ; DS global
%define aspect_float_request_types 0xe13f ; DS global
%define aspect_float_request_decimals 0xe140 ; DS global
%define aspect_float_args 0xe150 ; DS global
%define aspect_float_decimals 0xe386 ; DS global
%define aspect_operand_lookahead 0xe38c ; DS global
%define aspect_numeric_type 0xe3c0 ; DS global
%define aspect_result_type 0xe3c2 ; DS global
%define host_caller_baud_index 0xe458 ; DS global
%define directory_current_record 0xe650 ; DS global
%include "encodings.inc"
%include "lift.inc"

SECTION rd195 start=0 vstart=0xd195

aspect_stack_pop_string:
        sub word [aspect_float_request+40],0x51
L_d19a: mov ax,[aspect_float_request+40]
L_d19d: ret

SECTION rd1b0 start=9 vstart=0xd1b0

aspect_parameter_stack_address:
        call aspect_flow_read_word
L_d1b3: add ax,[aspect_float_request+40]
L_d1b7: ret

aspect_parameter_push_numeric:
        call aspect_dispatch_read
L_d1bb: mov [aspect_operand_lookahead],ax
L_d1be: push ax
L_d1bf: call aspect_operand_is_integer
L_d1c2: or_load ax,ax
L_d1c4: jz short L_d1ce
L_d1c6: call aspect_operand_read_integer
L_d1c9: push ax
L_d1ca: call aspect_stack_push_word
L_d1cd: ret
L_d1ce: push word [aspect_operand_lookahead]
L_d1d2: call aspect_operand_is_long
L_d1d5: or_load ax,ax
L_d1d7: jz short L_d1e2
L_d1d9: call aspect_operand_read_long
L_d1dc: push dx
L_d1dd: push ax
L_d1de: call aspect_stack_push_dword
L_d1e1: ret
L_d1e2: call aspect_expr_read_float
L_d1e5: push ax
L_d1e6: call aspect_stack_push_eight
L_d1e9: ret

aspect_parameter_push_string:
        call aspect_read_string_operand
L_d1ed: push ax
L_d1ee: call aspect_stack_push_string
L_d1f1: ret

SECTION rd20d start=75 vstart=0xd20d

aspect_parameter_load_numeric:
        push si
L_d20e: call aspect_dispatch_read
L_d211: mov [aspect_operand_lookahead],ax
L_d214: push ax
L_d215: call aspect_operand_is_integer
L_d218: or_load ax,ax
L_d21a: jz short L_d22c
L_d21c: call aspect_integer_var_address
L_d21f: mov_load si,ax
L_d221: call aspect_parameter_stack_address
L_d224: mov_load bx,ax
L_d226: mov ax,[bx]
L_d228: mov [si],ax
L_d22a: pop si
L_d22b: ret
L_d22c: push word [aspect_operand_lookahead]
L_d230: call aspect_operand_is_long
L_d233: or_load ax,ax
L_d235: jz short L_d24d
L_d237: call aspect_long_var_address
L_d23a: mov_load si,ax
L_d23c: call aspect_parameter_stack_address
L_d23f: mov_load bx,ax
L_d241: mov ax,[bx]
L_d243: mov dx,[bx+0x2]
L_d246: mov [si],ax
L_d248: mov [si+0x2],dx
L_d24b: pop si
L_d24c: ret
L_d24d: call aspect_float_var_address
L_d250: mov_load si,ax
L_d252: mov ax,0x8
L_d255: push ax
L_d256: call aspect_parameter_stack_address
L_d259: push ax
L_d25a: push si
L_d25b: call crt_memmove
L_d25e: add sp,0x6
L_d261: pop si
L_d262: ret

aspect_parameter_load_string:
        push si
L_d264: call aspect_read_string_writable
L_d267: mov_load si,ax
L_d269: mov ax,0x51
L_d26c: push ax
L_d26d: call aspect_parameter_stack_address
L_d270: push ax
L_d271: push si
L_d272: call crt_memmove
L_d275: add sp,0x6
L_d278: call aspect_commit_staged_string
L_d27b: pop si
L_d27c: ret

SECTION rd408 start=187 vstart=0xd408

aspect_ops_float_transform:
        push bp
L_d409: mov_load bp,sp
L_d40b: mov al,[bp+0x4]
L_d40e: mov [aspect_float_request_op],al
L_d411: mov al,[aspect_result_type]
L_d414: shl al,1
L_d416: shl al,1
L_d418: or al,[aspect_numeric_type]
L_d41c: mov [aspect_float_request_types],al
L_d41f: mov ax,[aspect_float_decimals]
L_d422: mov [aspect_float_request_decimals],ax
L_d425: mov word [0xe390],0x0
L_d42b: sub_load ax,ax
L_d42d: push ax
L_d42e: push ax
L_d42f: push ax
L_d430: mov ax,0xe114
L_d433: push ax
L_d434: mov ax,0x497e
L_d437: push ax
L_d438: call help_resolve
L_d43b: pop bx
L_d43c: push ax
L_d43d: call meta_keys_program_service
L_d440: mov_load sp,bp
L_d442: pop bp
L_d443: ret word 0x2

aspect_ops_float_operand:
        push bp
L_d447: mov_load bp,sp
L_d449: call aspect_expr_stage
L_d44c: push word [bp+0x4]
L_d44f: call aspect_ops_float_transform
L_d452: mov_load sp,bp
L_d454: pop bp
L_d455: ret word 0x2

aspect_ops_float_destination:
        push bp
L_d459: mov_load bp,sp
L_d45b: push si
L_d45c: mov ax,0x8
L_d45f: push ax
L_d460: call aspect_float_var_address
L_d463: push ax
L_d464: mov cx,0xe150
L_d467: push cx
L_d468: mov_load si,ax
L_d46a: call crt_memmove
L_d46d: add sp,0x6
L_d470: push word [bp+0x4]
L_d473: call aspect_ops_float_transform
L_d476: mov ax,0x8
L_d479: push ax
L_d47a: mov ax,0xe150
L_d47d: push ax
L_d47e: push si
L_d47f: call crt_memmove
L_d482: add sp,0x6
L_d485: pop si
L_d486: mov_load sp,bp
L_d488: pop bp
L_d489: ret word 0x2

aspect_ops_float_compare:
        push bp
L_d48d: mov_load bp,sp
L_d48f: call aspect_expr_stage
L_d492: push word [bp+0x4]
L_d495: call aspect_ops_float_transform
L_d498: push word [aspect_float_args]
L_d49c: call aspect_ops_store_boolean
L_d49f: mov_load sp,bp
L_d4a1: pop bp
L_d4a2: ret word 0x2

aspect_ops_metadata:
        call aspect_dispatch_read
L_d4a8: mov_load cx,ax
L_d4aa: shr ax,1
L_d4ac: shr ax,1
L_d4ae: mov [aspect_result_type],ax
L_d4b1: and cx,0x3
L_d4b4: mov [aspect_numeric_type],cx
L_d4b8: ret

aspect_ops_store_result:
        push si
L_d4ba: cmp word [aspect_result_type],0x0
L_d4bf: jnz short L_d4cd
L_d4c1: call aspect_integer_var_address
L_d4c4: mov_load si,ax
L_d4c6: call aspect_ops_word_result
L_d4c9: mov [si],ax
L_d4cb: pop si
L_d4cc: ret
L_d4cd: cmp word [aspect_result_type],0x1
L_d4d2: jnz short L_d4e3
L_d4d4: call aspect_long_var_address
L_d4d7: mov_load si,ax
L_d4d9: call aspect_ops_dword_result
L_d4dc: mov [si],ax
L_d4de: mov [si+0x2],dx
L_d4e1: pop si
L_d4e2: ret
L_d4e3: mov ax,0x8
L_d4e6: push ax
L_d4e7: call aspect_ops_eight_result
L_d4ea: push ax
L_d4eb: call aspect_float_var_address
L_d4ee: push ax
L_d4ef: call crt_memmove
L_d4f2: add sp,0x6
L_d4f5: pop si
L_d4f6: ret

aspect_ops_store_boolean:
        push bp
L_d4f8: mov_load bp,sp
L_d4fa: mov ax,[bp+0x4]
L_d4fd: mov [aspect_acc_integer],ax
L_d500: mov word [aspect_numeric_type],0x0
L_d506: call aspect_ops_store_result
L_d509: mov_load sp,bp
L_d50b: pop bp
L_d50c: ret word 0x2

aspect_ops_load_first:
        call aspect_ops_metadata
L_d512: cmp word [aspect_numeric_type],0x0
L_d517: jnz short L_d520
L_d519: call aspect_operand_read_integer
L_d51c: mov [aspect_acc_integer],ax
L_d51f: ret
L_d520: cmp word [aspect_numeric_type],0x1
L_d525: jnz short L_d532
L_d527: call aspect_expr_signed
L_d52a: mov [aspect_acc_long],ax
L_d52d: mov [aspect_acc_long+2],dx
L_d531: ret
L_d532: call aspect_expr_stage
L_d535: ret

aspect_ops_word_result:
        cmp word [aspect_numeric_type],0x0
L_d53b: jnz short L_d541
L_d53d: mov ax,[aspect_acc_integer]
L_d540: ret
L_d541: cmp word [aspect_numeric_type],0x1
L_d546: jnz short L_d54c
L_d548: mov ax,[aspect_acc_long]
L_d54b: ret
L_d54c: mov ax,[aspect_float_args]
L_d54f: ret

aspect_ops_dword_result:
        cmp word [aspect_numeric_type],0x0
L_d555: jnz short L_d55c
L_d557: mov ax,[aspect_acc_integer]
L_d55a: cwd
L_d55b: ret
L_d55c: cmp word [aspect_numeric_type],0x1
L_d561: jnz short L_d56b
L_d563: mov ax,[aspect_acc_long]
L_d566: mov dx,[aspect_acc_long+2]
L_d56a: ret
L_d56b: mov ax,[aspect_float_args]
L_d56e: mov dx,[aspect_float_args+2]
L_d572: ret

aspect_ops_eight_result:
        cmp word [aspect_numeric_type],0x2
L_d578: jz short L_d59e
L_d57a: cmp word [aspect_numeric_type],0x0
L_d57f: jnz short L_d589
L_d581: mov ax,[aspect_acc_integer]
L_d584: mov [aspect_float_args],ax
L_d587: jmp short L_d597
L_d589: mov ax,[aspect_acc_long]
L_d58c: mov dx,[aspect_acc_long+2]
L_d590: mov [aspect_float_args],ax
L_d593: mov [aspect_float_args+2],dx
L_d597: mov ax,0x5b
L_d59a: push ax
L_d59b: call aspect_ops_float_transform
L_d59e: mov ax,0xe150
L_d5a1: ret

aspect_ops_logical_and:
        push di
L_d5a3: push si
L_d5a4: call aspect_ops_metadata
L_d5a7: call aspect_expr_boolean
L_d5aa: mov_load di,ax
L_d5ac: call aspect_expr_boolean
L_d5af: mov_load si,ax
L_d5b1: or_load di,di
L_d5b3: jz short L_d5be
L_d5b5: or_load si,si
L_d5b7: jz short L_d5be
L_d5b9: mov dx,0x1
L_d5bc: jmp short L_d5c0
L_d5be: sub_load dx,dx
L_d5c0: push dx
L_d5c1: call aspect_ops_store_boolean
L_d5c4: pop si
L_d5c5: pop di
L_d5c6: ret

aspect_ops_logical_not:
        call aspect_ops_metadata
L_d5ca: call aspect_expr_boolean
L_d5cd: cmp ax,strict word 0x1
L_d5d0: sbb_load ax,ax
L_d5d2: neg ax
L_d5d4: push ax
L_d5d5: call aspect_ops_store_boolean
L_d5d8: ret

aspect_ops_logical_or:
        push di
L_d5da: push si
L_d5db: call aspect_ops_metadata
L_d5de: call aspect_expr_boolean
L_d5e1: mov_load di,ax
L_d5e3: call aspect_expr_boolean
L_d5e6: mov_load si,ax
L_d5e8: or_load di,di
L_d5ea: jnz short L_d5f4
L_d5ec: or_load si,si
L_d5ee: jnz short L_d5f4
L_d5f0: sub_load dx,dx
L_d5f2: jmp short L_d5f7
L_d5f4: mov dx,0x1
L_d5f7: push dx
L_d5f8: call aspect_ops_store_boolean
L_d5fb: pop si
L_d5fc: pop di
L_d5fd: ret

aspect_ops_equal:
        call aspect_ops_load_first
L_d601: cmp word [aspect_numeric_type],0x0
L_d606: jnz short L_d618
L_d608: call aspect_operand_read_integer
L_d60b: cmp ax,[aspect_acc_integer]
L_d60f: jz short L_d62e
L_d611: sub_load ax,ax
L_d613: push ax
L_d614: call aspect_ops_store_boolean
L_d617: ret
L_d618: cmp word [aspect_numeric_type],0x1
L_d61d: jnz short L_d633
L_d61f: call aspect_expr_signed
L_d622: cmp ax,[aspect_acc_long]
L_d626: jnz short L_d611
L_d628: cmp dx,[aspect_acc_long+2]
L_d62c: jnz short L_d611
L_d62e: mov ax,0x1
L_d631: jmp short L_d613
L_d633: mov ax,0x32
L_d636: push ax
L_d637: call aspect_ops_float_compare
L_d63a: ret

aspect_ops_less_equal:
        call aspect_ops_load_first
L_d63e: cmp word [aspect_numeric_type],0x0
L_d643: jnz short L_d655
L_d645: call aspect_operand_read_integer
L_d648: cmp ax,[aspect_acc_integer]
L_d64c: jng short L_d66d
L_d64e: sub_load ax,ax
L_d650: push ax
L_d651: call aspect_ops_store_boolean
L_d654: ret
L_d655: cmp word [aspect_numeric_type],0x1
L_d65a: jnz short L_d672
L_d65c: call aspect_expr_signed
L_d65f: cmp dx,[aspect_acc_long+2]
L_d663: jg short L_d64e
L_d665: jl short L_d66d
L_d667: cmp ax,[aspect_acc_long]
L_d66b: ja short L_d64e
L_d66d: mov ax,0x1
L_d670: jmp short L_d650
L_d672: mov ax,0x48
L_d675: push ax
L_d676: call aspect_ops_float_compare
L_d679: ret

aspect_ops_less:
        call aspect_ops_load_first
L_d67d: cmp word [aspect_numeric_type],0x0
L_d682: jnz short L_d694
L_d684: call aspect_operand_read_integer
L_d687: cmp ax,[aspect_acc_integer]
L_d68b: jl short L_d6ac
L_d68d: sub_load ax,ax
L_d68f: push ax
L_d690: call aspect_ops_store_boolean
L_d693: ret
L_d694: cmp word [aspect_numeric_type],0x1
L_d699: jnz short L_d6b1
L_d69b: call aspect_expr_signed
L_d69e: cmp dx,[aspect_acc_long+2]
L_d6a2: jg short L_d68d
L_d6a4: jl short L_d6ac
L_d6a6: cmp ax,[aspect_acc_long]
L_d6aa: jnc short L_d68d
L_d6ac: mov ax,0x1
L_d6af: jmp short L_d68f
L_d6b1: mov ax,0x54
L_d6b4: push ax
L_d6b5: call aspect_ops_float_compare
L_d6b8: ret

aspect_ops_greater_equal:
        call aspect_ops_load_first
L_d6bc: cmp word [aspect_numeric_type],0x0
L_d6c1: jnz short L_d6d3
L_d6c3: call aspect_operand_read_integer
L_d6c6: cmp ax,[aspect_acc_integer]
L_d6ca: jnl short L_d6eb
L_d6cc: sub_load ax,ax
L_d6ce: push ax
L_d6cf: call aspect_ops_store_boolean
L_d6d2: ret
L_d6d3: cmp word [aspect_numeric_type],0x1
L_d6d8: jnz short L_d6f0
L_d6da: call aspect_expr_signed
L_d6dd: cmp dx,[aspect_acc_long+2]
L_d6e1: jl short L_d6cc
L_d6e3: jg short L_d6eb
L_d6e5: cmp ax,[aspect_acc_long]
L_d6e9: jc short L_d6cc
L_d6eb: mov ax,0x1
L_d6ee: jmp short L_d6ce
L_d6f0: mov ax,0x68
L_d6f3: push ax
L_d6f4: call aspect_ops_float_compare
L_d6f7: ret

aspect_ops_greater:
        call aspect_ops_load_first
L_d6fb: cmp word [aspect_numeric_type],0x0
L_d700: jnz short L_d712
L_d702: call aspect_operand_read_integer
L_d705: cmp ax,[aspect_acc_integer]
L_d709: jg short L_d72a
L_d70b: sub_load ax,ax
L_d70d: push ax
L_d70e: call aspect_ops_store_boolean
L_d711: ret
L_d712: cmp word [aspect_numeric_type],0x1
L_d717: jnz short L_d72f
L_d719: call aspect_expr_signed
L_d71c: cmp dx,[aspect_acc_long+2]
L_d720: jl short L_d70b
L_d722: jg short L_d72a
L_d724: cmp ax,[aspect_acc_long]
L_d728: jna short L_d70b
L_d72a: mov ax,0x1
L_d72d: jmp short L_d70d
L_d72f: mov ax,0x6d
L_d732: push ax
L_d733: call aspect_ops_float_compare
L_d736: ret

aspect_ops_not_equal:
        call aspect_ops_load_first
L_d73a: cmp word [aspect_numeric_type],0x0
L_d73f: jnz short L_d751
L_d741: call aspect_operand_read_integer
L_d744: cmp ax,[aspect_acc_integer]
L_d748: jnz short L_d767
L_d74a: sub_load ax,ax
L_d74c: push ax
L_d74d: call aspect_ops_store_boolean
L_d750: ret
L_d751: cmp word [aspect_numeric_type],0x1
L_d756: jnz short L_d76c
L_d758: call aspect_expr_signed
L_d75b: cmp ax,[aspect_acc_long]
L_d75f: jnz short L_d767
L_d761: cmp dx,[aspect_acc_long+2]
L_d765: jz short L_d74a
L_d767: mov ax,0x1
L_d76a: jmp short L_d74c
L_d76c: mov ax,0x7f
L_d76f: push ax
L_d770: call aspect_ops_float_compare
L_d773: ret

aspect_ops_decrement:
        call aspect_dispatch_read
L_d777: mov [aspect_operand_lookahead],ax
L_d77a: push ax
L_d77b: call aspect_operand_is_integer
L_d77e: or_load ax,ax
L_d780: jz short L_d78a
L_d782: call aspect_integer_var_address
L_d785: mov_load bx,ax
L_d787: dec word [bx]
L_d789: ret
L_d78a: push word [aspect_operand_lookahead]
L_d78e: call aspect_operand_is_long
L_d791: or_load ax,ax
L_d793: jz short L_d7a2
L_d795: call aspect_long_var_address
L_d798: mov_load bx,ax
L_d79a: sub word [bx],0x1
L_d79d: sbb word [bx+0x2],0x0
L_d7a1: ret
L_d7a2: mov ax,0x1e
L_d7a5: push ax
L_d7a6: call aspect_ops_float_destination
L_d7a9: ret

aspect_ops_increment:
        call aspect_dispatch_read
L_d7ad: mov [aspect_operand_lookahead],ax
L_d7b0: push ax
L_d7b1: call aspect_operand_is_integer
L_d7b4: or_load ax,ax
L_d7b6: jz short L_d7c0
L_d7b8: call aspect_integer_var_address
L_d7bb: mov_load bx,ax
L_d7bd: inc word [bx]
L_d7bf: ret
L_d7c0: push word [aspect_operand_lookahead]
L_d7c4: call aspect_operand_is_long
L_d7c7: or_load ax,ax
L_d7c9: jz short L_d7d8
L_d7cb: call aspect_long_var_address
L_d7ce: mov_load bx,ax
L_d7d0: add word [bx],0x1
L_d7d3: adc word [bx+0x2],0x0
L_d7d7: ret
L_d7d8: mov ax,0x5a
L_d7db: push ax
L_d7dc: call aspect_ops_float_destination
L_d7df: ret

aspect_ops_assign:
        sub_load ax,ax
L_d7e2: push ax
L_d7e3: call aspect_ops_assignment
L_d7e6: ret

aspect_ops_assign_chained:
        mov ax,0x1
L_d7ea: push ax
L_d7eb: call aspect_ops_assignment
L_d7ee: ret

aspect_ops_assignment:
        push bp
L_d7f0: mov_load bp,sp
L_d7f2: sub sp,0xc
L_d7f5: push si
L_d7f6: call aspect_ops_metadata
L_d7f9: cmp word [aspect_result_type],0x0
L_d7fe: jnz short L_d808
L_d800: call aspect_integer_var_address
L_d803: mov [bp-0x2],ax
L_d806: jmp short L_d81d
L_d808: cmp word [aspect_result_type],0x1
L_d80d: jnz short L_d817
L_d80f: call aspect_long_var_address
L_d812: mov [bp-0xa],ax
L_d815: jmp short L_d81d
L_d817: call aspect_float_var_address
L_d81a: mov [bp-0xc],ax
L_d81d: cmp word [aspect_numeric_type],0x0
L_d822: jnz short L_d82c
L_d824: call aspect_operand_read_integer
L_d827: mov [bp-0x4],ax
L_d82a: jmp short L_d85f
L_d82c: cmp word [aspect_numeric_type],0x1
L_d831: jnz short L_d83e
L_d833: call aspect_operand_read_long
L_d836: mov [bp-0x8],ax
L_d839: mov [bp-0x6],dx
L_d83c: jmp short L_d85f
L_d83e: cmp word [aspect_result_type],0x2
L_d843: jz short L_d84e
L_d845: mov ax,0x5b
L_d848: push ax
L_d849: call aspect_ops_float_operand
L_d84c: jmp short L_d85f
L_d84e: mov ax,0x8
L_d851: push ax
L_d852: call aspect_expr_read_float
L_d855: push ax
L_d856: push word [bp-0xc]
L_d859: call crt_memmove
L_d85c: add sp,0x6
L_d85f: cmp word [aspect_result_type],0x0
L_d864: jnz short L_d89e
L_d866: cmp word [aspect_numeric_type],0x0
L_d86b: jnz short L_d872
L_d86d: mov ax,[bp-0x4]
L_d870: jmp short L_d881
L_d872: cmp word [aspect_numeric_type],0x1
L_d877: jnz short L_d87e
L_d879: mov ax,[bp-0x8]
L_d87c: jmp short L_d881
L_d87e: mov ax,[aspect_float_args]
L_d881: mov bx,[bp-0x2]
L_d884: mov [bx],ax
L_d886: cmp word [bp+0x4],0x0
L_d88a: jnz short L_d88f
L_d88c: jmp near L_d93c
L_d88f: call aspect_integer_var_address
L_d892: mov_load si,ax
L_d894: mov bx,[bp-0x2]
L_d897: mov ax,[bx]
L_d899: mov [si],ax
L_d89b: jmp near L_d93c
L_d89e: mov bx,[bp-0x4]
L_d8a1: cmp word [aspect_result_type],0x1
L_d8a6: jnz short L_d8ec
L_d8a8: cmp word [aspect_numeric_type],0x1
L_d8ad: jnz short L_d8b7
L_d8af: mov ax,[bp-0x8]
L_d8b2: mov dx,[bp-0x6]
L_d8b5: jmp short L_d8ca
L_d8b7: cmp word [aspect_numeric_type],0x0
L_d8bc: jnz short L_d8c3
L_d8be: mov_load ax,bx
L_d8c0: cwd
L_d8c1: jmp short L_d8ca
L_d8c3: mov ax,[aspect_float_args]
L_d8c6: mov dx,[aspect_float_args+2]
L_d8ca: mov si,[bp-0xa]
L_d8cd: mov [si],ax
L_d8cf: mov [si+0x2],dx
L_d8d2: cmp word [bp+0x4],0x0
L_d8d6: jz short L_d93c
L_d8d8: call aspect_long_var_address
L_d8db: mov_load si,ax
L_d8dd: mov bx,[bp-0xa]
L_d8e0: mov ax,[bx]
L_d8e2: mov dx,[bx+0x2]
L_d8e5: mov [si],ax
L_d8e7: mov [si+0x2],dx
L_d8ea: jmp short L_d93c
L_d8ec: cmp word [aspect_numeric_type],0x2
L_d8f1: jz short L_d925
L_d8f3: cmp word [aspect_numeric_type],0x0
L_d8f8: jnz short L_d900
L_d8fa: mov [aspect_float_args],bx
L_d8fe: jmp short L_d90d
L_d900: mov ax,[bp-0x8]
L_d903: mov dx,[bp-0x6]
L_d906: mov [aspect_float_args],ax
L_d909: mov [aspect_float_args+2],dx
L_d90d: mov ax,0x5b
L_d910: push ax
L_d911: call aspect_ops_float_transform
L_d914: mov ax,0x8
L_d917: push ax
L_d918: mov ax,0xe150
L_d91b: push ax
L_d91c: push word [bp-0xc]
L_d91f: call crt_memmove
L_d922: add sp,0x6
L_d925: cmp word [bp+0x4],0x0
L_d929: jz short L_d93c
L_d92b: mov ax,0x8
L_d92e: push ax
L_d92f: push word [bp-0xc]
L_d932: call aspect_float_var_address
L_d935: push ax
L_d936: call crt_memmove
L_d939: add sp,0x6
L_d93c: pop si
L_d93d: mov_load sp,bp
L_d93f: pop bp
L_d940: ret word 0x2

SECTION rd988 start=1526 vstart=0xd988

aspect_operand_builtin_integer:
        push bp
L_d989: mov_load bp,sp
L_d98b: cmp word [bp+0x4],0x1d
L_d98f: jg short L_d99c
L_d991: mov bx,[bp+0x4]
L_d994: shl bx,1
L_d996: call word near [bx+0x4cb6]
L_d99a: jmp short L_d9a1
L_d99c: call aspect_error_code_106
L_d99f: sub_load ax,ax
L_d9a1: mov_load sp,bp
L_d9a3: pop bp
L_d9a4: ret word 0x2

aspect_builtin_col:
        mov ax,[screen_cursor_column]
L_d9aa: ret

aspect_builtin_d_databit:
        mov al,[directory_current_record+49]
L_d9ae: cbw
L_d9af: ret

aspect_builtin_d_duplex:
        mov al,[directory_current_record+51]
L_d9b3: cbw
L_d9b4: ret

aspect_builtin_d_entry:
        mov ax,[0xe482]
L_d9b8: ret

aspect_builtin_d_mode:
        mov al,[directory_current_record+74]
L_d9bc: cbw
L_d9bd: ret

aspect_builtin_d_parity:
        mov al,[directory_current_record+48]
L_d9c1: cbw
L_d9c2: ret

aspect_builtin_d_port:
        mov al,[directory_current_record+104]
L_d9c6: cbw
L_d9c7: ret

aspect_builtin_d_proto:
        mov al,0x6
L_d9ca: imul byte [directory_current_record+72]
L_d9ce: mov_load bx,ax
L_d9d0: mov ax,[bx+0x4dd8]
L_d9d4: ret

aspect_builtin_d_stopbit:
        mov al,[directory_current_record+50]
L_d9d8: cbw
L_d9d9: ret

aspect_builtin_d_term:
        mov al,[directory_current_record+73]
L_d9dd: cbw
L_d9de: ret

aspect_builtin_d_total:
        mov ax,[directory_current_record+70]
L_d9e2: ret

aspect_builtin_h_level:
        mov al,[host_user_level]
L_d9e6: cbw
L_d9e7: ret

aspect_builtin_row:
        mov ax,[screen_cursor_row]
L_d9eb: ret

aspect_builtin_scrncols:
        mov ax,[screen_columns_2]
L_d9ef: ret

aspect_builtin_scrnrows:
        mov ax,[screen_rows]
L_d9f3: ret

aspect_builtin_termbold:
        mov ax,[terminal_attr_bold]
L_d9f7: ret

aspect_builtin_termdim:
        mov ax,[terminal_attr_dim]
L_d9fb: ret

aspect_builtin_termnorm:
        mov ax,[terminal_attr_normal]
L_d9ff: ret

aspect_builtin_termrev:
        mov ax,[terminal_attr_reverse]
L_da03: ret

aspect_builtin_termuline:
        mov ax,[terminal_attr_underline]
L_da07: ret

SECTION rda14 start=1654 vstart=0xda14

aspect_builtin_found:
        mov ax,[0xe39c]
L_da17: ret

aspect_builtin_fromddir:
        mov ax,[aspect_from_dial_directory]
L_da1b: ret

SECTION rda24 start=1662 vstart=0xda24

aspect_builtin_mono:
        mov ax,[video_mono]
L_da27: ret

SECTION rda36 start=1666 vstart=0xda36

aspect_builtin_connected:
        jmp near uart_carrier_detect

aspect_operand_builtin_long:
        push bp
L_da3a: mov_load bp,sp
L_da3c: cmp word [bp+0x4],0x2
L_da40: jg short L_da4d
L_da42: mov bx,[bp+0x4]
L_da45: shl bx,1
L_da47: call word near [bx+0x4cf2]
L_da4b: jmp short L_da53
L_da4d: call aspect_error_code_106
L_da50: sub_load ax,ax
L_da52: cwd
L_da53: mov_load sp,bp
L_da55: pop bp
L_da56: ret word 0x2

aspect_builtin_d_baud:
        mov bx,[directory_current_record+46]
L_da5d: shl bx,1
L_da5f: shl bx,1
L_da61: mov ax,[bx+0x3270]
L_da65: mov dx,[bx+0x3272]
L_da69: ret

SECTION rda72 start=1718 vstart=0xda72

aspect_builtin_h_baud:
        mov bx,[host_caller_baud_index]
L_da76: shl bx,1
L_da78: shl bx,1
L_da7a: mov ax,[bx+0x3270]
L_da7e: mov dx,[bx+0x3272]
L_da82: ret

aspect_string_builtin:
        push bp
L_da84: mov_load bp,sp
L_da86: cmp word [bp+0x4],0x15
L_da8a: jg short L_da97
L_da8c: mov bx,[bp+0x4]
L_da8f: shl bx,1
L_da91: call word near [bx+0x4cf8]
L_da95: jmp short L_da9c
L_da97: call aspect_error_code_106
L_da9a: sub_load ax,ax
L_da9c: mov_load sp,bp
L_da9e: pop bp
L_da9f: ret word 0x2

aspect_builtin_d_ldate:
        mov ax,0xe68d
L_daa5: ret

aspect_builtin_d_kbdfile:
        mov ax,0xe6af
L_daa9: ret

aspect_builtin_d_metakey:
        mov ax,0xe6a6
L_daad: ret

aspect_builtin_d_name:
        mov ax,0xe650
L_dab1: ret

aspect_builtin_d_note:
        mov ax,0xe6b9
L_dab5: ret

aspect_builtin_d_phone:
        mov ax,0xe669
L_dab9: ret

aspect_builtin_d_pword:
        mov ax,0xe69b
L_dabd: ret

aspect_builtin_d_script:
        mov ax,0xe684
L_dac1: ret

aspect_builtin_date:
        jmp near directory_accounting_date_original

SECTION rdaeb start=1801 vstart=0xdaeb

aspect_builtin_h_elapsed:
        mov ax,0x5b1a
L_daee: ret

aspect_builtin_h_name:
        mov ax,0x5ae2
L_daf2: ret

aspect_builtin_h_offline:
        mov ax,0x5b0e
L_daf6: ret

aspect_builtin_h_online:
        mov ax,0x5b02
L_dafa: ret

aspect_builtin_null:
        mov ax,0x4942
L_dafe: ret

aspect_builtin_time0:
        sub_load ax,ax
L_db01: push ax
L_db02: call aspect_clock_time_format
L_db05: pop bx
L_db06: ret

aspect_builtin_time1:
        mov ax,0x1
L_db0a: push ax
L_db0b: call aspect_clock_time_format
L_db0e: pop bx
L_db0f: ret

SECTION rdb65 start=1838 vstart=0xdb65

aspect_word_divisible_by_ten:
        push bp
L_db66: mov_load bp,sp
L_db68: mov ax,[bp+0x4]
L_db6b: mov cx,0xa
L_db6e: sub_load dx,dx
L_db70: div cx
L_db72: cmp dx,0x1
L_db75: sbb_load ax,ax
L_db77: neg ax
L_db79: pop bp
L_db7a: ret word 0x2

SECTION rdd26 start=1862 vstart=0xdd26

aspect_expr_read_float:
        call aspect_operand_next_token
L_dd29: sub ax,strict word 0x7b
L_dd2c: jz short L_dd46
L_dd2e: sub ax,strict word 0x14
L_dd31: jz short L_dd51
L_dd33: sub ax,strict word 0xa
L_dd36: jz short L_dd5c
L_dd38: sub ax,strict word 0xa
L_dd3b: jz short L_dd60
L_dd3d: sub ax,strict word 0xa
L_dd40: jz short L_dd64
L_dd42: call aspect_error_code_111
L_dd45: ret
L_dd46: call aspect_dispatch_read
L_dd49: mov cl,0x3
L_dd4b: shl ax,cl
L_dd4d: add ax,0xe3c4
L_dd50: ret
L_dd51: call aspect_dispatch_read
L_dd54: mov cl,0x3
L_dd56: shl ax,cl
L_dd58: add ax,0xd782
L_dd5b: ret
L_dd5c: call aspect_operand_frame_minus
L_dd5f: ret
L_dd60: call aspect_operand_frame_plus
L_dd63: ret
L_dd64: call aspect_read_literal_float
L_dd67: ret

SECTION rddcd start=1928 vstart=0xddcd

aspect_read_screen_row:
        sub_load ax,ax
L_ddcf: push ax
L_ddd0: push word [screen_last_row]
L_ddd4: call aspect_string_bounded_integer
L_ddd7: ret

aspect_read_screen_column:
        sub_load ax,ax
L_ddda: push ax
L_dddb: push word [screen_last_column]
L_dddf: call aspect_string_bounded_integer
L_dde2: ret

SECTION rde05 start=1950 vstart=0xde05

aspect_read_integer_one_to_ten:
        mov ax,0x1
L_de08: push ax
L_de09: mov ax,0xa
L_de0c: push ax
L_de0d: call aspect_string_bounded_integer
L_de10: ret

SECTION rde27 start=1962 vstart=0xde27

aspect_get_read_position:
        push si
L_de28: call aspect_read_screen_row
L_de2b: mov_load si,ax
L_de2d: call aspect_read_screen_column
L_de30: mov_load cx,si
L_de32: mov_load ch,cl
L_de34: sub_load cl,cl
L_de36: or_load ax,cx
L_de38: pop si
L_de39: ret

SECTION re0cc start=1981 vstart=0xe0cc

aspect_string_store_result:
        push bp
L_e0cd: mov_load bp,sp
L_e0cf: push word [bp+0x4]
L_e0d2: call aspect_read_string_writable
L_e0d5: push ax
L_e0d6: call crt_strcpy
L_e0d9: pop bx
L_e0da: pop bx
L_e0db: call aspect_commit_staged_string
L_e0de: mov_load sp,bp
L_e0e0: pop bp
L_e0e1: ret word 0x2

SECTION re199 start=2005 vstart=0xe199

aspect_read_literal_float:
        push word [aspect_script_file]
L_e19d: mov ax,0x1
L_e1a0: push ax
L_e1a1: mov ax,0x8
L_e1a4: push ax
L_e1a5: mov ax,0xd47a
L_e1a8: push ax
L_e1a9: call crt_fread
L_e1ac: add sp,0x8
L_e1af: mov ax,0xd47a
L_e1b2: ret
; bytes REA does not decode as code
L_e1b3: db 0x00

SECTION re359 start=2032 vstart=0xe359

transfer_protocol_menu_ov16:
        push bp
L_e35a: mov_load bp,sp
L_e35c: sub sp,0xc
L_e35f: push di
L_e360: push si
L_e361: mov ax,0x3302
L_e364: push ax
L_e365: call ui_window_save
L_e368: pop bx
L_e369: mov_load di,ax
L_e36b: mov [bp-0xa],dx
L_e36e: cmp word [bp+0x4],0x0
L_e372: jnz short L_e377
L_e374: jmp near L_e458
L_e377: mov word [help_context],0x23
L_e37d: mov ax,0x207
L_e380: push ax
L_e381: push word [transfer_window]
L_e385: push word [0x259a]
L_e389: call ui_write_string
L_e38c: mov ax,0x1ea0
L_e38f: push ax
L_e390: call path_drive_number
L_e393: push ax
L_e394: call dos_disk_free_bytes
L_e397: mov [bp-0x4],ax
L_e39a: mov [bp-0x2],dx
L_e39d: cmp ax,strict word 0xffff
L_e3a0: jnz short L_e3a6
L_e3a2: cmp_load dx,ax
L_e3a4: jz short L_e3bd
L_e3a6: push dx
L_e3a7: push ax
L_e3a8: push word [0x259c]
L_e3ac: push word [transfer_window]
L_e3b0: mov ax,0x21c
L_e3b3: push ax
L_e3b4: call ui_printf
L_e3b7: add sp,0xa
L_e3ba: jmp near L_e46d
L_e3bd: call pcplus_flow_bell
L_e3c0: mov ax,0x207
L_e3c3: push ax
L_e3c4: push word [transfer_window]
L_e3c8: push word [0x259e]
L_e3cc: call ui_write_string
L_e3cf: push word [0x25a0]
L_e3d3: mov ax,[0x1f74]
L_e3d6: or al,0x80
L_e3d8: push ax
L_e3d9: mov ax,0x21e
L_e3dc: push ax
L_e3dd: call ui_printf
L_e3e0: add sp,0x6
L_e3e3: cmp word [bp-0x4],0xffffffffffffffff
L_e3e7: jnz short L_e410
L_e3e9: cmp word [bp-0x2],0xffffffffffffffff
L_e3ed: jnz short L_e410
L_e3ef: call keyboard_peek
L_e3f2: or_load ax,ax
L_e3f4: jnz short L_e410
L_e3f6: mov ax,0x6
L_e3f9: push ax
L_e3fa: call ui_tick_delay
L_e3fd: mov ax,0x1ea0
L_e400: push ax
L_e401: call path_drive_number
L_e404: push ax
L_e405: call dos_disk_free_bytes
L_e408: mov [bp-0x4],ax
L_e40b: mov [bp-0x2],dx
L_e40e: jmp short L_e3e3
L_e410: call keyboard_peek
L_e413: or_load ax,ax
L_e415: jz short L_e429
L_e417: call keyboard_read
L_e41a: mov ax,0x21c
L_e41d: push ax
L_e41e: push word [transfer_window]
L_e422: mov ax,0x25c2
L_e425: push ax
L_e426: call ui_write_string
L_e429: cmp word [bp-0x4],0xffffffffffffffff
L_e42d: jnz short L_e435
L_e42f: cmp word [bp-0x2],0xffffffffffffffff
L_e433: jz short L_e46d
L_e435: mov ax,0x21e
L_e438: push ax
L_e439: push word [transfer_window]
L_e43d: mov cx,0x25f6
L_e440: push cx
L_e441: call ui_write_string
L_e444: push word [bp-0x2]
L_e447: push word [bp-0x4]
L_e44a: push word [0x25a2]
L_e44e: push word [transfer_window]
L_e452: mov ax,0x21e
L_e455: jmp near L_e3b3
L_e458: mov ax,0x207
L_e45b: push ax
L_e45c: push word [transfer_window]
L_e460: push word [0x25a4]
L_e464: call ui_write_string
L_e467: mov word [help_context],0x27
L_e46d: mov ax,0x2e48
L_e470: push ax
L_e471: call ui_draw_label_table
L_e474: mov bx,[transfer_protocol]
L_e478: shl bx,1
L_e47a: push word [bx+0x2d82]
L_e47e: push word [0x25a6]
L_e482: push word [0x1f74]
L_e486: mov ax,0xe19
L_e489: push ax
L_e48a: call ui_printf
L_e48d: add sp,0x8
L_e490: mov ax,0xe
L_e493: push ax
L_e494: mov ax,0x16
L_e497: push ax
L_e498: call screen_cursor_pack
L_e49b: call cursor_shape_show
L_e49e: call dial_read_key
L_e4a1: push ax
L_e4a2: call aspect_serial_upper_byte
L_e4a5: pop bx
L_e4a6: cmp ax,strict word 0x5a
L_e4a9: jnz short L_e4ae
L_e4ab: jmp near L_e561
L_e4ae: ja short L_e4fc
L_e4b0: sub al,0xd
L_e4b2: jz short L_e501
L_e4b4: sub al,0xe
L_e4b6: jz short L_e507
L_e4b8: sub al,0x16
L_e4ba: jz short L_e50c
L_e4bc: dec al
L_e4be: jz short L_e511
L_e4c0: dec al
L_e4c2: jz short L_e516
L_e4c4: sub al,0xe
L_e4c6: jz short L_e51b
L_e4c8: sub al,0x2
L_e4ca: jz short L_e520
L_e4cc: sub al,0x2
L_e4ce: jz short L_e525
L_e4d0: sub al,0x2
L_e4d2: jz short L_e52a
L_e4d4: sub al,0x2
L_e4d6: jz short L_e52f
L_e4d8: sub al,0x2
L_e4da: jz short L_e534
L_e4dc: sub al,0x2
L_e4de: jz short L_e539
L_e4e0: sub al,0x2
L_e4e2: jz short L_e53e
L_e4e4: sub al,0x3
L_e4e6: jz short L_e543
L_e4e8: dec al
L_e4ea: jz short L_e548
L_e4ec: dec al
L_e4ee: jz short L_e54d
L_e4f0: sub al,0x3
L_e4f2: jz short L_e552
L_e4f4: dec al
L_e4f6: jz short L_e557
L_e4f8: dec al
L_e4fa: jz short L_e55c
L_e4fc: call sound_beep
L_e4ff: jmp short L_e490
L_e501: mov si,[transfer_protocol]
L_e505: jmp short L_e564
L_e507: mov si,0xffff
L_e50a: jmp short L_e564
L_e50c: mov si,0xe
L_e50f: jmp short L_e564
L_e511: mov si,0xf
L_e514: jmp short L_e564
L_e516: mov si,0x10
L_e519: jmp short L_e564
L_e51b: mov si,0x7
L_e51e: jmp short L_e564
L_e520: mov si,0x8
L_e523: jmp short L_e564
L_e525: mov si,0xa
L_e528: jmp short L_e564
L_e52a: mov si,0xb
L_e52d: jmp short L_e564
L_e52f: mov si,0xc
L_e532: jmp short L_e564
L_e534: mov si,0x6
L_e537: jmp short L_e564
L_e539: mov si,0x1
L_e53c: jmp short L_e564
L_e53e: mov si,0x2
L_e541: jmp short L_e564
L_e543: mov si,0x12
L_e546: jmp short L_e564
L_e548: mov si,0xd
L_e54b: jmp short L_e564
L_e54d: mov si,0x3
L_e550: jmp short L_e564
L_e552: mov si,0x9
L_e555: jmp short L_e564
L_e557: mov si,0x4
L_e55a: jmp short L_e564
L_e55c: mov si,0x5
L_e55f: jmp short L_e564
L_e561: mov si,0x11
L_e564: push word [bp-0xa]
L_e567: push di
L_e568: mov ax,0x3302
L_e56b: push ax
L_e56c: call ui_window_restore
L_e56f: add sp,0x6
L_e572: mov_load ax,si
L_e574: pop si
L_e575: pop di
L_e576: mov_load sp,bp
L_e578: pop bp
L_e579: ret

capture_pause_toggle:
        call ui_cursor_push
L_e57d: cmp word [capture_paused],0x0
L_e582: jz short L_e593
L_e584: cmp word [capture_enabled],0x0
L_e589: jz short L_e593
L_e58b: mov word [capture_paused],0x0
L_e591: jmp short L_e5a0
L_e593: cmp word [capture_enabled],0x0
L_e598: jz short L_e5a0
L_e59a: mov word [capture_paused],0x1
L_e5a0: call ui_cursor_pop
L_e5a3: ret

capture_toggle:
        push bp
L_e5a5: mov_load bp,sp
L_e5a7: sub sp,0x28
L_e5aa: push di
L_e5ab: push si
L_e5ac: call ui_cursor_push
L_e5af: cmp word [capture_enabled],0x0
L_e5b4: jz short L_e5c7
L_e5b6: mov word [capture_enabled],0x0
L_e5bc: push word [capture_file]
L_e5c0: call crt_fclose
L_e5c3: pop bx
L_e5c4: jmp near L_e654
L_e5c7: mov ax,0x32bc
L_e5ca: push ax
L_e5cb: call ui_window_save
L_e5ce: pop bx
L_e5cf: mov_load di,ax
L_e5d1: mov [bp-0x2],dx
L_e5d4: mov ax,0xc03
L_e5d7: push ax
L_e5d8: push word [0x1f74]
L_e5dc: push word [0x25a8]
L_e5e0: call ui_write_string
L_e5e3: mov ax,0xc28
L_e5e6: push ax
L_e5e7: push word [0x1f74]
L_e5eb: lea ax,[bp-0x28]
L_e5ee: push ax
L_e5ef: sub_load ax,ax
L_e5f1: push ax
L_e5f2: mov ax,0x22
L_e5f5: push ax
L_e5f6: mov ax,0x3f9c
L_e5f9: push ax
L_e5fa: call dial_edit_number
L_e5fd: mov_load si,ax
L_e5ff: push word [bp-0x2]
L_e602: push di
L_e603: mov ax,0x32bc
L_e606: push ax
L_e607: call ui_window_restore
L_e60a: add sp,0x6
L_e60d: cmp si,0xffffffffffffffff
L_e610: jz short L_e654
L_e612: or_load si,si
L_e614: jnz short L_e623
L_e616: mov ax,0x1e1e
L_e619: push ax
L_e61a: lea ax,[bp-0x28]
L_e61d: push ax
L_e61e: call crt_strcpy
L_e621: pop bx
L_e622: pop bx
L_e623: lea ax,[bp-0x28]
L_e626: push ax
L_e627: call phone_log_prepare
L_e62a: pop bx
L_e62b: mov ax,0x7761
L_e62e: push ax
L_e62f: lea ax,[bp-0x28]
L_e632: push ax
L_e633: call crt_fopen
L_e636: pop bx
L_e637: pop bx
L_e638: mov [capture_file],ax
L_e63b: or_load ax,ax
L_e63d: jz short L_e64d
L_e63f: mov word [capture_paused],0x0
L_e645: mov word [capture_enabled],0x1
L_e64b: jmp short L_e654
L_e64d: mov bx,[0x25aa]
L_e651: call ui_error_message
L_e654: call ui_cursor_pop
L_e657: pop si
L_e658: pop di
L_e659: mov_load sp,bp
L_e65b: pop bp
L_e65c: ret
; bytes REA does not decode as code
L_e65d: db 0x00,0x00,0x00
