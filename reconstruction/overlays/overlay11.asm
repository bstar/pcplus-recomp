; Recovered PCPlus 2.01 overlay 11: Host mode message base; second variant of the e530 window (docs/FEATURES.md F14).
; Not original source: an exact, editable re-expression of original PCPlus 2.01
; bytes (SHA-256 6401ccfddaf3aa5fe923ddeb5a76423b9216880dff6be2891e38ffcce8716904).
; Region: overlay 11, CS-relative [0xe530, 0xf1a0), file offset 86288, 3184 bytes.
; Names are analyst annotations (reconstruction/symbols.json for resident services);
; ext_XXXX are unnamed services outside this range.
BITS 16
CPU 8086
ORG 0xe530
%define help_resolve 0x353d
%define phone_log_exists 0x3673
%define directory_accounting_date_original 0x36d4
%define aspect_clock_time_format 0x498b
%define ui_tick_delay 0x6b98
%define crt_strcpy 0x8268
%define crt_sprintf 0x82b6
%define crt_fread 0x845a
%define crt_fseek 0x853a
%define crt_fwrite 0x86ac
%define crt_strcat 0x8bea
%define crt_strchr 0x8c2a
%define crt_itoa 0x8e6c
%define crt_ftell 0x8ed8
%define crt_strupr 0x9128
%define aspect_find_sensitive 0x9146
%define crt_strcmp 0x9476
%define aspect_string_fill 0x9736
%define crt_lshl_core 0x9ab4
%define uart_transmit_byte 0xab0b
%define uart_clear_receive_buffer 0xabca
%define host_pause_if_menu_file 0xd482
%define host_press_any_key 0xd48d
%define host_prompt_number 0xd59e
%define host_prompt_choice 0xd5ce
%define host_log_event 0xd610
%define host_send_crlf 0xd7d6
%define host_more_prompt 0xd7df
%define host_send_number 0xd7fc
%define host_display_file 0xd902
%define host_check_ctrl_c 0xdb9e
%define host_read_menu_choice 0xdbd6
%define host_put_char 0xdc20
%define host_put_string 0xdc6c
%define host_read_line 0xdca3
%define host_get_key 0xe34e
%define transfer_buffer 0x39c0 ; DS global
%define host_caller_width 0x5abe ; DS global
%define host_msg_text_buf 0xe426 ; DS global
%define host_sysop_logon 0xe430 ; DS global
%define host_local_session 0xe432 ; DS global
%define host_message_count 0xe6e8 ; DS global
%define host_message_base_open 0xe6ea ; DS global
%define host_msg_file 0xe6ec ; DS global
%define host_hdr_file 0xe6ee ; DS global
%define host_msg_nonstop 0xe6f0 ; DS global
%define host_msg_header 0xe6f2 ; DS global
%define host_msg_new_header 0xe6f4 ; DS global
%define host_msg_number 0xe774 ; DS global
%define host_msg_buffered 0xe776 ; DS global
%define host_msg_search_mode 0xe778 ; DS global
%define host_msg_search_field 0xe77a ; DS global
%define host_msg_result 0xe792 ; DS global
%define host_msg_new_private 0xe795 ; DS global
%define host_msg_text_len 0xe796 ; DS global
%include "encodings.inc"
%include "lift.inc"


host_msg_show_current:
        push di
L_e531: push si
L_e532: sub_load ax,ax
L_e534: push ax
L_e535: mov bx,[host_msg_header]
L_e539: push word [bx+0x4]
L_e53c: push word [bx+0x2]
L_e53f: push word [host_msg_file]
L_e543: call crt_fseek
L_e546: add sp,0x8
L_e549: or_load ax,ax
L_e54b: jnz short L_e572
L_e54d: push word [host_msg_file]
L_e551: mov bx,[host_msg_header]
L_e555: push word [bx+0x6]
L_e558: mov ax,0x1
L_e55b: push ax
L_e55c: push word [host_msg_text_buf]
L_e560: call crt_fread
L_e563: add sp,0x8
L_e566: mov [host_msg_text_len],ax
L_e569: mov bx,[host_msg_header]
L_e56d: cmp [bx+0x6],ax
L_e570: jz short L_e575
L_e572: jmp near L_e639
L_e575: call host_msg_show_header
L_e578: call host_msg_show_text
L_e57b: mov ax,0x5ac2
L_e57e: push ax
L_e57f: mov ax,[host_msg_header]
L_e582: add ax,strict word 0x9
L_e585: push ax
L_e586: call crt_strcmp
L_e589: pop bx
L_e58a: pop bx
L_e58b: or_load ax,ax
L_e58d: jnz short L_e5a1
L_e58f: mov bx,[host_msg_header]
L_e593: test byte [bx+0x8],0x4
L_e597: jnz short L_e5a1
L_e599: mov ax,0x52
L_e59c: push ax
L_e59d: call host_msg_set_flag
L_e5a0: pop bx
L_e5a1: cmp word [host_msg_nonstop],0x0
L_e5a6: jz short L_e5b4
L_e5a8: call host_check_ctrl_c
L_e5ab: or_load ax,ax
L_e5ad: jz short L_e617
L_e5af: sub_load ax,ax
L_e5b1: pop si
L_e5b2: pop di
L_e5b3: ret
L_e5b4: call uart_clear_receive_buffer
L_e5b7: push word [0x5d3e]
L_e5bb: call host_put_string
L_e5be: pop bx
L_e5bf: mov di,[0x5d3a]
L_e5c3: call host_msg_is_own_or_sysop
L_e5c6: or_load ax,ax
L_e5c8: jz short L_e5d6
L_e5ca: push word [0x5d40]
L_e5ce: call host_put_string
L_e5d1: pop bx
L_e5d2: mov di,[0x5d3c]
L_e5d6: push word [0x5d42]
L_e5da: call host_put_string
L_e5dd: pop bx
L_e5de: push word [0x5d0e]
L_e5e2: call host_put_string
L_e5e5: pop bx
L_e5e6: push di
L_e5e7: call host_prompt_choice
L_e5ea: pop bx
L_e5eb: mov_load si,ax
L_e5ed: cmp ax,strict word 0x52
L_e5f0: jz short L_e634
L_e5f2: ja short L_e5af
L_e5f4: sub al,0xd
L_e5f6: jz short L_e617
L_e5f8: sub al,0x36
L_e5fa: jz short L_e602
L_e5fc: dec al
L_e5fe: jz short L_e61d
L_e600: jmp short L_e5af
L_e602: mov word [host_msg_nonstop],0x1
L_e608: push word [0x5c9c]
L_e60c: call host_put_string
L_e60f: pop bx
L_e610: mov ax,0x9
L_e613: push ax
L_e614: call ui_tick_delay
L_e617: mov ax,0x1
L_e61a: pop si
L_e61b: pop di
L_e61c: ret
L_e61d: push si
L_e61e: call host_msg_set_flag
L_e621: pop bx
L_e622: push word [0x5bf8]
L_e626: call host_put_string
L_e629: pop bx
L_e62a: mov ax,0x5d4c
L_e62d: push ax
L_e62e: call host_put_string
L_e631: pop bx
L_e632: jmp short L_e617
L_e634: call host_msg_reply
L_e637: jmp short L_e617
L_e639: push word [0x5bc4]
L_e63d: call host_put_string
L_e640: pop bx
L_e641: push word [0x5d2e]
L_e645: call host_put_string
L_e648: pop bx
L_e649: push word [host_msg_number]
L_e64d: call host_send_number
L_e650: pop bx
L_e651: mov ax,0xffff
L_e654: pop si
L_e655: pop di
L_e656: ret

