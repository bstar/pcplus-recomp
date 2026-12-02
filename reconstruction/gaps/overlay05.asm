; Recovered PCPlus 2.01 overlay 5: ranges no named module covers yet.
; Not original source: an exact, editable re-expression of original PCPlus 2.01
; bytes (SHA-256 6401ccfddaf3aa5fe923ddeb5a76423b9216880dff6be2891e38ffcce8716904). Each SECTION holds one range at its original address;
; the flat output is the ranges concatenated. Calls between sections use labels;
; ext_XXXX are unnamed services outside every range.
BITS 16
CPU 8086
%define dial_seconds 0x3323
%define ui_window_save 0x3fc7
%define ui_window_restore 0x4015
%define keyboard_read 0x64fe
%define keyboard_poll 0x6530
%define aspect_console_wait_second 0x6bb6
%define ui_write_string 0x6bf0
%define cursor_shape_show 0x6dca
%define screen_cursor_pack 0x6e66
%define erase_scroll_up 0x6edc
%define ui_printf 0x75e8
%define dial_edit_number 0x7880
%define crt_outp 0x82a8
%define crt_itoa 0x8e6c
%define uart_transmit_byte 0xab0b
%define dial_parse_selection_list 0xe423
%define dial_build_manual_record 0xe556
%define dial_selection_loop 0xe5e3
%define dial_redial_pause 0x1b90 ; DS global
%define dial_drop_dtr 0x1b94 ; DS global
%define dial_cancel_char 0x1b96 ; DS global
%define dial_queue 0x70b4 ; DS global
%define uart_mcr_port 0x8ff4 ; DS global
%include "encodings.inc"
%include "lift.inc"

SECTION re3b0 start=0 vstart=0xe3b0

dial_manual_number:
        push bp
L_e3b1: mov_load bp,sp
L_e3b3: sub sp,0x3c
L_e3b6: push di
L_e3b7: push si
L_e3b8: mov ax,0x6fde
L_e3bb: push ax
L_e3bc: call ui_window_save
L_e3bf: pop bx
L_e3c0: mov_load di,ax
L_e3c2: mov [bp-0x2],dx
L_e3c5: mov ax,0xe03
L_e3c8: push ax
L_e3c9: push word [0x1f78]
L_e3cd: mov ax,0x6996
L_e3d0: push ax
L_e3d1: call ui_write_string
L_e3d4: mov ax,0xf15
L_e3d7: push ax
L_e3d8: push word [0x1f78]
L_e3dc: mov ax,0x69a8
L_e3df: push ax
L_e3e0: call ui_write_string
L_e3e3: mov ax,0xe15
L_e3e6: push ax
L_e3e7: push word [0x1f7a]
L_e3eb: lea ax,[bp-0x3c]
L_e3ee: push ax
L_e3ef: sub_load ax,ax
L_e3f1: push ax
L_e3f2: mov ax,0x37
L_e3f5: push ax
L_e3f6: mov ax,0x3f9c
L_e3f9: push ax
L_e3fa: call dial_edit_number
L_e3fd: mov_load si,ax
L_e3ff: push word [bp-0x2]
L_e402: push di
L_e403: mov ax,0x6fde
L_e406: push ax
L_e407: call ui_window_restore
L_e40a: add sp,0x6
L_e40d: inc si
L_e40e: jnz short L_e415
L_e410: mov ax,0xffff
L_e413: jmp short L_e41d
L_e415: lea ax,[bp-0x3c]
L_e418: push ax
L_e419: call dial_parse_selection_list
L_e41c: pop bx
L_e41d: pop si
L_e41e: pop di
L_e41f: mov_load sp,bp
L_e421: pop bp
L_e422: ret

SECTION re48e start=115 vstart=0xe48e

dial_queue_from_marked:
        push di
L_e48f: push si
L_e490: call dial_queue_clear
L_e493: mov di,0x1
L_e496: mov si,0x70b4
L_e499: jmp short L_e4bc
L_e49b: cmp si,0x711d
L_e49f: jnc short L_e4c2
L_e4a1: cmp byte [di-0x1a82],0x0
L_e4a6: jz short L_e4bb
L_e4a8: mov ax,0xa
L_e4ab: push ax
L_e4ac: push si
L_e4ad: push di
L_e4ae: call crt_itoa
L_e4b1: add sp,0x6
L_e4b4: mov byte [si+0x6],0x0
L_e4b8: add si,0x7
L_e4bb: inc di
L_e4bc: cmp di,0xc9
L_e4c0: jl short L_e49b
L_e4c2: call dial_selection_loop
L_e4c5: pop si
L_e4c6: pop di
L_e4c7: ret

