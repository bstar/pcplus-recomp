; Recovered PCPlus 2.01 overlay 15: ranges no named module covers yet.
; Not original source: an exact, editable re-expression of original PCPlus 2.01
; bytes (SHA-256 6401ccfddaf3aa5fe923ddeb5a76423b9216880dff6be2891e38ffcce8716904). Each SECTION holds one range at its original address;
; the flat output is the ranges concatenated. Calls between sections use labels;
; ext_XXXX are unnamed services outside every range.
BITS 16
CPU 8086
%define ui_status_message 0x3226
%define sound_beep 0x376d
%define screen_scan_for_filename 0x3859
%define ui_window_save 0x3fc7
%define ui_window_restore 0x4015
%define uart_send_cr 0x40c1
%define ui_error_message 0x427f
%define keymap_restore_screen 0x4870
%define meta_editor_inverse 0x4a04
%define keyboard_read 0x64fe
%define keyboard_peek 0x651a
%define ui_tick_delay 0x6b98
%define aspect_console_wait_second 0x6bb6
%define display_snapshot 0x6bbe
%define ui_write_string 0x6bf0
%define text_fill_cells 0x6c20
%define text_write_char 0x6c84
%define text_write_packed 0x6cb4
%define cursor_shape_show 0x6dca
%define cursor_shape_hide 0x6e5a
%define screen_cursor_pack 0x6e66
%define erase_scroll_down 0x6ec2
%define erase_scroll_up 0x6edc
%define ui_printf 0x75e8
%define pcplus_screen_save 0x765c
%define pcplus_screen_restore 0x7682
%define dial_read_key 0x7878
%define dial_edit_number 0x7880
%define video_cell_offset 0x79c0
%define aspect_serial_upper_byte 0x8252
%define crt_strcpy 0x8268
%define crt_sprintf 0x82b6
%define crt_fclose 0x8318
%define crt_fopen 0x841a
%define crt_putc 0x8436
%define crt_memmove 0x85b4
%define crt_strlen 0x8d18
%define crt_fputs 0x8e88
%define crt_unlink 0x9086
%define crt_strupr 0x9128
%define crt_strcmp 0x9476
%define uart_transmit_byte 0xab0b
%define uart_transmit_string 0xabac
%define terminal_attr_normal 0x1d32 ; DS global
%define terminal_attr_bold 0x1d34 ; DS global
%define transfer_window 0x1f76 ; DS global
%define mouse_scale_x 0x2068 ; DS global
%define clipboard_separator 0x206e ; DS global
%define screen_columns 0x3250 ; DS global
%define screen_bottom_row 0x334a ; DS global
%define help_context 0x397a ; DS global
%define history_ring_start 0x4eba ; DS global
%define history_ring_head 0x4ebe ; DS global
%define history_cursor 0x4ec2 ; DS global
%define history_ring_end 0x4ec6 ; DS global
%define history_ring_wrapped 0x4ec8 ; DS global
%define clipboard_count 0x7580 ; DS global
%define screen_columns_2 0x7a72 ; DS global
%define screen_rows 0x7a74 ; DS global
%define screen_last_row 0x7a80 ; DS global
%define menu_command_key 0xcffa ; DS global
%define clipboard_names 0xe798 ; DS global
%define clipboard_tags 0xe85c ; DS global
%define redisplay_last_page 0xe886 ; DS global
%define redisplay_newest_byte 0xe888 ; DS global
%define redisplay_block_cursor 0xe88c ; DS global
%define redisplay_block_anchor 0xe88e ; DS global
%define redisplay_find_pos 0xe890 ; DS global
%define redisplay_find_line 0xe892 ; DS global
%define redisplay_find_column 0xe894 ; DS global
%define redisplay_view_rows 0xe896 ; DS global
%define redisplay_find_active 0xe898 ; DS global
%define redisplay_find_row 0xe89a ; DS global
%define redisplay_down_repeat 0xe89e ; DS global
%define redisplay_block_marking 0xe8a0 ; DS global
%include "encodings.inc"
%include "lift.inc"

SECTION rd0d0 start=0 vstart=0xd0d0

clipboard_action_menu:
        push si
L_d0d1: sub_load si,si
L_d0d3: mov word [help_context],0x4
L_d0d9: mov ax,0x2084
L_d0dc: push ax
L_d0dd: call ui_status_message
L_d0e0: pop bx
L_d0e1: call keyboard_read
L_d0e4: mov [menu_command_key],ax
L_d0e7: cmp ax,strict word 0x74
L_d0ea: jz short L_d12f
L_d0ec: ja short L_d116
L_d0ee: sub al,0x1b
L_d0f0: jz short L_d132
L_d0f2: sub al,0x28
L_d0f4: jz short L_d11b
L_d0f6: sub al,0x2
L_d0f8: jz short L_d120
L_d0fa: sub al,0xb
L_d0fc: jz short L_d125
L_d0fe: sub al,0x3
L_d100: jz short L_d12a
L_d102: dec al
L_d104: jz short L_d12f
L_d106: sub al,0xf
L_d108: jz short L_d11b
L_d10a: sub al,0x2
L_d10c: jz short L_d120
L_d10e: sub al,0xb
L_d110: jz short L_d125
L_d112: sub al,0x3
L_d114: jz short L_d12a
L_d116: call sound_beep
L_d119: jmp short L_d0d3
L_d11b: call clipboard_pick_from_screen
L_d11e: jmp short L_d0d3
L_d120: call clipboard_edit_list
L_d123: jmp short L_d0d3
L_d125: mov si,0x1
L_d128: jmp short L_d132
L_d12a: mov si,0x2
L_d12d: jmp short L_d132
L_d12f: mov si,0x3
L_d132: mov_load ax,si
L_d134: pop si
L_d135: ret

clipboard_pick_from_screen:
        push bp
L_d137: mov_load bp,sp
L_d139: sub sp,0x2c
L_d13c: push di
L_d13d: push si
L_d13e: mov ax,[screen_columns]
L_d141: cmp ax,0x84
L_d144: jna short L_d149
L_d146: mov ax,0x84
L_d149: dec ax
L_d14a: mov [bp-0x4],ax
L_d14d: mov ax,0x1
L_d150: mov [bp-0xc],ax
L_d153: mov [bp-0xa],ax
L_d156: mov [bp-0xe],ax
L_d159: mov [bp-0x14],ax
L_d15c: sub_load ax,ax
L_d15e: mov [bp-0x8],ax
L_d161: mov [bp-0x6],ax
L_d164: mov di,[bp-0x10]
L_d167: cmp word [menu_command_key],0x1b
L_d16c: jnz short L_d171
L_d16e: jmp near L_d348
L_d171: call clipboard_check_full
L_d174: or_load ax,ax
L_d176: jz short L_d17b
L_d178: jmp near L_d348
L_d17b: mov [bp-0x10],di
L_d17e: push word [bp-0xa]
L_d181: push word [bp-0xc]
L_d184: push word [bp-0x8]
L_d187: call screen_scan_for_filename
L_d18a: add sp,0x6
L_d18d: mov [bp-0x2],ax
L_d190: or_load ax,ax
L_d192: jnl short L_d1a5
L_d194: cmp word [bp-0x6],0x0
L_d198: jnz short L_d19d
L_d19a: jmp near L_d341
L_d19d: sub_load ax,ax
L_d19f: mov [bp-0xe],ax
L_d1a2: mov [bp-0x10],ax
L_d1a5: mov word [bp-0x6],0x1
L_d1aa: mov ax,0x20d4
L_d1ad: push ax
L_d1ae: call ui_status_message
L_d1b1: pop bx
L_d1b2: mov ax,0xce6a
L_d1b5: push ax
L_d1b6: call crt_strlen
L_d1b9: pop bx
L_d1ba: mov_load si,ax
L_d1bc: mov di,[bp-0x10]
L_d1bf: cmp word [bp-0xe],0x0
L_d1c3: jz short L_d204
L_d1c5: lea ax,[bp-0x2c]
L_d1c8: push ax
L_d1c9: mov ax,[bp-0x2]
L_d1cc: sub_load ah,ah
L_d1ce: mov_load cx,ax
L_d1d0: mov ax,[bp-0x2]
L_d1d3: mov_load dx,ax
L_d1d5: mov_load al,ah
L_d1d7: sub_load ah,ah
L_d1d9: mov_load bx,dx
L_d1db: imul word [screen_columns_2]
L_d1df: add_load ax,cx
L_d1e1: shl ax,1
L_d1e3: mov [bp-0x12],ax
L_d1e6: push ax
L_d1e7: push si
L_d1e8: mov_load di,bx
L_d1ea: call pcplus_screen_save
L_d1ed: mov_load ax,di
L_d1ef: mov di,[bp-0x2]
L_d1f2: push ax
L_d1f3: mov ax,0x70
L_d1f6: push ax
L_d1f7: mov ax,0xce6a
L_d1fa: push ax
L_d1fb: call ui_write_string
L_d1fe: call dial_read_key
L_d201: mov [menu_command_key],ax
L_d204: mov word [bp-0xe],0x1
L_d209: mov ax,[menu_command_key]
L_d20c: sub ax,strict word 0xd
L_d20f: jz short L_d246
L_d211: sub ax,strict word 0xe
L_d214: jz short L_d238
L_d216: sub ax,strict word 0x5
L_d219: jz short L_d28a
L_d21b: sub ax,0x47e0
L_d21e: jnz short L_d223
L_d220: jmp near L_d2eb
L_d223: sub ax,0x300
L_d226: jnz short L_d22b
L_d228: jmp near L_d2eb
L_d22b: sub ax,0x200
L_d22e: jz short L_d28a
L_d230: sub ax,0x300
L_d233: jz short L_d28a
L_d235: call sound_beep
L_d238: lea ax,[bp-0x2c]
L_d23b: push ax
L_d23c: push word [bp-0x12]
L_d23f: push si
L_d240: call pcplus_screen_restore
L_d243: jmp near L_d167
L_d246: call clipboard_name_is_new
L_d249: or_load ax,ax
L_d24b: jnz short L_d250
L_d24d: jmp near L_d2db
L_d250: mov ax,0xce6a
L_d253: push ax
L_d254: mov ax,0xd
L_d257: imul word [clipboard_count]
L_d25b: add ax,0xe798
L_d25e: push ax
L_d25f: call crt_strcpy
L_d262: pop bx
L_d263: pop bx
L_d264: mov ax,0xd
L_d267: imul word [clipboard_count]
L_d26b: add ax,0xe798
L_d26e: push ax
L_d26f: call crt_strupr
L_d272: pop bx
L_d273: push word [bp-0x2]
L_d276: push word [terminal_attr_bold]
L_d27a: mov ax,0xce6a
L_d27d: push ax
L_d27e: call ui_write_string
L_d281: inc word [clipboard_count]
L_d285: mov word [bp-0x14],0x0
L_d28a: mov ax,0x1
L_d28d: mov [bp-0xc],ax
L_d290: mov [bp-0xa],ax
L_d293: mov_load dx,di
L_d295: add_load dx,si
L_d297: cmp word [menu_command_key],0x5000
L_d29d: jnz short L_d2a3
L_d29f: or_load dx,dx
L_d2a1: jnz short L_d2a8
L_d2a3: cmp [bp-0x4],dl
L_d2a6: jnc short L_d2b0
L_d2a8: mov_load ah,dh
L_d2aa: inc ah
L_d2ac: sub_load al,al
L_d2ae: mov_load dx,ax
L_d2b0: mov [bp-0x8],dx
L_d2b3: mov_load ax,dx
L_d2b5: mov_load al,ah
L_d2b7: cmp al,[screen_bottom_row]
L_d2bb: jna short L_d2c2
L_d2bd: mov word [bp-0x8],0x0
L_d2c2: cmp word [bp-0x14],0x0
L_d2c6: jz short L_d2d3
L_d2c8: lea ax,[bp-0x2c]
L_d2cb: push ax
L_d2cc: push word [bp-0x12]
L_d2cf: push si
L_d2d0: call pcplus_screen_restore
L_d2d3: mov word [bp-0x14],0x1
L_d2d8: jmp near L_d167
L_d2db: call sound_beep
L_d2de: lea ax,[bp-0x2c]
L_d2e1: push ax
L_d2e2: push word [bp-0x12]
L_d2e5: push si
L_d2e6: call pcplus_screen_restore
L_d2e9: jmp short L_d28a
L_d2eb: mov word [bp-0xc],0x0
L_d2f0: cmp word [menu_command_key],0x4800
L_d2f6: jnz short L_d317
L_d2f8: mov word [bp-0xa],0x1
L_d2fd: mov_load ax,di
L_d2ff: dec ah
L_d301: sub_load al,al
L_d303: mov [bp-0x8],ax
L_d306: or_load ax,ax
L_d308: jl short L_d30d
L_d30a: jmp near L_d238
L_d30d: mov ah,[screen_bottom_row]
L_d311: mov [bp-0x8],ax
L_d314: jmp near L_d238
L_d317: mov word [bp-0xa],0x0
L_d31c: mov_load ax,di
L_d31e: or_load al,al
L_d320: jz short L_d327
L_d322: lea ax,[di-0x1]
L_d325: jmp short L_d311
L_d327: mov_load al,ah
L_d329: or_load al,al
L_d32b: jz short L_d33c
L_d32d: mov_load ax,di
L_d32f: mov_load al,ah
L_d331: dec al
L_d333: mov_load cx,ax
L_d335: mov al,[bp-0x4]
L_d338: mov_load ah,cl
L_d33a: jmp short L_d311
L_d33c: mov al,[bp-0x4]
L_d33f: jmp short L_d30d
L_d341: lea bx,[0x20c0]
L_d345: call ui_error_message
L_d348: pop si
L_d349: pop di
L_d34a: mov_load sp,bp
L_d34c: pop bp
L_d34d: ret

