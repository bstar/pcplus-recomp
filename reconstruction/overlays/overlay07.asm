; Recovered PCPlus 2.01 overlay 7: dialing directory entry operations: erase, dialing codes, listing (docs/ASPECT_SCRIPT_CONNECTION_RECOVERY.md).
; Not original source: an exact, editable re-expression of original PCPlus 2.01
; bytes (SHA-256 6401ccfddaf3aa5fe923ddeb5a76423b9216880dff6be2891e38ffcce8716904).
; Region: overlay 7, CS-relative [0xe3b0, 0xeb00), file offset 74720, 1872 bytes.
; Names are analyst annotations (reconstruction/symbols.json for resident services);
; ext_XXXX are unnamed services outside this range.
BITS 16
CPU 8086
ORG 0xe3b0
%define help_resolve 0x353d
%define sound_beep 0x376d
%define ui_wait_two_seconds 0x379e
%define ui_window_save 0x3fc7
%define ui_window_restore 0x4015
%define ui_window_draw 0x4056
%define meta_keys_program_service 0x433d
%define keymap_restore_screen 0x4870
%define meta_editor_inverse 0x4a04
%define keyboard_read 0x64fe
%define keyboard_peek 0x651a
%define display_snapshot 0x6bbe
%define ui_write_string 0x6bf0
%define cursor_shape_show 0x6dca
%define aspect_abort_yesno 0x6dde
%define cursor_shape_hide 0x6e5a
%define screen_cursor_pack 0x6e66
%define ui_printf 0x75e8
%define ui_draw_label_table 0x780e
%define dial_read_key 0x7878
%define dial_edit_number 0x7880
%define aspect_serial_upper_byte 0x8252
%define crt_strcpy 0x8268
%define crt_fclose 0x8318
%define crt_fopen 0x841a
%define crt_fseek 0x853a
%define crt_fwrite 0x86ac
%define crt_strcat 0x8bea
%define crt_fflush 0x8c54
%define crt_fputs 0x8e88
%define crt_strupr 0x9128
%define native_string_far_copy 0x9286
%define aspect_string_fill 0x9736
%define crt_fprintf 0x9786
%define directory_write_entry 0xdd28
%define directory_cache_store_entry 0xdd94
%define directory_cache_load_entry 0xddb6
%define directory_marked_count 0x6f50 ; DS global
%define directory_file 0xe648 ; DS global
%define directory_records_segment 0xe64a ; DS global
%define directory_records_offset 0xe64c ; DS global
%define directory_local_segment 0xe64e ; DS global
%define directory_current_record 0xe650 ; DS global
%include "encodings.inc"
%include "lift.inc"


directory_erase_entries:
        push bp
L_e3b1: mov_load bp,sp
L_e3b3: sub sp,0x8
L_e3b6: push di
L_e3b7: push si
L_e3b8: mov ax,0x6fd4
L_e3bb: push ax
L_e3bc: call ui_window_save
L_e3bf: pop bx
L_e3c0: mov_load di,ax
L_e3c2: mov [bp-0x6],dx
L_e3c5: cmp word [directory_marked_count],0x0
L_e3ca: jz short L_e40f
L_e3cc: push word [directory_marked_count]
L_e3d0: mov ax,0x6d4a
L_e3d3: push ax
L_e3d4: push word [0x1f78]
L_e3d8: mov ax,0xe03
L_e3db: push ax
L_e3dc: call ui_printf
L_e3df: add sp,0x8
L_e3e2: mov ax,0xe23
L_e3e5: push ax
L_e3e6: push word [0x1f7a]
L_e3ea: mov ax,0x1
L_e3ed: push ax
L_e3ee: call aspect_abort_yesno
L_e3f1: or_load ax,ax
L_e3f3: jz short L_e40f
L_e3f5: mov si,0x1
L_e3f8: jmp short L_e407
L_e3fa: cmp byte [si-0x1a82],0x0
L_e3ff: jz short L_e406
L_e401: push si
L_e402: call directory_erase_entry
L_e405: pop bx
L_e406: inc si
L_e407: cmp si,0xc9
L_e40b: jl short L_e3fa
L_e40d: jmp short L_e43e
L_e40f: push word [bp+0x4]
L_e412: mov ax,0x6d6c
L_e415: push ax
L_e416: push word [0x1f78]
L_e41a: mov ax,0xe03
L_e41d: push ax
L_e41e: call ui_printf
L_e421: add sp,0x8
L_e424: mov ax,0xe21
L_e427: push ax
L_e428: push word [0x1f7a]
L_e42c: mov ax,0x1
L_e42f: push ax
L_e430: call aspect_abort_yesno
L_e433: or_load ax,ax
L_e435: jz short L_e446
L_e437: push word [bp+0x4]
L_e43a: call directory_erase_entry
L_e43d: pop bx
L_e43e: push word [directory_file]
L_e442: call crt_fflush
L_e445: pop bx
L_e446: push word [bp-0x6]
L_e449: push di
L_e44a: mov ax,0x6fd4
L_e44d: push ax
L_e44e: call ui_window_restore
L_e451: add sp,0x6
L_e454: pop si
L_e455: pop di
L_e456: mov_load sp,bp
L_e458: pop bp
L_e459: ret

