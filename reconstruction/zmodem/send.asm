; Recovered PCPlus 2.01 ZMODEM send (overlay 29).
; Not original source: an exact, editable re-expression of original PCPlus 2.01
; bytes (SHA-256 6401ccfddaf3aa5fe923ddeb5a76423b9216880dff6be2891e38ffcce8716904).
; Region: overlay 29, CS-relative [0xe320, 0xf040), file offset 145904, 3360 bytes.
; Names are analyst annotations (reconstruction/symbols.json for resident services);
; ext_XXXX are unnamed services outside this range.
BITS 16
CPU 8086
ORG 0xe320
%define phone_log_exists 0x3673
%define metadata_stat_file 0x3b56
%define metadata_basename 0x3ea4
%define keyboard_escape_pressed 0x3f4b
%define dos_find_first 0x5b54
%define dos_find_next 0x5b68
%define aspect_console_wait_second 0x6bb6
%define ui_write_string 0x6bf0
%define crt_strcpy 0x8268
%define crt_sprintf 0x82b6
%define crt_fclose 0x8318
%define crt_fopen 0x841a
%define crt_fread 0x845a
%define crt_fseek 0x853a
%define crt_strcat 0x8bea
%define crt_strlen 0x8d18
%define crt_longjmp 0x9065
%define crt_filelength 0x9580
%define native_long_multiply_value 0x9950
%define crt_getc 0x998a
%define native_long_divide_value 0x9a1a
%define crt_lshl_core 0x9ab4
%define aspect_long_multiply 0x9b90
%define native_long_shift_right_value 0x9d1c
%define crt_tolower 0x9d50
%define uart_transmit_byte 0xab0b
%define zm_show_file_estimate 0xd347
%define zm_update_progress 0xd4a0
%define zm_show_status 0xd617
%define zm_send_cancel 0xd675
%define zm_crc32_update 0xd67f
%define zm_send_binary_header 0xd6a9
%define zm_send_hex_header 0xd7a5
%define zm_send_data 0xd841
%define zm_get_header 0xdbdf
%define zm_store_position 0xe175
%define zm_read_byte 0xe1cd
%define zm_clear_file_status 0xe223
%define zm_start_timer 0xe245
%define zm_check_carrier 0xe28a
%define config_baud_index 0x1b86 ; DS global
%define transfer_window 0x1f76 ; DS global
%define config_zm_send_option 0x1fb6 ; DS global
%define config_zm_window 0x1fb8 ; DS global
%define config_zm_no_crc32 0x1fba ; DS global
%define zm_header_seen 0x39e6 ; DS global
%define zm_block_size 0x39e8 ; DS global
%define zs_files_sent 0x39ea ; DS global
%define zs_receiver_flags 0x39ec ; DS global
%define zm_rx_timeout 0x39ee ; DS global
%define zs_attention_string 0x39f2 ; DS global
%define zm_data_buffer 0x39f4 ; DS global
%define uart_rx_count 0x8e20 ; DS global
%define zm_tx_frame_mode 0x8fea ; DS global
%define transfer_declared_length 0x9006 ; DS global
%define zs_resend_rqinit 0x901c ; DS global
%define zs_window_size 0x9030 ; DS global
%define zs_sample_interval 0x903a ; DS global
%define zs_bytes_since_sample 0x9042 ; DS global
%define zs_receiver_buffer_size 0x9046 ; DS global
%define zs_acked_position 0x904e ; DS global
%define zs_batch_bytes_left 0xcb32 ; DS global
%define zs_frame_position 0xcb36 ; DS global
%define zs_last_rpos 0xcb50 ; DS global
%define zm_rx_header_position 0xcb58 ; DS global
%define zs_position 0xcb60 ; DS global
%define transfer_file 0xcbaa ; DS global
%define zm_zfile_convert 0xcc92 ; DS global
%define zs_zfile_transport 0xcc98 ; DS global
%define zm_rx_header 0xcd26 ; DS global
%define zm_tx_header 0xcd2e ; DS global
%define transfer_file_dos_date 0xcd3a ; DS global
%define zm_zfile_manage 0xcd4c ; DS global
%define transfer_file_dos_time 0xcd76 ; DS global
%define transfer_error_count 0xcd8a ; DS global
%define zm_start_position 0xce66 ; DS global
%define zs_batch_files_left 0xcee8 ; DS global
%define zs_file_eof 0xcf3a ; DS global
%define zm_transfer_status 0xcffc ; DS global
%define zs_same_rpos_count 0xd000 ; DS global
%define zs_max_block_size 0xd002 ; DS global
%define zm_escape_controls 0xd006 ; DS global
%include "encodings.inc"
%include "lift.inc"


zs_entry:
        push bp
L_e321: mov_load bp,sp
L_e323: mov word [zm_transfer_status],0x0
L_e329: sub_load ax,ax
L_e32b: mov [zs_batch_bytes_left+2],ax
L_e32e: mov [zs_batch_bytes_left],ax
L_e331: mov word [zm_rx_timeout],0x258
L_e337: mov word [zs_resend_rqinit],0x1
L_e33d: cmp word [config_zm_send_option],0x2
L_e342: jnz short L_e349
L_e344: mov byte [zm_zfile_convert],0x3
L_e349: push word [bp+0x4]
L_e34c: call zs_tally_batch
L_e34f: sub_load ax,ax
L_e351: push ax
L_e352: push ax
L_e353: call zm_store_position
L_e356: sub_load ax,ax
L_e358: push ax
L_e359: mov ax,0xcd2e
L_e35c: push ax
L_e35d: call zm_send_hex_header
L_e360: push word [bp+0x4]
L_e363: call zs_send_batch
L_e366: inc ax
L_e367: jnz short L_e372
L_e369: mov word [zm_transfer_status],0x80
L_e36f: call zm_send_cancel
L_e372: mov ax,[zm_transfer_status]
L_e375: mov_load sp,bp
L_e377: pop bp
L_e378: ret word 0x2

zs_send_batch:
        push bp
L_e37c: mov_load bp,sp
L_e37e: sub sp,0x3c
L_e381: mov word [zs_frame_position],0xffff
L_e387: mov word [zs_frame_position+2],0xffff
L_e38d: push word [bp+0x4]
L_e390: mov ax,0xce6a
L_e393: push ax
L_e394: call crt_strcpy
L_e397: pop bx
L_e398: pop bx
L_e399: sub_load ax,ax
L_e39b: push ax
L_e39c: call dos_find_first
L_e39f: pop bx
L_e3a0: or_load ax,ax
L_e3a2: jz short L_e3df
L_e3a4: mov ax,0xceea
L_e3a7: push ax
L_e3a8: lea ax,[bp-0x3c]
L_e3ab: push ax
L_e3ac: call crt_strcpy
L_e3af: pop bx
L_e3b0: pop bx
L_e3b1: mov ax,0xced2
L_e3b4: push ax
L_e3b5: lea ax,[bp-0x3c]
L_e3b8: push ax
L_e3b9: call crt_strcat
L_e3bc: pop bx
L_e3bd: pop bx
L_e3be: lea ax,[bp-0x3c]
L_e3c1: push ax
L_e3c2: call phone_log_exists
L_e3c5: pop bx
L_e3c6: or_load ax,ax
L_e3c8: jz short L_e3d4
L_e3ca: lea ax,[bp-0x3c]
L_e3cd: push ax
L_e3ce: call zs_open_and_send_file
L_e3d1: inc ax
L_e3d2: jz short L_e3ed
L_e3d4: sub_load ax,ax
L_e3d6: push ax
L_e3d7: call dos_find_next
L_e3da: pop bx
L_e3db: or_load ax,ax
L_e3dd: jnz short L_e3a4
L_e3df: cmp word [zs_files_sent],0x0
L_e3e4: jnz short L_e3f2
L_e3e6: mov ax,0xd
L_e3e9: push ax
L_e3ea: call zm_show_status
L_e3ed: mov ax,0xffff
L_e3f0: jmp short L_e3f7
L_e3f2: call zs_finish
L_e3f5: sub_load ax,ax
L_e3f7: mov_load sp,bp
L_e3f9: pop bp
L_e3fa: ret word 0x2

