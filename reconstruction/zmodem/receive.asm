; Recovered PCPlus 2.01 ZMODEM receive (overlay 30).
; Not original source: an exact, editable re-expression of original PCPlus 2.01
; bytes (SHA-256 6401ccfddaf3aa5fe923ddeb5a76423b9216880dff6be2891e38ffcce8716904).
; Region: overlay 30, CS-relative [0xe320, 0xecb0), file offset 149264, 2448 bytes.
; Names are analyst annotations (reconstruction/symbols.json for resident services);
; ext_XXXX are unnamed services outside this range.
BITS 16
CPU 8086
ORG 0xe320
%define uart_send_break 0x0401
%define ui_status_message 0x3226
%define transfer_file_exists_in_dir 0x369a
%define files_receive_timestamp 0x3af8
%define metadata_basename 0x3ea4
%define keyboard_escape_pressed 0x3f4b
%define aspect_console_wait_second 0x6bb6
%define ui_write_string 0x6bf0
%define dos_disk_free_bytes 0x78ba
%define path_drive_number 0x78f8
%define crt_strcpy 0x8268
%define crt_fclose 0x8318
%define crt_fopen 0x841a
%define crt_fseek 0x853a
%define crt_fwrite 0x86ac
%define crt_strcat 0x8bea
%define crt_strchr 0x8c2a
%define crt_strlen 0x8d18
%define crt_longjmp 0x9065
%define crt_filelength 0x9580
%define native_long_multiply_value 0x9950
%define native_long_divide_value 0x9a1a
%define aspect_long_multiply 0x9b90
%define crt_lmod 0x9c7c
%define uart_transmit_byte 0xab0b
%define uart_clear_receive_buffer 0xabca
%define uart_set_rts 0xabfa
%define zm_show_file_estimate 0xd347
%define zm_update_progress 0xd4a0
%define zm_show_status 0xd617
%define zm_send_cancel 0xd675
%define zm_send_hex_header 0xd7a5
%define zm_recv_data 0xd9a6
%define zm_get_header 0xdbdf
%define zm_store_position 0xe175
%define zm_header_position 0xe19e
%define zm_read_byte 0xe1cd
%define zm_clear_file_status 0xe223
%define zm_start_timer 0xe245
%define zm_check_carrier 0xe28a
%define transfer_flow_gate 0x1d1e ; DS global
%define transfer_window 0x1f76 ; DS global
%define config_zm_set_timestamp 0x1fb2 ; DS global
%define config_zm_recv_exists 0x1fb4 ; DS global
%define config_zm_no_crc32 0x1fba ; DS global
%define zm_header_seen 0x39e6 ; DS global
%define zm_rx_timeout 0x39ee ; DS global
%define zr_init_frame_type 0x39f0 ; DS global
%define zr_data_buffer 0x39f6 ; DS global
%define zr_attention_buffer 0x39f8 ; DS global
%define zr_path_buffer 0x39fa ; DS global
%define zm_rx_crc32 0x9000 ; DS global
%define zr_position 0x9052 ; DS global
%define zr_file_size 0x905e ; DS global
%define zr_file_mtime 0xcb64 ; DS global
%define transfer_file 0xcbaa ; DS global
%define zr_zfile_extended 0xcbac ; DS global
%define zm_rx_header 0xcd26 ; DS global
%define zm_tx_header 0xcd2e ; DS global
%define transfer_file_dos_date 0xcd3a ; DS global
%define zm_zfile_manage 0xcd4c ; DS global
%define transfer_file_dos_time 0xcd76 ; DS global
%define zr_zfile_convert 0xcd78 ; DS global
%define zr_zfile_manage 0xcd7e ; DS global
%define zr_zfile_transport 0xcd86 ; DS global
%define transfer_error_count 0xcd8a ; DS global
%define zm_start_position 0xce66 ; DS global
%define transfer_dir_prefix 0xceea ; DS global
%define zm_transfer_status 0xcffc ; DS global
%define zm_escape_controls 0xd006 ; DS global
%define zr_payload_count 0xd11a ; DS global
%define aspect_failure_flag 0xd124 ; DS global
%include "encodings.inc"
%include "lift.inc"


zr_entry:
        mov word [zm_transfer_status],0x0
L_e326: mov word [zm_rx_timeout],0x64
L_e32c: call zr_session
L_e32f: inc ax
L_e330: jnz short L_e342
L_e332: cmp word [zm_transfer_status],0x5
L_e337: jz short L_e33f
L_e339: mov word [zm_transfer_status],0x80
L_e33f: call zm_send_cancel
L_e342: cmp word [zm_transfer_status],0x0
L_e347: jz short L_e353
L_e349: cmp word [zm_header_seen],0x0
L_e34e: jnz short L_e353
L_e350: call zm_send_cancel
L_e353: mov ax,[zm_transfer_status]
L_e356: ret

zr_session:
        push si
L_e358: call zr_init
L_e35b: mov_load si,ax
L_e35d: or_load si,si
L_e35f: jz short L_e38d
L_e361: cmp si,0xf
L_e364: jz short L_e38d
L_e366: inc si
L_e367: jz short L_e370
L_e369: call zr_receive_files
L_e36c: or_load ax,ax
L_e36e: jz short L_e38d
L_e370: call zm_send_cancel
L_e373: cmp word [transfer_file],0x0
L_e378: jz short L_e382
L_e37a: push word [transfer_file]
L_e37e: call crt_fclose
L_e381: pop bx
L_e382: mov word [aspect_failure_flag],0x1
L_e388: mov ax,0xffff
L_e38b: pop si
L_e38c: ret
L_e38d: sub_load ax,ax
L_e38f: pop si
L_e390: ret

