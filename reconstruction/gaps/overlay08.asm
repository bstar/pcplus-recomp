; Recovered PCPlus 2.01 overlay 8: ranges no named module covers yet.
; Not original source: an exact, editable re-expression of original PCPlus 2.01
; bytes (SHA-256 6401ccfddaf3aa5fe923ddeb5a76423b9216880dff6be2891e38ffcce8716904). Each SECTION holds one range at its original address;
; the flat output is the ranges concatenated. Calls between sections use labels;
; ext_XXXX are unnamed services outside every range.
BITS 16
CPU 8086
%define program_shutdown 0x335c
%define sound_beep 0x376d
%define ui_wait_two_seconds 0x379e
%define ui_window_save 0x3fc7
%define ui_window_restore 0x4015
%define keyboard_read 0x64fe
%define ui_write_string 0x6bf0
%define cursor_shape_show 0x6dca
%define cursor_shape_hide 0x6e5a
%define screen_cursor_pack 0x6e66
%define erase_scroll_up 0x6edc
%define ui_printf 0x75e8
%define program_get_ds 0x76b0
%define dial_edit_number 0x7880
%define dos_alloc_far 0x78d2
%define aspect_serial_upper_byte 0x8252
%define crt_strcpy 0x8268
%define crt_sprintf 0x82b6
%define crt_fclose 0x8318
%define crt_strrchr 0x83c6
%define crt_fseek 0x853a
%define crt_memmove 0x85b4
%define crt_fwrite 0x86ac
%define crt_strcat 0x8bea
%define crt_strupr 0x9128
%define native_string_far_copy 0x9286
%define crt_strcmpi 0x93de
%define crt_rewind 0x98b0
%define file_picker_choose 0xd0d0
%define directory_load_file 0xe812
%define aspect_script_file 0x4b02 ; DS global
%define directory_file 0xe648 ; DS global
%define directory_records_segment 0xe64a ; DS global
%define directory_records_offset 0xe64c ; DS global
%define directory_local_segment 0xe64e ; DS global
%include "encodings.inc"
%include "lift.inc"

SECTION re3b0 start=0 vstart=0xe3b0

directory_sort_entries:
        push bp