host_msg_menu:
        sub_load ax,ax
L_e659: mov [host_msg_result],ax
L_e65c: mov [host_msg_nonstop],ax
L_e65f: mov [0x5ab6],ax
L_e662: cmp [host_message_count],ax
L_e666: jng short L_e6b7
L_e668: cmp [host_message_base_open],ax
L_e66c: jz short L_e6b7
L_e66e: push word [0x5bf8]
L_e672: call host_put_string
L_e675: pop bx
L_e676: call host_msg_print_count
L_e679: mov ax,0x74be
L_e67c: push ax
L_e67d: call help_resolve
L_e680: pop bx
L_e681: push ax
L_e682: call phone_log_exists
L_e685: pop bx
L_e686: or_load ax,ax
L_e688: jz short L_e69c
L_e68a: sub_load ax,ax
L_e68c: push ax
L_e68d: mov ax,0x74c9
L_e690: push ax
L_e691: call help_resolve
L_e694: pop bx
L_e695: push ax
L_e696: call host_display_file
L_e699: pop bx
L_e69a: jmp short L_e6a3
L_e69c: push word [0x5d38]
L_e6a0: call host_put_string
L_e6a3: pop bx
L_e6a4: push word [0x5d1a]
L_e6a8: call host_read_menu_choice
L_e6ab: pop bx
L_e6ac: mov_load bx,ax
L_e6ae: shl bx,1
L_e6b0: call word near [bx+0x74b4]
L_e6b4: mov [host_msg_result],ax
L_e6b7: cmp word [host_msg_result],0x0
L_e6bc: jnz short L_e6c9
L_e6be: push word [0x5d18]
L_e6c2: call host_put_string
L_e6c5: pop bx
L_e6c6: call host_pause_if_menu_file
L_e6c9: mov word [0x5ab6],0x1
L_e6cf: ret

host_msg_leave:
        mov word [0x5ab6],0x0
L_e6d6: cmp word [host_message_base_open],0x0
L_e6db: jz short L_e6eb
L_e6dd: sub_load ax,ax
L_e6df: push ax
L_e6e0: call host_msg_prompt_header
L_e6e3: pop bx
L_e6e4: or_load ax,ax
L_e6e6: jz short L_e6eb
L_e6e8: call host_msg_enter_text
L_e6eb: mov word [0x5ab6],0x1
L_e6f1: ret

host_msg_check_new_mail:
        mov word [host_msg_number],0x1
L_e6f8: mov al,0x1
L_e6fa: push ax
L_e6fb: call host_msg_next_header
L_e6fe: pop bx
L_e6ff: or_load ax,ax
L_e701: jz short L_e728
L_e703: mov ax,0x5ac2
L_e706: push ax
L_e707: mov ax,0xe77c
L_e70a: push ax
L_e70b: call crt_strcpy
L_e70e: pop bx
L_e70f: pop bx
L_e710: mov word [host_msg_search_mode],0x4
L_e716: call host_msg_find_match
L_e719: or_load ax,ax
L_e71b: jz short L_e728
L_e71d: push word [0x5bcc]
L_e721: call host_put_string
L_e724: pop bx
L_e725: call host_press_any_key
L_e728: ret

host_msg_read_all:
        mov word [host_msg_search_mode],0x0
L_e72f: jmp near host_msg_read_sequential

host_msg_read_mine:
        mov word [host_msg_search_mode],0x4
L_e738: mov ax,0x5ac2
L_e73b: push ax
L_e73c: mov ax,0xe77c
L_e73f: push ax
L_e740: call crt_strcpy
L_e743: pop bx
L_e744: pop bx
L_e745: jmp near host_msg_read_sequential

host_msg_search:
        push word [0x5d1e]
L_e74c: call host_put_string
L_e74f: pop bx
L_e750: mov ax,0x74d4
L_e753: push ax
L_e754: call host_prompt_choice
L_e757: pop bx
L_e758: cmp ax,strict word 0x54
L_e75b: jz short L_e779
L_e75d: ja short L_e7a8
L_e75f: sub al,0x46
L_e761: jz short L_e769
L_e763: sub al,0xd
L_e765: jz short L_e771
L_e767: jmp short L_e7a8
L_e769: mov word [host_msg_search_mode],0x2
L_e76f: jmp short L_e77f
L_e771: mov word [host_msg_search_mode],0x3
L_e777: jmp short L_e77f
L_e779: mov word [host_msg_search_mode],0x1
L_e77f: push word [0x5d20]
L_e783: call host_put_string
L_e786: pop bx
L_e787: sub_load ax,ax
L_e789: push ax
L_e78a: mov cx,0x14
L_e78d: push cx
L_e78e: mov cx,0xe77c
L_e791: push cx
L_e792: call host_read_line
L_e795: add sp,0x6
L_e798: or_load ax,ax
L_e79a: jz short L_e7a8
L_e79c: mov ax,0xe77c
L_e79f: push ax
L_e7a0: call crt_strupr
L_e7a3: pop bx
L_e7a4: call host_msg_read_sequential
L_e7a7: ret
L_e7a8: mov ax,0x1
L_e7ab: ret

host_msg_read_by_number:
        jmp short host_msg_read_by_number_loop
L_e7ae: mov ax,[host_message_count]
L_e7b1: cmp [host_msg_number],ax
L_e7b5: jng short L_e7c4
L_e7b7: push word [0x5d28]
L_e7bb: call host_put_string
L_e7be: pop bx
L_e7bf: call host_msg_print_count
L_e7c2: jmp short host_msg_read_by_number_loop
L_e7c4: mov al,0x1
L_e7c6: push ax
L_e7c7: call host_msg_next_header
L_e7ca: pop bx
L_e7cb: or_load ax,ax
L_e7cd: jz short host_msg_read_by_number_loop
L_e7cf: call host_msg_is_visible
L_e7d2: or_load ax,ax
L_e7d4: jz short host_msg_read_by_number_loop
L_e7d6: sub_load ax,ax
L_e7d8: push ax
L_e7d9: call host_msg_show_current
L_e7dc: pop bx
L_e7dd: or_load ax,ax
L_e7df: jz short L_e7f3