zs_open_and_send_file:
        push bp
L_e3fe: mov_load bp,sp
L_e400: push si
L_e401: mov si,[bp+0x4]
L_e404: call zm_clear_file_status
L_e407: mov ax,0x73e
L_e40a: push ax
L_e40b: push word [transfer_window]
L_e40f: push si
L_e410: call metadata_basename
L_e413: pop bx
L_e414: push ax
L_e415: call ui_write_string
L_e418: push si
L_e419: call metadata_basename
L_e41c: pop bx
L_e41d: push ax
L_e41e: call metadata_stat_file
L_e421: pop bx
L_e422: mov ax,0x79fe
L_e425: push ax
L_e426: push si
L_e427: call crt_fopen
L_e42a: pop bx
L_e42b: pop bx
L_e42c: mov [transfer_file],ax
L_e42f: or_load ax,ax
L_e431: jnz short L_e440
L_e433: mov ax,0xd
L_e436: push ax
L_e437: call zm_show_status
L_e43a: inc word [zm_transfer_status]
L_e43e: jmp short L_e46e
L_e440: mov word [zs_file_eof],0x0
L_e446: mov ax,0x1
L_e449: push ax
L_e44a: call zm_show_file_estimate
L_e44d: inc word [zs_files_sent]
L_e451: push si
L_e452: call zs_start_file
L_e455: inc ax
L_e456: jz short L_e45f
L_e458: sub ax,strict word 0x6
L_e45b: jz short L_e464
L_e45d: jmp short L_e46e
L_e45f: mov ax,0xffff
L_e462: jmp short L_e470
L_e464: mov ax,0x13
L_e467: push ax
L_e468: call zm_show_status
L_e46b: call aspect_console_wait_second
L_e46e: sub_load ax,ax
L_e470: pop si
L_e471: mov_load sp,bp
L_e473: pop bp
L_e474: ret word 0x2

zs_start_file:
        push bp
L_e478: mov_load bp,sp
L_e47a: sub sp,0x6
L_e47d: push di
L_e47e: push si
L_e47f: mov bx,[transfer_file]
L_e483: mov al,[bx+0x7]
L_e486: sub_load ah,ah
L_e488: push ax
L_e489: call crt_filelength
L_e48c: pop bx
L_e48d: mov [transfer_declared_length],ax
L_e490: mov [transfer_declared_length+2],dx
L_e494: call keyboard_escape_pressed
L_e497: or_load ax,ax
L_e499: jz short L_e4af
L_e49b: mov ax,0xb
L_e49e: push ax
L_e49f: call zm_show_status
L_e4a2: mov ax,0xffff
L_e4a5: push ax
L_e4a6: mov ax,0xcd94
L_e4a9: push ax
L_e4aa: call crt_longjmp
L_e4ad: pop bx
L_e4ae: pop bx
L_e4af: call zm_check_carrier
L_e4b2: cmp word [zm_header_seen],0x0
L_e4b7: jnz short L_e4c6
L_e4b9: call zs_wait_for_receiver
L_e4bc: or_load ax,ax
L_e4be: jz short L_e4c6
L_e4c0: mov ax,0xffff
L_e4c3: jmp near L_e5ee
L_e4c6: push word [bp+0x4]
L_e4c9: call metadata_basename
L_e4cc: pop bx
L_e4cd: mov_load di,ax
L_e4cf: jmp short L_e4e3
L_e4d1: mov al,[di]
L_e4d3: inc di
L_e4d4: cbw
L_e4d5: push ax
L_e4d6: call crt_tolower
L_e4d9: pop bx
L_e4da: mov_load bx,si
L_e4dc: inc si
L_e4dd: mov [bx],al
L_e4df: cmp al,0x2f
L_e4e1: jnz short L_e4e7
L_e4e3: mov si,[zm_data_buffer]
L_e4e7: cmp byte [di],0x0
L_e4ea: jnz short L_e4d1
L_e4ec: inc si
L_e4ed: mov byte [si-0x1],0x0
L_e4f1: mov_load di,si
L_e4f3: jmp short L_e4fa
L_e4f5: inc si
L_e4f6: mov byte [si-0x1],0x0
L_e4fa: mov ax,[zm_data_buffer]
L_e4fd: add ah,0x4
L_e500: cmp_load ax,si
L_e502: ja short L_e4f5
L_e504: mov bx,[bp+0x4]
L_e507: cmp byte [bx],0x0
L_e50a: jz short L_e543
L_e50c: mov ax,0xcda8
L_e50f: push ax
L_e510: mov cx,0xcdc4
L_e513: push cx
L_e514: call zs_unpack_dos_timestamp
L_e517: mov ax,0xcda8
L_e51a: push ax
L_e51b: mov ax,0xcdc4
L_e51e: push ax
L_e51f: call zs_dos_time_to_unix
L_e522: push word [zs_batch_bytes_left+2]
L_e526: push word [zs_batch_bytes_left]
L_e52a: push word [zs_batch_files_left]
L_e52e: push dx
L_e52f: push ax
L_e530: push word [transfer_declared_length+2]
L_e534: push word [transfer_declared_length]
L_e538: mov ax,0x7a01
L_e53b: push ax
L_e53c: push di
L_e53d: call crt_sprintf
L_e540: add sp,0x12
L_e543: mov ax,0x93e
L_e546: push ax
L_e547: push word [transfer_window]
L_e54b: cmp word [zm_tx_frame_mode],0x0
L_e550: jz short L_e557
L_e552: mov ax,0x7862
L_e555: jmp short L_e55a
L_e557: mov ax,0x786a
L_e55a: push ax
L_e55b: call ui_write_string
L_e55e: mov ax,[transfer_declared_length]
L_e561: mov dx,[transfer_declared_length+2]
L_e565: sub [zs_batch_bytes_left],ax
L_e569: sbb [zs_batch_bytes_left+2],dx
L_e56d: dec word [zs_batch_files_left]
L_e571: cmp word [zs_batch_files_left],0x0
L_e576: jg short L_e580
L_e578: sub_load ax,ax
L_e57a: mov [zs_batch_bytes_left+2],ax
L_e57d: mov [zs_batch_bytes_left],ax
L_e580: cmp word [zs_batch_bytes_left+2],0x0
L_e585: jnl short L_e58f
L_e587: sub_load ax,ax
L_e589: mov [zs_batch_bytes_left+2],ax
L_e58c: mov [zs_batch_bytes_left],ax
L_e58f: mov bx,[zm_data_buffer]
L_e593: cmp byte [bx+0x7d],0x0
L_e597: jz short L_e5a1
L_e599: mov word [zm_block_size],0x400
L_e59f: jmp short L_e5cf
L_e5a1: mov ax,[transfer_declared_length]
L_e5a4: add ax,strict word 0x7f
L_e5a7: adc dx,0x0
L_e5aa: mov cl,0x7
L_e5ac: call native_long_shift_right_value
L_e5af: mov bx,[zm_data_buffer]
L_e5b3: mov [bx+0x7f],al
L_e5b6: mov ax,[transfer_declared_length]
L_e5b9: mov dx,[transfer_declared_length+2]
L_e5bd: add ax,strict word 0x7f
L_e5c0: adc dx,0x0
L_e5c3: mov cl,0xf
L_e5c5: call native_long_shift_right_value
L_e5c8: mov bx,[zm_data_buffer]
L_e5cc: mov [bx+0x7e],al
L_e5cf: cmp word [zm_header_seen],0x0
L_e5d4: jz short L_e5ec
L_e5d6: push word [zm_data_buffer]
L_e5da: push di
L_e5db: call crt_strlen
L_e5de: pop bx
L_e5df: sub ax,[zm_data_buffer]
L_e5e3: add_load di,ax
L_e5e5: inc di
L_e5e6: push di
L_e5e7: call zs_send_file
L_e5ea: jmp short L_e5ee
L_e5ec: sub_load ax,ax
L_e5ee: pop si
L_e5ef: pop di
L_e5f0: mov_load sp,bp
L_e5f2: pop bp
L_e5f3: ret word 0x2

