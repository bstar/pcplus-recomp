; Recovered PCPlus 2.01 overlay 19: ranges no named module covers yet.
; Not original source: an exact, editable re-expression of original PCPlus 2.01
; bytes (SHA-256 6401ccfddaf3aa5fe923ddeb5a76423b9216880dff6be2891e38ffcce8716904). Each SECTION holds one range at its original address;
; the flat output is the ranges concatenated. Calls between sections use labels;
; ext_XXXX are unnamed services outside every range.
BITS 16
CPU 8086
%define directory_dial_reconfigure 0x03a7
%define csi_reset_terminal 0x20a4
%define terminal_reset_cursor_default 0x2518
%define ext_280a 0x280a
%define program_service_2eaa 0x2eaa
%define ext_35d7 0x35d7
%define ext_3608 0x3608
%define terminal_reset_underline_default 0x40c9
%define terminal_reset_underline_configured 0x40df
%define keyboard_service_46ba 0x46ba
%define aspect_console_decode 0x4934
%define aspect_dispatch_read 0x4cb4
%define aspect_string_error 0x4efb
%define display_geometry 0x6d1a
%define ext_78a2 0x78a2
%define crt_strcpy 0x8268
%define crt_memmove 0x85b4
%define crt_strlen 0x8d18
%define line_port_quiesce 0xadba
%define ext_dc48 0xdc48
%define ext_dcc1 0xdcc1
%define ext_dd68 0xdd68
%define ext_dda7 0xdda7
%define ext_dde3 0xdde3
%define ext_ddee 0xddee
%define ext_ddf9 0xddf9
%define ext_de11 0xde11
%define ext_de3a 0xde3a
%define ext_de92 0xde92
%define ext_df04 0xdf04
%define ext_e0cc 0xe0cc
%define ext_e0e4 0xe0e4
%define ext_e6bb 0xe6bb
%define ext_e6dd 0xe6dd
%define ext_e72a 0xe72a
%define ext_e772 0xe772
%define ext_e798 0xe798
%define ext_eee2 0xeee2
%define transfer_flow_gate 0x1d1e ; DS global
%define transfer_protocol 0x3996 ; DS global
%include "encodings.inc"
%include "lift.inc"

SECTION re672 start=0 vstart=0xe672

fn_e672:
        call aspect_dispatch_read
L_e675: mov_load bx,ax
L_e677: shl bx,1
L_e679: call word near [bx+0x4e74]
L_e67d: ret

fn_e67e:
        call aspect_dispatch_read
L_e681: mov_load bx,ax
L_e683: shl bx,1
L_e685: call word near [bx+0x4e46]
L_e689: ret

fn_e68a:
        call aspect_dispatch_read
L_e68d: mov_load bx,ax
L_e68f: shl bx,1
L_e691: call word near [bx+0x4e8c]
L_e695: ret

fn_e696:
        push si
L_e697: call aspect_dispatch_read
L_e69a: mov_load si,ax
L_e69c: cmp si,0xb
L_e69f: jnl short L_e6a7
L_e6a1: push si
L_e6a2: call ext_eee2
L_e6a5: pop si
L_e6a6: ret
L_e6a7: shl si,1
L_e6a9: call word near [si+0x4e44]
L_e6ad: pop si
L_e6ae: ret

fn_e6af:
        call aspect_dispatch_read
L_e6b2: mov_load bx,ax
L_e6b4: shl bx,1
L_e6b6: call word near [bx+0x4ea0]
L_e6ba: ret

SECTION re6dd start=73 vstart=0xe6dd

fn_e6dd:
        push bp
L_e6de: mov_load bp,sp
L_e6e0: push di
L_e6e1: push si
L_e6e2: mov si,[bp+0x6]
L_e6e5: push si
L_e6e6: push word [bp+0x4]
L_e6e9: call fn_e72a
L_e6ec: cmp word [0xe38e],0x0
L_e6f1: jnz short L_e722
L_e6f3: push si
L_e6f4: call crt_strlen
L_e6f7: pop bx
L_e6f8: mov_load di,ax
L_e6fa: or_load di,di
L_e6fc: jz short L_e722
L_e6fe: mov ax,[bp+0x4]
L_e701: dec ax
L_e702: cmp_load ax,di
L_e704: jna short L_e722
L_e706: lea ax,[di-0x1]
L_e709: add_load si,ax
L_e70b: cmp byte [si],0x5c
L_e70e: jz short L_e722
L_e710: cmp byte [si],0x3a
L_e713: jz short L_e722
L_e715: mov ax,0x77ca
L_e718: push ax
L_e719: lea ax,[si+0x1]
L_e71c: push ax
L_e71d: call crt_strcpy
L_e720: pop bx
L_e721: pop bx
L_e722: pop si
L_e723: pop di
L_e724: mov_load sp,bp
L_e726: pop bp
L_e727: ret word 0x4

fn_e72a:
        push bp
L_e72b: mov_load bp,sp
L_e72d: push di
L_e72e: push si
L_e72f: cmp word [0xe38e],0x0
L_e734: jnz short L_e764
L_e736: call ext_df04
L_e739: mov_load di,ax
L_e73b: push di
L_e73c: call crt_strlen
L_e73f: pop bx
L_e740: cmp ax,[bp+0x4]
L_e743: jna short L_e74c
L_e745: mov ax,0x3
L_e748: push ax
L_e749: call aspect_string_error
L_e74c: push word [bp+0x4]
L_e74f: push di
L_e750: push word [bp+0x6]
L_e753: call crt_memmove
L_e756: add sp,0x6
L_e759: mov bx,[bp+0x4]
L_e75c: mov si,[bp+0x6]
L_e75f: mov byte [bx+si],0x0
L_e762: jmp short L_e76a
L_e764: push word [bp+0x6]
L_e767: call ext_e0cc
L_e76a: pop si
L_e76b: pop di
L_e76c: mov_load sp,bp
L_e76e: pop bp
L_e76f: ret word 0x4

