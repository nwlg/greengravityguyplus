;;;;;;;;;;;;; OPL4 replayer	code
;;
;; initialise replayer Status vars
;;
_msx_opl4_initDriver:
start:  
        di

        ld  hl,play_busy
        ld  de,play_busy + 1
        ld  bc,30
        xor a
        ld  (hl),a
        ldir
    
        ei
        ret

;--------------------
;--- Start music ---
;--------------------
; In : -
; Out: -
; Mod: all
; HL = music offset o bien indece a una tabla
; con todas las MUSICA1s disponibles

_msx_opl4_playMusic:
start_music:    

        ;; check if moonsound is present
        in  a, (0xC4)
        inc a
        ret z

        di

    ld  bc,2                   ;; skip pointer to XLFO data
    add hl,bc                   ;; HL = music offset
    ld  (songdata_adres), hl

    ld   a,(play_busy)
    or   a
    call nz,stop_music_2        ; already playing?

    ;; Fill instrument table with default values
    ld  hl,default_play_table_wav
    ld  de,play_table_wav
    ld  bc,wav_tbl_end - wav_tbl_start
    ldir

;; extra settings
check_xlfo:
    ld  hl,(songdata_adres)
    ld  bc,-2
    add hl,bc                   ;; HL = start of file

    ;; check if null pointer
    ld  e,(hl)
    inc hl
    ld  d,(hl)
    ld  a,d
    add e
    or a
    jr z,xlfo_not_found               

xlfo_found:
    ;; copy xls tabel from music file
    ld  hl,(songdata_adres)
    add hl,de                   ;; HL = offset to XLFO data in file
    ld  de,xls_tabel
    ld  bc,18
    ldir
    jr  search_xlfo_end

xlfo_not_found:
    ;; copy default xls tabel
    ld  hl,default_xls_tabel
    ld  de,xls_tabel
    ld  bc,18
    ldir

search_xlfo_end:

    ld  hl,0
    ld  (status),hl
    ld  (status+1),hl  ; clear status bytes

    ld  a,0xff
    ld  (play_busy),a   ; set busy playing

    ld  (play_pos),a
    ld  a,15
    ld  (play_step),a   ; set step and position

    push    af          ;; save A = 15

    ld  hl,(songdata_adres)
    ld  de,xleng
    ld  bc, 220
    ldir        ; copy song settings
    
    ld  de,58
    add hl,de   ; skip name/wavekit
    ld  (pos_address),hl    ; position addresses
    ld  a,(xleng)
    inc a
    ld  e,a
    add hl,de
    ld  (pat_address),hl    ;; pattern addresses
    
    pop af
    
    call    init_opl4   ; initialise OPL4
    call    init_voices ; set instruments from file
    
    ld  a,(xtempo)
    ld  (play_speed),a  ; set tempo
    ld  a,(play_speed)
    sub 3
    ld  (play_timercnt),a   ; initialise timer (tempo)
    xor a
    ld  (play_tspval),a ; transpose off
    ld  (play_fading),a
    ld  (play_fadecnt),a
    ld  (play_fadetcnt),a

start_mus_cnt:
    di
 
 IF IM1_AND_BIOS==1
    ;; dont save old int
    ;; we are in ROM never returning to the system !
    
    ld  hl,0xfd9A      ;; this hook is called on every interrupt regardless of its source
    ld  de,old_int     ;; general interrupt handler
    ld  bc,5
    ldir                ; save interrupt hook

    ;; copy the new ISR

    ; install our interrupt routine
    ;; move this to the initialization routine
    ld  hl,opl4_int_han    ;; source
    ld  de,new_int         ;; destiny, this position is used by the rs232 interrupt
    ld  bc,opl4_isr_end - opl4_isr_start
    ldir                    ;; the moonsound generates ints to this position when a timer expires

    ;; now change the hook of the general int to jump to that position
    ld  hl,0xFD9A   ;Init On Hook 0FD9Ah a Jump to empty RS232 area
    ld  (hl),0xC3   ; JP
    ld  hl,new_int
    ld  (0xFD9A+1),hl
 ENDIF
 
    ld  a,2
    out (0xc4),a        ;; 0xc4 opl4 status
    ld  a,(xhzequal)
    or  a
    jr  z,Speed60Hz
    cp  1
    jr  nz,Speedxhz
    ld  a,248
    jr  Speedxhz
Speed60Hz:
    ld  a,208
Speedxhz:
    neg
    out (0xc5),a
    ;opl4_wait   ; wait if Turbo-R
    ld  a,4
    out (0xc4),a
    ;opl4_wait   ; wait if Turbo-R
    ld  a,00100001b
    out (0xc5),a
    ei
    ret

opl4_isr_start:
opl4_int_han:
    in  a,(0xC4)    ; get moonsound status
    rla             ; this is to prevent 50 or 60 CALLFs
    ret nc
    ;; jump directly to the music ISR
    call play_int
    ret