host_msg_read_by_number_loop:
        push word [0x5d34]
L_e7e5: call host_put_string
L_e7e8: pop bx
L_e7e9: call host_prompt_number
L_e7ec: mov [host_msg_number],ax
L_e7ef: or_load ax,ax
L_e7f1: jnz short L_e7ae
L_e7f3: mov ax,0x1
L_e7f6: ret

host_msg_menu_quit:
        mov ax,0x1
L_e7fa: ret

host_msg_read_sequential:
        push word [0x5d0c]
L_e7ff: call host_put_string
L_e802: pop bx
L_e803: call host_prompt_number
L_e806: mov [host_msg_number],ax
L_e809: or_load ax,ax
L_e80b: jnz short L_e813
L_e80d: mov word [host_msg_number],0x1
L_e813: mov ax,[host_message_count]
L_e816: cmp [host_msg_number],ax
L_e81a: jg short L_e85e
L_e81c: mov al,0x1
L_e81e: push ax
L_e81f: call host_msg_next_header
L_e822: pop bx
L_e823: or_load ax,ax
L_e825: jz short L_e85e
L_e827: jmp short L_e853
L_e829: mov bx,[host_msg_header]
L_e82d: mov ax,[bx]
L_e82f: mov [host_msg_number],ax
L_e832: mov word [host_msg_result],0x1
L_e838: mov ax,0x1
L_e83b: push ax
L_e83c: call host_msg_show_current
L_e83f: pop bx
L_e840: or_load ax,ax
L_e842: jz short L_e85a
L_e844: sub_load al,al
L_e846: push ax
L_e847: call host_msg_next_header
L_e84a: pop bx
L_e84b: or_load ax,ax
L_e84d: jz short L_e85a
L_e84f: inc word [host_msg_number]
L_e853: call host_msg_find_match
L_e856: or_load ax,ax
L_e858: jnz short L_e829
L_e85a: mov ax,[host_msg_result]
L_e85d: ret
L_e85e: sub_load ax,ax
L_e860: ret

host_msg_print_count:
        push word [0x5d1c]
L_e865: call host_put_string
L_e868: pop bx
L_e869: push word [host_message_count]
L_e86d: call host_send_number
L_e870: pop bx
L_e871: ret

host_msg_find_match:
        call host_msg_is_visible
L_e875: or_load ax,ax
L_e877: jz short L_e8e4
L_e879: mov ax,[host_msg_search_mode]
L_e87c: or_load ax,ax
L_e87e: jz short L_e8cf
L_e880: dec ax
L_e881: jz short L_e88b
L_e883: dec ax
L_e884: jz short L_e893
L_e886: dec ax
L_e887: jz short L_e89b
L_e889: jmp short L_e8a4
L_e88b: mov ax,[host_msg_header]
L_e88e: add ax,strict word 0x9
L_e891: jmp short L_e8a1
L_e893: mov ax,[host_msg_header]
L_e896: add ax,strict word 0x28
L_e899: jmp short L_e8a1
L_e89b: mov ax,[host_msg_header]
L_e89e: add ax,strict word 0x47
L_e8a1: mov [host_msg_search_field],ax
L_e8a4: cmp word [host_msg_search_mode],0x4
L_e8a9: jnz short L_e8d3
L_e8ab: mov ax,[host_msg_header]
L_e8ae: add ax,strict word 0x9
L_e8b1: mov [host_msg_search_field],ax
L_e8b4: mov bx,[host_msg_header]
L_e8b8: test byte [bx+0x8],0x4
L_e8bc: jnz short L_e8e4
L_e8be: mov ax,0xe77c
L_e8c1: push ax
L_e8c2: push word [host_msg_search_field]
L_e8c6: call crt_strcmp
L_e8c9: pop bx
L_e8ca: pop bx
L_e8cb: or_load ax,ax
L_e8cd: jnz short L_e8e4
L_e8cf: mov ax,0x1
L_e8d2: ret
L_e8d3: mov ax,0xe77c
L_e8d6: push ax
L_e8d7: push word [host_msg_search_field]
L_e8db: call aspect_find_sensitive
L_e8de: pop bx
L_e8df: pop bx
L_e8e0: or_load ax,ax
L_e8e2: jnz short L_e8cf
L_e8e4: sub_load al,al
L_e8e6: push ax
L_e8e7: call host_msg_next_header
L_e8ea: pop bx
L_e8eb: or_load ax,ax
L_e8ed: jnz short host_msg_find_match
L_e8ef: ret

host_msg_next_header:
        push bp
L_e8f1: mov_load bp,sp
L_e8f3: cmp byte [bp+0x4],0x0
L_e8f7: jz short L_e920
L_e8f9: sub_load ax,ax
L_e8fb: push ax
L_e8fc: mov ax,[host_msg_number]
L_e8ff: dec ax
L_e900: cwd
L_e901: mov cl,0x7
L_e903: call crt_lshl_core
L_e906: push dx
L_e907: push ax
L_e908: push word [host_hdr_file]
L_e90c: call crt_fseek
L_e90f: add sp,0x8
L_e912: or_load ax,ax
L_e914: jz short L_e91a
L_e916: sub_load ax,ax
L_e918: jmp short L_e958
L_e91a: mov word [host_msg_buffered],0x0
L_e920: cmp word [host_msg_buffered],0x0
L_e925: jnz short L_e94b
L_e927: push word [host_hdr_file]
L_e92b: mov ax,0x4
L_e92e: push ax
L_e92f: mov ax,0x80
L_e932: push ax
L_e933: push word [transfer_buffer]
L_e937: call crt_fread
L_e93a: mov_load sp,bp
L_e93c: mov [host_msg_buffered],ax
L_e93f: or_load ax,ax
L_e941: jz short L_e916
L_e943: mov ax,[transfer_buffer]
L_e946: mov [host_msg_header],ax
L_e949: jmp short L_e951
L_e94b: add word [host_msg_header],0x80
L_e951: dec word [host_msg_buffered]
L_e955: mov ax,0x1
L_e958: mov_load sp,bp
L_e95a: pop bp
L_e95b: ret

host_msg_is_own_or_sysop:
        mov ax,0x5ac2