fn_e772:
        push bp
L_e773: mov_load bp,sp
L_e775: mov ax,0x9
L_e778: imul word [bp+0x4]
L_e77b: add ax,0x1fbc
L_e77e: push ax
L_e77f: mov ax,0x8
L_e782: push ax
L_e783: call fn_e72a
L_e786: mov ax,[bp+0x4]
L_e789: shl ax,1
L_e78b: add ax,0x2038
L_e78e: push ax
L_e78f: call ext_e6bb
L_e792: mov_load sp,bp
L_e794: pop bp
L_e795: ret word 0x2

fn_e798:
        push bp
L_e799: mov_load bp,sp
L_e79b: cmp word [0xe38e],0x0
L_e7a0: jnz short L_e7c0
L_e7a2: mov ax,0x1
L_e7a5: push ax
L_e7a6: mov ax,0x3e7
L_e7a9: push ax
L_e7aa: call ext_dd68
L_e7ad: mov bx,[bp+0x4]
L_e7b0: mov [bx],ax
L_e7b2: mov ax,[0x2068]
L_e7b5: mov [0x7a50],ax
L_e7b8: mov ax,[0x206a]
L_e7bb: mov [0x7a52],ax
L_e7be: jmp short L_e7c8
L_e7c0: mov bx,[bp+0x4]
L_e7c3: push word [bx]
L_e7c5: call ext_de3a
L_e7c8: mov_load sp,bp
L_e7ca: pop bp
L_e7cb: ret word 0x2

fn_e7ce:
        mov ax,0x2040
L_e7d1: push ax
L_e7d2: call ext_e6bb
L_e7d5: ret

fn_e7d6:
        mov ax,0x1d40
L_e7d9: push ax
L_e7da: call ext_e6bb
L_e7dd: ret

fn_e7de:
        mov ax,0x1d30
L_e7e1: push ax
L_e7e2: call ext_e6bb
L_e7e5: ret

fn_e7e6:
        mov ax,0xe384
L_e7e9: push ax
L_e7ea: call ext_e6bb
L_e7ed: ret

fn_e7ee:
        cmp word [0xe38e],0x0
L_e7f3: jnz short L_e800
L_e7f5: mov ax,0x4
L_e7f8: push ax
L_e7f9: call ext_dda7
L_e7fc: mov [0x1d42],ax
L_e7ff: ret
L_e800: push word [0x1d42]
L_e804: call ext_de3a
L_e807: ret

fn_e808:
        cmp word [0xe38e],0x0
L_e80d: jnz short L_e816
L_e80f: call aspect_dispatch_read
L_e812: mov [0x1d26],al
L_e815: ret
L_e816: mov al,[0x1d26]
L_e819: cbw
L_e81a: push ax
L_e81b: call ext_de3a
L_e81e: ret

fn_e81f:
        push bp
L_e820: mov_load bp,sp
L_e822: sub sp,0x4
L_e825: push di
L_e826: push si
L_e827: cmp word [0xe38e],0x0
L_e82c: jnz short L_e875
L_e82e: call ext_dcc1
L_e831: mov [bp-0x4],ax
L_e834: mov [bp-0x2],dx
L_e837: sub_load di,di
L_e839: mov si,0x3270
L_e83c: jmp short L_e851
L_e83e: mov ax,[si]
L_e840: mov dx,[si+0x2]
L_e843: cmp [bp-0x4],ax
L_e846: jnz short L_e84d
L_e848: cmp [bp-0x2],dx
L_e84b: jz short L_e857
L_e84d: add si,0x4
L_e850: inc di
L_e851: cmp si,0x3294
L_e855: jc short L_e83e
L_e857: cmp di,0x9
L_e85a: jnl short L_e865
L_e85c: mov [0x1b86],di
L_e860: call directory_dial_reconfigure
L_e863: jmp short L_e88f
L_e865: cmp word [0xe37c],0x0
L_e86a: jz short L_e88f
L_e86c: mov ax,0x1
L_e86f: push ax
L_e870: call aspect_string_error
L_e873: jmp short L_e88f
L_e875: call ext_de92
L_e878: mov_load si,ax
L_e87a: mov bx,[0x1b86]
L_e87e: shl bx,1
L_e880: shl bx,1
L_e882: mov ax,[bx+0x3270]
L_e886: mov dx,[bx+0x3272]
L_e88a: mov [si],ax
L_e88c: mov [si+0x2],dx
L_e88f: pop si
L_e890: pop di
L_e891: mov_load sp,bp
L_e893: pop bp
L_e894: ret

fn_e895:
        mov ax,0x1d48
L_e898: push ax
L_e899: call ext_e6bb
L_e89c: cmp word [0xe38e],0x0
L_e8a1: jnz short L_e8a6
L_e8a3: call terminal_reset_cursor_default
L_e8a6: ret

SECTION re8bd start=531 vstart=0xe8bd

fn_e8bd:
        mov ax,0x1d6a
L_e8c0: push ax
L_e8c1: call ext_e6bb
L_e8c4: ret

fn_e8c5:
        mov ax,0x206c
L_e8c8: push ax
L_e8c9: call ext_e6bb
L_e8cc: ret

fn_e8cd:
        cmp word [0xe38e],0x0
L_e8d2: jnz short L_e8db
L_e8d4: call aspect_dispatch_read
L_e8d7: mov [0x1d76],al
L_e8da: ret
L_e8db: mov al,[0x1d76]
L_e8de: cbw
L_e8df: push ax
L_e8e0: call ext_de3a
L_e8e3: ret

fn_e8e4:
        cmp word [0xe38e],0x0