opl4_isr_end:


;--- initialise OPL4 registers ---

init_opl4:  
    ld  a,5
    out (FMIO+2),a
    ;opl4_wait   ; wait if TURBO R
    ld  a,3
    out (FMIO+3),a

    ld  c,2
    ld  a,00010000b
    jp  opl4_out_wave   ; init Wave ROM stuff


;----------------------------
;--- Stel Start Voices in ---
;----------------------------

init_voices:
    ld  b,WAVCHNS              ;  wave channels 24
    ld  iy,play_table_wav      ; instrument table pointer
    ld  ix,xbegwav             ; inital instruments (loaded from file)
    ld  de,PTW_SIZE            ; 20 bytes for each instrument
init_wavesl:
    push    de
    push    bc
                                
    ld  a,(ix-72) ;-72(ix)               ; A = xbegwav - 72 => xdetune (loaded from file)
    add a,a                     ; A * 2
    ld  (iy+5),a                 ; set detune in instrument table
    ld  (iy+12),0               ; set Reverb off in instrument table
    ld  a,(ix+0) ;0(ix)                 ; A = instrument number
    push    af
    call    play_wwavevt2
    pop af
    ld  hl,xwavvols - 1
    add_hl_a
    ld  a,(hl)  ; volume
    ld  (iy+15),a
    call    play_wchgvol2
    ld  a,(ix-98) ;-98(ix)   ; stereo preset
    call    play_wchgste2
    inc ix
    pop bc
    pop de
    add iy,de
    djnz    init_wavesl
    ret



;-----------------------
;--- Continue muziek ---
;-----------------------
; In : -
; Out: -
; Mod: all

cont_music:
    ;call set_mus_bank

    ld  a,(play_busy)   ; already playing?
    or  a
    ret nz
    dec a
    ld  (play_busy),a
    jp  start_mus_cnt


;--------------------
;--- Stop muziek ----
;--------------------
; In : -
; Out: -
; Mod: all

stop_music:

;------------------
;--- Halt music ---
;------------------

halt_music:
    ld  a,(play_busy)   ; already stopped?
    or  a
    ret z

    di
    
stop_music_2:
    ld  a,4
    out (0xc4),a
    ;opl4_wait   ; wait if Turbo-R
    ld  a,128
    out (0xc5),a    ; Reset Opl4 flags to prevent a crash
    ;opl4_wait   ; wait if Turbo-R
    xor a
    out (0xc5),a    ; Stop timers
    ld  (play_busy),a

    ld  hl,old_int ; restore old interrupt hook
    ld  de,0xfd9a
    ld  bc,5
    ldir

    ld  b,WAVCHNS  ;  wave channels
    ld  iy,play_table_wav
    ld  de,PTW_SIZE
halt_musicl3:
    call    play_woffevt
    call    play_chgdmp
    add iy,de
    djnz    halt_musicl3
    ei
    ret

;------------------
;--- Fade music ---
;------------------
; In : A is fade speed
; Out: -
; Mod: AF, B

fade_music: 
    ld  b,a
    ld  a,(play_busy)   ; already stopped?
    or  a
    ret z
    ld  a,255
    ld  (play_fading),a ; fading on
    ld  a,b
    ld  (play_fadespd),a    ; set fade speed
    ret

;-------------------------------
;--- Music interrupt routine ---
;-------------------------------

play_int:
 ;PUSH IX
 ;CALL INT
 ;POP IY
 ;POP IX
 ;RET
;INT
    ld  a,(play_busy)
    or  a
    ret z
    
    ld  a,4

    out (0xC4),a    ;; opl4 status
    ;opl4_wait
    ld  a,128+1
    out (0xC5),a    ; reset opl4 IRQ

play_int3:

    call    play_pitch  ; pitch-bend/modulation handler

;; fading 
    ld  a,(play_fading)
    or  a
    jr  z,play_int5
    call    play_fade   ; fading
    ld  a,(play_fading)
    or  a
    jp  z,play_int_end

play_int5:
;; end fading

    push    af

    ld  a,(play_speed)  ; speed
    ld  hl,play_timercnt
    inc (hl)
    cp  (hl)
    jp  nz,play_int_sec ; almost there?
    ld  (hl),0

    call    play_wtones ; select tones in advance


    ld  hl,step_buffer ; songdata-adres
    ld  iy,play_table_wav
    ld  b,WAVCHNS  ;  Wave channels!
    ld  de,PTW_SIZE