L_e95f: push ax
L_e960: mov ax,[host_msg_header]
L_e963: add ax,strict word 0x9
L_e966: push ax
L_e967: call crt_strcmp
L_e96a: pop bx
L_e96b: pop bx
L_e96c: or_load ax,ax
L_e96e: jz short L_e98e
L_e970: mov ax,0x5ac2
L_e973: push ax
L_e974: mov ax,[host_msg_header]
L_e977: add ax,strict word 0x28
L_e97a: push ax
L_e97b: call crt_strcmp
L_e97e: pop bx
L_e97f: pop bx
L_e980: or_load ax,ax
L_e982: jz short L_e98e
L_e984: cmp word [host_sysop_logon],0x0
L_e989: jnz short L_e98e
L_e98b: sub_load ax,ax
L_e98d: ret
L_e98e: mov ax,0x1
L_e991: ret

host_msg_reply:
        mov ax,0x1
L_e995: push ax
L_e996: call host_msg_prompt_header
L_e999: pop bx
L_e99a: or_load ax,ax
L_e99c: jz short L_e9a1
L_e99e: call host_msg_enter_text
L_e9a1: ret

host_msg_set_flag:
        push bp
L_e9a3: mov_load bp,sp
L_e9a5: sub sp,0x4
L_e9a8: push si
L_e9a9: sub_load si,si
L_e9ab: push word [host_hdr_file]
L_e9af: call crt_ftell
L_e9b2: pop bx
L_e9b3: mov [bp-0x4],ax
L_e9b6: mov [bp-0x2],dx
L_e9b9: cmp ax,strict word 0xffff
L_e9bc: jnz short L_e9c2
L_e9be: cmp_load dx,ax
L_e9c0: jz short L_ea21
L_e9c2: sub_load ax,ax
L_e9c4: push ax
L_e9c5: mov ax,[host_msg_number]
L_e9c8: dec ax
L_e9c9: cwd
L_e9ca: mov cl,0x7
L_e9cc: call crt_lshl_core
L_e9cf: push dx
L_e9d0: push ax
L_e9d1: push word [host_hdr_file]
L_e9d5: call crt_fseek
L_e9d8: add sp,0x8
L_e9db: or_load ax,ax
L_e9dd: jnz short L_ea1c
L_e9df: mov dx,[bp+0x4]
L_e9e2: cmp dx,0x44
L_e9e5: jnz short L_e9f1
L_e9e7: mov bx,[host_msg_header]
L_e9eb: or byte [bx+0x8],0x2
L_e9ef: jmp short L_e9fe
L_e9f1: cmp dx,0x52
L_e9f4: jnz short L_e9fe
L_e9f6: mov bx,[host_msg_header]
L_e9fa: or byte [bx+0x8],0x4
L_e9fe: push word [host_hdr_file]
L_ea02: mov ax,0x1
L_ea05: push ax
L_ea06: mov cx,0x80
L_ea09: push cx
L_ea0a: push word [host_msg_header]
L_ea0e: call crt_fwrite
L_ea11: add sp,0x8
L_ea14: dec ax
L_ea15: jz short L_ea24
L_ea17: mov si,0x3
L_ea1a: jmp short L_ea24
L_ea1c: mov si,0x2
L_ea1f: jmp short L_ea24
L_ea21: mov si,0x1
L_ea24: cmp si,0x1
L_ea27: jz short L_ea3c
L_ea29: sub_load ax,ax
L_ea2b: push ax
L_ea2c: push word [bp-0x2]
L_ea2f: push word [bp-0x4]
L_ea32: push word [host_hdr_file]
L_ea36: call crt_fseek
L_ea39: add sp,0x8
L_ea3c: or_load si,si
L_ea3e: jz short L_ea61
L_ea40: push word [0x5bc4]
L_ea44: call host_put_string
L_ea47: pop bx
L_ea48: push si
L_ea49: call host_send_number
L_ea4c: pop bx
L_ea4d: push word [0x5d22]
L_ea51: call host_put_string
L_ea54: pop bx
L_ea55: push word [host_msg_number]
L_ea59: call host_send_number
L_ea5c: pop bx
L_ea5d: sub_load ax,ax
L_ea5f: jmp short L_ea64
L_ea61: mov ax,0x1
L_ea64: pop si
L_ea65: mov_load sp,bp
L_ea67: pop bp
L_ea68: ret

host_msg_show_header:
        push word [0x5bf6]
L_ea6d: call host_put_string
L_ea70: pop bx
L_ea71: push word [0x5d10]
L_ea75: call host_put_string
L_ea78: pop bx
L_ea79: mov bx,[host_msg_header]
L_ea7d: push word [bx]
L_ea7f: call host_send_number
L_ea82: pop bx
L_ea83: mov ax,0x74d9
L_ea86: push ax
L_ea87: call host_put_string
L_ea8a: pop bx
L_ea8b: mov bx,[host_msg_header]
L_ea8f: test byte [bx+0x8],0x2
L_ea93: jz short L_ea9b
L_ea95: push word [0x5d04]
L_ea99: jmp short L_eaaa
L_ea9b: test byte [bx+0x8],0x1
L_ea9f: jz short L_eaa6
L_eaa1: mov ax,[0x5d08]
L_eaa4: jmp short L_eaa9
L_eaa6: mov ax,[0x5d0a]
L_eaa9: push ax
L_eaaa: call host_put_string
L_eaad: pop bx
L_eaae: mov ax,0x5d66
L_eab1: push ax
L_eab2: call host_put_string
L_eab5: pop bx
L_eab6: mov ax,[host_msg_header]
L_eab9: add ax,strict word 0x6c
L_eabc: push ax
L_eabd: call host_put_string
L_eac0: pop bx
L_eac1: mov ax,0x5d6e
L_eac4: push ax
L_eac5: call host_put_string
L_eac8: pop bx
L_eac9: mov bx,[host_msg_header]
L_eacd: mov byte [bx+0x7a],0x0
L_ead1: mov ax,[host_msg_header]
L_ead4: add ax,strict word 0x75
L_ead7: push ax
L_ead8: call host_put_string
L_eadb: pop bx
L_eadc: mov bx,[host_msg_header]
L_eae0: mov byte [bx+0x7a],0x3b
L_eae4: mov ax,0x29
L_eae7: push ax
L_eae8: call host_put_char
L_eaeb: pop bx
L_eaec: push word [0x5d12]
L_eaf0: call host_put_string
L_eaf3: pop bx
L_eaf4: mov ax,[host_msg_header]
L_eaf7: add ax,strict word 0x28
L_eafa: push ax
L_eafb: call host_put_string
L_eafe: pop bx
L_eaff: push word [0x5d14]
L_eb03: call host_put_string
L_eb06: pop bx
L_eb07: mov ax,[host_msg_header]
L_eb0a: add ax,strict word 0x9
L_eb0d: push ax
L_eb0e: call host_put_string
L_eb11: pop bx
L_eb12: mov bx,[host_msg_header]
L_eb16: test byte [bx+0x8],0x4
L_eb1a: jz short L_eb24
L_eb1c: push word [0x5d06]
L_eb20: call host_put_string
L_eb23: pop bx
L_eb24: push word [0x5d16]
L_eb28: call host_put_string
L_eb2b: pop bx
L_eb2c: mov ax,[host_msg_header]
L_eb2f: add ax,strict word 0x47
L_eb32: push ax
L_eb33: call host_put_string
L_eb36: pop bx
L_eb37: jmp near host_send_crlf

