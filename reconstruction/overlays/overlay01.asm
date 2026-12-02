; Recovered PCPlus 2.01 overlay 1: shared file-list picker used by overlays 2, 3 and 8.
; Not original source: an exact, editable re-expression of original PCPlus 2.01
; bytes (SHA-256 6401ccfddaf3aa5fe923ddeb5a76423b9216880dff6be2891e38ffcce8716904).
; Region: overlay 1, CS-relative [0xd0d0, 0xd4d0), file offset 58080, 1024 bytes.
; Names are analyst annotations (reconstruction/symbols.json for resident services);
; ext_XXXX are unnamed services outside this range.
BITS 16
CPU 8086
ORG 0xd0d0
%define ui_status_message 0x3226
%define help_resolve 0x353d
%define sound_beep 0x376d
%define ui_window_save 0x3fc7
%define ui_window_restore 0x4015
%define ui_error_message 0x427f
%define meta_editor_inverse 0x4a04
%define dos_find_first 0x5b54
%define dos_find_next 0x5b68
%define erase_scroll_down 0x6ec2
%define erase_scroll_up 0x6edc
%define ui_printf 0x75e8
%define dial_read_key 0x7878
%define crt_strcpy 0x8268
%define crt_sprintf 0x82b6
%define crt_strchr 0x8c2a
%define crt_strcmpi 0x93de
%define crt_strcmp 0x9476
%define mouse_scale_x 0x2068 ; DS global
%define file_picker_count 0x8f94 ; DS global
%define file_picker_cursor_row 0x8f96 ; DS global
%define file_picker_top 0x8f98 ; DS global
%define file_picker_names 0x8f9a ; DS global
%define clipboard_work_name 0xce6a ; DS global
%include "encodings.inc"
%include "lift.inc"


file_picker_choose:
        push bp
