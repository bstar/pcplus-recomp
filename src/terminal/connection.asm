; Maintained foreground modem connection controller. Not overlay5's modal UI.
; Real UART writes/read path, recovered expansion and matching; bounded polls.
; DS=SS, DF=0. Public start/poll/receive/cancel preserve BP/SI/DI/ES.
BITS 16
CPU 8086
%include "modem_import.inc"
SEGMENT MODEM_CODE public align=16 class=FARCODE use16
GROUP MODEM_GROUP MODEM_CODE
global terminal_modem_code_start
terminal_modem_code_start:
extern terminal_option_mask,terminal_dial_target,terminal_modem_settings
extern terminal_directory_mode
extern terminal_modem_send_start_impl,terminal_modem_send_poll_impl
extern terminal_modem_send_resync_start_impl
extern terminal_modem_init_wait
extern terminal_modem_init_validate_impl,terminal_modem_init_begin_impl
extern terminal_modem_init_poll_impl,terminal_modem_init_receive_impl
extern modem_response_slots
extern uart_port_msr,uart_port_mcr
extern uart_tx_paused,uart_flow_pending,uart_xoff_sent,uart_rts_lowered
extern terminal_baud_low,terminal_baud_high
extern connection_clipboard_abort_service
extern terminal_quit,terminal_tx_count,terminal_tx_head,terminal_tx_tail
global terminal_connection_prepare_impl,terminal_connection_start_impl
global terminal_connection_poll_impl,terminal_connection_receive_impl,terminal_connection_cancel_impl
global terminal_connection_exit_impl
%ifdef TERMINAL_SOUND
extern terminal_connect_alert_start,terminal_connect_alert_poll,terminal_connect_alert_stop
%endif

%ifdef TERMINAL_CALL_TIMER
extern terminal_call_timer_start_far,terminal_call_timer_stop_far
%endif
%ifdef TERMINAL_MANUAL_INIT
extern terminal_manual_init_stop_far
%endif

%ifdef TERMINAL_PHONE_LOG_EVENTS
extern _terminal_phone_log_events_ready_far,_terminal_phone_log_events_connected_far
extern _terminal_phone_log_events_disconnected_far
%macro LOG_EVENT 2
 global %2
 %2 equ $
 call far %1
%endmacro
%endif

%macro save 0
 push bp
 push si
 push di
 push es
%endmacro
%macro restore 0
 pop es
 pop di
 pop si
 pop bp
 ret
%endmacro

; Called only after complete C validation, before hardware access.
; Build every outgoing command before any transmission; CF1 means prepare error.
terminal_connection_prepare_impl:
 save
 test word [terminal_option_mask],96
 jz .success
 mov ax,ds
 mov es,ax
 cmp word [terminal_directory_mode],1
 je .find_rate
 mov al,[terminal_modem_settings+MI_PAUSE_CHARACTER]
 mov [terminal_modem_pause],al
 mov si,terminal_modem_settings+MI_INITIALIZATION
 mov di,connection_init
 mov cx,47
 call expand
 jc .done
 cmp word [terminal_modem_init_wait],0
 je .init_valid
 mov si,connection_init
 call terminal_modem_init_validate_impl
 jc .done
.init_valid:
 mov si,terminal_modem_settings+MI_HANGUP
 mov di,connection_hangup
 mov cx,25
 call expand
 jc .done
 mov di,connection_dial
 mov si,terminal_modem_settings+MI_DIAL_PREFIX
 call append_command
 jc .done
 mov si,terminal_dial_target
 mov cx,64
 call append_text
 jc .done
 mov si,terminal_modem_settings+MI_DIAL_SUFFIX
 call append_command
 jc .done
 mov byte [di],0
 mov si,terminal_modem_settings+MI_RESPONSES
 mov di,modem_response_slots
 mov cx,176
 rep movsb
 call connection_responses_reset_service
 jc .done
.find_rate:
 xor bx,bx
.rate:
 mov ax,[connection_rates+bx]
 cmp ax,[terminal_baud_low]
 jne .next_rate
 mov ax,[connection_rates+bx+2]
 cmp ax,[terminal_baud_high]
 je .rate_found