host_msg_enter_text:
        push bp
L_eb3b: mov_load bp,sp
L_eb3d: sub sp,0x10
L_eb40: push di
L_eb41: push si
L_eb42: mov word [bp-0x10],0x0
L_eb47: mov word [bp-0xa],0x2910
L_eb4c: mov ax,[host_caller_width]
L_eb4f: sub ax,strict word 0xf
L_eb52: mov [bp-0x8],ax
L_eb55: mov ax,[host_msg_text_buf]
L_eb58: mov [bp-0x6],ax
L_eb5b: mov [bp-0xc],ax
L_eb5e: mov_load bx,ax
L_eb60: mov byte [bx],0x0
L_eb63: mov word [bp-0xe],0x3f
L_eb68: mov ax,0xa
L_eb6b: push ax
L_eb6c: mov ax,0xe414
L_eb6f: push ax
L_eb70: inc word [bp-0x10]
L_eb73: push word [bp-0x10]
L_eb76: call crt_itoa
L_eb79: add sp,0x6
L_eb7c: push ax
L_eb7d: mov ax,0x74e7
L_eb80: push ax
L_eb81: mov ax,0x74dd
L_eb84: push ax
L_eb85: call crt_sprintf
L_eb88: add sp,0x6
L_eb8b: mov ax,0x74dd
L_eb8e: push ax
L_eb8f: call host_put_string
L_eb92: pop bx
L_eb93: push word [bp-0x6]
L_eb96: call host_put_string
L_eb99: pop bx
L_eb9a: mov word [bp-0x4],0x0
L_eb9f: mov si,[bp-0x4]
L_eba2: cmp [bp-0x8],si
L_eba5: jng short L_ebdc
L_eba7: dec word [bp-0xa]
L_ebaa: call host_get_key
L_ebad: mov [bp-0x2],ax
L_ebb0: cmp ax,strict word 0xd
L_ebb3: jz short L_ec19
L_ebb5: cmp word [bp-0xa],0x0
L_ebb9: jz short L_ec19
L_ebbb: cmp ax,strict word 0x8
L_ebbe: jnz short L_ebf2
L_ebc0: inc word [bp-0xa]
L_ebc3: mov ax,[bp-0x6]
L_ebc6: cmp [bp-0xc],ax
L_ebc9: jna short L_ebe1
L_ebcb: dec si
L_ebcc: dec si
L_ebcd: dec word [bp-0xc]
L_ebd0: inc word [bp-0xa]
L_ebd3: push word [0x5bd2]
L_ebd7: call host_put_string
L_ebda: jmp short L_ec12
L_ebdc: mov di,[bp-0xc]
L_ebdf: jmp short L_ec24
L_ebe1: dec si
L_ebe2: cmp word [host_local_session],0x0
L_ebe7: jnz short L_ec16
L_ebe9: mov ax,0x7
L_ebec: push ax
L_ebed: call uart_transmit_byte
L_ebf0: jmp short L_ec16
L_ebf2: cmp ax,strict word 0x7
L_ebf5: jc short L_ec15
L_ebf7: cmp ax,strict word 0x7e
L_ebfa: ja short L_ec15
L_ebfc: cmp ax,strict word 0xa
L_ebff: jz short L_ec15
L_ec01: mov al,[bp-0x2]
L_ec04: mov bx,[bp-0xc]
L_ec07: inc word [bp-0xc]
L_ec0a: mov [bx],al
L_ec0c: push word [bp-0x2]
L_ec0f: call host_put_char
L_ec12: pop bx
L_ec13: jmp short L_ec16
L_ec15: dec si
L_ec16: inc si
L_ec17: jmp short L_eba2
L_ec19: mov di,[bp-0xc]
L_ec1c: inc di
L_ec1d: mov byte [di-0x1],0xd
L_ec21: mov byte [di],0x0
L_ec24: mov ax,[bp-0x6]
L_ec27: sub_load ax,di
L_ec29: inc ax
L_ec2a: jnz short L_ec2f
L_ec2c: jmp near L_ecb4
L_ec2f: cmp word [bp-0xa],0x0
L_ec33: jz short L_ecb4
L_ec35: cmp si,[bp-0x8]
L_ec38: jnz short L_eca2
L_ec3a: mov byte [di],0x0
L_ec3d: lea ax,[di-0x1]
L_ec40: mov [bp-0x2],ax
L_ec43: sub_load si,si
L_ec45: mov [bp-0xc],di
L_ec48: jmp short L_ec56
L_ec4a: mov ax,[bp-0x2]
L_ec4d: cmp [bp-0x6],ax
L_ec50: jnc short L_ec65
L_ec52: dec word [bp-0x2]
L_ec55: inc si
L_ec56: mov bx,[bp-0x2]
L_ec59: mov al,[bx]
L_ec5b: cbw
L_ec5c: push ax
L_ec5d: call host_msg_is_wrap_char
L_ec60: pop bx
L_ec61: or_load ax,ax
L_ec63: jz short L_ec4a
L_ec65: mov ax,[bp-0x2]
L_ec68: cmp [bp-0x6],ax
L_ec6b: jnc short L_ec97
L_ec6d: mov [bp-0x4],si
L_ec70: jmp short L_ec7a
L_ec72: push word [0x5bd2]
L_ec76: call host_put_string
L_ec79: pop bx
L_ec7a: mov_load ax,si
L_ec7c: dec si
L_ec7d: or_load ax,ax
L_ec7f: jnz short L_ec72
L_ec81: mov ax,[bp-0x2]
L_ec84: inc ax
L_ec85: mov [bp-0x6],ax
L_ec88: mov ax,[host_caller_width]
L_ec8b: sub ax,[bp-0x4]
L_ec8e: sub ax,strict word 0xf
L_ec91: mov [bp-0x8],ax
L_ec94: jmp near L_ed5c
L_ec97: mov ax,[bp-0xc]
L_ec9a: mov [bp-0x6],ax
L_ec9d: mov ax,[host_caller_width]
L_eca0: jmp short L_ec8e
L_eca2: mov [bp-0x6],di
L_eca5: mov ax,[host_caller_width]
L_eca8: sub ax,strict word 0xf
L_ecab: mov [bp-0x8],ax
L_ecae: mov [bp-0xc],di
L_ecb1: jmp near L_ed5c
L_ecb4: dec word [bp-0x10]
L_ecb7: mov ax,0x290f
L_ecba: inc word [bp-0xa]
L_ecbd: sub ax,[bp-0xa]
L_ecc0: mov [host_msg_text_len],ax
L_ecc3: or_load ax,ax
L_ecc5: jnl short L_eccd
L_ecc7: mov word [host_msg_text_len],0x0
L_eccd: dec di
L_ecce: mov byte [di],0x0
L_ecd1: call host_send_crlf
L_ecd4: mov [bp-0xc],di
L_ecd7: cmp word [host_msg_text_len],0x0
L_ecdc: jng short L_eceb
L_ecde: push word [0x5d36]
L_ece2: call host_put_string
L_ece5: pop bx
L_ece6: mov si,0x5d74
L_ece9: jmp short L_ecfc
L_eceb: call host_send_crlf
L_ecee: mov ax,[0x5d36]
L_ecf1: add ax,strict word 0x9
L_ecf4: push ax
L_ecf5: call host_put_string
L_ecf8: pop bx
L_ecf9: mov si,0x5d7a
L_ecfc: push si
L_ecfd: call host_prompt_choice
L_ed00: pop bx
L_ed01: mov_load di,ax
L_ed03: call host_send_crlf
L_ed06: cmp di,0x53
L_ed09: jz short L_ed54
L_ed0b: cmp di,0x43
L_ed0e: jnz short L_ed26
L_ed10: mov [bp-0xe],di
L_ed13: cmp word [bp-0xa],0x1
L_ed17: jg short L_ed5c
L_ed19: call host_send_crlf
L_ed1c: push word [0x5d30]
L_ed20: call host_put_string
L_ed23: pop bx
L_ed24: jmp short L_ecd7
L_ed26: cmp di,0x44
L_ed29: jnz short L_ed33
L_ed2b: call host_send_crlf
L_ed2e: call host_msg_show_text
L_ed31: jmp short L_ecd7
L_ed33: mov [bp-0xe],di
L_ed36: cmp word [bp-0xa],0x2910
L_ed3b: jnl short L_ed5c
L_ed3d: push word [0x5d32]
L_ed41: call host_put_string
L_ed44: pop bx
L_ed45: push word [0x5bfa]
L_ed49: call host_prompt_choice
L_ed4c: pop bx
L_ed4d: cmp ax,strict word 0x59
L_ed50: jnz short L_ecd7
L_ed52: jmp short L_ed5c
L_ed54: call host_msg_save_new
L_ed57: mov word [bp-0xe],0x41
L_ed5c: cmp word [bp-0xe],0x41
L_ed60: jz short L_ed65
L_ed62: jmp near L_eb68
L_ed65: mov ax,0x290f
L_ed68: sub ax,[bp-0xa]
L_ed6b: mov [host_msg_text_len],ax
L_ed6e: or_load ax,ax
L_ed70: jnl short L_ed78
L_ed72: mov word [host_msg_text_len],0x0
L_ed78: pop si
L_ed79: pop di
L_ed7a: mov_load sp,bp
L_ed7c: pop bp
L_ed7d: ret

