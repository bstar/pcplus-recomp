; Recovered PCPlus 2.01 overlay 18: ranges no named module covers yet.
; Not original source: an exact, editable re-expression of original PCPlus 2.01
; bytes (SHA-256 6401ccfddaf3aa5fe923ddeb5a76423b9216880dff6be2891e38ffcce8716904). Each SECTION holds one range at its original address;
; the flat output is the ranges concatenated. Calls between sections use labels;
; ext_XXXX are unnamed services outside every range.
BITS 16
CPU 8086
%define keymap_reload 0x0cd2
%define printer_toggle 0x1a76
%define csi_reset_terminal 0x20a4
%define screen_viewport_refresh 0x2fb8
%define ui_status_message 0x3226
%define snapshot_write_original 0x3496
%define transfer_external_upload 0x3c63
%define transfer_external_download 0x3ca1
%define transfer_external_hook 0x4124
%define meta_keys_hook 0x414c
%define ui_error_message 0x427f
%define program_notice_tone 0x4288
%define meta_keys_invoke 0x47b6
%define aspect_dispatch_read 0x4cb4
%define aspect_string_error 0x4efb
%define ui_command_reference 0x56fe
%define display_snapshot 0x6bbe
%define text_write_char 0x6c84
%define cursor_shape_show 0x6dca
%define cursor_shape_hide 0x6e5a
%define ui_read_byte 0x6fa0
%define display_restore 0x7558
%define crt_strcpy 0x8268
%define crt_inp 0x829a
%define crt_outp 0x82a8
%define crt_fclose 0x8318
%define crt_fopen 0x841a
%define crt_ffree 0x85fc
%define crt_ftell 0x8ed8
%define crt_rewind 0x98b0
%define aspect_flow_seek 0xd287
%define aspect_flow_release_locals 0xd352
%define aspect_script_file_lookup 0xd956
%define aspect_operand_read_integer 0xdc48
%define aspect_string_bounded_integer 0xdd68
%define aspect_set_decimal_integer 0xdda7
%define aspect_read_screen_row 0xddcd
%define aspect_read_screen_column 0xddd8
%define aspect_string_byte_operand 0xdde3
%define aspect_string_store_integer 0xde3a
%define aspect_integer_var_address 0xde4d
%define aspect_long_var_address 0xde92
%define aspect_read_string_operand 0xdf04
%define aspect_read_option_present 0xe0e4
%define file_tools_list_directory 0xf08e
%define terminal_id 0x1d18 ; DS global
%define printer_echo_enabled 0x3988 ; DS global
%define capture_enabled 0x398a ; DS global
%define capture_paused 0x398c ; DS global
%define transfer_protocol 0x3996 ; DS global
%define aspect_script_file 0x4b02 ; DS global
%define screen_video_row_bytes 0x7a7a ; DS global
%define capture_file 0xd114 ; DS global
%define aspect_failure_flag 0xd124 ; DS global
%define aspect_float_request 0xe114 ; DS global
%define aspect_setjmp_count 0xe320 ; DS global
%define aspect_procedure_depth 0xe37a ; DS global
%include "encodings.inc"
%include "lift.inc"

SECTION re6a6 start=0 vstart=0xe6a6

aspect_cmd_dir:
        call aspect_read_option_present
L_e6a9: or_load ax,ax
L_e6ab: jz short L_e6b2
L_e6ad: call aspect_read_string_operand
L_e6b0: jmp short L_e6b4
L_e6b2: sub_load ax,ax
L_e6b4: push ax
L_e6b5: call file_tools_list_directory
L_e6b8: ret

SECTION re6f1 start=19 vstart=0xe6f1

aspect_cmd_emulate:
        call aspect_dispatch_read
L_e6f4: mov [terminal_id],ax
L_e6f7: mov ax,0x1
L_e6fa: push ax
L_e6fb: call csi_reset_terminal
L_e6fe: pop bx
L_e6ff: ret

