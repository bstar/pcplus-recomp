; Recovered PCPlus 2.01 overlay 31: pull-down menu line and translation table editor (docs/TRANSLATION.md).
; Not original source: an exact, editable re-expression of original PCPlus 2.01
; bytes (SHA-256 6401ccfddaf3aa5fe923ddeb5a76423b9216880dff6be2891e38ffcce8716904).
; Region: overlay 31, CS-relative [0xd0d0, 0xd970), file offset 151712, 2208 bytes.
; Names are analyst annotations (reconstruction/symbols.json for resident services);
; ext_XXXX are unnamed services outside this range.
BITS 16
CPU 8086
ORG 0xd0d0
%define modes_cursor_shape 0x2f78
%define program_shutdown 0x335c
%define translation_table_save 0x35a6
%define translation_table_load 0x35d7
%define translation_table_identity 0x3608
%define sound_beep 0x376d
%define sound_alarm_if_enabled 0x378b
%define keymap_restore_screen 0x4870
%define keyboard_read 0x64fe
%define keyboard_peek 0x651a
%define keyboard_poll 0x6530
%define ui_cursor_pop 0x6b42
%define ui_cursor_push 0x6b5a
%define aspect_console_wait_second 0x6bb6
%define display_snapshot 0x6bbe
%define ui_write_string 0x6bf0
%define text_write_char 0x6c84
%define cursor_shape_show 0x6dca
%define aspect_abort_yesno 0x6dde
%define cursor_shape_hide 0x6e5a
%define screen_cursor_pack 0x6e66
%define erase_scroll_up 0x6edc
%define terminal_reset_clear_video 0x6f60
%define ui_draw_frame 0x6fec
%define ui_printf 0x75e8
%define ui_draw_label_table 0x780e
%define dial_read_key 0x7878
%define ui_draw_window_shadow 0x7d32
%define ui_edit_integer_field 0x7db0
%define aspect_serial_upper_byte 0x8252
%define crt_strcat 0x8bea
%define crt_strlen 0x8d18
%define terminal_id 0x1d18 ; DS global
%define translation_mode 0x1d64 ; DS global
%define cursor_shape_flags 0x333e ; DS global
%define help_context 0x397a ; DS global
%define screen_video_row_bytes 0x7a7a ; DS global
%define screen_last_column 0x7a7e ; DS global
%define menu_command_key 0xcffa ; DS global
%define pulldown_jump_column 0xe8a4 ; DS global
%include "encodings.inc"
%include "lift.inc"


ui_pulldown_menu_line:
        push bp