L_e3b1: mov_load bp,sp
L_e3b3: sub sp,0x332
L_e3b7: push si
L_e3b8: mov ax,0x6fd4
L_e3bb: push ax
L_e3bc: call ui_window_save
L_e3bf: pop bx
L_e3c0: mov [bp-0x14],ax
L_e3c3: mov [bp-0x12],dx
L_e3c6: mov ax,0xe03
L_e3c9: push ax
L_e3ca: push word [0x1f78]
L_e3ce: mov ax,0x6e48
L_e3d1: push ax
L_e3d2: call ui_write_string
L_e3d5: mov ax,0xe
L_e3d8: push ax
L_e3d9: mov ax,0x4a
L_e3dc: push ax
L_e3dd: call screen_cursor_pack
L_e3e0: call cursor_shape_show
L_e3e3: call keyboard_read
L_e3e6: mov_load si,ax
L_e3e8: call cursor_shape_hide
L_e3eb: push si
L_e3ec: call aspect_serial_upper_byte
L_e3ef: pop bx
L_e3f0: mov_load si,ax
L_e3f2: cmp ax,strict word 0x54
L_e3f5: jz short L_e432
L_e3f7: ja short L_e409
L_e3f9: sub al,0x42
L_e3fb: jz short L_e41e
L_e3fd: sub al,0xa
L_e3ff: jz short L_e423
L_e401: sub al,0x2
L_e403: jz short L_e428
L_e405: sub al,0x2
L_e407: jz short L_e42d
L_e409: push word [bp-0x12]
L_e40c: push word [bp-0x14]
L_e40f: mov ax,0x6fd4
L_e412: push ax
L_e413: call ui_window_restore
L_e416: add sp,0x6
L_e419: sub_load ax,ax
L_e41b: jmp near L_e5e2
L_e41e: mov si,0xe6ad
L_e421: jmp short L_e435
L_e423: mov si,0xe6c7
L_e426: jmp short L_e435
L_e428: mov si,0xe5e7
L_e42b: jmp short L_e435
L_e42d: mov si,0xe62e
L_e430: jmp short L_e435
L_e432: mov si,0xe693
L_e435: mov ax,0x6e90
L_e438: push ax
L_e439: mov ax,0x669a
L_e43c: push ax
L_e43d: push word [0x1f78]
L_e441: mov ax,0xe03
L_e444: push ax
L_e445: call ui_printf
L_e448: add sp,0x8
L_e44b: mov word [bp-0xa],0x1
L_e450: mov word [bp-0x8],0x72
L_e455: mov [bp-0xc],si
L_e458: jmp near L_e552
L_e45b: mov ax,0x72
L_e45e: push ax
L_e45f: lea ax,[bp-0x86]
L_e463: push ax
L_e464: push word [directory_local_segment]
L_e468: mov ax,[directory_records_offset]
L_e46b: add ax,[bp-0x8]
L_e46e: push ax
L_e46f: push word [directory_records_segment]
L_e473: call native_string_far_copy
L_e476: add sp,0xa
L_e479: mov ax,[bp-0xa]
L_e47c: mov [bp-0x6],ax
L_e47f: inc ax
L_e480: mov [bp-0x4],ax
L_e483: mov ax,[bp-0x8]
L_e486: add ax,strict word 0x72
L_e489: mov [bp-0x2],ax
L_e48c: jmp short L_e4e1
L_e48e: mov ax,0x72
L_e491: push ax
L_e492: lea ax,[bp-0xf8]
L_e496: push ax
L_e497: push word [directory_local_segment]
L_e49b: mov cx,[directory_records_offset]
L_e49f: add cx,[bp-0x2]
L_e4a2: push cx
L_e4a3: push word [directory_records_segment]
L_e4a7: call native_string_far_copy
L_e4aa: add sp,0xa
L_e4ad: lea ax,[bp-0xf8]
L_e4b1: push ax
L_e4b2: lea ax,[bp-0x86]
L_e4b6: push ax
L_e4b7: call word near [bp-0xc]
L_e4ba: pop bx
L_e4bb: pop bx
L_e4bc: or_load ax,ax
L_e4be: jng short L_e4da
L_e4c0: mov ax,0x72
L_e4c3: push ax
L_e4c4: lea ax,[bp-0xf8]
L_e4c8: push ax
L_e4c9: lea ax,[bp-0x86]
L_e4cd: push ax
L_e4ce: call crt_memmove
L_e4d1: add sp,0x6
L_e4d4: mov ax,[bp-0x4]
L_e4d7: mov [bp-0x6],ax
L_e4da: add word [bp-0x2],0x72
L_e4de: inc word [bp-0x4]
L_e4e1: cmp word [bp-0x2],0x5982
L_e4e6: jl short L_e48e
L_e4e8: mov ax,0x72
L_e4eb: push ax
L_e4ec: lea cx,[bp-0xf8]
L_e4f0: push cx
L_e4f1: push word [directory_local_segment]
L_e4f5: mov dx,[directory_records_offset]
L_e4f9: mov bx,[bp-0x8]
L_e4fc: add_load dx,bx
L_e4fe: push dx
L_e4ff: push word [directory_records_segment]
L_e503: call native_string_far_copy
L_e506: add sp,0xa
L_e509: mov ax,0x72
L_e50c: push ax
L_e50d: mov cx,[directory_records_offset]
L_e511: add cx,[bp-0x8]
L_e514: push cx
L_e515: push word [directory_records_segment]
L_e519: imul word [bp-0x6]
L_e51c: mov_load cx,ax
L_e51e: add ax,[directory_records_offset]
L_e522: push ax
L_e523: push word [directory_records_segment]
L_e527: mov_load si,cx
L_e529: call native_string_far_copy
L_e52c: add sp,0xa
L_e52f: mov ax,0x72
L_e532: push ax
L_e533: add si,[directory_records_offset]
L_e537: push si
L_e538: push word [directory_records_segment]
L_e53c: lea ax,[bp-0xf8]
L_e540: push ax
L_e541: push word [directory_local_segment]
L_e545: call native_string_far_copy
L_e548: add sp,0xa
L_e54b: add word [bp-0x8],0x72
L_e54f: inc word [bp-0xa]
L_e552: cmp word [bp-0x8],0x5982
L_e557: jnl short L_e55c
L_e559: jmp near L_e45b
L_e55c: mov ax,0x6e9c
L_e55f: push ax
L_e560: mov ax,0x669a
L_e563: push ax
L_e564: push word [0x1f78]
L_e568: mov ax,0xe03
L_e56b: push ax
L_e56c: call ui_printf
L_e56f: add sp,0x8
L_e572: push word [directory_file]
L_e576: call crt_rewind
L_e579: pop bx
L_e57a: sub_load ax,ax
L_e57c: push ax
L_e57d: mov ax,0xfa
L_e580: cwd
L_e581: push dx
L_e582: push ax
L_e583: push word [directory_file]
L_e587: call crt_fseek
L_e58a: add sp,0x8
L_e58d: mov si,0x72
L_e590: mov ax,0x23a
L_e593: push ax
L_e594: lea ax,[bp-0x332]
L_e598: push ax
L_e599: push word [directory_local_segment]
L_e59d: mov cx,[directory_records_offset]
L_e5a1: add_load cx,si
L_e5a3: push cx
L_e5a4: push word [directory_records_segment]
L_e5a8: call native_string_far_copy
L_e5ab: add sp,0xa
L_e5ae: push word [directory_file]
L_e5b2: mov ax,0x5
L_e5b5: push ax
L_e5b6: mov ax,0x72
L_e5b9: push ax
L_e5ba: lea ax,[bp-0x332]
L_e5be: push ax
L_e5bf: call crt_fwrite
L_e5c2: add sp,0x8
L_e5c5: add si,0x23a
L_e5c9: cmp si,0x5982
L_e5cd: jl short L_e590
L_e5cf: push word [bp-0x12]
L_e5d2: push word [bp-0x14]
L_e5d5: mov ax,0x6fd4
L_e5d8: push ax
L_e5d9: call ui_window_restore
L_e5dc: add sp,0x6
L_e5df: mov ax,0x1
L_e5e2: pop si
L_e5e3: mov_load sp,bp
L_e5e5: pop bp
L_e5e6: ret