aspect_cmd_errormsg:
        call aspect_read_string_operand
L_e703: mov_load bx,ax
L_e705: call ui_error_message
L_e708: ret

SECTION re764 start=43 vstart=0xe764

aspect_cmd_help:
        call cursor_shape_hide
L_e767: call ui_command_reference
L_e76a: call cursor_shape_show
L_e76d: ret

aspect_cmd_hook:
        call aspect_read_string_operand
L_e771: push ax
L_e772: mov ax,0x2
L_e775: push ax
L_e776: sub_load ax,ax
L_e778: push ax
L_e779: mov ax,0x1
L_e77c: push ax
L_e77d: call meta_keys_hook
L_e780: mov [aspect_failure_flag],ax
L_e783: ret

aspect_cmd_inport:
        call aspect_operand_read_integer
L_e787: push ax
L_e788: call crt_inp
L_e78b: pop bx
L_e78c: push ax
L_e78d: call aspect_string_store_integer
L_e790: ret

SECTION re7a4 start=88 vstart=0xe7a4

aspect_cmd_kermserve:
        push di
L_e7a5: push si
L_e7a6: call aspect_dispatch_read
L_e7a9: mov_load si,ax
L_e7ab: cmp si,0x2
L_e7ae: jnz short L_e7b6
L_e7b0: mov word [transfer_protocol],0x6
L_e7b6: cmp si,0x5
L_e7b9: jl short L_e7bf
L_e7bb: sub_load di,di
L_e7bd: jmp short L_e7c4
L_e7bf: call aspect_read_string_operand
L_e7c2: mov_load di,ax
L_e7c4: push si
L_e7c5: push di
L_e7c6: call transfer_external_hook
L_e7c9: mov [aspect_failure_flag],ax
L_e7cc: pop si
L_e7cd: pop di
L_e7ce: ret

aspect_cmd_kload:
        call aspect_read_string_operand
L_e7d2: push ax
L_e7d3: mov ax,0x3262
L_e7d6: push ax
L_e7d7: call crt_strcpy
L_e7da: pop bx
L_e7db: pop bx
L_e7dc: call keymap_reload
L_e7df: cmp ax,strict word 0x1
L_e7e2: sbb_load ax,ax
L_e7e4: neg ax
L_e7e6: mov [aspect_failure_flag],ax
L_e7e9: ret

aspect_cmd_log:
        push si
L_e7eb: call aspect_dispatch_read
L_e7ee: or_load ax,ax
L_e7f0: jz short L_e7fd
L_e7f2: dec ax
L_e7f3: jz short L_e80f
L_e7f5: dec ax
L_e7f6: jz short L_e850
L_e7f8: dec ax
L_e7f9: jz short L_e858
L_e7fb: jmp short L_e85e
L_e7fd: push word [capture_file]
L_e801: call crt_fclose
L_e804: pop bx
L_e805: sub_load ax,ax
L_e807: mov [capture_paused],ax
L_e80a: mov [capture_enabled],ax
L_e80d: jmp short L_e85e
L_e80f: mov word [aspect_failure_flag],0x1
L_e815: call aspect_read_option_present
L_e818: or_load ax,ax
L_e81a: jz short L_e823
L_e81c: call aspect_read_string_operand
L_e81f: mov_load si,ax
L_e821: jmp short L_e826
L_e823: mov si,0x1e1e
L_e826: cmp word [capture_enabled],0x0
L_e82b: jnz short L_e85e
L_e82d: mov ax,0x779b
L_e830: push ax
L_e831: push si
L_e832: call crt_fopen
L_e835: pop bx
L_e836: pop bx
L_e837: mov [capture_file],ax
L_e83a: or_load ax,ax
L_e83c: jz short L_e85e
L_e83e: mov word [capture_enabled],0x1
L_e844: mov word [capture_paused],0x0
L_e84a: dec word [aspect_failure_flag]
L_e84e: jmp short L_e85e
L_e850: mov word [capture_paused],0x0
L_e856: jmp short L_e85e
L_e858: mov word [capture_paused],0x1
L_e85e: call screen_viewport_refresh
L_e861: pop si
L_e862: ret