L_d0d1: mov_load bp,sp
L_d0d3: sub sp,0x8
L_d0d6: push di
L_d0d7: push si
L_d0d8: mov di,[bp+0x4]
L_d0db: mov word [file_picker_names],0xc062
L_d0e1: push di
L_d0e2: mov ax,0x5e6d
L_d0e5: push ax
L_d0e6: mov ax,0xce6a
L_d0e9: push ax
L_d0ea: call crt_sprintf
L_d0ed: add sp,0x6
L_d0f0: sub_load ax,ax
L_d0f2: push ax
L_d0f3: call dos_find_first
L_d0f6: pop bx
L_d0f7: or_load ax,ax
L_d0f9: jnz short L_d10d
L_d0fb: mov ax,0xce6a
L_d0fe: push ax
L_d0ff: call help_resolve
L_d102: pop bx
L_d103: push ax
L_d104: mov ax,0xce6a
L_d107: push ax
L_d108: call crt_strcpy
L_d10b: pop bx
L_d10c: pop bx
L_d10d: sub_load ax,ax
L_d10f: push ax
L_d110: call dos_find_first
L_d113: pop bx
L_d114: or_load ax,ax
L_d116: jnz short L_d131
L_d118: push di
L_d119: push word [0x21aa]
L_d11d: mov ax,0xce6a
L_d120: push ax
L_d121: call crt_sprintf
L_d124: add sp,0x6
L_d127: lea bx,[clipboard_work_name]
L_d12b: call ui_error_message
L_d12e: jmp near L_d2fa
L_d131: mov ax,0x5e78
L_d134: push ax
L_d135: call ui_window_save
L_d138: pop bx
L_d139: mov [bp-0x8],ax
L_d13c: mov [bp-0x6],dx
L_d13f: push di
L_d140: push word [0x21a8]
L_d144: push word [0x1f7a]
L_d148: mov ax,0x321
L_d14b: push ax
L_d14c: call ui_printf
L_d14f: add sp,0x8
L_d152: mov word [file_picker_count],0x0
L_d158: mov ax,0x2e
L_d15b: push ax
L_d15c: mov ax,0xce3e
L_d15f: push ax
L_d160: call crt_strchr
L_d163: pop bx
L_d164: pop bx
L_d165: mov_load si,ax
L_d167: or_load si,si
L_d169: jz short L_d16e
L_d16b: mov byte [si],0x0
L_d16e: mov ax,0xce3e
L_d171: push ax
L_d172: inc word [file_picker_count]
L_d176: mov ax,[file_picker_count]
L_d179: mov cx,0x9
L_d17c: mul cx
L_d17e: add ax,[file_picker_names]
L_d182: push ax
L_d183: call crt_strcpy
L_d186: pop bx
L_d187: pop bx
L_d188: cmp word [file_picker_count],0x3e9
L_d18e: jnc short L_d19b
L_d190: sub_load ax,ax
L_d192: push ax
L_d193: call dos_find_next
L_d196: pop bx
L_d197: or_load ax,ax
L_d199: jnz short L_d158
L_d19b: call file_picker_sort_names
L_d19e: mov ax,0x1
L_d1a1: mov [file_picker_top],ax
L_d1a4: mov [file_picker_cursor_row],ax
L_d1a7: call file_picker_draw_page
L_d1aa: mov ax,0x21ac
L_d1ad: push ax
L_d1ae: call ui_status_message
L_d1b1: pop bx
L_d1b2: mov word [0x7a50],0x2710
L_d1b8: mov si,[bp-0x8]
L_d1bb: call dial_read_key
L_d1be: sub ax,strict word 0xd
L_d1c1: jnz short L_d1c6
L_d1c3: jmp near L_d2ab
L_d1c6: sub ax,strict word 0xe
L_d1c9: jnz short L_d1ce
L_d1cb: jmp near L_d2e6
L_d1ce: sub ax,0x46e5
L_d1d1: jz short L_d238
L_d1d3: sub ax,0x100
L_d1d6: jz short L_d1f4
L_d1d8: sub ax,0x100
L_d1db: jz short L_d223
L_d1dd: sub ax,0x600
L_d1e0: jz short L_d244
L_d1e2: sub ax,0x100
L_d1e5: jz short L_d25b
L_d1e7: sub ax,0x100
L_d1ea: jnz short L_d1ef
L_d1ec: jmp near L_d295
L_d1ef: call sound_beep
L_d1f2: jmp short L_d1bb
L_d1f4: cmp word [file_picker_cursor_row],0x1
L_d1f9: jz short L_d213
L_d1fb: mov ax,0x1
L_d1fe: push ax
L_d1ff: sub_load cx,cx
L_d201: push cx
L_d202: call file_picker_draw_row
L_d205: dec word [file_picker_cursor_row]
L_d209: mov ax,0x1
L_d20c: push ax
L_d20d: push ax
L_d20e: call file_picker_draw_row
L_d211: jmp short L_d1bb
L_d213: cmp word [file_picker_top],0x1
L_d218: jz short L_d1bb
L_d21a: mov ax,0x1
L_d21d: push ax
L_d21e: call file_picker_scroll_line
L_d221: jmp short L_d1bb
L_d223: cmp word [file_picker_top],0x1
L_d228: jna short L_d1bb
L_d22a: cmp word [file_picker_top],0x10
L_d22f: jc short L_d238
L_d231: sub word [file_picker_top],0xf
L_d236: jmp short L_d23e
L_d238: mov word [file_picker_top],0x1
L_d23e: call file_picker_draw_page
L_d241: jmp near L_d1bb
L_d244: cmp word [file_picker_count],0xf
L_d249: jna short L_d253
L_d24b: mov ax,[file_picker_count]
L_d24e: sub ax,strict word 0xe
L_d251: jmp short L_d256
L_d253: mov ax,0x1
L_d256: mov [file_picker_top],ax
L_d259: jmp short L_d23e
L_d25b: mov ax,[file_picker_cursor_row]
L_d25e: add ax,[file_picker_top]
L_d262: cmp ax,[file_picker_count]
L_d266: jna short L_d26b
L_d268: jmp near L_d1bb
L_d26b: cmp word [file_picker_cursor_row],0xf
L_d270: jnc short L_d282
L_d272: mov ax,0x1
L_d275: push ax
L_d276: sub_load cx,cx
L_d278: push cx
L_d279: call file_picker_draw_row
L_d27c: inc word [file_picker_cursor_row]
L_d280: jmp short L_d209
L_d282: mov ax,[file_picker_count]
L_d285: sub ax,strict word 0xf
L_d288: cmp ax,[file_picker_top]
L_d28c: jnc short L_d291
L_d28e: jmp near L_d1bb
L_d291: sub_load ax,ax
L_d293: jmp short L_d21d
L_d295: mov ax,[file_picker_top]
L_d298: add ax,strict word 0xf
L_d29b: cmp ax,[file_picker_count]
L_d29f: jna short L_d2a4
L_d2a1: jmp near L_d1bb
L_d2a4: add word [file_picker_top],0xf
L_d2a9: jmp short L_d23e
L_d2ab: push di
L_d2ac: mov ax,[file_picker_top]
L_d2af: add ax,[file_picker_cursor_row]
L_d2b3: mov cx,0x9
L_d2b6: mul cx
L_d2b8: add ax,[file_picker_names]
L_d2bc: sub_load ax,cx
L_d2be: push ax
L_d2bf: mov ax,0x5e72
L_d2c2: push ax
L_d2c3: mov ax,0xce6a
L_d2c6: push ax
L_d2c7: call crt_sprintf
L_d2ca: add sp,0x8
L_d2cd: push word [bp-0x6]
L_d2d0: push si
L_d2d1: mov ax,0x5e78
L_d2d4: push ax
L_d2d5: call ui_window_restore
L_d2d8: add sp,0x6
L_d2db: mov ax,[mouse_scale_x]
L_d2de: mov [0x7a50],ax
L_d2e1: mov ax,0x1
L_d2e4: jmp short L_d2fc
L_d2e6: push word [bp-0x6]
L_d2e9: push si
L_d2ea: mov ax,0x5e78
L_d2ed: push ax
L_d2ee: call ui_window_restore
L_d2f1: add sp,0x6
L_d2f4: mov ax,[mouse_scale_x]
L_d2f7: mov [0x7a50],ax
L_d2fa: sub_load ax,ax
L_d2fc: pop si
L_d2fd: pop di
L_d2fe: mov_load sp,bp
L_d300: pop bp
L_d301: ret word 0x2