clipboard_run_and_paste:
        push bp
L_d34f: mov_load bp,sp
L_d351: sub sp,0xc
L_d354: push di
L_d355: push si
L_d356: mov word [bp-0x8],0x0
L_d35b: call display_snapshot
L_d35e: mov [bp-0xc],ax
L_d361: mov [bp-0xa],dx
L_d364: call clipboard_action_menu
L_d367: mov_load si,ax
L_d369: or_load si,si
L_d36b: jz short L_d3c5
L_d36d: cmp word [clipboard_count],0x0
L_d372: jnz short L_d379
L_d374: call sound_beep
L_d377: jmp short L_d3c5
L_d379: mov ax,0x2118
L_d37c: push ax
L_d37d: call ui_status_message
L_d380: pop bx
L_d381: cmp si,0x2
L_d384: jnz short L_d38b
L_d386: call clipboard_paste_single
L_d389: jmp short L_d3c5
L_d38b: mov [bp-0x2],si
L_d38e: sub_load si,si
L_d390: mov di,0xe798
L_d393: jmp short L_d3b6
L_d395: cmp word [bp-0x2],0x3
L_d399: jnz short L_d3a2
L_d39b: cmp byte [si-0x17a4],0x0
L_d3a0: jz short L_d3b2
L_d3a2: push di
L_d3a3: call uart_transmit_string
L_d3a6: push word [clipboard_separator]
L_d3aa: call uart_transmit_byte
L_d3ad: mov word [bp-0x8],0x1
L_d3b2: add di,0xd
L_d3b5: inc si
L_d3b6: cmp [clipboard_count],si
L_d3ba: jg short L_d395
L_d3bc: cmp word [bp-0x8],0x0
L_d3c0: jz short L_d3c5
L_d3c2: call uart_send_cr
L_d3c5: push word [bp-0xa]
L_d3c8: push word [bp-0xc]
L_d3cb: call keymap_restore_screen
L_d3ce: pop si
L_d3cf: pop di
L_d3d0: mov_load sp,bp
L_d3d2: pop bp
L_d3d3: ret

clipboard_paste_single:
        mov ax,0xe798
L_d3d7: push ax
L_d3d8: call uart_transmit_string
L_d3db: call uart_send_cr
L_d3de: mov ax,0xb6
L_d3e1: push ax
L_d3e2: mov ax,0xe7a5
L_d3e5: push ax
L_d3e6: mov ax,0xe798
L_d3e9: push ax
L_d3ea: call crt_memmove
L_d3ed: add sp,0x6
L_d3f0: mov byte [clipboard_names+182],0x0
L_d3f5: mov ax,0xe
L_d3f8: push ax
L_d3f9: mov ax,0xe85d
L_d3fc: push ax
L_d3fd: mov ax,0xe85c
L_d400: push ax
L_d401: call crt_memmove
L_d404: add sp,0x6
L_d407: mov byte [clipboard_tags+14],0x0
L_d40c: dec word [clipboard_count]
L_d410: ret

clipboard_name_is_new:
        push bp
L_d412: mov_load bp,sp
L_d414: sub sp,0xe
L_d417: push si
L_d418: mov ax,0xce6a
L_d41b: push ax
L_d41c: lea ax,[bp-0xe]
L_d41f: push ax
L_d420: call crt_strcpy
L_d423: pop bx
L_d424: pop bx
L_d425: lea ax,[bp-0xe]
L_d428: push ax
L_d429: call crt_strupr
L_d42c: pop bx
L_d42d: mov si,0xe798
L_d430: cmp si,0xe85b
L_d434: jnc short L_d44d
L_d436: lea ax,[bp-0xe]
L_d439: push ax
L_d43a: push si
L_d43b: call crt_strcmp
L_d43e: pop bx
L_d43f: pop bx
L_d440: or_load ax,ax
L_d442: jz short L_d449
L_d444: add si,0xd
L_d447: jmp short L_d430
L_d449: sub_load ax,ax
L_d44b: jmp short L_d450
L_d44d: mov ax,0x1
L_d450: pop si
L_d451: mov_load sp,bp
L_d453: pop bp
L_d454: ret

clipboard_edit_list:
        push bp