aspect_cmd_memfree:
        push si
L_e864: call aspect_long_var_address
L_e867: mov_load si,ax
L_e869: call dos_largest_free_bytes
L_e86c: mov [si],ax
L_e86e: mov [si+0x2],dx
L_e871: pop si
L_e872: ret

aspect_cmd_metakey:
        mov ax,0x1
L_e876: push ax
L_e877: call aspect_set_decimal_integer
L_e87a: add ax,strict word 0x9
L_e87d: mov cx,0xa
L_e880: cwd
L_e881: idiv cx
L_e883: mov ax,0x3
L_e886: push ax
L_e887: mov_load ax,dx
L_e889: mov cx,0x36
L_e88c: imul cx
L_e88e: mov_load bx,ax
L_e890: push word [bx+0x3756]
L_e894: add bx,0x3758
L_e898: push bx
L_e899: call meta_keys_invoke
L_e89c: add sp,0x6
L_e89f: ret

SECTION re8ac start=340 vstart=0xe8ac

aspect_cmd_outport:
        push si
L_e8ad: call aspect_operand_read_integer
L_e8b0: mov_load si,ax
L_e8b2: call aspect_operand_read_integer
L_e8b5: push ax
L_e8b6: push si
L_e8b7: call crt_outp
L_e8ba: pop bx
L_e8bb: pop bx
L_e8bc: pop si
L_e8bd: ret

aspect_cmd_printer:
        call aspect_dispatch_read
L_e8c1: cmp ax,strict word 0x1
L_e8c4: sbb_load ax,ax
L_e8c6: neg ax
L_e8c8: mov [printer_echo_enabled],ax
L_e8cb: jmp near printer_toggle

SECTION re8ef start=374 vstart=0xe8ef

aspect_cmd_snapshot:
        sub_load ax,ax
L_e8f1: push ax
L_e8f2: call snapshot_write_original
L_e8f5: pop bx
L_e8f6: ret

aspect_cmd_statmsg:
        call aspect_read_string_operand
L_e8fa: push ax
L_e8fb: call ui_status_message
L_e8fe: pop bx
L_e8ff: ret

aspect_cmd_termreset:
        mov ax,0x1
L_e903: push ax
L_e904: call csi_reset_terminal
L_e907: pop bx
L_e908: ret

SECTION re92a start=400 vstart=0xe92a

aspect_cmd_usermsg:
        call aspect_read_string_operand
L_e92d: push ax
L_e92e: call program_notice_tone
L_e931: ret

transfer_external_run:
        push bp
L_e933: mov_load bp,sp
L_e935: cmp word [bp+0x4],0x0
L_e939: jz short L_e943
L_e93b: push word [bp+0x6]
L_e93e: call transfer_external_download
L_e941: jmp short L_e949
L_e943: push word [bp+0x6]
L_e946: call transfer_external_upload
L_e949: pop bx
L_e94a: mov_load sp,bp
L_e94c: pop bp
L_e94d: ret word 0x4

transfer_external_slot1:
        push bp
L_e951: mov_load bp,sp
L_e953: sub_load ax,ax
L_e955: push ax
L_e956: push word [bp+0x4]
L_e959: call transfer_external_run
L_e95c: mov_load sp,bp
L_e95e: pop bp
L_e95f: ret word 0x2

transfer_external_slot2:
        push bp
L_e963: mov_load bp,sp
L_e965: mov ax,0x1
L_e968: push ax
L_e969: push word [bp+0x4]
L_e96c: call transfer_external_run
L_e96f: mov_load sp,bp
L_e971: pop bp
L_e972: ret word 0x2

transfer_external_slot3:
        push bp