L_d0d1: mov_load bp,sp
L_d0d3: sub sp,0x64
L_d0d6: push di
L_d0d7: push si
L_d0d8: mov word [help_context],0x22
L_d0de: call cursor_shape_hide
L_d0e1: call ui_cursor_push
L_d0e4: call display_snapshot
L_d0e7: mov [bp-0x12],ax
L_d0ea: mov [bp-0x10],dx
L_d0ed: sub_load ax,ax
L_d0ef: push ax
L_d0f0: push ax
L_d0f1: push word [screen_last_column]
L_d0f5: push word [0x1f80]
L_d0f9: call erase_scroll_up
L_d0fc: mov byte [bp-0x64],0x0
L_d100: mov si,0x290a
L_d103: jmp short L_d113
L_d105: push word [si]
L_d107: lea ax,[bp-0x64]
L_d10a: push ax
L_d10b: call crt_strcat
L_d10e: pop bx
L_d10f: pop bx
L_d110: add si,0x6
L_d113: cmp si,0x2934
L_d117: jna short L_d105
L_d119: sub_load di,di
L_d11b: mov word [pulldown_jump_column],0xffff
L_d121: sub_load ax,ax
L_d123: push ax
L_d124: push word [0x1f80]
L_d128: lea ax,[bp-0x64]
L_d12b: push ax
L_d12c: call ui_write_string
L_d12f: mov si,0x290c
L_d132: mov [bp-0xa],di
L_d135: jmp short L_d14a
L_d137: push word [0x1f82]
L_d13b: mov al,[si]
L_d13d: cbw
L_d13e: shl ax,1
L_d140: add ax,strict word 0x3
L_d143: push ax
L_d144: call text_write_char
L_d147: add si,0x6
L_d14a: cmp si,0x2936
L_d14e: jna short L_d137
L_d150: push word [bp-0xa]
L_d153: call ui_pulldown_open_column
L_d156: pop bx
L_d157: mov_load si,ax
L_d159: cmp si,0xffffffffffffffff
L_d15c: jnz short L_d161
L_d15e: jmp near L_d270
L_d161: cmp si,0x4d00
L_d165: jnz short L_d16a
L_d167: jmp near L_d294
L_d16a: cmp si,0x20
L_d16d: jnz short L_d172
L_d16f: jmp near L_d294
L_d172: cmp si,0x4b00
L_d176: jnz short L_d17b
L_d178: jmp near L_d285
L_d17b: cmp word [pulldown_jump_column],0x0
L_d180: jl short L_d185
L_d182: jmp near L_d2a2
L_d185: mov ax,[bp-0xa]
L_d188: dec ax
L_d189: dec ax
L_d18a: jz short L_d19b
L_d18c: sub ax,strict word 0x4
L_d18f: jnz short L_d194
L_d191: jmp near L_d2b5
L_d194: mov [menu_command_key],si
L_d198: jmp near L_d2c2
L_d19b: call display_snapshot
L_d19e: mov [bp-0x8],ax
L_d1a1: mov [bp-0x6],dx
L_d1a4: mov ax,0x1
L_d1a7: push ax
L_d1a8: mov cx,0x11
L_d1ab: push cx
L_d1ac: mov cx,0x266a
L_d1af: push cx
L_d1b0: call ui_pulldown_draw_box
L_d1b3: add sp,0x6
L_d1b6: lea di,[si+0x3]
L_d1b9: mov_load ax,di
L_d1bb: dec al
L_d1bd: mov cl,0x13
L_d1bf: mov_load ch,al
L_d1c1: push cx
L_d1c2: push word [0x1f84]
L_d1c6: mov_load bx,si
L_d1c8: shl bx,1
L_d1ca: push word [bx+0x266e]
L_d1ce: call ui_write_string
L_d1d1: mov_load ax,si
L_d1d3: cmp ax,strict word 0x7
L_d1d6: ja short L_d247
L_d1d8: shl ax,1
L_d1da: xchg ax,bx
L_d1db: jmp word near [cs:bx-0x2e20]
; jump table
L_d1e0: dw L_d1f0,L_d1fa,L_d204,L_d20e,L_d218,L_d222,L_d22c,L_d236
L_d1f0: push di
L_d1f1: mov ax,0x16
L_d1f4: push ax
L_d1f5: mov ax,0x269a
L_d1f8: jmp short L_d23e
L_d1fa: push di
L_d1fb: mov ax,0x16
L_d1fe: push ax
L_d1ff: mov ax,0x26ca
L_d202: jmp short L_d23e
L_d204: push di
L_d205: mov ax,0x16
L_d208: push ax
L_d209: mov ax,0x26fa
L_d20c: jmp short L_d23e
L_d20e: push di
L_d20f: mov ax,0x16
L_d212: push ax
L_d213: mov ax,0x272a
L_d216: jmp short L_d23e
L_d218: push di
L_d219: mov ax,0x16
L_d21c: push ax
L_d21d: mov ax,0x275a
L_d220: jmp short L_d23e
L_d222: push di
L_d223: mov ax,0x16
L_d226: push ax
L_d227: mov ax,0x278a
L_d22a: jmp short L_d23e
L_d22c: push di
L_d22d: mov ax,0x16
L_d230: push ax
L_d231: mov ax,0x27ba
L_d234: jmp short L_d23e
L_d236: push di
L_d237: mov ax,0x16
L_d23a: push ax
L_d23b: mov ax,0x27ea
L_d23e: push ax
L_d23f: call ui_pulldown_run_box
L_d242: add sp,0x6
L_d245: mov_load si,ax
L_d247: push word [bp-0x6]
L_d24a: push word [bp-0x8]
L_d24d: call keymap_restore_screen
L_d250: cmp word [pulldown_jump_column],0x0
L_d255: jnl short L_d2a2
L_d257: cmp si,0x4d00
L_d25b: jz short L_d278
L_d25d: cmp si,0x4b00
L_d261: jz short L_d285
L_d263: or_load si,si
L_d265: jnl short L_d26a
L_d267: jmp near L_d150
L_d26a: cmp [terminal_id],si
L_d26e: jnz short L_d2a9
L_d270: mov word [menu_command_key],0x0
L_d276: jmp short L_d2c2
L_d278: mov di,[bp-0xa]
L_d27b: inc di
L_d27c: cmp di,0x7
L_d27f: jng short L_d28e
L_d281: sub_load di,di
L_d283: jmp short L_d28e
L_d285: mov di,[bp-0xa]
L_d288: dec di
L_d289: jns short L_d28e
L_d28b: mov di,0x7
L_d28e: call sound_alarm_if_enabled
L_d291: jmp near L_d121
L_d294: inc word [bp-0xa]
L_d297: cmp word [bp-0xa],0x7
L_d29b: jg short L_d281
L_d29d: mov di,[bp-0xa]
L_d2a0: jmp short L_d28e
L_d2a2: mov di,[pulldown_jump_column]
L_d2a6: jmp near L_d11b
L_d2a9: mov [terminal_id],si
L_d2ad: mov word [menu_command_key],0xffff
L_d2b3: jmp short L_d2c2
L_d2b5: mov ax,0x7a24
L_d2b8: push ax
L_d2b9: mov ax,0x1
L_d2bc: push ax
L_d2bd: call program_shutdown
L_d2c0: pop bx
L_d2c1: pop bx
L_d2c2: push word [bp-0x10]
L_d2c5: push word [bp-0x12]
L_d2c8: call keymap_restore_screen
L_d2cb: call ui_cursor_pop
L_d2ce: push word [cursor_shape_flags]
L_d2d2: call modes_cursor_shape
L_d2d5: pop bx
L_d2d6: mov ax,[menu_command_key]
L_d2d9: pop si
L_d2da: pop di
L_d2db: mov_load sp,bp
L_d2dd: pop bp
L_d2de: ret