directory_erase_entry:
        push bp
L_e45b: mov_load bp,sp
L_e45d: mov bx,[bp+0x4]
L_e460: cmp byte [bx-0x1a82],0x0
L_e465: jz short L_e470
L_e467: mov byte [bx-0x1a82],0x0
L_e46c: dec word [directory_marked_count]
L_e470: mov ax,0x72
L_e473: push ax
L_e474: imul word [bp+0x4]
L_e477: add ax,[directory_records_offset]
L_e47b: push ax
L_e47c: push word [directory_records_segment]
L_e480: mov ax,0x6f58
L_e483: push ax
L_e484: push word [directory_local_segment]
L_e488: call native_string_far_copy
L_e48b: mov_load sp,bp
L_e48d: mov ax,0x1
L_e490: push ax
L_e491: push word [bp+0x4]
L_e494: call directory_write_entry
L_e497: pop bx
L_e498: pop bx
L_e499: mov_load sp,bp
L_e49b: pop bp
L_e49c: ret

directory_edit_dialing_codes:
        push bp
L_e49e: mov_load bp,sp
L_e4a0: sub sp,0x12
L_e4a3: push di
L_e4a4: push si
L_e4a5: push word [0x1f78]
L_e4a9: call meta_editor_inverse
L_e4ac: pop bx
L_e4ad: mov [bp-0x6],ax
L_e4b0: mov ax,0x6fe8
L_e4b3: push ax
L_e4b4: call ui_window_save
L_e4b7: pop bx
L_e4b8: mov [bp-0xe],ax
L_e4bb: mov [bp-0xc],dx
L_e4be: mov ax,0x60a
L_e4c1: push ax
L_e4c2: mov ax,0x828
L_e4c5: push ax
L_e4c6: push word [0x1f7a]
L_e4ca: call ui_window_draw
L_e4cd: mov ax,0x6870
L_e4d0: push ax
L_e4d1: call ui_draw_label_table
L_e4d4: mov ax,0x90c
L_e4d7: push ax
L_e4d8: push word [0x1f78]
L_e4dc: mov ax,0x6e44
L_e4df: push ax
L_e4e0: call ui_write_string
L_e4e3: mov ax,0xe484
L_e4e6: push ax
L_e4e7: mov ax,0x667c
L_e4ea: push ax
L_e4eb: push word [bp-0x6]
L_e4ee: mov ax,0x90f
L_e4f1: push ax
L_e4f2: call ui_printf
L_e4f5: add sp,0x8
L_e4f8: mov word [bp-0x4],0x1
L_e4fd: mov word [bp-0x2],0xe49d
L_e502: jmp short L_e52d
L_e504: push word [bp-0x2]
L_e507: mov ax,[bp-0x4]
L_e50a: add ax,strict word 0x41
L_e50d: push ax
L_e50e: mov ax,0x725a
L_e511: push ax
L_e512: push word [0x1f78]
L_e516: mov al,[bp-0x4]
L_e519: add al,0x9
L_e51b: mov cl,0xc
L_e51d: mov_load ch,al
L_e51f: push cx
L_e520: call ui_printf
L_e523: add sp,0xa
L_e526: add word [bp-0x2],0x19
L_e52a: inc word [bp-0x4]
L_e52d: cmp word [bp-0x2],0xe57e
L_e532: jc short L_e504
L_e534: sub_load si,si
L_e536: jmp short L_e565
L_e538: sub ax,strict word 0x12
L_e53b: jnz short L_e540
L_e53d: jmp near L_e739
L_e540: sub ax,strict word 0x2a
L_e543: jnz short L_e548
L_e545: jmp near L_e5d6
L_e548: sub ax,strict word 0xd
L_e54b: jnz short L_e550
L_e54d: jmp near L_e6e2
L_e550: sub ax,0xeae
L_e553: jz short L_e55a
L_e555: sub ax,0x3900
L_e558: jnz short L_e55d
L_e55a: jmp near L_e63d
L_e55d: sub ax,0x800
L_e560: jz short L_e587
L_e562: call sound_beep
L_e565: mov ax,0x14
L_e568: push ax
L_e569: mov ax,0xe
L_e56c: push ax
L_e56d: call screen_cursor_pack
L_e570: call cursor_shape_show
L_e573: call dial_read_key
L_e576: push ax
L_e577: call aspect_serial_upper_byte
L_e57a: pop bx
L_e57b: mov_load di,ax
L_e57d: call cursor_shape_hide
L_e580: mov_load ax,di
L_e582: sub ax,strict word 0x9
L_e585: jnz short L_e538
L_e587: mov_load ax,si
L_e589: mov cx,0x19
L_e58c: imul cx
L_e58e: add ax,0xe484
L_e591: push ax
L_e592: mov ax,0x667c
L_e595: push ax
L_e596: push word [0x1f78]
L_e59a: mov_load ax,si
L_e59c: add al,0x9
L_e59e: mov cl,0xf
L_e5a0: mov_load ch,al
L_e5a2: push cx
L_e5a3: call ui_printf
L_e5a6: add sp,0x8
L_e5a9: cmp si,0x9
L_e5ac: jnz short L_e5b2
L_e5ae: sub_load si,si
L_e5b0: jmp short L_e5b3
L_e5b2: inc si
L_e5b3: mov_load ax,si
L_e5b5: mov cx,0x19
L_e5b8: imul cx
L_e5ba: add ax,0xe484
L_e5bd: push ax
L_e5be: mov ax,0x667c
L_e5c1: push ax
L_e5c2: push word [bp-0x6]
L_e5c5: mov_load ax,si
L_e5c7: add al,0x9
L_e5c9: mov cl,0xf
L_e5cb: mov_load ch,al
L_e5cd: push cx
L_e5ce: call ui_printf
L_e5d1: add sp,0x8
L_e5d4: jmp short L_e565
L_e5d6: mov ax,0x19
L_e5d9: push ax
L_e5da: sub_load cx,cx
L_e5dc: push cx
L_e5dd: mov_load ax,si
L_e5df: mov bx,0x19
L_e5e2: imul bx
L_e5e4: mov_load dx,ax
L_e5e6: add ax,0xe484
L_e5e9: push ax
L_e5ea: mov_load di,ax
L_e5ec: mov [bp-0x10],dx
L_e5ef: call aspect_string_fill
L_e5f2: add sp,0x6
L_e5f5: push di
L_e5f6: mov ax,0x667c
L_e5f9: push ax
L_e5fa: push word [bp-0x6]
L_e5fd: mov_load ax,si
L_e5ff: add al,0x9
L_e601: mov cl,0xf
L_e603: mov_load ch,al
L_e605: push cx
L_e606: call ui_printf
L_e609: add sp,0x8
L_e60c: sub_load ax,ax
L_e60e: push ax
L_e60f: mov ax,[bp-0x10]
L_e612: cwd
L_e613: push dx
L_e614: push ax
L_e615: push word [directory_file]
L_e619: call crt_fseek
L_e61c: add sp,0x8
L_e61f: push word [directory_file]
L_e623: mov ax,0x1
L_e626: push ax
L_e627: mov ax,0x19
L_e62a: push ax
L_e62b: push di
L_e62c: call crt_fwrite
L_e62f: add sp,0x8
L_e632: push word [directory_file]
L_e636: call crt_fflush
L_e639: pop bx
L_e63a: jmp near L_e565
L_e63d: mov_load ax,si
L_e63f: mov cx,0x19
L_e642: imul cx
L_e644: add ax,0xe484
L_e647: push ax
L_e648: mov ax,0x667c
L_e64b: push ax
L_e64c: push word [0x1f78]
L_e650: mov_load ax,si
L_e652: add al,0x9
L_e654: mov cl,0xf
L_e656: mov_load ch,al
L_e658: push cx
L_e659: call ui_printf
L_e65c: add sp,0x8
L_e65f: or_load si,si
L_e661: jnz short L_e669
L_e663: mov si,0x9
L_e666: jmp near L_e5b3
L_e669: dec si
L_e66a: jmp near L_e5b3
L_e66d: mov_load ax,si
L_e66f: mov cx,0x19
L_e672: imul cx
L_e674: add ax,0xe484
L_e677: push ax
L_e678: mov ax,0x667c
L_e67b: push ax
L_e67c: push word [0x1f78]
L_e680: mov_load ax,si
L_e682: add al,0x9
L_e684: mov cl,0xf
L_e686: mov_load ch,al
L_e688: push cx
L_e689: call ui_printf
L_e68c: add sp,0x8
L_e68f: sub_load ax,ax
L_e691: push ax
L_e692: mov cx,0x19
L_e695: mov_load ax,si
L_e697: imul cx
L_e699: mov_load cx,ax
L_e69b: cwd
L_e69c: push dx
L_e69d: push ax
L_e69e: push word [directory_file]
L_e6a2: mov [bp-0x12],cx
L_e6a5: call crt_fseek
L_e6a8: add sp,0x8
L_e6ab: push word [directory_file]
L_e6af: mov ax,0x1
L_e6b2: push ax
L_e6b3: mov ax,0x19
L_e6b6: push ax
L_e6b7: mov ax,[bp-0x12]
L_e6ba: add ax,0xe484
L_e6bd: push ax
L_e6be: call crt_fwrite
L_e6c1: add sp,0x8
L_e6c4: push word [directory_file]
L_e6c8: call crt_fflush
L_e6cb: pop bx
L_e6cc: mov_load ax,di
L_e6ce: sub ax,strict word 0x9
L_e6d1: jz short L_e6db
L_e6d3: sub ax,0xef7
L_e6d6: jz short L_e72d
L_e6d8: jmp near L_e565
L_e6db: cmp si,0x9
L_e6de: jnz short L_e72a
L_e6e0: sub_load si,si
L_e6e2: mov_load ax,si
L_e6e4: add al,0x9
L_e6e6: mov cl,0xf
L_e6e8: mov_load ch,al
L_e6ea: push cx
L_e6eb: push word [bp-0x6]
L_e6ee: mov_load ax,si
L_e6f0: mov cx,0x19
L_e6f3: imul cx
L_e6f5: add ax,0xe484
L_e6f8: push ax
L_e6f9: push ax
L_e6fa: mov ax,0x18
L_e6fd: push ax
L_e6fe: mov ax,0xdde1
L_e701: push ax
L_e702: call dial_edit_number
L_e705: mov_load di,ax
L_e707: cmp di,0xf00
L_e70b: jz short L_e712
L_e70d: cmp di,0x9
L_e710: jnz short L_e715
L_e712: jmp near L_e66d
L_e715: mov_load ax,si
L_e717: mov cx,0x19
L_e71a: imul cx
L_e71c: add ax,0xe484
L_e71f: push ax
L_e720: mov ax,0x667c
L_e723: push ax
L_e724: push word [bp-0x6]
L_e727: jmp near L_e680
L_e72a: inc si
L_e72b: jmp short L_e6e2
L_e72d: or_load si,si
L_e72f: jnz short L_e736
L_e731: mov si,0x9
L_e734: jmp short L_e6e2
L_e736: dec si
L_e737: jmp short L_e6e2
L_e739: push word [bp-0xc]
L_e73c: push word [bp-0xe]
L_e73f: mov ax,0x6fe8
L_e742: push ax
L_e743: call ui_window_restore
L_e746: add sp,0x6
L_e749: pop si
L_e74a: pop di
L_e74b: mov_load sp,bp
L_e74d: pop bp
L_e74e: ret

