; Recovered PCPlus 2.01 overlay 6: dialing directory record editor (docs/DIRECTORY.md, e3b0..f023).
; Not original source: an exact, editable re-expression of original PCPlus 2.01
; bytes (SHA-256 6401ccfddaf3aa5fe923ddeb5a76423b9216880dff6be2891e38ffcce8716904).
; Region: overlay 6, CS-relative [0xe3b0, 0xf390), file offset 70656, 4064 bytes.
; Names are analyst annotations (reconstruction/symbols.json for resident services);
; ext_XXXX are unnamed services outside this range.
BITS 16
CPU 8086
ORG 0xe3b0
%define sound_beep 0x376d
%define ui_window_save 0x3fc7
%define ui_window_restore 0x4015
%define meta_editor_inverse 0x4a04
%define ui_write_string 0x6bf0
%define aspect_abort_yesno 0x6dde
%define cursor_shape_hide 0x6e5a
%define screen_cursor_pack 0x6e66
%define ui_printf 0x75e8
%define ui_draw_label_table 0x780e
%define dial_read_key 0x7878
%define dial_edit_number 0x7880
%define aspect_serial_upper_byte 0x8252
%define crt_strcpy 0x8268
%define crt_memmove 0x85b4
%define crt_itoa 0x8e6c
%define crt_strupr 0x9128
%define crt_atoi 0x984e
%define directory_write_entry 0xdd28
%define directory_cache_store_entry 0xdd94
%define directory_cache_load_entry 0xddb6
%define mouse_scale_x 0x2068 ; DS global
%include "encodings.inc"
%include "lift.inc"


directory_edit_record:
        push bp
