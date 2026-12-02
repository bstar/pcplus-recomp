; Recovered PCPlus 2.01 overlay 27: alternate transfer engine reached through resident d083 (docs/TRANSFER_BATCH_SEND.md).
; Not original source: an exact, editable re-expression of original PCPlus 2.01
; bytes (SHA-256 6401ccfddaf3aa5fe923ddeb5a76423b9216880dff6be2891e38ffcce8716904).
; Region: overlay 27, CS-relative [0xf0e0, 0xf3d0), file offset 140464, 752 bytes.
; Names are analyst annotations; ext_XXXX are services outside this range.
BITS 16
CPU 8086
ORG 0xf0e0
%define ext_379e 0x379e
%define ext_3f4b 0x3f4b
%define ext_4861 0x4861
%define ext_5ca0 0x5ca0
%define ext_8318 0x8318
%define ext_845a 0x845a
%define ext_86ac 0x86ac
%define ext_9048 0x9048
%define ext_9065 0x9065
%define ext_9736 0x9736
%define ext_9ab4 0x9ab4
%define ext_aa65 0xaa65
%define ext_aad9 0xaad9
%define ext_ab0b 0xab0b
%define ext_ab92 0xab92
%define ext_abca 0xabca
%define ext_abfa 0xabfa
%define ext_e322 0xe322
%define ext_e498 0xe498
%define ext_ee10 0xee10
%define ext_f0d4 0xf0d4
%include "encodings.inc"
%include "lift.inc"


entry_f0e0:
        push bp