zs_wait_for_receiver:
        push bp
L_e5f7: mov_load bp,sp
L_e5f9: sub sp,0x2
L_e5fc: push di
L_e5fd: push si
L_e5fe: sub_load di,di
L_e600: mov byte [bp-0x1],0x0
L_e604: mov ax,0x32
L_e607: push ax
L_e608: call zm_read_byte
L_e60b: mov_load si,ax
L_e60d: inc ax
L_e60e: inc ax
L_e60f: jz short L_e61d
L_e611: sub ax,strict word 0x1a
L_e614: jz short L_e636
L_e616: sub ax,strict word 0x12
L_e619: jz short L_e651
L_e61b: jmp short L_e64a
L_e61d: cmp word [zs_resend_rqinit],0x0
L_e622: jz short L_e62e
L_e624: sub_load ax,ax
L_e626: push ax
L_e627: mov ax,0xcd2e
L_e62a: push ax
L_e62b: call zm_send_hex_header
L_e62e: inc di
L_e62f: cmp di,0xb
L_e632: jl short L_e64a
L_e634: jmp short L_e661
L_e636: mov ax,0x14
L_e639: push ax
L_e63a: call zm_read_byte
L_e63d: mov_load si,ax
L_e63f: cmp si,0x18
L_e642: jnz short L_e64a
L_e644: cmp byte [bp-0x1],0x18
L_e648: jz short L_e66c
L_e64a: mov_load ax,si
L_e64c: mov [bp-0x1],al
L_e64f: jmp short L_e604
L_e651: call zs_init
L_e654: or_load ax,ax
L_e656: jz short L_e65d
L_e658: mov ax,0xffff
L_e65b: jmp short L_e66f
L_e65d: sub_load ax,ax
L_e65f: jmp short L_e66f
L_e661: inc word [transfer_error_count]
L_e665: mov ax,0x1
L_e668: push ax
L_e669: call zm_show_status
L_e66c: mov ax,0x1
L_e66f: pop si
L_e670: pop di
L_e671: mov_load sp,bp
L_e673: pop bp
L_e674: ret

zs_read_block:
        push si
L_e676: push word [transfer_file]
L_e67a: push word [zm_block_size]
L_e67e: mov ax,0x1
L_e681: push ax
L_e682: push word [zm_data_buffer]
L_e686: call crt_fread
L_e689: add sp,0x8
L_e68c: mov_load si,ax
L_e68e: cmp [zm_block_size],si
L_e692: jng short L_e69a
L_e694: mov word [zs_file_eof],0x1
L_e69a: pop si
L_e69b: ret

zs_init:
        push si
L_e69d: mov si,0xa
L_e6a0: dec si
L_e6a1: js short L_e6ae
L_e6a3: mov ax,0xcd26
L_e6a6: push ax
L_e6a7: call zm_get_header
L_e6aa: inc ax
L_e6ab: inc ax
L_e6ac: jnz short L_e6b1
L_e6ae: jmp near L_e7a2
L_e6b1: dec ax
L_e6b2: dec ax
L_e6b3: jz short L_e6cd
L_e6b5: dec ax
L_e6b6: jz short L_e6f9
L_e6b8: sub ax,strict word 0xd
L_e6bb: jz short L_e6d6
L_e6bd: dec ax
L_e6be: dec ax
L_e6bf: jnz short L_e6c4
L_e6c1: jmp near L_e7a2
L_e6c4: dec ax
L_e6c5: dec ax
L_e6c6: jz short L_e6ee
L_e6c8: mov ax,0x6
L_e6cb: jmp short L_e6e4
L_e6cd: cmp byte [zm_rx_header+3],0x12
L_e6d2: jz short L_e6a0
L_e6d4: jmp short L_e6c8
L_e6d6: push word [zm_rx_header_position+2]
L_e6da: push word [zm_rx_header_position]
L_e6de: call zm_store_position
L_e6e1: mov ax,0x3
L_e6e4: push ax
L_e6e5: mov ax,0xcd2e
L_e6e8: push ax
L_e6e9: call zm_send_hex_header
L_e6ec: jmp short L_e6a0
L_e6ee: sub_load ax,ax
L_e6f0: push ax
L_e6f1: push ax
L_e6f2: call zm_store_position
L_e6f5: sub_load ax,ax
L_e6f7: jmp short L_e6e4
L_e6f9: mov word [zs_resend_rqinit],0x0
L_e6ff: mov al,[zm_rx_header+3]
L_e702: sub_load ah,ah
L_e704: mov [zs_receiver_flags],ax
L_e707: cmp word [config_zm_no_crc32],0x0
L_e70c: jnz short L_e71d
L_e70e: test byte [zs_receiver_flags],0x20
L_e713: jz short L_e71d
L_e715: mov word [zm_tx_frame_mode],0x1
L_e71b: jmp short L_e723
L_e71d: mov word [zm_tx_frame_mode],0x0
L_e723: mov al,[zs_receiver_flags]
L_e726: and ax,strict word 0x40
L_e729: or [zm_escape_controls],ax
L_e72d: mov al,[zm_rx_header]
L_e730: mov ah,[zm_rx_header+1]
L_e734: mov [zs_receiver_buffer_size],ax
L_e737: test byte [zs_receiver_flags],0x1
L_e73c: jnz short L_e744
L_e73e: mov word [zs_window_size],0x0
L_e744: or_load ax,ax
L_e746: jz short L_e757
L_e748: mov ax,[zm_block_size]
L_e74b: cmp [zs_receiver_buffer_size],ax
L_e74f: jnc short L_e757
L_e751: mov ax,[zs_receiver_buffer_size]
L_e754: mov [zm_block_size],ax
L_e757: mov bx,[config_baud_index]
L_e75b: shl bx,1
L_e75d: shl bx,1
L_e75f: cmp word [bx+0x3272],0x0
L_e764: jl short L_e775
L_e766: jg short L_e770
L_e768: cmp word [bx+0x3270],0x12c
L_e76e: jna short L_e775
L_e770: mov ax,0x400
L_e773: jmp short L_e778
L_e775: mov ax,0x100
L_e778: mov [zm_block_size],ax
L_e77b: cmp word [config_zm_window],0x0
L_e780: jz short L_e797
L_e782: mov ax,[config_zm_window]
L_e785: mov [zs_window_size],ax
L_e788: shr ax,1
L_e78a: shr ax,1
L_e78c: mov [zs_sample_interval],ax
L_e78f: cmp ax,0x400
L_e792: jnc short L_e797
L_e794: mov [zm_block_size],ax
L_e797: mov ax,[zm_block_size]
L_e79a: mov [zs_max_block_size],ax
L_e79d: call zs_send_sinit
L_e7a0: pop si
L_e7a1: ret
L_e7a2: mov ax,0xffff
L_e7a5: pop si
L_e7a6: ret