L_d456: mov_load bp,sp
L_d458: sub sp,0xc
L_d45b: push di
L_d45c: push si
L_d45d: mov ax,0x7576
L_d460: push ax
L_d461: call ui_window_save
L_d464: pop bx
L_d465: mov [bp-0xc],ax
L_d468: mov [bp-0xa],dx
L_d46b: call clipboard_draw_window
L_d46e: sub_load si,si
L_d470: push si
L_d471: call clipboard_draw_entries
L_d474: pop bx
L_d475: mov word [0x7a50],0x2710
L_d47b: mov ax,0x2124
L_d47e: push ax
L_d47f: call ui_status_message
L_d482: pop bx
L_d483: call dial_read_key
L_d486: mov [bp-0x4],ax
L_d489: sub ax,strict word 0x1b
L_d48c: jnz short L_d491
L_d48e: jmp near L_d74f
L_d491: sub ax,strict word 0x5
L_d494: jnz short L_d499
L_d496: jmp near L_d6ad
L_d499: sub ax,strict word 0x21
L_d49c: jnz short L_d4a1
L_d49e: jmp near L_d557
L_d4a1: sub ax,strict word 0x3
L_d4a4: jnz short L_d4a9
L_d4a6: jmp near L_d5db
L_d4a9: dec ax
L_d4aa: jnz short L_d4af
L_d4ac: jmp near L_d63f
L_d4af: sub ax,strict word 0xb
L_d4b2: jnz short L_d4b7
L_d4b4: jmp near L_d67d
L_d4b7: sub ax,strict word 0x4
L_d4ba: jnz short L_d4bf
L_d4bc: jmp near L_d6a3
L_d4bf: sub ax,strict word 0xd
L_d4c2: jnz short L_d4c7
L_d4c4: jmp near L_d557
L_d4c7: sub ax,strict word 0x3
L_d4ca: jnz short L_d4cf
L_d4cc: jmp near L_d5db
L_d4cf: dec ax
L_d4d0: jnz short L_d4d5
L_d4d2: jmp near L_d63f
L_d4d5: sub ax,strict word 0xb
L_d4d8: jnz short L_d4dd
L_d4da: jmp near L_d67d
L_d4dd: sub ax,strict word 0x4
L_d4e0: jnz short L_d4e5
L_d4e2: jmp near L_d6a3
L_d4e5: sub ax,0x468c
L_d4e8: jnz short L_d4ed
L_d4ea: jmp near L_d6f4
L_d4ed: sub ax,0x100
L_d4f0: jnz short L_d4f5
L_d4f2: jmp near L_d6fe
L_d4f5: sub ax,0x700
L_d4f8: jnz short L_d4fd
L_d4fa: jmp near L_d73e
L_d4fd: sub ax,0x100
L_d500: jnz short L_d505
L_d502: jmp near L_d6ad
L_d505: cmp word [bp-0x4],0x20
L_d509: jng short L_d511
L_d50b: cmp word [bp-0x4],0x7f
L_d50f: jl short L_d514
L_d511: jmp near L_d5e2
L_d514: mov word [bp-0x2],0x0
L_d519: mov di,[bp-0x2]
L_d51c: jmp short L_d542
L_d51e: inc si
L_d51f: cmp si,0xf
L_d522: jnz short L_d526
L_d524: sub_load si,si
L_d526: push word [bp-0x4]
L_d529: call aspect_serial_upper_byte
L_d52c: pop bx
L_d52d: mov_load cx,ax
L_d52f: mov_load ax,si
L_d531: mov bx,0xd
L_d534: imul bx
L_d536: mov_load bx,ax
L_d538: mov al,[bx-0x1868]
L_d53c: cbw
L_d53d: cmp_load ax,cx
L_d53f: jz short L_d547
L_d541: inc di
L_d542: cmp di,0xf
L_d545: jl short L_d51e
L_d547: cmp di,0xf
L_d54a: jnz short L_d54f
L_d54c: jmp near L_d5e2
L_d54f: push si
L_d550: call clipboard_draw_entries
L_d553: pop bx
L_d554: jmp near L_d47b
L_d557: call clipboard_check_full
L_d55a: or_load ax,ax
L_d55c: jz short L_d561
L_d55e: jmp near L_d47b
L_d561: mov ax,0x2162
L_d564: push ax
L_d565: call ui_status_message
L_d568: pop bx
L_d569: call clipboard_draw_window
L_d56c: mov al,[clipboard_count]
L_d56f: add al,0x5
L_d571: mov cl,0xf
L_d573: mov_load ch,al
L_d575: push cx
L_d576: push word [0x1f68]
L_d57a: call meta_editor_inverse
L_d57d: pop bx
L_d57e: push ax
L_d57f: mov ax,0xce6a
L_d582: push ax
L_d583: sub_load ax,ax
L_d585: push ax
L_d586: mov ax,0xc
L_d589: push ax
L_d58a: mov ax,0x3f9c
L_d58d: push ax
L_d58e: call dial_edit_number
L_d591: or_load ax,ax
L_d593: jng short L_d5d3
L_d595: mov ax,0xce6a
L_d598: push ax
L_d599: call crt_strupr
L_d59c: pop bx
L_d59d: call clipboard_name_is_new
L_d5a0: or_load ax,ax
L_d5a2: jz short L_d5be
L_d5a4: mov ax,0xce6a
L_d5a7: push ax
L_d5a8: mov ax,0xd
L_d5ab: imul word [clipboard_count]
L_d5af: add ax,0xe798
L_d5b2: push ax
L_d5b3: call crt_strcpy
L_d5b6: pop bx
L_d5b7: pop bx
L_d5b8: inc word [clipboard_count]
L_d5bc: jmp short L_d5d3
L_d5be: lea bx,[0x2174]
L_d5c2: call ui_error_message
L_d5c5: mov ax,0xd
L_d5c8: imul word [clipboard_count]
L_d5cc: mov_load bx,ax
L_d5ce: mov byte [bx-0x1868],0x0
L_d5d3: call clipboard_draw_window
L_d5d6: sub_load si,si
L_d5d8: jmp near L_d54f
L_d5db: cmp word [clipboard_count],0x0
L_d5e0: jnz short L_d5e8
L_d5e2: call sound_beep
L_d5e5: jmp near L_d47b
L_d5e8: mov ax,0xf
L_d5eb: lea cx,[si+0x1]
L_d5ee: sub_load ax,cx
L_d5f0: mov bx,0xd
L_d5f3: mov_load di,ax
L_d5f5: mul bx
L_d5f7: push ax
L_d5f8: mov_load ax,cx
L_d5fa: imul bx
L_d5fc: add ax,0xe798
L_d5ff: push ax
L_d600: mov_load ax,si
L_d602: imul bx
L_d604: add ax,0xe798
L_d607: push ax
L_d608: call crt_memmove
L_d60b: add sp,0x6
L_d60e: push di
L_d60f: lea ax,[si+0x1]
L_d612: add ax,0xe85c
L_d615: push ax
L_d616: mov_load ax,si
L_d618: add ax,0xe85c
L_d61b: push ax
L_d61c: call crt_memmove
L_d61f: add sp,0x6
L_d622: mov byte [clipboard_names+182],0x0
L_d627: dec word [clipboard_count]
L_d62b: call clipboard_draw_window
L_d62e: or_load si,si
L_d630: jz short L_d638
L_d632: cmp [clipboard_count],si
L_d636: jz short L_d63b
L_d638: jmp near L_d54f
L_d63b: dec si
L_d63c: jmp near L_d54f
L_d63f: cmp word [clipboard_count],0x0
L_d644: jz short L_d5e2
L_d646: mov ax,0x215a
L_d649: push ax
L_d64a: call ui_status_message
L_d64d: pop bx
L_d64e: mov_load ax,si
L_d650: add al,0x5
L_d652: mov cl,0xf
L_d654: mov_load ch,al
L_d656: push cx
L_d657: push word [0x1f68]
L_d65b: call meta_editor_inverse
L_d65e: pop bx
L_d65f: push ax
L_d660: mov_load ax,si
L_d662: mov cx,0xd
L_d665: imul cx
L_d667: add ax,0xe798
L_d66a: push ax
L_d66b: push ax
L_d66c: mov ax,0xc
L_d66f: push ax
L_d670: mov ax,0x3f9c
L_d673: push ax
L_d674: call dial_edit_number
L_d677: call clipboard_draw_window
L_d67a: jmp near L_d54f
L_d67d: sub_load di,di
L_d67f: mov si,0xe798
L_d682: jmp short L_d691
L_d684: sub_load al,al
L_d686: mov [di-0x17a4],al
L_d68a: add si,0xd
L_d68d: mov [si-0xd],al
L_d690: inc di
L_d691: cmp si,0xe85b
L_d695: jc short L_d684
L_d697: sub_load si,si
L_d699: mov [clipboard_count],si
L_d69d: call clipboard_draw_window
L_d6a0: jmp near L_d47b
L_d6a3: cmp word [clipboard_count],0x0
L_d6a8: jnz short L_d6dd
L_d6aa: call sound_beep
L_d6ad: cmp word [clipboard_count],0x0
L_d6b2: jnz short L_d6b7
L_d6b4: jmp near L_d47b
L_d6b7: push si
L_d6b8: push word [0x1f6a]
L_d6bc: push si
L_d6bd: call clipboard_draw_entry
L_d6c0: add sp,0x6
L_d6c3: inc si
L_d6c4: cmp si,0xf
L_d6c7: jnz short L_d6cb
L_d6c9: sub_load si,si
L_d6cb: mov_load ax,si
L_d6cd: mov cx,0xd
L_d6d0: imul cx
L_d6d2: mov_load bx,ax
L_d6d4: cmp byte [bx-0x1868],0x0
L_d6d9: jnz short L_d72a
L_d6db: jmp short L_d6c3
L_d6dd: cmp byte [si-0x17a4],0x1
L_d6e2: sbb_load al,al
L_d6e4: and al,0x10
L_d6e6: mov [si-0x17a4],al
L_d6ea: call clipboard_draw_window
L_d6ed: push si
L_d6ee: call clipboard_draw_entries
L_d6f1: pop bx
L_d6f2: jmp short L_d6ad
L_d6f4: cmp word [clipboard_count],0x0
L_d6f9: jz short L_d705
L_d6fb: jmp near L_d5d6
L_d6fe: cmp word [clipboard_count],0x0
L_d703: jnz short L_d708
L_d705: jmp near L_d47b
L_d708: push si
L_d709: push word [0x1f6a]
L_d70d: push si
L_d70e: call clipboard_draw_entry
L_d711: add sp,0x6
L_d714: dec si
L_d715: jns short L_d71a
L_d717: mov si,0xe
L_d71a: mov_load ax,si
L_d71c: mov cx,0xd
L_d71f: imul cx
L_d721: mov_load bx,ax
L_d723: cmp byte [bx-0x1868],0x0
L_d728: jz short L_d714
L_d72a: push si
L_d72b: push word [0x1f68]
L_d72f: call meta_editor_inverse
L_d732: pop bx
L_d733: push ax
L_d734: push si
L_d735: call clipboard_draw_entry
L_d738: add sp,0x6
L_d73b: jmp near L_d47b
L_d73e: cmp word [clipboard_count],0x0
L_d743: jnz short L_d748
L_d745: jmp near L_d47b
L_d748: mov si,[clipboard_count]
L_d74c: jmp near L_d63b
L_d74f: push word [bp-0xa]
L_d752: push word [bp-0xc]
L_d755: mov ax,0x7576
L_d758: push ax
L_d759: call ui_window_restore
L_d75c: add sp,0x6
L_d75f: mov ax,[mouse_scale_x]
L_d762: mov [0x7a50],ax
L_d765: pop si
L_d766: pop di
L_d767: mov_load sp,bp
L_d769: pop bp
L_d76a: ret

clipboard_draw_entries:
        push bp
L_d76c: mov_load bp,sp
L_d76e: push di
L_d76f: push si
L_d770: sub_load di,di
L_d772: mov_load si,di
L_d774: jmp short L_d79a
L_d776: cmp di,0xf
L_d779: jnl short L_d79f
L_d77b: cmp [bp+0x4],si
L_d77e: jnz short L_d78c
L_d780: push di
L_d781: push word [0x1f68]
L_d785: call meta_editor_inverse
L_d788: pop bx
L_d789: push ax
L_d78a: jmp short L_d791
L_d78c: push di
L_d78d: push word [0x1f6a]
L_d791: push si
L_d792: call clipboard_draw_entry
L_d795: add sp,0x6
L_d798: inc si
L_d799: inc di
L_d79a: cmp si,0xf
L_d79d: jl short L_d776
L_d79f: pop si
L_d7a0: pop di
L_d7a1: mov_load sp,bp
L_d7a3: pop bp
L_d7a4: ret

clipboard_draw_entry:
        push bp
L_d7a6: mov_load bp,sp
L_d7a8: push si
L_d7a9: add word [bp+0x4],0x5
L_d7ad: mov ax,0xd
L_d7b0: imul word [bp+0x8]
L_d7b3: add ax,0xe798
L_d7b6: push ax
L_d7b7: mov ax,0x7582
L_d7ba: push ax
L_d7bb: push word [bp+0x6]
L_d7be: mov ah,[bp+0x4]
L_d7c1: sub_load al,al
L_d7c3: mov_load cx,ax
L_d7c5: mov al,0xf
L_d7c7: push ax
L_d7c8: mov_load si,cx
L_d7ca: call ui_printf
L_d7cd: add sp,0x8
L_d7d0: mov bx,[bp+0x8]
L_d7d3: mov al,[bx-0x17a4]
L_d7d7: cbw
L_d7d8: push ax
L_d7d9: mov ax,0x7585
L_d7dc: push ax
L_d7dd: push word [0x1f68]
L_d7e1: or si,0xe
L_d7e4: push si
L_d7e5: call ui_printf
L_d7e8: add sp,0x8
L_d7eb: pop si
L_d7ec: mov_load sp,bp
L_d7ee: pop bp
L_d7ef: ret

clipboard_draw_window:
        mov ax,0x30c
L_d7f3: push ax
L_d7f4: push word [0x1f6a]
L_d7f8: mov ax,0x2184
L_d7fb: push ax
L_d7fc: call ui_write_string
L_d7ff: sub_load ax,ax
L_d801: push ax
L_d802: mov ax,0x50e
L_d805: push ax
L_d806: mov ax,0x141c
L_d809: push ax
L_d80a: push word [0x1f68]
L_d80e: call erase_scroll_up
L_d811: mov ax,0x270f
L_d814: push ax
L_d815: call clipboard_draw_entries
L_d818: pop bx
L_d819: ret

clipboard_check_full:
        cmp word [clipboard_count],0xf
L_d81f: jnz short L_d82c
L_d821: lea bx,[0x2198]
L_d825: call ui_error_message
L_d828: mov ax,0x1
L_d82b: ret
L_d82c: sub_load ax,ax
L_d82e: ret
; bytes REA does not decode as code
L_d82f: db 0x00

SECTION rd8bd start=1888 vstart=0xd8bd

redisplay_export_history:
        push bp
L_d8be: mov_load bp,sp
L_d8c0: sub sp,0x4
L_d8c3: push di
L_d8c4: push si
L_d8c5: mov ax,[history_ring_head]
L_d8c8: dec ax
L_d8c9: mov [redisplay_newest_byte],ax
L_d8cc: cmp word [history_ring_wrapped],0x0
L_d8d1: jnz short L_d8e1
L_d8d3: mov ax,[history_ring_start]
L_d8d6: cmp [history_ring_head],ax
L_d8da: jnz short L_d8f1
L_d8dc: mov ax,0x1
L_d8df: jmp short L_d956
L_d8e1: mov ax,[history_ring_start]
L_d8e4: cmp [history_ring_head],ax
L_d8e8: jnz short L_d8f1
L_d8ea: mov ax,[history_ring_end]
L_d8ed: dec ax
L_d8ee: mov [redisplay_newest_byte],ax
L_d8f1: mov ax,0x7724
L_d8f4: push ax
L_d8f5: push word [bp+0x4]
L_d8f8: call crt_fopen
L_d8fb: pop bx
L_d8fc: pop bx
L_d8fd: mov_load si,ax
L_d8ff: or_load si,si
L_d901: jz short L_d8dc
L_d903: cmp word [history_ring_wrapped],0x0
L_d908: jz short L_d90f
L_d90a: mov ax,[history_ring_head]
L_d90d: jmp short L_d912
L_d90f: mov ax,[history_ring_start]
L_d912: mov [history_cursor],ax
L_d915: call history_skip_wrap_cr
L_d918: les bx,word [history_cursor]
L_d91c: mov al,[es:bx]
L_d91f: mov [bp-0x1],al
L_d922: cmp al,0xd
L_d924: jnz short L_d930
L_d926: push si
L_d927: mov ax,0x7727
L_d92a: push ax
L_d92b: call crt_fputs
L_d92e: jmp short L_d939
L_d930: push si
L_d931: mov al,[bp-0x1]
L_d934: cbw
L_d935: push ax
L_d936: call crt_putc
L_d939: pop bx
L_d93a: pop bx
L_d93b: mov_load di,ax
L_d93d: cmp di,0xffffffffffffffff
L_d940: jnz short L_d948
L_d942: test byte [si+0x6],0x20
L_d946: jnz short L_d8dc
L_d948: call history_step_forward
L_d94b: or_load ax,ax
L_d94d: jnz short L_d918
L_d94f: push si
L_d950: call crt_fclose
L_d953: pop bx
L_d954: sub_load ax,ax
L_d956: pop si
L_d957: pop di
L_d958: mov_load sp,bp
L_d95a: pop bp
L_d95b: ret

redisplay_main_loop:
        push bp
