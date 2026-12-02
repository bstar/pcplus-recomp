; Recovered PCPlus 2.01 overlay 12: ranges no named module covers yet.
; Not original source: an exact, editable re-expression of original PCPlus 2.01
; bytes (SHA-256 6401ccfddaf3aa5fe923ddeb5a76423b9216880dff6be2891e38ffcce8716904). Each SECTION holds one range at its original address;
; the flat output is the ranges concatenated. Calls between sections use labels;
; ext_XXXX are unnamed services outside every range.
BITS 16
CPU 8086
%define screen_set_cursor 0x1bbe
%define terminal_control_home 0x1f56
%define chat_scroll 0x2530
%define attribute_position_to_video 0x2b86
%define screen_cell_read_word 0x2c72
%define screen_cell_write_word 0x2cac
%define ui_status_message 0x3226
%define screen_viewport_enter 0x482a
%define screen_viewport_leave 0x4850
%define uart_header_byte 0x5ca0
%define erase_far_fill 0x63fa
%define keyboard_read 0x64fe
%define keyboard_peek 0x651a
%define text_fill_cells 0x6c20
%define cursor_shape_show 0x6dca
%define cursor_shape_hide 0x6e5a
%define ui_read_byte 0x6fa0
%define crt_sprintf 0x82b6
%define uart_transmit_byte 0xab0b
%define csi_erase_to_end 0xd8b6
%define terminal_attr_normal 0x1d32 ; DS global
%define attribute_current 0x1f70 ; DS global
%define screen_columns 0x3250 ; DS global
%define screen_viewport_active 0x3256 ; DS global
%define screen_right_column 0x3258 ; DS global
%define screen_bottom_row 0x334a ; DS global
%define screen_cursor_row 0x399c ; DS global
%define screen_cursor_column 0x399e ; DS global
%define snapshot_buffer_far 0x5dea ; DS global
%define screen_columns_2 0x7a72 ; DS global
%define screen_video_row_bytes 0x7a7a ; DS global
%define screen_viewport_enabled 0xcdfa ; DS global
%define screen_viewport_left 0xce2e ; DS global
%define menu_command_key 0xcffa ; DS global
%define screen_erase_attribute 0xd008 ; DS global
%include "encodings.inc"
%include "lift.inc"

SECTION rd73b start=0 vstart=0xd73b
L_d73b: nop

SECTION rd843 start=1 vstart=0xd843
L_d843: nop

SECTION rd8b5 start=2 vstart=0xd8b5
L_d8b5: nop

SECTION rda11 start=3 vstart=0xda11
; bytes REA does not decode as code
L_da11: db 0x90

terminal_clear_screen_home:
        push si
L_da13: sub_load ax,ax
L_da15: push ax
L_da16: sub_load cx,cx
L_da18: push cx
L_da19: mov ch,[screen_bottom_row]
L_da1d: sub_load cl,cl
L_da1f: or cx,[screen_right_column]
L_da23: push cx
L_da24: cmp [0x8ff6],ax
L_da28: jz short L_da30
L_da2a: mov si,[attribute_current]
L_da2e: jmp short L_da37
L_da30: mov al,[screen_erase_attribute]
L_da33: sub_load ah,ah
L_da35: mov_load si,ax
L_da37: push si
L_da38: call chat_scroll
L_da3b: mov ax,[0xceb0]
L_da3e: sub_load dx,dx
L_da40: call screen_set_cursor
L_da43: pop si
L_da44: ret
; bytes REA does not decode as code
L_da45: db 0x90

SECTION rdac5 start=56 vstart=0xdac5
L_dac5: nop

SECTION rdb10 start=57 vstart=0xdb10

terminal_send_char_at_cursor:
        mov ax,[screen_video_row_bytes]
L_db13: imul word [screen_cursor_row]
L_db17: mov cx,[screen_cursor_column]
L_db1b: shl cx,1
L_db1d: add_load ax,cx
L_db1f: push ax
L_db20: call ui_read_byte
L_db23: push ax
L_db24: call uart_transmit_byte
L_db27: ret

SECTION rdb5d start=81 vstart=0xdb5d
L_db5d: nop

SECTION rdc09 start=82 vstart=0xdc09
L_dc09: nop

SECTION rdc9d start=83 vstart=0xdc9d
; bytes REA does not decode as code
L_dc9d: db 0x90