L_e8e9: jnz short L_e8f2
L_e8eb: call ext_dde3
L_e8ee: mov [0x206e],ax
L_e8f1: ret
L_e8f2: push word [0x206e]
L_e8f6: call ext_de3a
L_e8f9: ret

fn_e8fa:
        cmp word [0xe38e],0x0
L_e8ff: jnz short L_e914
L_e901: call aspect_dispatch_read
L_e904: cmp ax,strict word 0x2
L_e907: jnz short L_e90e
L_e909: mov ax,0x1
L_e90c: jmp short L_e910
L_e90e: sub_load ax,ax
L_e910: mov [0x1d24],ax
L_e913: ret
L_e914: push word [0x1d24]
L_e918: call ext_de3a
L_e91b: ret

fn_e91c:
        cmp word [0xe38e],0x0
L_e921: jnz short L_e935
L_e923: mov ax,0x7
L_e926: push ax
L_e927: mov ax,0x8
L_e92a: push ax
L_e92b: call ext_dd68
L_e92e: mov [0x1b8c],ax
L_e931: call directory_dial_reconfigure
L_e934: ret
L_e935: push word [0x1b8c]
L_e939: call ext_de3a
L_e93c: ret

fn_e93d:
        cmp word [0xe38e],0x0
L_e942: jnz short L_e94b
L_e944: call ext_de11
L_e947: mov [0xe386],ax
L_e94a: ret
L_e94b: push word [0xe386]
L_e94f: call ext_de3a
L_e952: ret

SECTION re95b start=681 vstart=0xe95b

fn_e95b:
        mov ax,0x1ea0
L_e95e: push ax
L_e95f: mov ax,0x40
L_e962: push ax
L_e963: call ext_e6dd
L_e966: ret

fn_e967:
        mov ax,0x2007
L_e96a: push ax
L_e96b: mov ax,0xf
L_e96e: push ax
L_e96f: call ext_e72a
L_e972: ret

fn_e973:
        mov ax,0x2017
L_e976: push ax
L_e977: mov ax,0xf
L_e97a: push ax
L_e97b: call ext_e72a
L_e97e: ret

fn_e97f:
        mov ax,0x2027
L_e982: push ax
L_e983: mov ax,0xf
L_e986: push ax
L_e987: call ext_e72a
L_e98a: ret

fn_e98b:
        mov ax,0x1d72
L_e98e: push ax
L_e98f: call ext_e6bb
L_e992: ret

SECTION re99b start=737 vstart=0xe99b

fn_e99b:
        mov ax,0x1f22
L_e99e: push ax
L_e99f: mov ax,0x40
L_e9a2: push ax
L_e9a3: call ext_e72a
L_e9a6: ret

fn_e9a7:
        mov ax,0x1d18
L_e9aa: push ax
L_e9ab: call ext_e6bb
L_e9ae: cmp word [0xe38e],0x0
L_e9b3: jnz short L_e9bd
L_e9b5: mov ax,0x1
L_e9b8: push ax
L_e9b9: call csi_reset_terminal
L_e9bc: pop bx
L_e9bd: ret

fn_e9be:
        mov ax,0x1d2a
L_e9c1: push ax
L_e9c2: call ext_e6bb
L_e9c5: ret

fn_e9c6:
        mov ax,0x1d5e
L_e9c9: push ax
L_e9ca: call ext_e6bb
L_e9cd: ret

fn_e9ce:
        mov ax,0x1d3c
L_e9d1: push ax
L_e9d2: call ext_e6bb
L_e9d5: cmp word [0xe38e],0x0
L_e9da: jnz short L_e9e2
L_e9dc: mov ax,[0x1d3c]
L_e9df: mov [0x7a94],ax
L_e9e2: ret

fn_e9e3:
        sub_load ax,ax
L_e9e5: push ax
L_e9e6: call ext_e772
L_e9e9: ret

fn_e9ea:
        mov ax,0x1
L_e9ed: push ax
L_e9ee: call ext_e772
L_e9f1: ret

fn_e9f2:
        mov ax,0x2
L_e9f5: push ax
L_e9f6: call ext_e772
L_e9f9: ret

fn_e9fa:
        mov ax,0x1d60
L_e9fd: push ax
L_e9fe: call ext_e6bb
L_ea01: cmp word [0xe38e],0x0
L_ea06: jnz short L_ea13
L_ea08: cmp word [0x1d60],0x1
L_ea0d: sbb_load ax,ax
L_ea0f: push ax
L_ea10: call ext_78a2
L_ea13: ret

SECTION rea24 start=858 vstart=0xea24

fn_ea24:
        mov ax,0x1d6c
L_ea27: push ax
L_ea28: call ext_e6bb
L_ea2b: ret

fn_ea2c:
        mov ax,0x1d1e
L_ea2f: push ax
L_ea30: call ext_e6bb
L_ea33: cmp word [0xe38e],0x0
L_ea38: jnz short L_ea40
L_ea3a: mov ax,[transfer_flow_gate]
L_ea3d: mov [0x3356],ax
L_ea40: ret

fn_ea41:
        mov ax,0x372c
L_ea44: push ax
L_ea45: call ext_e6bb
L_ea48: ret

SECTION rea51 start=895 vstart=0xea51

fn_ea51:
        mov ax,0x1e1e
L_ea54: push ax
L_ea55: mov ax,0x40
L_ea58: push ax
L_ea59: call ext_e72a
L_ea5c: ret

fn_ea5d:
        mov ax,0x2068
L_ea60: push ax
L_ea61: call ext_e798
L_ea64: ret

fn_ea65:
        mov ax,0x206a
L_ea68: push ax
L_ea69: call ext_e798
L_ea6c: ret

SECTION rea75 start=923 vstart=0xea75

fn_ea75:
        cmp word [0xe38e],0x0