play_int_wlus:
    ld  a,(hl)
    or  a
    jr  z,play_int_wend2    ; empty

    ex  af,af'
    ld  a,b
    exx
    ld  b,a
    ex  af,af'

    ld  de,play_int_wend
    push    de

    cp  97
    jp  c,play_wonevt   ; wave on
    jp  z,play_woffevt  ; wave off
    cp  146
    jp  c,play_wwavevt  ; wave
    cp  178
    jp  c,play_wchgvol  ; volume
    cp  193
    jp  c,play_wchgste  ; stereo
    cp  212
    jp  c,play_wlnk ; link
    cp  231
    jp  c,play_wchgpit  ; pitch bending
    cp  237
    jp  c,play_wchgdet  ; detune
    cp  241
    jp  c,play_wchgmod  ; modulation
    jp  z,play_chgpsr   ; pseudo reverb on
    cp  243
    jp  c,play_chgdmp   ; damp
    jp  z,play_chglfo   ; LFO
    cp  245
    jp  c,play_chgpso   ; pseudo reverb off
    cp  255
    jp  c,play_chgxls   ; eXtra Lfo Settings

play_int_wend:
    exx
play_int_wend2:
    add iy,de
    inc hl
    djnz    play_int_wlus

    ld  a,(hl)  ; command line
    or  a
    jr  z,play_cmdcnt

    ld  ix,play_cmdcnt

    cp  24
    jp  c,play_chgtmp   ; change tempo
    jp  z,play_endop    ; end of pattern
    cp  28
    jr  c,play_cmdcnt   ; status
    cp  76 + 1
    jp  c,play_chgtrs   ; transpose
    cp  211
    jp  c,play_chgbasefr    ; base frequency

play_cmdcnt:
play_int_fin:

    pop af

play_int_end:
    ;;jp old_int
    ret

;-----------------------------------------------
;--- Interrupt routine BEFORE play-interrupt ---
;-----------------------------------------------

play_int_sec:   
    dec a
    cp  (hl)
    jp  z,play_int_secit
    dec a
    cp  (hl)
    jp  nz,play_int_fin

play_int_3rd:
    ld  a,(play_step)   ; increase current step
    inc a
    and 00001111b
    ld  (play_step),a
    ld  hl,(songdata_ptr)
    call    z,play_nextpos  ; step 0 => new position

;--- decrunch one step ---

    ld  de,step_buffer
decr_step_lp:
    ld  a,(hl)
    inc hl
    cp  0xff   ; 0xFF => completely empty
    jp  nz,decr_step_2
    exx
    ld  hl,step_buffer
    ld  de,step_buffer + 1
    ld  bc,25 - 1
    ld  (hl),b
    ldir
    exx
    jp  decr_step_end

decr_step_2:
    ld  (de),a  ; 1st byte uncrunched
    inc de
    push    hl
    inc hl
    inc hl
    inc hl
    exx
    pop hl
    ld  b,3    ; decrunch 3 * 8 bytes
decr_step_lp1:
    ld  a,(hl)
    exx
    ld  b,8    ; decrunch 8 bytes
    ld  c,a
decr_step_lp2:
    xor a
    rlc c
    jr  nc,decr_step_3  ; no carry? then empty event
    ld  a,(hl)
    inc hl
decr_step_3:
    ld  (de),a
    inc de
    djnz    decr_step_lp2
    exx
    inc hl
    djnz    decr_step_lp1
    exx
decr_step_end:
    ld  (songdata_ptr),hl

;--- Calculate freq. & note nr of wave to play ---

    ld  iy,play_table_wav
    ld  hl,step_buffer ; third interrupt
    ld_bc   (WAVCHNS/2),96  ; Wave channels
    jr  play_int_seclp

play_int_secit:
    ld  b,WAVCHNS
    ld  hl,step_buffer
    ld  iy,play_table_wav
    ld  de,PTW_SIZE
play_int_secl2:
    ld  a,(hl)
    dec a
    cp  96
    jr  nc,play_int_secpb
    ld  (iy+2),0
play_int_secpb:
    inc hl
    add iy,de
    djnz    play_int_secl2

    ld  iy,play_table_wav + (WAVCHNS/2) * PTW_SIZE
    ld  hl,step_buffer + WAVCHNS / 2   ; second interrupt
    ld_bc   (WAVCHNS/2),96  ; Wave channels
    jr  play_int_seclp


play_int_seclp:
    ld  de,PTW_SIZE
play_int_secwl:
    ld  a,(hl)
    dec a
    cp  c   ; 96
    jp  c,calc_wave ; JP to and fro for extra speed
play_int_secwe:
    add iy,de
    inc hl
    djnz    play_int_secwl
    jp  play_int_fin

;--- calc wave stuff ---

calc_wave:
    exx
    ld  d,a

    ld  hl,patch_table ; dit stuk verandert A niet!
    ld  b,0
    ld  c,(iy+10)
    ld  a,c
    cp  175
    jp  z,calc_drm  ; gm drum patch
    cp  176
    jp  nc,calc_own ; own wave

