; Recovered PCPlus 2.01 overlay 4: ranges no named module covers yet.
; Not original source: an exact, editable re-expression of original PCPlus 2.01
; bytes (SHA-256 6401ccfddaf3aa5fe923ddeb5a76423b9216880dff6be2891e38ffcce8716904). Each SECTION holds one range at its original address;
; the flat output is the ranges concatenated. Calls between sections use labels;
; ext_XXXX are unnamed services outside every range.
BITS 16
CPU 8086
%define screen_viewport_refresh 0x2fb8
%define sound_beep 0x376d
%define ui_window_save 0x3fc7
%define ui_window_restore 0x4015
%define ui_error_message 0x427f
%define meta_editor_inverse 0x4a04
%define aspect_console_wait_second 0x6bb6
%define ui_write_string 0x6bf0
%define cursor_shape_show 0x6dca
%define cursor_shape_hide 0x6e5a
%define screen_cursor_pack 0x6e66
%define ui_printf 0x75e8
%define program_get_ds 0x76b0
%define ui_draw_label_table 0x780e
%define dial_read_key 0x7878
%define dial_edit_number 0x7880
%define aspect_serial_upper_byte 0x8252
%define crt_strcpy 0x8268
%define aspect_string_fill 0x9736
%define dial_marked_entries 0xcf63
%define dial_single_entry 0xcf6f
%define directory_load_alternate 0xcf87
%define directory_revise_entry 0xcf93
%define directory_ask_entry_number 0xcf9f
%define directory_erase_selected 0xcfab
%define directory_dialing_codes_window 0xcfb7
%define directory_print_listing 0xcfc3
%define directory_entry_note_edit 0xcfcf
%define directory_sort_dialog 0xcfdb
%define directory_apply_dialed_entry 0xd96d
%define directory_browse_key_dial 0xda3e
%define directory_browse_key_manual 0xda44
%define directory_browse_return 0xda4a
%define aspect_find_insensitive 0xdcdb
%define directory_cache_load_entry 0xddb6
%define mouse_scale_x 0x2068 ; DS global
%define help_context 0x397a ; DS global
%define aspect_from_dial_directory 0x4afe ; DS global
%define directory_rows_per_page 0x6f4a ; DS global
%define directory_page_count 0x6f4c ; DS global
%define directory_marked_count 0x6f50 ; DS global
%define directory_view_mode 0x6f52 ; DS global
%define directory_selected_entry 0x6f54 ; DS global
%define directory_selected_row 0x6f56 ; DS global
%define screen_rows 0x7a74 ; DS global
%define directory_local_segment 0xe64e ; DS global
%define directory_current_record 0xe650 ; DS global
%include "encodings.inc"
%include "lift.inc"

SECTION rd4d0 start=0 vstart=0xd4d0

directory_browse_dialog:
        push bp