.next_rate:
 add bx,4
 cmp bx,36
 jb .rate
 mov ax,1
 stc
 jmp .done
.rate_found:
 shr bx,1
 shr bx,1
 mov [connection_baud_index],bx
 mov byte [connection_enabled],1
.success:
 xor ax,ax
 clc
.done:
 restore
; Source known bounded by decoded PRM. DI advances over expanded content only.
append_command:
 mov cx,25
append_text:
 push di
 mov di,connection_scratch
 call expand
 pop di
 jc .return
 mov si,connection_scratch
.copy:
 lodsb
 or al,al
 jz .return
 stosb
 jmp .copy
.return:
 ret
expand:
 mov ax,129
 push ax
 push cx
 push di
 push si
 call connection_expand_service
 pushf
 pop dx
 add sp,8
 push dx
 popf
 ret

terminal_connection_start_impl:
 extern terminal_recording_owned_far
 save
%ifdef TERMINAL_SOUND
 call far terminal_connect_alert_stop
%endif
 push ax
 call far terminal_recording_owned_far
 or ax,ax
 pop ax
 jnz .done
 ; A timed-out online hangup is not proof that the modem left data mode.
 ; Gate only that failed session; startup and successful always-high-DCD
 ; profiles retain their existing initialization policy.
 cmp word [connection_state],6
 jne .retry_ready
 cmp word [connection_status],8
 jne .retry_ready
 mov dx,[uart_port_msr]
 in al,dx
 test al,0x80
 jz .retry_ready
 mov si,message_hangup_failed
 call connection_notice_service
 jmp .done
.retry_ready:
%ifdef TERMINAL_MANUAL_INIT
 mov ax,3
 call far terminal_manual_init_stop_far
%endif
 call connection_break_cancel_service
 call connection_macro_cancel_service
 call connection_program_cancel_service
 cmp byte [connection_enabled],0
 je .done
%ifdef TERMINAL_PHONE_LOG_EVENTS
 LOG_EVENT _terminal_phone_log_events_ready_far,terminal_phone_log_ready_site
 or ax,ax
 jz .log_admitted
 call connection_log_notice
 jmp .done
.log_admitted:
%endif
 call connection_clipboard_abort_service
 mov word [terminal_tx_count],0
 mov word [terminal_tx_head],0
 mov word [terminal_tx_tail],0
 cmp word [terminal_directory_mode],1
 jne .modem
 mov word [connection_state],6
 mov word [connection_status],1
 call connection_capture_carrier
%ifdef TERMINAL_CALL_TIMER
 global terminal_call_timer_direct_connected_site
 terminal_call_timer_direct_connected_site equ $
 call far terminal_call_timer_start_far
%endif
%ifdef TERMINAL_PHONE_LOG_EVENTS
 LOG_EVENT _terminal_phone_log_events_connected_far,terminal_phone_log_direct_connected_site
 push ax
%endif
 call connection_note_connected_service
 call connection_notice_restore_service
%ifdef TERMINAL_PHONE_LOG_EVENTS
 pop ax
 call connection_log_notice
%endif
 jmp .done
.modem:
 call connection_uart_clear_service
 call connection_responses_reset_service
 call reset_clock
 mov word [connection_result],0xffff
%ifdef TERMINAL_MODERN_RESULTS
 call modern_results_reset
%endif
 mov byte [connection_carrier_seen],0
 mov word [connection_state],1
 mov si,message_initializing
 call connection_notice_service
 mov si,connection_init
 cmp word [terminal_modem_settings+MI_INITIALIZE_CONNECTED],0
 jne .send
 mov dx,[uart_port_msr]
 in al,dx
 test al,0x80
 jz .send
 call start_dial
 jmp .done
.send:
 cmp word [terminal_modem_init_wait],0
 je .legacy_send
 xor ax,ax
 mov al,[connection_resync]
 mov byte [connection_resync],0
 call terminal_modem_init_begin_impl
 jmp .done
