;------------------------------------------------------------
;                            ___ ___ ___ ___
;  ___ ___ ___ ___ ___      |  _| __|   |__ |
; |  _| . |_ -|  _| . |     | . |__ | | | __|
; |_| |___|___|___|___|_____|___|___|___|___|
;                     |_____|    Bringup Code
;------------------------------------------------------------
; Copyright (c)2022-2023 Ross Bamford and contributors
; See top-level LICENSE.md for licence information.
;
; Initial bringup and basic testing code for the board.
;------------------------------------------------------------

                include "defines.asm"

ZP_COUNT        =       USER_ZP_START
CR              =       $0D                     ; Carriage Return
LF              =       $0A                     ; Line Feed

PRINT           macro   msg
                lda     #<\msg
                ldx     #>\msg
                jsr     PRINT_SZ
                endm

PRINTR          macro   msg
                lda     #<\msg
                ldx     #>\msg
                jmp     PRINT_SZ
                endm

trace           macro   char
                php
                pha
                lda     #\char
                jsr     COUT
                pla
                plp
                endm

; *******************************************************
; * Entry point for RAM code
; *******************************************************
        section .text

        global  _start

_start:
                lda #"H"
                jsr $0300
                rts


.blink
                ldx  #$D
                lda  #OP_LED_R
.blinker        sta  DUA_OPR_S
                jsr .delay
                sta  DUA_OPR_C
                jsr .delay
                dex
                bne .blinker
                rts

.an_rts         rts

.delay
                pha
                phx
                phy
                ldy     #$8
                ldx     TICK100HZ
.tickwait       cpx     TICK100HZ
                beq     .tickwait
                ldx     TICK100HZ
                ; 10ms calibrated loop where result is $MMxx where $MM is approx. MHz
.timeloop       jsr     .an_rts                 ; 12
                lda     FW_ZP_TMPPTR            ; 3
                clc                             ; 2
                adc     #1                      ; 2
                sta     FW_ZP_TMPPTR            ; 3
                lda     FW_ZP_TMPPTR+1          ; 3
                adc     #0                      ; 2
                sta     FW_ZP_TMPPTR+1          ; 3
                cpx     TICK100HZ               ; 4
                beq     .timeloop               ; 3 = 37 per iteration
                dey
                bne     .tickwait
                ply
                plx
                pla
                rts

; *******************************************************
; * Initialized data
; *******************************************************
                section  .rodata

RUNMSG          asciiz  "Hello, World!", $D, $A

                incbin  "wozmon.asm"

EXITMSG         ascii   $D, $A, "Exit."
EOLMSG          asciiz  $D, $A