L_ea7a: jnz short L_ea83
L_ea7c: call ext_ddf9
L_ea7f: mov [0x1d70],al
L_ea82: ret
L_ea83: mov al,[0x1d70]
L_ea86: cbw
L_ea87: push ax
L_ea88: call ext_de3a
L_ea8b: ret

fn_ea8c:
        mov ax,0x1d6e
L_ea8f: push ax
L_ea90: call ext_e6bb
L_ea93: ret

fn_ea94:
        cmp word [0xe38e],0x0
L_ea99: jnz short L_eaa5
L_ea9b: call aspect_dispatch_read
L_ea9e: mov [0x1b88],ax
L_eaa1: call directory_dial_reconfigure
L_eaa4: ret
L_eaa5: push word [0x1b88]
L_eaa9: call ext_de3a
L_eaac: ret

SECTION reac4 start=979 vstart=0xeac4

fn_eac4:
        cmp word [0xe38e],0x0
L_eac9: jnz short L_eb07
L_eacb: call line_port_quiesce
L_eace: call aspect_dispatch_read
L_ead1: mov [0x1b84],ax
L_ead4: call ext_e0e4
L_ead7: or_load ax,ax
L_ead9: jz short L_eb03
L_eadb: call ext_dc48
L_eade: mov bx,[0x1b84]
L_eae2: shl bx,1
L_eae4: mov [bx+0x1cf8],ax
L_eae8: call ext_e0e4
L_eaeb: or_load ax,ax
L_eaed: jz short L_eb03
L_eaef: sub_load ax,ax
L_eaf1: push ax
L_eaf2: mov ax,0x7
L_eaf5: push ax
L_eaf6: call ext_dd68
L_eaf9: mov bx,[0x1b84]
L_eafd: shl bx,1
L_eaff: mov [bx+0x1d08],ax
L_eb03: call directory_dial_reconfigure
L_eb06: ret
L_eb07: mov ax,[0x1b84]
L_eb0a: inc ax
L_eb0b: push ax
L_eb0c: call ext_de3a
L_eb0f: call ext_e0e4
L_eb12: or_load ax,ax
L_eb14: jz short L_eb37
L_eb16: mov bx,[0x1b84]
L_eb1a: shl bx,1
L_eb1c: push word [bx+0x1cf8]
L_eb20: call ext_de3a
L_eb23: call ext_e0e4
L_eb26: or_load ax,ax
L_eb28: jz short L_eb37
L_eb2a: mov bx,[0x1b84]
L_eb2e: shl bx,1
L_eb30: push word [bx+0x1d08]
L_eb34: call ext_de3a
L_eb37: ret

fn_eb38:
        mov ax,0x3734
L_eb3b: push ax
L_eb3c: call ext_e6bb
L_eb3f: ret

fn_eb40:
        cmp word [0xe38e],0x0
L_eb45: jnz short L_eb59
L_eb47: call aspect_dispatch_read
L_eb4a: mov cx,0x6
L_eb4d: imul cx
L_eb4f: mov_load bx,ax
L_eb51: mov ax,[bx+0x4ddc]
L_eb55: mov [transfer_protocol],ax
L_eb58: ret
L_eb59: mov ax,0x6
L_eb5c: imul word [transfer_protocol]
L_eb60: mov_load bx,ax
L_eb62: push word [bx+0x4dd8]
L_eb66: call ext_de3a
L_eb69: ret

fn_eb6a:
        mov ax,0x1d50
L_eb6d: push ax
L_eb6e: mov ax,0xc
L_eb71: push ax
L_eb72: call ext_e72a
L_eb75: ret

fn_eb76:
        mov ax,0xe37c
L_eb79: push ax
L_eb7a: call ext_e6bb
L_eb7d: ret

fn_eb7e:
        cmp word [0xe38e],0x0
L_eb83: jnz short L_eb98
L_eb85: mov ax,0x1
L_eb88: push ax
L_eb89: mov ax,0x3f
L_eb8c: push ax
L_eb8d: call ext_dd68
L_eb90: mov cl,0xa
L_eb92: shl ax,cl
L_eb94: mov [0x1d4a],ax
L_eb97: ret
L_eb98: mov cl,0xa
L_eb9a: mov ax,[0x1d4a]
L_eb9d: shr ax,cl
L_eb9f: push ax
L_eba0: call ext_de3a
L_eba3: ret

fn_eba4:
        mov ax,0x203e
L_eba7: push ax
L_eba8: call ext_e6bb
L_ebab: ret

fn_ebac:
        mov ax,0x1d62
L_ebaf: push ax
L_ebb0: call ext_e6bb
L_ebb3: ret

SECTION rebbc start=1219 vstart=0xebbc

fn_ebbc:
        push bp
L_ebbd: mov_load bp,sp
L_ebbf: sub sp,0x2
L_ebc2: cmp word [0xe38e],0x0
L_ebc7: jz short L_ebcf
L_ebc9: mov ax,[0x3252]
L_ebcc: mov [bp-0x2],ax
L_ebcf: lea ax,[bp-0x2]
L_ebd2: push ax
L_ebd3: call ext_e6bb
L_ebd6: cmp word [0xe38e],0x0
L_ebdb: jnz short L_ebea
L_ebdd: sub_load ax,ax
L_ebdf: push ax
L_ebe0: push word [0x1d4e]
L_ebe4: push word [bp-0x2]
L_ebe7: call program_service_2eaa
L_ebea: mov_load sp,bp
L_ebec: pop bp
L_ebed: ret

fn_ebee:
        mov ax,0x1d22
L_ebf1: push ax
L_ebf2: call ext_e6bb
L_ebf5: ret

fn_ebf6:
        mov ax,0x1e5f
L_ebf9: push ax
L_ebfa: mov ax,0x40
L_ebfd: push ax
L_ebfe: call ext_e72a
L_ec01: ret