L_e976: mov_load bp,sp
L_e978: mov ax,0x2
L_e97b: push ax
L_e97c: push word [bp+0x4]
L_e97f: call transfer_external_run
L_e982: mov_load sp,bp
L_e984: pop bp
L_e985: ret word 0x2

aspect_cmd_longjmp:
        push si
L_e989: call aspect_read_jump_slot
L_e98c: mov cx,0xc
L_e98f: imul cx
L_e991: add ax,0xe2fc
L_e994: mov_load si,ax
L_e996: mov_load bx,ax
L_e998: cmp word [bx],0x0
L_e99b: jz short L_e9c4
L_e99d: mov ax,[si]
L_e99f: mov [aspect_float_request+38],ax
L_e9a2: mov ax,[si+0x2]
L_e9a5: mov [aspect_float_request+40],ax
L_e9a8: mov ax,[si+0x4]
L_e9ab: mov [aspect_procedure_depth],ax
L_e9ae: call aspect_operand_read_integer
L_e9b1: mov bx,[si+0x6]
L_e9b4: mov [bx],ax
L_e9b6: push word [si+0xa]
L_e9b9: push word [si+0x8]
L_e9bc: call aspect_flow_seek
L_e9bf: call aspect_flow_release_locals
L_e9c2: pop si
L_e9c3: ret
L_e9c4: mov ax,0x6d
L_e9c7: push ax
L_e9c8: call aspect_string_error
L_e9cb: pop si
L_e9cc: ret

aspect_cmd_setjmp:
        push si
L_e9ce: call aspect_read_jump_slot
L_e9d1: mov cx,0xc
L_e9d4: imul cx
L_e9d6: add ax,0xe2fc
L_e9d9: mov_load si,ax
L_e9db: mov_load bx,ax
L_e9dd: cmp word [bx],0x0
L_e9e0: jz short L_e9e6
L_e9e2: dec word [aspect_setjmp_count]
L_e9e6: mov ax,[aspect_float_request+38]
L_e9e9: mov [si],ax
L_e9eb: mov ax,[aspect_float_request+40]
L_e9ee: mov [si+0x2],ax
L_e9f1: mov ax,[aspect_procedure_depth]
L_e9f4: mov [si+0x4],ax
L_e9f7: call aspect_integer_var_address
L_e9fa: mov [si+0x6],ax
L_e9fd: push word [aspect_script_file]
L_ea01: call crt_ftell
L_ea04: pop bx
L_ea05: mov [si+0x8],ax
L_ea08: mov [si+0xa],dx
L_ea0b: mov bx,[si+0x6]
L_ea0e: mov word [bx],0x0
L_ea12: inc word [aspect_setjmp_count]
L_ea16: pop si
L_ea17: ret

aspect_read_jump_slot:
        sub_load ax,ax
L_ea1a: push ax
L_ea1b: mov ax,0x2
L_ea1e: push ax
L_ea1f: call aspect_string_bounded_integer
L_ea22: ret

aspect_cmd_getvattr:
        call aspect_video_cell_offset
L_ea26: inc ax
L_ea27: push ax
L_ea28: call ui_read_byte
L_ea2b: push ax
L_ea2c: call aspect_string_store_integer
L_ea2f: ret

aspect_cmd_getvchar:
        call aspect_video_cell_offset
L_ea33: push ax
L_ea34: call ui_read_byte
L_ea37: push ax
L_ea38: call aspect_string_store_integer
L_ea3b: ret

aspect_cmd_putvattr:
        push si
L_ea3d: call aspect_video_cell_offset
L_ea40: mov_load si,ax
L_ea42: inc si
L_ea43: call aspect_string_byte_operand
L_ea46: push ax
L_ea47: push si
L_ea48: call text_write_char
L_ea4b: pop si
L_ea4c: ret

aspect_cmd_putvchar:
        push si