zr_file_setup:
        push bp
L_e392: mov_load bp,sp
L_e394: sub sp,0x4
L_e397: push di
L_e398: push si
L_e399: mov word [bp-0x2],0x7a1a
L_e39e: cmp byte [zm_zfile_manage],0x0
L_e3a3: jz short L_e3ab
L_e3a5: mov al,[zm_zfile_manage]
L_e3a8: mov [zr_zfile_manage],al
L_e3ab: mov al,[zr_zfile_manage]
L_e3ae: and ax,strict word 0x1f
L_e3b1: mov_load si,ax
L_e3b3: cmp word [config_zm_recv_exists],0x2
L_e3b8: jnz short L_e3c1
L_e3ba: mov word [bp-0x2],0x7a1d
L_e3bf: jmp short L_e3de
L_e3c1: cmp si,0x3
L_e3c4: jz short L_e3cd
L_e3c6: test byte [zr_zfile_convert],0x3
L_e3cb: jz short L_e3de
L_e3cd: cmp word [config_zm_recv_exists],0x3
L_e3d2: jz short L_e3de
L_e3d4: cmp si,0x4
L_e3d7: jz short L_e3de
L_e3d9: mov word [bp-0x2],0x7a20
L_e3de: call zm_clear_file_status
L_e3e1: mov ax,0x73e
L_e3e4: push ax
L_e3e5: push word [transfer_window]
L_e3e9: push word [bp+0x4]
L_e3ec: call metadata_basename
L_e3ef: pop bx
L_e3f0: push ax
L_e3f1: call ui_write_string
L_e3f4: mov ax,0x93e
L_e3f7: push ax
L_e3f8: push word [transfer_window]
L_e3fc: cmp word [zm_rx_crc32],0x0
L_e401: jz short L_e408
L_e403: mov ax,0x7862
L_e406: jmp short L_e40b
L_e408: mov ax,0x786a
L_e40b: push ax
L_e40c: call ui_write_string
L_e40f: push word [bp+0x4]
L_e412: call metadata_basename
L_e415: pop bx
L_e416: push ax
L_e417: call transfer_file_exists_in_dir
L_e41a: pop bx
L_e41b: or_load ax,ax
L_e41d: jz short L_e459
L_e41f: cmp word [config_zm_recv_exists],0x1
L_e424: jng short L_e42b
L_e426: cmp si,0x7
L_e429: jnz short L_e459
L_e42b: cmp si,0x4
L_e42e: jz short L_e437
L_e430: test byte [zr_zfile_convert],0x3
L_e435: jz short L_e443
L_e437: cmp word [config_zm_recv_exists],0x0
L_e43c: jz short L_e443
L_e43e: cmp si,0x7
L_e441: jnz short L_e459
L_e443: mov ax,0x13
L_e446: push ax
L_e447: call zm_show_status
L_e44a: call aspect_console_wait_second
L_e44d: mov word [zm_transfer_status],0x5
L_e453: mov ax,0xffff
L_e456: jmp near L_e57a
L_e459: sub_load ax,ax
L_e45b: mov [zr_file_size+2],ax
L_e45e: mov [zr_file_size],ax
L_e461: mov [zr_file_mtime+2],ax
L_e464: mov [zr_file_mtime],ax
L_e467: push word [bp+0x4]
L_e46a: call crt_strlen
L_e46d: pop bx
L_e46e: mov_load si,ax
L_e470: add si,[bp+0x4]
L_e473: inc si
L_e474: cmp byte [si],0x0
L_e477: jz short L_e4b0
L_e479: push si
L_e47a: lea ax,[bp-0x4]
L_e47d: push ax
L_e47e: mov cx,0xa
L_e481: push cx
L_e482: call zr_parse_radix
L_e485: mov [zr_file_size],ax
L_e488: mov [zr_file_size+2],dx
L_e48c: mov bx,[bp-0x4]
L_e48f: cmp byte [bx],0x0
L_e492: jz short L_e4b0
L_e494: cmp byte [bx+0x1],0x0
L_e498: jz short L_e4b0
L_e49a: mov_load ax,bx
L_e49c: inc ax
L_e49d: push ax
L_e49e: lea ax,[bp-0x4]
L_e4a1: push ax
L_e4a2: mov ax,0x8
L_e4a5: push ax
L_e4a6: call zr_parse_radix
L_e4a9: mov [zr_file_mtime],ax
L_e4ac: mov [zr_file_mtime+2],dx
L_e4b0: mov byte [transfer_dir_prefix],0x0
L_e4b5: mov ax,0x1ea0
L_e4b8: push ax
L_e4b9: push word [zr_path_buffer]
L_e4bd: call crt_strcpy
L_e4c0: pop bx
L_e4c1: pop bx
L_e4c2: push word [bp+0x4]
L_e4c5: call metadata_basename
L_e4c8: pop bx
L_e4c9: push ax
L_e4ca: push word [zr_path_buffer]
L_e4ce: call crt_strcat
L_e4d1: pop bx
L_e4d2: pop bx
L_e4d3: push word [bp-0x2]
L_e4d6: push word [zr_path_buffer]
L_e4da: call crt_fopen
L_e4dd: pop bx
L_e4de: pop bx
L_e4df: mov [transfer_file],ax
L_e4e2: sub_load ax,ax
L_e4e4: push ax
L_e4e5: call zm_show_file_estimate
L_e4e8: cmp word [transfer_file],0x0
L_e4ed: jnz short L_e4fd
L_e4ef: inc word [transfer_error_count]
L_e4f3: mov ax,0xc
L_e4f6: push ax
L_e4f7: call zm_show_status
L_e4fa: jmp near L_e453
L_e4fd: cmp word [zr_file_size+2],0x0
L_e502: jl short L_e578
L_e504: jg short L_e50d
L_e506: cmp word [zr_file_size],0x0
L_e50b: jz short L_e578
L_e50d: test byte [zr_zfile_convert],0x3
L_e512: jnz short L_e51b
L_e514: cmp word [config_zm_recv_exists],0x2
L_e519: jnz short L_e563
L_e51b: cmp word [config_zm_recv_exists],0x3
L_e520: jz short L_e563
L_e522: mov ax,0x1ea0
L_e525: push ax
L_e526: call zr_disk_free_space
L_e529: mov bx,[transfer_file]
L_e52d: mov cl,[bx+0x7]
L_e530: sub_load ch,ch
L_e532: push cx
L_e533: mov_load si,ax
L_e535: mov_load di,dx
L_e537: call crt_filelength
L_e53a: pop bx
L_e53b: mov cx,[zr_file_size]
L_e53f: mov bx,[zr_file_size+2]
L_e543: sub_load cx,ax
L_e545: sbb_load bx,dx
L_e547: cmp_load bx,di
L_e549: jl short L_e578
L_e54b: jg short L_e551
L_e54d: cmp_load cx,si
L_e54f: jna short L_e578
L_e551: mov ax,0x14
L_e554: push ax
L_e555: call zm_show_status
L_e558: push word [transfer_file]
L_e55c: call crt_fclose
L_e55f: pop bx
L_e560: jmp near L_e453
L_e563: mov ax,0x1ea0
L_e566: push ax
L_e567: call zr_disk_free_space
L_e56a: cmp dx,[zr_file_size+2]
L_e56e: jg short L_e578
L_e570: jl short L_e551
L_e572: cmp ax,[zr_file_size]
L_e576: jc short L_e551
L_e578: sub_load ax,ax
L_e57a: pop si
L_e57b: pop di
L_e57c: mov_load sp,bp
L_e57e: pop bp
L_e57f: ret word 0x2