host_msg_prompt_header:
        push bp
L_ed7f: mov_load bp,sp
L_ed81: push di
L_ed82: push si
L_ed83: mov ax,0x80
L_ed86: push ax
L_ed87: sub_load ax,ax
L_ed89: push ax
L_ed8a: mov cx,0xe6f4
L_ed8d: push cx
L_ed8e: call aspect_string_fill
L_ed91: add sp,0x6
L_ed94: call uart_clear_receive_buffer
L_ed97: sub_load di,di
L_ed99: mov si,0x4e
L_ed9c: cmp si,0x59
L_ed9f: jnz short L_eda4
L_eda1: jmp near L_eecb
L_eda4: cmp word [bp+0x4],0x1
L_eda8: sbb_load ax,ax
L_edaa: neg ax
L_edac: or_load ax,di
L_edae: jz short L_edfd
L_edb0: call host_send_crlf
L_edb3: push word [0x5d14]
L_edb7: call host_put_string
L_edba: pop bx
L_edbb: sub_load ax,ax
L_edbd: push ax
L_edbe: mov cx,0x1e
L_edc1: push cx
L_edc2: mov cx,0xe6fd
L_edc5: push cx
L_edc6: call host_read_line
L_edc9: add sp,0x6
L_edcc: or_load ax,ax
L_edce: jnz short L_edd3
L_edd0: jmp near L_eec7
L_edd3: mov ax,0xe6fd
L_edd6: push ax
L_edd7: call crt_strupr
L_edda: pop bx
L_eddb: push word [0x5d16]
L_eddf: call host_put_string
L_ede2: pop bx
L_ede3: sub_load ax,ax
L_ede5: push ax
L_ede6: mov ax,0x1d
L_ede9: push ax
L_edea: mov ax,0xe73b
L_eded: push ax
L_edee: call host_read_line
L_edf1: add sp,0x6
L_edf4: mov ax,0xe73b
L_edf7: push ax
L_edf8: call crt_strupr
L_edfb: jmp short L_ee2b
L_edfd: mov ax,[host_msg_header]
L_ee00: add ax,strict word 0x28
L_ee03: push ax
L_ee04: mov ax,0xe6fd
L_ee07: push ax
L_ee08: call crt_strcpy
L_ee0b: pop bx
L_ee0c: pop bx
L_ee0d: push word [host_msg_number]
L_ee11: mov ax,0x74ef
L_ee14: push ax
L_ee15: mov ax,0xe73b
L_ee18: push ax
L_ee19: call crt_sprintf
L_ee1c: add sp,0x6
L_ee1f: call host_msg_strip_reply_prefix
L_ee22: push ax
L_ee23: mov ax,0xe73b
L_ee26: push ax
L_ee27: call crt_strcat
L_ee2a: pop bx
L_ee2b: pop bx
L_ee2c: mov di,0x1
L_ee2f: call host_send_crlf
L_ee32: push word [0x5d24]
L_ee36: call host_put_string
L_ee39: pop bx
L_ee3a: push word [0x5bfc]
L_ee3e: call host_prompt_choice
L_ee41: pop bx
L_ee42: mov_load si,ax
L_ee44: cmp si,0x59
L_ee47: jnz short L_ee50
L_ee49: mov byte [host_msg_new_private],0x1
L_ee4e: jmp short L_ee5a
L_ee50: cmp si,0x51
L_ee53: jz short L_eec7
L_ee55: mov byte [host_msg_new_private],0x0
L_ee5a: call host_send_crlf
L_ee5d: push word [0x5d14]
L_ee61: call host_put_string
L_ee64: pop bx
L_ee65: mov ax,0xe6fd
L_ee68: push ax
L_ee69: call host_put_string
L_ee6c: pop bx
L_ee6d: push word [0x5d12]
L_ee71: call host_put_string
L_ee74: pop bx
L_ee75: mov ax,0x5ac2
L_ee78: push ax
L_ee79: call host_put_string
L_ee7c: pop bx
L_ee7d: push word [0x5d16]
L_ee81: call host_put_string
L_ee84: pop bx
L_ee85: mov ax,0xe73b
L_ee88: push ax
L_ee89: call host_put_string
L_ee8c: pop bx
L_ee8d: call host_send_crlf
L_ee90: cmp byte [host_msg_new_private],0x0
L_ee95: jz short L_eea2
L_ee97: call host_send_crlf
L_ee9a: push word [0x5d08]
L_ee9e: call host_put_string
L_eea1: pop bx
L_eea2: push word [0x5ba8]
L_eea6: call host_put_string
L_eea9: pop bx
L_eeaa: push word [0x5bac]
L_eeae: call host_put_string
L_eeb1: pop bx
L_eeb2: push word [0x5bfc]
L_eeb6: call host_prompt_choice
L_eeb9: pop bx
L_eeba: mov_load si,ax
L_eebc: call host_send_crlf
L_eebf: cmp si,0x51
L_eec2: jz short L_eec7
L_eec4: jmp near L_ed9c
L_eec7: sub_load ax,ax
L_eec9: jmp short L_eece
L_eecb: mov ax,0x1
L_eece: pop si
L_eecf: pop di
L_eed0: mov_load sp,bp
L_eed2: pop bp
L_eed3: ret