L_d95d: mov_load bp,sp
L_d95f: push si
L_d960: mov ax,[redisplay_newest_byte]
L_d963: mov [history_cursor],ax
L_d966: mov ax,[screen_last_row]
L_d969: mov [redisplay_view_rows],ax
L_d96c: push ax
L_d96d: mov ax,0x1
L_d970: push ax
L_d971: call history_back_lines
L_d974: mov ax,[history_cursor]
L_d977: mov [redisplay_last_page],ax
L_d97a: call redisplay_draw_view
L_d97d: push word [0x75d6]
L_d981: mov ax,0x1
L_d984: push ax
L_d985: call redisplay_footer_message
L_d988: sub_load ax,ax
L_d98a: mov [redisplay_down_repeat],ax
L_d98d: mov [redisplay_find_active],ax
L_d990: mov [redisplay_find_row],ax
L_d993: call dial_read_key
L_d996: mov_load si,ax
L_d998: cmp si,0x61
L_d99b: jc short L_d9a6
L_d99d: cmp si,0x7a
L_d9a0: ja short L_d9a6
L_d9a2: and si,0xdf
L_d9a6: cmp si,0x46
L_d9a9: jz short L_d9bf
L_d9ab: cmp word [redisplay_find_active],0x0
L_d9b0: jz short L_d9bf
L_d9b2: mov word [redisplay_find_active],0x0
L_d9b8: push word [redisplay_find_row]
L_d9bc: call redisplay_unhighlight_row
L_d9bf: cmp si,0x5000
L_d9c3: jnz short L_d9d7
L_d9c5: call redisplay_line_down
L_d9c8: or_load ax,ax
L_d9ca: jnz short L_d9cf
L_d9cc: call redisplay_beep_flush_keys
L_d9cf: mov word [redisplay_down_repeat],0x1
L_d9d5: jmp short L_d993
L_d9d7: mov word [redisplay_down_repeat],0x0
L_d9dd: mov_load ax,si
L_d9df: sub ax,strict word 0x1b
L_d9e2: jz short L_da57
L_d9e4: sub ax,strict word 0x28
L_d9e7: jz short L_da17
L_d9e9: sub ax,strict word 0x3
L_d9ec: jz short L_da1d
L_d9ee: sub ax,strict word 0x11
L_d9f1: jz short L_da31
L_d9f3: sub ax,0x46a9
L_d9f6: jz short L_da37
L_d9f8: sub ax,0x100
L_d9fb: jz short L_da43
L_d9fd: sub ax,0x100
L_da00: jz short L_da48
L_da02: sub ax,0x600
L_da05: jz short L_da4d
L_da07: sub ax,0x200
L_da0a: jz short L_da52
L_da0c: sub ax,0x3200
L_da0f: jz short L_da17
L_da11: call redisplay_beep_flush_keys
L_da14: jmp near L_d993
L_da17: call clipboard_run_and_paste
L_da1a: jmp near L_d993
L_da1d: cmp word [redisplay_find_active],0x0
L_da22: jz short L_da2b
L_da24: push word [redisplay_find_row]
L_da28: call redisplay_unhighlight_row
L_da2b: call redisplay_find_prompt
L_da2e: jmp near L_d993
L_da31: call redisplay_write_to_file
L_da34: jmp near L_d993
L_da37: call redisplay_go_oldest
L_da3a: or_load ax,ax
L_da3c: jz short L_da41
L_da3e: jmp near L_d993
L_da41: jmp short L_da11
L_da43: call redisplay_line_up
L_da46: jmp short L_da3a
L_da48: call redisplay_page_up
L_da4b: jmp short L_da3a
L_da4d: call redisplay_go_newest
L_da50: jmp short L_da3a
L_da52: call redisplay_page_down
L_da55: jmp short L_da3a
L_da57: pop si
L_da58: mov_load sp,bp
L_da5a: pop bp
L_da5b: ret

redisplay_line_down:
        push si
L_da5d: mov ax,[history_cursor]
L_da60: cmp [redisplay_last_page],ax
L_da64: jnz short L_da6a
L_da66: sub_load ax,ax
L_da68: pop si
L_da69: ret
L_da6a: mov ax,0x1
L_da6d: push ax
L_da6e: call history_forward_lines
L_da71: mov si,[history_cursor]
L_da75: call redisplay_past_last_page
L_da78: or_load ax,ax
L_da7a: jz short L_da89
L_da7c: mov si,[redisplay_last_page]
L_da80: mov [history_cursor],si
L_da84: call redisplay_draw_view
L_da87: jmp short L_dac3
L_da89: cmp word [redisplay_down_repeat],0x0
L_da8e: jz short L_da9b
L_da90: mov ax,[0xe88a]
L_da93: mov [history_cursor],ax
L_da96: mov ax,0x1
L_da99: jmp short L_da9f
L_da9b: mov ax,[redisplay_view_rows]
L_da9e: dec ax
L_da9f: push ax
L_daa0: call history_forward_lines
L_daa3: mov ax,[history_cursor]
L_daa6: mov [0xe88a],ax
L_daa9: mov ax,0x1
L_daac: push ax
L_daad: sub_load cx,cx
L_daaf: push cx
L_dab0: push word [0xe8a2]
L_dab4: push word [terminal_attr_normal]
L_dab8: call erase_scroll_up
L_dabb: mov ax,[redisplay_view_rows]
L_dabe: dec ax
L_dabf: push ax
L_dac0: call redisplay_draw_line
L_dac3: mov [history_cursor],si
L_dac7: mov ax,0x1
L_daca: pop si
L_dacb: ret

redisplay_line_up:
        push si
L_dacd: mov ax,0x1
L_dad0: push ax
L_dad1: sub_load ax,ax
L_dad3: push ax
L_dad4: call history_back_lines
L_dad7: or_load ax,ax
L_dad9: jz short L_db0a
L_dadb: mov si,[history_cursor]
L_dadf: call history_at_oldest
L_dae2: or_load ax,ax
L_dae4: jz short L_daeb
L_dae6: call redisplay_draw_view
L_dae9: jmp short L_db03
L_daeb: mov ax,0x1
L_daee: push ax
L_daef: sub_load ax,ax
L_daf1: push ax
L_daf2: push word [0xe8a2]
L_daf6: push word [terminal_attr_normal]
L_dafa: call erase_scroll_down
L_dafd: sub_load ax,ax
L_daff: push ax
L_db00: call redisplay_draw_line
L_db03: mov [history_cursor],si
L_db07: mov ax,0x1
L_db0a: pop si
L_db0b: ret

redisplay_page_down:
        push si
L_db0d: mov ax,[history_cursor]
L_db10: cmp [redisplay_last_page],ax
L_db14: jnz short L_db1a
L_db16: sub_load ax,ax
L_db18: pop si
L_db19: ret
L_db1a: push word [redisplay_view_rows]
L_db1e: call history_forward_lines
L_db21: mov si,[history_cursor]
L_db25: call redisplay_past_last_page
L_db28: or_load ax,ax
L_db2a: jz short L_db34
L_db2c: mov si,[redisplay_last_page]
L_db30: mov [history_cursor],si
L_db34: call redisplay_draw_view
L_db37: mov [history_cursor],si
L_db3b: mov ax,0x1
L_db3e: pop si
L_db3f: ret

redisplay_page_up:
        push si
L_db41: push word [redisplay_view_rows]
L_db45: sub_load ax,ax
L_db47: push ax
L_db48: call history_back_lines
L_db4b: or_load ax,ax
L_db4d: jz short L_db5d
L_db4f: mov si,[history_cursor]
L_db53: call redisplay_draw_view
L_db56: mov [history_cursor],si
L_db5a: mov ax,0x1
L_db5d: pop si
L_db5e: ret

redisplay_go_oldest:
        call history_at_oldest
L_db62: or_load ax,ax
L_db64: jz short L_db69
L_db66: sub_load ax,ax
L_db68: ret
L_db69: cmp word [history_ring_wrapped],0x0
L_db6e: jz short L_db75
L_db70: mov ax,[history_ring_head]
L_db73: jmp short L_db78
L_db75: mov ax,[history_ring_start]
L_db78: mov [history_cursor],ax
L_db7b: call redisplay_draw_view
L_db7e: mov ax,0x1
L_db81: ret

redisplay_go_newest:
        mov ax,[history_cursor]
L_db85: cmp [redisplay_last_page],ax
L_db89: jnz short L_db8e
L_db8b: sub_load ax,ax
L_db8d: ret
L_db8e: mov ax,[redisplay_last_page]
L_db91: mov [history_cursor],ax
L_db94: call redisplay_draw_view
L_db97: mov ax,0x1
L_db9a: ret

redisplay_find_prompt:
        push bp
L_db9c: mov_load bp,sp
L_db9e: sub sp,0x1a
L_dba1: push si
L_dba2: mov ax,0x7618
L_dba5: push ax
L_dba6: mov ax,0x1
L_dba9: push ax
L_dbaa: call redisplay_footer_message
L_dbad: call cursor_shape_show
L_dbb0: mov ax,[0x7a84]
L_dbb3: add ax,strict word 0x11
L_dbb6: push ax
L_dbb7: push word [0x1f6e]
L_dbbb: mov ax,0x8fba
L_dbbe: push ax
L_dbbf: push ax
L_dbc0: mov ax,0x18
L_dbc3: push ax
L_dbc4: mov ax,0x3f9c
L_dbc7: push ax
L_dbc8: call dial_edit_number
L_dbcb: mov_load si,ax
L_dbcd: call cursor_shape_hide
L_dbd0: or_load si,si
L_dbd2: jng short L_dc0c
L_dbd4: mov ax,0x8fba
L_dbd7: push ax
L_dbd8: lea ax,[bp-0x1a]
L_dbdb: push ax
L_dbdc: call crt_strcpy
L_dbdf: pop bx
L_dbe0: pop bx
L_dbe1: lea ax,[bp-0x1a]
L_dbe4: push ax
L_dbe5: call crt_strupr
L_dbe8: pop bx
L_dbe9: push si
L_dbea: lea ax,[bp-0x1a]
L_dbed: push ax
L_dbee: call redisplay_find_text
L_dbf1: pop bx
L_dbf2: pop bx
L_dbf3: or_load ax,ax
L_dbf5: jnz short L_dc0c
L_dbf7: call redisplay_beep_flush_keys
L_dbfa: mov ax,0x75d8
L_dbfd: push ax
L_dbfe: mov ax,0x1e
L_dc01: push ax
L_dc02: call redisplay_footer_message
L_dc05: mov ax,0x19
L_dc08: push ax
L_dc09: call ui_tick_delay
L_dc0c: push word [0x75d6]
L_dc10: mov ax,0x1
L_dc13: push ax
L_dc14: call redisplay_footer_message
L_dc17: pop si
L_dc18: mov_load sp,bp
L_dc1a: pop bp
L_dc1b: ret

redisplay_find_text:
        push bp