.legacy_send:
 cmp byte [connection_resync],0
 je .send_clean
 mov byte [connection_resync],0
 call terminal_modem_send_resync_start_impl
 jmp .done
.send_clean:
 call terminal_modem_send_start_impl
.done:
 restore

; Remember DCD before the connection callback can queue an automatic script.
; A low line remains unobserved until it actually rises; direct links and
; modems that assert DCD after CONNECT retain the existing low-line policy.
connection_capture_carrier:
 pushf
 push ax
 push dx
 mov dx,[uart_port_msr]
 in al,dx
 and al,0x80
 mov [connection_carrier_seen],al
%ifdef TERMINAL_CUSTOM_IRQ
 mov byte [connection_carrier_low_pending],0
%endif
 pop dx
 pop ax
 popf
 ret

; Bounded far policy used during PROGRAM return. Only MODEM sessions whose
; parent actually observed DCD high may retire flow on a low line.
global terminal_connection_flow_alive
terminal_connection_flow_alive:
 push dx
 mov ax,1
 cmp byte [connection_enabled],0
 je .done
 cmp word [terminal_directory_mode],1
 je .done
 cmp byte [connection_carrier_seen],0
 je .done
%ifdef TERMINAL_CUSTOM_IRQ
 call connection_carrier_qualified
 or ax,ax
 jnz .alive
%else
 mov dx,[uart_port_msr]
 in al,dx
 test al,0x80
 jnz .alive
%endif
 call connection_flow_retire
 xor ax,ax
 jmp .done
.alive:
 mov ax,1
.done:
 pop dx
 retf

; A logically retained session may be inside the DCD debounce interval. Keep
; its pending resume for a returning carrier, but do not send control bytes to
; a modem that may already be interpreting commands. DIRECT/untracked policies
; retain their existing meaning. Preserve all registers except AX and FLAGS.
global terminal_connection_flow_ready
terminal_connection_flow_ready:
 push dx
 call far terminal_connection_flow_alive
 or ax,ax
 jz .done
 cmp byte [connection_enabled],0
 je .done
 cmp word [terminal_directory_mode],1
 je .done
 cmp byte [connection_carrier_seen],0
 je .done
 mov dx,[uart_port_msr]
 in al,dx
 and ax,0x80
 jz .done
 mov ax,1
.done:
 pop dx
 retf

%ifdef TERMINAL_CUSTOM_IRQ
; Physical MODEM sessions can briefly deassert DCD at the training/data-mode
; boundary. Confirm four BIOS ticks of continuous low before retiring them.
; This shared foreground sampler also protects PROGRAM-return flow ownership.
; AX=1 alive/unconfirmed,0 sustained loss. Preserve other registers and IF/DF.
connection_carrier_qualified:
 push bx
 push cx
 push dx
 mov dx,[uart_port_msr]
 in al,dx
 test al,0x80
 jz .low
 mov byte [connection_carrier_seen],1
 mov byte [connection_carrier_low_pending],0
 jmp .alive
.low:
 cmp byte [connection_carrier_seen],0
 je .alive
 call connection_clock_ticks_service
 cmp byte [connection_carrier_low_pending],0
 jne .elapsed
 mov [connection_carrier_low_tick],ax
 mov [connection_carrier_low_tick+2],dx
 mov byte [connection_carrier_low_pending],1
 jmp .alive
.elapsed:
 sub ax,[connection_carrier_low_tick]
 sbb dx,[connection_carrier_low_tick+2]
 jnc .bounded
 add ax,0x00b0
 adc dx,0x0018
.bounded:
 or dx,dx
 jnz .lost
 cmp ax,4
 jae .lost
.alive:
 mov ax,1
 jmp .done
.lost:
 xor ax,ax
.done:
 pop dx
 pop cx
 pop bx
 ret
%endif

connection_flow_retire:
 mov word [uart_tx_paused],0
 mov byte [uart_flow_pending],0
 mov byte [uart_xoff_sent],0
 cmp byte [uart_rts_lowered],0
 je .done
 mov dx,[uart_port_mcr]
 in al,dx
 or al,2
 out dx,al
 mov byte [uart_rts_lowered],0