L_e3b1: mov_load bp,sp
L_e3b3: sub sp,0x8c
L_e3b7: push di
L_e3b8: push si
L_e3b9: mov ax,[0x5df4]
L_e3bc: mov [bp-0x7c],ax
L_e3bf: mov ax,[0x5df8]
L_e3c2: mov [bp-0x4],ax
L_e3c5: mov ax,[0x5e00]
L_e3c8: mov [bp-0x88],ax
L_e3cc: mov ax,[0x5e04]
L_e3cf: mov [bp-0x86],ax
L_e3d3: mov ax,0xf00
L_e3d6: mov [0x5e00],ax
L_e3d9: mov [0x5df4],ax
L_e3dc: mov ax,0x9
L_e3df: mov [0x5e04],ax
L_e3e2: mov [0x5df8],ax
L_e3e5: push word [0x1f78]
L_e3e9: call meta_editor_inverse
L_e3ec: pop bx
L_e3ed: mov [bp-0x8a],ax
L_e3f1: push word [bp+0x4]
L_e3f4: call directory_cache_load_entry
L_e3f7: pop bx
L_e3f8: mov ax,0x72
L_e3fb: push ax
L_e3fc: mov ax,0xe650
L_e3ff: push ax
L_e400: lea ax,[bp-0x76]
L_e403: push ax
L_e404: call crt_memmove
L_e407: add sp,0x6
L_e40a: mov ax,0x7138
L_e40d: push ax
L_e40e: call ui_window_save
L_e411: pop bx
L_e412: mov [bp-0x7a],ax
L_e415: mov [bp-0x78],dx
L_e418: push word [bp+0x4]
L_e41b: mov ax,0x6ab8
L_e41e: push ax
L_e41f: push word [0x1f7a]
L_e423: mov ax,0x509
L_e426: push ax
L_e427: call ui_printf
L_e42a: add sp,0x8
L_e42d: mov ax,0x6b78
L_e430: push ax
L_e431: call ui_draw_label_table
L_e434: lea ax,[bp-0x76]
L_e437: push ax
L_e438: mov ax,0x667c
L_e43b: push ax
L_e43c: push word [bp-0x8a]
L_e440: mov ax,0x616
L_e443: push ax
L_e444: call ui_printf
L_e447: add sp,0x8
L_e44a: lea ax,[bp-0x5d]
L_e44d: push ax
L_e44e: mov ax,0x6672
L_e451: push ax
L_e452: push word [0x1f78]
L_e456: mov ax,0x716
L_e459: push ax
L_e45a: call ui_printf
L_e45d: add sp,0x8
L_e460: mov bx,[bp-0x48]
L_e463: shl bx,1
L_e465: push word [bx+0x29de]
L_e469: mov ax,0x663c
L_e46c: push ax
L_e46d: push word [0x1f78]
L_e471: mov cx,0x816
L_e474: push cx
L_e475: call ui_printf
L_e478: add sp,0x8
L_e47b: mov al,[bp-0x46]
L_e47e: cbw
L_e47f: mov_load bx,ax
L_e481: shl bx,1
L_e483: push word [bx+0x6b32]
L_e487: mov ax,0x6634
L_e48a: push ax
L_e48b: push word [0x1f78]
L_e48f: mov ax,0x916
L_e492: push ax
L_e493: call ui_printf
L_e496: add sp,0x8
L_e499: mov al,[bp-0x45]
L_e49c: cbw
L_e49d: push ax
L_e49e: mov ax,0x6622
L_e4a1: push ax
L_e4a2: push word [0x1f78]
L_e4a6: mov cx,0xa16
L_e4a9: push cx
L_e4aa: call ui_printf
L_e4ad: add sp,0x8
L_e4b0: mov al,[bp-0x44]
L_e4b3: cbw
L_e4b4: push ax
L_e4b5: mov ax,0x6622
L_e4b8: push ax
L_e4b9: push word [0x1f78]
L_e4bd: mov ax,0xb16
L_e4c0: push ax
L_e4c1: call ui_printf
L_e4c4: add sp,0x8
L_e4c7: mov al,[bp-0x43]
L_e4ca: cbw
L_e4cb: mov_load bx,ax
L_e4cd: shl bx,1
L_e4cf: push word [bx+0x6b3e]
L_e4d3: mov ax,0x662c
L_e4d6: push ax
L_e4d7: push word [0x1f78]
L_e4db: mov ax,0xc16
L_e4de: push ax
L_e4df: call ui_printf
L_e4e2: add sp,0x8
L_e4e5: mov al,[bp-0xe]
L_e4e8: cbw
L_e4e9: mov_load bx,ax
L_e4eb: shl bx,1
L_e4ed: push word [bx+0x6b42]
L_e4f1: mov ax,0x6644
L_e4f4: push ax
L_e4f5: push word [0x1f78]
L_e4f9: mov ax,0xd16
L_e4fc: push ax
L_e4fd: call ui_printf
L_e500: add sp,0x8
L_e503: lea ax,[bp-0x42]
L_e506: push ax
L_e507: mov ax,0x664c
L_e50a: push ax
L_e50b: push word [0x1f78]
L_e50f: mov cx,0xe16
L_e512: push cx
L_e513: call ui_printf
L_e516: add sp,0x8
L_e519: mov al,[bp-0x2e]
L_e51c: cbw
L_e51d: mov_load bx,ax
L_e51f: shl bx,1
L_e521: push word [bx+0x2d82]
L_e525: mov ax,0x6668
L_e528: push ax
L_e529: push word [0x1f78]
L_e52d: mov ax,0xf16
L_e530: push ax
L_e531: call ui_printf
L_e534: add sp,0x8
L_e537: mov al,[bp-0x2d]
L_e53a: cbw
L_e53b: mov_load bx,ax
L_e53d: shl bx,1
L_e53f: push word [bx+0x299c]
L_e543: mov ax,0x664c
L_e546: push ax
L_e547: push word [0x1f78]
L_e54b: mov cx,0x1016
L_e54e: push cx
L_e54f: call ui_printf
L_e552: add sp,0x8
L_e555: mov al,[bp-0x2c]
L_e558: cbw
L_e559: mov_load bx,ax
L_e55b: shl bx,1
L_e55d: push word [bx+0x6794]
L_e561: mov ax,0x663c
L_e564: push ax
L_e565: push word [0x1f78]
L_e569: mov ax,0x1116
L_e56c: push ax
L_e56d: call ui_printf
L_e570: add sp,0x8
L_e573: lea ax,[bp-0x2b]
L_e576: push ax
L_e577: mov ax,0x6654
L_e57a: push ax
L_e57b: push word [0x1f78]
L_e57f: mov ax,0x1216
L_e582: push ax
L_e583: call ui_printf
L_e586: add sp,0x8
L_e589: lea ax,[bp-0x20]
L_e58c: push ax
L_e58d: mov ax,0x664c
L_e590: push ax
L_e591: push word [0x1f78]
L_e595: mov cx,0x1316
L_e598: push cx
L_e599: call ui_printf
L_e59c: add sp,0x8
L_e59f: lea ax,[bp-0x17]
L_e5a2: push ax
L_e5a3: mov ax,0x664c
L_e5a6: push ax
L_e5a7: push word [0x1f78]
L_e5ab: mov cx,0x1416
L_e5ae: push cx
L_e5af: call ui_printf
L_e5b2: add sp,0x8
L_e5b5: lea ax,[bp-0xd]
L_e5b8: push ax
L_e5b9: mov ax,0x664c
L_e5bc: push ax
L_e5bd: push word [0x1f78]
L_e5c1: mov ax,0x1516
L_e5c4: push ax
L_e5c5: call ui_printf
L_e5c8: add sp,0x8
L_e5cb: mov ax,0x616
L_e5ce: push ax
L_e5cf: push word [bp-0x8a]
L_e5d3: lea cx,[bp-0x76]
L_e5d6: push cx
L_e5d7: push cx
L_e5d8: mov dx,0x18
L_e5db: push dx
L_e5dc: mov dx,0xdde1
L_e5df: push dx
L_e5e0: call dial_edit_number
L_e5e3: mov_load si,ax
L_e5e5: lea ax,[bp-0x76]
L_e5e8: push ax
L_e5e9: mov ax,0x667c
L_e5ec: push ax
L_e5ed: push word [0x1f78]
L_e5f1: mov ax,0x616
L_e5f4: push ax
L_e5f5: call ui_printf
L_e5f8: add sp,0x8
L_e5fb: cmp si,0xffffffffffffffff
L_e5fe: jnz short L_e603
L_e600: jmp near L_eff4
L_e603: cmp si,0xf00
L_e607: jnz short L_e60c
L_e609: jmp near L_eeb8
L_e60c: cmp si,0x7600
L_e610: jz short L_e618
L_e612: cmp si,0x4400
L_e616: jnz short L_e61b
L_e618: jmp near L_ef01
L_e61b: mov ax,0x716
L_e61e: push ax
L_e61f: push word [bp-0x8a]
L_e623: lea cx,[bp-0x5d]
L_e626: push cx
L_e627: push cx
L_e628: mov dx,0x14
L_e62b: push dx
L_e62c: mov dx,0xdde1
L_e62f: push dx
L_e630: call dial_edit_number
L_e633: mov_load si,ax
L_e635: lea ax,[bp-0x5d]
L_e638: push ax
L_e639: mov ax,0x6672
L_e63c: push ax
L_e63d: push word [0x1f78]
L_e641: mov ax,0x716
L_e644: push ax
L_e645: call ui_printf
L_e648: add sp,0x8
L_e64b: cmp si,0xffffffffffffffff
L_e64e: jnz short L_e653
L_e650: jmp near L_eff4
L_e653: cmp si,0xf00
L_e657: jnz short L_e65c
L_e659: jmp near L_e5cb
L_e65c: cmp si,0x7600
L_e660: jz short L_e668
L_e662: cmp si,0x4400
L_e666: jnz short L_e66b
L_e668: jmp near L_ef01
L_e66b: mov bx,[bp-0x48]
L_e66e: shl bx,1
L_e670: push word [bx+0x29de]
L_e674: mov ax,0x663c
L_e677: push ax
L_e678: push word [bp-0x8a]
L_e67c: mov cx,0x816
L_e67f: push cx
L_e680: call ui_printf
L_e683: add sp,0x8
L_e686: lea ax,[bp-0x48]
L_e689: mov [0x7196],ax
L_e68c: sub sp,0xc
L_e68f: push si
L_e690: mov si,0x7196
L_e693: mov_load di,sp
L_e695: inc di
L_e696: inc di
L_e697: push ss
L_e698: pop es
L_e699: mov cx,0x6
L_e69c: rep movsw
L_e69e: pop si
L_e69f: call directory_pick_list_option
L_e6a2: add sp,0xc
L_e6a5: mov_load si,ax
L_e6a7: mov bx,[bp-0x48]
L_e6aa: shl bx,1
L_e6ac: push word [bx+0x29de]
L_e6b0: mov ax,0x663c
L_e6b3: push ax
L_e6b4: push word [0x1f78]
L_e6b8: mov ax,0x816
L_e6bb: push ax
L_e6bc: call ui_printf
L_e6bf: add sp,0x8
L_e6c2: cmp si,0xffffffffffffffff
L_e6c5: jnz short L_e6ca
L_e6c7: jmp near L_eff4
L_e6ca: cmp si,0xf00
L_e6ce: jnz short L_e6d3
L_e6d0: jmp near L_e61b
L_e6d3: cmp si,0x7600
L_e6d7: jz short L_e6df
L_e6d9: cmp si,0x4400
L_e6dd: jnz short L_e6e2
L_e6df: jmp near L_ef01
L_e6e2: mov al,[bp-0x46]
L_e6e5: cbw
L_e6e6: mov_load bx,ax
L_e6e8: shl bx,1
L_e6ea: push word [bx+0x6b32]
L_e6ee: mov ax,0x6634
L_e6f1: push ax
L_e6f2: push word [bp-0x8a]
L_e6f6: mov cx,0x916
L_e6f9: push cx
L_e6fa: call ui_printf
L_e6fd: add sp,0x8
L_e700: mov al,[bp-0x46]
L_e703: cbw
L_e704: lea bx,[bp-0x84]
L_e708: mov [0x71a2],bx
L_e70c: mov [bx],ax
L_e70e: sub sp,0xc
L_e711: push si
L_e712: mov si,0x71a2
L_e715: mov_load di,sp
L_e717: inc di
L_e718: inc di
L_e719: push ss
L_e71a: pop es
L_e71b: mov cx,0x6
L_e71e: rep movsw
L_e720: pop si
L_e721: call directory_pick_list_option
L_e724: add sp,0xc
L_e727: mov_load si,ax
L_e729: mov al,[bp-0x84]
L_e72d: mov [bp-0x46],al
L_e730: cbw
L_e731: mov_load bx,ax
L_e733: shl bx,1
L_e735: push word [bx+0x6b32]
L_e739: mov ax,0x6634
L_e73c: push ax
L_e73d: push word [0x1f78]
L_e741: mov ax,0x916
L_e744: push ax
L_e745: call ui_printf
L_e748: add sp,0x8
L_e74b: cmp si,0xffffffffffffffff
L_e74e: jnz short L_e753
L_e750: jmp near L_eff4
L_e753: cmp si,0xf00
L_e757: jnz short L_e75c
L_e759: jmp near L_e66b
L_e75c: cmp si,0x7600
L_e760: jz short L_e768
L_e762: cmp si,0x4400
L_e766: jnz short L_e76b
L_e768: jmp near L_ef01
L_e76b: cmp byte [bp-0x46],0x0
L_e76f: jnz short L_e777
L_e771: mov byte [bp-0x45],0x8
L_e775: jmp short L_e77b
L_e777: mov byte [bp-0x45],0x7
L_e77b: mov al,[bp-0x45]
L_e77e: cbw
L_e77f: mov [bp-0x84],ax
L_e783: mov word [0x7a50],0x2710
L_e789: lea ax,[bp-0x84]
L_e78d: push ax
L_e78e: mov cx,0x8
L_e791: push cx
L_e792: mov cx,0x7
L_e795: push cx
L_e796: mov cx,0x1
L_e799: push cx
L_e79a: push word [bp-0x8a]
L_e79e: mov cx,0xa16
L_e7a1: push cx
L_e7a2: call directory_edit_numeric_field
L_e7a5: add sp,0xc
L_e7a8: mov_load si,ax
L_e7aa: mov ax,[mouse_scale_x]
L_e7ad: mov [0x7a50],ax
L_e7b0: or_load si,si
L_e7b2: jz short L_e7bb
L_e7b4: mov al,[bp-0x84]
L_e7b8: mov [bp-0x45],al
L_e7bb: mov al,[bp-0x45]
L_e7be: cbw
L_e7bf: push ax
L_e7c0: mov ax,0x6622
L_e7c3: push ax
L_e7c4: push word [0x1f78]
L_e7c8: mov ax,0xa16
L_e7cb: push ax
L_e7cc: call ui_printf
L_e7cf: add sp,0x8
L_e7d2: cmp si,0xffffffffffffffff
L_e7d5: jnz short L_e7da
L_e7d7: jmp near L_eff4
L_e7da: cmp si,0xf00
L_e7de: jnz short L_e7e3
L_e7e0: jmp near L_e6e2
L_e7e3: cmp si,0x7600
L_e7e7: jz short L_e7ef
L_e7e9: cmp si,0x4400
L_e7ed: jnz short L_e7f2
L_e7ef: jmp near L_ef01
L_e7f2: mov al,[bp-0x44]
L_e7f5: cbw
L_e7f6: mov [bp-0x84],ax
L_e7fa: mov word [0x7a50],0x2710
L_e800: lea ax,[bp-0x84]
L_e804: push ax
L_e805: mov cx,0x2
L_e808: push cx
L_e809: mov cx,0x1
L_e80c: push cx
L_e80d: push cx
L_e80e: push word [bp-0x8a]
L_e812: mov cx,0xb16
L_e815: push cx
L_e816: call directory_edit_numeric_field
L_e819: add sp,0xc
L_e81c: mov_load si,ax
L_e81e: mov ax,[mouse_scale_x]
L_e821: mov [0x7a50],ax
L_e824: or_load si,si
L_e826: jz short L_e82f
L_e828: mov al,[bp-0x84]
L_e82c: mov [bp-0x44],al
L_e82f: mov al,[bp-0x44]
L_e832: cbw
L_e833: push ax
L_e834: mov ax,0x6622
L_e837: push ax
L_e838: push word [0x1f78]
L_e83c: mov ax,0xb16
L_e83f: push ax
L_e840: call ui_printf
L_e843: add sp,0x8
L_e846: cmp si,0xffffffffffffffff
L_e849: jnz short L_e84e
L_e84b: jmp near L_eff4
L_e84e: cmp si,0xf00
L_e852: jnz short L_e857
L_e854: jmp near L_e76b
L_e857: cmp si,0x7600
L_e85b: jz short L_e863
L_e85d: cmp si,0x4400
L_e861: jnz short L_e866
L_e863: jmp near L_ef01
L_e866: mov al,[bp-0x43]
L_e869: cbw
L_e86a: mov_load bx,ax
L_e86c: shl bx,1
L_e86e: push word [bx+0x6b3e]
L_e872: mov ax,0x662c
L_e875: push ax
L_e876: push word [bp-0x8a]
L_e87a: mov cx,0xc16
L_e87d: push cx
L_e87e: call ui_printf
L_e881: add sp,0x8
L_e884: mov al,[bp-0x43]
L_e887: cbw
L_e888: lea bx,[bp-0x84]
L_e88c: mov [0x71ae],bx
L_e890: mov [bx],ax
L_e892: sub sp,0xc
L_e895: push si
L_e896: mov si,0x71ae
L_e899: mov_load di,sp
L_e89b: inc di
L_e89c: inc di
L_e89d: push ss
L_e89e: pop es
L_e89f: mov cx,0x6
L_e8a2: rep movsw
L_e8a4: pop si
L_e8a5: call directory_pick_list_option
L_e8a8: add sp,0xc
L_e8ab: mov_load si,ax
L_e8ad: mov al,[bp-0x84]
L_e8b1: mov [bp-0x43],al
L_e8b4: cbw
L_e8b5: mov_load bx,ax
L_e8b7: shl bx,1
L_e8b9: push word [bx+0x6b3e]
L_e8bd: mov ax,0x662c
L_e8c0: push ax
L_e8c1: push word [0x1f78]
L_e8c5: mov ax,0xc16
L_e8c8: push ax
L_e8c9: call ui_printf
L_e8cc: add sp,0x8
L_e8cf: cmp si,0xffffffffffffffff
L_e8d2: jnz short L_e8d7
L_e8d4: jmp near L_eff4
L_e8d7: cmp si,0xf00
L_e8db: jnz short L_e8e0
L_e8dd: jmp near L_e7f2
L_e8e0: cmp si,0x7600
L_e8e4: jz short L_e8ec
L_e8e6: cmp si,0x4400
L_e8ea: jnz short L_e8ef
L_e8ec: jmp near L_ef01
L_e8ef: mov al,[bp-0xe]
L_e8f2: cbw
L_e8f3: mov_load bx,ax
L_e8f5: shl bx,1
L_e8f7: push word [bx+0x6b42]
L_e8fb: mov ax,0x6644
L_e8fe: push ax
L_e8ff: push word [bp-0x8a]
L_e903: mov cx,0xd16
L_e906: push cx
L_e907: call ui_printf
L_e90a: add sp,0x8
L_e90d: mov al,[bp-0xe]
L_e910: cbw
L_e911: lea bx,[bp-0x84]
L_e915: mov [0x71ba],bx
L_e919: mov [bx],ax
L_e91b: sub sp,0xc
L_e91e: push si
L_e91f: mov si,0x71ba
L_e922: mov_load di,sp
L_e924: inc di
L_e925: inc di
L_e926: push ss
L_e927: pop es
L_e928: mov cx,0x6
L_e92b: rep movsw
L_e92d: pop si
L_e92e: call directory_pick_list_option
L_e931: add sp,0xc
L_e934: mov_load si,ax
L_e936: mov al,[bp-0x84]
L_e93a: mov [bp-0xe],al
L_e93d: cbw
L_e93e: mov_load bx,ax
L_e940: shl bx,1
L_e942: push word [bx+0x6b42]
L_e946: mov ax,0x6644
L_e949: push ax
L_e94a: push word [0x1f78]
L_e94e: mov ax,0xd16
L_e951: push ax
L_e952: call ui_printf
L_e955: add sp,0x8
L_e958: cmp si,0xffffffffffffffff
L_e95b: jnz short L_e960
L_e95d: jmp near L_eff4
L_e960: cmp si,0xf00
L_e964: jnz short L_e969
L_e966: jmp near L_e866
L_e969: cmp si,0x7600
L_e96d: jz short L_e975
L_e96f: cmp si,0x4400
L_e973: jnz short L_e978
L_e975: jmp near L_ef01
L_e978: mov ax,0xe16
L_e97b: push ax
L_e97c: push word [bp-0x8a]
L_e980: lea cx,[bp-0x42]
L_e983: push cx
L_e984: push cx
L_e985: mov dx,0x8
L_e988: push dx
L_e989: mov dx,0x4acc
L_e98c: push dx
L_e98d: call dial_edit_number
L_e990: mov_load si,ax
L_e992: lea ax,[bp-0x42]
L_e995: push ax
L_e996: call crt_strupr
L_e999: pop bx
L_e99a: lea ax,[bp-0x42]
L_e99d: push ax
L_e99e: mov ax,0x664c
L_e9a1: push ax
L_e9a2: push word [0x1f78]
L_e9a6: mov ax,0xe16
L_e9a9: push ax
L_e9aa: call ui_printf
L_e9ad: add sp,0x8
L_e9b0: cmp si,0xffffffffffffffff
L_e9b3: jnz short L_e9b8
L_e9b5: jmp near L_eff4
L_e9b8: cmp si,0xf00
L_e9bc: jnz short L_e9c1
L_e9be: jmp near L_e8ef
L_e9c1: cmp si,0x7600
L_e9c5: jz short L_e9cd
L_e9c7: cmp si,0x4400
L_e9cb: jnz short L_e9d0
L_e9cd: jmp near L_ef01
L_e9d0: mov al,[bp-0x2e]
L_e9d3: cbw
L_e9d4: mov_load bx,ax
L_e9d6: shl bx,1
L_e9d8: push word [bx+0x2d82]
L_e9dc: mov ax,0x6668
L_e9df: push ax
L_e9e0: push word [bp-0x8a]
L_e9e4: mov cx,0xf16
L_e9e7: push cx
L_e9e8: call ui_printf
L_e9eb: add sp,0x8
L_e9ee: mov al,[bp-0x2e]
L_e9f1: cbw
L_e9f2: mov_load bx,ax
L_e9f4: shl bx,1
L_e9f6: mov ax,[bx+0x7170]
L_e9fa: lea bx,[bp-0x84]
L_e9fe: mov [0x71c6],bx
L_ea02: mov [bx],ax
L_ea04: sub sp,0xc
L_ea07: push si
L_ea08: mov si,0x71c6
L_ea0b: mov_load di,sp
L_ea0d: inc di
L_ea0e: inc di
L_ea0f: push ss
L_ea10: pop es
L_ea11: mov cx,0x6
L_ea14: rep movsw
L_ea16: pop si
L_ea17: call directory_pick_list_option
L_ea1a: add sp,0xc
L_ea1d: mov_load si,ax
L_ea1f: mov bx,[bp-0x84]
L_ea23: shl bx,1
L_ea25: mov al,[bx+0x714c]
L_ea29: mov [bp-0x2e],al
L_ea2c: cbw
L_ea2d: mov_load bx,ax
L_ea2f: shl bx,1
L_ea31: push word [bx+0x2d82]
L_ea35: mov ax,0x6668
L_ea38: push ax
L_ea39: push word [0x1f78]
L_ea3d: mov ax,0xf16
L_ea40: push ax
L_ea41: call ui_printf
L_ea44: add sp,0x8
L_ea47: cmp si,0xffffffffffffffff
L_ea4a: jnz short L_ea4f
L_ea4c: jmp near L_eff4
L_ea4f: cmp si,0xf00
L_ea53: jnz short L_ea58
L_ea55: jmp near L_e978
L_ea58: cmp si,0x7600
L_ea5c: jz short L_ea64
L_ea5e: cmp si,0x4400
L_ea62: jnz short L_ea67
L_ea64: jmp near L_ef01
L_ea67: mov al,[bp-0x2d]
L_ea6a: cbw
L_ea6b: mov_load bx,ax
L_ea6d: shl bx,1
L_ea6f: push word [bx+0x299c]
L_ea73: mov ax,0x664c
L_ea76: push ax
L_ea77: push word [bp-0x8a]
L_ea7b: mov ax,0x1016
L_ea7e: push ax
L_ea7f: call ui_printf
L_ea82: add sp,0x8
L_ea85: lea ax,[bp-0x82]
L_ea89: mov [0x71d2],ax
L_ea8c: mov al,[bp-0x2d]
L_ea8f: cbw
L_ea90: jmp near L_ebb3
L_ea93: mov ax,0x7
L_ea96: mov [bp-0x82],ax
L_ea9a: mov [bp-0x2],ax
L_ea9d: mov word [bp-0x84],0x0
L_eaa3: jmp near L_ec02
L_eaa6: sub_load ax,ax
L_eaa8: mov [bp-0x82],ax
L_eaac: mov [bp-0x2],ax
L_eaaf: mov [bp-0x84],ax
L_eab3: jmp near L_ec02
L_eab6: sub_load ax,ax
L_eab8: mov [bp-0x82],ax
L_eabc: mov [bp-0x2],ax
L_eabf: mov word [bp-0x84],0x1
L_eac5: jmp near L_ec02
L_eac8: sub_load ax,ax
L_eaca: mov [bp-0x82],ax
L_eace: mov [bp-0x2],ax
L_ead1: mov word [bp-0x84],0x2
L_ead7: jmp near L_ec02
L_eada: sub_load ax,ax
L_eadc: mov [bp-0x82],ax
L_eae0: mov [bp-0x2],ax
L_eae3: mov word [bp-0x84],0x3
L_eae9: jmp near L_ec02
L_eaec: sub_load ax,ax
L_eaee: mov [bp-0x82],ax
L_eaf2: mov [bp-0x2],ax
L_eaf5: mov word [bp-0x84],0x4
L_eafb: jmp near L_ec02
L_eafe: sub_load ax,ax
L_eb00: mov [bp-0x82],ax
L_eb04: mov [bp-0x2],ax
L_eb07: mov word [bp-0x84],0x5
L_eb0d: jmp near L_ec02
L_eb10: sub_load ax,ax
L_eb12: mov [bp-0x82],ax
L_eb16: mov [bp-0x2],ax
L_eb19: mov word [bp-0x84],0x6
L_eb1f: jmp near L_ec02
L_eb22: mov ax,0x6
L_eb25: jmp short L_eab8
L_eb27: mov ax,0x7
L_eb2a: jmp short L_eab8
L_eb2c: mov ax,0x7
L_eb2f: jmp short L_eaca
L_eb31: mov ax,0x5
L_eb34: jmp short L_eadc
L_eb36: mov ax,0x7
L_eb39: jmp short L_eadc
L_eb3b: mov ax,0x1
L_eb3e: jmp near L_ea96
L_eb41: mov ax,0x1
L_eb44: jmp near L_eaa8
L_eb47: mov ax,0x2
L_eb4a: jmp near L_ea96
L_eb4d: mov ax,0x2
L_eb50: jmp near L_eab8
L_eb53: mov ax,0x2
L_eb56: jmp near L_eaa8
L_eb59: mov ax,0x3
L_eb5c: jmp near L_ea96
L_eb5f: mov ax,0x3
L_eb62: jmp near L_eab8
L_eb65: mov ax,0x4
L_eb68: jmp near L_ea96
L_eb6b: mov ax,0x4
L_eb6e: jmp near L_eab8
L_eb71: mov ax,0x4
L_eb74: jmp near L_eaca
L_eb77: mov ax,0x7
L_eb7a: jmp near L_eaee
L_eb7d: mov ax,0x1
L_eb80: jmp near L_eaca
L_eb83: mov ax,0x5
L_eb86: jmp near L_ea96
L_eb89: mov ax,0x5
L_eb8c: jmp near L_eab8
L_eb8f: mov ax,0x5
L_eb92: jmp near L_eaca
L_eb95: mov ax,0x5
L_eb98: jmp near L_eaee
L_eb9b: mov ax,0x5
L_eb9e: jmp near L_eaa8
L_eba1: mov ax,0x5
L_eba4: jmp near L_eb12
L_eba7: mov ax,0x6
L_ebaa: jmp near L_ea96
L_ebad: mov ax,0x6
L_ebb0: jmp near L_eaca
L_ebb3: cmp ax,strict word 0x20
L_ebb6: ja short L_ec02
L_ebb8: shl ax,1
L_ebba: xchg ax,bx
L_ebbb: jmp word near [cs:bx-0x1440]
; jump table
L_ebc0: dw L_ea93,L_eaa6,L_eab6,L_eac8,L_eada,L_eaec,L_eafe,L_eb10,L_eb22,L_eb27,L_eb2c,L_eb31,L_eb36,L_eb3b,L_eb41,L_eb47,L_eb4d,L_eb53,L_eb59,L_eb5f,L_eb65,L_eb6b,L_eb71,L_eb77,L_eb7d,L_eb83,L_eb89,L_eb8f,L_eb95,L_eb9b,L_eba1,L_eba7,L_ebad
L_ec02: sub sp,0xc
L_ec05: push si
L_ec06: mov si,0x71d2
L_ec09: mov_load di,sp
L_ec0b: inc di
L_ec0c: inc di
L_ec0d: push ss
L_ec0e: pop es
L_ec0f: mov cx,0x6
L_ec12: rep movsw
L_ec14: pop si
L_ec15: call directory_pick_list_option
L_ec18: add sp,0xc
L_ec1b: mov_load si,ax
L_ec1d: cmp si,0xffffffffffffffff
L_ec20: jnz short L_ec25
L_ec22: jmp near L_eff4
L_ec25: cmp si,0xd
L_ec28: jz short L_ec2d
L_ec2a: jmp near L_ece8
L_ec2d: mov ax,0xc
L_ec30: imul word [bp-0x82]
L_ec34: mov_load bx,ax
L_ec36: lea ax,[bp-0x84]
L_ec3a: mov [bx+0x71de],ax
L_ec3e: mov cx,[bp-0x82]
L_ec42: cmp [bp-0x2],cx
L_ec45: jz short L_ec4d
L_ec47: mov word [bp-0x84],0x0
L_ec4d: mov ax,0xc
L_ec50: imul cx
L_ec52: mov_load bx,ax
L_ec54: sub sp,0xc
L_ec57: push si
L_ec58: lea si,[bx+0x71de]
L_ec5c: mov_load di,sp
L_ec5e: inc di
L_ec5f: inc di
L_ec60: push ss
L_ec61: pop es
L_ec62: mov cx,0x6
L_ec65: rep movsw
L_ec67: pop si
L_ec68: call directory_pick_list_option
L_ec6b: add sp,0xc
L_ec6e: mov_load si,ax
L_ec70: cmp si,0xd
L_ec73: jnz short L_ece8
L_ec75: mov ax,[bp-0x82]
L_ec79: jmp short L_ecbb
L_ec7b: mov word [bp-0x8c],0x269a
L_ec81: jmp short L_ecd8
L_ec83: mov word [bp-0x8c],0x26ca
L_ec89: jmp short L_ecd8
L_ec8b: mov word [bp-0x8c],0x26fa
L_ec91: jmp short L_ecd8
L_ec93: mov word [bp-0x8c],0x272a
L_ec99: jmp short L_ecd8
L_ec9b: mov word [bp-0x8c],0x275a
L_eca1: jmp short L_ecd8
L_eca3: mov word [bp-0x8c],0x278a
L_eca9: jmp short L_ecd8
L_ecab: mov word [bp-0x8c],0x27ba
L_ecb1: jmp short L_ecd8
L_ecb3: mov word [bp-0x8c],0x27ea
L_ecb9: jmp short L_ecd8
L_ecbb: cmp ax,strict word 0x7
L_ecbe: ja short L_ecd8
L_ecc0: shl ax,1
L_ecc2: xchg ax,bx
L_ecc3: jmp word near [cs:bx-0x1338]
; jump table
L_ecc8: dw L_ec7b,L_ec83,L_ec8b,L_ec93,L_ec9b,L_eca3,L_ecab,L_ecb3
L_ecd8: mov di,[bp-0x84]
L_ecdc: shl di,1
L_ecde: mov bx,[bp-0x8c]
L_ece2: mov al,[bx+di+0x1a]
L_ece5: mov [bp-0x2d],al
L_ece8: mov al,[bp-0x2d]
L_eceb: cbw
L_ecec: mov_load bx,ax
L_ecee: shl bx,1
L_ecf0: push word [bx+0x299c]
L_ecf4: mov ax,0x664c
L_ecf7: push ax
L_ecf8: push word [0x1f78]
L_ecfc: mov ax,0x1016
L_ecff: push ax
L_ed00: call ui_printf
L_ed03: add sp,0x8
L_ed06: cmp si,0xffffffffffffffff
L_ed09: jnz short L_ed0e
L_ed0b: jmp near L_ea67
L_ed0e: cmp si,0xf00
L_ed12: jnz short L_ed17
L_ed14: jmp near L_e9d0
L_ed17: cmp si,0x7600
L_ed1b: jnz short L_ed20
L_ed1d: jmp near L_ef01
L_ed20: cmp si,0x4400
L_ed24: jnz short L_ed29
L_ed26: jmp near L_ef01
L_ed29: mov al,[bp-0x2c]
L_ed2c: cbw
L_ed2d: mov_load bx,ax
L_ed2f: shl bx,1
L_ed31: push word [bx+0x6794]
L_ed35: mov ax,0x663c
L_ed38: push ax
L_ed39: push word [bp-0x8a]
L_ed3d: mov cx,0x1116
L_ed40: push cx
L_ed41: call ui_printf
L_ed44: add sp,0x8
L_ed47: mov al,[bp-0x2c]
L_ed4a: cbw
L_ed4b: lea bx,[bp-0x84]
L_ed4f: mov [0x723e],bx
L_ed53: mov [bx],ax
L_ed55: sub sp,0xc
L_ed58: push si
L_ed59: mov si,0x723e
L_ed5c: mov_load di,sp
L_ed5e: inc di
L_ed5f: inc di
L_ed60: push ss
L_ed61: pop es
L_ed62: mov cx,0x6
L_ed65: rep movsw
L_ed67: pop si
L_ed68: call directory_pick_list_option
L_ed6b: add sp,0xc
L_ed6e: mov_load si,ax
L_ed70: mov al,[bp-0x84]
L_ed74: mov [bp-0x2c],al
L_ed77: cbw
L_ed78: mov_load bx,ax
L_ed7a: shl bx,1
L_ed7c: push word [bx+0x6794]
L_ed80: mov ax,0x663c
L_ed83: push ax
L_ed84: push word [0x1f78]
L_ed88: mov ax,0x1116
L_ed8b: push ax
L_ed8c: call ui_printf
L_ed8f: add sp,0x8
L_ed92: cmp si,0xffffffffffffffff
L_ed95: jnz short L_ed9a
L_ed97: jmp near L_eff4
L_ed9a: cmp si,0xf00
L_ed9e: jnz short L_eda3
L_eda0: jmp near L_ea67
L_eda3: cmp si,0x7600
L_eda7: jnz short L_edac
L_eda9: jmp near L_ef01
L_edac: cmp si,0x4400
L_edb0: jnz short L_edb5
L_edb2: jmp near L_ef01
L_edb5: mov ax,0x1216
L_edb8: push ax
L_edb9: push word [bp-0x8a]
L_edbd: lea cx,[bp-0x2b]
L_edc0: push cx
L_edc1: push cx
L_edc2: mov dx,0xa
L_edc5: push dx
L_edc6: mov dx,0xdde1
L_edc9: push dx
L_edca: call dial_edit_number
L_edcd: mov_load si,ax
L_edcf: lea ax,[bp-0x2b]
L_edd2: push ax
L_edd3: mov ax,0x6654
L_edd6: push ax
L_edd7: push word [0x1f78]
L_eddb: mov ax,0x1216
L_edde: push ax
L_eddf: call ui_printf
L_ede2: add sp,0x8
L_ede5: cmp si,0xffffffffffffffff
L_ede8: jnz short L_eded
L_edea: jmp near L_eff4
L_eded: cmp si,0xf00
L_edf1: jnz short L_edf6
L_edf3: jmp near L_ed29
L_edf6: cmp si,0x7600
L_edfa: jnz short L_edff
L_edfc: jmp near L_ef01
L_edff: cmp si,0x4400
L_ee03: jnz short L_ee08
L_ee05: jmp near L_ef01
L_ee08: mov ax,0x1316
L_ee0b: push ax
L_ee0c: push word [bp-0x8a]
L_ee10: lea cx,[bp-0x20]
L_ee13: push cx
L_ee14: push cx
L_ee15: mov dx,0x8
L_ee18: push dx
L_ee19: mov dx,0x4acc
L_ee1c: push dx
L_ee1d: call dial_edit_number
L_ee20: mov_load si,ax
L_ee22: lea ax,[bp-0x20]
L_ee25: push ax
L_ee26: call crt_strupr
L_ee29: pop bx
L_ee2a: lea ax,[bp-0x20]
L_ee2d: push ax
L_ee2e: mov ax,0x664c
L_ee31: push ax
L_ee32: push word [0x1f78]
L_ee36: mov ax,0x1316
L_ee39: push ax
L_ee3a: call ui_printf
L_ee3d: add sp,0x8
L_ee40: cmp si,0xffffffffffffffff
L_ee43: jnz short L_ee48
L_ee45: jmp near L_eff4
L_ee48: cmp si,0xf00
L_ee4c: jnz short L_ee51
L_ee4e: jmp near L_edb5
L_ee51: cmp si,0x7600
L_ee55: jnz short L_ee5a
L_ee57: jmp near L_ef01
L_ee5a: cmp si,0x4400
L_ee5e: jnz short L_ee63
L_ee60: jmp near L_ef01
L_ee63: mov ax,0x1416
L_ee66: push ax
L_ee67: push word [bp-0x8a]
L_ee6b: lea cx,[bp-0x17]
L_ee6e: push cx
L_ee6f: push cx
L_ee70: mov dx,0x8
L_ee73: push dx
L_ee74: mov dx,0x4acc
L_ee77: push dx
L_ee78: call dial_edit_number
L_ee7b: mov_load si,ax
L_ee7d: lea ax,[bp-0x17]
L_ee80: push ax
L_ee81: call crt_strupr
L_ee84: pop bx
L_ee85: lea ax,[bp-0x17]
L_ee88: push ax
L_ee89: mov ax,0x664c
L_ee8c: push ax
L_ee8d: push word [0x1f78]
L_ee91: mov ax,0x1416
L_ee94: push ax
L_ee95: call ui_printf
L_ee98: add sp,0x8
L_ee9b: cmp si,0xffffffffffffffff
L_ee9e: jnz short L_eea3
L_eea0: jmp near L_eff4
L_eea3: cmp si,0xf00
L_eea7: jnz short L_eeac
L_eea9: jmp near L_ee08
L_eeac: cmp si,0x7600
L_eeb0: jz short L_ef01
L_eeb2: cmp si,0x4400
L_eeb6: jz short L_ef01
L_eeb8: mov ax,0x1516
L_eebb: push ax
L_eebc: push word [bp-0x8a]
L_eec0: lea cx,[bp-0xd]
L_eec3: push cx
L_eec4: push cx
L_eec5: mov dx,0x8
L_eec8: push dx
L_eec9: mov dx,0x4acc
L_eecc: push dx
L_eecd: call dial_edit_number
L_eed0: mov_load si,ax
L_eed2: lea ax,[bp-0xd]
L_eed5: push ax
L_eed6: call crt_strupr
L_eed9: pop bx
L_eeda: lea ax,[bp-0xd]
L_eedd: push ax
L_eede: mov ax,0x664c
L_eee1: push ax
L_eee2: push word [0x1f78]
L_eee6: mov ax,0x1516
L_eee9: push ax
L_eeea: call ui_printf
L_eeed: add sp,0x8
L_eef0: cmp si,0xffffffffffffffff
L_eef3: jnz short L_eef8
L_eef5: jmp near L_eff4
L_eef8: cmp si,0xf00
L_eefc: jnz short L_ef01
L_eefe: jmp near L_ee63
L_ef01: mov ax,0x7142
L_ef04: push ax
L_ef05: call ui_window_save
L_ef08: pop bx
L_ef09: mov [bp-0x80],ax
L_ef0c: mov [bp-0x7e],dx
L_ef0f: mov ax,0x1022
L_ef12: push ax
L_ef13: push word [0x1f78]
L_ef17: mov ax,0x6acc
L_ef1a: push ax
L_ef1b: call ui_write_string
L_ef1e: mov ax,0x10
L_ef21: push ax
L_ef22: mov ax,0x43
L_ef25: push ax
L_ef26: call screen_cursor_pack
L_ef29: mov ax,0x1043
L_ef2c: push ax
L_ef2d: push word [0x1f7a]
L_ef31: sub_load ax,ax
L_ef33: push ax
L_ef34: call aspect_abort_yesno
L_ef37: mov_load si,ax
L_ef39: cmp si,0x1
L_ef3c: jnz short L_ef50
L_ef3e: mov word [bp-0x30],0x0
L_ef43: mov ax,0x712e
L_ef46: push ax
L_ef47: lea ax,[bp-0x39]
L_ef4a: push ax
L_ef4b: call crt_strcpy
L_ef4e: pop bx
L_ef4f: pop bx
L_ef50: mov ax,0x1122
L_ef53: push ax
L_ef54: push word [0x1f78]
L_ef58: mov ax,0x6aee
L_ef5b: push ax
L_ef5c: call ui_write_string
L_ef5f: mov ax,0x11
L_ef62: push ax
L_ef63: mov ax,0x3b
L_ef66: push ax
L_ef67: call screen_cursor_pack
L_ef6a: mov ax,0x113b
L_ef6d: push ax
L_ef6e: push word [0x1f7a]
L_ef72: mov ax,0x1
L_ef75: push ax
L_ef76: call aspect_abort_yesno
L_ef79: mov_load si,ax
L_ef7b: or_load si,si
L_ef7d: jnz short L_ef92
L_ef7f: push word [bp-0x7e]
L_ef82: push word [bp-0x80]
L_ef85: mov ax,0x7142
L_ef88: push ax
L_ef89: call ui_window_restore
L_ef8c: add sp,0x6
L_ef8f: jmp near L_e434
L_ef92: mov ax,0x72
L_ef95: push ax
L_ef96: lea ax,[bp-0x76]
L_ef99: push ax
L_ef9a: mov ax,0xe650
L_ef9d: push ax
L_ef9e: call crt_memmove
L_efa1: add sp,0x6
L_efa4: push word [bp+0x4]
L_efa7: call directory_cache_store_entry
L_efaa: pop bx
L_efab: mov ax,0x1222
L_efae: push ax
L_efaf: push word [0x1f78]
L_efb3: mov ax,0x6b08
L_efb6: push ax
L_efb7: call ui_write_string
L_efba: mov ax,0x12
L_efbd: push ax
L_efbe: mov ax,0x3c
L_efc1: push ax
L_efc2: call screen_cursor_pack
L_efc5: mov ax,0x123c
L_efc8: push ax
L_efc9: push word [0x1f7a]
L_efcd: mov ax,0x1
L_efd0: push ax
L_efd1: call aspect_abort_yesno
L_efd4: mov_load si,ax
L_efd6: cmp si,0x1
L_efd9: jnz short L_efe4
L_efdb: push ax
L_efdc: push word [bp+0x4]
L_efdf: call directory_write_entry
L_efe2: pop bx
L_efe3: pop bx
L_efe4: push word [bp-0x7e]
L_efe7: push word [bp-0x80]
L_efea: mov ax,0x7142
L_efed: push ax
L_efee: call ui_window_restore
L_eff1: add sp,0x6
L_eff4: mov ax,[bp-0x7c]
L_eff7: mov [0x5df4],ax
L_effa: mov ax,[bp-0x4]
L_effd: mov [0x5df8],ax
L_f000: mov ax,[bp-0x88]
L_f004: mov [0x5e00],ax
L_f007: mov ax,[bp-0x86]
L_f00b: mov [0x5e04],ax
L_f00e: push word [bp-0x78]
L_f011: push word [bp-0x7a]
L_f014: mov ax,0x7138
L_f017: push ax
L_f018: call ui_window_restore
L_f01b: add sp,0x6
L_f01e: pop si
L_f01f: pop di
L_f020: mov_load sp,bp
L_f022: pop bp
L_f023: ret