L_dc1d: mov_load bp,sp
L_dc1f: sub sp,0x14
L_dc22: push di
L_dc23: mov ax,[bp+0x4]
L_dc26: mov [bp-0x8],ax
L_dc29: sub_load di,di
L_dc2b: mov [bp-0x6],di
L_dc2e: mov [bp-0x4],di
L_dc31: mov [bp-0x14],di
L_dc34: mov [bp-0x12],di
L_dc37: mov ax,[history_cursor]
L_dc3a: mov [bp-0x10],ax
L_dc3d: mov [bp-0xe],ax
L_dc40: cmp [redisplay_find_active],di
L_dc44: jz short L_dc6b
L_dc46: mov di,[redisplay_find_row]
L_dc4a: mov ax,[redisplay_find_column]
L_dc4d: mov [bp-0x4],ax
L_dc50: mov ax,[redisplay_find_line]
L_dc53: mov [bp-0xe],ax
L_dc56: mov ax,[redisplay_find_pos]
L_dc59: mov [history_cursor],ax
L_dc5c: call history_step_forward
L_dc5f: or_load ax,ax
L_dc61: jnz short L_dc84
L_dc63: sub_load ax,ax
L_dc65: mov [redisplay_find_active],ax
L_dc68: jmp near L_dd63
L_dc6b: cmp [history_ring_wrapped],di
L_dc6f: jz short L_dc84
L_dc71: cmp [history_ring_head],ax
L_dc75: jnz short L_dc84
L_dc77: les bx,word [history_cursor]
L_dc7b: cmp byte [es:bx],0xd
L_dc7f: jnz short L_dc84
L_dc81: mov di,0xffff
L_dc84: mov word [bp-0xa],0x0
L_dc89: mov [bp-0xc],di
L_dc8c: les bx,word [history_cursor]
L_dc90: mov al,[es:bx]
L_dc93: cbw
L_dc94: mov_load bx,ax
L_dc96: test byte [bx+0x7caf],0x2
L_dc9b: jz short L_dca8
L_dc9d: mov bx,[history_cursor]
L_dca1: mov al,[es:bx]
L_dca4: sub al,0x20
L_dca6: jmp short L_dcaf
L_dca8: mov bx,[history_cursor]
L_dcac: mov al,[es:bx]
L_dcaf: mov [bp-0x1],al
L_dcb2: mov bx,[bp-0x8]
L_dcb5: cmp [bx],al
L_dcb7: jnz short L_dce1
L_dcb9: cmp word [bp-0x6],0x0
L_dcbd: jnz short L_dcd1
L_dcbf: mov ax,[history_cursor]
L_dcc2: mov [bp-0xa],ax
L_dcc5: mov ax,[bp-0xc]
L_dcc8: mov [bp-0x12],ax
L_dccb: mov ax,[bp-0x4]
L_dcce: mov [bp-0x14],ax
L_dcd1: mov ax,[bp+0x6]
L_dcd4: inc word [bp-0x6]
L_dcd7: cmp [bp-0x6],ax
L_dcda: jz short L_dd4d
L_dcdc: inc word [bp-0x8]
L_dcdf: jmp short L_dd11
L_dce1: cmp word [bp-0xa],0x0
L_dce5: jz short L_dd06
L_dce7: mov ax,[bp-0xa]
L_dcea: mov [history_cursor],ax
L_dced: mov ax,[bp-0x12]
L_dcf0: mov [bp-0xc],ax
L_dcf3: mov ax,[bp-0x14]
L_dcf6: mov [bp-0x4],ax
L_dcf9: mov bx,[bp+0x4]
L_dcfc: mov al,[bx]
L_dcfe: mov [bp-0x1],al
L_dd01: mov word [bp-0xa],0x0
L_dd06: mov word [bp-0x6],0x0
L_dd0b: mov ax,[bp+0x4]
L_dd0e: mov [bp-0x8],ax
L_dd11: call history_step_forward
L_dd14: or_load ax,ax
L_dd16: jz short L_dd44
L_dd18: inc word [bp-0x4]
L_dd1b: cmp word [bp-0x4],0x50
L_dd1f: jz short L_dd2a
L_dd21: cmp byte [bp-0x1],0xd
L_dd25: jz short L_dd2a
L_dd27: jmp near L_dc8c
L_dd2a: inc word [bp-0xc]
L_dd2d: mov ax,[history_cursor]
L_dd30: mov [bp-0xe],ax
L_dd33: sub_load ax,ax
L_dd35: mov [bp-0x6],ax
L_dd38: mov [bp-0x4],ax
L_dd3b: mov ax,[bp+0x4]
L_dd3e: mov [bp-0x8],ax
L_dd41: jmp near L_dc8c
L_dd44: mov ax,[bp-0x10]
L_dd47: mov [history_cursor],ax
L_dd4a: jmp near L_dc63
L_dd4d: push ax
L_dd4e: push word [bp-0x10]
L_dd51: push word [bp-0xc]
L_dd54: push word [bp-0xe]
L_dd57: push word [bp-0xa]
L_dd5a: call redisplay_show_find_match
L_dd5d: add sp,0xa
L_dd60: mov ax,0x1
L_dd63: pop di
L_dd64: mov_load sp,bp
L_dd66: pop bp
L_dd67: ret

redisplay_show_find_match:
        push bp
L_dd69: mov_load bp,sp
L_dd6b: sub sp,0x6
L_dd6e: push si
L_dd6f: mov si,[bp+0x8]
L_dd72: mov word [bp-0x2],0x0
L_dd77: mov ax,[screen_rows]
L_dd7a: dec ax
L_dd7b: cmp_load ax,si
L_dd7d: jg short L_dd8c
L_dd7f: mov ax,[bp+0x6]
L_dd82: mov [history_cursor],ax
L_dd85: mov word [bp-0x2],0x1
L_dd8a: sub_load si,si
L_dd8c: call redisplay_past_last_page
L_dd8f: or_load ax,ax
L_dd91: jz short L_dde3
L_dd93: mov ax,[redisplay_last_page]
L_dd96: mov [history_cursor],ax
L_dd99: mov [bp+0x6],ax
L_dd9c: cmp ax,[bp+0xa]
L_dd9f: jz short L_dda6
L_dda1: mov word [bp-0x2],0x1
L_dda6: mov ax,[history_cursor]
L_dda9: mov [bp-0x4],ax
L_ddac: sub_load si,si
L_ddae: jmp short L_ddc2
L_ddb0: mov ax,[history_cursor]
L_ddb3: cmp [bp-0x6],ax
L_ddb6: jz short L_dddd
L_ddb8: inc si
L_ddb9: mov ax,[bp-0x6]
L_ddbc: mov [history_cursor],ax
L_ddbf: mov [bp+0x6],ax
L_ddc2: mov [bp-0x6],ax
L_ddc5: lea ax,[bp-0x6]
L_ddc8: push ax
L_ddc9: mov cx,0x1
L_ddcc: push cx
L_ddcd: call history_ptr_forward_lines
L_ddd0: push word [bp-0x6]
L_ddd3: push word [bp+0x4]
L_ddd6: call history_pos_before
L_ddd9: or_load ax,ax
L_dddb: jz short L_ddb0
L_dddd: mov ax,[bp-0x4]
L_dde0: mov [history_cursor],ax
L_dde3: cmp word [bp-0x2],0x0
L_dde7: jz short L_ddf2
L_dde9: mov ax,[history_cursor]
L_ddec: mov [bp+0xa],ax
L_ddef: call redisplay_draw_view
L_ddf2: push si
L_ddf3: push word [0x1f6c]
L_ddf7: call redisplay_paint_row
L_ddfa: mov_load ax,si
L_ddfc: mov_load ah,al
L_ddfe: sub_load al,al
L_de00: push ax
L_de01: call video_cell_offset
L_de04: mov [bp-0x2],ax
L_de07: mov ax,[bp+0x6]
L_de0a: mov [history_cursor],ax
L_de0d: mov word [redisplay_find_column],0x1
L_de13: mov [bp+0x8],si
L_de16: mov si,[bp-0x2]
L_de19: jmp short L_de24
L_de1b: call history_step_forward
L_de1e: inc si
L_de1f: inc si
L_de20: inc word [redisplay_find_column]
L_de24: mov ax,[history_cursor]
L_de27: cmp [bp+0x4],ax
L_de2a: jnz short L_de1b
L_de2c: inc si
L_de2d: jmp short L_de39
L_de2f: push word [0x1f6e]
L_de33: push si
L_de34: call text_write_char
L_de37: inc si
L_de38: inc si
L_de39: mov ax,[bp+0xc]
L_de3c: dec word [bp+0xc]
L_de3f: or_load ax,ax
L_de41: jnz short L_de2f
L_de43: mov ax,[bp+0xa]
L_de46: mov [history_cursor],ax
L_de49: mov ax,[bp+0x4]
L_de4c: mov [redisplay_find_pos],ax
L_de4f: mov ax,[bp+0x8]
L_de52: mov [redisplay_find_row],ax
L_de55: mov ax,[bp+0x6]
L_de58: mov [redisplay_find_line],ax
L_de5b: mov word [redisplay_find_active],0x1
L_de61: pop si
L_de62: mov_load sp,bp
L_de64: pop bp
L_de65: ret

redisplay_write_to_file:
        push bp