zr_write:
        push bp
L_e583: mov_load bp,sp
L_e585: push di
L_e586: cmp word [bp+0x4],0x0
L_e58a: jz short L_e5d8
L_e58c: cmp word [transfer_flow_gate],0x0
L_e591: jz short L_e59a
L_e593: sub_load ax,ax
L_e595: push ax
L_e596: call uart_set_rts
L_e599: pop bx
L_e59a: push word [transfer_file]
L_e59e: push word [bp+0x4]
L_e5a1: mov ax,0x1
L_e5a4: push ax
L_e5a5: push word [bp+0x6]
L_e5a8: call crt_fwrite
L_e5ab: add sp,0x8
L_e5ae: mov_load di,ax
L_e5b0: cmp word [transfer_flow_gate],0x0
L_e5b5: jz short L_e5bf
L_e5b7: mov ax,0x1
L_e5ba: push ax
L_e5bb: call uart_set_rts
L_e5be: pop bx
L_e5bf: cmp di,[bp+0x4]
L_e5c2: jz short L_e5d8
L_e5c4: mov ax,0x14
L_e5c7: push ax
L_e5c8: call zm_show_status
L_e5cb: mov ax,0xffff
L_e5ce: push ax
L_e5cf: mov ax,0xcd94
L_e5d2: push ax
L_e5d3: call crt_longjmp
L_e5d6: pop bx
L_e5d7: pop bx
L_e5d8: pop di
L_e5d9: mov_load sp,bp
L_e5db: pop bp
L_e5dc: ret word 0x4

zr_init:
        push di