zs_send_sinit:
        push si
L_e7a8: cmp byte [zs_attention_string],0x0
L_e7ad: jnz short L_e7c1
L_e7af: cmp word [zm_escape_controls],0x0
L_e7b4: jz short L_e7bd
L_e7b6: test byte [zs_receiver_flags],0x40
L_e7bb: jz short L_e7c1
L_e7bd: sub_load ax,ax
L_e7bf: pop si
L_e7c0: ret
L_e7c1: sub_load si,si
L_e7c3: sub_load ax,ax
L_e7c5: push ax
L_e7c6: push ax
L_e7c7: call zm_store_position
L_e7ca: cmp word [zm_escape_controls],0x0
L_e7cf: jz short L_e7e3
L_e7d1: or byte [zm_tx_header+3],0x40
L_e7d6: mov ax,0x2
L_e7d9: push ax
L_e7da: mov ax,0xcd2e
L_e7dd: push ax
L_e7de: call zm_send_hex_header
L_e7e1: jmp short L_e7ee
L_e7e3: mov ax,0x2
L_e7e6: push ax
L_e7e7: mov ax,0xcd2e
L_e7ea: push ax
L_e7eb: call zm_send_binary_header
L_e7ee: mov ax,0x39f2
L_e7f1: push ax
L_e7f2: push ax
L_e7f3: call crt_strlen
L_e7f6: pop bx
L_e7f7: inc ax
L_e7f8: push ax
L_e7f9: mov ax,0x6b
L_e7fc: push ax
L_e7fd: call zm_send_data
L_e800: mov ax,0xcd26
L_e803: push ax
L_e804: call zm_get_header
L_e807: sub ax,strict word 0x3
L_e80a: jz short L_e7bd
L_e80c: sub ax,strict word 0xd
L_e80f: jz short L_e81c
L_e811: inc si
L_e812: cmp si,0xa
L_e815: jng short L_e7c3
L_e817: mov ax,0xa
L_e81a: jmp short L_e81f
L_e81c: mov ax,0x15
L_e81f: push ax
L_e820: call zm_show_status
L_e823: mov ax,0xffff
L_e826: pop si
L_e827: ret

zs_send_file:
        push bp
L_e829: mov_load bp,sp
L_e82b: sub sp,0x4
L_e82e: push si
L_e82f: cmp word [config_zm_send_option],0x3
L_e834: jnz short L_e83b
L_e836: or byte [zm_zfile_manage],0x4
L_e83b: cmp word [config_zm_send_option],0x0
L_e840: jnz short L_e847
L_e842: or byte [zm_zfile_manage],0x7
L_e847: mov al,[zm_zfile_convert]
L_e84a: mov [zm_tx_header+3],al
L_e84d: mov al,[zm_zfile_manage]
L_e850: mov [zm_tx_header+2],al
L_e853: mov al,[zs_zfile_transport]
L_e856: mov [zm_tx_header+1],al
L_e859: mov byte [zm_tx_header],0x0
L_e85e: mov ax,0x4
L_e861: push ax
L_e862: mov ax,0xcd2e
L_e865: push ax
L_e866: call zm_send_binary_header
L_e869: push word [bp+0x6]
L_e86c: push word [bp+0x4]
L_e86f: mov ax,0x6b
L_e872: push ax
L_e873: call zm_send_data
L_e876: mov ax,0xcd26
L_e879: push ax
L_e87a: call zm_get_header
L_e87d: mov_load si,ax
L_e87f: inc ax
L_e880: inc ax
L_e881: cmp ax,strict word 0x12
L_e884: ja short L_e82f
L_e886: shl ax,1
L_e888: xchg ax,bx
L_e889: jmp word near [cs:bx-0x1772]
; jump table
L_e88e: dw L_e959,L_e82f,L_e82f,L_e876,L_e82f,L_e82f,L_e82f,L_e924,L_e82f,L_e959,L_e959,L_e930,L_e82f,L_e82f,L_e82f,L_e8b4,L_e82f,L_e82f,L_e959
L_e8b4: mov word [bp-0x4],0xffff
L_e8b9: mov word [bp-0x2],0xffff
L_e8be: jmp short L_e8e3
L_e8c0: sub word [zm_rx_header_position],0x1
L_e8c5: sbb word [zm_rx_header_position+2],0x0
L_e8ca: mov ax,[zm_rx_header_position+2]
L_e8cd: or ax,[zm_rx_header_position]
L_e8d1: jz short L_e8f2
L_e8d3: push si
L_e8d4: push word [bp-0x2]
L_e8d7: push word [bp-0x4]
L_e8da: call zm_crc32_update
L_e8dd: mov [bp-0x4],ax
L_e8e0: mov [bp-0x2],dx
L_e8e3: push word [transfer_file]
L_e8e7: call crt_getc
L_e8ea: pop bx
L_e8eb: mov_load si,ax
L_e8ed: cmp si,0xffffffffffffffff
L_e8f0: jnz short L_e8c0
L_e8f2: sub_load ax,ax
L_e8f4: push ax
L_e8f5: push ax
L_e8f6: push ax
L_e8f7: push word [transfer_file]
L_e8fb: call crt_fseek
L_e8fe: add sp,0x8
L_e901: mov ax,[bp-0x4]
L_e904: mov dx,[bp-0x2]
L_e907: not ax
L_e909: not dx
L_e90b: mov [bp-0x4],ax
L_e90e: mov [bp-0x2],dx
L_e911: push dx
L_e912: push ax
L_e913: call zm_store_position
L_e916: mov ax,0xd
L_e919: push ax
L_e91a: mov ax,0xcd2e
L_e91d: push ax
L_e91e: call zm_send_binary_header
L_e921: jmp near L_e876
L_e924: push word [transfer_file]
L_e928: call crt_fclose
L_e92b: pop bx
L_e92c: mov_load ax,si
L_e92e: jmp short L_e993
L_e930: mov ax,[zm_rx_header_position+2]
L_e933: or ax,[zm_rx_header_position]
L_e937: jz short L_e95e
L_e939: sub_load ax,ax
L_e93b: push ax
L_e93c: push word [zm_rx_header_position+2]
L_e940: push word [zm_rx_header_position]
L_e944: push word [transfer_file]
L_e948: call crt_fseek
L_e94b: add sp,0x8
L_e94e: or_load ax,ax
L_e950: jz short L_e95e
L_e952: mov ax,0x4
L_e955: push ax
L_e956: call zm_show_status
L_e959: mov ax,0xffff
L_e95c: jmp short L_e993
L_e95e: mov ax,[zm_rx_header_position]
L_e961: mov dx,[zm_rx_header_position+2]
L_e965: mov [zs_position],ax
L_e968: mov [zs_position+2],dx
L_e96c: mov [zs_frame_position],ax
L_e96f: mov [zs_frame_position+2],dx
L_e973: sub ax,strict word 0x1
L_e976: sbb dx,0x0
L_e979: mov [zs_last_rpos],ax
L_e97c: mov [zs_last_rpos+2],dx
L_e980: mov ax,[zs_position+2]
L_e983: or ax,[zs_position]
L_e987: jz short L_e990
L_e989: mov ax,0x16
L_e98c: push ax
L_e98d: call zm_show_status
L_e990: call zs_send_data
L_e993: pop si
L_e994: mov_load sp,bp
L_e996: pop bp
L_e997: ret word 0x4