file_picker_draw_page:
        push bp
L_d305: mov_load bp,sp
L_d307: sub sp,0x2
L_d30a: push di
L_d30b: push si
L_d30c: mov word [file_picker_cursor_row],0x1
L_d312: mov si,0x523
L_d315: sub_load ax,ax
L_d317: push ax
L_d318: mov ax,0x522
L_d31b: push ax
L_d31c: mov ax,0x132d
L_d31f: push ax
L_d320: push word [0x1f78]
L_d324: call erase_scroll_up
L_d327: mov ax,[file_picker_top]
L_d32a: mov_load di,ax
L_d32c: mov cx,0x9
L_d32f: imul cx
L_d331: mov [bp-0x2],ax
L_d334: jmp short L_d35b
L_d336: cmp [file_picker_count],di
L_d33a: jc short L_d361
L_d33c: mov ax,[file_picker_names]
L_d33f: add ax,[bp-0x2]
L_d342: push ax
L_d343: push word [0x5e82]
L_d347: push word [0x1f78]
L_d34b: push si
L_d34c: call ui_printf
L_d34f: add sp,0x8
L_d352: add si,0x100
L_d356: add word [bp-0x2],0x9
L_d35a: inc di
L_d35b: cmp si,0x1400
L_d35f: jc short L_d336
L_d361: mov ax,0x9
L_d364: mul word [file_picker_top]
L_d368: add ax,[file_picker_names]
L_d36c: push ax
L_d36d: push word [0x5e82]
L_d371: push word [0x1f78]
L_d375: call meta_editor_inverse
L_d378: pop bx
L_d379: push ax
L_d37a: mov ax,0x523
L_d37d: push ax
L_d37e: call ui_printf
L_d381: add sp,0x8
L_d384: pop si
L_d385: pop di
L_d386: mov_load sp,bp
L_d388: pop bp
L_d389: ret

file_picker_draw_row:
        push bp
L_d38b: mov_load bp,sp
L_d38d: push di
L_d38e: push si
L_d38f: mov si,[file_picker_top]
L_d393: cmp word [bp+0x6],0x0
L_d397: jz short L_d3aa
L_d399: cmp word [bp+0x6],0x1
L_d39d: jnz short L_d3a5
L_d39f: mov ax,[file_picker_cursor_row]
L_d3a2: dec ax
L_d3a3: jmp short L_d3a8
L_d3a5: mov ax,0xe
L_d3a8: add_load si,ax
L_d3aa: cmp word [bp+0x4],0x0
L_d3ae: jz short L_d3bc
L_d3b0: push word [0x1f78]
L_d3b4: call meta_editor_inverse
L_d3b7: pop bx
L_d3b8: mov_load di,ax
L_d3ba: jmp short L_d3c0
L_d3bc: mov di,[0x1f78]
L_d3c0: mov_load ax,si
L_d3c2: mov cx,0x9
L_d3c5: mul cx
L_d3c7: add ax,[file_picker_names]
L_d3cb: push ax
L_d3cc: push word [0x5e82]
L_d3d0: push di
L_d3d1: mov al,[file_picker_cursor_row]
L_d3d4: add al,0x4
L_d3d6: mov cl,0x23
L_d3d8: mov_load ch,al
L_d3da: push cx
L_d3db: call ui_printf
L_d3de: add sp,0x8
L_d3e1: pop si
L_d3e2: pop di
L_d3e3: mov_load sp,bp
L_d3e5: pop bp
L_d3e6: ret word 0x4