L_e5e0: push si
L_e5e1: sub_load di,di
L_e5e3: mov si,0x5
L_e5e6: dec si
L_e5e7: jns short L_e5ec
L_e5e9: jmp near L_e6e9
L_e5ec: sub_load ax,ax
L_e5ee: push ax
L_e5ef: push ax
L_e5f0: call zm_store_position
L_e5f3: cmp word [config_zm_no_crc32],0x1
L_e5f8: sbb_load al,al
L_e5fa: and al,0x20
L_e5fc: add al,0x7
L_e5fe: mov [zm_tx_header+3],al
L_e601: cmp word [zm_escape_controls],0x0
L_e606: jz short L_e60d
L_e608: or byte [zm_tx_header+3],0x40
L_e60d: push word [zr_init_frame_type]
L_e611: mov ax,0xcd2e
L_e614: push ax
L_e615: call zm_send_hex_header
L_e618: cmp word [zr_init_frame_type],0x5
L_e61d: jnz short L_e625
L_e61f: mov word [zr_init_frame_type],0x1
L_e625: mov ax,0xcd26
L_e628: push ax
L_e629: call zm_get_header
L_e62c: inc ax
L_e62d: inc ax
L_e62e: cmp ax,strict word 0x14
L_e631: ja short L_e5e6
L_e633: shl ax,1
L_e635: xchg ax,bx
L_e636: jmp word near [cs:bx-0x19c5]
; jump table
L_e63b: dw L_e6d0,L_e5e6,L_e5e6,L_e5e6,L_e665,L_e5e6,L_e694,L_e5e6,L_e5e6,L_e5e6,L_e6d4,L_e5e6,L_e5e6,L_e5e6,L_e5e6,L_e5e6,L_e5e6,L_e625,L_e6dd,L_e6c7,L_e6dd
L_e665: mov al,[zm_rx_header+3]
L_e668: and ax,strict word 0x40
L_e66b: mov [zm_escape_controls],ax
L_e66e: push word [zr_attention_buffer]
L_e672: mov ax,0x20
L_e675: push ax
L_e676: call zm_recv_data
L_e679: cmp ax,0x16b
L_e67c: jnz short L_e6c2
L_e67e: mov ax,0x1
L_e681: cwd
L_e682: push dx
L_e683: push ax
L_e684: call zm_store_position
L_e687: mov ax,0x3
L_e68a: push ax
L_e68b: mov ax,0xcd2e
L_e68e: push ax
L_e68f: call zm_send_hex_header
L_e692: jmp short L_e625
L_e694: mov al,[zm_rx_header+3]
L_e697: mov [zr_zfile_convert],al
L_e69a: mov al,[zm_rx_header+2]
L_e69d: mov [zr_zfile_manage],al
L_e6a0: mov al,[zm_rx_header+1]
L_e6a3: mov [zr_zfile_transport],al
L_e6a6: mov al,[zm_rx_header]
L_e6a9: mov [zr_zfile_extended],al
L_e6ac: mov word [zr_init_frame_type],0x1
L_e6b2: push word [zr_data_buffer]
L_e6b6: mov ax,0x400
L_e6b9: push ax
L_e6ba: call zm_recv_data
L_e6bd: cmp ax,0x16b
L_e6c0: jz short L_e6e3
L_e6c2: mov ax,0x6
L_e6c5: jmp short L_e68a
L_e6c7: mov ax,0x1ea0
L_e6ca: push ax
L_e6cb: call zr_disk_free_space
L_e6ce: jmp short L_e682
L_e6d0: inc di
L_e6d1: jmp near L_e5e6
L_e6d4: call zr_finish
L_e6d7: mov ax,0xf
L_e6da: pop si
L_e6db: pop di
L_e6dc: ret
L_e6dd: mov ax,0xffff
L_e6e0: pop si
L_e6e1: pop di
L_e6e2: ret
L_e6e3: mov ax,0x4
L_e6e6: pop si
L_e6e7: pop di
L_e6e8: ret
L_e6e9: inc si
L_e6ea: jnz short L_e6f1
L_e6ec: cmp di,0x5
L_e6ef: jz short L_e6dd
L_e6f1: sub_load ax,ax
L_e6f3: pop si
L_e6f4: pop di
L_e6f5: ret

zr_receive_files:
        push bp
L_e6f7: mov_load bp,sp
L_e6f9: push si
L_e6fa: call zr_receive_data
L_e6fd: mov_load si,ax
L_e6ff: inc ax
L_e700: jz short L_e71d
L_e702: sub ax,strict word 0x6
L_e705: jz short L_e710
L_e707: sub ax,strict word 0x6
L_e70a: jz short L_e710
L_e70c: mov_load ax,si
L_e70e: jmp short L_e724
L_e710: call zr_init
L_e713: sub ax,strict word 0x4
L_e716: jz short L_e6fa
L_e718: sub ax,strict word 0xb
L_e71b: jz short L_e722
L_e71d: mov ax,0xffff
L_e720: jmp short L_e724
L_e722: sub_load ax,ax
L_e724: pop si
L_e725: mov_load sp,bp
L_e727: pop bp
L_e728: ret

zr_receive_data:
        push bp