L_d4d1: mov_load bp,sp
L_d4d3: sub sp,0xe
L_d4d6: sub_load ax,ax
L_d4d8: mov [bp-0xa],ax
L_d4db: mov [aspect_from_dial_directory],ax
L_d4de: cmp word [screen_rows],0x23
L_d4e3: jng short L_d4ea
L_d4e5: call directory_layout_tall_screen
L_d4e8: jmp short L_d4ed
L_d4ea: call directory_layout_25_rows
L_d4ed: call cursor_shape_hide
L_d4f0: mov word [help_context],0x7
L_d4f6: call program_get_ds
L_d4f9: mov [directory_local_segment],ax
L_d4fc: mov ax,[directory_rows_per_page]
L_d4ff: mov_load cx,ax
L_d501: add ax,[directory_selected_entry]
L_d505: dec ax
L_d506: cwd
L_d507: idiv cx
L_d509: mov [bp-0xc],ax
L_d50c: mov ax,[directory_selected_entry]
L_d50f: cwd
L_d510: idiv cx
L_d512: mov [directory_selected_row],dx
L_d516: or_load dx,dx
L_d518: jnz short L_d51e
L_d51a: mov [directory_selected_row],cx
L_d51e: mov ax,0x6fca
L_d521: push ax
L_d522: call ui_window_save
L_d525: pop bx
L_d526: mov [bp-0x4],ax
L_d529: mov [bp-0x2],dx
L_d52c: mov ax,0x302
L_d52f: push ax
L_d530: push word [0x1f7a]
L_d534: mov bx,[directory_view_mode]
L_d538: shl bx,1
L_d53a: push word [bx+0x678e]
L_d53e: call ui_write_string
L_d541: mov ax,0x6798
L_d544: push ax
L_d545: call ui_draw_label_table
L_d548: push word [directory_selected_row]
L_d54c: push word [bp-0xc]
L_d54f: call directory_draw_page
L_d552: pop bx
L_d553: pop bx
L_d554: mov ax,[bp-0xc]
L_d557: dec ax
L_d558: imul word [directory_rows_per_page]
L_d55c: add ax,[directory_selected_row]
L_d560: mov [directory_selected_entry],ax
L_d563: push word [0xe480]
L_d567: mov ax,0xb
L_d56a: push ax
L_d56b: call screen_cursor_pack
L_d56e: call cursor_shape_show
L_d571: mov word [0x7a50],0x2710
L_d577: call dial_read_key
L_d57a: push ax
L_d57b: call aspect_serial_upper_byte
L_d57e: pop bx
L_d57f: mov [bp-0xe],ax
L_d582: mov ax,[mouse_scale_x]
L_d585: mov [0x7a50],ax
L_d588: call cursor_shape_hide
L_d58b: mov ax,[bp-0xe]
L_d58e: sub ax,strict word 0x9
L_d591: jnz short L_d596
L_d593: jmp near L_d718
L_d596: sub ax,strict word 0x4
L_d599: jnz short L_d59e
L_d59b: jmp near L_d900
L_d59e: sub ax,strict word 0xe
L_d5a1: jnz short L_d5a6
L_d5a3: jmp near L_d649
L_d5a6: sub ax,strict word 0x5
L_d5a9: jnz short L_d5ae
L_d5ab: jmp near L_d6e7
L_d5ae: sub ax,strict word 0xf
L_d5b1: jnz short L_d5b6
L_d5b3: jmp near L_d847
L_d5b6: sub ax,strict word 0x12
L_d5b9: jnz short L_d5be
L_d5bb: jmp near L_d7ce
L_d5be: dec ax
L_d5bf: dec ax
L_d5c0: jnz short L_d5c5
L_d5c2: jmp near L_d767
L_d5c5: dec ax
L_d5c6: jnz short L_d5cb
L_d5c8: jmp near L_d900
L_d5cb: dec ax
L_d5cc: jnz short L_d5d1
L_d5ce: jmp near L_d88e
L_d5d1: dec ax
L_d5d2: jnz short L_d5d7
L_d5d4: jmp near L_d847
L_d5d7: dec ax
L_d5d8: jnz short L_d5dd
L_d5da: jmp near L_d898
L_d5dd: sub ax,strict word 0x3
L_d5e0: jnz short L_d5e5
L_d5e2: jmp near L_d7c3
L_d5e5: dec ax
L_d5e6: dec ax
L_d5e7: jnz short L_d5ec
L_d5e9: jmp near L_d89d
L_d5ec: dec ax
L_d5ed: jnz short L_d5f2
L_d5ef: jmp near L_d900
L_d5f2: dec ax
L_d5f3: jnz short L_d5f8
L_d5f5: jmp near L_d847
L_d5f8: dec ax
L_d5f9: dec ax
L_d5fa: jnz short L_d5ff
L_d5fc: jmp near L_d8a3
L_d5ff: dec ax
L_d600: dec ax
L_d601: jnz short L_d606
L_d603: jmp near L_d830
L_d606: dec ax
L_d607: jnz short L_d60c
L_d609: jmp near L_d7ac
L_d60c: dec ax
L_d60d: jnz short L_d612
L_d60f: jmp near L_d781
L_d612: sub ax,strict word 0x4
L_d615: jnz short L_d61a
L_d617: jmp near L_d8b5
L_d61a: sub ax,0xea8
L_d61d: jz short L_d69d
L_d61f: sub ax,0x3800
L_d622: jnz short L_d627
L_d624: jmp near L_d7b6
L_d627: sub ax,0x100
L_d62a: jz short L_d69d
L_d62c: sub ax,0x100
L_d62f: jz short L_d661
L_d631: sub ax,0x600
L_d634: jz short L_d68d
L_d636: sub ax,0x100
L_d639: jnz short L_d63e
L_d63b: jmp near L_d718
L_d63e: sub ax,0x100
L_d641: jz short L_d67c
L_d643: call sound_beep
L_d646: jmp near L_d554
L_d649: push word [bp-0x2]
L_d64c: push word [bp-0x4]
L_d64f: mov ax,0x6fca
L_d652: push ax
L_d653: call ui_window_restore
L_d656: add sp,0x6
L_d659: call cursor_shape_show
L_d65c: sub_load ax,ax
L_d65e: jmp near directory_browse_return
L_d661: cmp word [bp-0xc],0x1
L_d665: jnz short L_d66f
L_d667: mov ax,[directory_page_count]
L_d66a: mov [bp-0xc],ax
L_d66d: jmp short L_d672
L_d66f: dec word [bp-0xc]
L_d672: mov ax,0x1
L_d675: mov [directory_selected_row],ax
L_d678: push ax
L_d679: jmp near L_d54c
L_d67c: mov ax,[bp-0xc]
L_d67f: cmp [directory_page_count],ax
L_d683: jnz short L_d688
L_d685: jmp near L_d73b
L_d688: inc word [bp-0xc]
L_d68b: jmp short L_d672
L_d68d: mov ax,0x1
L_d690: mov [directory_selected_row],ax
L_d693: push ax
L_d694: mov ax,[directory_page_count]
L_d697: mov [bp-0xc],ax
L_d69a: jmp near L_d8fc
L_d69d: cmp word [directory_selected_row],0x1
L_d6a2: jnz short L_d6ba
L_d6a4: cmp word [bp-0xc],0x1
L_d6a8: jnz short L_d6b2
L_d6aa: mov ax,[directory_page_count]
L_d6ad: mov [bp-0xc],ax
L_d6b0: jmp short L_d6b5
L_d6b2: dec word [bp-0xc]
L_d6b5: mov ax,[directory_rows_per_page]
L_d6b8: jmp short L_d675
L_d6ba: dec word [directory_selected_row]
L_d6be: push word [directory_selected_row]
L_d6c2: mov ax,[directory_selected_row]
L_d6c5: inc ax
L_d6c6: push ax
L_d6c7: push word [directory_selected_entry]
L_d6cb: call directory_draw_entry_row
L_d6ce: add sp,0x6
L_d6d1: push word [directory_selected_row]
L_d6d5: push word [directory_selected_row]
L_d6d9: mov ax,[directory_selected_entry]
L_d6dc: dec ax
L_d6dd: push ax
L_d6de: call directory_draw_entry_row
L_d6e1: add sp,0x6
L_d6e4: jmp near L_d554
L_d6e7: mov bx,[directory_selected_entry]
L_d6eb: cmp byte [bx-0x1a82],0x0
L_d6f0: jz short L_d6fd
L_d6f2: mov byte [bx-0x1a82],0x0
L_d6f7: dec word [directory_marked_count]
L_d6fb: jmp short L_d706
L_d6fd: mov byte [bx-0x1a82],0x1
L_d702: inc word [directory_marked_count]
L_d706: push word [directory_selected_row]
L_d70a: push word [directory_selected_row]
L_d70e: push word [directory_selected_entry]
L_d712: call directory_draw_entry_row
L_d715: add sp,0x6
L_d718: mov ax,[directory_selected_row]
L_d71b: cmp [directory_rows_per_page],ax
L_d71f: jnz short L_d743
L_d721: sub_load cx,cx
L_d723: push cx
L_d724: push ax
L_d725: push word [directory_selected_entry]
L_d729: call directory_draw_entry_row
L_d72c: add sp,0x6
L_d72f: mov ax,[bp-0xc]
L_d732: cmp [directory_page_count],ax
L_d736: jz short L_d73b
L_d738: jmp near L_d688
L_d73b: mov word [bp-0xc],0x1
L_d740: jmp near L_d672
L_d743: sub_load ax,ax
L_d745: push ax
L_d746: push word [directory_selected_row]
L_d74a: push word [directory_selected_entry]
L_d74e: call directory_draw_entry_row
L_d751: add sp,0x6
L_d754: inc word [directory_selected_row]
L_d758: push word [directory_selected_row]
L_d75c: push word [directory_selected_row]
L_d760: mov ax,[directory_selected_entry]
L_d763: inc ax
L_d764: jmp near L_d6dd
L_d767: mov ax,0xc9
L_d76a: push ax
L_d76b: sub_load ax,ax
L_d76d: push ax
L_d76e: mov cx,0xe57e
L_d771: push cx
L_d772: call aspect_string_fill
L_d775: add sp,0x6
L_d778: mov word [directory_marked_count],0x0
L_d77e: jmp near L_d548
L_d781: cmp word [directory_view_mode],0x2
L_d786: jnz short L_d790
L_d788: mov word [directory_view_mode],0x0
L_d78e: jmp short L_d794
L_d790: inc word [directory_view_mode]
L_d794: mov ax,0x302
L_d797: push ax
L_d798: push word [0x1f7a]
L_d79c: mov bx,[directory_view_mode]
L_d7a0: shl bx,1
L_d7a2: push word [bx+0x678e]
L_d7a6: call ui_write_string
L_d7a9: jmp near L_d548
L_d7ac: call directory_sort_dialog
L_d7af: or_load ax,ax
L_d7b1: jnz short L_d7b6
L_d7b3: jmp near L_d554
L_d7b6: mov ax,0x1
L_d7b9: mov [bp-0xc],ax
L_d7bc: mov [directory_selected_row],ax
L_d7bf: push ax
L_d7c0: jmp near L_d8fc
L_d7c3: push word [directory_selected_entry]
L_d7c7: call directory_entry_note_edit
L_d7ca: pop bx
L_d7cb: jmp near L_d548
L_d7ce: mov word [bp-0x8],0x1
L_d7d3: jmp short L_d7d8
L_d7d5: inc word [bp-0x8]
L_d7d8: cmp word [bp-0x8],0xc9
L_d7dd: jnl short L_d7ed
L_d7df: push word [bp-0x8]
L_d7e2: call directory_cache_load_entry
L_d7e5: pop bx
L_d7e6: cmp byte [directory_current_record],0x0
L_d7eb: jnz short L_d7d5
L_d7ed: cmp word [bp-0x8],0xc9
L_d7f2: jnz short L_d7fe
L_d7f4: lea bx,[0x690c]
L_d7f8: call ui_error_message
L_d7fb: jmp near L_d554
L_d7fe: mov ax,[bp-0x8]
L_d801: mov [directory_selected_entry],ax
L_d804: dec ax
L_d805: cwd
L_d806: idiv word [directory_rows_per_page]
L_d80a: inc ax
L_d80b: mov [bp-0xc],ax
L_d80e: mov ax,[directory_selected_entry]
L_d811: cwd
L_d812: idiv word [directory_rows_per_page]
L_d816: mov [directory_selected_row],dx
L_d81a: or_load dx,dx
L_d81c: jnz short L_d824
L_d81e: mov ax,[directory_rows_per_page]
L_d821: mov [directory_selected_row],ax
L_d824: push word [directory_selected_row]
L_d828: push word [bp-0xc]
L_d82b: call directory_draw_page
L_d82e: pop bx
L_d82f: pop bx
L_d830: mov word [help_context],0x8
L_d836: push word [directory_selected_entry]
L_d83a: call directory_revise_entry
L_d83d: pop bx
L_d83e: mov word [help_context],0x7
L_d844: jmp near L_d548
L_d847: cmp word [bp-0xe],0x4e
L_d84b: jnz short L_d852
L_d84d: mov ax,0x1
L_d850: jmp short L_d854
L_d852: sub_load ax,ax
L_d854: push ax
L_d855: push word [directory_selected_entry]
L_d859: call directory_find_entry
L_d85c: pop bx
L_d85d: pop bx
L_d85e: mov [bp-0x6],ax
L_d861: or_load ax,ax
L_d863: jnz short L_d868
L_d865: jmp near L_d554
L_d868: dec ax
L_d869: cwd
L_d86a: idiv word [directory_rows_per_page]
L_d86e: inc ax
L_d86f: mov [bp-0xc],ax
L_d872: mov ax,[bp-0x6]
L_d875: cwd
L_d876: idiv word [directory_rows_per_page]
L_d87a: mov [directory_selected_row],dx
L_d87e: or_load dx,dx
L_d880: jz short L_d885
L_d882: jmp near L_d548
L_d885: mov ax,[directory_rows_per_page]
L_d888: mov [directory_selected_row],ax
L_d88b: jmp near L_d548
L_d88e: push word [directory_selected_entry]
L_d892: call directory_erase_selected
L_d895: jmp near L_d7ca
L_d898: call directory_ask_entry_number
L_d89b: jmp short L_d85e
L_d89d: call directory_print_listing
L_d8a0: jmp near L_d554
L_d8a3: mov word [help_context],0x6
L_d8a9: call directory_dialing_codes_window
L_d8ac: mov word [help_context],0x7
L_d8b2: jmp near L_d554
L_d8b5: call directory_load_alternate
L_d8b8: or_load ax,ax
L_d8ba: jnz short L_d8bf
L_d8bc: jmp near L_d554
L_d8bf: mov ax,0x1
L_d8c2: mov [bp-0xc],ax
L_d8c5: mov [directory_selected_row],ax
L_d8c8: mov ax,0xc9
L_d8cb: push ax
L_d8cc: sub_load ax,ax
L_d8ce: push ax
L_d8cf: mov cx,0xe57e
L_d8d2: push cx
L_d8d3: call aspect_string_fill
L_d8d6: add sp,0x6
L_d8d9: mov word [directory_marked_count],0x0
L_d8df: mov ax,0x66d2
L_d8e2: push ax
L_d8e3: mov ax,0x6690
L_d8e6: push ax
L_d8e7: push word [0x1f7a]
L_d8eb: mov ax,0x115
L_d8ee: push ax
L_d8ef: call ui_printf
L_d8f2: add sp,0x8
L_d8f5: push word [directory_selected_row]
L_d8f9: mov ax,0x1
L_d8fc: push ax
L_d8fd: jmp near L_d54f
L_d900: mov ax,[bp-0xe]
L_d903: cmp ax,strict word 0x4d
L_d906: jnz short L_d90b
L_d908: jmp near directory_browse_key_manual
L_d90b: ja short L_d931
L_d90d: sub al,0xd
L_d90f: jz short L_d91a
L_d911: sub al,0x37
L_d913: jnz short L_d918
L_d915: jmp near directory_browse_key_dial
L_d918: jmp short L_d931
L_d91a: cmp word [directory_marked_count],0x0
L_d91f: jz short L_d926
L_d921: call dial_marked_entries
L_d924: jmp short L_d92e
L_d926: push word [directory_selected_entry]
L_d92a: call dial_single_entry
L_d92d: pop bx
L_d92e: mov [bp-0x6],ax
L_d931: call screen_viewport_refresh
L_d934: cmp word [bp-0x6],0xffffffffffffffff
L_d938: jnz short L_d93d
L_d93a: jmp near L_d548
L_d93d: cmp word [bp-0x6],0x0
L_d941: jz short directory_apply_dialed_entry