directory_write_listing:
        push bp
L_e750: mov_load bp,sp
L_e752: sub sp,0x28
L_e755: push di
L_e756: push si
L_e757: mov word [bp-0x6],0x0
L_e75c: mov ax,0x6fd4
L_e75f: push ax
L_e760: call ui_window_save
L_e763: pop bx
L_e764: mov [bp-0xe],ax
L_e767: mov [bp-0xc],dx
L_e76a: mov ax,0xe03
L_e76d: push ax
L_e76e: push word [0x1f78]
L_e772: mov ax,0x6d90
L_e775: push ax
L_e776: call ui_write_string
L_e779: mov ax,0xe0d
L_e77c: push ax
L_e77d: push word [0x1f7a]
L_e781: lea ax,[bp-0x28]
L_e784: push ax
L_e785: mov ax,0x7267
L_e788: push ax
L_e789: mov ax,0x18
L_e78c: push ax
L_e78d: mov ax,0x3f9c
L_e790: push ax
L_e791: call dial_edit_number
L_e794: mov_load di,ax
L_e796: cmp di,0xffffffffffffffff
L_e799: jz short L_e7c8
L_e79b: mov ax,0x6df4
L_e79e: push ax
L_e79f: mov ax,0x6690
L_e7a2: push ax
L_e7a3: push word [0x1f78]
L_e7a7: mov ax,0xe03
L_e7aa: push ax
L_e7ab: call ui_printf
L_e7ae: add sp,0x8
L_e7b1: mov ax,0xe21
L_e7b4: push ax
L_e7b5: push word [0x1f78]
L_e7b9: sub_load ax,ax
L_e7bb: push ax
L_e7bc: call aspect_abort_yesno
L_e7bf: mov [bp-0x4],ax
L_e7c2: call cursor_shape_hide
L_e7c5: inc di
L_e7c6: jnz short L_e7cb
L_e7c8: jmp near L_e97f
L_e7cb: mov ax,0x726b
L_e7ce: push ax
L_e7cf: lea ax,[bp-0x28]
L_e7d2: push ax
L_e7d3: call crt_fopen
L_e7d6: pop bx
L_e7d7: pop bx
L_e7d8: mov_load di,ax
L_e7da: or_load di,di
L_e7dc: jnz short L_e7fa
L_e7de: lea ax,[bp-0x28]
L_e7e1: push ax
L_e7e2: mov ax,0x6d9a
L_e7e5: push ax
L_e7e6: push word [0x1f7a]
L_e7ea: mov ax,0xe03
L_e7ed: push ax
L_e7ee: call ui_printf
L_e7f1: add sp,0x8
L_e7f4: call ui_wait_two_seconds
L_e7f7: jmp near L_e97f
L_e7fa: mov ax,0x6db0
L_e7fd: push ax
L_e7fe: mov ax,0x6690
L_e801: push ax
L_e802: push word [0x1f78]
L_e806: mov ax,0xe03
L_e809: push ax
L_e80a: call ui_printf
L_e80d: add sp,0x8
L_e810: call keyboard_read
L_e813: cmp ax,strict word 0x1b
L_e816: jnz short L_e81b
L_e818: jmp near L_e97f
L_e81b: mov ax,0x6be6
L_e81e: push ax
L_e81f: mov ax,0x6690
L_e822: push ax
L_e823: push word [0x1f78]
L_e827: mov ax,0xe03
L_e82a: push ax
L_e82b: call ui_printf
L_e82e: add sp,0x8
L_e831: push word [bp-0x4]
L_e834: push di
L_e835: call directory_listing_page_header
L_e838: pop bx
L_e839: pop bx
L_e83a: mov si,0x1
L_e83d: mov [bp-0x2],di
L_e840: jmp near L_e96c
L_e843: call keyboard_peek
L_e846: or_load ax,ax
L_e848: jz short L_e855
L_e84a: call keyboard_read
L_e84d: cmp ax,strict word 0x1b
L_e850: jnz short L_e855
L_e852: jmp near L_e975
L_e855: push si
L_e856: call directory_cache_load_entry
L_e859: pop bx
L_e85a: cmp byte [directory_current_record],0x0
L_e85f: jnz short L_e864
L_e861: jmp near L_e96b
L_e864: inc word [bp-0x6]
L_e867: cmp word [bp-0x6],0x33
L_e86b: jz short L_e87a
L_e86d: cmp word [bp-0x6],0x65
L_e871: jz short L_e87a
L_e873: cmp word [bp-0x6],0x97
L_e878: jnz short L_e888
L_e87a: push di
L_e87b: call directory_listing_page_end
L_e87e: pop bx
L_e87f: push word [bp-0x4]
L_e882: push di
L_e883: call directory_listing_page_header
L_e886: pop bx
L_e887: pop bx
L_e888: cmp word [bp-0x4],0x0
L_e88c: jnz short L_e891
L_e88e: jmp near L_e917
L_e891: mov ax,0xe6b9
L_e894: push ax
L_e895: mov ax,0xe6af
L_e898: push ax
L_e899: mov ax,0xe6a6
L_e89c: push ax
L_e89d: mov al,[directory_current_record+74]
L_e8a0: cbw
L_e8a1: mov_load bx,ax
L_e8a3: shl bx,1
L_e8a5: push word [bx+0x6794]
L_e8a9: mov al,[directory_current_record+73]
L_e8ac: cbw
L_e8ad: mov_load bx,ax
L_e8af: shl bx,1
L_e8b1: push word [bx+0x299c]
L_e8b5: mov al,[directory_current_record+72]
L_e8b8: cbw
L_e8b9: mov_load bx,ax
L_e8bb: shl bx,1
L_e8bd: push word [bx+0x2d82]
L_e8c1: mov ax,0xe684
L_e8c4: push ax
L_e8c5: mov al,[directory_current_record+104]
L_e8c8: cbw
L_e8c9: push ax
L_e8ca: cmp byte [directory_current_record+51],0x1
L_e8cf: sbb_load ax,ax
L_e8d1: and al,0xfe
L_e8d3: add ax,strict word 0x48
L_e8d6: push ax
L_e8d7: mov al,[directory_current_record+50]
L_e8da: cbw
L_e8db: add ax,strict word 0x30
L_e8de: push ax
L_e8df: mov al,[directory_current_record+49]
L_e8e2: cbw
L_e8e3: add ax,strict word 0x30
L_e8e6: push ax
L_e8e7: mov al,[directory_current_record+48]
L_e8ea: cbw
L_e8eb: mov_load bx,ax
L_e8ed: shl bx,1
L_e8ef: mov bx,[bx+0x6b32]
L_e8f3: mov al,[bx]
L_e8f5: cbw
L_e8f6: push ax
L_e8f7: mov bx,[directory_current_record+46]
L_e8fb: shl bx,1
L_e8fd: push word [bx+0x29de]
L_e901: mov ax,0xe669
L_e904: push ax
L_e905: mov ax,0xe650
L_e908: push ax
L_e909: push si
L_e90a: mov ax,0x726d
L_e90d: push ax
L_e90e: push di
L_e90f: call crt_fprintf
L_e912: add sp,0x24
L_e915: jmp short L_e96b
L_e917: mov ax,0xe684
L_e91a: push ax
L_e91b: mov al,[directory_current_record+104]
L_e91e: cbw
L_e91f: push ax
L_e920: cmp byte [directory_current_record+51],0x1
L_e925: sbb_load ax,ax
L_e927: and al,0xfe
L_e929: add ax,strict word 0x48
L_e92c: push ax
L_e92d: mov al,[directory_current_record+50]
L_e930: cbw
L_e931: add ax,strict word 0x30
L_e934: push ax
L_e935: mov al,[directory_current_record+49]
L_e938: cbw
L_e939: add ax,strict word 0x30
L_e93c: push ax
L_e93d: mov al,[directory_current_record+48]
L_e940: cbw
L_e941: mov_load bx,ax
L_e943: shl bx,1
L_e945: mov bx,[bx+0x6b32]
L_e949: mov al,[bx]
L_e94b: cbw
L_e94c: push ax
L_e94d: mov bx,[directory_current_record+46]
L_e951: shl bx,1
L_e953: push word [bx+0x29de]
L_e957: mov ax,0xe669
L_e95a: push ax
L_e95b: mov ax,0xe650
L_e95e: push ax
L_e95f: push si
L_e960: mov ax,0x72cb
L_e963: push ax
L_e964: push di
L_e965: call crt_fprintf
L_e968: add sp,0x18
L_e96b: inc si
L_e96c: cmp si,0xc9
L_e970: jnl short L_e975
L_e972: jmp near L_e843
L_e975: push di
L_e976: call directory_listing_page_end
L_e979: pop bx
L_e97a: push di
L_e97b: call crt_fclose
L_e97e: pop bx
L_e97f: push word [bp-0xc]
L_e982: push word [bp-0xe]
L_e985: mov ax,0x6fd4
L_e988: push ax
L_e989: call ui_window_restore
L_e98c: add sp,0x6
L_e98f: pop si
L_e990: pop di
L_e991: mov_load sp,bp
L_e993: pop bp
L_e994: ret