ui_pulldown_open_column:
        push bp
L_d2e0: mov_load bp,sp
L_d2e2: push di
L_d2e3: push si
L_d2e4: mov ax,0x6
L_d2e7: imul word [bp+0x4]
L_d2ea: mov_load bx,ax
L_d2ec: mov al,[bx+0x290c]
L_d2f0: cbw
L_d2f1: mov_load di,ax
L_d2f3: push word [bx+0x290a]
L_d2f7: push word [0x1f84]
L_d2fb: push ax
L_d2fc: mov_load si,bx
L_d2fe: call ui_printf
L_d301: add sp,0x6
L_d304: mov ax,0x1
L_d307: push ax
L_d308: push di
L_d309: push word [si+0x290e]
L_d30d: call ui_pulldown_run_box
L_d310: add sp,0x6
L_d313: pop si
L_d314: pop di
L_d315: mov_load sp,bp
L_d317: pop bp
L_d318: ret

ui_pulldown_run_box:
        push bp
L_d31a: mov_load bp,sp
L_d31c: sub sp,0x4
L_d31f: push di
L_d320: push si
L_d321: call display_snapshot
L_d324: mov_load si,ax
L_d326: mov [bp-0x2],dx
L_d329: push word [bp+0x8]
L_d32c: push word [bp+0x6]
L_d32f: push word [bp+0x4]
L_d332: call ui_pulldown_draw_box
L_d335: add sp,0x6
L_d338: mov ax,[bp+0x8]
L_d33b: inc ax
L_d33c: push ax
L_d33d: push word [bp+0x6]
L_d340: push word [bp+0x4]
L_d343: call ui_pulldown_select_item
L_d346: add sp,0x6
L_d349: mov_load di,ax
L_d34b: push word [bp-0x2]
L_d34e: push si
L_d34f: call keymap_restore_screen
L_d352: mov_load ax,di
L_d354: pop si
L_d355: pop di
L_d356: mov_load sp,bp
L_d358: pop bp
L_d359: ret

ui_pulldown_draw_box:
        push bp