directory_edit_numeric_field:
        push bp
L_f025: mov_load bp,sp
L_f027: sub sp,0xa
L_f02a: push di
L_f02b: push si
L_f02c: mov bx,[bp+0xe]
L_f02f: cmp word [bx],0xffffffffffffffff
L_f032: jnz short L_f03a
L_f034: mov byte [bp-0xa],0x0
L_f038: jmp short L_f04d
L_f03a: mov ax,0xa
L_f03d: push ax
L_f03e: lea ax,[bp-0xa]
L_f041: push ax
L_f042: mov bx,[bp+0xe]
L_f045: push word [bx]
L_f047: call crt_itoa
L_f04a: add sp,0x6
L_f04d: push word [bp+0x4]
L_f050: push word [bp+0x6]
L_f053: lea ax,[bp-0xa]
L_f056: push ax
L_f057: push ax
L_f058: push word [bp+0x8]
L_f05b: mov ax,0xf2c9
L_f05e: push ax
L_f05f: call dial_edit_number
L_f062: mov_load si,ax
L_f064: cmp si,0xffffffffffffffff
L_f067: jz short L_f08b
L_f069: lea ax,[bp-0xa]
L_f06c: push ax
L_f06d: call crt_atoi
L_f070: pop bx
L_f071: mov_load di,ax
L_f073: cmp di,[bp+0xc]
L_f076: jg short L_f07d
L_f078: cmp [bp+0xa],di
L_f07b: jng short L_f082
L_f07d: call sound_beep
L_f080: jmp short L_f04d
L_f082: mov bx,[bp+0xe]
L_f085: mov [bx],di
L_f087: mov_load ax,si
L_f089: jmp short L_f08e
L_f08b: mov ax,0xffff
L_f08e: pop si
L_f08f: pop di
L_f090: mov_load sp,bp
L_f092: pop bp
L_f093: ret