calc_drm_cnt:   
    ld  a,d
    add hl,bc
    add hl,bc
    ld  e,(hl)
    inc hl
    ld  d,(hl)  ; pointer to patch
    ex  de,hl
    ld  e,(hl)
    inc hl
    ld  c,(hl)
    inc hl
    ld  b,(hl)
    inc hl
    ld  (iy+13),c    ; pointer to header bytes
    ld  (iy+14),b
    ; search right patch part

    bit 0,e    ; transpose
    jr  z,keyb_wonwav7
    ld  b,a
    ld  a,(play_tspval)
    add a,b
keyb_wonwav7:   
    ld  b,0
    ld  de,3 + 2
calc_wave_lp:   
    cp  (hl)
    jr  c,calc_wave_2
    ld  b,(hl)
    add hl,de
    cp  (hl)    ; 4 * the same, saves 30 T-states!
    jr  c,calc_wave_2   ; (Anything for some extra speed)
    ld  b,(hl)
    add hl,de
    cp  (hl)
    jr  c,calc_wave_2
    ld  b,(hl)
    add hl,de
    cp  (hl)
    jr  c,calc_wave_2
    ld  b,(hl)
    add hl,de
    jp  calc_wave_lp
calc_wave_2:    
    ld  d,a ; save note...
    inc hl
    ld  a,(hl)  ; low byte tone
    ld  (iy+7),a

    inc hl
    ld  a,(hl)
    and 1  ; also resets carry!
    ld  (iy+6),a ; high byte tone

    ld  a,(hl)  ; tone-note
    rra     ; note that carry was set 0 earlier!!
    add a,d
    sub b
    ld  (iy+0),a  ; last note

    inc hl
    ld  e,(hl)
    inc hl
    ld  d,(hl)
    ld  (iy+17),d    ; pointer to freqtab
    ld  (iy+16),e

    ld  hl,tabdiv12
    ld  c,a
    ld  b,0
    add hl,bc
    add hl,bc
    ld  c,(hl)
    inc hl
    ld  a,(hl)
    ex  de,hl

    add_hl_a    ; right ptr to freq

    ld  e,(hl)
    inc hl
    ld  d,(hl)  ; DE = freq

    sla e   ; freq fine
    ld  a,d
    rla     ; freq rotated 1 left
    add a,c ; octave

    ld  d,a ; high byte freq

    ld  h,b ; LD H,0!
calc_drmcnt2:   
    ld  l,(iy+5)
    bit 7,l
    jr  z,calc_wave_6
    dec h
    add hl,hl   ; detune...
calc_wave_7:
    add hl,de
    res 3,h
    ld  (iy+8),l ; freq fine
    ld  (iy+9),h
    exx     ; Yes! Finally, finished...
    jp  play_int_secwe
calc_wave_6:    ex  de,hl
    add hl,de   ; detune...
    ld  d,00001000b
    jr  calc_wave_7



;--- Calc GM drums ---

calc_drm:   
    ld  a,d
    cp  36
    jp  c,calc_drm_cnt  ; < 36 => first drum handled as patch
    cp  85 + 5 + 1
    jp  c,calc_drm2
    ld  a,84 + 4 + 1   ; > 89 => 89
calc_drm2:
    ld  hl,gmdrm_c4
    sub 36
    ld  b,a
    add a,a
    add a,a
    ld  e,a
    ld  d,0
    add hl,de
    ld  e,b
    add hl,de
    ld  a,(hl)
    ld  (iy+7),a
    ld  (iy+6),0
    inc hl
    ld  e,(hl)
    inc hl
    ld  d,(hl)
    inc hl
    ld  a,(hl)
    ld  (iy+13),a
    inc hl
    ld  a,(hl)
    ld  (iy+14),a
    ld  h,0
    jp  calc_drmcnt2

calc_own:
    sub 176
    ld  c,a
    add a,a
    add a,a
    add a,a
    ld  l,a
    ld  h,0
    add hl,hl
    add_hl_a    ; * 24
    ld  a,c
    add_hl_a    ; * 25

    ld  bc,waves
    add hl,bc   ; pointer to patch

    ld  e,(hl)  ; transpose
    inc hl
    ; zoek juiste patch-deel
    ld  a,d
    bit 0,e ; transpose
    jr  z,calc_own2
    ld  a,(play_tspval)
    add a,d

calc_own2:  
    ld  d,0
    ld  bc,3
calc_own_lp:    
    cp  (hl)
    jr  c,calc_own_2
    ld  d,(hl)
    add hl,bc
    jp  calc_own_lp