zs_send_data:
        push bp
L_e99b: mov_load bp,sp
L_e99d: sub sp,0xe
L_e9a0: push di
L_e9a1: push si
L_e9a2: sub_load ax,ax
L_e9a4: mov [bp-0x4],ax
L_e9a7: mov [bp-0x6],ax
L_e9aa: mov word [bp-0xc],0x1
L_e9af: mov [zs_acked_position+2],ax
L_e9b2: mov [zs_acked_position],ax
L_e9b5: mov [bp-0xa],ax
L_e9b8: mov [zs_same_rpos_count],ax
L_e9bb: mov word [zs_bytes_since_sample],0x0
L_e9c1: push word [zs_position+2]
L_e9c5: push word [zs_position]
L_e9c9: call zm_store_position
L_e9cc: cmp word [bp-0xc],0x0
L_e9d0: jz short L_e9e8
L_e9d2: mov ax,[zs_position]
L_e9d5: mov dx,[zs_position+2]
L_e9d9: mov [zm_start_position],ax
L_e9dc: mov [zm_start_position+2],dx
L_e9e0: call zm_start_timer
L_e9e3: mov word [bp-0xc],0x0
L_e9e8: mov ax,0xa
L_e9eb: push ax
L_e9ec: mov ax,0xcd2e
L_e9ef: push ax
L_e9f0: call zm_send_binary_header
L_e9f3: call zs_read_block
L_e9f6: mov_load di,ax
L_e9f8: cmp word [zs_file_eof],0x0
L_e9fd: jz short L_ea04
L_e9ff: mov si,0x68
L_ea02: jmp short L_ea54
L_ea04: cmp word [bp-0xa],0x3
L_ea08: jng short L_ea0f
L_ea0a: mov si,0x6b
L_ea0d: jmp short L_ea54
L_ea0f: mov ax,[zs_frame_position]
L_ea12: mov dx,[zs_frame_position+2]
L_ea16: cmp [zs_last_rpos],ax
L_ea1a: jnz short L_ea22
L_ea1c: cmp [zs_last_rpos+2],dx
L_ea20: jz short L_ea0a
L_ea22: cmp word [zs_receiver_buffer_size],0x0
L_ea27: jz short L_ea32
L_ea29: sub [bp-0xe],di
L_ea2c: cmp word [bp-0xe],0x0
L_ea30: jng short L_ea0a
L_ea32: cmp word [zs_window_size],0x0
L_ea37: jz short L_ea51
L_ea39: mov ax,[zs_sample_interval]
L_ea3c: add [zs_bytes_since_sample],di
L_ea40: cmp [zs_bytes_since_sample],ax
L_ea44: jc short L_ea51
L_ea46: mov word [zs_bytes_since_sample],0x0
L_ea4c: mov si,0x6a
L_ea4f: jmp short L_ea54
L_ea51: mov si,0x69
L_ea54: call keyboard_escape_pressed
L_ea57: or_load ax,ax
L_ea59: jz short L_ea6f
L_ea5b: mov ax,0xb
L_ea5e: push ax
L_ea5f: call zm_show_status
L_ea62: mov ax,0xffff
L_ea65: push ax
L_ea66: mov ax,0xcd94
L_ea69: push ax
L_ea6a: call crt_longjmp
L_ea6d: pop bx
L_ea6e: pop bx
L_ea6f: call zm_check_carrier
L_ea72: push word [zm_data_buffer]
L_ea76: push di
L_ea77: push si
L_ea78: call zm_send_data
L_ea7b: mov ax,[zm_block_size]
L_ea7e: cmp [zs_max_block_size],ax
L_ea82: jng short L_eac3
L_ea84: mov ax,[bp-0x6]
L_ea87: mov dx,[bp-0x4]
L_ea8a: cmp [zs_position+2],dx
L_ea8e: jl short L_eac3
L_ea90: jg short L_ea98
L_ea92: cmp [zs_position],ax
L_ea96: jna short L_eac3
L_ea98: shl word [zm_block_size],1
L_ea9c: mov ax,0x3
L_ea9f: cwd
L_eaa0: push dx
L_eaa1: push ax
L_eaa2: mov bx,[config_baud_index]
L_eaa6: shl bx,1
L_eaa8: shl bx,1
L_eaaa: push word [bx+0x3272]
L_eaae: push word [bx+0x3270]
L_eab2: call native_long_divide_value
L_eab5: add ax,[zs_position]
L_eab9: adc dx,[zs_position+2]
L_eabd: mov [bp-0x6],ax
L_eac0: mov [bp-0x4],dx
L_eac3: mov_load ax,di
L_eac5: cwd
L_eac6: add [zs_position],ax
L_eaca: adc [zs_position+2],dx
L_eace: mov ax,[zs_position]
L_ead1: mov dx,[zs_position+2]
L_ead5: mov [zs_frame_position],ax
L_ead8: mov [zs_frame_position+2],dx
L_eadc: push dx
L_eadd: push ax
L_eade: call zm_update_progress
L_eae1: cmp si,0x6b
L_eae4: jnz short L_eae9
L_eae6: jmp near L_ecdc
L_eae9: mov [bp-0x2],si
L_eaec: mov di,[bp-0x8]
L_eaef: cmp word [uart_rx_count],0x0
L_eaf4: jnz short L_eaf9
L_eaf6: jmp near L_eb7e
L_eaf9: mov ax,0x1
L_eafc: push ax
L_eafd: call zm_read_byte
L_eb00: sub ax,strict word 0x13
L_eb03: jz short L_eb19
L_eb05: sub ax,strict word 0x5
L_eb08: jz short L_eb22
L_eb0a: sub ax,strict word 0x12
L_eb0d: jz short L_eb22
L_eb0f: sub ax,strict word 0x69
L_eb12: jz short L_eb19
L_eb14: inc word [bp-0xa]
L_eb17: jmp short L_eaef
L_eb19: mov ax,0x64
L_eb1c: push ax
L_eb1d: call zm_read_byte
L_eb20: jmp short L_eb14
L_eb22: mov ax,0x1
L_eb25: push ax
L_eb26: call zs_handle_response
L_eb29: mov_load di,ax
L_eb2b: cmp di,0x3
L_eb2e: jz short L_eaef
L_eb30: mov ax,0x3
L_eb33: cwd
L_eb34: push dx
L_eb35: push ax
L_eb36: mov bx,[config_baud_index]
L_eb3a: shl bx,1
L_eb3c: shl bx,1
L_eb3e: push word [bx+0x3272]
L_eb42: push word [bx+0x3270]
L_eb46: call native_long_divide_value
L_eb49: add ax,[zs_position]
L_eb4d: adc dx,[zs_position+2]
L_eb51: mov [bp-0x6],ax
L_eb54: mov [bp-0x4],dx
L_eb57: inc word [transfer_error_count]
L_eb5b: mov ax,0x6
L_eb5e: push ax
L_eb5f: call zm_show_status
L_eb62: mov ax,0x123e
L_eb65: push ax
L_eb66: push word [transfer_window]
L_eb6a: mov ax,0x2dd6
L_eb6d: push ax
L_eb6e: call ui_write_string
L_eb71: push word [zs_position+2]
L_eb75: push word [zs_position]
L_eb79: call zm_update_progress
L_eb7c: jmp short L_ebb6
L_eb7e: cmp word [zs_window_size],0x0
L_eb83: jz short L_ebfe
L_eb85: mov si,[bp-0x2]
L_eb88: mov ax,[zs_position]
L_eb8b: sub ax,[zs_acked_position]
L_eb8f: cmp ax,[zs_window_size]
L_eb93: jc short L_ebfe
L_eb95: cmp si,0x6a
L_eb98: jz short L_eba8
L_eb9a: push word [zm_data_buffer]
L_eb9e: sub_load ax,ax
L_eba0: push ax
L_eba1: mov si,0x6a
L_eba4: push si
L_eba5: call zm_send_data
L_eba8: mov ax,0x1
L_ebab: push ax
L_ebac: call zs_handle_response
L_ebaf: mov_load di,ax
L_ebb1: cmp di,0x3
L_ebb4: jz short L_eb88
L_ebb6: push word [zm_data_buffer]
L_ebba: sub_load ax,ax
L_ebbc: push ax
L_ebbd: mov ax,0x68
L_ebc0: push ax
L_ebc1: call zm_send_data
L_ebc4: mov_load ax,di
L_ebc6: cmp ax,strict word 0x9
L_ebc9: jnz short L_ebce
L_ebcb: jmp near L_ec53
L_ebce: ja short L_ebe2
L_ebd0: dec al
L_ebd2: jnz short L_ebd7
L_ebd4: jmp near L_ecea
L_ebd7: sub al,0x2
L_ebd9: jz short L_ec53
L_ebdb: sub al,0x2
L_ebdd: jnz short L_ebe2
L_ebdf: jmp near L_ecee
L_ebe2: mov ax,0x15
L_ebe5: push ax
L_ebe6: call zm_show_status
L_ebe9: cmp word [transfer_file],0x0
L_ebee: jz short L_ebf8
L_ebf0: push word [transfer_file]
L_ebf4: call crt_fclose
L_ebf7: pop bx
L_ebf8: mov ax,0xffff
L_ebfb: jmp near L_ecf8
L_ebfe: mov [bp-0x8],di
L_ec01: cmp word [zs_file_eof],0x0
L_ec06: jnz short L_ec0b
L_ec08: jmp near L_e9f3
L_ec0b: push word [zs_position+2]
L_ec0f: push word [zs_position]
L_ec13: call zm_update_progress
L_ec16: mov [bp-0x8],di
L_ec19: push word [zs_position+2]
L_ec1d: push word [zs_position]
L_ec21: call zm_store_position
L_ec24: mov ax,0xb
L_ec27: push ax
L_ec28: mov ax,0xcd2e
L_ec2b: push ax
L_ec2c: call zm_send_binary_header
L_ec2f: sub_load ax,ax
L_ec31: push ax
L_ec32: call zs_handle_response
L_ec35: cmp ax,strict word 0x9
L_ec38: jnz short L_ec3d
L_ec3a: jmp near L_e9bb
L_ec3d: ja short L_ebf0
L_ec3f: dec al
L_ec41: jnz short L_ec46
L_ec43: jmp near L_ecea
L_ec46: sub al,0x2
L_ec48: jz short L_ec19
L_ec4a: sub al,0x2
L_ec4c: jnz short L_ec51
L_ec4e: jmp near L_ecee
L_ec51: jmp short L_ebf0
L_ec53: mov [bp-0x8],di
L_ec56: cmp word [uart_rx_count],0x0
L_ec5b: jnz short L_ec60
L_ec5d: jmp near L_e9bb
L_ec60: mov ax,0x1
L_ec63: push ax
L_ec64: call zm_read_byte
L_ec67: sub ax,strict word 0x13
L_ec6a: jz short L_ec7b
L_ec6c: sub ax,strict word 0x5
L_ec6f: jz short L_ec84
L_ec71: sub ax,strict word 0x12
L_ec74: jz short L_ec84
L_ec76: sub ax,strict word 0x69
L_ec79: jnz short L_ec56
L_ec7b: mov ax,0x64
L_ec7e: push ax
L_ec7f: call zm_read_byte
L_ec82: jmp short L_ec56
L_ec84: mov ax,0x1
L_ec87: push ax
L_ec88: call zs_handle_response
L_ec8b: mov_load di,ax
L_ec8d: mov ax,0x3
L_ec90: cwd
L_ec91: push dx
L_ec92: push ax
L_ec93: mov bx,[config_baud_index]
L_ec97: shl bx,1
L_ec99: shl bx,1
L_ec9b: push word [bx+0x3272]
L_ec9f: push word [bx+0x3270]
L_eca3: call native_long_divide_value
L_eca6: add ax,[zs_position]
L_ecaa: adc dx,[zs_position+2]
L_ecae: mov [bp-0x6],ax
L_ecb1: mov [bp-0x4],dx
L_ecb4: inc word [transfer_error_count]
L_ecb8: mov ax,0x6
L_ecbb: push ax
L_ecbc: call zm_show_status
L_ecbf: mov ax,0x123e
L_ecc2: push ax
L_ecc3: push word [transfer_window]
L_ecc7: mov ax,0x2dd6
L_ecca: push ax
L_eccb: call ui_write_string
L_ecce: push word [zs_position+2]
L_ecd2: push word [zs_position]
L_ecd6: call zm_update_progress
L_ecd9: jmp near L_ebc4
L_ecdc: sub_load ax,ax
L_ecde: mov [bp-0xa],ax
L_ece1: push ax
L_ece2: call zs_handle_response
L_ece5: mov_load di,ax
L_ece7: jmp near L_ebc4
L_ecea: sub_load ax,ax
L_ecec: jmp short L_ecf8
L_ecee: push word [transfer_file]
L_ecf2: call crt_fclose
L_ecf5: pop bx
L_ecf6: mov_load ax,di
L_ecf8: pop si
L_ecf9: pop di
L_ecfa: mov_load sp,bp
L_ecfc: pop bp
L_ecfd: ret