directory_pick_list_option:
        push bp
L_f095: mov_load bp,sp
L_f097: sub sp,0x26
L_f09a: push di
L_f09b: push si
L_f09c: mov ax,[bp+0xe]
L_f09f: mov [bp-0x20],ax
L_f0a2: mov cx,[bp+0xc]
L_f0a5: mov [bp-0x22],cx
L_f0a8: add cx,[bp+0x8]
L_f0ab: inc cx
L_f0ac: mov [bp-0x1e],cx
L_f0af: add ax,[bp+0xa]
L_f0b2: add ax,strict word 0x3
L_f0b5: mov [bp-0x1c],ax
L_f0b8: mov word [bp-0x1a],0x1f78
L_f0bd: call cursor_shape_hide
L_f0c0: push word [0x1f78]
L_f0c4: call meta_editor_inverse
L_f0c7: pop bx
L_f0c8: mov [bp-0x12],ax
L_f0cb: mov ax,[0x1f78]
L_f0ce: mov [bp-0x14],ax
L_f0d1: lea ax,[bp-0x22]
L_f0d4: push ax
L_f0d5: call ui_window_save
L_f0d8: pop bx
L_f0d9: mov [bp-0x26],ax
L_f0dc: mov [bp-0x24],dx
L_f0df: mov di,[bp-0x22]
L_f0e2: inc di
L_f0e3: mov ax,[bp-0x20]
L_f0e6: inc ax
L_f0e7: inc ax
L_f0e8: mov [bp-0x10],ax
L_f0eb: mov ax,[bp+0x8]
L_f0ee: mov [bp-0xe],ax
L_f0f1: mov bx,[bp+0x4]
L_f0f4: mov ax,[bx]
L_f0f6: mov [bp-0x8],ax
L_f0f9: sub_load si,si
L_f0fb: mov ax,[bp+0x6]
L_f0fe: mov [bp-0x2],ax
L_f101: jmp short L_f133
L_f103: mov bx,[bp-0x2]
L_f106: push word [bx]
L_f108: push word [bp+0xa]
L_f10b: mov ax,0x724a
L_f10e: push ax
L_f10f: cmp [bp-0x8],si
L_f112: jnz short L_f119
L_f114: mov ax,[bp-0x12]
L_f117: jmp short L_f11c
L_f119: mov ax,[bp-0x14]
L_f11c: push ax
L_f11d: mov_load ax,di
L_f11f: mov_load ah,al
L_f121: sub_load al,al
L_f123: or ax,[bp-0x10]
L_f126: push ax
L_f127: call ui_printf
L_f12a: add sp,0xa
L_f12d: inc di
L_f12e: add word [bp-0x2],0x2
L_f132: inc si
L_f133: cmp [bp-0xe],si
L_f136: jg short L_f103
L_f138: mov si,[bp-0x8]
L_f13b: mov ax,[bp-0x22]
L_f13e: add_load ax,si
L_f140: inc ax
L_f141: mov [bp-0xa],ax
L_f144: jmp near L_f25a
L_f147: sub ax,strict word 0x4
L_f14a: jnz short L_f14f
L_f14c: jmp near L_f297
L_f14f: sub ax,strict word 0xe
L_f152: jnz short L_f157
L_f154: jmp near L_f2b0
L_f157: sub ax,0xee5
L_f15a: jnz short L_f15f
L_f15c: jmp near L_f297
L_f15f: sub ax,0x3900
L_f162: jnz short L_f167
L_f164: jmp near L_f1f1
L_f167: sub ax,0x800
L_f16a: jnz short L_f16f
L_f16c: jmp near L_f20d
L_f16f: sub ax,0x2600
L_f172: jnz short L_f177
L_f174: jmp near L_f297
L_f177: mov word [bp-0xc],0x0
L_f17c: push di
L_f17d: call aspect_serial_upper_byte
L_f180: pop bx
L_f181: mov_load di,ax
L_f183: lea ax,[si+0x1]
L_f186: mov [bp-0x4],ax
L_f189: shl ax,1
L_f18b: add ax,[bp+0x6]
L_f18e: mov [bp-0x2],ax
L_f191: mov dx,[bp-0x4]
L_f194: mov [bp-0x6],di
L_f197: cmp [bp-0xe],dx
L_f19a: jng short L_f1b4
L_f19c: mov bx,[bp-0x2]
L_f19f: mov bx,[bx]
L_f1a1: mov al,[bx]
L_f1a3: cbw
L_f1a4: cmp_load ax,di
L_f1a6: jz short L_f1af
L_f1a8: add word [bp-0x2],0x2
L_f1ac: inc dx
L_f1ad: jmp short L_f197
L_f1af: mov word [bp-0xc],0x1
L_f1b4: cmp word [bp-0xc],0x0
L_f1b8: jnz short L_f1d7
L_f1ba: sub_load dx,dx
L_f1bc: mov si,[bp+0x6]
L_f1bf: cmp [bp-0x8],dx
L_f1c2: jng short L_f1d7
L_f1c4: mov bx,[si]
L_f1c6: mov al,[bx]
L_f1c8: cbw
L_f1c9: cmp_load ax,di
L_f1cb: jz short L_f1d2
L_f1cd: inc si
L_f1ce: inc si
L_f1cf: inc dx
L_f1d0: jmp short L_f1bf
L_f1d2: mov word [bp-0xc],0x1
L_f1d7: cmp word [bp-0xc],0x0
L_f1db: jz short L_f1e6
L_f1dd: mov_load di,dx
L_f1df: mov_load si,di
L_f1e1: add si,[bp-0x22]
L_f1e4: jmp short L_f22e
L_f1e6: call sound_beep
L_f1e9: mov si,[bp-0xa]
L_f1ec: mov di,[bp-0x8]
L_f1ef: jmp short L_f22f
L_f1f1: mov di,[bp-0x8]
L_f1f4: or_load di,di
L_f1f6: jnz short L_f1fb
L_f1f8: mov di,[bp-0xe]
L_f1fb: dec di
L_f1fc: mov si,[bp-0xa]
L_f1ff: mov ax,[bp-0x22]
L_f202: sub_load ax,si
L_f204: inc ax
L_f205: jnz short L_f20a
L_f207: mov si,[bp-0x1e]
L_f20a: dec si
L_f20b: jmp short L_f22f
L_f20d: mov ax,[bp-0xe]
L_f210: sub_load ax,si
L_f212: dec ax
L_f213: jnz short L_f219
L_f215: sub_load di,di
L_f217: jmp short L_f21d
L_f219: mov di,[bp-0x8]
L_f21c: inc di
L_f21d: mov ax,[bp-0x1e]
L_f220: sub ax,[bp-0xa]
L_f223: dec ax
L_f224: jnz short L_f22b
L_f226: mov si,[bp-0x22]
L_f229: jmp short L_f22e
L_f22b: mov si,[bp-0xa]
L_f22e: inc si
L_f22f: mov_load bx,di
L_f231: shl bx,1
L_f233: add bx,[bp+0x6]
L_f236: push word [bx]
L_f238: push word [bp+0xa]
L_f23b: mov ax,0x7254
L_f23e: push ax
L_f23f: push word [bp-0x12]
L_f242: mov_load ax,si
L_f244: mov_load ah,al
L_f246: sub_load al,al
L_f248: or ax,[bp-0x10]
L_f24b: push ax
L_f24c: call ui_printf
L_f24f: add sp,0xa
L_f252: mov [bp-0x8],di
L_f255: mov [bp-0xa],si
L_f258: mov_load si,di
L_f25a: mov word [0x7a50],0x2710
L_f260: call dial_read_key
L_f263: mov_load di,ax
L_f265: mov ax,[mouse_scale_x]
L_f268: mov [0x7a50],ax
L_f26b: mov_load bx,si
L_f26d: shl bx,1
L_f26f: add bx,[bp+0x6]
L_f272: push word [bx]
L_f274: push word [bp+0xa]
L_f277: mov ax,0x724f
L_f27a: push ax
L_f27b: push word [bp-0x14]
L_f27e: mov ah,[bp-0xa]
L_f281: sub_load al,al
L_f283: or ax,[bp-0x10]
L_f286: push ax
L_f287: call ui_printf
L_f28a: add sp,0xa
L_f28d: mov_load ax,di
L_f28f: sub ax,strict word 0x9
L_f292: jz short L_f297
L_f294: jmp near L_f147
L_f297: push word [bp-0x24]
L_f29a: push word [bp-0x26]
L_f29d: lea ax,[bp-0x22]
L_f2a0: push ax
L_f2a1: call ui_window_restore
L_f2a4: add sp,0x6
L_f2a7: mov bx,[bp+0x4]
L_f2aa: mov [bx],si
L_f2ac: mov_load ax,di
L_f2ae: jmp short L_f2c3
L_f2b0: push word [bp-0x24]
L_f2b3: push word [bp-0x26]
L_f2b6: lea ax,[bp-0x22]
L_f2b9: push ax
L_f2ba: call ui_window_restore
L_f2bd: add sp,0x6
L_f2c0: mov ax,0xffff
L_f2c3: pop si
L_f2c4: pop di
L_f2c5: mov_load sp,bp
L_f2c7: pop bp
L_f2c8: ret