L_de67: mov_load bp,sp
L_de69: sub sp,0x12
L_de6c: push di
L_de6d: push si
L_de6e: mov ax,[history_cursor]
L_de71: mov [bp-0x12],ax
L_de74: call redisplay_open_output_file
L_de77: mov_load di,ax
L_de79: or_load di,di
L_de7b: jnz short L_de80
L_de7d: jmp near L_e1fa
L_de80: call redisplay_ask_write_scope
L_de83: mov [bp-0x2],ax
L_de86: dec ax
L_de87: jnz short L_ded4
L_de89: cmp word [history_ring_wrapped],0x0
L_de8e: jz short L_de95
L_de90: mov ax,[history_ring_head]
L_de93: jmp short L_de98
L_de95: mov ax,[history_ring_start]
L_de98: mov [history_cursor],ax
L_de9b: call history_skip_wrap_cr
L_de9e: sub_load ax,ax
L_dea0: push ax
L_dea1: call redisplay_write_footer
L_dea4: mov [bp-0xe],di
L_dea7: les bx,word [history_cursor]
L_deab: mov al,[es:bx]
L_deae: mov [bp-0x1],al
L_deb1: cmp al,0xd
L_deb3: jnz short L_debf
L_deb5: push di
L_deb6: mov ax,0x772a
L_deb9: push ax
L_deba: call crt_fputs
L_debd: jmp short L_dec8
L_debf: push di
L_dec0: mov al,[bp-0x1]
L_dec3: cbw
L_dec4: push ax
L_dec5: call crt_putc
L_dec8: pop bx
L_dec9: pop bx
L_deca: call history_step_forward
L_decd: or_load ax,ax
L_decf: jnz short L_dea7
L_ded1: jmp near L_e1df
L_ded4: mov [bp-0xe],di
L_ded7: cmp word [bp-0x2],0x0
L_dedb: jz short L_dee0
L_dedd: jmp near L_e1df
L_dee0: mov ax,[screen_rows]
L_dee3: dec ax
L_dee4: dec ax
L_dee5: mov [bp-0x10],ax
L_dee8: sub_load ax,ax
L_deea: mov [redisplay_block_anchor],ax
L_deed: mov [redisplay_block_cursor],ax
L_def0: push ax
L_def1: call redisplay_block_footer
L_def4: sub_load ax,ax
L_def6: push ax
L_def7: call redisplay_highlight_row
L_defa: mov ax,[history_cursor]
L_defd: mov [bp-0x8],ax
L_df00: sub_load si,si
L_df02: mov [bp-0x2],si
L_df05: cmp word [bp-0x2],0x0
L_df09: jz short L_df0e
L_df0b: jmp near L_e1df
L_df0e: call dial_read_key
L_df11: mov_load di,ax
L_df13: cmp di,0x5000
L_df17: jz short L_df1c
L_df19: jmp near L_dffc
L_df1c: cmp [bp-0x10],si
L_df1f: jz short L_df9a
L_df21: mov ax,[history_cursor]
L_df24: cmp [redisplay_last_page],ax
L_df28: jnz short L_df50
L_df2a: mov ax,[bp-0x8]
L_df2d: mov [bp-0xc],ax
L_df30: lea ax,[bp-0xc]
L_df33: push ax
L_df34: mov ax,0x1
L_df37: push ax
L_df38: call history_ptr_forward_lines
L_df3b: cmp word [history_ring_wrapped],0x0
L_df40: jnz short L_df50
L_df42: mov ax,[bp-0xc]
L_df45: cmp [redisplay_newest_byte],ax
L_df49: jnz short L_df50
L_df4b: call redisplay_beep_flush_keys
L_df4e: jmp short L_df05
L_df50: cmp word [redisplay_block_marking],0x0
L_df55: jz short L_df83
L_df57: push word [bp-0x8]
L_df5a: push word [redisplay_block_anchor]
L_df5e: call history_pos_not_after
L_df61: or_load ax,ax
L_df63: jz short L_df6e
L_df65: lea ax,[si+0x1]
L_df68: push ax
L_df69: call redisplay_highlight_row
L_df6c: jmp short L_df76
L_df6e: push si
L_df6f: lea ax,[si+0x1]
L_df72: push ax
L_df73: call redisplay_move_highlight
L_df76: mov ax,0xe88c
L_df79: push ax
L_df7a: mov ax,0x1
L_df7d: push ax
L_df7e: call history_ptr_forward_lines
L_df81: jmp short L_df8b
L_df83: push si
L_df84: lea ax,[si+0x1]
L_df87: push ax
L_df88: call redisplay_move_highlight
L_df8b: inc si
L_df8c: lea ax,[bp-0x8]
L_df8f: push ax
L_df90: mov ax,0x1
L_df93: push ax
L_df94: call history_ptr_forward_lines
L_df97: jmp near L_df05
L_df9a: mov ax,[history_cursor]
L_df9d: cmp [redisplay_last_page],ax
L_dfa1: jz short L_dfc0
L_dfa3: lea ax,[bp-0x8]
L_dfa6: push ax
L_dfa7: mov ax,0x1
L_dfaa: push ax
L_dfab: call history_ptr_forward_lines
L_dfae: cmp word [redisplay_block_marking],0x0
L_dfb3: jz short L_dfc0
L_dfb5: mov ax,0xe88c
L_dfb8: push ax
L_dfb9: mov ax,0x1
L_dfbc: push ax
L_dfbd: call history_ptr_forward_lines
L_dfc0: cmp word [redisplay_block_marking],0x0
L_dfc5: jz short L_dfe1
L_dfc7: push word [redisplay_block_anchor]
L_dfcb: push word [bp-0x8]
L_dfce: call history_pos_not_after
L_dfd1: or_load ax,ax
L_dfd3: jnz short L_dfe1
L_dfd5: call redisplay_line_down
L_dfd8: or_load ax,ax
L_dfda: jnz short L_dff3
L_dfdc: call redisplay_beep_flush_keys
L_dfdf: jmp short L_dff3
L_dfe1: push si
L_dfe2: call redisplay_unhighlight_row
L_dfe5: call redisplay_line_down
L_dfe8: or_load ax,ax
L_dfea: jnz short L_dfef
L_dfec: call redisplay_beep_flush_keys
L_dfef: push si
L_dff0: call redisplay_highlight_row
L_dff3: mov word [redisplay_down_repeat],0x1
L_dff9: jmp near L_df05
L_dffc: mov word [redisplay_down_repeat],0x0
L_e002: sub ax,strict word 0xd
L_e005: jz short L_e01a
L_e007: sub ax,strict word 0xe
L_e00a: jnz short L_e00f
L_e00c: jmp near L_e121
L_e00f: sub ax,0x47e5
L_e012: jnz short L_e017
L_e014: jmp near L_e137
L_e017: jmp near L_df4b
L_e01a: cmp word [redisplay_block_marking],0x0
L_e01f: jnz short L_e04e
L_e021: mov ax,[history_cursor]
L_e024: mov [bp-0xa],ax
L_e027: push si
L_e028: call history_forward_lines
L_e02b: mov ax,[history_cursor]
L_e02e: mov [redisplay_block_cursor],ax
L_e031: mov [redisplay_block_anchor],ax
L_e034: mov ax,[bp-0xa]
L_e037: mov [history_cursor],ax
L_e03a: mov ax,0x1
L_e03d: push ax
L_e03e: call redisplay_block_footer
L_e041: mov word [redisplay_block_marking],0x1
L_e047: push si
L_e048: call redisplay_highlight_row
L_e04b: jmp near L_df05
L_e04e: push si
L_e04f: call history_forward_lines
L_e052: mov ax,[history_cursor]
L_e055: cmp [bp-0xa],ax
L_e058: jnz short L_e064
L_e05a: mov [bp-0x6],si
L_e05d: mov word [bp-0x4],0x1
L_e062: jmp short L_e06f
L_e064: mov [bp-0x6],si
L_e067: mov word [bp-0x4],0x0
L_e06c: mov [bp-0xa],ax
L_e06f: push word [bp-0xa]
L_e072: mov ax,[redisplay_block_anchor]
L_e075: mov [history_cursor],ax
L_e078: push ax
L_e079: call history_pos_after
L_e07c: or_load ax,ax
L_e07e: jz short L_e08d
L_e080: mov dx,[bp-0xa]
L_e083: mov ax,[history_cursor]
L_e086: mov [bp-0xa],ax
L_e089: mov [history_cursor],dx
L_e08d: lea ax,[bp-0xa]
L_e090: push ax
L_e091: mov ax,0x1
L_e094: push ax
L_e095: call history_ptr_forward_lines
L_e098: call history_skip_wrap_cr
L_e09b: mov ax,0x1
L_e09e: push ax
L_e09f: call redisplay_write_footer
L_e0a2: mov di,[bp-0xe]
L_e0a5: les bx,word [history_cursor]
L_e0a9: mov al,[es:bx]
L_e0ac: mov [bp-0x1],al
L_e0af: cmp al,0xd
L_e0b1: jnz short L_e0bd
L_e0b3: push di
L_e0b4: mov ax,0x772d
L_e0b7: push ax
L_e0b8: call crt_fputs
L_e0bb: jmp short L_e0c6
L_e0bd: push di
L_e0be: mov al,[bp-0x1]
L_e0c1: cbw
L_e0c2: push ax
L_e0c3: call crt_putc
L_e0c6: pop bx
L_e0c7: pop bx
L_e0c8: call history_step_forward
L_e0cb: or_load ax,ax
L_e0cd: jz short L_e0d8
L_e0cf: mov ax,[bp-0xa]
L_e0d2: cmp [history_cursor],ax
L_e0d6: jnz short L_e0a5
L_e0d8: cmp word [bp-0x4],0x0
L_e0dc: jz short L_e110
L_e0de: cmp word [bp-0x6],0x0
L_e0e2: jnz short L_e110
L_e0e4: mov ax,[history_cursor]
L_e0e7: cmp [redisplay_newest_byte],ax
L_e0eb: jnz short L_e110
L_e0ed: les bx,word [history_cursor]
L_e0f1: mov al,[es:bx]
L_e0f4: mov [bp-0x1],al
L_e0f7: cmp al,0xd
L_e0f9: jnz short L_e105
L_e0fb: push di
L_e0fc: mov ax,0x7730
L_e0ff: push ax
L_e100: call crt_fputs
L_e103: jmp short L_e10e
L_e105: push di
L_e106: mov al,[bp-0x1]
L_e109: cbw
L_e10a: push ax
L_e10b: call crt_putc
L_e10e: pop bx
L_e10f: pop bx
L_e110: mov word [redisplay_block_marking],0x0
L_e116: mov word [bp-0x2],0x1
L_e11b: mov si,[bp-0x6]
L_e11e: jmp near L_df05
L_e121: mov ax,0x76f8
L_e124: push ax
L_e125: call crt_unlink
L_e128: pop bx
L_e129: mov word [redisplay_block_marking],0x0
L_e12f: mov word [bp-0x2],0x1
L_e134: jmp near L_df05
L_e137: or_load si,si
L_e139: jz short L_e185
L_e13b: cmp word [redisplay_block_marking],0x0
L_e140: jz short L_e16e
L_e142: push word [bp-0x8]
L_e145: push word [redisplay_block_anchor]
L_e149: call history_pos_at_or_after
L_e14c: or_load ax,ax
L_e14e: jz short L_e159
L_e150: lea ax,[si-0x1]
L_e153: push ax
L_e154: call redisplay_highlight_row
L_e157: jmp short L_e161
L_e159: push si
L_e15a: lea ax,[si-0x1]
L_e15d: push ax
L_e15e: call redisplay_move_highlight
L_e161: mov ax,0xe88c
L_e164: push ax
L_e165: mov ax,0x1
L_e168: push ax
L_e169: call history_ptr_back_lines
L_e16c: jmp short L_e176
L_e16e: push si
L_e16f: lea ax,[si-0x1]
L_e172: push ax
L_e173: call redisplay_move_highlight
L_e176: dec si
L_e177: lea ax,[bp-0x8]
L_e17a: push ax
L_e17b: mov ax,0x1
L_e17e: push ax
L_e17f: call history_ptr_back_lines
L_e182: jmp near L_df05
L_e185: call history_at_oldest
L_e188: or_load ax,ax
L_e18a: jnz short L_e1a9
L_e18c: lea ax,[bp-0x8]
L_e18f: push ax
L_e190: mov ax,0x1
L_e193: push ax
L_e194: call history_ptr_back_lines
L_e197: cmp word [redisplay_block_marking],0x0
L_e19c: jz short L_e1a9
L_e19e: mov ax,0xe88c
L_e1a1: push ax
L_e1a2: mov ax,0x1
L_e1a5: push ax
L_e1a6: call history_ptr_back_lines
L_e1a9: cmp word [redisplay_block_marking],0x0
L_e1ae: jz short L_e1cb
L_e1b0: push word [redisplay_block_anchor]
L_e1b4: push word [bp-0x8]
L_e1b7: call history_pos_at_or_after
L_e1ba: or_load ax,ax
L_e1bc: jnz short L_e1cb
L_e1be: call redisplay_line_up
L_e1c1: or_load ax,ax
L_e1c3: jz short L_e1c8
L_e1c5: jmp near L_df05
L_e1c8: jmp near L_df4b
L_e1cb: push si
L_e1cc: call redisplay_unhighlight_row
L_e1cf: call redisplay_line_up
L_e1d2: or_load ax,ax
L_e1d4: jz short L_e1d9
L_e1d6: jmp near L_e047
L_e1d9: call redisplay_beep_flush_keys
L_e1dc: jmp near L_e047
L_e1df: push word [bp-0xe]
L_e1e2: call crt_fclose
L_e1e5: pop bx
L_e1e6: push word [0x75d6]
L_e1ea: mov ax,0x1
L_e1ed: push ax
L_e1ee: call redisplay_footer_message
L_e1f1: mov ax,[bp-0x12]
L_e1f4: mov [history_cursor],ax
L_e1f7: call redisplay_draw_view
L_e1fa: pop si
L_e1fb: pop di
L_e1fc: mov_load sp,bp
L_e1fe: pop bp
L_e1ff: ret

redisplay_line_in_block:
        push word [redisplay_block_cursor]
L_e204: push word [redisplay_block_anchor]
L_e208: call history_pos_not_after
L_e20b: or_load ax,ax
L_e20d: jz short L_e231
L_e20f: push word [history_cursor]
L_e213: push word [redisplay_block_anchor]
L_e217: call history_pos_not_after
L_e21a: or_load ax,ax
L_e21c: jz short L_e24d
L_e21e: push word [history_cursor]
L_e222: push word [redisplay_block_cursor]
L_e226: call history_pos_at_or_after
L_e229: or_load ax,ax
L_e22b: jz short L_e24d
L_e22d: mov ax,0x1
L_e230: ret
L_e231: push word [history_cursor]
L_e235: push word [redisplay_block_anchor]
L_e239: call history_pos_at_or_after
L_e23c: or_load ax,ax
L_e23e: jz short L_e24d
L_e240: push word [history_cursor]
L_e244: push word [redisplay_block_cursor]
L_e248: call history_pos_not_after
L_e24b: jmp short L_e229
L_e24d: sub_load ax,ax
L_e24f: ret

history_ptr_forward_lines:
        push bp