directory_compare_name:
        push bp
L_e5e8: mov_load bp,sp
L_e5ea: sub sp,0x2
L_e5ed: mov bx,[bp+0x4]
L_e5f0: cmp byte [bx],0x0
L_e5f3: jnz short L_e5f8
L_e5f5: mov byte [bx],0x7f
L_e5f8: mov bx,[bp+0x6]
L_e5fb: cmp byte [bx],0x0
L_e5fe: jnz short L_e603
L_e600: mov byte [bx],0x7f
L_e603: push word [bp+0x6]
L_e606: push word [bp+0x4]
L_e609: call crt_strcmpi
L_e60c: pop bx
L_e60d: pop bx
L_e60e: mov [bp-0x2],ax
L_e611: mov bx,[bp+0x4]
L_e614: cmp byte [bx],0x7f
L_e617: jnz short L_e61c
L_e619: mov byte [bx],0x0
L_e61c: mov bx,[bp+0x6]
L_e61f: cmp byte [bx],0x7f
L_e622: jnz short L_e627
L_e624: mov byte [bx],0x0
L_e627: mov ax,[bp-0x2]
L_e62a: mov_load sp,bp
L_e62c: pop bp
L_e62d: ret

directory_compare_number:
        push bp
L_e62f: mov_load bp,sp
L_e631: sub sp,0x2c
L_e634: push si
L_e635: mov si,[bp+0x4]
L_e638: cmp byte [si+0x19],0x0
L_e63c: jnz short L_e648
L_e63e: mov byte [bp-0x16],0x7f
L_e642: mov byte [bp-0x15],0x0
L_e646: jmp short L_e65a
L_e648: lea ax,[si+0x19]
L_e64b: push ax
L_e64c: mov ax,0x7308
L_e64f: push ax
L_e650: lea ax,[bp-0x16]
L_e653: push ax
L_e654: call crt_sprintf
L_e657: add sp,0x6
L_e65a: mov bx,[bp+0x6]
L_e65d: cmp byte [bx+0x19],0x0
L_e661: jnz short L_e66d
L_e663: mov byte [bp-0x2c],0x7f
L_e667: mov byte [bp-0x2b],0x0
L_e66b: jmp short L_e681
L_e66d: mov_load ax,bx
L_e66f: add ax,strict word 0x19
L_e672: push ax
L_e673: mov ax,0x7310
L_e676: push ax
L_e677: lea ax,[bp-0x2c]
L_e67a: push ax
L_e67b: call crt_sprintf
L_e67e: add sp,0x6
L_e681: lea ax,[bp-0x2c]
L_e684: push ax
L_e685: lea ax,[bp-0x16]
L_e688: push ax
L_e689: call crt_strcmpi
L_e68c: pop bx
L_e68d: pop bx
L_e68e: pop si
L_e68f: mov_load sp,bp
L_e691: pop bp
L_e692: ret