directory_digit_key_filter:
        push bp
L_f2ca: mov_load bp,sp
L_f2cc: push si
L_f2cd: mov si,[bp+0x4]
L_f2d0: mov dx,[si]
L_f2d2: mov_load ax,dx
L_f2d4: sub ax,strict word 0x9
L_f2d7: jz short L_f30f
L_f2d9: sub ax,strict word 0x4
L_f2dc: jz short L_f317
L_f2de: sub ax,strict word 0xe
L_f2e1: jz short L_f31c
L_f2e3: sub ax,0xee5
L_f2e6: jz short L_f30f
L_f2e8: sub ax,0x3500
L_f2eb: jz short L_f30f
L_f2ed: sub ax,0x3200
L_f2f0: jz short L_f30f
L_f2f2: cmp dx,0x1f
L_f2f5: jna short L_f31c
L_f2f7: cmp dx,0xff
L_f2fb: jnc short L_f31c
L_f2fd: cmp dx,0x30
L_f300: jc short L_f307
L_f302: cmp dx,0x39
L_f305: jna short L_f31c
L_f307: call sound_beep
L_f30a: mov ax,0xff9d
L_f30d: jmp short L_f31e
L_f30f: mov word [si],0xd
L_f313: mov_load ax,dx
L_f315: jmp short L_f31e
L_f317: mov ax,0x63
L_f31a: jmp short L_f31e
L_f31c: sub_load ax,ax
L_f31e: pop si
L_f31f: mov_load sp,bp
L_f321: pop bp
L_f322: ret