screen_viewport_peek_right:
        push bp
L_dc9f: mov_load bp,sp
L_dca1: sub sp,0x32
L_dca4: cmp word [screen_viewport_enabled],0x0
L_dca9: jz short L_dcdc
L_dcab: call cursor_shape_hide
L_dcae: cmp word [screen_viewport_active],0x0
L_dcb3: jz short L_dcb8
L_dcb5: call screen_viewport_leave
L_dcb8: push word [0x325a]
L_dcbc: mov ax,[screen_viewport_left]
L_dcbf: inc ax
L_dcc0: push ax
L_dcc1: mov ax,0x4270
L_dcc4: push ax
L_dcc5: lea ax,[bp-0x32]
L_dcc8: push ax
L_dcc9: call crt_sprintf
L_dccc: add sp,0x8
L_dccf: lea ax,[bp-0x32]
L_dcd2: push ax
L_dcd3: call ui_status_message
L_dcd6: add sp,0x2
L_dcd9: call screen_viewport_peek_wait_restore
L_dcdc: mov_load sp,bp
L_dcde: pop bp
L_dcdf: ret

screen_viewport_peek_left:
        push bp
L_dce1: mov_load bp,sp
L_dce3: sub sp,0x32
L_dce6: cmp word [screen_viewport_enabled],0x0
L_dceb: jz short L_dd19
L_dced: call cursor_shape_hide
L_dcf0: cmp word [screen_viewport_active],0x0
L_dcf5: jnz short L_dcfa
L_dcf7: call screen_viewport_enter
L_dcfa: push word [screen_columns_2]
L_dcfe: mov ax,0x4292
L_dd01: push ax
L_dd02: lea ax,[bp-0x32]
L_dd05: push ax
L_dd06: call crt_sprintf
L_dd09: add sp,0x6
L_dd0c: lea ax,[bp-0x32]
L_dd0f: push ax
L_dd10: call ui_status_message
L_dd13: add sp,0x2
L_dd16: call screen_viewport_peek_wait_restore
L_dd19: mov_load sp,bp
L_dd1b: pop bp
L_dd1c: ret
; bytes REA does not decode as code
L_dd1d: db 0x90

screen_viewport_peek_wait_restore:
        push bp
L_dd1f: mov_load bp,sp
L_dd21: call keyboard_peek
L_dd24: mov [menu_command_key],ax
L_dd27: or_load ax,ax
L_dd29: jz short L_dd21
L_dd2b: sub ax,0x7300
L_dd2e: jz short L_dd42
L_dd30: sub ax,0xe0
L_dd33: jz short L_dd42
L_dd35: sub ax,strict word 0x20
L_dd38: jz short L_dd42
L_dd3a: sub ax,0xe0
L_dd3d: jz short L_dd42
L_dd3f: call keyboard_read
L_dd42: cmp word [screen_viewport_active],0x0
L_dd47: jz short L_dd4e
L_dd49: call screen_viewport_enter
L_dd4c: jmp short L_dd51
L_dd4e: call screen_viewport_leave
L_dd51: call cursor_shape_show
L_dd54: mov_load sp,bp
L_dd56: pop bp
L_dd57: ret

SECTION re0f8 start=270 vstart=0xe0f8

ansi_escape_line_attribute:
        push bp