fn_ec02:
        mov ax,0x1d44
L_ec05: push ax
L_ec06: call ext_e6bb
L_ec09: cmp word [0xe38e],0x0
L_ec0e: jnz short L_ec19
L_ec10: mov ax,[0x1d44]
L_ec13: mov [0x7a92],ax
L_ec16: call display_geometry
L_ec19: ret

fn_ec1a:
        mov ax,0x1d1c
L_ec1d: push ax
L_ec1e: call ext_e6bb
L_ec21: cmp word [0xe38e],0x0
L_ec26: jnz short L_ec2e
L_ec28: mov ax,[0x1d1c]
L_ec2b: mov [0x3354],ax
L_ec2e: ret

fn_ec2f:
        mov ax,0x1d3e
L_ec32: push ax
L_ec33: call ext_e6bb
L_ec36: ret

fn_ec37:
        cmp word [0xe38e],0x0
L_ec3c: jnz short L_ec48
L_ec3e: call aspect_dispatch_read
L_ec41: mov [0x1d46],ax
L_ec44: call keyboard_service_46ba
L_ec47: ret
L_ec48: cmp word [0x1d46],0x1
L_ec4d: sbb_load ax,ax
L_ec4f: neg ax
L_ec51: push ax
L_ec52: call ext_de3a
L_ec55: ret

fn_ec56:
        cmp word [0xe38e],0x0
L_ec5b: jnz short L_ec6f
L_ec5d: mov ax,0x1
L_ec60: push ax
L_ec61: mov ax,0x2
L_ec64: push ax
L_ec65: call ext_dd68
L_ec68: mov [0x1b8a],ax
L_ec6b: call directory_dial_reconfigure
L_ec6e: ret
L_ec6f: push word [0x1b8a]
L_ec73: call ext_de3a
L_ec76: ret

SECTION rec7f start=1406 vstart=0xec7f

fn_ec7f:
        cmp word [0xe38e],0x0
L_ec84: jnz short L_ec8d
L_ec86: call ext_dde3
L_ec89: mov [0x1d34],ax
L_ec8c: ret
L_ec8d: push word [0x1d34]
L_ec91: call ext_de3a
L_ec94: ret

fn_ec95:
        cmp word [0xe38e],0x0
L_ec9a: jnz short L_eca3
L_ec9c: call ext_dde3
L_ec9f: mov [0x1d36],ax
L_eca2: ret
L_eca3: push word [0x1d36]
L_eca7: call ext_de3a
L_ecaa: ret

fn_ecab:
        cmp word [0xe38e],0x0
L_ecb0: jnz short L_ecbf
L_ecb2: call ext_dde3
L_ecb5: mov [0x1d32],ax
L_ecb8: mov al,[0x1d32]
L_ecbb: mov [0xd008],al
L_ecbe: ret
L_ecbf: push word [0x1d32]
L_ecc3: call ext_de3a
L_ecc6: ret

fn_ecc7:
        cmp word [0xe38e],0x0
L_eccc: jnz short L_ecd5
L_ecce: call ext_dde3
L_ecd1: mov [0x1d38],ax
L_ecd4: ret
L_ecd5: push word [0x1d38]
L_ecd9: call ext_de3a
L_ecdc: ret

fn_ecdd:
        cmp word [0xe38e],0x0
L_ece2: jnz short L_eceb
L_ece4: call ext_dde3
L_ece7: mov [0x1d3a],ax
L_ecea: ret
L_eceb: push word [0x1d3a]
L_ecef: call ext_de3a
L_ecf2: ret

fn_ecf3:
        push si
L_ecf4: cmp word [0xe38e],0x0
L_ecf9: jnz short L_ed33
L_ecfb: call ext_dc48
L_ecfe: mov_load si,ax
L_ed00: cmp si,0x50
L_ed03: jz short L_ed1c
L_ed05: cmp si,0x84
L_ed09: jz short L_ed1c
L_ed0b: mov ax,0x1
L_ed0e: push ax
L_ed0f: call aspect_string_error
L_ed12: cmp word [0xe378],0x0
L_ed17: jz short L_ed1c
L_ed19: mov si,0x50
L_ed1c: cmp si,0x84
L_ed20: jnz short L_ed27
L_ed22: mov ax,0x1
L_ed25: jmp short L_ed29
L_ed27: sub_load ax,ax
L_ed29: mov [0x1d2e],ax
L_ed2c: push ax
L_ed2d: call ext_280a
L_ed30: pop bx
L_ed31: pop si
L_ed32: ret
L_ed33: cmp word [0x1d2e],0x1
L_ed38: sbb_load ax,ax
L_ed3a: and al,0xcc
L_ed3c: add ax,0x84
L_ed3f: push ax
L_ed40: call ext_de3a
L_ed43: pop si
L_ed44: ret

fn_ed45:
        mov ax,0x1d64
L_ed48: push ax
L_ed49: call ext_e6bb
L_ed4c: cmp word [0xe38e],0x0
L_ed51: jnz short L_ed75
L_ed53: mov word [0x8e22],0xff
L_ed59: cmp word [0x1d64],0x1
L_ed5e: jnz short L_ed65
L_ed60: call ext_35d7
L_ed63: jmp short L_ed68
L_ed65: call ext_3608
L_ed68: cmp word [0x1d64],0x2
L_ed6d: jnz short L_ed75
L_ed6f: mov word [0x8e22],0x7f
L_ed75: ret

SECTION red90 start=1653 vstart=0xed90

fn_ed90:
        mov ax,0x1d2c
L_ed93: push ax
L_ed94: call ext_e6bb
L_ed97: cmp word [0xe38e],0x0
L_ed9c: jnz short L_edac
L_ed9e: cmp word [0x1d2c],0x0
L_eda3: jz short L_eda9
L_eda5: call terminal_reset_underline_configured
L_eda8: ret
L_eda9: call terminal_reset_underline_default
L_edac: ret