directory_prompt_entry_number:
        push bp
L_f324: mov_load bp,sp
L_f326: sub sp,0x6
L_f329: push si
L_f32a: mov word [bp-0x2],0xffff
L_f32f: mov ax,0x6fd4
L_f332: push ax
L_f333: call ui_window_save
L_f336: pop bx
L_f337: mov_load si,ax
L_f339: mov [bp-0x4],dx
L_f33c: mov ax,0xe03
L_f33f: push ax
L_f340: push word [0x1f7a]
L_f344: mov ax,0x6b22
L_f347: push ax
L_f348: call ui_write_string
L_f34b: lea ax,[bp-0x2]
L_f34e: push ax
L_f34f: mov ax,0xc8
L_f352: push ax
L_f353: mov ax,0x1
L_f356: push ax
L_f357: mov ax,0x3
L_f35a: push ax
L_f35b: push word [0x1f78]
L_f35f: mov ax,0xe12
L_f362: push ax
L_f363: call directory_edit_numeric_field
L_f366: add sp,0xc
L_f369: inc ax
L_f36a: jnz short L_f371
L_f36c: mov word [bp-0x2],0x0
L_f371: push word [bp-0x4]
L_f374: push si
L_f375: mov ax,0x6fd4
L_f378: push ax
L_f379: call ui_window_restore
L_f37c: add sp,0x6
L_f37f: mov ax,[bp-0x2]
L_f382: pop si
L_f383: mov_load sp,bp
L_f385: pop bp
L_f386: ret
; bytes REA does not decode as code
L_f387: db 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
