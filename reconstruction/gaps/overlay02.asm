; Recovered PCPlus 2.01 overlay 2: ranges no named module covers yet.
; Not original source: an exact, editable re-expression of original PCPlus 2.01
; bytes (SHA-256 6401ccfddaf3aa5fe923ddeb5a76423b9216880dff6be2891e38ffcce8716904). Each SECTION holds one range at its original address;
; the flat output is the ranges concatenated. Calls between sections use labels;
; ext_XXXX are unnamed services outside every range.
BITS 16
CPU 8086
%define screen_viewport_refresh 0x2fb8
%define help_resolve 0x353d
%define phone_log_exists 0x3673
%define ui_window_save 0x3fc7
%define ui_window_restore 0x4015
%define ui_error_message 0x427f
%define meta_keys_program_service 0x433d
%define aspect_dispatch_read 0x4cb4
%define aspect_string_error 0x4efb
%define ui_write_string 0x6bf0
%define ui_printf 0x75e8
%define dial_edit_number 0x7880
%define crt_strcpy 0x8268
%define crt_sprintf 0x82b6
%define crt_fopen 0x841a
%define crt_ffree 0x85fc
%define crt_fmalloc 0x860f
%define crt_strlen 0x8d18
%define crt_strupr 0x9128
%define crt_strcmp 0x9476
%define crt_isatty 0x94a2
%define file_picker_choose 0xd0d0
%define transfer_window 0x1f76 ; DS global
%define help_context 0x397a ; DS global
%define aspect_script_file 0x4b02 ; DS global
%define aspect_global_string_count 0xe3be ; DS global
%include "encodings.inc"
%include "lift.inc"

SECTION rd4d0 start=0 vstart=0xd4d0

aspect_script_open_compile:
        push bp