.done:
 ret

global terminal_connection_reset_clock_impl,terminal_connection_seconds_clock_impl
terminal_connection_reset_clock_impl:
reset_clock:
 mov ax,[terminal_modem_settings+MI_TIMEOUT]
terminal_connection_seconds_clock_impl:
 push si
 mov si,ax
 call connection_clock_ticks_service
 mov [connection_last_tick],ax
 mov [connection_last_tick+2],dx
 mov word [connection_elapsed],0
 mov word [connection_elapsed+2],0
 ; ceil(seconds *1193182/65536) ticks, exact integer arithmetic.
 mov ax,si
 mov cx,18
 mul cx
 mov bx,ax
 mov cx,dx
 mov ax,si
 mov dx,13534
 mul dx
 add bx,dx
 adc cx,0
 or ax,ax
 jz .ready
 add bx,1
 adc cx,0
.ready:
 mov [connection_deadline],bx
 mov [connection_deadline+2],cx
 pop si
 ret
start_dial:
 call connection_uart_clear_service
 call connection_responses_reset_service
 mov word [connection_result],0xffff
%ifdef TERMINAL_MODERN_RESULTS
 call modern_results_reset
%endif
 mov word [connection_state],2
 mov si,message_dialing
 call connection_notice_service
 mov si,connection_dial
 call terminal_modem_send_start_impl
 ret

terminal_connection_poll_impl:
 save
%ifdef TERMINAL_SOUND
 call far terminal_connect_alert_poll
%endif
 cmp word [connection_state],0
 je .done
 cmp word [connection_state],6
 je .carrier
 call connection_clock_ticks_service
 mov cx,ax
 mov bx,dx
 sub ax,[connection_last_tick]
 sbb dx,[connection_last_tick+2]
 jnc .clock_delta
 ; BIOS wraps at 0018:00b0 each midnight, not at a power of two.
 add ax,0x00b0
 adc dx,0x0018
.clock_delta:
 mov [connection_last_tick],cx
 mov [connection_last_tick+2],bx
 add [connection_elapsed],ax
 adc [connection_elapsed+2],dx
 cmp word [connection_state],8
 je .dtr_wait
 cmp word [connection_state],7
 je .abort_send
 cmp word [connection_state],10
 je .strict_poll
 cmp word [connection_state],1
 jne .ordinary_deadline
 cmp word [terminal_modem_init_wait],0
 jne .strict_poll
.ordinary_deadline:
 mov ax,[connection_elapsed+2]
 cmp ax,[connection_deadline+2]
 ja .timeout
 jb .state
 mov ax,[connection_elapsed]
 cmp ax,[connection_deadline]
 jae .timeout
 jmp .state
.strict_poll:
 call terminal_modem_init_poll_impl
 or ax,ax
 jz .done
 cmp ax,1
 je .strict_ready
 cmp ax,3
 je .dial_timeout
 mov word [connection_status],2
 mov si,message_init_failed
 call connection_notice_service
 jmp .begin_abort
.strict_ready:
 call reset_clock
 call start_dial
 jmp .done
.state:
 cmp word [connection_state],5
 je .response
 call terminal_modem_send_poll_impl
 or ax,ax
 jz .done
 cmp word [connection_state],1
 jne .sent
 call start_dial
 jmp .done
.sent:
 cmp word [connection_state],9
 je .drop_dtr
 mov word [connection_state],5
 mov si,message_waiting
 call connection_notice_service
.response:
 mov ax,[connection_result]
 cmp ax,0xffff
 je .done
%ifdef TERMINAL_MODERN_RESULTS
 ; Parsed CONNECT line: 100h+i names DTE rate i, 1ffh keeps the rate.
 cmp ax,0x100
 jb .classic_result
 cmp ax,0x1ff
 je .connected
 sub ax,0x100
 cmp word [terminal_modem_settings+MI_AUTOBAUD],0
 je .connected
 cmp ax,[connection_baud_index]
 je .connected
 mov dx,ax
 mov [connection_baud_index],dx
 jmp .set_rate