SECTION rd96d start=1139 vstart=0xd96d
; bytes REA does not decode as code
L_d96d: db 0xa0,0x99,0xe6,0x98,0xa3,0x18,0x1d,0xa0,0x98,0xe6,0x98,0xa3,0x96,0x39,0x2b,0xc0
        db 0x50,0xe8,0x28,0x09,0xff,0x76,0xfe,0xff,0x76,0xfc,0xb8,0xca,0x6f,0x50,0xe8,0x87
        db 0x66,0x83,0xc4,0x06,0x80,0x3e,0xaf,0xe6,0x20,0x74,0x14,0x80,0x3e,0xaf,0xe6,0x00
        db 0x74,0x0d,0xb8,0xaf,0xe6,0x50,0xb8,0x62,0x32,0x50,0xe8,0xbe,0xa8,0x5b,0x5b,0x80
        db 0x3e,0xa6,0xe6,0x20,0x74,0x2d,0x80,0x3e,0xa6,0xe6,0x00,0x74,0x26,0xb8,0xa6,0xe6
        db 0x50,0xb8,0xd8,0x21,0x50,0xe8,0xa3,0xa8,0x5b,0x5b,0xb8,0x1c,0x66,0x50,0xb8,0xd8
        db 0x21,0x50,0xe8,0x18,0xb2,0x5b,0x5b,0xb8,0xd8,0x21,0x50,0xe8,0x4d,0xb7,0x5b,0x80
        db 0x4e,0xf6,0x02,0x80,0x3e,0x84,0xe6,0x20,0x74,0x1e,0x80,0x3e,0x84,0xe6,0x00,0x74
        db 0x17,0x8b,0x46,0xfa,0xa3,0xfe,0x4a,0xb8,0x84,0xe6,0x50,0xb8,0x6a,0xce,0x50,0xe8
        db 0x69,0xa8,0x5b,0x5b,0x80,0x4e,0xf6,0x01,0xb8,0x01,0x00,0x50,0xe8,0x98,0x46,0x5b
        db 0x8b,0x1e,0x86,0x1b,0xd1,0xe3,0xd1,0xe3,0xff,0xb7,0x72,0x32,0xff,0xb7,0x70,0x32
        db 0xb8,0x50,0xe6,0x50,0xb8,0x66,0x67,0x50,0xff,0x36,0x34,0x1d,0x2b,0xc0,0x50,0xe8
        db 0xb9,0x9b,0x83,0xc4,0x0c,0xb8,0x01,0x00,0x99,0xe8,0x85,0x41,0x8b,0x46,0xf6,0xeb
        db 0x0c,0xe8,0x16,0xf5,0xe9,0xea,0xfe,0xe8,0x34,0xf5,0xe9,0xe4,0xfe,0x8b,0xe5,0x5d
        db 0xc3