dial_queue_single_entry:
        push bp
L_e4c9: mov_load bp,sp
L_e4cb: call dial_queue_clear
L_e4ce: mov ax,0xa
L_e4d1: push ax
L_e4d2: mov ax,0x70b4
L_e4d5: push ax
L_e4d6: push word [bp+0x4]
L_e4d9: call crt_itoa
L_e4dc: mov_load sp,bp
L_e4de: mov byte [dial_queue+6],0x0
L_e4e3: call dial_selection_loop
L_e4e6: mov_load sp,bp
L_e4e8: pop bp
L_e4e9: ret

dial_prompt_entry_list:
        push bp
L_e4eb: mov_load bp,sp
L_e4ed: sub sp,0x4
L_e4f0: push di
L_e4f1: push si
L_e4f2: mov ax,0x6fd4
L_e4f5: push ax
L_e4f6: call ui_window_save
L_e4f9: pop bx
L_e4fa: mov_load di,ax
L_e4fc: mov [bp-0x2],dx
L_e4ff: mov ax,0xe03
L_e502: push ax
L_e503: push word [0x1f78]
L_e507: mov ax,0x69d4
L_e50a: push ax
L_e50b: call ui_write_string
L_e50e: mov ax,0xe13
L_e511: push ax
L_e512: push word [0x1f7a]
L_e516: mov ax,0xe6d2
L_e519: push ax
L_e51a: push ax
L_e51b: mov ax,0x14
L_e51e: push ax
L_e51f: mov ax,0x3f9c
L_e522: push ax
L_e523: call dial_edit_number
L_e526: mov_load si,ax
L_e528: push word [bp-0x2]
L_e52b: push di
L_e52c: mov ax,0x6fd4
L_e52f: push ax
L_e530: call ui_window_restore
L_e533: add sp,0x6
L_e536: cmp si,0xffffffffffffffff
L_e539: jz short L_e54d
L_e53b: or_load si,si
L_e53d: jz short L_e54d
L_e53f: sub_load ax,ax
L_e541: push ax
L_e542: mov ax,0xe6d2
L_e545: push ax
L_e546: call dial_build_manual_record
L_e549: pop bx
L_e54a: pop bx
L_e54b: jmp short L_e550
L_e54d: mov ax,0xffff
L_e550: pop si
L_e551: pop di
L_e552: mov_load sp,bp
L_e554: pop bp
L_e555: ret

SECTION reaed start=315 vstart=0xeaed

dial_draw_status_window:
        push bp
L_eaee: mov_load bp,sp
L_eaf0: sub_load ax,ax
L_eaf2: push ax
L_eaf3: push word [0xe470]
L_eaf7: push word [0xe472]
L_eafb: push word [0x1f78]
L_eaff: call erase_scroll_up
L_eb02: cmp word [bp+0x4],0x0
L_eb06: jz short L_eb2c
L_eb08: push word [0xe474]
L_eb0c: push word [0x1f78]
L_eb10: mov ax,0x6a28
L_eb13: push ax
L_eb14: call ui_write_string
L_eb17: push word [0xe476]
L_eb1b: push word [0x1f7a]
L_eb1f: mov ax,0x6a4e
L_eb22: push ax
L_eb23: call ui_write_string
L_eb26: push word [0xe47a]
L_eb2a: jmp short L_eb6c
L_eb2c: push word [0xe474]
L_eb30: push word [0x1f78]
L_eb34: mov ax,0x6a58
L_eb37: push ax
L_eb38: call ui_write_string
L_eb3b: push word [0xe476]
L_eb3f: push word [0x1f7a]
L_eb43: mov ax,0x6a4e
L_eb46: push ax
L_eb47: call ui_write_string
L_eb4a: push word [0xe478]
L_eb4e: push word [0x1f7a]
L_eb52: mov ax,0x6aa4
L_eb55: push ax
L_eb56: call ui_write_string
L_eb59: push word [0xe47c]
L_eb5d: push word [0x1f7a]
L_eb61: mov ax,0x6aa8
L_eb64: push ax
L_eb65: call ui_write_string
L_eb68: push word [0xe47e]
L_eb6c: push word [0x1f7a]
L_eb70: mov ax,0x6a54
L_eb73: push ax
L_eb74: call ui_write_string
L_eb77: push word [0xe480]
L_eb7b: mov ax,0xb
L_eb7e: push ax
L_eb7f: call screen_cursor_pack
L_eb82: call cursor_shape_show
L_eb85: mov_load sp,bp
L_eb87: pop bp
L_eb88: ret