L_d35b: mov_load bp,sp
L_d35d: sub sp,0xc
L_d360: push di
L_d361: push si
L_d362: mov bx,[bp+0x4]
L_d365: push word [bx+0x4]
L_d368: call crt_strlen
L_d36b: pop bx
L_d36c: add ax,[bp+0x6]
L_d36f: add ax,strict word 0x3
L_d372: mov [bp-0xa],ax
L_d375: mov bx,[bp+0x4]
L_d378: mov ax,[bx+0x2]
L_d37b: add ax,[bp+0x8]
L_d37e: inc ax
L_d37f: inc ax
L_d380: mov [bp-0xc],ax
L_d383: sub_load cx,cx
L_d385: push cx
L_d386: mov ch,[bp+0x8]
L_d389: sub_load cl,cl
L_d38b: or cx,[bp+0x6]
L_d38e: push cx
L_d38f: mov_load ah,al
L_d391: sub_load al,al
L_d393: mov dx,[bp-0xa]
L_d396: or_load ax,dx
L_d398: push ax
L_d399: mov si,[bx]
L_d39b: push word [si]
L_d39d: mov_load si,cx
L_d39f: mov_load di,dx
L_d3a1: call erase_scroll_up
L_d3a4: push si
L_d3a5: mov ah,[bp-0xc]
L_d3a8: sub_load al,al
L_d3aa: or_load di,ax
L_d3ac: push di
L_d3ad: mov bx,[bp+0x4]
L_d3b0: mov si,[bx]
L_d3b2: push word [si]
L_d3b4: push word [0x7ab2]
L_d3b8: call ui_draw_frame
L_d3bb: push word [bp+0x8]
L_d3be: push word [bp+0x6]
L_d3c1: push word [bp-0xc]
L_d3c4: push word [bp-0xa]
L_d3c7: call ui_draw_window_shadow
L_d3ca: mov ax,[bp+0x6]
L_d3cd: inc ax
L_d3ce: inc ax
L_d3cf: mov [bp-0x8],ax
L_d3d2: mov ax,[bp+0x8]
L_d3d5: inc ax
L_d3d6: mov [bp-0x6],ax
L_d3d9: mov_load ah,al
L_d3db: sub_load al,al
L_d3dd: mov [bp-0x4],ax
L_d3e0: mov ax,[bp+0x4]
L_d3e3: add ax,strict word 0x4
L_d3e6: mov [bp-0x2],ax
L_d3e9: jmp short L_d41e
L_d3eb: mov ax,[bp-0x4]
L_d3ee: mov cx,[bp-0x8]
L_d3f1: or_load ax,cx
L_d3f3: push ax
L_d3f4: push word [0x1f80]
L_d3f8: push word [bx]
L_d3fa: call ui_write_string
L_d3fd: push word [0x1f82]
L_d401: mov ax,[screen_video_row_bytes]
L_d404: mul word [bp-0x6]
L_d407: mov cx,[bp-0x8]
L_d40a: shl cx,1
L_d40c: add_load ax,cx
L_d40e: inc ax
L_d40f: push ax
L_d410: call text_write_char
L_d413: add word [bp-0x2],0x2
L_d417: add byte [bp-0x3],0x1
L_d41b: inc word [bp-0x6]
L_d41e: mov bx,[bp-0x2]
L_d421: cmp word [bx],0x0
L_d424: jnz short L_d3eb
L_d426: pop si
L_d427: pop di
L_d428: mov_load sp,bp
L_d42a: pop bp
L_d42b: ret

ui_pulldown_select_item:
        push bp