L_e72a: mov_load bp,sp
L_e72c: sub sp,0xc
L_e72f: push si
L_e730: mov word [bp-0x6],0x0
L_e735: mov word [bp-0xc],0x1
L_e73a: push word [zr_data_buffer]
L_e73e: call zr_file_setup
L_e741: inc ax
L_e742: jnz short L_e74d
L_e744: mov ax,0x5
L_e747: mov [zr_init_frame_type],ax
L_e74a: jmp near L_e9d4
L_e74d: mov word [bp-0x2],0xa
L_e752: test byte [zr_zfile_convert],0x3
L_e757: jnz short L_e760
L_e759: cmp word [config_zm_recv_exists],0x2
L_e75e: jnz short L_e77e
L_e760: cmp word [config_zm_recv_exists],0x3
L_e765: jz short L_e77e
L_e767: mov bx,[transfer_file]
L_e76b: mov al,[bx+0x7]
L_e76e: sub_load ah,ah
L_e770: push ax
L_e771: call crt_filelength
L_e774: pop bx
L_e775: mov [zr_position],ax
L_e778: mov [zr_position+2],dx
L_e77c: jmp short L_e786
L_e77e: sub_load ax,ax
L_e780: mov [zr_position+2],ax
L_e783: mov [zr_position],ax
L_e786: mov ax,[zr_position+2]
L_e789: or ax,[zr_position]
L_e78d: jz short L_e796
L_e78f: mov ax,0x16
L_e792: push ax
L_e793: call zm_show_status
L_e796: push word [zr_position+2]
L_e79a: push word [zr_position]
L_e79e: call zm_store_position
L_e7a1: mov ax,0x9
L_e7a4: push ax
L_e7a5: mov ax,0xcd2e
L_e7a8: push ax
L_e7a9: call zm_send_hex_header
L_e7ac: cmp word [bp-0xc],0x0
L_e7b0: jz short L_e7c8
L_e7b2: mov ax,[zr_position]
L_e7b5: mov dx,[zr_position+2]
L_e7b9: mov [zm_start_position],ax
L_e7bc: mov [zm_start_position+2],dx
L_e7c0: call zm_start_timer
L_e7c3: mov word [bp-0xc],0x0
L_e7c8: mov ax,0xcd26
L_e7cb: push ax
L_e7cc: call zm_get_header
L_e7cf: mov_load si,ax
L_e7d1: inc ax
L_e7d2: inc ax
L_e7d3: cmp ax,strict word 0xd
L_e7d6: jna short L_e7db
L_e7d8: jmp near L_e9c0
L_e7db: shl ax,1
L_e7dd: xchg ax,bx
L_e7de: jmp word near [cs:bx-0x181d]
; jump table
L_e7e3: dw L_e97d,L_e98e,L_e9c0,L_e9c0,L_e9c0,L_e9c0,L_e9a7,L_e9ca,L_e97d,L_e9c0,L_e9c0,L_e9c0,L_e7ff,L_e94e
L_e7ff: mov ax,0xcd26
L_e802: push ax
L_e803: call zm_header_position
L_e806: cmp ax,[zr_position]
L_e80a: jnz short L_e812
L_e80c: cmp dx,[zr_position+2]
L_e810: jz short L_e815
L_e812: jmp near L_e99d
L_e815: call keyboard_escape_pressed
L_e818: or_load ax,ax
L_e81a: jz short L_e830
L_e81c: mov ax,0xb
L_e81f: push ax
L_e820: call zm_show_status
L_e823: mov ax,0xffff
L_e826: push ax
L_e827: mov ax,0xcd94
L_e82a: push ax
L_e82b: call crt_longjmp
L_e82e: pop bx
L_e82f: pop bx
L_e830: call zm_check_carrier
L_e833: push word [zr_data_buffer]
L_e837: mov ax,0x400
L_e83a: push ax
L_e83b: call zm_recv_data
L_e83e: mov_load si,ax
L_e840: cmp word [bp-0x6],0x0
L_e844: jz short L_e873
L_e846: inc word [transfer_error_count]
L_e84a: mov ax,0x6
L_e84d: push ax
L_e84e: call zm_show_status
L_e851: mov si,0xffff
L_e854: mov ax,[bp-0xa]
L_e857: mov dx,[bp-0x8]
L_e85a: mov [zr_position],ax
L_e85d: mov [zr_position+2],dx
L_e861: sub_load cx,cx
L_e863: mov [bp-0x6],cx
L_e866: push cx
L_e867: push dx
L_e868: push ax
L_e869: push word [transfer_file]
L_e86d: call crt_fseek
L_e870: add sp,0x8
L_e873: mov ax,[zr_payload_count]
L_e876: mov cx,0x2
L_e879: cwd
L_e87a: idiv cx
L_e87c: dec dx
L_e87d: jnz short L_e8b4
L_e87f: mov ax,[zr_file_size+2]
L_e882: or ax,[zr_file_size]
L_e886: jz short L_e8b4
L_e888: mov ax,[zr_payload_count]
L_e88b: cwd
L_e88c: add ax,[zr_position]
L_e890: adc dx,[zr_position+2]
L_e894: cmp dx,[zr_file_size+2]
L_e898: jg short L_e8b4
L_e89a: jl short L_e8a2
L_e89c: cmp ax,[zr_file_size]
L_e8a0: jnc short L_e8b4
L_e8a2: mov word [bp-0x6],0x1
L_e8a7: mov ax,[zr_position]
L_e8aa: mov dx,[zr_position+2]
L_e8ae: mov [bp-0xa],ax
L_e8b1: mov [bp-0x8],dx
L_e8b4: cmp si,0x10
L_e8b7: jz short L_e8dc
L_e8b9: cmp si,0xffffffffffffffff
L_e8bc: jz short L_e8dc
L_e8be: cmp si,0xfffffffffffffffe
L_e8c1: jz short L_e8dc
L_e8c3: mov ax,[zr_payload_count]
L_e8c6: cwd
L_e8c7: add [zr_position],ax
L_e8cb: adc [zr_position+2],dx
L_e8cf: mov word [bp-0x2],0xa
L_e8d4: push word [zr_data_buffer]
L_e8d8: push ax
L_e8d9: call zr_write
L_e8dc: push word [zr_position+2]
L_e8e0: push word [zr_position]
L_e8e4: call zm_update_progress
L_e8e7: mov_load ax,si
L_e8e9: inc ax
L_e8ea: inc ax
L_e8eb: jnz short L_e8f0
L_e8ed: jmp near L_e97d
L_e8f0: dec ax
L_e8f1: jnz short L_e8f6
L_e8f3: jmp near L_e98e
L_e8f6: sub ax,strict word 0x11
L_e8f9: jnz short L_e8fe
L_e8fb: jmp near L_e9c5
L_e8fe: sub ax,0x158
L_e901: jnz short L_e906
L_e903: jmp near L_e7c8
L_e906: dec ax
L_e907: jnz short L_e90c
L_e909: jmp near L_e815
L_e90c: dec ax
L_e90d: jz short L_e915
L_e90f: dec ax
L_e910: jz short L_e92e
L_e912: jmp near L_e796
L_e915: push word [zr_position+2]
L_e919: push word [zr_position]
L_e91d: call zm_store_position
L_e920: mov ax,0x3
L_e923: push ax
L_e924: mov ax,0xcd2e
L_e927: push ax
L_e928: call zm_send_hex_header
L_e92b: jmp near L_e815
L_e92e: push word [zr_position+2]
L_e932: push word [zr_position]
L_e936: call zm_store_position
L_e939: mov ax,0x3
L_e93c: push ax
L_e93d: mov ax,0xcd2e
L_e940: push ax
L_e941: call zm_send_hex_header
L_e944: mov ax,0x11
L_e947: push ax
L_e948: call uart_transmit_byte
L_e94b: jmp near L_e7c8
L_e94e: mov [bp-0x4],si
L_e951: mov ax,0xcd26
L_e954: push ax
L_e955: call zm_header_position
L_e958: cmp ax,[zr_position]
L_e95c: jnz short L_e964
L_e95e: cmp dx,[zr_position+2]
L_e962: jz short L_e967
L_e964: jmp near L_e7c8
L_e967: call zr_file_complete
L_e96a: or_load ax,ax
L_e96c: jz short L_e9d1
L_e96e: mov word [zr_init_frame_type],0xc
L_e974: inc word [transfer_error_count]
L_e978: mov ax,0x3
L_e97b: jmp short L_e9bc
L_e97d: dec word [bp-0x2]
L_e980: js short L_e985
L_e982: jmp near L_e796
L_e985: inc word [transfer_error_count]
L_e989: mov ax,0x1
L_e98c: jmp short L_e9bc
L_e98e: dec word [bp-0x2]
L_e991: js short L_e9b5
L_e993: push word [zr_attention_buffer]
L_e997: call zr_send_attention
L_e99a: jmp near L_e796
L_e99d: dec word [bp-0x2]
L_e9a0: js short L_e9c0
L_e9a2: call uart_clear_receive_buffer
L_e9a5: jmp short L_e993
L_e9a7: push word [zr_data_buffer]
L_e9ab: mov ax,0x400
L_e9ae: push ax
L_e9af: call zm_recv_data
L_e9b2: jmp near L_e796
L_e9b5: inc word [transfer_error_count]
L_e9b9: mov ax,0x6
L_e9bc: push ax
L_e9bd: call zm_show_status
L_e9c0: mov ax,0xffff
L_e9c3: jmp short L_e9d4
L_e9c5: mov ax,0x15
L_e9c8: jmp short L_e9bc
L_e9ca: call zr_file_complete
L_e9cd: mov_load ax,si
L_e9cf: jmp short L_e9d4
L_e9d1: mov ax,[bp-0x4]
L_e9d4: pop si
L_e9d5: mov_load sp,bp
L_e9d7: pop bp
L_e9d8: ret