L_f0e1: mov_load bp,sp
L_f0e3: sub sp,0x8
L_f0e6: push di
L_f0e7: push si
L_f0e8: call ext_5ca0
L_f0eb: mov_load di,ax
L_f0ed: call ext_5ca0
L_f0f0: mov_load si,ax
L_f0f2: mov_load ah,al
L_f0f4: sub_load al,al
L_f0f6: or_load di,ax
L_f0f8: mov_load ax,di
L_f0fa: cwd
L_f0fb: mov cl,0x7
L_f0fd: call ext_9ab4
L_f100: mov [0x9006],ax
L_f103: mov [0x9008],dx
L_f107: sub_load ax,ax
L_f109: push ax
L_f10a: call ext_ee10
L_f10d: pop bx
L_f10e: mov ax,0xcd94
L_f111: push ax
L_f112: call ext_9048
L_f115: pop bx
L_f116: or_load ax,ax
L_f118: jz short L_f139
L_f11a: cmp ax,strict word 0x7
L_f11d: jnz short L_f124
L_f11f: mov ax,0xb
L_f122: jmp short L_f127
L_f124: mov ax,0xf
L_f127: push ax
L_f128: call ext_e498
L_f12b: pop bx
L_f12c: push word [0xcbaa]
L_f130: call ext_8318
L_f133: pop bx
L_f134: sub_load ax,ax
L_f136: jmp near L_f2ab
L_f139: mov_load ax,di
L_f13b: dec di
L_f13c: or_load ax,ax
L_f13e: jnz short L_f143
L_f140: jmp near L_f267
L_f143: mov [bp-0x8],di
L_f146: call ext_4861
L_f149: or_load ax,ax
L_f14b: jnz short L_f15a
L_f14d: mov ax,0xf
L_f150: push ax
L_f151: mov ax,0xcd94
L_f154: push ax
L_f155: call ext_9065
L_f158: pop bx
L_f159: pop bx
L_f15a: mov ax,0x5
L_f15d: push ax
L_f15e: call ext_aad9
L_f161: cmp ax,strict word 0x55
L_f164: jz short L_f173
L_f166: mov ax,0x7
L_f169: push ax
L_f16a: mov ax,0xcd94
L_f16d: push ax
L_f16e: call ext_9065
L_f171: pop bx
L_f172: pop bx
L_f173: mov si,[0xcd34]
L_f177: mov word [bp-0x2],0x0
L_f17c: call ext_3f4b
L_f17f: or_load ax,ax
L_f181: jz short L_f190
L_f183: mov ax,0x7
L_f186: push ax
L_f187: mov ax,0xcd94
L_f18a: push ax
L_f18b: call ext_9065
L_f18e: pop bx
L_f18f: pop bx
L_f190: mov ax,0x5
L_f193: push ax
L_f194: call ext_aad9
L_f197: mov [bp-0x4],ax
L_f19a: mov al,[bp-0x4]
L_f19d: mov bx,[0x39c0]
L_f1a1: mov [bx+si],al
L_f1a3: inc si
L_f1a4: inc word [bp-0x2]
L_f1a7: cmp word [bp-0x2],0x80
L_f1ac: jl short L_f17c
L_f1ae: mov di,[bp-0x8]
L_f1b1: inc word [0xcd80]
L_f1b5: inc word [0xcc9a]
L_f1b9: add word [0xcd34],0x80
L_f1bf: add word [0x8ffa],0x80
L_f1c5: adc word [0x8ffc],0x0
L_f1ca: add word [0xcb2c],0x80
L_f1d0: adc word [0xcb2e],0x0
L_f1d5: call ext_e322
L_f1d8: cmp word [0xcd34],0x2800
L_f1de: jz short L_f1e3
L_f1e0: jmp near L_f139
L_f1e3: mov ax,[0x8ffa]
L_f1e6: mov dx,[0x8ffc]
L_f1ea: cmp [0x9008],dx
L_f1ee: jnl short L_f1f3
L_f1f0: jmp near L_f139
L_f1f3: jg short L_f1fe
L_f1f5: cmp [0x9006],ax
L_f1f9: ja short L_f1fe
L_f1fb: jmp near L_f139
L_f1fe: mov word [0xcd34],0x0
L_f204: cmp word [0x1d1e],0x0
L_f209: jz short L_f212
L_f20b: sub_load ax,ax
L_f20d: push ax
L_f20e: call ext_abfa
L_f211: pop bx
L_f212: push word [0xcbaa]
L_f216: mov ax,0x1
L_f219: push ax
L_f21a: mov cx,0x2800
L_f21d: push cx
L_f21e: push word [0x39c0]
L_f222: call ext_86ac
L_f225: add sp,0x8
L_f228: cmp ax,strict word 0x1
L_f22b: jc short L_f242
L_f22d: cmp word [0x1d1e],0x0
L_f232: jnz short L_f237
L_f234: jmp near L_f139
L_f237: mov ax,0x1
L_f23a: push ax
L_f23b: call ext_abfa
L_f23e: pop bx
L_f23f: jmp near L_f139
L_f242: cmp word [0x1d1e],0x0
L_f247: jz short L_f251
L_f249: mov ax,0x1
L_f24c: push ax
L_f24d: call ext_abfa
L_f250: pop bx
L_f251: mov ax,0x3
L_f254: push ax
L_f255: call ext_e498
L_f258: pop bx
L_f259: push word [0xcbaa]
L_f25d: call ext_8318
L_f260: pop bx
L_f261: call ext_379e
L_f264: jmp near L_f134
L_f267: cmp word [0x1d1e],0x0
L_f26c: jz short L_f275
L_f26e: sub_load ax,ax
L_f270: push ax
L_f271: call ext_abfa
L_f274: pop bx
L_f275: push word [0xcbaa]
L_f279: mov ax,0x1
L_f27c: push ax
L_f27d: push word [0xcd34]
L_f281: push word [0x39c0]
L_f285: call ext_86ac
L_f288: add sp,0x8
L_f28b: cmp word [0x1d1e],0x0
L_f290: jz short L_f29a
L_f292: mov ax,0x1
L_f295: push ax
L_f296: call ext_abfa
L_f299: pop bx
L_f29a: push word [0xcbaa]
L_f29e: call ext_8318
L_f2a1: pop bx
L_f2a2: mov word [0xd124],0x0
L_f2a8: mov ax,0x1
L_f2ab: pop si
L_f2ac: pop di
L_f2ad: mov_load sp,bp
L_f2af: pop bp
L_f2b0: ret

entry_f2b1:
        push bp