L_d42d: mov_load bp,sp
L_d42f: sub sp,0x12
L_d432: push di
L_d433: push si
L_d434: mov word [bp-0x8],0x0
L_d439: mov bx,[bp+0x4]
L_d43c: mov ax,[bx+0x2]
L_d43f: mov [bp-0xc],ax
L_d442: mov cx,[bp+0x8]
L_d445: mov [bp-0xe],cx
L_d448: mov [bp-0xa],cx
L_d44b: add_load cx,ax
L_d44d: mov [bp-0x12],cx
L_d450: mov ax,[bp+0x6]
L_d453: inc ax
L_d454: inc ax
L_d455: mov [bp-0x10],ax
L_d458: mov ch,[bp+0x8]
L_d45b: sub_load cl,cl
L_d45d: or_load ax,cx
L_d45f: push ax
L_d460: push word [0x1f84]
L_d464: push word [bx+0x4]
L_d467: call ui_write_string
L_d46a: mov di,[bp-0x8]
L_d46d: jmp near L_d57b
L_d470: sub ax,strict word 0xe
L_d473: jnz short L_d478
L_d475: jmp near L_d5c5
L_d478: sub ax,strict word 0x5
L_d47b: jnz short L_d480
L_d47d: jmp near L_d5ca
L_d480: sub ax,0x46e0
L_d483: jnz short L_d488
L_d485: jmp near L_d533
L_d488: sub ax,0x100
L_d48b: jnz short L_d490
L_d48d: jmp near L_d53a
L_d490: sub ax,0x300
L_d493: jz short L_d49a
L_d495: sub ax,0x200
L_d498: jnz short L_d49d
L_d49a: jmp near L_d5ca
L_d49d: sub ax,0x200
L_d4a0: jnz short L_d4a5
L_d4a2: jmp near L_d541
L_d4a5: sub ax,0x100
L_d4a8: jnz short L_d4ad
L_d4aa: jmp near L_d550
L_d4ad: push si
L_d4ae: call ui_pulldown_find_column_key
L_d4b1: pop bx
L_d4b2: or_load ax,ax
L_d4b4: jl short L_d4b9
L_d4b6: jmp near L_d5ca
L_d4b9: push si
L_d4ba: call aspect_serial_upper_byte
L_d4bd: pop bx
L_d4be: mov_load si,ax
L_d4c0: mov word [bp-0x4],0x0
L_d4c5: mov [bp-0x2],di
L_d4c8: mov [bp-0x8],di
L_d4cb: mov [bp-0x6],si
L_d4ce: mov_load si,di
L_d4d0: cmp [bp-0xc],si
L_d4d3: jnz short L_d4d9
L_d4d5: sub_load si,si
L_d4d7: jmp short L_d4da
L_d4d9: inc si
L_d4da: mov_load di,si
L_d4dc: shl di,1
L_d4de: mov bx,[bp+0x4]
L_d4e1: mov bx,[bx+di+0x4]
L_d4e4: mov al,[bx]
L_d4e6: cbw
L_d4e7: push ax
L_d4e8: call aspect_serial_upper_byte
L_d4eb: pop bx
L_d4ec: cmp ax,[bp-0x6]
L_d4ef: jz short L_d507
L_d4f1: mov ax,[bp-0xc]
L_d4f4: inc word [bp-0x4]
L_d4f7: cmp [bp-0x4],ax
L_d4fa: jna short L_d4d0
L_d4fc: call sound_beep
L_d4ff: mov di,[bp-0x8]
L_d502: mov si,[bp-0xa]
L_d505: jmp short L_d55d
L_d507: mov [bp-0x2],si
L_d50a: call sound_alarm_if_enabled
L_d50d: mov di,[bp-0x2]
L_d510: mov_load ax,di
L_d512: add ax,[bp-0xe]
L_d515: mov [bp-0xa],ax
L_d518: mov_load ah,al
L_d51a: sub_load al,al
L_d51c: or ax,[bp-0x10]
L_d51f: push ax
L_d520: push word [0x1f84]
L_d524: mov_load si,di
L_d526: shl si,1
L_d528: mov bx,[bp+0x4]
L_d52b: push word [bx+si+0x4]
L_d52e: call ui_write_string
L_d531: jmp short L_d57b
L_d533: sub_load di,di
L_d535: mov si,[bp-0xe]
L_d538: jmp short L_d55d
L_d53a: call sound_alarm_if_enabled
L_d53d: or_load di,di
L_d53f: jnz short L_d549
L_d541: mov di,[bp-0xc]
L_d544: mov si,[bp-0x12]
L_d547: jmp short L_d55d
L_d549: mov si,[bp-0xa]
L_d54c: dec si
L_d54d: dec di
L_d54e: jmp short L_d55d
L_d550: call sound_alarm_if_enabled
L_d553: cmp [bp-0xc],di
L_d556: jz short L_d533
L_d558: mov si,[bp-0xa]
L_d55b: inc si
L_d55c: inc di
L_d55d: mov_load ax,si
L_d55f: mov_load ah,al
L_d561: sub_load al,al
L_d563: or ax,[bp-0x10]
L_d566: push ax
L_d567: push word [0x1f84]
L_d56b: mov_load bx,di
L_d56d: shl bx,1
L_d56f: add bx,[bp+0x4]
L_d572: push word [bx+0x4]
L_d575: call ui_write_string
L_d578: mov [bp-0xa],si
L_d57b: call dial_read_key
L_d57e: mov_load si,ax
L_d580: mov ah,[bp-0xa]
L_d583: sub_load al,al
L_d585: or ax,[bp-0x10]
L_d588: push ax
L_d589: push word [0x1f80]
L_d58d: mov_load bx,di
L_d58f: shl bx,1
L_d591: add bx,[bp+0x4]
L_d594: push word [bx+0x4]
L_d597: call ui_write_string
L_d59a: push word [0x1f82]
L_d59e: mov ax,[bp-0xa]
L_d5a1: mul word [screen_video_row_bytes]
L_d5a5: mov cx,[bp-0x10]
L_d5a8: shl cx,1
L_d5aa: add_load ax,cx
L_d5ac: inc ax
L_d5ad: push ax
L_d5ae: call text_write_char
L_d5b1: mov_load ax,si
L_d5b3: sub ax,strict word 0xd
L_d5b6: jz short L_d5bb
L_d5b8: jmp near L_d470
L_d5bb: shl di,1
L_d5bd: mov bx,[bp+0x4]
L_d5c0: mov ax,[bx+di+0x1a]
L_d5c3: jmp short L_d5cc
L_d5c5: mov ax,0xffff
L_d5c8: jmp short L_d5cc
L_d5ca: mov_load ax,si
L_d5cc: pop si
L_d5cd: pop di
L_d5ce: mov_load sp,bp
L_d5d0: pop bp
L_d5d1: ret

ui_pulldown_find_column_key:
        push bp