zr_send_attention:
        push bp
L_e9da: mov_load bp,sp
L_e9dc: jmp short L_ea04
L_e9de: inc word [bp+0x4]
L_e9e1: mov al,[bx]
L_e9e3: cbw
L_e9e4: mov_load dx,ax
L_e9e6: sub ax,strict word 0xffdd
L_e9e9: jz short L_e9f4
L_e9eb: dec ax
L_e9ec: jz short L_ea01
L_e9ee: push dx
L_e9ef: call uart_transmit_byte
L_e9f2: jmp short L_ea04
L_e9f4: call uart_send_break
L_e9f7: push word [0x79ae]
L_e9fb: call ui_status_message
L_e9fe: pop bx
L_e9ff: jmp short L_ea04
L_ea01: call aspect_console_wait_second
L_ea04: mov bx,[bp+0x4]
L_ea07: cmp byte [bx],0x0
L_ea0a: jnz short L_e9de
L_ea0c: mov_load sp,bp
L_ea0e: pop bp
L_ea0f: ret word 0x2

zr_file_complete:
        push bp
L_ea13: mov_load bp,sp
L_ea15: sub sp,0x8
L_ea18: push word [zr_position+2]
L_ea1c: push word [zr_position]
L_ea20: call zm_update_progress
L_ea23: push word [transfer_file]
L_ea27: call crt_fclose
L_ea2a: pop bx
L_ea2b: inc ax
L_ea2c: jnz short L_ea3a
L_ea2e: mov ax,0x3
L_ea31: push ax
L_ea32: call zm_show_status
L_ea35: mov ax,0xffff
L_ea38: jmp short L_eaa8
L_ea3a: mov ax,[zr_file_mtime+2]
L_ea3d: or ax,[zr_file_mtime]
L_ea41: jz short L_eaa6
L_ea43: cmp word [config_zm_set_timestamp],0x0
L_ea48: jz short L_eaa6
L_ea4a: lea ax,[bp-0x4]
L_ea4d: push ax
L_ea4e: lea cx,[bp-0x8]
L_ea51: push cx
L_ea52: push word [zr_file_mtime+2]
L_ea56: push word [zr_file_mtime]
L_ea5a: call zr_unix_time_to_dos
L_ea5d: mov al,[bp-0x2]
L_ea60: cbw
L_ea61: mov cl,0x4
L_ea63: mov dx,[bp-0x4]
L_ea66: shl dx,cl
L_ea68: add_load ax,dx
L_ea6a: mov cl,0x5
L_ea6c: shl ax,cl
L_ea6e: mov_load dx,ax
L_ea70: mov al,[bp-0x1]
L_ea73: cbw
L_ea74: add_load dx,ax
L_ea76: mov [transfer_file_dos_date],dx
L_ea7a: mov al,[bp-0x8]
L_ea7d: cbw
L_ea7e: mov cl,0x6
L_ea80: shl ax,cl
L_ea82: mov_load cx,ax
L_ea84: mov al,[bp-0x7]
L_ea87: cbw
L_ea88: add_load cx,ax
L_ea8a: mov_load ax,cx
L_ea8c: mov cl,0x5
L_ea8e: shl ax,cl
L_ea90: mov_load cx,ax
L_ea92: mov al,[bp-0x6]
L_ea95: sar al,1
L_ea97: cbw
L_ea98: add_load cx,ax
L_ea9a: mov [transfer_file_dos_time],cx
L_ea9e: push word [zr_path_buffer]
L_eaa2: call files_receive_timestamp
L_eaa5: pop bx
L_eaa6: sub_load ax,ax
L_eaa8: mov_load sp,bp
L_eaaa: pop bp
L_eaab: ret