.classic_result:
%endif
 mov bx,[terminal_modem_settings+MI_AUTOBAUD]
 push bx
 push word [connection_baud_index]
 push ax
 call connection_classify_service
 pushf
 pop cx
 add sp,6
 push cx
 popf
 jc .internal
 or ax,ax
 jz .failure
 mov [connection_baud_index],dx
 or bx,bx
 jz .connected
.set_rate:
 mov bx,dx
 shl bx,1
 shl bx,1
 mov ax,[connection_rates+bx]
 mov [terminal_baud_low],ax
 mov dx,[connection_rates+bx+2]
 mov [terminal_baud_high],dx
 push dx
 push ax
 call connection_set_baud_service
 add sp,4
.connected:
 mov word [connection_state],6
 mov word [connection_status],1
 call connection_capture_carrier
%ifdef TERMINAL_CALL_TIMER
 global terminal_call_timer_modem_connected_site
 terminal_call_timer_modem_connected_site equ $
 call far terminal_call_timer_start_far
%endif
%ifdef TERMINAL_PHONE_LOG_EVENTS
 LOG_EVENT _terminal_phone_log_events_connected_far,terminal_phone_log_modem_connected_site
 push ax
%endif
 call connection_note_connected_service
 call connection_notice_restore_service
%ifdef TERMINAL_PHONE_LOG_EVENTS
 pop ax
 call connection_log_notice
%endif
%ifdef TERMINAL_SOUND
 call far terminal_connect_alert_start
%endif
 jmp .done
.carrier:
%ifdef TERMINAL_CUSTOM_IRQ
 cmp word [terminal_directory_mode],1
 je .direct_carrier
 call connection_carrier_qualified
 or ax,ax
 jnz .done
 jmp .carrier_lost
.direct_carrier:
%endif
 mov dx,[uart_port_msr]
 in al,dx
 test al,0x80
 jz .carrier_low
 mov byte [connection_carrier_seen],1
 jmp .done
.carrier_low:
 cmp byte [connection_carrier_seen],0
 je .done
.carrier_lost:
%ifdef TERMINAL_MANUAL_INIT
 mov ax,7
 call far terminal_manual_init_stop_far
%endif
%ifdef TERMINAL_SOUND
 call far terminal_connect_alert_stop
%endif
 ; A falling carrier can leave an already accepted transfer tail in the
 ; modem's command buffer. Reuse the bounded retry separator/guard before
 ; the next initialization, for both legacy and acknowledged policies.
 mov byte [connection_resync],1
 call connection_flow_retire
 call connection_break_cancel_service
 call connection_macro_cancel_service
 call connection_program_cancel_service
 mov word [connection_status],6
 mov word [connection_state],0
 call connection_clipboard_abort_service
 mov word [terminal_tx_count],0
 mov word [terminal_tx_head],0
 mov word [terminal_tx_tail],0
 mov si,message_offline
 call connection_notice_service
%ifdef TERMINAL_CALL_TIMER
 global terminal_call_timer_carrier_end_site
 terminal_call_timer_carrier_end_site equ $
 call far terminal_call_timer_stop_far
%endif
%ifdef TERMINAL_PHONE_LOG_EVENTS
 LOG_EVENT _terminal_phone_log_events_disconnected_far,terminal_phone_log_carrier_end_site
 call connection_log_notice
%endif
 jmp .done
.timeout:
 ; A failed online hangup must not inject a dial-abort byte into live data.
 cmp word [connection_state],9
 jne .dial_timeout
 mov word [connection_status],8
 mov si,message_hangup_failed
 call connection_notice_service
 jmp .drop_dtr
.dial_timeout:
 mov word [connection_status],3
 mov si,message_timeout
 call connection_notice_service
 jmp .begin_abort
.failure:
 mov word [connection_status],2
 mov si,message_failed
 call connection_notice_service
 jmp .begin_abort
.internal:
 mov word [connection_status],7
.begin_abort:
 mov byte [connection_resync],1
 mov word [connection_state],7
 call reset_clock
 jmp .done