L_d5d3: mov_load bp,sp
L_d5d5: mov word [pulldown_jump_column],0x0
L_d5db: mov bx,0x293a
L_d5de: cmp bx,0x2948
L_d5e2: ja short L_d5f8
L_d5e4: mov ax,[bp+0x4]
L_d5e7: cmp [bx],ax
L_d5e9: jz short L_d5f3
L_d5eb: inc bx
L_d5ec: inc bx
L_d5ed: inc word [pulldown_jump_column]
L_d5f1: jmp short L_d5de
L_d5f3: mov ax,[pulldown_jump_column]
L_d5f6: jmp short L_d5fe
L_d5f8: mov ax,0xffff
L_d5fb: mov [pulldown_jump_column],ax
L_d5fe: mov_load sp,bp
L_d600: pop bp
L_d601: ret

translation_editor_draw_page:
        push bp
L_d603: mov_load bp,sp
L_d605: sub sp,0x6
L_d608: push di
L_d609: push si
L_d60a: mov si,[bp+0x4]
L_d60d: mov word [bp-0x4],0x1
L_d612: call cursor_shape_hide
L_d615: mov word [bp-0x6],0x0
L_d61a: mov di,0x2
L_d61d: lea ax,[si+0x10]
L_d620: mov [bp-0x2],ax
L_d623: jmp short L_d647
L_d625: mov al,[si-0x2ff6]
L_d629: sub_load ah,ah
L_d62b: push ax
L_d62c: push si
L_d62d: mov ax,0x7a26
L_d630: push ax
L_d631: push word [0x1f78]
L_d635: mov_load ax,di
L_d637: mov_load ah,al
L_d639: sub_load al,al
L_d63b: or ax,[bp-0x4]
L_d63e: push ax
L_d63f: call ui_printf
L_d642: add sp,0xa
L_d645: inc di
L_d646: inc si
L_d647: cmp [bp-0x2],si
L_d64a: jg short L_d625
L_d64c: add word [bp-0x4],0xa
L_d650: inc word [bp-0x6]
L_d653: cmp word [bp-0x6],0x8
L_d657: jl short L_d61a
L_d659: call cursor_shape_show
L_d65c: pop si
L_d65d: pop di
L_d65e: mov_load sp,bp
L_d660: pop bp
L_d661: ret

translation_editor:
        push bp