zs_handle_response:
        push bp
L_ecff: mov_load bp,sp
L_ed01: push di
L_ed02: mov ax,0xcd26
L_ed05: push ax
L_ed06: call zm_get_header
L_ed09: mov_load di,ax
L_ed0b: inc ax
L_ed0c: inc ax
L_ed0d: cmp ax,strict word 0x12
L_ed10: ja short L_ed40
L_ed12: shl ax,1
L_ed14: xchg ax,bx
L_ed15: jmp word near [cs:bx-0x12e6]
; jump table
L_ed1a: dw L_ed73,L_ed40,L_ed40,L_ed79,L_ed40,L_ed4d,L_ed40,L_ed79,L_ed40,L_ed73,L_ed73,L_ed83,L_ed40,L_ed40,L_ed40,L_ed40,L_ed40,L_ed40,L_ed73
L_ed40: mov ax,0x6
L_ed43: push ax
L_ed44: mov ax,0xcd2e
L_ed47: push ax
L_ed48: call zm_send_binary_header
L_ed4b: jmp short L_ed02
L_ed4d: mov ax,[zm_rx_header_position]
L_ed50: mov dx,[zm_rx_header_position+2]
L_ed54: mov [zs_acked_position],ax
L_ed57: mov [zs_acked_position+2],dx
L_ed5b: cmp word [bp+0x4],0x0
L_ed5f: jnz short L_ed6d
L_ed61: cmp [zs_position],ax
L_ed65: jnz short L_ed02
L_ed67: cmp [zs_position+2],dx
L_ed6b: jnz short L_ed02
L_ed6d: mov ax,0x3
L_ed70: jmp near L_edf9
L_ed73: mov ax,0xffff
L_ed76: jmp near L_edf9
L_ed79: push word [transfer_file]
L_ed7d: call crt_fclose
L_ed80: pop bx
L_ed81: jmp short L_edf7
L_ed83: sub_load ax,ax
L_ed85: push ax
L_ed86: push word [zm_rx_header_position+2]
L_ed8a: push word [zm_rx_header_position]
L_ed8e: push word [transfer_file]
L_ed92: call crt_fseek
L_ed95: add sp,0x8
L_ed98: or_load ax,ax
L_ed9a: jnz short L_ed73
L_ed9c: mov [zs_file_eof],ax
L_ed9f: mov ax,[zm_rx_header_position]
L_eda2: mov dx,[zm_rx_header_position+2]
L_eda6: mov [zs_position],ax
L_eda9: mov [zs_position+2],dx
L_edad: mov [zs_acked_position],ax
L_edb0: mov [zs_acked_position+2],dx
L_edb4: mov [zs_frame_position],ax
L_edb7: mov [zs_frame_position+2],dx
L_edbb: cmp ax,[zs_last_rpos]
L_edbf: jnz short L_ede9
L_edc1: cmp dx,[zs_last_rpos+2]
L_edc5: jnz short L_ede9
L_edc7: inc word [zs_same_rpos_count]
L_edcb: cmp word [zs_same_rpos_count],0x4
L_edd0: jng short L_ede9
L_edd2: cmp word [zm_block_size],0x20
L_edd7: jng short L_ede9
L_edd9: mov cx,0x2
L_eddc: mov ax,[zm_block_size]
L_eddf: cwd
L_ede0: idiv cx
L_ede2: mov [zm_block_size],ax
L_ede5: mov [zs_same_rpos_count],cx
L_ede9: mov ax,[zm_rx_header_position]
L_edec: mov dx,[zm_rx_header_position+2]
L_edf0: mov [zs_last_rpos],ax
L_edf3: mov [zs_last_rpos+2],dx
L_edf7: mov_load ax,di
L_edf9: pop di
L_edfa: mov_load sp,bp
L_edfc: pop bp
L_edfd: ret word 0x2