directory_listing_page_header:
        push bp
L_e996: mov_load bp,sp
L_e998: push word [bp+0x4]
L_e99b: mov ax,0x6c14
L_e99e: push ax
L_e99f: call crt_fputs
L_e9a2: pop bx
L_e9a3: pop bx
L_e9a4: push word [bp+0x4]
L_e9a7: mov ax,0x6c4e
L_e9aa: push ax
L_e9ab: call crt_fputs
L_e9ae: pop bx
L_e9af: pop bx
L_e9b0: push word [bp+0x4]
L_e9b3: mov ax,0x6cc2
L_e9b6: push ax
L_e9b7: call crt_fputs
L_e9ba: pop bx
L_e9bb: pop bx
L_e9bc: cmp word [bp+0x6],0x0
L_e9c0: jz short L_e9ca
L_e9c2: push word [bp+0x4]
L_e9c5: mov ax,0x6d0c
L_e9c8: jmp short L_e9d0
L_e9ca: push word [bp+0x4]
L_e9cd: mov ax,0x72fd
L_e9d0: push ax
L_e9d1: call crt_fputs
L_e9d4: pop bx
L_e9d5: pop bx
L_e9d6: mov_load sp,bp
L_e9d8: pop bp
L_e9d9: ret

directory_listing_page_end:
        push bp