directory_compare_call_count:
        push bp
L_e694: mov_load bp,sp
L_e696: mov bx,[bp+0x4]
L_e699: mov ax,[bx+0x46]
L_e69c: mov bx,[bp+0x6]
L_e69f: cmp [bx+0x46],ax
L_e6a2: jng short L_e6a9
L_e6a4: mov ax,0x1
L_e6a7: pop bp
L_e6a8: ret
L_e6a9: sub_load ax,ax
L_e6ab: pop bp
L_e6ac: ret

directory_compare_baud:
        push bp
L_e6ae: mov_load bp,sp
L_e6b0: mov bx,[bp+0x6]
L_e6b3: mov ax,[bx+0x2e]
L_e6b6: mov bx,[bp+0x4]
L_e6b9: cmp [bx+0x2e],ax
L_e6bc: jnl short L_e6c3
L_e6be: mov ax,0x1
L_e6c1: pop bp
L_e6c2: ret
L_e6c3: sub_load ax,ax
L_e6c5: pop bp
L_e6c6: ret

directory_compare_last_call:
        push bp
L_e6c8: mov_load bp,sp
L_e6ca: sub sp,0x10
L_e6cd: mov bx,[bp+0x4]
L_e6d0: mov al,[bx+0x43]
L_e6d3: mov [bp-0x8],al
L_e6d6: mov al,[bx+0x44]
L_e6d9: mov [bp-0x7],al
L_e6dc: mov al,[bx+0x3d]
L_e6df: mov [bp-0x6],al
L_e6e2: mov al,[bx+0x3e]
L_e6e5: mov [bp-0x5],al
L_e6e8: mov al,[bx+0x40]
L_e6eb: mov [bp-0x4],al
L_e6ee: mov al,[bx+0x41]
L_e6f1: mov [bp-0x3],al
L_e6f4: mov byte [bp-0x2],0x0
L_e6f8: mov bx,[bp+0x6]
L_e6fb: mov al,[bx+0x43]
L_e6fe: mov [bp-0x10],al
L_e701: mov al,[bx+0x44]
L_e704: mov [bp-0xf],al
L_e707: mov al,[bx+0x3d]
L_e70a: mov [bp-0xe],al
L_e70d: mov al,[bx+0x3e]
L_e710: mov [bp-0xd],al
L_e713: mov al,[bx+0x40]
L_e716: mov [bp-0xc],al
L_e719: mov al,[bx+0x41]
L_e71c: mov [bp-0xb],al
L_e71f: mov byte [bp-0xa],0x0
L_e723: lea ax,[bp-0x10]
L_e726: push ax
L_e727: lea ax,[bp-0x8]
L_e72a: push ax
L_e72b: call crt_strcmpi
L_e72e: pop bx
L_e72f: pop bx
L_e730: or_load ax,ax
L_e732: jnl short L_e739
L_e734: mov ax,0x1
L_e737: jmp short L_e73b
L_e739: sub_load ax,ax
L_e73b: mov_load sp,bp
L_e73d: pop bp
L_e73e: ret

directory_open_file:
        push bp
L_e740: mov_load bp,sp
L_e742: push word [bp+0x4]
L_e745: call crt_strupr
L_e748: pop bx
L_e749: mov ax,0x2e
L_e74c: push ax
L_e74d: push word [bp+0x4]
L_e750: call crt_strrchr
L_e753: pop bx
L_e754: pop bx
L_e755: or_load ax,ax
L_e757: jnz short L_e765
L_e759: mov ax,0x7318
L_e75c: push ax
L_e75d: push word [bp+0x4]
L_e760: call crt_strcat
L_e763: pop bx
L_e764: pop bx
L_e765: cmp word [directory_file],0x0
L_e76a: jz short L_e774
L_e76c: push word [directory_file]
L_e770: call crt_fclose
L_e773: pop bx
L_e774: mov ax,0x1
L_e777: push ax
L_e778: push word [bp+0x4]
L_e77b: call directory_load_file
L_e77e: pop bx
L_e77f: pop bx
L_e780: or_load ax,ax
L_e782: jz short L_e795
L_e784: push word [bp+0x4]
L_e787: mov ax,0x66d2
L_e78a: push ax
L_e78b: call crt_strcpy
L_e78e: pop bx
L_e78f: pop bx
L_e790: mov ax,0x1
L_e793: jmp short L_e7c5
L_e795: cmp word [aspect_script_file],0x0
L_e79a: jnz short L_e7c3
L_e79c: sub_load ax,ax
L_e79e: push ax
L_e79f: mov ax,0xe03
L_e7a2: push ax
L_e7a3: mov cx,0xe4d
L_e7a6: push cx
L_e7a7: push word [0x1f78]
L_e7ab: call erase_scroll_up
L_e7ae: call sound_beep
L_e7b1: mov ax,0xe03
L_e7b4: push ax
L_e7b5: push word [0x1f78]
L_e7b9: mov ax,0x6ea6
L_e7bc: push ax
L_e7bd: call ui_write_string
L_e7c0: call ui_wait_two_seconds
L_e7c3: sub_load ax,ax
L_e7c5: mov_load sp,bp
L_e7c7: pop bp
L_e7c8: ret