L_d663: mov_load bp,sp
L_d665: sub sp,0x14
L_d668: push di
L_d669: push si
L_d66a: mov word [help_context],0x2c
L_d670: sub_load di,di
L_d672: mov [bp-0xc],di
L_d675: mov [bp-0x8],di
L_d678: call ui_cursor_push
L_d67b: call display_snapshot
L_d67e: mov [bp-0x14],ax
L_d681: mov [bp-0x12],dx
L_d684: push word [0x1f78]
L_d688: call terminal_reset_clear_video
L_d68b: mov ax,0x31b8
L_d68e: push ax
L_d68f: call ui_draw_label_table
L_d692: jmp near L_d90e
L_d695: mov ax,0x1404
L_d698: push ax
L_d699: push word [0x1f78]
L_d69d: push word [0x31b0]
L_d6a1: call ui_write_string
L_d6a4: cmp word [translation_mode],0x0
L_d6a9: jz short L_d6b9
L_d6ab: mov ax,0x161b
L_d6ae: push ax
L_d6af: push word [0x1f78]
L_d6b3: push word [0x31b2]
L_d6b7: jmp short L_d6c5
L_d6b9: mov ax,0x161b
L_d6bc: push ax
L_d6bd: push word [0x1f78]
L_d6c1: push word [0x31b4]
L_d6c5: call ui_write_string
L_d6c8: mov ax,0x1828
L_d6cb: push ax
L_d6cc: push word [0x1f7a]
L_d6d0: mov ax,0x31d0
L_d6d3: push ax
L_d6d4: call ui_write_string
L_d6d7: mov ax,0x183c
L_d6da: push ax
L_d6db: push word [0x1f7a]
L_d6df: mov ax,0x31d0
L_d6e2: push ax
L_d6e3: call ui_write_string
L_d6e6: mov ax,0x18
L_d6e9: push ax
L_d6ea: mov ax,0x28
L_d6ed: push ax
L_d6ee: call screen_cursor_pack
L_d6f1: mov [bp-0xa],di
L_d6f4: call keyboard_poll
L_d6f7: or_load ax,ax
L_d6f9: jz short L_d6f4
L_d6fb: call keyboard_peek
L_d6fe: mov_load si,ax
L_d700: sub ax,0x11b
L_d703: jnz short L_d708
L_d705: jmp near L_d84d
L_d708: sub ax,0x39e5
L_d70b: jnz short L_d710
L_d70d: jmp near L_d862
L_d710: sub ax,0x100
L_d713: jnz short L_d718
L_d715: jmp near L_d86f
L_d718: sub ax,0x100
L_d71b: jnz short L_d720
L_d71d: jmp near L_d87e
L_d720: sub ax,0x100
L_d723: jnz short L_d728
L_d725: jmp near L_d8ff
L_d728: and si,0xff
L_d72c: cmp si,0x30
L_d72f: jnl short L_d734
L_d731: jmp near L_d844
L_d734: cmp si,0x39
L_d737: jng short L_d73c
L_d739: jmp near L_d844
L_d73c: mov word [bp-0x8],0x1
L_d741: sub_load ax,ax
L_d743: push ax
L_d744: mov cx,0x1400
L_d747: push cx
L_d748: mov cx,0x164f
L_d74b: push cx
L_d74c: push word [0x1f78]
L_d750: call erase_scroll_up
L_d753: sub_load si,si
L_d755: or_load si,si
L_d757: jz short L_d75c
L_d759: call sound_beep
L_d75c: mov ax,0x1828
L_d75f: push ax
L_d760: push word [0x1f7a]
L_d764: mov ax,0x3
L_d767: push ax
L_d768: mov ax,0xffff
L_d76b: push ax
L_d76c: call ui_edit_integer_field
L_d76f: mov_load di,ax
L_d771: cmp di,0xffffffffffffffff
L_d774: jz short L_d79e
L_d776: mov si,0x1
L_d779: cmp word [bp-0xa],0x0
L_d77d: jnz short L_d78c
L_d77f: or_load di,di
L_d781: jl short L_d798
L_d783: cmp di,0x7f
L_d786: jg short L_d798
L_d788: sub_load dx,dx
L_d78a: jmp short L_d79a
L_d78c: cmp di,0x80
L_d790: jl short L_d798
L_d792: cmp di,0xff
L_d796: jng short L_d788
L_d798: mov_load dx,si
L_d79a: or_load dx,dx
L_d79c: jnz short L_d755
L_d79e: cmp di,0xffffffffffffffff
L_d7a1: jnz short L_d7a9
L_d7a3: mov di,[bp-0xa]
L_d7a6: jmp near L_d915
L_d7a9: sub_load dx,dx
L_d7ab: mov [bp-0x6],di
L_d7ae: or_load dx,dx
L_d7b0: jz short L_d7b5
L_d7b2: call sound_beep
L_d7b5: mov ax,0x183c
L_d7b8: push ax
L_d7b9: push word [0x1f7a]
L_d7bd: mov ax,0x3
L_d7c0: push ax
L_d7c1: mov ax,0xffff
L_d7c4: push ax
L_d7c5: call ui_edit_integer_field
L_d7c8: mov_load si,ax
L_d7ca: cmp si,0xffffffffffffffff
L_d7cd: jz short L_d7dc
L_d7cf: mov dx,0x1
L_d7d2: or_load si,si
L_d7d4: jl short L_d7ae
L_d7d6: cmp si,0xff
L_d7da: jg short L_d7ae
L_d7dc: cmp si,0xffffffffffffffff
L_d7df: jz short L_d7a3
L_d7e1: mov_load ax,di
L_d7e3: sub ax,[bp-0xa]
L_d7e6: mov cx,0x10
L_d7e9: mov_load bx,ax
L_d7eb: cwd
L_d7ec: idiv cx
L_d7ee: mov_load ax,bx
L_d7f0: mov_load bx,dx
L_d7f2: cwd
L_d7f3: xor_load ax,dx
L_d7f5: sub_load ax,dx
L_d7f7: mov cx,0x4
L_d7fa: sar ax,cl
L_d7fc: xor_load ax,dx
L_d7fe: sub_load ax,dx
L_d800: mov cx,0xa
L_d803: imul cx
L_d805: inc ax
L_d806: mov_load bh,bl
L_d808: add bh,0x2
L_d80b: sub_load bl,bl
L_d80d: or_load bx,ax
L_d80f: mov [bp-0x4],bx
L_d812: mov_load ax,si
L_d814: mov [di-0x2ff6],al
L_d818: sub_load ah,ah
L_d81a: cmp_load ax,di
L_d81c: jnz short L_d823
L_d81e: mov ax,[0x1f78]
L_d821: jmp short L_d826
L_d823: mov ax,[0x1f7a]
L_d826: mov [bp-0x2],ax
L_d829: mov al,[di-0x2ff6]
L_d82d: sub_load ah,ah
L_d82f: push ax
L_d830: push di
L_d831: mov ax,0x7a2e
L_d834: push ax
L_d835: push word [bp-0x2]
L_d838: push word [bp-0x4]
L_d83b: call ui_printf
L_d83e: add sp,0xa
L_d841: jmp near L_d7a3
L_d844: call sound_beep
L_d847: call keyboard_read
L_d84a: jmp near L_d915
L_d84d: cmp word [translation_mode],0x0
L_d852: jnz short L_d857
L_d854: call translation_table_identity
L_d857: call keyboard_read
L_d85a: mov word [bp-0xc],0x1
L_d85f: jmp near L_d915
L_d862: call keyboard_read
L_d865: lea ax,[bp-0x8]
L_d868: push ax
L_d869: call translation_editor_save
L_d86c: jmp near L_d914
L_d86f: call keyboard_read
L_d872: cmp di,0x1
L_d875: sbb_load ax,ax
L_d877: and ax,0x80
L_d87a: mov_load di,ax
L_d87c: jmp short L_d8fc
L_d87e: cmp word [bp-0x8],0x0
L_d882: jz short L_d8eb
L_d884: sub_load ax,ax
L_d886: push ax
L_d887: mov cx,0x1400
L_d88a: push cx
L_d88b: mov dx,0x164f
L_d88e: push dx
L_d88f: push word [0x1f78]
L_d893: call erase_scroll_up
L_d896: mov ax,0x1514
L_d899: push ax
L_d89a: push word [0x1f7a]
L_d89e: mov ax,0x31d4
L_d8a1: push ax
L_d8a2: call ui_write_string
L_d8a5: mov ax,0x161a
L_d8a8: push ax
L_d8a9: push word [0x1f7a]
L_d8ad: mov ax,0x31fe
L_d8b0: push ax
L_d8b1: call ui_write_string
L_d8b4: mov ax,0x1638
L_d8b7: push ax
L_d8b8: push word [0x1f7a]
L_d8bc: sub_load ax,ax
L_d8be: push ax
L_d8bf: call aspect_abort_yesno
L_d8c2: mov_load si,ax
L_d8c4: sub_load ax,ax
L_d8c6: push ax
L_d8c7: mov cx,0x1400
L_d8ca: push cx
L_d8cb: mov cx,0x164f
L_d8ce: push cx
L_d8cf: push word [0x1f78]
L_d8d3: call erase_scroll_up
L_d8d6: or_load si,si
L_d8d8: jz short L_d8e4
L_d8da: lea ax,[bp-0x8]
L_d8dd: push ax
L_d8de: call translation_editor_save
L_d8e1: pop bx
L_d8e2: jmp short L_d8ee
L_d8e4: mov word [bp-0x8],0x0
L_d8e9: jmp short L_d8ee
L_d8eb: call keyboard_read
L_d8ee: mov word [translation_mode],0x1
L_d8f4: call translation_editor_show_busy
L_d8f7: call translation_table_load
L_d8fa: sub_load di,di
L_d8fc: push di
L_d8fd: jmp short L_d911
L_d8ff: call keyboard_read
L_d902: sub_load di,di
L_d904: mov [translation_mode],di
L_d908: call translation_editor_show_busy
L_d90b: call translation_table_identity
L_d90e: sub_load ax,ax
L_d910: push ax
L_d911: call translation_editor_draw_page
L_d914: pop bx
L_d915: cmp word [bp-0xc],0x0
L_d919: jnz short L_d91e
L_d91b: jmp near L_d695
L_d91e: call keyboard_peek
L_d921: or_load ax,ax
L_d923: jz short L_d928
L_d925: call keyboard_read
L_d928: call ui_cursor_pop
L_d92b: push word [bp-0x12]
L_d92e: push word [bp-0x14]
L_d931: call keymap_restore_screen
L_d934: pop si
L_d935: pop di
L_d936: mov_load sp,bp
L_d938: pop bp
L_d939: ret

translation_editor_show_busy:
        mov ax,0x161b
L_d93d: push ax
L_d93e: mov ax,[0x1f78]
L_d941: or al,0x80
L_d943: push ax
L_d944: push word [0x31b6]
L_d948: call ui_write_string
L_d94b: ret

translation_editor_save:
        push bp
L_d94d: mov_load bp,sp
L_d94f: call translation_editor_show_busy
L_d952: call aspect_console_wait_second
L_d955: call translation_table_save
L_d958: mov bx,[bp+0x4]
L_d95b: mov word [bx],0x0
L_d95f: mov_load sp,bp
L_d961: pop bp
L_d962: ret
; bytes REA does not decode as code
L_d963: db 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