L_e251: mov_load bp,sp
L_e253: push si
L_e254: mov si,[history_cursor]
L_e258: mov bx,[bp+0x6]
L_e25b: mov ax,[bx]
L_e25d: mov [history_cursor],ax
L_e260: push word [bp+0x4]
L_e263: call history_forward_lines
L_e266: mov ax,[history_cursor]
L_e269: mov bx,[bp+0x6]
L_e26c: mov [bx],ax
L_e26e: mov [history_cursor],si
L_e272: pop si
L_e273: mov_load sp,bp
L_e275: pop bp
L_e276: ret word 0x4

history_ptr_back_lines:
        push bp
L_e27a: mov_load bp,sp
L_e27c: push si
L_e27d: mov si,[history_cursor]
L_e281: mov bx,[bp+0x6]
L_e284: mov ax,[bx]
L_e286: mov [history_cursor],ax
L_e289: push word [bp+0x4]
L_e28c: sub_load ax,ax
L_e28e: push ax
L_e28f: call history_back_lines
L_e292: mov ax,[history_cursor]
L_e295: mov bx,[bp+0x6]
L_e298: mov [bx],ax
L_e29a: mov [history_cursor],si
L_e29e: pop si
L_e29f: mov_load sp,bp
L_e2a1: pop bp
L_e2a2: ret word 0x4

history_pos_not_after:
        push bp
L_e2a6: mov_load bp,sp
L_e2a8: push word [bp+0x6]
L_e2ab: push word [bp+0x4]
L_e2ae: call history_pos_after
L_e2b1: or_load ax,ax
L_e2b3: jnz short L_e2ba
L_e2b5: mov ax,0x1
L_e2b8: jmp short L_e2bc
L_e2ba: sub_load ax,ax
L_e2bc: mov_load sp,bp
L_e2be: pop bp
L_e2bf: ret word 0x4

history_pos_at_or_after:
        push bp
L_e2c3: mov_load bp,sp
L_e2c5: push word [bp+0x6]
L_e2c8: push word [bp+0x4]
L_e2cb: call history_pos_after
L_e2ce: or_load ax,ax
L_e2d0: jnz short L_e2de
L_e2d2: mov ax,[bp+0x6]
L_e2d5: cmp [bp+0x4],ax
L_e2d8: jz short L_e2de
L_e2da: sub_load ax,ax
L_e2dc: jmp short L_e2e1
L_e2de: mov ax,0x1
L_e2e1: mov_load sp,bp
L_e2e3: pop bp
L_e2e4: ret word 0x4

history_pos_before:
        push bp
L_e2e8: mov_load bp,sp
L_e2ea: push word [bp+0x6]
L_e2ed: push word [bp+0x4]
L_e2f0: call history_pos_after
L_e2f3: or_load ax,ax
L_e2f5: jnz short L_e304
L_e2f7: mov ax,[bp+0x6]
L_e2fa: cmp [bp+0x4],ax
L_e2fd: jz short L_e304
L_e2ff: mov ax,0x1
L_e302: jmp short L_e306
L_e304: sub_load ax,ax
L_e306: mov_load sp,bp
L_e308: pop bp
L_e309: ret word 0x4

history_pos_after:
        push bp
L_e30d: mov_load bp,sp
L_e30f: cmp word [history_ring_wrapped],0x0
L_e314: jz short L_e34a
L_e316: mov ax,[history_ring_start]
L_e319: cmp [history_ring_head],ax
L_e31d: jz short L_e34a
L_e31f: mov bx,[bp+0x4]
L_e322: cmp [history_ring_head],bx
L_e326: ja short L_e33a
L_e328: mov ax,[bp+0x6]
L_e32b: cmp [history_ring_head],ax
L_e32f: ja short L_e352
L_e331: cmp_load bx,ax
L_e333: jna short L_e352
L_e335: mov ax,0x1
L_e338: jmp short L_e354
L_e33a: cmp bx,[bp+0x6]
L_e33d: ja short L_e335
L_e33f: mov ax,[bp+0x6]
L_e342: cmp [history_ring_head],ax
L_e346: jna short L_e335
L_e348: jmp short L_e352
L_e34a: mov ax,[bp+0x6]
L_e34d: cmp [bp+0x4],ax
L_e350: jmp short L_e333
L_e352: sub_load ax,ax
L_e354: mov_load sp,bp
L_e356: pop bp
L_e357: ret word 0x4

redisplay_block_footer:
        push bp
L_e35b: mov_load bp,sp
L_e35d: sub sp,0x52
L_e360: mov ax,0x7662
L_e363: push ax
L_e364: cmp word [bp+0x4],0x0
L_e368: jz short L_e36f
L_e36a: mov ax,0x7658
L_e36d: jmp short L_e372
L_e36f: mov ax,0x7644
L_e372: push ax
L_e373: mov ax,0x762a
L_e376: push ax
L_e377: mov ax,0x7733
L_e37a: push ax
L_e37b: lea ax,[bp-0x52]
L_e37e: push ax
L_e37f: call crt_sprintf
L_e382: add sp,0xa
L_e385: lea ax,[bp-0x52]
L_e388: push ax
L_e389: cmp word [bp+0x4],0x1
L_e38d: sbb_load ax,ax
L_e38f: and al,0xfd
L_e391: add ax,strict word 0x8
L_e394: push ax
L_e395: call redisplay_footer_message
L_e398: mov_load sp,bp
L_e39a: pop bp
L_e39b: ret word 0x2

redisplay_write_footer:
        push bp
L_e39f: mov_load bp,sp
L_e3a1: sub sp,0x52
L_e3a4: mov ax,0x7686
L_e3a7: push ax
L_e3a8: cmp word [bp+0x4],0x0
L_e3ac: jz short L_e3b3
L_e3ae: mov ax,0x76b2
L_e3b1: jmp short L_e3b6
L_e3b3: mov ax,0x76b8
L_e3b6: push ax
L_e3b7: mov ax,0x767e
L_e3ba: push ax
L_e3bb: mov ax,0x773a
L_e3be: push ax
L_e3bf: lea ax,[bp-0x52]
L_e3c2: push ax
L_e3c3: call crt_sprintf
L_e3c6: add sp,0xa
L_e3c9: lea ax,[bp-0x52]
L_e3cc: push ax
L_e3cd: mov ax,0x18
L_e3d0: push ax
L_e3d1: call redisplay_footer_message
L_e3d4: mov_load sp,bp
L_e3d6: pop bp
L_e3d7: ret word 0x2

redisplay_paint_row:
        push bp
L_e3db: mov_load bp,sp
L_e3dd: push di
L_e3de: push si
L_e3df: mov ah,[bp+0x6]
L_e3e2: sub_load al,al
L_e3e4: push ax
L_e3e5: call video_cell_offset
L_e3e8: mov_load si,ax
L_e3ea: inc si
L_e3eb: sub_load di,di
L_e3ed: jmp short L_e3f9
L_e3ef: push word [bp+0x4]
L_e3f2: push si
L_e3f3: call text_write_char
L_e3f6: inc si
L_e3f7: inc si
L_e3f8: inc di
L_e3f9: cmp [screen_columns_2],di
L_e3fd: jg short L_e3ef
L_e3ff: pop si
L_e400: pop di
L_e401: mov_load sp,bp
L_e403: pop bp
L_e404: ret word 0x4

redisplay_move_highlight:
        push bp
L_e408: mov_load bp,sp
L_e40a: push word [bp+0x6]
L_e40d: call redisplay_unhighlight_row
L_e410: push word [bp+0x4]
L_e413: call redisplay_highlight_row
L_e416: mov_load sp,bp
L_e418: pop bp
L_e419: ret word 0x4

redisplay_highlight_row:
        push bp
L_e41d: mov_load bp,sp
L_e41f: push word [bp+0x4]
L_e422: push word [0x1f6e]
L_e426: call redisplay_paint_row
L_e429: mov_load sp,bp
L_e42b: pop bp
L_e42c: ret word 0x2

redisplay_unhighlight_row:
        push bp
L_e430: mov_load bp,sp
L_e432: push word [bp+0x4]
L_e435: push word [terminal_attr_normal]
L_e439: call redisplay_paint_row
L_e43c: mov_load sp,bp
L_e43e: pop bp
L_e43f: ret word 0x2

redisplay_ask_write_scope:
        push bp
L_e443: mov_load bp,sp
L_e445: push si
L_e446: mov ax,0x76c0
L_e449: push ax
L_e44a: mov ax,0xd
L_e44d: push ax
L_e44e: call redisplay_footer_message
L_e451: mov al,[0x1f6e]
L_e454: mov ah,0x45
L_e456: push ax
L_e457: mov ax,[0x7a82]
L_e45a: add ax,strict word 0x26
L_e45d: push ax
L_e45e: call text_write_packed
L_e461: mov al,[0x1f6e]
L_e464: mov ah,0x4d
L_e466: push ax
L_e467: mov ax,[0x7a82]
L_e46a: add ax,strict word 0x48
L_e46d: push ax
L_e46e: call text_write_packed
L_e471: mov ax,[screen_rows]
L_e474: dec ax
L_e475: push ax
L_e476: mov ax,0x44
L_e479: push ax
L_e47a: call screen_cursor_pack
L_e47d: call cursor_shape_show
L_e480: call keyboard_read
L_e483: mov_load si,ax
L_e485: call cursor_shape_hide
L_e488: cmp si,0x1b
L_e48b: jz short L_e4a5
L_e48d: cmp si,0x65
L_e490: jz short L_e4aa
L_e492: cmp si,0x45
L_e495: jz short L_e4aa
L_e497: cmp si,0x6d
L_e49a: jz short L_e4a1
L_e49c: cmp si,0x4d
L_e49f: jnz short L_e47d
L_e4a1: sub_load ax,ax
L_e4a3: jmp short L_e4ad
L_e4a5: mov ax,0xffff
L_e4a8: jmp short L_e4ad
L_e4aa: mov ax,0x1
L_e4ad: pop si
L_e4ae: mov_load sp,bp
L_e4b0: pop bp
L_e4b1: ret

redisplay_draw_view:
        push di
L_e4b3: push si
L_e4b4: mov di,[history_cursor]
L_e4b8: mov ax,[terminal_attr_normal]
L_e4bb: or ah,0x20
L_e4be: push ax
L_e4bf: sub_load ax,ax
L_e4c1: push ax
L_e4c2: mov ax,[0x7a8c]
L_e4c5: sub ax,[screen_columns_2]
L_e4c9: push ax
L_e4ca: call text_fill_cells
L_e4cd: call history_skip_wrap_cr
L_e4d0: sub_load si,si
L_e4d2: mov ax,[screen_rows]
L_e4d5: dec ax
L_e4d6: cmp_load ax,si
L_e4d8: jng short L_e4e3
L_e4da: push si
L_e4db: inc si
L_e4dc: call redisplay_draw_line
L_e4df: or_load ax,ax
L_e4e1: jnz short L_e4d2
L_e4e3: mov [history_cursor],di
L_e4e7: pop si
L_e4e8: pop di
L_e4e9: ret

redisplay_draw_line:
        push bp
L_e4eb: mov_load bp,sp
L_e4ed: sub sp,0x4
L_e4f0: push si
L_e4f1: mov ah,[bp+0x4]
L_e4f4: sub_load al,al
L_e4f6: push ax
L_e4f7: call video_cell_offset
L_e4fa: mov_load si,ax
L_e4fc: mov word [bp-0x4],0x50
L_e501: cmp word [redisplay_block_marking],0x0
L_e506: jz short L_e515
L_e508: call redisplay_line_in_block
L_e50b: or_load ax,ax
L_e50d: jz short L_e515
L_e50f: push word [bp+0x4]
L_e512: call redisplay_highlight_row
L_e515: les bx,word [history_cursor]
L_e519: mov al,[es:bx]
L_e51c: cmp al,0xd
L_e51e: jz short L_e550
L_e520: cbw
L_e521: push ax
L_e522: push si
L_e523: call text_write_char
L_e526: inc si
L_e527: inc si
L_e528: dec word [bp-0x4]
L_e52b: jz short L_e536
L_e52d: call history_step_forward
L_e530: or_load ax,ax
L_e532: jnz short L_e515
L_e534: jmp short L_e55c
L_e536: mov ax,[history_cursor]
L_e539: cmp [redisplay_newest_byte],ax
L_e53d: jz short L_e55c
L_e53f: call history_step_forward
L_e542: or_load ax,ax
L_e544: jz short L_e55c
L_e546: les bx,word [history_cursor]
L_e54a: cmp byte [es:bx],0xd
L_e54e: jnz short L_e557
L_e550: call history_step_forward
L_e553: or_load ax,ax
L_e555: jz short L_e55c
L_e557: mov ax,0x1
L_e55a: jmp short L_e55e
L_e55c: sub_load ax,ax
L_e55e: pop si
L_e55f: mov_load sp,bp
L_e561: pop bp
L_e562: ret word 0x2