fn_edad:
        mov ax,0x1fd7
L_edb0: push ax
L_edb1: mov ax,0xf
L_edb4: push ax
L_edb5: call ext_e72a
L_edb8: ret

fn_edb9:
        mov ax,0x1fe7
L_edbc: push ax
L_edbd: mov ax,0xf
L_edc0: push ax
L_edc1: call ext_e72a
L_edc4: ret

fn_edc5:
        mov ax,0x1ff7
L_edc8: push ax
L_edc9: mov ax,0xf
L_edcc: push ax
L_edcd: call ext_e72a
L_edd0: ret

SECTION ree23 start=1718 vstart=0xee23

fn_ee23:
        mov ax,0x1d4c
L_ee26: push ax
L_ee27: call ext_e6bb
L_ee2a: ret

SECTION ree47 start=1726 vstart=0xee47

fn_ee47:
        mov ax,0x1d20
L_ee4a: push ax
L_ee4b: call ext_e6bb
L_ee4e: ret

fn_ee4f:
        mov ax,0x3736
L_ee52: push ax
L_ee53: call ext_e6bb
L_ee56: ret

fn_ee57:
        mov ax,0x1d74
L_ee5a: push ax
L_ee5b: call ext_e6bb
L_ee5e: ret

fn_ee5f:
        mov ax,0x1d7a
L_ee62: push ax
L_ee63: call ext_e6bb
L_ee66: ret

fn_ee67:
        mov ax,0x1d78
L_ee6a: push ax
L_ee6b: call ext_e6bb
L_ee6e: ret

fn_ee6f:
        mov ax,0x1de5
L_ee72: push ax
L_ee73: mov ax,0x32
L_ee76: push ax
L_ee77: call ext_e6dd
L_ee7a: ret

fn_ee7b:
        mov ax,0x1e1a
L_ee7e: push ax
L_ee7f: call ext_e6bb
L_ee82: ret

fn_ee83:
        mov ax,0x1d7c
L_ee86: push ax
L_ee87: mov ax,0x32
L_ee8a: push ax
L_ee8b: call ext_e72a
L_ee8e: ret

fn_ee8f:
        cmp word [0xe38e],0x0
L_ee94: jnz short L_eea4
L_ee96: sub_load ax,ax
L_ee98: push ax
L_ee99: mov ax,0x1
L_ee9c: push ax
L_ee9d: call ext_dd68
L_eea0: mov [0x1e1c],ax
L_eea3: ret
L_eea4: push word [0x1e1c]
L_eea8: call ext_de3a
L_eeab: ret

fn_eeac:
        mov ax,0x1db0
L_eeaf: push ax
L_eeb0: call ext_e6bb
L_eeb3: ret

fn_eeb4:
        mov ax,0x2072
L_eeb7: push ax
L_eeb8: call ext_e6bb
L_eebb: ret

fn_eebc:
        cmp word [0xe38e],0x0
L_eec1: jnz short L_eece
L_eec3: mov ax,0x3
L_eec6: push ax
L_eec7: call ext_dda7
L_eeca: mov [0x1e18],ax
L_eecd: ret
L_eece: push word [0x1e18]
L_eed2: call ext_de3a
L_eed5: ret

fn_eed6:
        mov ax,0x1db2
L_eed9: push ax
L_eeda: mov ax,0x32
L_eedd: push ax
L_eede: call ext_e6dd
L_eee1: ret

fn_eee2:
        push bp
L_eee3: mov_load bp,sp
L_eee5: sub sp,0x10
L_eee8: push si
L_eee9: lea ax,[bp-0x10]
L_eeec: push ax
L_eeed: mov cl,0x4
L_eeef: mov dx,[bp+0x4]
L_eef2: shl dx,cl
L_eef4: add dx,0x1c48
L_eef8: push dx
L_eef9: mov_load si,dx
L_eefb: call fn_f1dc
L_eefe: pop bx
L_eeff: pop bx
L_ef00: lea ax,[bp-0x10]
L_ef03: push ax
L_ef04: mov cx,0xf
L_ef07: push cx
L_ef08: call ext_e72a
L_ef0b: push si
L_ef0c: lea ax,[bp-0x10]
L_ef0f: push ax
L_ef10: call aspect_console_decode
L_ef13: pop bx
L_ef14: pop bx
L_ef15: pop si
L_ef16: mov_load sp,bp
L_ef18: pop bp
L_ef19: ret word 0x2

fn_ef1c:
        mov ax,0x1c2f
L_ef1f: push ax
L_ef20: mov ax,0x18
L_ef23: push ax
L_ef24: call ext_e72a
L_ef27: ret

fn_ef28:
        mov ax,0x1c16
L_ef2b: push ax
L_ef2c: mov ax,0x18
L_ef2f: push ax
L_ef30: call ext_e72a
L_ef33: ret

fn_ef34:
        mov ax,0x1b92
L_ef37: push ax
L_ef38: call ext_e6bb
L_ef3b: ret

fn_ef3c:
        cmp word [0xe38e],0x0
L_ef41: jnz short L_ef4e
L_ef43: mov ax,0x3
L_ef46: push ax
L_ef47: call ext_dda7
L_ef4a: mov [0x1b90],ax
L_ef4d: ret
L_ef4e: push word [0x1b90]
L_ef52: call ext_de3a
L_ef55: ret

fn_ef56:
        mov ax,0x1b98
L_ef59: push ax
L_ef5a: call ext_e6bb
L_ef5d: ret

fn_ef5e:
        mov ax,0x1bcb
L_ef61: push ax
L_ef62: mov ax,0x18
L_ef65: push ax
L_ef66: call ext_e72a
L_ef69: ret