.abort_send:
 mov ax,[terminal_modem_settings+MI_ABORT_CHARACTER]
 or al,al
 jz .drop_dtr
 call connection_uart_write_service
 jc .abort_stalled
 jmp .drop_dtr
.abort_stalled:
 ; Cancellation must not block forever behind CTS/XOFF.
 cmp word [connection_elapsed+2],0
 jne .drop_dtr
 cmp word [connection_elapsed],18
 jb .done
.drop_dtr:
 cmp word [terminal_modem_settings+MI_ABORT_DTR],0
 je .finished
 mov dx,[uart_port_mcr]
 in al,dx
 mov [connection_mcr],al
 and al,0xfe
 out dx,al
 mov word [connection_state],8
 mov ax,[connection_elapsed]
 mov [connection_dtr_tick],ax
 jmp .done
.dtr_wait:
 mov ax,[connection_elapsed]
 sub ax,[connection_dtr_tick]
 cmp ax,18
 jb .done
 mov dx,[uart_port_mcr]
 in al,dx
 and al,0xfe
 mov bl,[connection_mcr]
 and bl,1
 or al,bl
 out dx,al
.finished:
 cmp word [connection_status],8
 jne .retire
 ; Exit may release ownership even when the external modem ignores DTR.
 ; Otherwise retain the online flow/receive state until hangup succeeds or
 ; carrier actually falls. XON and another Alt-H can recover this session.
 mov dx,[uart_port_msr]
 in al,dx
 test al,0x80
 jz .hangup_carrier_low
 cmp byte [connection_exit_pending],0
 jne .retire
 mov word [connection_state],6
 jmp .done
.hangup_carrier_low:
 ; The command timed out, but DTR did disconnect: preserve the ordinary
 ; timeout outcome and permit a clean subsequent initialization.
 mov word [connection_status],3
 mov si,message_timeout
 call connection_notice_service
.retire:
 call connection_uart_clear_service
 ; This MODEM attempt/session is complete, including cancellation before DCD
 ; was ever observed. Its peer pause and driver-owned flow must not leak into
 ; the next initialization. Retire metadata atomically; send no XON/XOFF here.
 pushf
 cli
 call connection_flow_retire
 popf
 mov word [connection_state],0
%ifdef TERMINAL_CALL_TIMER
 global terminal_call_timer_retire_end_site
 terminal_call_timer_retire_end_site equ $
 call far terminal_call_timer_stop_far
%endif
 cmp word [connection_status],5
%ifdef TERMINAL_PHONE_LOG_EVENTS
 jne .log_retired
%else
 jne .done
%endif
 mov si,message_disconnected
 call connection_notice_service
%ifdef TERMINAL_PHONE_LOG_EVENTS
.log_retired:
 LOG_EVENT _terminal_phone_log_events_disconnected_far,terminal_phone_log_retire_end_site
 call connection_log_notice
%endif
.done:
 cmp byte [connection_exit_pending],0
 je .return
 cmp word [connection_state],0
 jne .return
 mov word [terminal_quit],1
.return:
 restore

; AX0 cancels an attempt; AX1 sends configured hangup on an established session.
terminal_connection_cancel_impl:
 extern terminal_recording_owned_far
 save
%ifdef TERMINAL_SOUND
 call far terminal_connect_alert_stop
%endif
 push ax
 call far terminal_recording_owned_far
 or ax,ax
 pop ax
 jnz .done
%ifdef TERMINAL_MANUAL_INIT
 push ax
 mov ax,3
 call far terminal_manual_init_stop_far
 pop ax
%endif
 call connection_break_cancel_service
 call connection_macro_cancel_service
 call connection_program_cancel_service
 cmp byte [connection_enabled],0
 je .done
 cmp word [connection_state],0
 je .done
 cmp word [connection_state],7
 je .done
 cmp word [connection_state],8
 je .done
 call connection_clipboard_abort_service
 mov word [terminal_tx_count],0
 mov word [terminal_tx_head],0
 mov word [terminal_tx_tail],0
 cmp word [terminal_directory_mode],1
 jne .modem
 mov word [connection_state],0
 mov word [connection_status],5
 mov si,message_disconnected
 call connection_notice_service