L_f2b2: mov_load bp,sp
L_f2b4: sub sp,0x2
L_f2b7: push si
L_f2b8: mov al,[0xcd7a]
L_f2bb: sub_load ah,ah
L_f2bd: push ax
L_f2be: call ext_ab0b
L_f2c1: mov al,[0xcd7b]
L_f2c4: cbw
L_f2c5: push ax
L_f2c6: call ext_ab0b
L_f2c9: call ext_f0d4
L_f2cc: mov ax,0x2800
L_f2cf: push ax
L_f2d0: sub_load cx,cx
L_f2d2: push cx
L_f2d3: push word [0x39c0]
L_f2d7: call ext_9736
L_f2da: add sp,0x6
L_f2dd: push word [0xcbaa]
L_f2e1: mov ax,0x2800
L_f2e4: push ax
L_f2e5: mov ax,0x1
L_f2e8: push ax
L_f2e9: push word [0x39c0]
L_f2ed: call ext_845a
L_f2f0: add sp,0x8
L_f2f3: mov_load si,ax
L_f2f5: or_load si,si
L_f2f7: jnz short L_f2fc
L_f2f9: jmp near L_f3b5
L_f2fc: or_load si,si
L_f2fe: jnl short L_f303
L_f300: jmp near L_f3a1
L_f303: mov word [0xcd34],0x0
L_f309: call ext_3f4b
L_f30c: or_load ax,ax
L_f30e: jz short L_f31d
L_f310: mov ax,0x7
L_f313: push ax
L_f314: mov ax,0xcd94
L_f317: push ax
L_f318: call ext_9065
L_f31b: pop bx
L_f31c: pop bx
L_f31d: call ext_4861
L_f320: or_load ax,ax
L_f322: jnz short L_f331
L_f324: mov ax,0xf
L_f327: push ax
L_f328: mov ax,0xcd94
L_f32b: push ax
L_f32c: call ext_9065
L_f32f: pop bx
L_f330: pop bx
L_f331: call ext_abca
L_f334: mov ax,0x55
L_f337: push ax
L_f338: call ext_ab0b
L_f33b: mov ax,[0x39c0]
L_f33e: add ax,[0xcd34]
L_f342: push ax
L_f343: mov ax,0x80
L_f346: push ax
L_f347: call ext_ab92
L_f34a: inc word [0xcd80]
L_f34e: add word [0xcd34],0x80
L_f354: add word [0x8ffa],0x80
L_f35a: adc word [0x8ffc],0x0
L_f35f: add word [0xcb2c],0x80
L_f365: adc word [0xcb2e],0x0
L_f36a: call ext_e322
L_f36d: inc word [0xcc9a]
L_f371: cmp word [0x8e20],0x0
L_f376: jz short L_f395
L_f378: call ext_aa65
L_f37b: cmp ax,strict word 0x18
L_f37e: jnz short L_f395
L_f380: call ext_5ca0
L_f383: cmp ax,strict word 0x18
L_f386: jnz short L_f395
L_f388: mov ax,0x7
L_f38b: push ax
L_f38c: mov ax,0xcd94
L_f38f: push ax
L_f390: call ext_9065
L_f393: pop bx
L_f394: pop bx
L_f395: cmp [0xcd34],si
L_f399: jnc short L_f39e
L_f39b: jmp near L_f309
L_f39e: jmp near L_f2cc
L_f3a1: mov ax,0x4
L_f3a4: push ax
L_f3a5: call ext_e498
L_f3a8: pop bx
L_f3a9: push word [0xcbaa]
L_f3ad: call ext_8318
L_f3b0: pop bx
L_f3b1: sub_load ax,ax
L_f3b3: jmp short L_f3c6
L_f3b5: push word [0xcbaa]
L_f3b9: call ext_8318
L_f3bc: pop bx
L_f3bd: mov word [0xd124],0x0
L_f3c3: mov ax,0x1
L_f3c6: pop si
L_f3c7: mov_load sp,bp
L_f3c9: pop bp
L_f3ca: ret
; bytes REA does not decode as code
L_f3cb: db 0x00,0x00,0x00,0x00,0x00