L_ea4e: call aspect_video_cell_offset
L_ea51: mov_load si,ax
L_ea53: call aspect_string_byte_operand
L_ea56: push ax
L_ea57: push si
L_ea58: call text_write_char
L_ea5b: pop si
L_ea5c: ret

aspect_cmd_vidrest:
        push si
L_ea5e: call aspect_read_video_slot
L_ea61: mov_load si,ax
L_ea63: mov_load bx,si
L_ea65: shl bx,1
L_ea67: shl bx,1
L_ea69: mov ax,[bx-0x1ef6]
L_ea6d: or ax,[bx-0x1ef8]
L_ea71: jz short L_ea8c
L_ea73: shl si,1
L_ea75: shl si,1
L_ea77: push word [si-0x1ef6]
L_ea7b: push word [si-0x1ef8]
L_ea7f: call display_restore
L_ea82: sub_load ax,ax
L_ea84: mov [si-0x1ef6],ax
L_ea88: mov [si-0x1ef8],ax
L_ea8c: pop si
L_ea8d: ret

aspect_cmd_vidsave:
        push si
L_ea8f: call aspect_read_video_slot
L_ea92: mov_load si,ax
L_ea94: mov_load bx,si
L_ea96: shl bx,1
L_ea98: shl bx,1
L_ea9a: mov ax,[bx-0x1ef6]
L_ea9e: or ax,[bx-0x1ef8]
L_eaa2: jz short L_eab7
L_eaa4: mov_load bx,si
L_eaa6: shl bx,1
L_eaa8: shl bx,1
L_eaaa: push word [bx-0x1ef6]
L_eaae: push word [bx-0x1ef8]
L_eab2: call crt_ffree
L_eab5: pop bx
L_eab6: pop bx
L_eab7: call display_snapshot
L_eaba: mov_load bx,si
L_eabc: shl bx,1
L_eabe: shl bx,1
L_eac0: mov [bx-0x1ef8],ax
L_eac4: mov [bx-0x1ef6],dx
L_eac8: mov_load ax,dx
L_eaca: or ax,[bx-0x1ef8]
L_eace: jnz short L_ead5
L_ead0: mov ax,0x1
L_ead3: jmp short L_ead7
L_ead5: sub_load ax,ax
L_ead7: mov [aspect_failure_flag],ax
L_eada: pop si
L_eadb: ret

aspect_video_cell_offset:
        push si
L_eadd: call aspect_read_screen_row
L_eae0: imul word [screen_video_row_bytes]
L_eae4: mov_load si,ax
L_eae6: call aspect_read_screen_column
L_eae9: shl ax,1
L_eaeb: add_load ax,si
L_eaed: pop si
L_eaee: ret

aspect_read_video_slot:
        sub_load ax,ax
L_eaf1: push ax
L_eaf2: mov ax,0x2
L_eaf5: push ax
L_eaf6: call aspect_string_bounded_integer
L_eaf9: ret

SECTION recf1 start=864 vstart=0xecf1

aspect_cmd_rewind:
        call aspect_script_file_lookup
L_ecf4: push ax
L_ecf5: call crt_rewind
L_ecf8: pop bx
L_ecf9: ret

SECTION rf2a3 start=873 vstart=0xf2a3
; bytes REA does not decode as code
L_f2a3: db 0x00

SECTION rf2a9 start=874 vstart=0xf2a9

dos_largest_free_bytes:
        mov ah,0x48
L_f2ab: mov bx,0xffff
L_f2ae: int byte 0x21
L_f2b0: mov_load ax,bx
L_f2b2: mov bx,0x10
L_f2b5: mul bx
L_f2b7: ret
; bytes REA does not decode as code
L_f2b8: db 0x8b,0xdc,0xb4,0x39,0x8b,0x57,0x02,0xcd,0x21,0x72,0x02,0x33,0xc0,0xc3

SECTION rf335 start=903 vstart=0xf335
; bytes REA does not decode as code
L_f335: db 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