directory_draw_page:
        push bp
L_da4f: mov_load bp,sp
L_da51: push di
L_da52: push si
L_da53: mov ax,[bp+0x4]
L_da56: dec ax
L_da57: imul word [directory_rows_per_page]
L_da5b: mov_load di,ax
L_da5d: inc di
L_da5e: mov si,0x1
L_da61: jmp short L_da70
L_da63: push word [bp+0x6]
L_da66: push si
L_da67: push di
L_da68: call directory_draw_entry_row
L_da6b: add sp,0x6
L_da6e: inc si
L_da6f: inc di
L_da70: mov ax,[directory_rows_per_page]
L_da73: inc ax
L_da74: cmp_load ax,si
L_da76: ja short L_da63
L_da78: pop si
L_da79: pop di
L_da7a: mov_load sp,bp
L_da7c: pop bp
L_da7d: ret

directory_draw_entry_row:
        push bp
L_da7f: mov_load bp,sp
L_da81: sub sp,0x4
L_da84: push di
L_da85: push si
L_da86: mov si,[bp+0x4]
L_da89: mov ah,[bp+0x6]
L_da8c: add ah,0x3
L_da8f: sub_load al,al
L_da91: mov_load di,ax
L_da93: or di,0x2
L_da96: mov ax,[bp+0x6]
L_da99: cmp [bp+0x8],ax
L_da9c: jnz short L_daa8
L_da9e: push word [0x1f78]
L_daa2: call meta_editor_inverse
L_daa5: pop bx
L_daa6: jmp short L_daab
L_daa8: mov ax,[0x1f78]
L_daab: mov [bp-0x2],ax
L_daae: push si
L_daaf: call directory_cache_load_entry
L_dab2: pop bx
L_dab3: mov ax,[directory_view_mode]
L_dab6: or_load ax,ax
L_dab8: jz short L_dac6
L_daba: dec ax
L_dabb: jz short L_db3a
L_dabd: dec ax
L_dabe: jnz short L_dac3
L_dac0: jmp near L_db71
L_dac3: jmp near L_dba9
L_dac6: cmp byte [directory_current_record+104],0x0
L_dacb: jz short L_dad6
L_dacd: mov al,[directory_current_record+104]
L_dad0: cbw
L_dad1: add ax,strict word 0x30
L_dad4: jmp short L_dad9
L_dad6: mov ax,0x44
L_dad9: mov [bp-0x4],ax
L_dadc: mov ax,0xe684
L_dadf: push ax
L_dae0: push word [bp-0x4]
L_dae3: cmp byte [directory_current_record+51],0x1
L_dae8: sbb_load ax,ax
L_daea: and al,0xfe
L_daec: add ax,strict word 0x48
L_daef: push ax
L_daf0: mov al,[directory_current_record+50]
L_daf3: cbw
L_daf4: push ax
L_daf5: mov al,[directory_current_record+49]
L_daf8: cbw
L_daf9: push ax
L_dafa: mov al,[directory_current_record+48]
L_dafd: cbw
L_dafe: mov_load bx,ax
L_db00: shl bx,1
L_db02: mov bx,[bx+0x6b32]
L_db06: mov al,[bx]
L_db08: cbw
L_db09: push ax
L_db0a: mov bx,[directory_current_record+46]
L_db0e: shl bx,1
L_db10: push word [bx+0x29de]
L_db14: mov ax,0xe669
L_db17: push ax
L_db18: mov ax,0xe650
L_db1b: push ax
L_db1c: push si
L_db1d: mov al,[si-0x1a82]
L_db21: cbw
L_db22: mov_load bx,ax
L_db24: mov al,[bx+0x6f4e]
L_db28: cbw
L_db29: push ax
L_db2a: mov ax,0x6ffc
L_db2d: push ax
L_db2e: push word [bp-0x2]
L_db31: push di
L_db32: call ui_printf
L_db35: add sp,0x1c
L_db38: jmp short L_dba9
L_db3a: mov al,[directory_current_record+72]
L_db3d: cbw
L_db3e: mov_load bx,ax
L_db40: shl bx,1
L_db42: push word [bx+0x2d82]
L_db46: mov al,[directory_current_record+73]
L_db49: cbw
L_db4a: mov_load bx,ax
L_db4c: shl bx,1
L_db4e: push word [bx+0x299c]
L_db52: mov ax,0xe68d
L_db55: push ax
L_db56: push word [directory_current_record+70]
L_db5a: mov ax,0xe650
L_db5d: push ax
L_db5e: push si
L_db5f: mov al,[si-0x1a82]
L_db63: cbw
L_db64: mov_load bx,ax
L_db66: mov al,[bx+0x6f4e]
L_db6a: cbw
L_db6b: push ax
L_db6c: mov ax,0x702f
L_db6f: jmp short L_db9e
L_db71: mov ax,0xe6b9
L_db74: push ax
L_db75: mov ax,0xe6af
L_db78: push ax
L_db79: mov ax,0xe6a6
L_db7c: push ax
L_db7d: mov al,[directory_current_record+74]
L_db80: cbw
L_db81: mov_load bx,ax
L_db83: shl bx,1
L_db85: push word [bx+0x6794]
L_db89: mov ax,0xe650
L_db8c: push ax
L_db8d: push si
L_db8e: mov al,[si-0x1a82]
L_db92: cbw
L_db93: mov_load bx,ax
L_db95: mov al,[bx+0x6f4e]
L_db99: cbw
L_db9a: push ax
L_db9b: mov ax,0x705f
L_db9e: push ax
L_db9f: push word [bp-0x2]
L_dba2: push di
L_dba3: call ui_printf
L_dba6: add sp,0x14
L_dba9: pop si
L_dbaa: pop di
L_dbab: mov_load sp,bp
L_dbad: pop bp
L_dbae: ret