calc_own_2: 
    ld  b,a ; save note...
    inc hl
    ld  a,(hl)  ; low byte tone
    ld  e,a
    add a,128  ; tone 384 and above
    ld  (iy+7),a
    ld  (iy+6),1    ; RAM wave is altijd > 256
    inc hl

    ld  a,(hl)  ; tone-note
    add a,b
    sub d
    ld  (iy+0),a  ; last note
    push    af

    ld  (iy+14),0   ; no header

    ld  hl,tones_data
    ld  d,0
    add hl,de
    ld  a,(hl)
    and 00000110b
    ld  hl,frqtab_amiga
    jr  z,calc_own3
    ld  hl,frqtab_441khz
    cp  2
    jr  z,calc_own3
    ld  hl,frqtab_turbo
calc_own3:  
    pop af
    ld  (iy+16),l
    ld  (iy+17),h

    ld  e,a ; D is still 0
    add hl,de
    add hl,de
    ld  e,(hl)
    inc hl
    ld  d,(hl)
    ld  h,0
    jp  calc_drmcnt2


;---------------------------
;--- WAVE Event routines ---
;---------------------------

play_wtones:    
    ld  hl,step_buffer ; songdata address
    ld  b,WAVCHNS  ;  channels
    ld  iy,play_table_wav
    ld  de,PTW_SIZE
play_wtonesl:   
    ld  a,(hl)
    dec a
    cp  96
    jp  nc,play_wtonese

    ld  a,0x68 - 1
    add a,b ; calc. register
    out (WVIO),a
    xor a
    nop
    ;opl4_wait   ; wait if Turbo-R
    out (WVIO+1),a ; off

    ld  a,0x50 - 1
    add a,b ; calc. register
    ;opl4_wait   ; wait if Turbo-R
    out (WVIO),a
    ld  c,a
    ld  a,11111111b
    ;opl4_wait   ; wait if Turbo-R
    out (WVIO+1),a ; volume 0!

    ld  a,0x20 - 1
    add a,b
    ;opl4_wait   ; wait if Turbo-R
    out (WVIO),a
    ld  a,(iy+8)
    ld  (iy+18),a
    or  (iy+6)
    ;opl4_wait   ; wait if Turbo-R
    out (WVIO+1),a ; freq + tone

    ld  a,8 - 1
    add a,b
    ;opl4_wait   ; wait if Turbo-R
    out (WVIO),a
    ld  a,(iy+7)
    opl4_7Mhz   ; wait if 7Mhz
    ;opl4_wait   ; wait if Turbo-R
    out (WVIO+1),a ; tone

    ld  a,0x38 - 1
    add a,b
    ;opl4_wait   ; wait if Turbo-R
    out (WVIO),a
    ld  a,(iy+9)
    ld  (iy+19),a
    or  (iy+12)  ; pseude reverb
    ;opl4_wait   ; wait if Turbo-R
    out (WVIO+1),a ; freq

play_wtonese:   
    inc hl
    add iy,de
    djnz    play_wtonesl
    ret


;--- Play ON-event ---

play_wonevt:
    dec b
    ld  l,(iy+13)
    ld  h,(iy+14)
    ld  a,h
    or  a   ; Check only on high byte of pointer
    jr  z,play_wonevtlp2    ; own voice, no header...

    ld  a,0x80
    add a,b
    out (WVIO),a
    ld  a,(hl)
    opl4_7Mhz
    ;opl4_wait   ; wait if Turbo-R
    out (WVIO+1),a
    inc hl

play_wvwait:
    in  a,(FMIO)    ; wait till Wave Load ready
    bit 1,a
    jr  nz,play_wvwait

play_wonevtlp:
    ld  a,(hl)
    cp  0xff
    jr  z,play_wonevtlp2
    add a,b
    ;opl4_wait   ; wait if Turbo-R
    out (WVIO),a
    inc hl
    ld  a,(hl)
    opl4_7Mhz
    ;opl4_wait   ; wait if Turbo-R
    out (WVIO+1),a ; header byte
    inc hl
    jp  play_wonevtlp

play_wonevtlp2:
    ld  a,0x50 ; set volume back to normal
    add a,b
    ;opl4_wait   ; wait if Turbo-R
    out (WVIO),a
    ld  a,(iy+15)
    or  1  ; level direct
    ;opl4_wait   ; wait if Turbo-R
    out (WVIO+1),a

    ld  a,0x68
    add a,b
    ;opl4_wait   ; wait if Turbo-R
    out (WVIO),a
    ld  a,10000000b
    or  (iy+11)  ; pan pot
    ;opl4_wait   ; wait if Turbo-R
    out (WVIO+1),a ; key on
    ret


;--- Play OFF event ---

play_woffevt:   
    ld  a,0x68 - 1
    add a,b ; calc. register
    out (WVIO),a
    ld  (iy+2),0    ; pb/mod off
    ;opl4_wait   ; wait if Turbo-R
    opl4_7Mhz
    in  a,(WVIO + 1)
    and 01111111b
    opl4_7Mhz   ; wait if 7Mhz
    ;opl4_wait   ; wait if Turbo-R
    out (WVIO + 1),a
    ret