host_msg_strip_reply_prefix:
        push si
L_eed5: mov si,[host_msg_header]
L_eed9: add si,0x47
L_eedc: mov_load ax,si
L_eede: inc si
L_eedf: mov_load bx,ax
L_eee1: cmp byte [bx],0x28
L_eee4: jnz short L_ef0e
L_eee6: lodsb
L_eee7: cmp al,0x31
L_eee9: jl short L_ef0e
L_eeeb: cmp al,0x39
L_eeed: jg short L_ef0e
L_eeef: jmp short L_eef7
L_eef1: cmp byte [si],0x29
L_eef4: jz short L_eefc
L_eef6: inc si
L_eef7: cmp byte [si],0x0
L_eefa: jnz short L_eef1
L_eefc: inc si
L_eefd: cmp byte [si-0x1],0x29
L_ef01: jnz short L_ef0e
L_ef03: inc si
L_ef04: cmp byte [si-0x1],0x2d
L_ef08: jnz short L_ef0e
L_ef0a: mov_load ax,si
L_ef0c: pop si
L_ef0d: ret
L_ef0e: mov ax,[host_msg_header]
L_ef11: add ax,strict word 0x47
L_ef14: pop si
L_ef15: ret

host_msg_is_wrap_char:
        push bp
L_ef17: mov_load bp,sp
L_ef19: push word [bp+0x4]
L_ef1c: mov ax,0x74f5
L_ef1f: push ax
L_ef20: call crt_strchr
L_ef23: pop bx
L_ef24: pop bx
L_ef25: or_load ax,ax
L_ef27: jz short L_ef2e
L_ef29: mov ax,0x1
L_ef2c: jmp short L_ef30
L_ef2e: sub_load ax,ax
L_ef30: mov_load sp,bp
L_ef32: pop bp
L_ef33: ret

host_msg_save_new:
        push bp
L_ef35: mov_load bp,sp
L_ef37: sub sp,0x4
L_ef3a: push si
L_ef3b: push word [0x5d26]
L_ef3f: call host_put_string
L_ef42: pop bx
L_ef43: push word [host_hdr_file]
L_ef47: call crt_ftell
L_ef4a: pop bx
L_ef4b: mov [bp-0x4],ax
L_ef4e: mov [bp-0x2],dx
L_ef51: mov ax,0x2
L_ef54: push ax
L_ef55: sub_load cx,cx
L_ef57: push cx
L_ef58: push cx
L_ef59: push word [host_hdr_file]
L_ef5d: call crt_fseek
L_ef60: add sp,0x8
L_ef63: mov ax,0x2
L_ef66: push ax
L_ef67: sub_load ax,ax
L_ef69: push ax
L_ef6a: push ax
L_ef6b: push word [host_msg_file]
L_ef6f: call crt_fseek
L_ef72: add sp,0x8
L_ef75: mov ax,[host_message_count]
L_ef78: inc ax
L_ef79: mov [host_msg_new_header],ax
L_ef7c: mov al,[host_msg_new_private]
L_ef7f: mov [host_msg_new_header+8],al
L_ef82: push word [host_msg_file]
L_ef86: call crt_ftell
L_ef89: pop bx
L_ef8a: mov [host_msg_new_header+2],ax
L_ef8d: mov [host_msg_new_header+4],dx
L_ef91: mov ax,[host_msg_text_len]
L_ef94: mov [host_msg_new_header+6],ax
L_ef97: call directory_accounting_date_original
L_ef9a: push ax
L_ef9b: mov ax,0xe760
L_ef9e: push ax
L_ef9f: call crt_strcpy
L_efa2: pop bx
L_efa3: pop bx
L_efa4: mov ax,0x1
L_efa7: push ax
L_efa8: call aspect_clock_time_format
L_efab: pop bx
L_efac: push ax
L_efad: mov ax,0xe769
L_efb0: push ax
L_efb1: call crt_strcpy
L_efb4: pop bx
L_efb5: pop bx
L_efb6: mov ax,0x5ac2
L_efb9: push ax
L_efba: mov ax,0xe71c
L_efbd: push ax
L_efbe: call crt_strcpy
L_efc1: pop bx
L_efc2: pop bx
L_efc3: push word [host_hdr_file]
L_efc7: mov ax,0x1
L_efca: push ax
L_efcb: mov ax,0x80
L_efce: push ax
L_efcf: mov ax,0xe6f4
L_efd2: push ax
L_efd3: call crt_fwrite
L_efd6: add sp,0x8
L_efd9: mov_load si,ax
L_efdb: sub_load ax,ax
L_efdd: push ax
L_efde: push word [bp-0x2]
L_efe1: push word [bp-0x4]
L_efe4: push word [host_hdr_file]
L_efe8: call crt_fseek
L_efeb: add sp,0x8
L_efee: dec si
L_efef: jnz short L_f064
L_eff1: inc word [host_message_count]
L_eff5: push word [host_msg_file]
L_eff9: mov ax,0x1
L_effc: push ax
L_effd: push word [host_msg_text_len]
L_f001: push word [host_msg_text_buf]
L_f005: call crt_fwrite
L_f008: add sp,0x8
L_f00b: dec ax
L_f00c: jnz short L_f01b
L_f00e: mov ax,0xa
L_f011: push ax
L_f012: call host_log_event
L_f015: pop bx
L_f016: mov ax,0x1
L_f019: jmp short L_f066
L_f01b: mov ax,0x1
L_f01e: push ax
L_f01f: mov ax,0xff80
L_f022: sub_load dx,dx
L_f024: push dx
L_f025: push ax
L_f026: push word [host_hdr_file]
L_f02a: call crt_fseek
L_f02d: add sp,0x8
L_f030: mov word [host_msg_new_header+6],0x0
L_f036: or byte [host_msg_new_header+8],0x2
L_f03b: push word [host_hdr_file]
L_f03f: mov ax,0x1
L_f042: push ax
L_f043: mov ax,0x80
L_f046: push ax
L_f047: mov ax,0xe6f4
L_f04a: push ax
L_f04b: call crt_fwrite
L_f04e: add sp,0x8
L_f051: sub_load ax,ax
L_f053: push ax
L_f054: push word [bp-0x2]
L_f057: push word [bp-0x4]
L_f05a: push word [host_hdr_file]
L_f05e: call crt_fseek
L_f061: add sp,0x8
L_f064: sub_load ax,ax
L_f066: pop si
L_f067: mov_load sp,bp
L_f069: pop bp
L_f06a: ret