%ifdef TERMINAL_CALL_TIMER
 global terminal_call_timer_direct_end_site
 terminal_call_timer_direct_end_site equ $
 call far terminal_call_timer_stop_far
%endif
%ifdef TERMINAL_PHONE_LOG_EVENTS
 LOG_EVENT _terminal_phone_log_events_disconnected_far,terminal_phone_log_direct_end_site
 call connection_log_notice
%endif
 jmp .done
.modem:
 mov word [connection_status],4
 mov si,message_cancelled
 call connection_notice_service
 cmp ax,1
 jne .cancel
 cmp word [connection_state],6
 jne .cancel
 mov word [connection_status],5
 mov word [connection_state],9
 mov si,message_hangup
 call connection_notice_service
 mov si,connection_hangup
 call terminal_modem_send_start_impl
 call reset_clock
 jmp .done
.cancel:
 mov byte [connection_resync],1
 mov word [connection_state],7
 call reset_clock
.done:
 restore

terminal_connection_exit_impl:
%ifdef TERMINAL_MANUAL_INIT
 mov ax,8
 call far terminal_manual_init_stop_far
%endif
%ifdef TERMINAL_SOUND
 call far terminal_connect_alert_stop
%endif
 call connection_break_cancel_service
 cmp byte [connection_exit_pending],0
 jne .immediate
 cmp byte [connection_enabled],0
 je .immediate
 cmp word [connection_state],0
 je .immediate
 mov byte [connection_exit_pending],1
 ; Online exit uses the same configured operation as Alt-H. A hangup already
 ; in progress retains its sender/deadline; dialing alone uses abort policy.
 cmp word [connection_state],9
 je .waiting_hangup
 cmp word [connection_state],6
 je .hangup_online
 xor ax,ax
 jmp terminal_connection_cancel_impl
.hangup_online:
 mov ax,1
 jmp terminal_connection_cancel_impl
.waiting_hangup:
 ret
.immediate:
 mov word [terminal_quit],1
 ret

; AL RX byte from actual recovered UART. CF1 consumes modem control traffic;
; CF0 passes online/raw bytes to the ANSI engine. First complete match wins.
terminal_connection_receive_impl:
 save
 cmp word [connection_state],0
 je .pass
 cmp word [connection_state],6
 je .pass
 cmp word [terminal_modem_init_wait],0
 je .dial_receive
 cmp word [connection_state],1
 je .init_receive
 cmp word [connection_state],10
 jne .dial_receive
.init_receive:
 call terminal_modem_init_receive_impl
 jmp .consume
.dial_receive:
 cmp word [connection_state],2
 jb .consume
 cmp word [connection_state],5
 ja .consume
 cmp word [connection_result],0xffff
 jne .consume
 and ax,255
 push ax
 call connection_responses_feed_service
 pop bx
 jc .bad_matcher
%ifdef TERMINAL_MODERN_RESULTS
 call modern_results_feed
%endif
 cmp ax,0xffff
 je .consume
 mov [connection_result],ax
 jmp .consume
.bad_matcher:
 mov word [connection_status],7
 mov word [connection_state],7
 call reset_clock
.consume:
 stc
 jmp .done
.pass:
 clc
.done:
 restore

; Pure selection: the existing instruction body is retained in the modem bank.
; DS=SS and the public register/no-argument contract remain unchanged.
extern terminal_transfer_protocol,transfer_progress_budget
; Accepted-progress deadline, not an idle-byte timer. ZedZap can contain8192
; payload bytes plus quoting before a verified packet exists. Allow the worst
; quoted packet on a slow UART without treating unverified bytes as progress.
; A connected modem's DTE baud is not a carrier-speed lower bound. The legacy
; first-completion CONNECT matcher supplies no reliable DCE rate, so cover the
; supported300bps floor for that context. Direct-directory/raw serial sessions
; retain their UART-based budget. Per-read idle/retry and physical TX/flow stall
; bounds remain independent; unverified input never refreshes this deadline.
global terminal_transfer_set_budget_impl
terminal_transfer_set_budget_impl:
 cmp word [connection_state],6
 jne .uart_rate
 cmp word [terminal_directory_mode],1
 je .uart_rate
 mov word [transfer_progress_budget],2160
 cmp word [terminal_transfer_protocol],2
 jne .done
 mov word [transfer_progress_budget],17280
 ret