dial_wait_redial_pause:
        push bp
L_eb8a: mov_load bp,sp
L_eb8c: push di
L_eb8d: push si
L_eb8e: mov ax,0x6aac
L_eb91: push ax
L_eb92: mov ax,0x667c
L_eb95: push ax
L_eb96: push word [0x1f7a]
L_eb9a: push word [0xe6c8]
L_eb9e: call ui_printf
L_eba1: add sp,0x8
L_eba4: push word [0xe46e]
L_eba8: push word [0x1f7a]
L_ebac: mov ax,0x712a
L_ebaf: push ax
L_ebb0: call ui_write_string
L_ebb3: mov ax,0x1
L_ebb6: push ax
L_ebb7: call dial_draw_status_window
L_ebba: pop bx
L_ebbb: call dial_abort_modem_attempt
L_ebbe: call dial_seconds
L_ebc1: mov_load di,ax
L_ebc3: sub_load si,si
L_ebc5: call dial_seconds
L_ebc8: cmp_load ax,di
L_ebca: jz short L_ebeb
L_ebcc: call dial_seconds
L_ebcf: mov_load di,ax
L_ebd1: inc si
L_ebd2: cmp [dial_redial_pause],si
L_ebd6: jl short L_ec06
L_ebd8: push si
L_ebd9: mov ax,0x6626
L_ebdc: push ax
L_ebdd: push word [0x1f7a]
L_ebe1: push word [0xe46e]
L_ebe5: call ui_printf
L_ebe8: add sp,0x8
L_ebeb: call keyboard_poll
L_ebee: or_load ax,ax
L_ebf0: jz short L_ebc5
L_ebf2: call keyboard_read
L_ebf5: sub ax,strict word 0x1b
L_ebf8: jz short L_ec01
L_ebfa: sub ax,strict word 0x5
L_ebfd: jz short L_ec06
L_ebff: jmp short L_ebc5
L_ec01: mov ax,0x1b
L_ec04: jmp short L_ec08
L_ec06: sub_load ax,ax
L_ec08: pop si
L_ec09: pop di
L_ec0a: mov_load sp,bp
L_ec0c: pop bp
L_ec0d: ret

dial_abort_modem_attempt:
        cmp byte [dial_cancel_char],0x0
L_ec13: jz short L_ec1d
L_ec15: mov al,[dial_cancel_char]
L_ec18: cbw
L_ec19: push ax
L_ec1a: call uart_transmit_byte
L_ec1d: cmp word [dial_drop_dtr],0x0
L_ec22: jz short L_ec31
L_ec24: mov ax,0xa
L_ec27: push ax
L_ec28: push word [uart_mcr_port]
L_ec2c: call crt_outp
L_ec2f: pop bx
L_ec30: pop bx
L_ec31: call aspect_console_wait_second
L_ec34: cmp word [dial_drop_dtr],0x0
L_ec39: jz short L_ec48
L_ec3b: mov ax,0xb
L_ec3e: push ax
L_ec3f: push word [uart_mcr_port]
L_ec43: call crt_outp
L_ec46: pop bx
L_ec47: pop bx
L_ec48: ret

dial_queue_clear:
        push si
L_ec4a: mov si,0x70b4
L_ec4d: jmp short L_ec59
L_ec4f: mov byte [si],0x0
L_ec52: mov byte [si+0x6],0x1
L_ec56: add si,0x7
L_ec59: cmp si,0x711d
L_ec5d: jc short L_ec4f
L_ec5f: pop si
L_ec60: ret

SECTION redf1 start=687 vstart=0xedf1
; bytes REA does not decode as code
L_edf1: db 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