;--- Play Wave event ---

play_wwavevt:   
    sub 98 - 1     ; A = instrument number - 97
play_wwavevt2:  
    ld  (iy+2),0    ; set pitch bending off in instrument table
    ld  c,a
    ld  hl,xwavnrs - 1 ; HL = instrument numbers pointer
    add_hl_a            ; HL = offset to instrument number
    ld  a,(hl)          ; load instrument number
    ld  (iy+10),a
    ld  a,c
    ld  hl,xwavvols - 1
    add_hl_a
    ld  a,(iy+15)
    and 1
    ld  d,a
    ld  a,(play_fading)
    or  a
    jr  nz,play_wavevtfd
    ld  a,(hl)
    add a,a
    add a,a
    or  d
    ld  (iy+15),a
    ret

play_wavevtfd:
    ld  a,(hl)
    add a,a
    add a,a
    or  d
    cp  (iy+15)
    ret c
    ld  (iy+15),a
    ret


;--- Play volume event ---

play_wchgvol:   
    sub 146
    xor 31
    add a,a
play_wchgvol2:  
    add a,a ; * 4, OPL4 can handle 0-127
    add a,a
    
    ld  c,a
    ld  a,(play_fading)
    or  a
    jr  z,play_wchgvolfd
    ld  a,c
    or  1
    cp  (iy+15)
    ret c

play_wchgvolfd:
    ld  a,0x50 - 1
    add a,b
    out (WVIO),a
    ld  a,(iy+15)    ; level direct
    and 1
    or  c
    ld  (iy+15),a
    ;opl4_wait   ; wait if Turbo-R
    out (WVIO+1),a
    ret

;--- Link note ---

play_wlnk:  
    ld  (iy+2),0
    push    bc
    sub 202
    add a,(iy)
    ld  (iy),a

    bit 0,(iy+6)
    jr  z,play_wlnk2
    bit 7,(iy+7)
    jr  nz,play_wlnk3

play_wlnk2: 
    ld  hl,tabdiv12
    ld  c,a
    ld  b,0
    add hl,bc
    add hl,bc
    ld  c,(hl)
    inc hl
    ld  a,(hl)
    ld  l,(iy+16)
    ld  h,(iy+17)
    add_hl_a    ; ptr to freq

    ld  e,(hl)
    inc hl
    ld  d,(hl)
    ex  de,hl   ; HL = freq

    add hl,hl
    ld  a,h
    add a,c
    ld  h,a
play_wlnk_7:    
    ld  d,0
    ld  e,(iy+5)
    bit 7,e
    jr  z,play_wlnk_6
    dec d
play_wlnk_6:
    add hl,de   ; detune...
    add hl,de

    ld  (iy+18),l    ; freq fine
    ld  (iy+19),h

    pop bc
    ld  a,0x20 - 1
    add a,b
    out (WVIO),a
    ld  a,l
    or  (iy+6)
    ;opl4_wait   ; wait if Turbo-R
    out (WVIO+1),a ; freq + tone

    ld  a,0x38 - 1
    add a,b
    ;opl4_wait   ; wait if Turbo-R
    out (WVIO),a
    ld  a,h
    or  (iy+12)
    ;opl4_wait   ; wait if Turbo-R
    out (WVIO+1),a ; freq
    ret

play_wlnk3: 
    ld  l,(iy+16)    ; link own wave
    ld  h,(iy+17)
    ld  e,a
    ld  d,0
    add hl,de
    add hl,de
    ld  e,(hl)
    inc hl
    ld  d,(hl)
    ex  de,hl   ; freq
    jp  play_wlnk_7


;--- Play stereo event ---

play_wchgste:   
    sub 178 + 7
play_wchgste2:  
    and 00001111b
    ld  d,a
    ld  a,(iy+11)
    and 11110000b
    or  d
    ld  (iy+11),a
    ld  a,0x68 - 1
    add a,b
    out (WVIO),a
    ld  (iy+2),0
    ;opl4_wait   ; wait if Turbo-R
    in  a,(WVIO + 1)
    and 11110000b
    or  d
    ;opl4_wait   ; wait if Turbo-R
    out (WVIO + 1),a
    ret

;--- Pitch bending ---

play_wchgpit:   
    sub 221
    ld  (iy+2),1    ; Pitch bending on
    add a,a
    add a,a
    ld  (iy+3),a ; Set pitch bend speed
    rlca        ; bit 7,a
    jr  c,play_wchgpit2
    ld  (iy+4),0
    ret

play_wchgpit2:  
    ld  (iy+4),0xff
    ret


;--- Modulation event ---

play_wchgmod:
    sub 238 - 2
    ld  (iy+2),a
    add a,a
    add a,a
    add a,a
    add a,a
    ld  hl,xmodtab - 2 * 16
    add_hl_a
    ld  (iy+3),l
    ld  (iy+4),h
    ret