zr_finish:
        push si
L_eaad: sub_load ax,ax
L_eaaf: push ax
L_eab0: push ax
L_eab1: call zm_store_position
L_eab4: mov si,0x3
L_eab7: dec si
L_eab8: js short L_eae0
L_eaba: call uart_clear_receive_buffer
L_eabd: mov ax,0x8
L_eac0: push ax
L_eac1: mov ax,0xcd2e
L_eac4: push ax
L_eac5: call zm_send_hex_header
L_eac8: mov ax,0x64
L_eacb: push ax
L_eacc: call zm_read_byte
L_eacf: sub ax,strict word 0xfffd
L_ead2: jz short L_eae0
L_ead4: sub ax,strict word 0x52
L_ead7: jnz short L_eab7
L_ead9: mov ax,0x1
L_eadc: push ax
L_eadd: call zm_read_byte
L_eae0: pop si
L_eae1: ret

zr_disk_free_space:
        push bp
L_eae3: mov_load bp,sp
L_eae5: push word [bp+0x4]
L_eae8: call path_drive_number
L_eaeb: push ax
L_eaec: call dos_disk_free_bytes
L_eaef: mov_load sp,bp
L_eaf1: pop bp
L_eaf2: ret word 0x2

zr_unix_time_to_dos:
        push bp
L_eaf6: mov_load bp,sp
L_eaf8: sub sp,0xc
L_eafb: push di
L_eafc: push si
L_eafd: mov ax,0x5180
L_eb00: mov dx,0x1
L_eb03: push dx
L_eb04: push ax
L_eb05: push word [bp+0x6]
L_eb08: push word [bp+0x4]
L_eb0b: call native_long_divide_value
L_eb0e: mov [bp-0x4],ax
L_eb11: mov [bp-0x2],dx
L_eb14: mov bx,[bp+0x8]
L_eb17: mov byte [bx+0x3],0x0
L_eb1b: mov ax,0x3c
L_eb1e: cwd
L_eb1f: push dx
L_eb20: push ax
L_eb21: mov cx,0x5180
L_eb24: mov si,0x1
L_eb27: push si
L_eb28: push cx
L_eb29: push word [bp+0x6]
L_eb2c: push word [bp+0x4]
L_eb2f: call crt_lmod
L_eb32: push dx
L_eb33: push ax
L_eb34: mov_load si,ax
L_eb36: mov_load di,dx
L_eb38: call crt_lmod
L_eb3b: mov bx,[bp+0x8]
L_eb3e: mov [bx+0x2],al
L_eb41: mov ax,0x3c
L_eb44: cwd
L_eb45: push dx
L_eb46: push ax
L_eb47: push dx
L_eb48: push ax
L_eb49: push di
L_eb4a: push si
L_eb4b: call native_long_divide_value
L_eb4e: push dx
L_eb4f: push ax
L_eb50: mov_load si,ax
L_eb52: mov_load di,dx
L_eb54: call crt_lmod
L_eb57: mov bx,[bp+0x8]
L_eb5a: mov [bx+0x1],al
L_eb5d: mov ax,0x3c
L_eb60: cwd
L_eb61: push dx
L_eb62: push ax
L_eb63: push di
L_eb64: push si
L_eb65: call native_long_divide_value
L_eb68: mov bx,[bp+0x8]
L_eb6b: mov [bx],al
L_eb6d: mov word [bp-0x8],0x7b2
L_eb72: mov al,[bp-0x8]
L_eb75: and ax,strict word 0x3
L_eb78: cmp ax,strict word 0x1
L_eb7b: sbb_load bx,bx
L_eb7d: and bx,0x1
L_eb80: add bx,0x16d
L_eb84: mov_load ax,bx
L_eb86: cwd
L_eb87: cmp dx,[bp-0x2]
L_eb8a: jg short L_eba0
L_eb8c: jl short L_eb93
L_eb8e: cmp ax,[bp-0x4]
L_eb91: ja short L_eba0
L_eb93: cwd
L_eb94: sub [bp-0x4],ax
L_eb97: sbb [bp-0x2],dx
L_eb9a: add word [bp-0x8],0x1
L_eb9e: jmp short L_eb72
L_eba0: cmp bx,0x16e
L_eba4: jnz short L_ebab
L_eba6: mov ax,0x1d
L_eba9: jmp short L_ebae
L_ebab: mov ax,0x1c
L_ebae: mov [0x3ffe],ax
L_ebb1: sub_load ax,ax
L_ebb3: mov [bp-0xc],ax
L_ebb6: mov si,0x3ffc
L_ebb9: mov bx,[si]
L_ebbb: mov_load ax,bx
L_ebbd: cwd
L_ebbe: cmp dx,[bp-0x2]
L_ebc1: jg short L_ebd9
L_ebc3: jl short L_ebca
L_ebc5: cmp ax,[bp-0x4]
L_ebc8: ja short L_ebd9
L_ebca: cwd
L_ebcb: sub [bp-0x4],ax
L_ebce: sbb [bp-0x2],dx
L_ebd1: inc si
L_ebd2: inc si
L_ebd3: add word [bp-0xc],0x1
L_ebd7: jmp short L_ebb9
L_ebd9: mov al,[bp-0x4]
L_ebdc: inc al
L_ebde: mov bx,[bp+0xa]
L_ebe1: mov [bx+0x3],al
L_ebe4: mov al,[bp-0xc]
L_ebe7: inc al
L_ebe9: mov [bx+0x2],al
L_ebec: mov ax,[bp-0x8]
L_ebef: sub ax,0x7bc
L_ebf2: mov [bx],ax
L_ebf4: pop si
L_ebf5: pop di
L_ebf6: mov_load sp,bp
L_ebf8: pop bp
L_ebf9: ret word 0x8