directory_allocate_and_load:
        push bp
L_e7ca: mov_load bp,sp
L_e7cc: sub sp,0x4
L_e7cf: mov ax,0x5982
L_e7d2: push ax
L_e7d3: call dos_alloc_far
L_e7d6: mov [bp-0x4],ax
L_e7d9: mov [bp-0x2],dx
L_e7dc: mov_load ax,dx
L_e7de: mov [directory_records_segment],ax
L_e7e1: mov ax,[bp-0x4]
L_e7e4: mov [directory_records_offset],ax
L_e7e7: call program_get_ds
L_e7ea: mov [directory_local_segment],ax
L_e7ed: mov ax,[bp-0x2]
L_e7f0: or ax,[bp-0x4]
L_e7f3: jnz short L_e802
L_e7f5: mov ax,0x6ed0
L_e7f8: push ax
L_e7f9: mov ax,0x1
L_e7fc: push ax
L_e7fd: call program_shutdown
L_e800: pop bx
L_e801: pop bx
L_e802: sub_load ax,ax
L_e804: push ax
L_e805: mov ax,0x66d2
L_e808: push ax
L_e809: call directory_load_file
L_e80c: pop bx
L_e80d: pop bx
L_e80e: mov_load sp,bp
L_e810: pop bp
L_e811: ret

SECTION re92a start=1122 vstart=0xe92a

directory_prompt_alternate_file:
        push bp
L_e92b: mov_load bp,sp
L_e92d: sub sp,0x4
L_e930: push di
L_e931: push si
L_e932: mov ax,0x6fd4
L_e935: push ax
L_e936: call ui_window_save
L_e939: pop bx
L_e93a: mov_load di,ax
L_e93c: mov [bp-0x2],dx
L_e93f: mov ax,0xe03
L_e942: push ax
L_e943: push word [0x1f78]
L_e947: mov ax,0x6efe
L_e94a: push ax
L_e94b: call ui_write_string
L_e94e: mov ax,0xe16
L_e951: push ax
L_e952: push word [0x1f7a]
L_e956: mov ax,0xce6a
L_e959: push ax
L_e95a: sub_load ax,ax
L_e95c: push ax
L_e95d: mov ax,0x8
L_e960: push ax
L_e961: mov ax,0x4aa7
L_e964: push ax
L_e965: call dial_edit_number
L_e968: mov_load si,ax
L_e96a: or_load si,si
L_e96c: jnz short L_e977
L_e96e: mov ax,0x7325
L_e971: push ax
L_e972: call file_picker_choose
L_e975: mov_load si,ax
L_e977: or_load si,si
L_e979: jng short L_e985
L_e97b: mov ax,0xce6a
L_e97e: push ax
L_e97f: call directory_open_file
L_e982: pop bx
L_e983: mov_load si,ax
L_e985: push word [bp-0x2]
L_e988: push di
L_e989: mov ax,0x6fd4
L_e98c: push ax
L_e98d: call ui_window_restore
L_e990: add sp,0x6
L_e993: or_load si,si
L_e995: jz short L_e99c
L_e997: mov ax,0x1
L_e99a: jmp short L_e99e
L_e99c: sub_load ax,ax
L_e99e: pop si
L_e99f: pop di
L_e9a0: mov_load sp,bp
L_e9a2: pop bp
L_e9a3: ret
; bytes REA does not decode as code
L_e9a4: db 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