L_e9db: mov_load bp,sp
L_e9dd: push word [bp+0x4]
L_e9e0: mov ax,0x6c8a
L_e9e3: push ax
L_e9e4: call crt_fputs
L_e9e7: pop bx
L_e9e8: pop bx
L_e9e9: mov_load sp,bp
L_e9eb: pop bp
L_e9ec: ret

directory_edit_note_file:
        push bp
L_e9ee: mov_load bp,sp
L_e9f0: sub sp,0x92
L_e9f4: push di
L_e9f5: push si
L_e9f6: push word [bp+0x4]
L_e9f9: call directory_cache_load_entry
L_e9fc: pop bx
L_e9fd: mov ax,0xe6b9
L_ea00: push ax
L_ea01: lea cx,[bp-0x48]
L_ea04: push cx
L_ea05: call crt_strcpy
L_ea08: pop bx
L_ea09: pop bx
L_ea0a: cmp byte [directory_current_record+105],0x0
L_ea0f: jnz short L_ea89
L_ea11: mov ax,0x6fd4
L_ea14: push ax
L_ea15: call ui_window_save
L_ea18: pop bx
L_ea19: mov_load di,ax
L_ea1b: mov [bp-0x4],dx
L_ea1e: mov ax,0xe03
L_ea21: push ax
L_ea22: push word [0x1f78]
L_ea26: mov ax,0x6e12
L_ea29: push ax
L_ea2a: call ui_write_string
L_ea2d: mov ax,0xe18
L_ea30: push ax
L_ea31: push word [0x1f7a]
L_ea35: lea ax,[bp-0x48]
L_ea38: push ax
L_ea39: sub_load ax,ax
L_ea3b: push ax
L_ea3c: mov ax,0x8
L_ea3f: push ax
L_ea40: mov ax,0x4aa7
L_ea43: push ax
L_ea44: call dial_edit_number
L_ea47: mov [bp-0x2],ax
L_ea4a: push word [bp-0x4]
L_ea4d: push di
L_ea4e: mov ax,0x6fd4
L_ea51: push ax
L_ea52: call ui_window_restore
L_ea55: add sp,0x6
L_ea58: cmp word [bp-0x2],0xffffffffffffffff
L_ea5c: jnz short L_ea61
L_ea5e: jmp near L_eaf7
L_ea61: lea ax,[bp-0x48]
L_ea64: push ax
L_ea65: call crt_strupr
L_ea68: pop bx
L_ea69: lea ax,[bp-0x48]
L_ea6c: push ax
L_ea6d: mov ax,0xe6b9
L_ea70: push ax
L_ea71: call crt_strcpy
L_ea74: pop bx
L_ea75: pop bx
L_ea76: push word [bp+0x4]
L_ea79: call directory_cache_store_entry
L_ea7c: pop bx
L_ea7d: mov ax,0x1
L_ea80: push ax
L_ea81: push word [bp+0x4]
L_ea84: call directory_write_entry
L_ea87: pop bx
L_ea88: pop bx
L_ea89: mov ax,0x7300
L_ea8c: push ax
L_ea8d: lea ax,[bp-0x48]
L_ea90: push ax
L_ea91: call crt_strcat
L_ea94: pop bx
L_ea95: pop bx
L_ea96: lea ax,[bp-0x48]
L_ea99: push ax
L_ea9a: call help_resolve
L_ea9d: pop bx
L_ea9e: push ax
L_ea9f: lea ax,[bp-0x48]
L_eaa2: push ax
L_eaa3: call crt_strcpy
L_eaa6: pop bx
L_eaa7: pop bx
L_eaa8: mov ax,0x1f22
L_eaab: push ax
L_eaac: lea ax,[bp-0x92]
L_eab0: push ax
L_eab1: call crt_strcpy
L_eab4: pop bx
L_eab5: pop bx
L_eab6: mov ax,0x7305
L_eab9: push ax
L_eaba: lea ax,[bp-0x92]
L_eabe: push ax
L_eabf: call crt_strcat
L_eac2: pop bx
L_eac3: pop bx
L_eac4: lea ax,[bp-0x48]
L_eac7: push ax
L_eac8: lea ax,[bp-0x92]
L_eacc: push ax
L_eacd: call crt_strcat
L_ead0: pop bx
L_ead1: pop bx
L_ead2: call display_snapshot
L_ead5: mov_load si,ax
L_ead7: mov [bp-0x4],dx
L_eada: mov ax,0x1
L_eadd: push ax
L_eade: sub_load cx,cx
L_eae0: push cx
L_eae1: push ax
L_eae2: sub_load ax,ax
L_eae4: push ax
L_eae5: lea ax,[bp-0x92]
L_eae9: push ax
L_eaea: call meta_keys_program_service
L_eaed: add sp,0xa
L_eaf0: push word [bp-0x4]
L_eaf3: push si
L_eaf4: call keymap_restore_screen
L_eaf7: pop si
L_eaf8: pop di
L_eaf9: mov_load sp,bp
L_eafb: pop bp
L_eafc: ret
; bytes REA does not decode as code
L_eafd: db 0x00,0x00,0x00