directory_find_entry:
        push bp
L_dbb0: mov_load bp,sp
L_dbb2: sub sp,0x26
L_dbb5: push di
L_dbb6: push si
L_dbb7: mov word [bp-0x4],0x0
L_dbbc: cmp word [bp+0x6],0x0
L_dbc0: jnz short L_dc14
L_dbc2: mov ax,0x6fd4
L_dbc5: push ax
L_dbc6: call ui_window_save
L_dbc9: pop bx
L_dbca: mov [bp-0xc],ax
L_dbcd: mov [bp-0xa],dx
L_dbd0: mov ax,0xe03
L_dbd3: push ax
L_dbd4: push word [0x1f78]
L_dbd8: mov ax,0x66a4
L_dbdb: push ax
L_dbdc: call ui_write_string
L_dbdf: mov ax,0xe0f
L_dbe2: push ax
L_dbe3: push word [0x1f7a]
L_dbe7: lea ax,[bp-0x26]
L_dbea: push ax
L_dbeb: sub_load ax,ax
L_dbed: push ax
L_dbee: mov ax,0x18
L_dbf1: push ax
L_dbf2: mov ax,0x3f9c
L_dbf5: push ax
L_dbf6: call dial_edit_number
L_dbf9: mov_load di,ax
L_dbfb: cmp di,0xffffffffffffffff
L_dbfe: jnz short L_dc03
L_dc00: jmp near L_dcbc
L_dc03: or_load di,di
L_dc05: jng short L_dc14
L_dc07: lea ax,[bp-0x26]
L_dc0a: push ax
L_dc0b: mov ax,0x8f9c
L_dc0e: push ax
L_dc0f: call crt_strcpy
L_dc12: pop bx
L_dc13: pop bx
L_dc14: cmp word [bp+0x4],0xc8
L_dc19: jnz short L_dc20
L_dc1b: mov si,0x1
L_dc1e: jmp short L_dc24
L_dc20: mov si,[bp+0x4]
L_dc23: inc si
L_dc24: push si
L_dc25: call directory_cache_load_entry
L_dc28: pop bx
L_dc29: mov ax,0x8f9c
L_dc2c: push ax
L_dc2d: mov ax,0xe650
L_dc30: push ax
L_dc31: call aspect_find_insensitive
L_dc34: pop bx
L_dc35: pop bx
L_dc36: or_load ax,ax
L_dc38: jnz short L_dc5e
L_dc3a: mov ax,0x8f9c
L_dc3d: push ax
L_dc3e: mov ax,0xe669
L_dc41: push ax
L_dc42: call aspect_find_insensitive
L_dc45: pop bx
L_dc46: pop bx
L_dc47: or_load ax,ax
L_dc49: jnz short L_dc5e
L_dc4b: cmp si,0xc8
L_dc4f: jnz short L_dc56
L_dc51: mov si,0x1
L_dc54: jmp short L_dc57
L_dc56: inc si
L_dc57: cmp [bp+0x4],si
L_dc5a: jnz short L_dc24
L_dc5c: jmp short L_dc66
L_dc5e: mov [bp-0x2],si
L_dc61: mov_load ax,si
L_dc63: mov [bp-0x4],ax
L_dc66: cmp word [bp-0x4],0x0
L_dc6a: jnz short L_dcbc
L_dc6c: push word [bp+0x4]
L_dc6f: call directory_cache_load_entry
L_dc72: pop bx
L_dc73: cmp word [bp+0x6],0x0
L_dc77: jnz short L_dcb6
L_dc79: mov ax,0x8f9c
L_dc7c: push ax
L_dc7d: mov ax,0xe650
L_dc80: push ax
L_dc81: call aspect_find_insensitive
L_dc84: pop bx
L_dc85: pop bx
L_dc86: or_load ax,ax
L_dc88: jnz short L_dca0
L_dc8a: mov ax,0x8f9c
L_dc8d: push ax
L_dc8e: mov ax,0xe669
L_dc91: push ax
L_dc92: call aspect_find_insensitive
L_dc95: pop bx
L_dc96: pop bx
L_dc97: or_load ax,ax
L_dc99: jnz short L_dca0
L_dc9b: mov ax,0x66b0
L_dc9e: jmp short L_dca3
L_dca0: mov ax,0x66c2
L_dca3: push ax
L_dca4: mov ax,0x6690
L_dca7: push ax
L_dca8: push word [0x1f7a]
L_dcac: mov ax,0xe03
L_dcaf: push ax
L_dcb0: call ui_printf
L_dcb3: add sp,0x8
L_dcb6: call sound_beep
L_dcb9: call aspect_console_wait_second
L_dcbc: cmp word [bp+0x6],0x0
L_dcc0: jnz short L_dcd2
L_dcc2: push word [bp-0xa]
L_dcc5: push word [bp-0xc]
L_dcc8: mov ax,0x6fd4
L_dccb: push ax
L_dccc: call ui_window_restore
L_dccf: add sp,0x6
L_dcd2: mov ax,[bp-0x4]
L_dcd5: pop si
L_dcd6: pop di
L_dcd7: mov_load sp,bp
L_dcd9: pop bp
L_dcda: ret