;--- Set detune ---

play_wchgdet:   
    sub 234
    add a,a
    add a,a ; * 4
    ld  (iy+5),a
    ret

;--- Damp ---

play_chgdmp:
    ld  a,0x68 - 1
    add a,b ; calc. register
    out (WVIO),a
    ld  (iy+2),0    ; pb/mod off
    opl4_7Mhz
    ;opl4_wait   ; wait if Turbo-R
    in  a,(WVIO+1)
    or  01000000b
    opl4_7Mhz   ; wait if 7Mhz
    ;opl4_wait   ; wait if Turbo-R
    out (WVIO + 1),a
    ret

;--- Pseudo reverb on ---

play_chgpsr:    
    set 3,(iy+12)
    ret

;--- Pseudo reverb off ---

play_chgpso:    
    res 3,(iy+12)
    ret

;--- LFO ---

play_chglfo:    
    ld  a,0x68 - 1
    add a,b ; calc. register
    out (WVIO),a
    opl4_7Mhz   ; wait if 7Mhz
    ;opl4_wait   ; wait if Turbo-R
    in  a,(WVIO+1)
    xor 100000b
    opl4_7Mhz   ; wait if 7Mhz
    ;opl4_wait   ; wait if Turbo-R
    out (WVIO+1),a
    ret

;--- eXtra Lfo Settings

play_chgxls:
    sub 246
    add a,a
    ld  hl,xls_tabel
    add_hl_a

    ld  a,0x68 - 1
    add a,b ; calc. register
    ld  d,a ; Save calculation for later
    out (WVIO),a
    opl4_7Mhz   ; wait if 7Mhz
    ;opl4_wait   ; wait if Turbo-R
    in  a,(WVIO+1)
    ;opl4_wait   ; wait if Turbo-R
    opl4_7Mhz
    ld  c,a
    set 5,a
    out (WVIO+1),a

    ld  a,0x80 - 1
    add a,b ; calc. register
    out (WVIO),a
    ld  a,(hl)
    ;opl4_wait   ; wait if Turbo-R
    opl4_7Mhz
    out (WVIO+1),a
    inc hl

    ld  a,0xE0 - 1
    add a,b ; calc. register
    out (WVIO),a
    ld  a,(hl)
    ;opl4_wait   ; wait if Turbo-R
    out (WVIO+1),a
    ;opl4_wait   ; wait if Turbo-R
    opl4_7Mhz
    ld  a,d ; Reg d = 68
    out (WVIO),a
    ;opl4_wait
    ld  a,c ; Reg c = contents reg 68
    res 5,a
    out (WVIO+1),a
    ret

default_xls_tabel:
    db 49,0
    db 50,0
    db 51,0
    db 52,0
    db 53,0
    db 54,0
    db 55,0
    db 58,5
    db 03,0

;--------------------------
;--- CMD Event routines ---
;--------------------------

;-- change tempo --

play_chgtmp:    
    cpl
    add a,25 +1
    ld  (play_speed),a
    jp  (ix)

;-- change base frequency --

play_chgbasefr:
    ld  c,a
    ld  a,2
    out (0xc4),a
    ld  a,c
    sub 77
    ;opl4_wait   ; wait if turbo r
    out (0xc5),a
    neg
    ld  (xhzequal),a
    jp  (ix)


;-- end of pattern --

play_endop: 
    ld  a,15
    ld  (play_step),a
    jp  (ix)

;--- set transpose ---

play_chgtrs:    
    sub 52
    ld  (play_tspval),a
    jp  (ix)



;---------------------------
;--- Go to next position ---
;---------------------------

play_nextpos:   
    ld  a,(xleng)
    inc a
    ld  b,a
    ld  a,(play_pos)
    inc a
    cp  b
    jp  c,play_nextpos2
    ld  a,(xloop)
    cp  255
    call    z,play_nextstop ; stop song, want loop OFF

play_nextpos2:
    ld  (play_pos),a
    ld  hl,(pos_address)
    add_hl_a
    ld  a,(hl)
    ld  (current_pat),a
    add a,a
    ld  hl,(pat_address)
    add_hl_a

    ld  e,(hl)
    inc hl
    ld  d,(hl)

    ex  de,hl

    ld  a,h
    and 00111111b
    ld  h,a
    ld  de,(songdata_adres)
    add hl,de
    ret
play_nextstop:
    call    stop_music
    xor a
    ret

;--------------------------------
;--- Pitch interrupt routines ---
;--------------------------------

;----- pitch bending/modulation -----

play_pitch:
    ld  iy,play_table_wav
    ld  de,PTW_SIZE
    ld  hl,play_pitchwvl2
    ld  b,WAVCHNS  ; wave channels
play_pitchwlus:
    ld  a,(iy+2)
    or  a
    jp  nz,play_pitch_wdo