zr_parse_radix:
        push bp
L_ebfd: mov_load bp,sp
L_ebff: sub sp,0x8
L_ec02: sub_load ax,ax
L_ec04: mov [bp-0x6],ax
L_ec07: mov [bp-0x8],ax
L_ec0a: mov [bp-0x4],ax
L_ec0d: mov ax,0x20
L_ec10: push ax
L_ec11: push word [bp+0x8]
L_ec14: call crt_strchr
L_ec17: pop bx
L_ec18: pop bx
L_ec19: mov bx,[bp+0x6]
L_ec1c: mov [bx],ax
L_ec1e: or_load ax,ax
L_ec20: jnz short L_ec30
L_ec22: push ax
L_ec23: push word [bp+0x8]
L_ec26: call crt_strchr
L_ec29: pop bx
L_ec2a: pop bx
L_ec2b: mov bx,[bp+0x6]
L_ec2e: mov [bx],ax
L_ec30: mov bx,[bp+0x6]
L_ec33: mov ax,[bx]
L_ec35: dec ax
L_ec36: mov [bp-0x2],ax
L_ec39: jmp short L_ec61
L_ec3b: push word [bp+0x4]
L_ec3e: push word [bp-0x4]
L_ec41: call zr_power
L_ec44: push dx
L_ec45: push ax
L_ec46: mov bx,[bp-0x2]
L_ec49: dec word [bp-0x2]
L_ec4c: mov al,[bx]
L_ec4e: cbw
L_ec4f: sub ax,strict word 0x30
L_ec52: cwd
L_ec53: push dx
L_ec54: push ax
L_ec55: call native_long_multiply_value
L_ec58: add [bp-0x8],ax
L_ec5b: adc [bp-0x6],dx
L_ec5e: inc word [bp-0x4]
L_ec61: mov ax,[bp-0x2]
L_ec64: cmp [bp+0x8],ax
L_ec67: jna short L_ec3b
L_ec69: mov ax,[bp-0x8]
L_ec6c: mov dx,[bp-0x6]
L_ec6f: mov_load sp,bp
L_ec71: pop bp
L_ec72: ret word 0x6

zr_power:
        push bp
L_ec76: mov_load bp,sp
L_ec78: sub sp,0x4
L_ec7b: push si
L_ec7c: mov word [bp-0x4],0x1
L_ec81: mov word [bp-0x2],0x0
L_ec86: mov si,0x1
L_ec89: jmp short L_ec99
L_ec8b: mov ax,[bp+0x6]
L_ec8e: cwd
L_ec8f: push dx
L_ec90: push ax
L_ec91: lea ax,[bp-0x4]
L_ec94: push ax
L_ec95: call aspect_long_multiply
L_ec98: inc si
L_ec99: cmp [bp+0x4],si
L_ec9c: jnl short L_ec8b
L_ec9e: mov ax,[bp-0x4]
L_eca1: mov dx,[bp-0x2]
L_eca4: pop si
L_eca5: mov_load sp,bp
L_eca7: pop bp
L_eca8: ret word 0x4
; bytes REA does not decode as code
L_ecab: db 0x00,0x00,0x00,0x00,0x00