file_picker_scroll_line:
        push bp
L_d3ea: mov_load bp,sp
L_d3ec: cmp word [bp+0x4],0x0
L_d3f0: jz short L_d414
L_d3f2: sub_load ax,ax
L_d3f4: push ax
L_d3f5: push ax
L_d3f6: call file_picker_draw_row
L_d3f9: mov ax,0x1
L_d3fc: push ax
L_d3fd: mov cx,0x522
L_d400: push cx
L_d401: mov cx,0x132d
L_d404: push cx
L_d405: push word [0x1f78]
L_d409: call erase_scroll_down
L_d40c: dec word [file_picker_top]
L_d410: sub_load ax,ax
L_d412: jmp short L_d438
L_d414: mov ax,0x2
L_d417: push ax
L_d418: sub_load cx,cx
L_d41a: push cx
L_d41b: call file_picker_draw_row
L_d41e: mov ax,0x1
L_d421: push ax
L_d422: mov cx,0x522
L_d425: push cx
L_d426: mov cx,0x132d
L_d429: push cx
L_d42a: push word [0x1f78]
L_d42e: call erase_scroll_up
L_d431: inc word [file_picker_top]
L_d435: mov ax,0x2
L_d438: push ax
L_d439: mov ax,0x1
L_d43c: push ax
L_d43d: call file_picker_draw_row
L_d440: mov_load sp,bp
L_d442: pop bp
L_d443: ret word 0x2

file_picker_sort_names:
        push bp
L_d447: mov_load bp,sp
L_d449: sub sp,0xa
L_d44c: push di
L_d44d: push si
L_d44e: mov ax,[file_picker_names]
L_d451: add ax,strict word 0x9
L_d454: push ax
L_d455: lea ax,[bp-0xa]
L_d458: push ax
L_d459: call crt_strcpy
L_d45c: pop bx
L_d45d: pop bx
L_d45e: mov di,0x2
L_d461: mov si,0x12
L_d464: jmp short L_d4ad
L_d466: mov ax,[file_picker_names]
L_d469: add_load ax,si
L_d46b: push ax
L_d46c: sub ax,strict word 0x9
L_d46f: push ax
L_d470: call crt_strcmpi
L_d473: pop bx
L_d474: pop bx
L_d475: or_load ax,ax
L_d477: jng short L_d4a9
L_d479: mov ax,[file_picker_names]
L_d47c: add_load ax,si
L_d47e: sub ax,strict word 0x9
L_d481: push ax
L_d482: lea ax,[bp-0xa]
L_d485: push ax
L_d486: call crt_strcpy
L_d489: pop bx
L_d48a: pop bx
L_d48b: mov ax,[file_picker_names]
L_d48e: add_load ax,si
L_d490: push ax
L_d491: sub ax,strict word 0x9
L_d494: push ax
L_d495: call crt_strcpy
L_d498: pop bx
L_d499: pop bx
L_d49a: lea ax,[bp-0xa]
L_d49d: push ax
L_d49e: mov ax,[file_picker_names]
L_d4a1: add_load ax,si
L_d4a3: push ax
L_d4a4: call crt_strcpy
L_d4a7: pop bx
L_d4a8: pop bx
L_d4a9: add si,0x9
L_d4ac: inc di
L_d4ad: cmp [file_picker_count],di
L_d4b1: jnc short L_d466
L_d4b3: mov ax,[file_picker_names]
L_d4b6: add ax,strict word 0x9
L_d4b9: push ax
L_d4ba: lea ax,[bp-0xa]
L_d4bd: push ax
L_d4be: call crt_strcmp
L_d4c1: pop bx
L_d4c2: pop bx
L_d4c3: or_load ax,ax
L_d4c5: jnz short L_d44e
L_d4c7: pop si
L_d4c8: pop di
L_d4c9: mov_load sp,bp
L_d4cb: pop bp
L_d4cc: ret
; bytes REA does not decode as code
L_d4cd: db 0x00,0x00,0x00