L_d4d1: mov_load bp,sp
L_d4d3: sub sp,0xc2
L_d4d7: push si
L_d4d8: cmp word [bp+0x6],0x0
L_d4dc: jz short L_d4e6
L_d4de: mov bx,[bp+0x6]
L_d4e1: cmp byte [bx],0x0
L_d4e4: jnz short L_d4e9
L_d4e6: jmp near L_d6e1
L_d4e9: push bx
L_d4ea: lea ax,[bp-0x5e]
L_d4ed: push ax
L_d4ee: call crt_strcpy
L_d4f1: pop bx
L_d4f2: pop bx
L_d4f3: lea ax,[bp-0x5e]
L_d4f6: push ax
L_d4f7: call crt_strupr
L_d4fa: pop bx
L_d4fb: lea ax,[bp-0x5e]
L_d4fe: push ax
L_d4ff: call crt_strlen
L_d502: pop bx
L_d503: mov_load si,ax
L_d505: lea si,[bp+si-0x5e]
L_d508: jmp short L_d515
L_d50a: cmp byte [si],0x5c
L_d50d: jz short L_d51c
L_d50f: cmp byte [si],0x3a
L_d512: jz short L_d51c
L_d514: dec si
L_d515: lea ax,[bp-0x5e]
L_d518: cmp_load si,ax
L_d51a: jnz short L_d50a
L_d51c: cmp byte [si],0x5c
L_d51f: jz short L_d526
L_d521: cmp byte [si],0x3a
L_d524: jnz short L_d527
L_d526: inc si
L_d527: mov [bp+0x6],si
L_d52a: sub_load dx,dx
L_d52c: cmp byte [si],0x2e
L_d52f: jz short L_d53d
L_d531: cmp byte [si],0x0
L_d534: jz short L_d53d
L_d536: inc dx
L_d537: inc si
L_d538: cmp dx,0x8
L_d53b: jl short L_d52c
L_d53d: or_load dx,dx
L_d53f: jnz short L_d544
L_d541: jmp near L_d6da
L_d544: cmp byte [si],0x0
L_d547: jz short L_d568
L_d549: mov ax,0x4994
L_d54c: push ax
L_d54d: push si
L_d54e: call crt_strcmp
L_d551: pop bx
L_d552: pop bx
L_d553: or_load ax,ax
L_d555: jz short L_d568
L_d557: mov ax,0x499a
L_d55a: push ax
L_d55b: push si
L_d55c: call crt_strcmp
L_d55f: pop bx
L_d560: pop bx
L_d561: or_load ax,ax
L_d563: jz short L_d568
L_d565: jmp near L_d6da
L_d568: cmp byte [si],0x0
L_d56b: jnz short L_d577
L_d56d: mov ax,0x499a
L_d570: push ax
L_d571: push si
L_d572: call crt_strcpy
L_d575: pop bx
L_d576: pop bx
L_d577: mov ax,0x4994
L_d57a: push ax
L_d57b: push si
L_d57c: call crt_strcmp
L_d57f: pop bx
L_d580: pop bx
L_d581: or_load ax,ax
L_d583: jz short L_d599
L_d585: lea ax,[bp-0x5e]
L_d588: push ax
L_d589: call help_resolve
L_d58c: pop bx
L_d58d: push ax
L_d58e: call phone_log_exists
L_d591: pop bx
L_d592: or_load ax,ax
L_d594: jz short L_d599
L_d596: jmp near L_d685
L_d599: mov ax,0x4994
L_d59c: push ax
L_d59d: push si
L_d59e: call crt_strcpy
L_d5a1: pop bx
L_d5a2: pop bx
L_d5a3: lea ax,[bp-0x5e]
L_d5a6: push ax
L_d5a7: call help_resolve
L_d5aa: pop bx
L_d5ab: push ax
L_d5ac: call phone_log_exists
L_d5af: pop bx
L_d5b0: or_load ax,ax
L_d5b2: jnz short L_d5be
L_d5b4: lea bx,[0x2a2e]
L_d5b8: call ui_error_message
L_d5bb: jmp near L_d6e1
L_d5be: mov [bp-0xc],si
L_d5c1: cmp word [bp+0x4],0x0
L_d5c5: jnz short L_d610
L_d5c7: push word [bp+0x6]
L_d5ca: call crt_strlen
L_d5cd: pop bx
L_d5ce: mov_load cx,ax
L_d5d0: sar ax,1
L_d5d2: sub [0x5e96],ax
L_d5d6: mov_load dx,ax
L_d5d8: mov_load ax,cx
L_d5da: mov cx,0x2
L_d5dd: mov_load bx,dx
L_d5df: cwd
L_d5e0: idiv cx
L_d5e2: add_load bx,dx
L_d5e4: add [0x5e9a],bx
L_d5e8: mov ax,0x5e94
L_d5eb: push ax
L_d5ec: call ui_window_save
L_d5ef: pop bx
L_d5f0: mov [bp-0xa],ax
L_d5f3: mov [bp-0x8],dx
L_d5f6: push word [bp+0x6]
L_d5f9: mov ax,0x4a52
L_d5fc: push ax
L_d5fd: push word [transfer_window]
L_d601: mov ax,[0x5e96]
L_d604: inc ax
L_d605: inc ax
L_d606: or ah,0xc
L_d609: push ax
L_d60a: call ui_printf
L_d60d: add sp,0x8
L_d610: lea ax,[bp-0x5e]
L_d613: push ax
L_d614: call help_resolve
L_d617: pop bx
L_d618: push ax
L_d619: push word [bp+0x4]
L_d61c: mov ax,0x5e84
L_d61f: push ax
L_d620: lea ax,[bp-0xc2]
L_d624: push ax
L_d625: call crt_sprintf
L_d628: add sp,0x8
L_d62b: sub_load ax,ax
L_d62d: push ax
L_d62e: push ax
L_d62f: push ax
L_d630: lea cx,[bp-0xc2]
L_d634: push cx
L_d635: mov cx,0x4988
L_d638: push cx
L_d639: call help_resolve
L_d63c: pop bx
L_d63d: push ax
L_d63e: call meta_keys_program_service
L_d641: add sp,0xa
L_d644: mov [bp-0x2],ax
L_d647: cmp word [bp+0x4],0x0
L_d64b: jnz short L_d669
L_d64d: push word [bp-0x8]
L_d650: push word [bp-0xa]
L_d653: mov ax,0x5e94
L_d656: push ax
L_d657: call ui_window_restore
L_d65a: add sp,0x6
L_d65d: mov word [0x5e96],0x21
L_d663: mov word [0x5e9a],0x2e
L_d669: cmp word [bp-0x2],0x0
L_d66d: jz short L_d679
L_d66f: cmp word [bp+0x4],0x1
L_d673: sbb_load ax,ax
L_d675: and al,0xf9
L_d677: jmp short L_d6d5
L_d679: mov ax,0x499a
L_d67c: push ax
L_d67d: push word [bp-0xc]
L_d680: call crt_strcpy
L_d683: pop bx
L_d684: pop bx
L_d685: mov ax,0x5e91
L_d688: push ax
L_d689: lea ax,[bp-0x5e]
L_d68c: push ax
L_d68d: call help_resolve
L_d690: pop bx
L_d691: push ax
L_d692: call crt_fopen
L_d695: pop bx
L_d696: pop bx
L_d697: mov [aspect_script_file],ax
L_d69a: or_load ax,ax
L_d69c: jz short L_d6cd
L_d69e: mov_load bx,ax
L_d6a0: mov al,[bx+0x7]
L_d6a3: sub_load ah,ah
L_d6a5: push ax
L_d6a6: call crt_isatty
L_d6a9: pop bx
L_d6aa: or_load ax,ax
L_d6ac: jnz short L_d6cd
L_d6ae: cmp [bp+0x4],ax
L_d6b1: jnz short L_d6b8
L_d6b3: mov ax,[bp+0x6]
L_d6b6: jmp short L_d6bb
L_d6b8: mov ax,0x4a60
L_d6bb: push ax
L_d6bc: mov ax,0xd464
L_d6bf: push ax
L_d6c0: call crt_strcpy
L_d6c3: pop bx
L_d6c4: pop bx
L_d6c5: call screen_viewport_refresh
L_d6c8: mov ax,0x1
L_d6cb: jmp short L_d6e3
L_d6cd: cmp word [bp+0x4],0x1
L_d6d1: sbb_load ax,ax
L_d6d3: and al,0xfa
L_d6d5: add ax,strict word 0x6e
L_d6d8: jmp short L_d6dd
L_d6da: mov ax,0x66
L_d6dd: push ax
L_d6de: call aspect_string_error
L_d6e1: sub_load ax,ax
L_d6e3: pop si
L_d6e4: mov_load sp,bp
L_d6e6: pop bp
L_d6e7: ret word 0x4