zs_finish:
        sub_load ax,ax
L_ee02: push ax
L_ee03: push ax
L_ee04: call zm_store_position
L_ee07: mov ax,0x8
L_ee0a: push ax
L_ee0b: mov ax,0xcd2e
L_ee0e: push ax
L_ee0f: call zm_send_hex_header
L_ee12: mov ax,0xcd26
L_ee15: push ax
L_ee16: call zm_get_header
L_ee19: inc ax
L_ee1a: inc ax
L_ee1b: jz short L_ee37
L_ee1d: sub ax,strict word 0xa
L_ee20: jz short L_ee29
L_ee22: sub ax,strict word 0x8
L_ee25: jz short L_ee37
L_ee27: jmp short zs_finish
L_ee29: mov ax,0x4f
L_ee2c: push ax
L_ee2d: call uart_transmit_byte
L_ee30: mov ax,0x4f
L_ee33: push ax
L_ee34: call uart_transmit_byte
L_ee37: ret

zs_tally_batch:
        push bp
L_ee39: mov_load bp,sp
L_ee3b: sub sp,0x3c
L_ee3e: push word [bp+0x4]
L_ee41: mov ax,0xce6a
L_ee44: push ax
L_ee45: call crt_strcpy
L_ee48: pop bx
L_ee49: pop bx
L_ee4a: sub_load ax,ax
L_ee4c: push ax
L_ee4d: call dos_find_first
L_ee50: pop bx
L_ee51: or_load ax,ax
L_ee53: jz short L_eeb6
L_ee55: mov ax,0xceea
L_ee58: push ax
L_ee59: lea ax,[bp-0x3c]
L_ee5c: push ax
L_ee5d: call crt_strcpy
L_ee60: pop bx
L_ee61: pop bx
L_ee62: mov ax,0xced2
L_ee65: push ax
L_ee66: lea ax,[bp-0x3c]
L_ee69: push ax
L_ee6a: call crt_strcat
L_ee6d: pop bx
L_ee6e: pop bx
L_ee6f: lea ax,[bp-0x3c]
L_ee72: push ax
L_ee73: call phone_log_exists
L_ee76: pop bx
L_ee77: or_load ax,ax
L_ee79: jz short L_eeab
L_ee7b: inc word [zs_batch_files_left]
L_ee7f: mov ax,0x7a16
L_ee82: push ax
L_ee83: lea ax,[bp-0x3c]
L_ee86: push ax
L_ee87: call crt_fopen
L_ee8a: pop bx
L_ee8b: pop bx
L_ee8c: mov [transfer_file],ax
L_ee8f: mov_load bx,ax
L_ee91: mov al,[bx+0x7]
L_ee94: sub_load ah,ah
L_ee96: push ax
L_ee97: call crt_filelength
L_ee9a: pop bx
L_ee9b: add [zs_batch_bytes_left],ax
L_ee9f: adc [zs_batch_bytes_left+2],dx
L_eea3: push word [transfer_file]
L_eea7: call crt_fclose
L_eeaa: pop bx
L_eeab: sub_load ax,ax
L_eead: push ax
L_eeae: call dos_find_next
L_eeb1: pop bx
L_eeb2: or_load ax,ax
L_eeb4: jnz short L_ee55
L_eeb6: mov_load sp,bp
L_eeb8: pop bp
L_eeb9: ret word 0x2