SECTION rdde1 start=2017 vstart=0xdde1

directory_edit_key_filter:
        push bp
L_dde2: mov_load bp,sp
L_dde4: push si
L_dde5: mov si,[bp+0x4]
L_dde8: mov dx,[si]
L_ddea: mov_load ax,dx
L_ddec: sub ax,strict word 0x9
L_ddef: jz short L_de09
L_ddf1: sub ax,strict word 0x4
L_ddf4: jz short L_de11
L_ddf6: sub ax,0xef3
L_ddf9: jz short L_de09
L_ddfb: sub ax,0x3500
L_ddfe: jz short L_de09
L_de00: sub ax,0x3200
L_de03: jz short L_de09
L_de05: sub_load ax,ax
L_de07: jmp short L_de14
L_de09: mov word [si],0xd
L_de0d: mov_load ax,dx
L_de0f: jmp short L_de14
L_de11: mov ax,0x63
L_de14: pop si
L_de15: mov_load sp,bp
L_de17: pop bp
L_de18: ret

directory_layout_25_rows:
        mov word [0x6ff2],0xe
L_de1f: mov ax,0x17
L_de22: mov [0x6fce],ax
L_de25: mov [0x6ff6],ax
L_de28: mov word [directory_rows_per_page],0xa
L_de2e: mov word [directory_page_count],0x14
L_de34: mov word [0x67aa],0xe00
L_de3a: mov word [0x67b6],0xf03
L_de40: mov word [0x67bc],0xf15
L_de46: mov word [0x67c2],0xf2a
L_de4c: mov word [0x67c8],0xf3c
L_de52: mov word [0x67ce],0x1008
L_de58: mov word [0x67d4],0x1003
L_de5e: mov word [0x67da],0x1015
L_de64: mov word [0x67e0],0x102a
L_de6a: mov word [0x67e6],0x103c
L_de70: mov word [0x67ec],0x1108
L_de76: mov word [0x67f2],0x1103
L_de7c: mov word [0x67f8],0x1115
L_de82: mov word [0x67fe],0x112a
L_de88: mov word [0x6804],0x113c
L_de8e: mov word [0x680a],0x1207
L_de94: mov word [0x6810],0x1203
L_de9a: mov word [0x6816],0x1215
L_dea0: mov word [0x681c],0x122a
L_dea6: mov word [0x6822],0x123c
L_deac: mov word [0x6828],0x1307
L_deb2: mov word [0x682e],0x1303
L_deb8: mov word [0x6834],0x1315
L_debe: mov word [0x683a],0x132a
L_dec4: mov word [0x6840],0x133c
L_deca: mov word [0x6846],0x1407
L_ded0: mov word [0x6852],0x1415
L_ded6: mov word [0x6858],0x142a
L_dedc: mov word [0x685e],0x1500
L_dee2: mov word [0x6864],0x1603
L_dee8: mov word [0x68b2],0x1501
L_deee: mov word [0x68b8],0x154e
L_def4: mov ax,0xf08
L_def7: mov [0x67b0],ax
L_defa: mov [0x68be],ax
L_defd: mov word [0x68c4],0xf30
L_df03: mov word [0x68ca],0x1009
L_df09: mov word [0x68d0],0x102c
L_df0f: mov word [0x68d6],0x1104
L_df15: mov word [0x68dc],0x112e
L_df1b: mov word [0x68e2],0x1206
L_df21: mov word [0x68e8],0x122e
L_df27: mov word [0x68ee],0x1304
L_df2d: mov word [0x68f4],0x132c
L_df33: mov ax,0x1403
L_df36: mov [0x684c],ax
L_df39: mov [0x68fa],ax
L_df3c: mov word [0x6900],0x1427
L_df42: mov word [0xe480],0x16
L_df48: mov word [0xe6c2],0x1501
L_df4e: mov word [0xe6c4],0x174e
L_df54: mov word [0xe6c6],0x1343
L_df5a: mov word [0xe6c8],0xf11
L_df60: mov word [0xe6ca],0xf43
L_df66: mov word [0xe6cc],0x1011
L_df6c: mov word [0xe6ce],0x1043
L_df72: mov word [0xe6d0],0x1111
L_df78: mov word [0xe464],0x1143
L_df7e: mov word [0xe466],0x1243
L_df84: mov word [0xe468],0x1311
L_df8a: mov word [0xe46a],0x1211
L_df90: mov word [0xe46c],0x1443
L_df96: mov word [0xe46e],0x1411
L_df9c: mov word [0xe470],0x1602
L_dfa2: mov word [0xe472],0x164d
L_dfa8: mov word [0xe474],0x1603
L_dfae: mov word [0xe476],0x160e
L_dfb4: mov word [0xe478],0x161d
L_dfba: mov word [0xe47a],0x161f
L_dfc0: mov word [0xe47c],0x1633
L_dfc6: mov word [0xe47e],0x1644
L_dfcc: ret