SECTION rd850 start=538 vstart=0xd850

aspect_global_strings_alloc:
        push di
L_d851: push si
L_d852: call aspect_dispatch_read
L_d855: mov [aspect_global_string_count],ax
L_d858: sub_load di,di
L_d85a: mov si,0xdb82
L_d85d: jmp short L_d885
L_d85f: mov ax,0x51
L_d862: push ax
L_d863: call crt_fmalloc
L_d866: pop bx
L_d867: mov [si],ax
L_d869: mov [si+0x2],dx
L_d86c: mov_load ax,dx
L_d86e: or ax,[si]
L_d870: jz short L_d87a
L_d872: les bx,word [si]
L_d874: mov byte [es:bx],0x0
L_d878: jmp short L_d881
L_d87a: mov ax,0x65
L_d87d: push ax
L_d87e: call aspect_string_error
L_d881: add si,0x4
L_d884: inc di
L_d885: cmp [aspect_global_string_count],di
L_d889: jg short L_d85f
L_d88b: pop si
L_d88c: pop di
L_d88d: ret

aspect_global_strings_free:
        push di
L_d88f: push si
L_d890: sub_load di,di
L_d892: mov si,0xdb82
L_d895: jmp short L_d8ac
L_d897: mov ax,[si+0x2]
L_d89a: or ax,[si]
L_d89c: jz short L_d8a8
L_d89e: push word [si+0x2]
L_d8a1: push word [si]
L_d8a3: call crt_ffree
L_d8a6: pop bx
L_d8a7: pop bx
L_d8a8: add si,0x4
L_d8ab: inc di
L_d8ac: cmp [aspect_global_string_count],di
L_d8b0: jg short L_d897
L_d8b2: pop si
L_d8b3: pop di
L_d8b4: ret

aspect_prompt_script_name:
        push bp
L_d8b6: mov_load bp,sp
L_d8b8: sub sp,0x4
L_d8bb: push di
L_d8bc: push si
L_d8bd: mov word [help_context],0x26
L_d8c3: mov ax,0x32ee
L_d8c6: push ax
L_d8c7: call ui_window_save
L_d8ca: pop bx
L_d8cb: mov_load di,ax
L_d8cd: mov [bp-0x2],dx
L_d8d0: mov ax,0x499a
L_d8d3: push ax
L_d8d4: mov ax,0x4a70
L_d8d7: push ax
L_d8d8: push word [0x1f74]
L_d8dc: mov ax,0xa09
L_d8df: push ax
L_d8e0: call ui_printf
L_d8e3: add sp,0x8
L_d8e6: mov ax,0xc07
L_d8e9: push ax
L_d8ea: push word [0x1f74]
L_d8ee: mov ax,0x4a9e
L_d8f1: push ax
L_d8f2: call ui_write_string
L_d8f5: mov ax,0xc1f
L_d8f8: push ax
L_d8f9: push word [transfer_window]
L_d8fd: mov ax,0xce6a
L_d900: push ax
L_d901: sub_load ax,ax
L_d903: push ax
L_d904: mov ax,0x2a
L_d907: push ax
L_d908: mov ax,0x3f9c
L_d90b: push ax
L_d90c: call dial_edit_number
L_d90f: mov_load si,ax
L_d911: or_load si,si
L_d913: jnz short L_d91e
L_d915: mov ax,0x499b
L_d918: push ax
L_d919: call file_picker_choose
L_d91c: mov_load si,ax
L_d91e: push word [bp-0x2]
L_d921: push di
L_d922: mov ax,0x32ee
L_d925: push ax
L_d926: call ui_window_restore
L_d929: add sp,0x6
L_d92c: or_load si,si
L_d92e: jng short L_d935
L_d930: mov ax,0xce6a
L_d933: jmp short L_d937
L_d935: sub_load ax,ax
L_d937: pop si
L_d938: pop di
L_d939: mov_load sp,bp
L_d93b: pop bp
L_d93c: ret
; bytes REA does not decode as code
L_d93d: db 0x00,0x00,0x00