zs_unpack_dos_timestamp:
        push bp
L_eebd: mov_load bp,sp
L_eebf: mov cl,0xb
L_eec1: mov ax,[transfer_file_dos_time]
L_eec4: shr ax,cl
L_eec6: mov bx,[bp+0x4]
L_eec9: mov [bx],al
L_eecb: mov cl,0x5
L_eecd: mov ax,[transfer_file_dos_time]
L_eed0: shr ax,cl
L_eed2: and al,0x3f
L_eed4: mov [bx+0x1],al
L_eed7: mov al,[transfer_file_dos_time]
L_eeda: and al,0x1f
L_eedc: shl al,1
L_eede: mov [bx+0x2],al
L_eee1: mov ax,[transfer_file_dos_date]
L_eee4: shr ax,cl
L_eee6: and al,0xf
L_eee8: mov bx,[bp+0x6]
L_eeeb: mov [bx+0x2],al
L_eeee: mov al,[transfer_file_dos_date]
L_eef1: and al,0x1f
L_eef3: mov [bx+0x3],al
L_eef6: mov ax,[transfer_file_dos_date]
L_eef9: mov cl,0x9
L_eefb: shr ax,cl
L_eefd: mov cx,0x64
L_ef00: sub_load dx,dx
L_ef02: div cx
L_ef04: mov [bx],dx
L_ef06: pop bp
L_ef07: ret word 0x4

zs_dos_time_to_unix:
        push bp
L_ef0b: mov_load bp,sp
L_ef0d: sub sp,0x4
L_ef10: mov bx,[bp+0x6]
L_ef13: mov al,[bx+0x2]
L_ef16: cbw
L_ef17: cwd
L_ef18: push dx
L_ef19: push ax
L_ef1a: mov al,[bx+0x3]
L_ef1d: cbw
L_ef1e: cwd
L_ef1f: push dx
L_ef20: push ax
L_ef21: mov ax,[bx]
L_ef23: cwd
L_ef24: add ax,0x7bc
L_ef27: adc dx,0x0
L_ef2a: push dx
L_ef2b: push ax
L_ef2c: call zs_days_from_date
L_ef2f: mov [bp-0x4],ax
L_ef32: mov [bp-0x2],dx
L_ef35: sub word [bp-0x4],0xfab6
L_ef3a: sbb word [bp-0x2],0xa
L_ef3e: mov ax,0x5180
L_ef41: mov dx,0x1
L_ef44: push dx
L_ef45: push ax
L_ef46: lea ax,[bp-0x4]
L_ef49: push ax
L_ef4a: call aspect_long_multiply
L_ef4d: mov bx,[bp+0x4]
L_ef50: mov al,[bx+0x2]
L_ef53: cbw
L_ef54: cwd
L_ef55: add [bp-0x4],ax
L_ef58: adc [bp-0x2],dx
L_ef5b: mov al,0x3c
L_ef5d: imul byte [bx+0x1]
L_ef60: cwd
L_ef61: add [bp-0x4],ax
L_ef64: adc [bp-0x2],dx
L_ef67: mov al,[bx]
L_ef69: cbw
L_ef6a: mov cx,0xe10
L_ef6d: imul cx
L_ef6f: add ax,[bp-0x4]
L_ef72: adc dx,[bp-0x2]
L_ef75: mov_load sp,bp
L_ef77: pop bp
L_ef78: ret word 0x4

zs_days_from_date:
        push bp
L_ef7c: mov_load bp,sp
L_ef7e: sub sp,0x4
L_ef81: push di
L_ef82: push si
L_ef83: mov ax,0x1f
L_ef86: cwd
L_ef87: push dx
L_ef88: push ax
L_ef89: push word [bp+0xe]
L_ef8c: push word [bp+0xc]
L_ef8f: call native_long_multiply_value
L_ef92: mov cx,0x16d
L_ef95: sub_load bx,bx
L_ef97: push bx
L_ef98: push cx
L_ef99: push word [bp+0x6]
L_ef9c: push word [bp+0x4]
L_ef9f: mov_load si,ax
L_efa1: mov_load di,dx
L_efa3: call native_long_multiply_value
L_efa6: add_load si,ax
L_efa8: adc_load di,dx
L_efaa: add si,[bp+0x8]
L_efad: adc di,[bp+0xa]
L_efb0: sub si,0x20
L_efb3: sbb di,0x0
L_efb6: mov [bp-0x4],si
L_efb9: mov [bp-0x2],di
L_efbc: cmp word [bp+0xe],0x0
L_efc0: jg short L_efe3
L_efc2: jl short L_efca
L_efc4: cmp word [bp+0xc],0x3
L_efc8: jnc short L_efe3
L_efca: mov ax,0x4
L_efcd: cwd
L_efce: push dx
L_efcf: push ax
L_efd0: mov ax,[bp+0x4]
L_efd3: mov dx,[bp+0x6]
L_efd6: sub ax,strict word 0x1
L_efd9: sbb dx,0x0
L_efdc: push dx
L_efdd: push ax
L_efde: call native_long_divide_value
L_efe1: jmp short L_f01f
L_efe3: mov ax,0x4
L_efe6: cwd
L_efe7: push dx
L_efe8: push ax
L_efe9: push word [bp+0x6]
L_efec: push word [bp+0x4]
L_efef: call native_long_divide_value
L_eff2: mov cx,0xa
L_eff5: sub_load bx,bx
L_eff7: push bx
L_eff8: push cx
L_eff9: mov_load cx,ax
L_effb: mov_load bx,dx
L_effd: mov ax,[bp+0xc]
L_f000: mov dx,[bp+0xe]
L_f003: mov_load si,cx
L_f005: mov cl,0x2
L_f007: mov_load di,bx
L_f009: call crt_lshl_core
L_f00c: mov cx,0xffe9
L_f00f: mov bx,0xffff
L_f012: sub_load cx,ax
L_f014: sbb_load bx,dx
L_f016: push bx
L_f017: push cx
L_f018: call native_long_divide_value
L_f01b: add_load ax,si
L_f01d: adc_load dx,di
L_f01f: add [bp-0x4],ax
L_f022: adc [bp-0x2],dx
L_f025: mov ax,[bp-0x4]
L_f028: mov dx,[bp-0x2]
L_f02b: pop si
L_f02c: pop di
L_f02d: mov_load sp,bp
L_f02f: pop bp
L_f030: ret word 0xc
; bytes REA does not decode as code
L_f033: db 0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00,0x00