L_e0f9: mov_load bp,sp
L_e0fb: sub sp,0x18
L_e0fe: push di
L_e0ff: push si
L_e100: call uart_header_byte
L_e103: mov [bp-0x6],ax
L_e106: cmp ax,strict word 0x38
L_e109: jnz short L_e150
L_e10b: sub_load si,si
L_e10d: mov di,[terminal_attr_normal]
L_e111: or di,0x4500
L_e115: call terminal_control_home
L_e118: mov [bp-0x2],di
L_e11b: push di
L_e11c: push si
L_e11d: push word [screen_columns]
L_e121: call text_fill_cells
L_e124: add si,[screen_video_row_bytes]
L_e128: cmp si,[0x7a7c]
L_e12c: jl short L_e11b
L_e12e: cmp word [screen_viewport_enabled],0x0
L_e133: jnz short L_e138
L_e135: jmp near L_e2f2
L_e138: push word [snapshot_buffer_far+2]
L_e13c: push word [snapshot_buffer_far]
L_e140: push di
L_e141: mov ax,[0xce02]
L_e144: shr ax,1
L_e146: push ax
L_e147: call erase_far_fill
L_e14a: pop si
L_e14b: pop di
L_e14c: mov_load sp,bp
L_e14e: pop bp
L_e14f: ret
L_e150: cmp ax,strict word 0x33
L_e153: jnl short L_e158
L_e155: jmp near L_e2f2
L_e158: cmp ax,strict word 0x36
L_e15b: jng short L_e160
L_e15d: jmp near L_e2f2
L_e160: sub_load si,si
L_e162: mov [0x3342],si
L_e166: mov ax,[screen_cursor_column]
L_e169: mov [bp-0x4],ax
L_e16c: mov ax,[screen_cursor_row]
L_e16f: mov [bp-0x8],ax
L_e172: mov [bp-0xe],ax
L_e175: mov [bp-0x16],ax
L_e178: mov ax,[bp-0x6]
L_e17b: sub ax,strict word 0x33
L_e17e: jz short L_e198
L_e180: dec ax
L_e181: jnz short L_e186
L_e183: jmp near L_e214
L_e186: dec ax
L_e187: jnz short L_e18c
L_e189: jmp near L_e238
L_e18c: dec ax
L_e18d: jz short L_e198
L_e18f: mov [bp-0x2],si
L_e192: mov di,[bp-0x2]
L_e195: jmp near L_e2ad
L_e198: mov word [0x3260],0x1
L_e19e: mov [bp-0x2],si
L_e1a1: mov bx,[screen_cursor_row]
L_e1a5: test byte [bx-0x307a],0x40
L_e1aa: jnz short L_e192
L_e1ac: mov word [bp-0x2],0x1
L_e1b1: mov ax,[screen_right_column]
L_e1b4: shr ax,1
L_e1b6: mov_load si,ax
L_e1b8: mov [bp-0x14],ax
L_e1bb: mov ax,[screen_right_column]
L_e1be: mov [bp-0xc],ax
L_e1c1: lea ax,[bp-0x18]
L_e1c4: push ax
L_e1c5: call attribute_position_to_video
L_e1c8: lea ax,[bp-0x10]
L_e1cb: push ax
L_e1cc: call attribute_position_to_video
L_e1cf: or_load si,si
L_e1d1: jl short L_e192
L_e1d3: lea ax,[bp-0x18]
L_e1d6: push ax
L_e1d7: call screen_cell_read_word
L_e1da: push ax
L_e1db: lea cx,[bp-0x10]
L_e1de: push cx
L_e1df: mov_load di,ax
L_e1e1: call screen_cell_write_word
L_e1e4: dec word [bp-0xc]
L_e1e7: lea ax,[bp-0x10]
L_e1ea: push ax
L_e1eb: call attribute_position_to_video
L_e1ee: mov_load ax,di
L_e1f0: mov ah,0x20
L_e1f2: push ax
L_e1f3: lea ax,[bp-0x10]
L_e1f6: push ax
L_e1f7: call screen_cell_write_word
L_e1fa: dec word [bp-0x14]
L_e1fd: dec word [bp-0xc]
L_e200: lea ax,[bp-0x18]
L_e203: push ax
L_e204: call attribute_position_to_video
L_e207: lea ax,[bp-0x10]
L_e20a: push ax
L_e20b: call attribute_position_to_video
L_e20e: dec si
L_e20f: jns short L_e1d3
L_e211: jmp near L_e192
L_e214: mov di,0x1
L_e217: mov [0x3260],di
L_e21b: sub_load ax,ax
L_e21d: push ax
L_e21e: mov ah,[screen_cursor_row]
L_e222: sub_load al,al
L_e224: push ax
L_e225: mov cl,[screen_right_column]
L_e229: sub_load ch,ch
L_e22b: or_load ax,cx
L_e22d: push ax
L_e22e: push word [attribute_current]
L_e232: call chat_scroll
L_e235: jmp short L_e2ad
; bytes REA does not decode as code
L_e237: db 0x90
L_e238: mov [bp-0x2],si
L_e23b: mov bx,[screen_cursor_row]
L_e23f: test byte [bx-0x307a],0x40
L_e244: jnz short L_e249
L_e246: jmp near L_e192
L_e249: mov di,0xffff
L_e24c: mov word [bp-0x14],0x1
L_e251: mov [bp-0xc],si
L_e254: lea ax,[bp-0x18]
L_e257: push ax
L_e258: call attribute_position_to_video
L_e25b: lea ax,[bp-0x10]
L_e25e: push ax
L_e25f: call attribute_position_to_video
L_e262: mov ax,[bp-0x14]
L_e265: cmp [screen_right_column],ax
L_e269: jc short L_e29b
L_e26b: mov [bp-0x2],di
L_e26e: lea ax,[bp-0x18]
L_e271: push ax
L_e272: call screen_cell_read_word
L_e275: push ax
L_e276: lea ax,[bp-0x10]
L_e279: push ax
L_e27a: call screen_cell_write_word
L_e27d: add word [bp-0x14],0x2
L_e281: inc word [bp-0xc]
L_e284: lea ax,[bp-0x18]
L_e287: push ax
L_e288: call attribute_position_to_video
L_e28b: lea ax,[bp-0x10]
L_e28e: push ax
L_e28f: call attribute_position_to_video
L_e292: mov ax,[bp-0x14]
L_e295: cmp [screen_right_column],ax
L_e299: jnc short L_e26e
L_e29b: mov dx,[0x325a]
L_e29f: shr dx,1
L_e2a1: mov ax,[screen_cursor_row]
L_e2a4: call screen_set_cursor
L_e2a7: sub_load ax,ax
L_e2a9: push ax
L_e2aa: call csi_erase_to_end
L_e2ad: or_load di,di
L_e2af: jz short L_e2dd
L_e2b1: or_load di,di
L_e2b3: jng short L_e2d0
L_e2b5: mov ax,[screen_right_column]
L_e2b8: dec ax
L_e2b9: shl word [bp-0x4],1
L_e2bc: cmp ax,[bp-0x4]
L_e2bf: jnc short L_e2ca
L_e2c1: mov ax,[screen_right_column]
L_e2c4: dec ax
L_e2c5: mov_load di,ax
L_e2c7: jmp short L_e2d5
; bytes REA does not decode as code
L_e2c9: db 0x90
L_e2ca: mov di,[bp-0x4]
L_e2cd: jmp short L_e2d5
; bytes REA does not decode as code
L_e2cf: db 0x90
L_e2d0: mov di,[bp-0x4]
L_e2d3: shr di,1
L_e2d5: mov_load dx,di
L_e2d7: mov ax,[bp-0x8]
L_e2da: call screen_set_cursor
L_e2dd: mov bx,[screen_cursor_row]
L_e2e1: mov al,[bx-0x307a]
L_e2e5: and al,0xbc
L_e2e7: mov si,[bp-0x6]
L_e2ea: or al,[si+0x74eb]
L_e2ee: mov [bx-0x307a],al
L_e2f2: pop si
L_e2f3: pop di
L_e2f4: mov_load sp,bp
L_e2f6: pop bp
L_e2f7: ret

SECTION re3c9 start=782 vstart=0xe3c9
L_e3c9: nop

SECTION re4a1 start=783 vstart=0xe4a1
L_e4a1: nop

SECTION rec94 start=784 vstart=0xec94

ansi_escape_skip_dcs:
        push si
L_ec95: call uart_header_byte
L_ec98: mov_load si,ax
L_ec9a: cmp si,0x9c
L_ec9e: jz short L_ecb5
L_eca0: cmp si,0x1b
L_eca3: jz short L_ecb5
L_eca5: cmp si,0xffffffffffffffff
L_eca8: jz short L_ecb5
L_ecaa: call uart_header_byte
L_ecad: mov_load si,ax
L_ecaf: cmp si,0x9c
L_ecb3: jnz short L_eca0
L_ecb5: cmp si,0x1b
L_ecb8: jnz short L_ecc4
L_ecba: call uart_header_byte
L_ecbd: mov_load si,ax
L_ecbf: cmp si,0x5c
L_ecc2: jnz short L_ec9a
L_ecc4: pop si
L_ecc5: ret
L_ecc6: add [bx+si],al
L_ecc8: add [bx+si],al
L_ecca: add [bx+si],al
L_eccc: add [bx+si],al
L_ecce: add [bx+si],al