host_msg_show_text:
        push bp
L_f06c: mov_load bp,sp
L_f06e: sub sp,0xc
L_f071: push di
L_f072: push si
L_f073: call host_send_crlf
L_f076: mov word [bp-0xc],0x4
L_f07b: mov word [bp-0x8],0x0
L_f080: mov ax,[bp-0x8]
L_f083: mov [bp-0x6],ax
L_f086: mov_load si,ax
L_f088: mov_load bx,ax
L_f08a: add bx,[host_caller_width]
L_f08e: dec bx
L_f08f: dec bx
L_f090: cmp bx,[host_msg_text_len]
L_f094: jng short L_f09a
L_f096: mov bx,[host_msg_text_len]
L_f09a: mov word [bp-0x4],0x0
L_f09f: mov [bp-0xa],bx
L_f0a2: jmp short L_f0c3
L_f0a4: mov bx,[host_msg_text_buf]
L_f0a8: mov al,[bx+si]
L_f0aa: cbw
L_f0ab: mov [bp-0x4],ax
L_f0ae: cmp ax,strict word 0xd
L_f0b1: jz short L_f0cd
L_f0b3: push ax
L_f0b4: call host_msg_is_wrap_char
L_f0b7: pop bx
L_f0b8: or_load ax,ax
L_f0ba: jz short L_f0c2
L_f0bc: lea ax,[si+0x1]
L_f0bf: mov [bp-0x6],ax
L_f0c2: inc si
L_f0c3: cmp [bp-0xa],si
L_f0c6: jnl short L_f0a4
L_f0c8: mov di,[bp-0x6]
L_f0cb: jmp short L_f0d0
L_f0cd: lea di,[si+0x1]
L_f0d0: cmp [bp-0x8],si
L_f0d3: jnz short L_f0d8
L_f0d5: jmp near L_f169
L_f0d8: cmp [host_msg_text_len],si
L_f0dc: jl short L_f0e3
L_f0de: cmp [bp-0x8],di
L_f0e1: jnz short L_f0e6
L_f0e3: lea di,[si-0x1]
L_f0e6: mov word [bp-0x2],0x0
L_f0eb: cmp word [bp-0x4],0xd
L_f0ef: jz short L_f0f6
L_f0f1: mov word [bp-0x2],0x1
L_f0f6: mov bx,[host_msg_text_buf]
L_f0fa: mov al,[bx+di]
L_f0fc: cbw
L_f0fd: mov [bp-0x4],ax
L_f100: inc word [bp-0xc]
L_f103: cmp word [bp-0xc],0x17
L_f107: jnz short L_f11d
L_f109: mov word [bp-0xc],0x0
L_f10e: cmp word [host_msg_nonstop],0x0
L_f113: jnz short L_f11d
L_f115: call host_more_prompt
L_f118: cmp ax,strict word 0x3
L_f11b: jz short L_f169
L_f11d: mov bx,[host_msg_text_buf]
L_f121: mov byte [bx+di],0x0
L_f124: mov ax,[bp-0x8]
L_f127: add ax,[host_msg_text_buf]
L_f12b: push ax
L_f12c: call host_put_string
L_f12f: pop bx
L_f130: mov al,[bp-0x4]
L_f133: mov bx,[host_msg_text_buf]
L_f137: mov [bx+di],al
L_f139: cmp word [bp-0x2],0x0
L_f13d: jz short L_f147
L_f13f: mov ax,0xd
L_f142: push ax
L_f143: call host_put_char
L_f146: pop bx
L_f147: mov ax,0xa
L_f14a: push ax
L_f14b: call host_put_char
L_f14e: pop bx
L_f14f: cmp word [bp-0x4],0xa
L_f153: jnz short L_f156
L_f155: inc di
L_f156: mov [bp-0x8],di
L_f159: cmp si,[host_msg_text_len]
L_f15d: jg short L_f169
L_f15f: call host_check_ctrl_c
L_f162: or_load ax,ax
L_f164: jnz short L_f169
L_f166: jmp near L_f080
L_f169: call host_send_crlf
L_f16c: pop si
L_f16d: pop di
L_f16e: mov_load sp,bp
L_f170: pop bp
L_f171: ret

host_msg_is_visible:
        mov bx,[host_msg_header]
L_f176: test byte [bx+0x8],0x2
L_f17a: jnz short L_f18d
L_f17c: test byte [bx+0x8],0x1
L_f180: jz short L_f189
L_f182: call host_msg_is_own_or_sysop
L_f185: or_load ax,ax
L_f187: jz short L_f18d
L_f189: mov ax,0x1
L_f18c: ret
L_f18d: sub_load ax,ax
L_f18f: ret
; bytes REA does not decode as code
L_f190: db 0xc3,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
