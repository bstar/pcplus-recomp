; Maintained line-framed CONNECT result policy (--modern-results). Not original
; code; included in MODEM_CODE by connection.asm only under
; TERMINAL_MODERN_RESULTS. See docs/CONNECT_RESULTS.md.
;
; In:  AX = result of the recovered first-completion matcher for this byte
;      (0..10 or ffff), BL = the received byte.
; Out: AX = ffff pending, 7..10 failure slot (first completion, unchanged),
;      0..6 a slot whose text equals the whole result line (longest wins),
;      100h+i a CONNECT line naming DTE rate i (0..8 = 300..115200), or
;      1ffh a CONNECT line without a DTE rate (carrier rate, suffix, bare).
; Connect slots 0..6 never complete on first completion: only at CR/LF.
; Preserves all registers except AX and FLAGS. DS=SS; state lives in CS.
MR_LINE_MAX equ 40
modern_results_reset:
 mov byte [cs:mr_line_len],0
 ret
modern_results_feed:
 cmp ax,10
 ja .line
 cmp ax,7
 jae .ret
.line:
 mov ax,0xffff
 cmp bl,13
 je .eol
 cmp bl,10
 je .eol
 cmp byte [cs:mr_line_len],MR_LINE_MAX
 jae .overflow
 push bx
 push si
 mov si,bx
 xor bx,bx
 mov bl,[cs:mr_line_len]
 xchg bx,si
 mov [cs:mr_line+si],bl
 pop si
 pop bx
 inc byte [cs:mr_line_len]
.ret:
 ret
.overflow:
 mov byte [cs:mr_line_len],MR_LINE_MAX+1
 ret
.eol:
 cmp byte [cs:mr_line_len],0
 je .ret
 push bx
 push cx
 push dx
 push si
 push di
 push bp
 call mr_evaluate
 pop bp
 pop di
 pop si
 pop dx
 pop cx
 pop bx
 mov byte [cs:mr_line_len],0
 ret

; Line in cs:mr_line, length mr_line_len (MR_LINE_MAX+1 = overflowed).
mr_evaluate:
 mov ax,0xffff
 xor cx,cx
 mov cl,[cs:mr_line_len]
 cmp cx,MR_LINE_MAX
 ja .early
 call mr_trim
 jcxz .early
 jmp .start
.early:
 ret
.start:
 mov [cs:mr_full],cx
 ; stripped length: up to the first '/', then trimmed
 xor si,si
.slash:
 cmp si,cx
 jae .slash_end
 cmp byte [cs:mr_line+si],'/'
 je .slash_end
 inc si
 jmp .slash
.slash_end:
 mov cx,si
 call mr_trim
 mov [cs:mr_stripped],cx
 ; longest connect slot equal to the full or the stripped line
 mov word [cs:mr_best],0xffff
 mov word [cs:mr_best_len],0
 xor dx,dx
.slot:
 mov si,dx
 mov cl,4
 shl si,cl
 add si,modem_response_slots
 ; skip leading CR/LF
.lead:
 mov al,[si]
 cmp al,13
 je .lead_skip
 cmp al,10
 jne .lead_done
.lead_skip:
 inc si
 jmp .lead
.lead_done:
 ; length to NUL, then drop trailing CR/LF
 mov di,si
.len:
 cmp byte [di],0
 je .len_done
 inc di
 jmp .len
.len_done:
 cmp di,si
 je .next_slot
 mov al,[di-1]
 cmp al,13
 je .tail
 cmp al,10
 jne .tail_done
.tail:
 dec di
 jmp .len_done
.tail_done:
 mov cx,di
 sub cx,si
 cmp cx,[cs:mr_best_len]
 jbe .next_slot
 cmp cx,[cs:mr_full]
 je .compare
 cmp cx,[cs:mr_stripped]
 jne .next_slot
.compare:
 call mr_equal
 jne .next_slot
 mov [cs:mr_best],dx
 mov [cs:mr_best_len],cx
.next_slot:
 inc dx
 cmp dx,7
 jb .slot
 mov ax,[cs:mr_best]
 cmp ax,0xffff
 je .generic
 ret
.generic:
 ; generic CONNECT line
 mov cx,[cs:mr_stripped]
 cmp cx,7
 jb .not_connect
 mov si,mr_connect
 mov cx,7
 call mr_equal_cs
 je .connect
.not_connect:
 mov ax,0xffff
 ret
.connect:
 mov ax,0x1ff
 mov si,7
 mov cx,[cs:mr_stripped]
 cmp cx,si
 je .bare
 cmp byte [cs:mr_line+si],' '
 jne .not_connect
.bare:
.space:
 cmp si,cx
 jae .done
 cmp byte [cs:mr_line+si],' '
 jne .digits
 inc si
 jmp .space
.digits:
 sub cx,si
 mov bp,si
 xor dx,dx
 mov di,mr_rates
.rate:
 mov bx,di
 xor ax,ax
.rate_len:
 cmp byte [cs:bx],0
 je .rate_len_done
 inc ax
 inc bx
 jmp .rate_len
.rate_len_done:
 cmp ax,cx
 jne .rate_next
 push si
 push di
 mov si,bp
.rate_cmp:
 mov al,[cs:di]
 or al,al
 jz .rate_hit
 cmp al,[cs:mr_line+si]
 jne .rate_miss
 inc si
 inc di
 jmp .rate_cmp
.rate_hit:
 pop di
 pop si
 mov ax,0x100
 add ax,dx
 jmp .done
.rate_miss:
 pop di
 pop si
.rate_next:
 inc bx
 mov di,bx
 inc dx
 cmp dx,9
 jb .rate
 mov ax,0x1ff
.done:
 ret

; CX = length; drop trailing spaces from cs:mr_line[0..CX).
mr_trim:
 jcxz .done
 mov si,cx
 cmp byte [cs:mr_line+si-1],' '
 jne .done
 dec cx
 jmp mr_trim
.done:
 ret

; ZF=1 when DS:SI[0..CX) equals cs:mr_line[0..CX). Preserves CX/SI/DI.
mr_equal:
 push cx
 push si
 push di
 xor di,di
.loop:
 mov al,[si]
 cmp al,[cs:mr_line+di]
 jne .out
 inc si
 inc di
 loop .loop
 xor al,al
.out:
 pop di
 pop si
 pop cx
 ret

; ZF=1 when CS:SI[0..CX) equals cs:mr_line[0..CX).
mr_equal_cs:
 xor di,di
.loop:
 mov al,[cs:si]
 cmp al,[cs:mr_line+di]
 jne .out
 inc si
 inc di
 loop .loop
 xor al,al
.out:
 ret

mr_connect: db 'CONNECT'
mr_rates: db '300',0,'1200',0,'2400',0,'4800',0,'9600',0,'19200',0,'38400',0,'57600',0,'115200',0
mr_line_len: db 0
mr_line: times MR_LINE_MAX db 0
mr_full: dw 0
mr_stripped: dw 0
mr_best: dw 0
mr_best_len: dw 0