redisplay_footer_message:
        push bp
L_e566: mov_load bp,sp
L_e568: mov ax,[0x1f6c]
L_e56b: or ah,0x20
L_e56e: push ax
L_e56f: push word [0x7a82]
L_e573: push word [screen_columns_2]
L_e577: call text_fill_cells
L_e57a: mov ax,[bp+0x4]
L_e57d: add ax,[0x7a84]
L_e581: push ax
L_e582: push word [0x1f6c]
L_e586: push word [bp+0x6]
L_e589: call ui_write_string
L_e58c: mov_load sp,bp
L_e58e: pop bp
L_e58f: ret word 0x4

redisplay_past_last_page:
        cmp word [history_ring_wrapped],0x0
L_e597: jz short L_e5d5
L_e599: mov ax,[history_ring_start]
L_e59c: cmp [history_ring_head],ax
L_e5a0: jz short L_e5d5
L_e5a2: mov ax,[redisplay_last_page]
L_e5a5: cmp [history_ring_head],ax
L_e5a9: jnc short L_e5ca
L_e5ab: mov ax,[history_cursor]
L_e5ae: cmp [redisplay_last_page],ax
L_e5b2: jnc short L_e5ba
L_e5b4: cmp [history_ring_end],ax
L_e5b8: ja short L_e5c6
L_e5ba: cmp [history_ring_start],ax
L_e5be: ja short L_e5de
L_e5c0: cmp [history_ring_head],ax
L_e5c4: jna short L_e5de
L_e5c6: mov ax,0x1
L_e5c9: ret
L_e5ca: mov ax,[history_cursor]
L_e5cd: cmp [redisplay_last_page],ax
L_e5d1: jnc short L_e5de
L_e5d3: jmp short L_e5c0
L_e5d5: mov ax,[history_cursor]
L_e5d8: cmp [redisplay_last_page],ax
L_e5dc: jc short L_e5c6
L_e5de: sub_load ax,ax
L_e5e0: ret

history_step_back:
        call history_at_oldest
L_e5e4: or_load ax,ax
L_e5e6: jz short L_e5eb
L_e5e8: sub_load ax,ax
L_e5ea: ret
L_e5eb: cmp word [history_ring_wrapped],0x0
L_e5f0: jz short L_e604
L_e5f2: mov ax,[history_cursor]
L_e5f5: cmp [history_ring_start],ax
L_e5f9: jnz short L_e604
L_e5fb: mov ax,[history_ring_end]
L_e5fe: dec ax
L_e5ff: mov [history_cursor],ax
L_e602: jmp short L_e608
L_e604: dec word [history_cursor]
L_e608: mov ax,0x1
L_e60b: ret

history_at_oldest:
        cmp word [history_ring_wrapped],0x0
L_e611: jz short L_e620
L_e613: mov ax,[history_cursor]
L_e616: cmp [history_ring_head],ax
L_e61a: jnz short L_e629
L_e61c: mov ax,0x1
L_e61f: ret
L_e620: mov ax,[history_cursor]
L_e623: cmp [history_ring_start],ax
L_e627: jz short L_e61c
L_e629: sub_load ax,ax
L_e62b: ret

history_forward_lines:
        push bp
L_e62d: mov_load bp,sp
L_e62f: push di
L_e630: push si
L_e631: mov ax,[history_cursor]
L_e634: cmp [redisplay_newest_byte],ax
L_e638: jnz short L_e63e
L_e63a: sub_load ax,ax
L_e63c: jmp short L_e682
L_e63e: call history_skip_wrap_cr
L_e641: mov di,[bp+0x4]
L_e644: mov_load ax,di
L_e646: dec di
L_e647: or_load ax,ax
L_e649: jz short L_e67f
L_e64b: mov si,0x50
L_e64e: mov [bp+0x4],di
L_e651: les bx,word [history_cursor]
L_e655: cmp byte [es:bx],0xd
L_e659: jz short L_e667
L_e65b: dec si
L_e65c: jz short L_e667
L_e65e: call history_step_forward
L_e661: or_load ax,ax
L_e663: jnz short L_e651
L_e665: jmp short L_e67f
L_e667: call history_step_forward
L_e66a: or_load ax,ax
L_e66c: jz short L_e67f
L_e66e: les bx,word [history_cursor]
L_e672: cmp byte [es:bx],0xd
L_e676: jnz short L_e644
L_e678: call history_step_forward
L_e67b: or_load ax,ax
L_e67d: jnz short L_e644
L_e67f: mov ax,0x1
L_e682: pop si
L_e683: pop di
L_e684: mov_load sp,bp
L_e686: pop bp
L_e687: ret word 0x2

history_back_lines:
        push bp
L_e68b: mov_load bp,sp
L_e68d: push di
L_e68e: push si
L_e68f: cmp word [bp+0x4],0x0
L_e693: jnz short L_e6a0
L_e695: call history_step_back
L_e698: or_load ax,ax
L_e69a: jnz short L_e6a0
L_e69c: sub_load ax,ax
L_e69e: jmp short L_e700
L_e6a0: les bx,word [history_cursor]
L_e6a4: cmp byte [es:bx],0xd
L_e6a8: jnz short L_e6b1
L_e6aa: call history_step_back
L_e6ad: or_load ax,ax
L_e6af: jz short L_e69c
L_e6b1: mov di,[bp+0x6]
L_e6b4: mov_load ax,di
L_e6b6: dec di
L_e6b7: or_load ax,ax
L_e6b9: jz short L_e6fd
L_e6bb: mov si,0x50
L_e6be: mov [bp+0x6],di
L_e6c1: les bx,word [history_cursor]
L_e6c5: cmp byte [es:bx],0xd
L_e6c9: jz short L_e6ea
L_e6cb: dec si
L_e6cc: jz short L_e6d7
L_e6ce: call history_step_back
L_e6d1: or_load ax,ax
L_e6d3: jnz short L_e6c1
L_e6d5: jmp short L_e6f1
L_e6d7: or_load di,di
L_e6d9: jz short L_e6fd
L_e6db: call history_step_back
L_e6de: les bx,word [history_cursor]
L_e6e2: cmp byte [es:bx],0xd
L_e6e6: jnz short L_e6f1
L_e6e8: jmp short L_e6ee
L_e6ea: or_load di,di
L_e6ec: jz short L_e6fa
L_e6ee: call history_step_back
L_e6f1: call history_at_oldest
L_e6f4: or_load ax,ax
L_e6f6: jz short L_e6b4
L_e6f8: jmp short L_e6fd
L_e6fa: call history_step_forward
L_e6fd: mov ax,0x1
L_e700: pop si
L_e701: pop di
L_e702: mov_load sp,bp
L_e704: pop bp
L_e705: ret word 0x4

history_skip_wrap_cr:
        cmp word [history_ring_wrapped],0x0
L_e70d: jz short L_e725
L_e70f: mov ax,[history_cursor]
L_e712: cmp [history_ring_head],ax
L_e716: jnz short L_e725
L_e718: les bx,word [history_cursor]
L_e71c: cmp byte [es:bx],0xd
L_e720: jnz short L_e725
L_e722: call history_step_forward
L_e725: ret

redisplay_open_output_file:
        push bp
L_e727: mov_load bp,sp
L_e729: sub sp,0x8
L_e72c: push di
L_e72d: push si
L_e72e: sub_load di,di
L_e730: mov ax,0x32ee
L_e733: push ax
L_e734: call ui_window_save
L_e737: pop bx
L_e738: mov [bp-0x8],ax
L_e73b: mov [bp-0x6],dx
L_e73e: jmp short L_e78c
L_e740: mov ax,0x7743
L_e743: push ax
L_e744: mov ax,0x76f8
L_e747: push ax
L_e748: call crt_fopen
L_e74b: pop bx
L_e74c: pop bx
L_e74d: mov_load di,ax
L_e74f: or_load di,di
L_e751: jnz short L_e7bf
L_e753: sub_load ax,ax
L_e755: push ax
L_e756: mov cx,0xc06
L_e759: push cx
L_e75a: mov dx,0xc4a
L_e75d: push dx
L_e75e: push word [0x1f74]
L_e762: call erase_scroll_up
L_e765: mov ax,0xc07
L_e768: push ax
L_e769: push word [0x1f74]
L_e76d: mov ax,0x2b3a
L_e770: push ax
L_e771: call ui_write_string
L_e774: call sound_beep
L_e777: call aspect_console_wait_second
L_e77a: sub_load ax,ax
L_e77c: push ax
L_e77d: mov ax,0xc06
L_e780: push ax
L_e781: mov ax,0xc4a
L_e784: push ax
L_e785: push word [0x1f74]
L_e789: call erase_scroll_up
L_e78c: mov ax,0xc07
L_e78f: push ax
L_e790: push word [0x1f74]
L_e794: mov ax,0x2a00
L_e797: push ax
L_e798: call ui_write_string
L_e79b: call cursor_shape_show
L_e79e: mov ax,0xc1e
L_e7a1: push ax
L_e7a2: push word [transfer_window]
L_e7a6: mov ax,0x76f8
L_e7a9: push ax
L_e7aa: push ax
L_e7ab: mov ax,0x2b
L_e7ae: push ax
L_e7af: mov ax,0x3f9c
L_e7b2: push ax
L_e7b3: call dial_edit_number
L_e7b6: mov_load si,ax
L_e7b8: call cursor_shape_hide
L_e7bb: or_load si,si
L_e7bd: jg short L_e740
L_e7bf: push word [bp-0x6]
L_e7c2: push word [bp-0x8]
L_e7c5: mov ax,0x32ee
L_e7c8: push ax
L_e7c9: call ui_window_restore
L_e7cc: add sp,0x6
L_e7cf: mov_load ax,di
L_e7d1: pop si
L_e7d2: pop di
L_e7d3: mov_load sp,bp
L_e7d5: pop bp
L_e7d6: ret

redisplay_beep_flush_keys:
        push bp
L_e7d8: mov_load bp,sp
L_e7da: call sound_beep
L_e7dd: jmp short L_e7e2
L_e7df: call keyboard_read
L_e7e2: call keyboard_peek
L_e7e5: or_load ax,ax
L_e7e7: jnz short L_e7df
L_e7e9: mov_load sp,bp
L_e7eb: pop bp
L_e7ec: ret
; bytes REA does not decode as code
L_e7ed: db 0x00

history_step_forward:
        mov ax,0x1
L_e7f1: cmp word [history_ring_wrapped],0x0
L_e7f6: jz short L_e819
L_e7f8: mov bx,[history_cursor]
L_e7fc: cmp bx,[redisplay_newest_byte]
L_e800: jz short L_e817
L_e802: inc bx
L_e803: cmp bx,[history_ring_end]
L_e807: jz short L_e80e
L_e809: mov [history_cursor],bx
L_e80d: ret
L_e80e: mov bx,[history_ring_start]
L_e812: mov [history_cursor],bx
L_e816: ret
L_e817: dec ax
L_e818: ret
L_e819: mov bx,[history_cursor]
L_e81d: cmp bx,[redisplay_newest_byte]
L_e821: jz short L_e817
L_e823: inc word [history_cursor]
L_e827: ret