play_pitchwvl2:
    add iy,de
    djnz    play_pitchwlus
    ret



;--- pitch bending ---

play_pitch_wdo: 
    exx

    ld  c,a

    ld  l,(iy+3) ; pitch bend speed
    ld  h,(iy+4)
    dec c
    jp  nz,play_mod_wdo ; modulation
    ex  de,hl
play_pitch_wd4:
    ld  h,(iy+19)
    ld  l,(iy+18)
    add hl,de   ; sliding
    bit 3,h
    jr  z,play_pitch_wd5
    bit 7,d
    jr  nz,play_pitch_wd6
    ld  a,h
    add a,00001000b
    ld  h,a
    jr  play_pitch_wd5
play_pitch_wd6:
    res 3,h
play_pitch_wd5:
    ld  (iy+18),l    ; freq fine
    ld  (iy+19),h
    ld  a,(iy+1)
    ld  c,a
    out (WVIO),a
    ld  a,l
    or  (iy+6)
    ;opl4_wait   ; wait if Turbo-R
    opl4_7Mhz
    out (WVIO+1),a ; freq + tone

    ld  a,c
    add a,24
    opl4_7Mhz   ; wait if 7Mhz
    ;opl4_wait   ; wait if Turbo-R
    out (WVIO),a
    ld  a,h
    opl4_7Mhz   ; wait if 7Mhz
    ;opl4_wait   ; wait if Turbo-R
    out (WVIO+1),a ; freq
    exx
    jp  (hl)


;---- modulation ----

play_mod_wdo:
    ld  d,0
    ld  a,(hl)
    add a,a
    add a,a
    ld  e,a
    jr  nc,play_mod_wdo3
    dec d
play_mod_wdo3:
    inc hl
    ld  a,(hl)
    cp  10
    jp  nz,play_mod_wdo2
    ld  a,c

    ld  hl,xmodtab - 16
    add a,a
    add a,a
    add a,a
    add a,a
    add_hl_a
play_mod_wdo2:
    ld  (iy+3),l
    ld  (iy+4),h
    jp  play_pitch_wd4


;-------------------------------
;--- Fade interrupt routines ---
;------------------------------
play_fade:  
    ld  a,(play_fadespd)    ; speed
    ld  hl,play_fadecnt
    inc (hl)
    cp  (hl)
    ret nz
    ld  (hl),0

    ld  b,WAVCHNS
    ld  iy,play_table_wav
    ld  de,PTW_SIZE
play_fadelp:    
    ld  a,(iy+15)
    add a,8    ; -4, but bit 0 is not for volume
    jr  nc,play_fade2
    ld  a,255
play_fade2: 
    ld  (iy+15),a
    ld  a,0x50 - 1
    add a,b
    out (WVIO),a
    ld  a,(iy+15)    ; level direct
    ;opl4_wait   ; wait if Turbo-R
    out (WVIO+1),a
    add iy,de
    djnz    play_fadelp

    ld  hl,play_fadetcnt   ; total counter
    inc (hl)
    ld  a,(hl)
    cp  33 ; will always be faded out in 33 steps
    ret nz
    xor a
    ld  (play_fading),a
    jp  stop_music

;----------------
;--- OPL4 out ---
;----------------

opl4_out_wave:  
    ex  af,af'
    ld  a,c
    ;opl4_wait   ; wait if Turbo-R
    out (WVIO),a
    ex  af,af'
    opl4_7Mhz   ; wait if 7Mhz
    ;opl4_wait   ; wait if Turbo-R
    out (WVIO+1),a
    ret
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;		


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;; MWK files


;;;don't use it if you don't need wave kit (if not will use plenty of crap)
; updates tones_data & waves memory variables based on the MWK file
;hl - wavekit file (*.MWK)
load_mwkdata:	
	push		hl
	ld			de,6+4	;skip header (6 bytes) and extra info (4 bytes) 	;header must be 'MBMS',#10,#0D !!! ... extra info see below (we just need 4th byte out of 4)
	add			hl,de
	;hl set
	ld	de,tones_data
	ld	bc,64			;64 byte for tones
	ldir
	
	pop			hl
	push		hl			;keep original mwk file location on stack
	
	ld			de,6+3		;bye 10th (+9) holds number of waves available.... Every wave is 25 bytes!
	add			hl,de
	ld			a,[hl]
	ld			b,a			;b holds number of waves available
	
	ld	hl,0
	ld	de,25
mwkload_lp1:	add	hl,de
	djnz	mwkload_lp1		;loops as many times as b
	push	hl
	pop		bc				;number of bytes to transfer
	
	pop		hl
	ld		de,6+4+64		;skip header, extra info and 64 byte for tones
	add		hl,de			;hl set (origin)	
	ld		de,waves
	ldir
	ret		
		
		
		
		
		
		
		
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;