.uart_rate:
 mov word [transfer_progress_budget],540
 cmp word [terminal_baud_high],0
 jne .done
 cmp word [terminal_transfer_protocol],2
 je .zmodem
 cmp word [terminal_baud_low],1200
 jae .done
 mov word [transfer_progress_budget],2160
 ret
.zmodem:
 cmp word [terminal_baud_low],9600
 jae .done
 mov word [transfer_progress_budget],1080
 cmp word [terminal_baud_low],4800
 jae .done
 mov word [transfer_progress_budget],2160
 cmp word [terminal_baud_low],2400
 jae .done
 mov word [transfer_progress_budget],4320
 cmp word [terminal_baud_low],1200
 jae .done
 mov word [transfer_progress_budget],8640
 cmp word [terminal_baud_low],600
 jae .done
 mov word [transfer_progress_budget],17280
.done:
 ret

; All entries and callbacks below are plain near frames inside MODEM_CODE.
%include "far_bridge.inc"
%define MODEM_ENTRY FAR_ENTRY
%define MODEM_SERVICE FAR_NAMED_SERVICE
%define MODEM_CDECL_SERVICE FAR_CDECL_SERVICE
%include "modem_abi.inc"
%ifdef TERMINAL_MODERN_RESULTS
%include "modern_results.inc"
%endif

%ifdef TERMINAL_PHONE_LOG_EVENTS
; Logger errors do not alter the transport's state/status or its hangup policy.
connection_log_notice:
 or ax,ax
 jz .done
 mov si,message_log_blocked
 call connection_notice_service
.done:
 ret
%endif

SEGMENT _DATA public class=DATA use16
global terminal_modem_pause,connection_state,connection_status,connection_result
global connection_enabled,connection_baud_index,connection_elapsed,connection_deadline
global connection_carrier_seen
terminal_modem_pause: db 0
connection_enabled: db 0
connection_carrier_seen: db 0
connection_mcr: db 0
connection_exit_pending: db 0
%ifdef TERMINAL_MANUAL_INIT
global connection_resync
%endif
connection_resync: db 0
connection_state: dw 0
; Status0idle/1online/2responsefailure/3timeout/4cancel/5hangup/6carrierlost/7internal/8hangupfailed.
connection_status: dw 0
connection_result: dw 0xffff
connection_baud_index: dw 0
connection_last_tick: dd 0
connection_dtr_tick: dw 0
connection_elapsed: dd 0
connection_deadline: dd 0
connection_rates: dd 300,1200,2400,4800,9600,19200,38400,57600,115200
connection_init: times 129 db 0
%ifdef TERMINAL_HOOK_APPLY
global connection_init,connection_dial,connection_hangup
%endif
connection_dial: times 129 db 0
connection_hangup: times 129 db 0
connection_scratch: times 129 db 0
%ifdef TERMINAL_CUSTOM_IRQ
connection_carrier_low_pending: db 0
connection_carrier_low_tick: dd 0
%endif
message_initializing: db 'Initializing',0
message_dialing: db 'Dialing',0
message_waiting: db 'Await CONNECT',0
message_timeout: db 'Timed out',0
message_failed: db 'Dial failed',0
message_cancelled: db 'Cancelled',0
message_hangup: db 'Hanging up',0
message_offline: db 'Carrier lost',0
message_disconnected: db 'Disconnected',0

message_hangup_failed: db 'Hangup failed',0
message_init_failed: db 'Init failed',0

%ifdef TERMINAL_PHONE_LOG_EVENTS
message_log_blocked: db 'Call log blocked',0
%endif