fn_ef6a:
        mov ax,0x1be4
L_ef6d: push ax
L_ef6e: mov ax,0x18
L_ef71: push ax
L_ef72: call ext_e72a
L_ef75: ret

fn_ef76:
        mov ax,0x1b94
L_ef79: push ax
L_ef7a: call ext_e6bb
L_ef7d: ret

fn_ef7e:
        mov ax,0x1bfd
L_ef81: push ax
L_ef82: mov ax,0x18
L_ef85: push ax
L_ef86: call ext_e72a
L_ef89: ret

fn_ef8a:
        mov ax,0x1b9c
L_ef8d: push ax
L_ef8e: mov ax,0x2e
L_ef91: push ax
L_ef92: call ext_e72a
L_ef95: ret

fn_ef96:
        cmp word [0xe38e],0x0
L_ef9b: jnz short L_efa8
L_ef9d: mov ax,0x3
L_efa0: push ax
L_efa1: call ext_dda7
L_efa4: mov [0x1b9a],ax
L_efa7: ret
L_efa8: push word [0x1b9a]
L_efac: call ext_de3a
L_efaf: ret

fn_efb0:
        cmp word [0xe38e],0x0
L_efb5: jnz short L_efbe
L_efb7: call aspect_dispatch_read
L_efba: mov [0x1b96],al
L_efbd: ret
L_efbe: mov al,[0x1b96]
L_efc1: cbw
L_efc2: push ax
L_efc3: call ext_de3a
L_efc6: ret

fn_efc7:
        cmp word [0xe38e],0x0
L_efcc: jnz short L_efd9
L_efce: mov ax,0x3
L_efd1: push ax
L_efd2: call ext_dda7
L_efd5: mov [0x1b8e],ax
L_efd8: ret
L_efd9: push word [0x1b8e]
L_efdd: call ext_de3a
L_efe0: ret

fn_efe1:
        mov ax,0x1f88
L_efe4: push ax
L_efe5: call ext_e6bb
L_efe8: ret

fn_efe9:
        cmp word [0xe38e],0x0
L_efee: jnz short L_effb
L_eff0: mov ax,0x3
L_eff3: push ax
L_eff4: call ext_dda7
L_eff7: mov [0x1f8c],ax
L_effa: ret
L_effb: push word [0x1f8c]
L_efff: call ext_de3a
L_f002: ret

fn_f003:
        mov ax,0x1f96
L_f006: push ax
L_f007: call ext_e6bb
L_f00a: ret

fn_f00b:
        mov ax,0x1f98
L_f00e: push ax
L_f00f: call ext_e6bb
L_f012: ret

fn_f013:
        cmp word [0xe38e],0x0
L_f018: jnz short L_f028
L_f01a: sub_load ax,ax
L_f01c: push ax
L_f01d: mov ax,0x7530
L_f020: push ax
L_f021: call ext_dd68
L_f024: mov [0x1f9c],ax
L_f027: ret
L_f028: push word [0x1f9c]
L_f02c: call ext_de3a
L_f02f: ret

fn_f030:
        mov ax,0x1f86
L_f033: push ax
L_f034: call ext_e6bb
L_f037: ret

fn_f038:
        cmp word [0xe38e],0x0
L_f03d: jnz short L_f04a
L_f03f: mov ax,0x2
L_f042: push ax
L_f043: call ext_dda7
L_f046: mov [0x1f90],ax
L_f049: ret
L_f04a: push word [0x1f90]
L_f04e: call ext_de3a
L_f051: ret

fn_f052:
        cmp word [0xe38e],0x0
L_f057: jnz short L_f060
L_f059: call ext_dde3
L_f05c: mov [0x1f8e],ax
L_f05f: ret
L_f060: push word [0x1f8e]
L_f064: call ext_de3a
L_f067: ret

fn_f068:
        mov ax,0x1f8a
L_f06b: push ax
L_f06c: call ext_e6bb
L_f06f: ret

fn_f070:
        mov ax,0x1f92
L_f073: push ax
L_f074: call ext_e6bb
L_f077: ret

fn_f078:
        mov ax,0x1f94
L_f07b: push ax
L_f07c: call ext_e6bb
L_f07f: ret

fn_f080:
        mov ax,0x1f9a
L_f083: push ax
L_f084: call ext_e6bb
L_f087: ret

fn_f088:
        cmp word [0xe38e],0x0
L_f08d: jnz short L_f09e
L_f08f: mov ax,0x21
L_f092: push ax
L_f093: mov ax,0x7e
L_f096: push ax
L_f097: call ext_dd68
L_f09a: mov [0x1fa7],al
L_f09d: ret
L_f09e: mov al,[0x1fa7]
L_f0a1: cbw
L_f0a2: push ax
L_f0a3: call ext_de3a
L_f0a6: ret

fn_f0a7:
        cmp word [0xe38e],0x0
L_f0ac: jnz short L_f0bd
L_f0ae: mov ax,0x1
L_f0b1: push ax
L_f0b2: mov ax,0x3
L_f0b5: push ax
L_f0b6: call ext_dd68
L_f0b9: mov [0x1faa],ax
L_f0bc: ret
L_f0bd: push word [0x1faa]
L_f0c1: call ext_de3a
L_f0c4: ret

fn_f0c5:
        cmp word [0xe38e],0x0
L_f0ca: jnz short L_f0db
L_f0cc: mov ax,0x20
L_f0cf: push ax
L_f0d0: mov ax,0x7f
L_f0d3: push ax
L_f0d4: call ext_dd68
L_f0d7: mov [0x1fa6],al
L_f0da: ret
L_f0db: mov al,[0x1fa6]
L_f0de: cbw
L_f0df: push ax
L_f0e0: call ext_de3a
L_f0e3: ret