directory_layout_tall_screen:
        mov word [0x6ff2],0x1d
L_dfd3: mov ax,0x26
L_dfd6: mov [0x6fce],ax
L_dfd9: mov [0x6ff6],ax
L_dfdc: mov word [directory_rows_per_page],0x19
L_dfe2: mov word [directory_page_count],0x8
L_dfe8: mov word [0x67aa],0x1d00
L_dfee: mov word [0x67b6],0x1e03
L_dff4: mov word [0x67bc],0x1e15
L_dffa: mov word [0x67c2],0x1e2a
L_e000: mov word [0x67c8],0x1e3c
L_e006: mov word [0x67ce],0x1f08
L_e00c: mov word [0x67d4],0x1f03
L_e012: mov word [0x67da],0x1f15
L_e018: mov word [0x67e0],0x1f2a
L_e01e: mov word [0x67e6],0x1f3c
L_e024: mov word [0x67ec],0x2008
L_e02a: mov word [0x67f2],0x2003
L_e030: mov word [0x67f8],0x2015
L_e036: mov word [0x67fe],0x202a
L_e03c: mov word [0x6804],0x203c
L_e042: mov word [0x680a],0x2107
L_e048: mov word [0x6810],0x2103
L_e04e: mov word [0x6816],0x2115
L_e054: mov word [0x681c],0x212a
L_e05a: mov word [0x6822],0x213c
L_e060: mov word [0x6828],0x2207
L_e066: mov word [0x682e],0x2203
L_e06c: mov word [0x6834],0x2215
L_e072: mov word [0x683a],0x222a
L_e078: mov word [0x6840],0x223c
L_e07e: mov word [0x6846],0x2307
L_e084: mov word [0x6852],0x2315
L_e08a: mov word [0x6858],0x232a
L_e090: mov word [0x685e],0x2400
L_e096: mov word [0x6864],0x2503
L_e09c: mov word [0x68b2],0x2401
L_e0a2: mov word [0x68b8],0x244e
L_e0a8: mov ax,0x1e08
L_e0ab: mov [0x67b0],ax
L_e0ae: mov [0x68be],ax
L_e0b1: mov word [0x68c4],0x1e30
L_e0b7: mov word [0x68ca],0x1f09
L_e0bd: mov word [0x68d0],0x1f2c
L_e0c3: mov word [0x68d6],0x2004
L_e0c9: mov word [0x68dc],0x202e
L_e0cf: mov word [0x68e2],0x2106
L_e0d5: mov word [0x68e8],0x212e
L_e0db: mov word [0x68ee],0x2204
L_e0e1: mov word [0x68f4],0x222c
L_e0e7: mov ax,0x2303
L_e0ea: mov [0x684c],ax
L_e0ed: mov [0x68fa],ax
L_e0f0: mov word [0x6900],0x2327
L_e0f6: mov word [0xe480],0x25
L_e0fc: mov word [0xe6c2],0x2401
L_e102: mov word [0xe6c4],0x264e
L_e108: mov word [0xe6c6],0x2243
L_e10e: mov word [0xe6c8],0x1e11
L_e114: mov word [0xe6ca],0x1e43
L_e11a: mov word [0xe6cc],0x1f11
L_e120: mov word [0xe6ce],0x1f43
L_e126: mov word [0xe6d0],0x2011
L_e12c: mov word [0xe464],0x2043
L_e132: mov word [0xe466],0x2143
L_e138: mov word [0xe468],0x2211
L_e13e: mov word [0xe46a],0x2111
L_e144: mov word [0xe46c],0x2343
L_e14a: mov word [0xe46e],0x2311
L_e150: mov word [0xe470],0x2502
L_e156: mov word [0xe472],0x254d
L_e15c: mov word [0xe474],0x2503
L_e162: mov word [0xe476],0x250e
L_e168: mov word [0xe478],0x251d
L_e16e: mov word [0xe47a],0x251f
L_e174: mov word [0xe47c],0x2533
L_e17a: mov word [0xe47e],0x2544
L_e180: ret
; bytes REA does not decode as code
L_e181: db 0x00

SECTION re3ab start=2946 vstart=0xe3ab
; bytes REA does not decode as code
L_e3ab: db 0x00,0x00,0x00,0x00,0x00