fn_f0e4:
        cmp word [0xe38e],0x0
L_f0e9: jnz short L_f0f2
L_f0eb: call ext_ddee
L_f0ee: mov [0x1fa8],al
L_f0f1: ret
L_f0f2: mov al,[0x1fa8]
L_f0f5: cbw
L_f0f6: push ax
L_f0f7: call ext_de3a
L_f0fa: ret

fn_f0fb:
        mov ax,0x1fac
L_f0fe: push ax
L_f0ff: call ext_e6bb
L_f102: ret

fn_f103:
        cmp word [0xe38e],0x0
L_f108: jnz short L_f118
L_f10a: sub_load ax,ax
L_f10c: push ax
L_f10d: mov ax,0x1f
L_f110: push ax
L_f111: call ext_dd68
L_f114: mov [0x1fae],ax
L_f117: ret
L_f118: push word [0x1fae]
L_f11c: call ext_de3a
L_f11f: ret

fn_f120:
        cmp word [0xe38e],0x0
L_f125: jnz short L_f136
L_f127: mov ax,0x14
L_f12a: push ax
L_f12b: mov ax,0x400
L_f12e: push ax
L_f12f: call ext_dd68
L_f132: mov [0x1f9e],ax
L_f135: ret
L_f136: push word [0x1f9e]
L_f13a: call ext_de3a
L_f13d: ret

fn_f13e:
        cmp word [0xe38e],0x0
L_f143: jnz short L_f14c
L_f145: call ext_ddee
L_f148: mov [0x1fa0],al
L_f14b: ret
L_f14c: mov al,[0x1fa0]
L_f14f: cbw
L_f150: push ax
L_f151: call ext_de3a
L_f154: ret

fn_f155:
        cmp word [0xe38e],0x0
L_f15a: jnz short L_f163
L_f15c: call ext_ddee
L_f15f: mov [0x1fa4],ax
L_f162: ret
L_f163: push word [0x1fa4]
L_f167: call ext_de3a
L_f16a: ret

fn_f16b:
        cmp word [0xe38e],0x0
L_f170: jnz short L_f179
L_f172: call ext_ddee
L_f175: mov [0x1fa2],ax
L_f178: ret
L_f179: push word [0x1fa2]
L_f17d: call ext_de3a
L_f180: ret

fn_f181:
        mov ax,0x1fb0
L_f184: push ax
L_f185: call ext_e6bb
L_f188: ret

fn_f189:
        mov ax,0x1fba
L_f18c: push ax
L_f18d: call ext_e6bb
L_f190: ret

fn_f191:
        mov ax,0x1fb4
L_f194: push ax
L_f195: call ext_e6bb
L_f198: ret

fn_f199:
        mov ax,0x1fb6
L_f19c: push ax
L_f19d: call ext_e6bb
L_f1a0: ret

fn_f1a1:
        mov ax,0x1fb2
L_f1a4: push ax
L_f1a5: call ext_e6bb
L_f1a8: ret

fn_f1a9:
        push bp
L_f1aa: mov_load bp,sp
L_f1ac: sub sp,0x2
L_f1af: cmp word [0xe38e],0x0
L_f1b4: jz short L_f1c0
L_f1b6: mov cl,0xa
L_f1b8: mov ax,[0x1fb8]
L_f1bb: sar ax,cl
L_f1bd: mov [bp-0x2],ax
L_f1c0: lea ax,[bp-0x2]
L_f1c3: push ax
L_f1c4: call ext_e6bb
L_f1c7: cmp word [0xe38e],0x0
L_f1cc: jnz short L_f1d8
L_f1ce: mov cl,0xa
L_f1d0: mov ax,[bp-0x2]
L_f1d3: shl ax,cl
L_f1d5: mov [0x1fb8],ax
L_f1d8: mov_load sp,bp
L_f1da: pop bp
L_f1db: ret

fn_f1dc:
        push bp
L_f1dd: mov_load bp,sp
L_f1df: sub sp,0x2
L_f1e2: push si
L_f1e3: mov si,[bp+0x6]
L_f1e6: mov bx,[bp+0x4]
L_f1e9: inc word [bp+0x4]
L_f1ec: mov al,[bx]
L_f1ee: mov [bp-0x1],al
L_f1f1: or_load al,al
L_f1f3: jz short L_f241
L_f1f5: cmp al,0xff
L_f1f7: jnz short L_f20c
L_f1f9: mov ax,0x2
L_f1fc: push ax
L_f1fd: mov ax,0x77cc
L_f200: push ax
L_f201: push si
L_f202: call crt_memmove
L_f205: add sp,0x6
L_f208: inc si
L_f209: inc si
L_f20a: jmp short L_f1e6
L_f20c: cmp byte [bp-0x1],0x20
L_f210: jnc short L_f222
L_f212: inc si
L_f213: mov byte [si-0x1],0x5e
L_f217: mov al,[bp-0x1]
L_f21a: add al,0x40
L_f21c: inc si
L_f21d: mov [si-0x1],al
L_f220: jmp short L_f1e6
L_f222: cmp byte [bp-0x1],0x5e
L_f226: jnz short L_f23c
L_f228: mov ax,0x3
L_f22b: push ax
L_f22c: mov ax,0x77cf
L_f22f: push ax
L_f230: push si
L_f231: call crt_memmove
L_f234: add sp,0x6
L_f237: add si,0x3
L_f23a: jmp short L_f1e6
L_f23c: mov al,[bp-0x1]
L_f23f: jmp short L_f21c
L_f241: mov byte [si],0x0
L_f244: pop si
L_f245: mov_load sp,bp
L_f247: pop bp
L_f248: ret
; bytes REA does not decode as code
L_f249: db 0x00,0x00,0x00,0x00,0x00,0x00,0x00
