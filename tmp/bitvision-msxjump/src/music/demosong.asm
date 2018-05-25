; Compiled using tt_compile.exe V0.3 [12-04-2015]
; Copyright 2015 Richard Cornelisse

; Song: Zelda Theme -just a test song-  
; By:   Huey <org:maktone,natan1>   2013

;	org $c000

; [ Song start data ]
	db $08				; Initial song speed.
	dw .waveform_start 		; Start of the waveform data.
	dw .instrument_start 		; Start of the instrument data.

; [ Song order pointer list ]
		dw .track_0,.track_1,.track_2,.track_3,.track_4,.track_5,.track_6,.track_7		; Sequence step 0 /pattern 0
		dw .track_8,.track_9,.track_10,.track_11,.track_12,.track_13,.track_14,.track_15		; Sequence step 1 /pattern 1
.restart:
		dw .track_16,.track_17,.track_18,.track_19,.track_20,.track_21,.track_22,.track_23		; Sequence step 2 /pattern 2
		dw .track_24,.track_25,.track_26,.track_27,.track_28,.track_29,.track_30,.track_31		; Sequence step 3 /pattern 3
		dw .track_32,.track_33,.track_34,.track_35,.track_36,.track_37,.track_38,.track_39		; Sequence step 4 /pattern 4
		dw .track_40,.track_41,.track_42,.track_43,.track_44,.track_45,.track_46,.track_47		; Sequence step 5 /pattern 5
		dw .track_48,.track_49,.track_50,.track_51,.track_52,.track_53,.track_54,.track_55		; Sequence step 6 /pattern 6
		dw .track_56,.track_57,.track_2,.track_58,.track_59,.track_60,.track_61,.track_62		; Sequence step 7 /pattern 7
		dw .track_63,.track_64,.track_65,.track_66,.track_67,.track_68,.track_69,.track_70		; Sequence step 8 /pattern 8
		dw .track_71,.track_72,.track_73,.track_74,.track_75,.track_76,.track_77,.track_78		; Sequence step 9 /pattern 9
		dw 0x0000, .restart			; End of sequence delimiter + restart address.

.waveform_start:
	db $00,$70,$50,$20,$50,$70,$30,$00,$50,$7F,$60,$10,$30,$40,$00,$B0,$10,$60,$00,$E0,$F0,$00,$B0,$90,$C0,$10,$E0,$A0,$C0,$F0,$C0,$A0	; Waveform 0(was 0)
	db $00,$4E,$62,$6D,$75,$7A,$7D,$7E,$7F,$7E,$7D,$7A,$75,$6D,$62,$4E,$00,$B1,$9D,$92,$8A,$85,$82,$81,$80,$81,$82,$85,$8A,$92,$9D,$B1	; Waveform 1(was 4)
	db $C0,$C0,$C0,$C0,$C0,$C0,$C0,$C0,$C0,$C0,$C0,$C0,$C0,$C0,$C0,$C0,$3F,$3F,$3F,$3F,$3F,$3F,$3F,$3F,$3F,$3F,$3F,$3F,$3F,$3F,$3F,$7F	; Waveform 2(was 5)
	db $80,$C8,$20,$7F,$30,$C8,$80,$90,$A8,$C0,$E0,$00,$20,$38,$50,$60,$70,$78,$7C,$7F,$7C,$78,$70,$60,$50,$38,$20,$00,$E0,$C0,$A8,$90	; Waveform 3(was 6)
	db $80,$88,$90,$98,$A0,$B0,$B0,$B8,$C0,$C8,$D0,$D8,$E0,$E8,$F0,$F8,$00,$08,$10,$18,$20,$28,$30,$38,$40,$48,$50,$58,$60,$68,$70,$78	; Waveform 4(was 7)
	db $00,$F8,$F0,$E8,$E0,$D8,$D0,$C8,$C0,$B8,$B0,$A8,$A0,$98,$90,$88,$80,$7F,$70,$68,$60,$58,$50,$48,$40,$38,$30,$28,$20,$18,$10,$08	; Waveform 5(was 10)
	db $00,$00,$00,$00,$00,$40,$40,$00,$00,$B0,$B0,$B0,$00,$00,$00,$00,$40,$40,$40,$00,$B0,$B0,$00,$00,$00,$00,$40,$40,$00,$00,$B0,$B0	; Waveform 6(was 11)
	db $00,$7F,$00,$80,$A0,$C0,$D8,$F0,$08,$20,$30,$40,$50,$60,$70,$78,$7C,$7F,$7C,$78,$70,$60,$50,$40,$30,$20,$08,$F0,$D8,$C0,$A0,$80	; Waveform 7(was 13)
	db $00,$30,$50,$60,$70,$60,$50,$30,$00,$D0,$B0,$A0,$90,$A0,$B0,$D0,$00,$40,$60,$70,$60,$40,$00,$C0,$A0,$90,$A0,$C0,$00,$70,$00,$90	; Waveform 8(was 22)
	db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; Waveform 9(was 31)

.instrument_start:
	dw .ins_1
	dw .ins_2
	dw .ins_3
	dw .ins_4
	dw .ins_5
	dw .ins_6
	dw .ins_7
	dw .ins_8
	dw .ins_9
	dw .ins_10
	dw .ins_11
	dw .ins_12
	dw .ins_13
	dw .ins_14
	dw .ins_15
	dw .ins_16
	dw .ins_17
	dw .ins_18
	dw .ins_19
	dw .ins_20
	dw .ins_21
	dw .ins_22
	dw .ins_23
	dw .ins_24
	dw .ins_25
	dw .ins_26
	dw .ins_27
.ins_1:						; Violin          
		db 32					; Waveform (was 7)
		db $11,$0E
		db $11,$0E
		db $11,$0E
		db $11,$0E
		db $11,$0D
		db $11,$0C
		db $11,$0C
		db $11,$0A
		db $11,$09
.rst_i1:
		db $15,$08,$01,$00
		db $15,$08,$02,$00
		db $15,$07,$FE,$FF
		db $15,$07,$FF,$FF
		db $15,$07,$FF,$FF
		db $15,$07,$FE,$FF
		db $15,$07,$02,$00
		db $1D,$07,$01,$00
		dw .rst_i1
.ins_2:						; Guitar          
		db 56					; Waveform (was 13)
		db $11,$0A
		db $11,$09
		db $11,$0A
		db $11,$08
		db $11,$08
		db $11,$08
		db $11,$08
		db $11,$07
		db $11,$06
.rst_i2:
		db $11,$05
		db $11,$05
		db $19,$04
		dw .rst_i2
.ins_3:						; Piano           
		db 24					; Waveform (was 6)
		db $11,$0E
		db $11,$0F
		db $11,$0F
		db $11,$0D
		db $11,$0B
		db $11,$0B
		db $11,$0B
		db $11,$0A
		db $11,$09
		db $11,$08
		db $11,$08
.rst_i3:
		db $15,$07,$01,$00
		db $15,$07,$02,$00
		db $15,$07,$FE,$FF
		db $15,$07,$FF,$FF
		db $15,$07,$FF,$FF
		db $15,$07,$FE,$FF
		db $15,$07,$02,$00
		db $15,$07,$01,$00
		db $19,$07
		dw .rst_i3
.ins_4:						; Flute           
.ins_5:						; Clarinet        
		db 16					; Waveform (was 5)
		db $11,$0C
		db $11,$0A
		db $11,$0C
		db $11,$0B
		db $11,$0B
		db $11,$0B
		db $11,$0B
		db $11,$0A
		db $11,$09
.rst_i5:
		db $11,$08
		db $11,$08
		db $15,$07,$01,$00
		db $15,$07,$02,$00
		db $15,$07,$FD,$FF
		db $15,$07,$FF,$FF
		db $15,$07,$FE,$FF
		db $1D,$07,$03,$00
		dw .rst_i5
.ins_6:						; Oboe            
.ins_7:						; Trumpet         
.ins_8:						; Organ           
.ins_9:						; Horn            
.ins_10:						; Synth           
		db 40					; Waveform (was 10)
		db $11,$0A
		db $11,$0A
		db $11,$09
		db $11,$09
		db $11,$08
		db $11,$08
		db $15,$07,$01,$00
		db $15,$07,$02,$00
		db $15,$06,$FD,$FF
		db $15,$06,$FF,$FF
		db $15,$06,$FE,$FF
		db $15,$06,$03,$00
		db $11,$05
		db $11,$04
		db $11,$04
.rst_i10:
		db $15,$03,$01,$00
		db $15,$03,$02,$00
		db $15,$03,$FD,$FF
		db $15,$03,$FF,$FF
		db $15,$03,$FE,$FF
		db $1D,$03,$03,$00
		dw .rst_i10
.ins_11:						; Harpsichord     
		db 48					; Waveform (was 11)
		db $11,$0C
		db $11,$0A
		db $11,$0C
		db $11,$0B
		db $11,$0B
		db $11,$0B
		db $11,$0B
		db $11,$0A
		db $11,$09
.rst_i11:
		db $11,$08
		db $11,$08
		db $15,$07,$01,$00
		db $15,$07,$02,$00
		db $15,$07,$FD,$FF
		db $15,$07,$FF,$FF
		db $15,$07,$FE,$FF
		db $1D,$07,$03,$00
		dw .rst_i11
.ins_12:						; Vibraphone      
.ins_13:						; Synth Bass      
		db 56					; Waveform (was 13)
		db $11,$0C
		db $11,$0A
		db $11,$0C
		db $11,$0B
		db $11,$0B
		db $11,$0B
		db $11,$0B
		db $11,$0A
		db $11,$09
.rst_i13:
		db $11,$08
		db $11,$08
		db $15,$07,$01,$00
		db $15,$07,$02,$00
		db $15,$07,$FD,$FF
		db $15,$07,$FF,$FF
		db $15,$07,$FE,$FF
		db $1D,$07,$03,$00
		dw .rst_i13
.ins_14:						; Acoustic Bass   
.ins_15:						; Electric Guitar 
.ins_16:						; USER            
		db 64					; Waveform (was 22)
		db $11,$0F
		db $11,$0F
		db $11,$0E
		db $11,$0D
		db $11,$0C
		db $11,$0B
		db $11,$0A
		db $11,$09
.rst_i16:
		db $15,$08,$01,$00
		db $11,$08
		db $15,$08,$FF,$FF
		db $19,$08
		dw .rst_i16
.ins_17:						; Bass drum       
		db 72					; Waveform (was 31)
		db $15,$0F,$28,$01
.rst_i17:
		db $09,$00
		dw .rst_i17
.ins_18:						; Snare drum      
		db 72					; Waveform (was 31)
		db $91,$0F
		db $81,$0D
		db $81,$0D
		db $81,$0D
		db $81,$09
		db $81,$09
		db $81,$09
.rst_i18:
		db $09,$00
		dw .rst_i18
.ins_19:						; Tom             
.ins_20:						; Closed hi-hat   
		db 72					; Waveform (was 31)
		db $81,$0F
.rst_i20:
		db $09,$00
		dw .rst_i20
.ins_21:						; Cymbal          
		db 72					; Waveform (was 31)
		db $E1,$0F,$01
		db $E1,$0C,$01
		db $E1,$0C,$01
.rst_i21:
		db $8B,$FF
		dw .rst_i21
.ins_22:						; Open hi-hat     
.ins_23:						;                 
		db 0					; Waveform (was 0)
.rst_i23:
		db $09,$00
		dw .rst_i23
.ins_24:						;                 
.ins_25:						;                 
.ins_26:						;                 
.ins_27:						;                 
		db 0					; Waveform (was 0)
.rst_i27:
		db $09,$00
		dw .rst_i27

; [ Song track data ]
.track_0:
	db $18		;[Note] 25
	db $6F		;[Volume] 15
	db $80		;[Instrument] 17
	db $C5		;[Wait] 6
	db $18		;[Note] 25
	db $81		;[Instrument] 18
	db $C1		;[Wait] 2
	db $30		;[Note] 49
	db $83		;[Instrument] 20
				;[Skip delay] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $18		;[Note] 25
	db $80		;[Instrument] 17
	db $C5		;[Wait] 6
	db $18		;[Note] 25
	db $81		;[Instrument] 18
	db $C1		;[Wait] 2
	db $30		;[Note] 49
	db $83		;[Instrument] 20
				;[Skip delay] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $18		;[Note] 25
	db $80		;[Instrument] 17
	db $C5		;[Wait] 6
	db $18		;[Note] 25
	db $81		;[Instrument] 18
	db $C1		;[Wait] 2
	db $30		;[Note] 49
	db $83		;[Instrument] 20
				;[Skip delay] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $18		;[Note] 25
	db $80		;[Instrument] 17
	db $C5		;[Wait] 6
	db $18		;[Note] 25
	db $81		;[Instrument] 18
	db $C1		;[Wait] 2
	db $30		;[Note] 49
	db $83		;[Instrument] 20
				;[Skip delay] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $18		;[Note] 25
	db $80		;[Instrument] 17
	db $C5		;[Wait] 6
	db $18		;[Note] 25
	db $81		;[Instrument] 18
	db $C1		;[Wait] 2
	db $30		;[Note] 49
	db $83		;[Instrument] 20
				;[Skip delay] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $18		;[Note] 25
	db $80		;[Instrument] 17
	db $C3		;[Wait] 4
	db $BF		;[End-Of-Track]
.track_1:
	db $07		;[Note] 8
	db $6F		;[Volume] 15
	db $7F		;[Instrument] 16
	db $C5		;[Wait] 6
	db $07		;[Note] 8
	db $C1		;[Wait] 2
	db $07		;[Note] 8
				;[Skip delay] 2
	db $07		;[Note] 8
				;[Skip delay] 2
	db $07		;[Note] 8
	db $C5		;[Wait] 6
	db $07		;[Note] 8
	db $C1		;[Wait] 2
	db $07		;[Note] 8
				;[Skip delay] 2
	db $07		;[Note] 8
				;[Skip delay] 2
	db $05		;[Note] 6
	db $C5		;[Wait] 6
	db $05		;[Note] 6
	db $C1		;[Wait] 2
	db $05		;[Note] 6
				;[Skip delay] 2
	db $05		;[Note] 6
				;[Skip delay] 2
	db $05		;[Note] 6
	db $C5		;[Wait] 6
	db $05		;[Note] 6
	db $C1		;[Wait] 2
	db $05		;[Note] 6
				;[Skip delay] 2
	db $05		;[Note] 6
				;[Skip delay] 2
	db $03		;[Note] 4
	db $C5		;[Wait] 6
	db $03		;[Note] 4
	db $C1		;[Wait] 2
	db $03		;[Note] 4
				;[Skip delay] 2
	db $03		;[Note] 4
				;[Skip delay] 2
	db $03		;[Note] 4
	db $C3		;[Wait] 4
	db $BF		;[End-Of-Track]
.track_2:
	db $FF		;[Wait] 64
	db $BF		;[End-Of-Track]
.track_3:
	db $13		;[Note] 20
	db $6F		;[Volume] 15
	db $7F		;[Instrument] 16
	db $C5		;[Wait] 6
	db $13		;[Note] 20
	db $C1		;[Wait] 2
	db $13		;[Note] 20
				;[Skip delay] 2
	db $13		;[Note] 20
				;[Skip delay] 2
	db $13		;[Note] 20
	db $C5		;[Wait] 6
	db $13		;[Note] 20
	db $C1		;[Wait] 2
	db $13		;[Note] 20
				;[Skip delay] 2
	db $13		;[Note] 20
				;[Skip delay] 2
	db $11		;[Note] 18
	db $C5		;[Wait] 6
	db $11		;[Note] 18
	db $C1		;[Wait] 2
	db $11		;[Note] 18
				;[Skip delay] 2
	db $11		;[Note] 18
				;[Skip delay] 2
	db $11		;[Note] 18
	db $C5		;[Wait] 6
	db $11		;[Note] 18
	db $C1		;[Wait] 2
	db $11		;[Note] 18
				;[Skip delay] 2
	db $11		;[Note] 18
				;[Skip delay] 2
	db $0F		;[Note] 16
	db $C5		;[Wait] 6
	db $0F		;[Note] 16
	db $C1		;[Wait] 2
	db $0F		;[Note] 16
				;[Skip delay] 2
	db $0F		;[Note] 16
				;[Skip delay] 2
	db $0F		;[Note] 16
	db $C3		;[Wait] 4
	db $BF		;[End-Of-Track]
.track_4:
	db $65		;[Volume] 5
	db $72		;[Instrument] 3
	db $C0		;[Wait] 1
	db $23		;[Note] 36
	db $CF		;[Wait] 16
	db $23		;[Note] 36
	db $C1		;[Wait] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $21		;[Note] 34
	db $C3		;[Wait] 4
	db $21		;[Note] 34
	db $C1		;[Wait] 2
	db $21		;[Note] 34
	db $C9		;[Wait] 10
	db $21		;[Note] 34
	db $C1		;[Wait] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $22		;[Note] 35
	db $C3		;[Wait] 4
	db $22		;[Note] 35
	db $C1		;[Wait] 2
	db $22		;[Note] 35
	db $C8		;[Wait] 9
	db $BF		;[End-Of-Track]
.track_5:
	db $23		;[Note] 36
	db $6E		;[Volume] 14
	db $72		;[Instrument] 3
	db $CF		;[Wait] 16
	db $23		;[Note] 36
	db $C1		;[Wait] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $21		;[Note] 34
	db $C3		;[Wait] 4
	db $21		;[Note] 34
	db $C1		;[Wait] 2
	db $21		;[Note] 34
	db $C9		;[Wait] 10
	db $21		;[Note] 34
	db $C1		;[Wait] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $22		;[Note] 35
	db $C3		;[Wait] 4
	db $22		;[Note] 35
	db $C1		;[Wait] 2
	db $22		;[Note] 35
	db $C9		;[Wait] 10
	db $BF		;[End-Of-Track]
.track_6:
	db $2B		;[Note] 44
	db $6E		;[Volume] 14
	db $70		;[Instrument] 1
	db $CF		;[Wait] 16
	db $2B		;[Note] 44
	db $C1		;[Wait] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $2B		;[Note] 44
	db $C3		;[Wait] 4
	db $29		;[Note] 42
	db $C1		;[Wait] 2
	db $2B		;[Note] 44
	db $C9		;[Wait] 10
	db $2B		;[Note] 44
	db $C1		;[Wait] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $2B		;[Note] 44
	db $C3		;[Wait] 4
	db $29		;[Note] 42
	db $C1		;[Wait] 2
	db $2B		;[Note] 44
	db $C9		;[Wait] 10
	db $BF		;[End-Of-Track]
.track_7:
	db $65		;[Volume] 5
	db $70		;[Instrument] 1
	db $C0		;[Wait] 1
	db $2B		;[Note] 44
	db $CF		;[Wait] 16
	db $2B		;[Note] 44
	db $C1		;[Wait] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $2B		;[Note] 44
	db $C3		;[Wait] 4
	db $29		;[Note] 42
	db $C1		;[Wait] 2
	db $2B		;[Note] 44
	db $C9		;[Wait] 10
	db $2B		;[Note] 44
	db $C1		;[Wait] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $2B		;[Note] 44
	db $C3		;[Wait] 4
	db $29		;[Note] 42
	db $C1		;[Wait] 2
	db $2B		;[Note] 44
	db $C8		;[Wait] 9
	db $BF		;[End-Of-Track]
.track_8:
	db $C1		;[Wait] 2
	db $18		;[Note] 25
	db $81		;[Instrument] 18
				;[Skip delay] 2
	db $18		;[Note] 25
	db $83		;[Instrument] 20
				;[Skip delay] 2
	db $18		;[Note] 25
				;[Skip delay] 2
	db $18		;[Note] 25
	db $80		;[Instrument] 17
	db $C5		;[Wait] 6
	db $18		;[Note] 25
	db $81		;[Instrument] 18
	db $C1		;[Wait] 2
	db $18		;[Note] 25
	db $83		;[Instrument] 20
				;[Skip delay] 2
	db $18		;[Note] 25
				;[Skip delay] 2
	db $18		;[Note] 25
	db $80		;[Instrument] 17
	db $C2		;[Wait] 3
	db $18		;[Note] 25
	db $6A		;[Volume] 10
	db $81		;[Instrument] 18
				;[Skip delay] 3
	db $18		;[Note] 25
	db $6F		;[Volume] 15
				;[Skip delay] 3
	db $18		;[Note] 25
	db $80		;[Instrument] 17
				;[Skip delay] 3
	db $18		;[Note] 25
	db $C5		;[Wait] 6
	db $18		;[Note] 25
	db $81		;[Instrument] 18
	db $C3		;[Wait] 4
	db $18		;[Note] 25
	db $80		;[Instrument] 17
	db $C1		;[Wait] 2
	db $18		;[Note] 25
	db $C5		;[Wait] 6
	db $18		;[Note] 25
	db $81		;[Instrument] 18
				;[Skip delay] 6
	db $18		;[Note] 25
	db $80		;[Instrument] 17
				;[Skip delay] 6
	db $35		;[Note] 54
	db $81		;[Instrument] 18
	db $C1		;[Wait] 2
	db $BF		;[End-Of-Track]
.track_9:
	db $C1		;[Wait] 2
	db $03		;[Note] 4
				;[Skip delay] 2
	db $03		;[Note] 4
				;[Skip delay] 2
	db $03		;[Note] 4
				;[Skip delay] 2
	db $03		;[Note] 4
	db $C5		;[Wait] 6
	db $02		;[Note] 3
				;[Skip delay] 6
	db $02		;[Note] 3
				;[Skip delay] 6
	db $04		;[Note] 5
	db $C2		;[Wait] 3
	db $06		;[Note] 7
				;[Skip delay] 3
	db $07		;[Note] 8
	db $C5		;[Wait] 6
	db $07		;[Note] 8
	db $C1		;[Wait] 2
	db $07		;[Note] 8
				;[Skip delay] 2
	db $05		;[Note] 6
				;[Skip delay] 2
	db $07		;[Note] 8
	db $C5		;[Wait] 6
	db $07		;[Note] 8
				;[Skip delay] 6
	db $05		;[Note] 6
				;[Skip delay] 6
	db $05		;[Note] 6
	db $C1		;[Wait] 2
	db $BF		;[End-Of-Track]
.track_10:
	db $6F		;[Volume] 15
	db $71		;[Instrument] 2
	db $D0		;[Wait] 17
	db $98, $09	; Speed 
	db $C6		;[Wait] 7
	db $98, $10	; Speed 
	db $C0		;[Wait] 1
	db $98, $09	; Speed 
				;[Skip delay] 1
	db $98, $10	; Speed 
				;[Skip delay] 1
	db $98, $09	; Speed 
				;[Skip delay] 1
	db $98, $10	; Speed 
				;[Skip delay] 1
	db $98, $09	; Speed 
				;[Skip delay] 1
	db $98, $10	; Speed 
	db $C1		;[Wait] 2
	db $98, $08	; Speed 
	db $C0		;[Wait] 1
	db $2B		;[Note] 44
				;[Skip delay] 1
	db $2F		;[Note] 48
				;[Skip delay] 1
	db $32		;[Note] 51
				;[Skip delay] 1
	db $37		;[Note] 56
				;[Skip delay] 1
	db $3B		;[Note] 60
	db $C1		;[Wait] 2
	db $3B		;[Note] 60
	db $C0		;[Wait] 1
	db $37		;[Note] 56
	db $C4		;[Wait] 5
	db $2B		;[Note] 44
	db $C0		;[Wait] 1
	db $2F		;[Note] 48
				;[Skip delay] 1
	db $32		;[Note] 51
				;[Skip delay] 1
	db $37		;[Note] 56
				;[Skip delay] 1
	db $3B		;[Note] 60
	db $C1		;[Wait] 2
	db $3B		;[Note] 60
	db $C0		;[Wait] 1
	db $37		;[Note] 56
				;[Skip delay] 1
	db $32		;[Note] 51
				;[Skip delay] 1
	db $2F		;[Note] 48
				;[Skip delay] 1
	db $2B		;[Note] 44
	db $C1		;[Wait] 2
	db $29		;[Note] 42
	db $C0		;[Wait] 1
	db $2D		;[Note] 46
				;[Skip delay] 1
	db $32		;[Note] 51
				;[Skip delay] 1
	db $35		;[Note] 54
				;[Skip delay] 1
	db $39		;[Note] 58
	db $C1		;[Wait] 2
	db $39		;[Note] 58
	db $C0		;[Wait] 1
	db $BF		;[End-Of-Track]
.track_11:
	db $C1		;[Wait] 2
	db $0F		;[Note] 16
				;[Skip delay] 2
	db $0F		;[Note] 16
				;[Skip delay] 2
	db $0F		;[Note] 16
				;[Skip delay] 2
	db $0F		;[Note] 16
	db $C5		;[Wait] 6
	db $0E		;[Note] 15
				;[Skip delay] 6
	db $0E		;[Note] 15
				;[Skip delay] 6
	db $10		;[Note] 17
	db $C2		;[Wait] 3
	db $12		;[Note] 19
				;[Skip delay] 3
	db $13		;[Note] 20
	db $C5		;[Wait] 6
	db $13		;[Note] 20
	db $C1		;[Wait] 2
	db $13		;[Note] 20
				;[Skip delay] 2
	db $11		;[Note] 18
				;[Skip delay] 2
	db $13		;[Note] 20
	db $C5		;[Wait] 6
	db $13		;[Note] 20
				;[Skip delay] 6
	db $11		;[Note] 18
				;[Skip delay] 6
	db $11		;[Note] 18
	db $C1		;[Wait] 2
	db $BF		;[End-Of-Track]
.track_12:
	db $66		;[Volume] 6
	db $C0		;[Wait] 1
	db $22		;[Note] 35
	db $C1		;[Wait] 2
	db $22		;[Note] 35
				;[Skip delay] 2
	db $22		;[Note] 35
				;[Skip delay] 2
	db $22		;[Note] 35
				;[Skip delay] 2
	db $22		;[Note] 35
	db $C2		;[Wait] 3
	db $1E		;[Note] 31
	db $C0		;[Wait] 1
	db $1E		;[Note] 31
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $1E		;[Note] 31
	db $C2		;[Wait] 3
	db $1E		;[Note] 31
	db $C0		;[Wait] 1
	db $1E		;[Note] 31
	db $A1, $03	; note delay
	db $C1		;[Wait] 2
	db $1E		;[Note] 31
	db $C2		;[Wait] 3
	db $1E		;[Note] 31
	db $C0		;[Wait] 1
	db $1E		;[Note] 31
	db $A1, $04	; note delay
	db $C1		;[Wait] 2
	db $1E		;[Note] 31
	db $C2		;[Wait] 3
	db $1E		;[Note] 31
				;[Skip delay] 3
	db $23		;[Note] 36
	db $C5		;[Wait] 6
	db $23		;[Note] 36
	db $C1		;[Wait] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $23		;[Note] 36
	db $C3		;[Wait] 4
	db $23		;[Note] 36
	db $C1		;[Wait] 2
	db $23		;[Note] 36
	db $C0		;[Wait] 1
	db $24		;[Note] 37
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $26		;[Note] 39
	db $C0		;[Wait] 1
	db $27		;[Note] 40
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $29		;[Note] 42
	db $C3		;[Wait] 4
	db $2B		;[Note] 44
	db $C1		;[Wait] 2
	db $2B		;[Note] 44
	db $C0		;[Wait] 1
	db $BF		;[End-Of-Track]
.track_13:
	db $22		;[Note] 35
	db $C1		;[Wait] 2
	db $22		;[Note] 35
				;[Skip delay] 2
	db $22		;[Note] 35
				;[Skip delay] 2
	db $22		;[Note] 35
				;[Skip delay] 2
	db $22		;[Note] 35
	db $C2		;[Wait] 3
	db $1E		;[Note] 31
	db $C0		;[Wait] 1
	db $1E		;[Note] 31
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $1E		;[Note] 31
	db $C2		;[Wait] 3
	db $1E		;[Note] 31
	db $C0		;[Wait] 1
	db $1E		;[Note] 31
	db $A1, $03	; note delay
	db $C1		;[Wait] 2
	db $1E		;[Note] 31
	db $C2		;[Wait] 3
	db $1E		;[Note] 31
	db $C0		;[Wait] 1
	db $1E		;[Note] 31
	db $A1, $04	; note delay
	db $C1		;[Wait] 2
	db $1E		;[Note] 31
	db $C2		;[Wait] 3
	db $1E		;[Note] 31
				;[Skip delay] 3
	db $23		;[Note] 36
	db $C5		;[Wait] 6
	db $23		;[Note] 36
	db $C1		;[Wait] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $23		;[Note] 36
	db $C3		;[Wait] 4
	db $23		;[Note] 36
	db $C1		;[Wait] 2
	db $23		;[Note] 36
	db $C0		;[Wait] 1
	db $24		;[Note] 37
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $26		;[Note] 39
	db $C0		;[Wait] 1
	db $27		;[Note] 40
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $29		;[Note] 42
	db $C3		;[Wait] 4
	db $2B		;[Note] 44
	db $C1		;[Wait] 2
	db $2B		;[Note] 44
	db $C0		;[Wait] 1
	db $2D		;[Note] 46
	db $A1, $02	; note delay
				;[Skip delay] 1
	db $BF		;[End-Of-Track]
.track_14:
	db $2B		;[Note] 44
	db $C1		;[Wait] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $2B		;[Note] 44
	db $C2		;[Wait] 3
	db $26		;[Note] 39
	db $C0		;[Wait] 1
	db $26		;[Note] 39
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $26		;[Note] 39
	db $C2		;[Wait] 3
	db $26		;[Note] 39
	db $C0		;[Wait] 1
	db $26		;[Note] 39
	db $A1, $03	; note delay
	db $C1		;[Wait] 2
	db $26		;[Note] 39
	db $C2		;[Wait] 3
	db $26		;[Note] 39
	db $C0		;[Wait] 1
	db $26		;[Note] 39
	db $A1, $04	; note delay
	db $C1		;[Wait] 2
	db $26		;[Note] 39
	db $C2		;[Wait] 3
	db $26		;[Note] 39
				;[Skip delay] 3
	db $2B		;[Note] 44
	db $C5		;[Wait] 6
	db $26		;[Note] 39
	db $C9		;[Wait] 10
	db $2B		;[Note] 44
	db $C1		;[Wait] 2
	db $2B		;[Note] 44
	db $C0		;[Wait] 1
	db $2D		;[Note] 46
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $2F		;[Note] 48
	db $C0		;[Wait] 1
	db $30		;[Note] 49
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $32		;[Note] 51
	db $C7		;[Wait] 8
	db $BF		;[End-Of-Track]
.track_15:
	db $66		;[Volume] 6
	db $C0		;[Wait] 1
	db $2B		;[Note] 44
	db $C1		;[Wait] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $2B		;[Note] 44
	db $C2		;[Wait] 3
	db $26		;[Note] 39
	db $C0		;[Wait] 1
	db $26		;[Note] 39
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $26		;[Note] 39
	db $C2		;[Wait] 3
	db $26		;[Note] 39
	db $C0		;[Wait] 1
	db $26		;[Note] 39
	db $A1, $03	; note delay
	db $C1		;[Wait] 2
	db $26		;[Note] 39
	db $C2		;[Wait] 3
	db $26		;[Note] 39
	db $C0		;[Wait] 1
	db $26		;[Note] 39
	db $A1, $04	; note delay
	db $C1		;[Wait] 2
	db $26		;[Note] 39
	db $C2		;[Wait] 3
	db $26		;[Note] 39
				;[Skip delay] 3
	db $2B		;[Note] 44
	db $C5		;[Wait] 6
	db $26		;[Note] 39
	db $C9		;[Wait] 10
	db $2B		;[Note] 44
	db $C1		;[Wait] 2
	db $2B		;[Note] 44
	db $C0		;[Wait] 1
	db $2D		;[Note] 46
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $2F		;[Note] 48
	db $C0		;[Wait] 1
	db $30		;[Note] 49
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $32		;[Note] 51
	db $C6		;[Wait] 7
	db $BF		;[End-Of-Track]
.track_16:
	db $30		;[Note] 49
	db $83		;[Instrument] 20
	db $C1		;[Wait] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $18		;[Note] 25
	db $80		;[Instrument] 17
	db $C5		;[Wait] 6
	db $18		;[Note] 25
	db $81		;[Instrument] 18
	db $C1		;[Wait] 2
	db $30		;[Note] 49
	db $83		;[Instrument] 20
				;[Skip delay] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $18		;[Note] 25
	db $80		;[Instrument] 17
	db $C5		;[Wait] 6
	db $18		;[Note] 25
	db $81		;[Instrument] 18
	db $C1		;[Wait] 2
	db $30		;[Note] 49
	db $83		;[Instrument] 20
				;[Skip delay] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $18		;[Note] 25
	db $80		;[Instrument] 17
	db $C5		;[Wait] 6
	db $18		;[Note] 25
	db $81		;[Instrument] 18
	db $C1		;[Wait] 2
	db $30		;[Note] 49
	db $83		;[Instrument] 20
				;[Skip delay] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $18		;[Note] 25
	db $80		;[Instrument] 17
	db $C5		;[Wait] 6
	db $18		;[Note] 25
	db $81		;[Instrument] 18
	db $C1		;[Wait] 2
	db $30		;[Note] 49
	db $83		;[Instrument] 20
				;[Skip delay] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $18		;[Note] 25
	db $80		;[Instrument] 17
	db $C5		;[Wait] 6
	db $18		;[Note] 25
	db $81		;[Instrument] 18
	db $C1		;[Wait] 2
	db $30		;[Note] 49
	db $83		;[Instrument] 20
				;[Skip delay] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $BF		;[End-Of-Track]
.track_17:
	db $05		;[Note] 6
	db $C1		;[Wait] 2
	db $03		;[Note] 4
				;[Skip delay] 2
	db $05		;[Note] 6
	db $C5		;[Wait] 6
	db $05		;[Note] 6
				;[Skip delay] 6
	db $03		;[Note] 4
				;[Skip delay] 6
	db $03		;[Note] 4
	db $C1		;[Wait] 2
	db $03		;[Note] 4
				;[Skip delay] 2
	db $01		;[Note] 2
				;[Skip delay] 2
	db $03		;[Note] 4
	db $C5		;[Wait] 6
	db $03		;[Note] 4
				;[Skip delay] 6
	db $0A		;[Note] 11
				;[Skip delay] 6
	db $0A		;[Note] 11
	db $C1		;[Wait] 2
	db $0A		;[Note] 11
				;[Skip delay] 2
	db $08		;[Note] 9
				;[Skip delay] 2
	db $0A		;[Note] 11
	db $C5		;[Wait] 6
	db $0A		;[Note] 11
				;[Skip delay] 6
	db $BF		;[End-Of-Track]
.track_18:
	db $35		;[Note] 54
	db $C4		;[Wait] 5
	db $29		;[Note] 42
	db $C0		;[Wait] 1
	db $2D		;[Note] 46
				;[Skip delay] 1
	db $32		;[Note] 51
				;[Skip delay] 1
	db $35		;[Note] 54
				;[Skip delay] 1
	db $39		;[Note] 58
	db $C1		;[Wait] 2
	db $39		;[Note] 58
	db $C0		;[Wait] 1
	db $35		;[Note] 54
				;[Skip delay] 1
	db $33		;[Note] 52
				;[Skip delay] 1
	db $2D		;[Note] 46
				;[Skip delay] 1
	db $29		;[Note] 42
	db $C1		;[Wait] 2
	db $2B		;[Note] 44
	db $C0		;[Wait] 1
	db $2E		;[Note] 47
				;[Skip delay] 1
	db $33		;[Note] 52
				;[Skip delay] 1
	db $37		;[Note] 56
				;[Skip delay] 1
	db $3A		;[Note] 59
				;[Skip delay] 1
	db $2D		;[Note] 46
	db $C1		;[Wait] 2
	db $3A		;[Note] 59
	db $C0		;[Wait] 1
	db $37		;[Note] 56
	db $C3		;[Wait] 4
	db $2B		;[Note] 44
	db $C0		;[Wait] 1
	db $2E		;[Note] 47
				;[Skip delay] 1
	db $33		;[Note] 52
				;[Skip delay] 1
	db $37		;[Note] 56
				;[Skip delay] 1
	db $3A		;[Note] 59
	db $C1		;[Wait] 2
	db $3A		;[Note] 59
	db $C0		;[Wait] 1
	db $37		;[Note] 56
				;[Skip delay] 1
	db $33		;[Note] 52
				;[Skip delay] 1
	db $2E		;[Note] 47
				;[Skip delay] 1
	db $2B		;[Note] 44
	db $C1		;[Wait] 2
	db $29		;[Note] 42
	db $C0		;[Wait] 1
	db $2E		;[Note] 47
				;[Skip delay] 1
	db $32		;[Note] 51
				;[Skip delay] 1
	db $35		;[Note] 54
				;[Skip delay] 1
	db $3A		;[Note] 59
	db $C1		;[Wait] 2
	db $3A		;[Note] 59
	db $C0		;[Wait] 1
	db $35		;[Note] 54
	db $C4		;[Wait] 5
	db $29		;[Note] 42
	db $C0		;[Wait] 1
	db $2E		;[Note] 47
				;[Skip delay] 1
	db $32		;[Note] 51
				;[Skip delay] 1
	db $35		;[Note] 54
				;[Skip delay] 1
	db $3A		;[Note] 59
	db $C1		;[Wait] 2
	db $3A		;[Note] 59
	db $C0		;[Wait] 1
	db $35		;[Note] 54
				;[Skip delay] 1
	db $32		;[Note] 51
				;[Skip delay] 1
	db $2E		;[Note] 47
				;[Skip delay] 1
	db $29		;[Note] 42
				;[Skip delay] 1
	db $BF		;[End-Of-Track]
.track_19:
	db $11		;[Note] 18
	db $C1		;[Wait] 2
	db $0F		;[Note] 16
				;[Skip delay] 2
	db $11		;[Note] 18
	db $C5		;[Wait] 6
	db $11		;[Note] 18
				;[Skip delay] 6
	db $0F		;[Note] 16
				;[Skip delay] 6
	db $0F		;[Note] 16
	db $C1		;[Wait] 2
	db $0F		;[Note] 16
				;[Skip delay] 2
	db $0D		;[Note] 14
				;[Skip delay] 2
	db $0F		;[Note] 16
	db $C5		;[Wait] 6
	db $0F		;[Note] 16
				;[Skip delay] 6
	db $16		;[Note] 23
				;[Skip delay] 6
	db $16		;[Note] 23
	db $C1		;[Wait] 2
	db $16		;[Note] 23
				;[Skip delay] 2
	db $14		;[Note] 21
				;[Skip delay] 2
	db $16		;[Note] 23
	db $C5		;[Wait] 6
	db $16		;[Note] 23
				;[Skip delay] 6
	db $BF		;[End-Of-Track]
.track_20:
	db $C1		;[Wait] 2
	db $2F		;[Note] 48
	db $C0		;[Wait] 1
	db $30		;[Note] 49
	db $C1		;[Wait] 2
	db $32		;[Note] 51
	db $C3		;[Wait] 4
	db $32		;[Note] 51
	db $C1		;[Wait] 2
	db $29		;[Note] 42
				;[Skip delay] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $2D		;[Note] 46
				;[Skip delay] 2
	db $2E		;[Note] 47
	db $C3		;[Wait] 4
	db $27		;[Note] 40
	db $C1		;[Wait] 2
	db $27		;[Note] 40
	db $C0		;[Wait] 1
	db $29		;[Note] 42
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $2B		;[Note] 44
	db $C0		;[Wait] 1
	db $2D		;[Note] 46
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $2E		;[Note] 47
				;[Skip delay] 2
	db $2E		;[Note] 47
	db $C3		;[Wait] 4
	db $2E		;[Note] 47
	db $C1		;[Wait] 2
	db $2D		;[Note] 46
				;[Skip delay] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $2E		;[Note] 47
	db $C3		;[Wait] 4
	db $29		;[Note] 42
	db $C1		;[Wait] 2
	db $29		;[Note] 42
				;[Skip delay] 2
	db $29		;[Note] 42
				;[Skip delay] 2
	db $27		;[Note] 40
				;[Skip delay] 2
	db $29		;[Note] 42
	db $C3		;[Wait] 4
	db $29		;[Note] 42
	db $C1		;[Wait] 2
	db $29		;[Note] 42
				;[Skip delay] 2
	db $27		;[Note] 40
				;[Skip delay] 2
	db $29		;[Note] 42
	db $C0		;[Wait] 1
	db $BF		;[End-Of-Track]
.track_21:
	db $C0		;[Wait] 1
	db $2F		;[Note] 48
				;[Skip delay] 1
	db $30		;[Note] 49
	db $C1		;[Wait] 2
	db $32		;[Note] 51
	db $C3		;[Wait] 4
	db $32		;[Note] 51
	db $C1		;[Wait] 2
	db $29		;[Note] 42
				;[Skip delay] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $2D		;[Note] 46
				;[Skip delay] 2
	db $2E		;[Note] 47
	db $C3		;[Wait] 4
	db $27		;[Note] 40
	db $C1		;[Wait] 2
	db $27		;[Note] 40
	db $C0		;[Wait] 1
	db $29		;[Note] 42
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $2B		;[Note] 44
	db $C0		;[Wait] 1
	db $2D		;[Note] 46
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $2E		;[Note] 47
				;[Skip delay] 2
	db $2E		;[Note] 47
	db $C3		;[Wait] 4
	db $2E		;[Note] 47
	db $C1		;[Wait] 2
	db $2D		;[Note] 46
				;[Skip delay] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $2E		;[Note] 47
	db $C3		;[Wait] 4
	db $29		;[Note] 42
	db $C1		;[Wait] 2
	db $29		;[Note] 42
				;[Skip delay] 2
	db $29		;[Note] 42
				;[Skip delay] 2
	db $27		;[Note] 40
				;[Skip delay] 2
	db $29		;[Note] 42
	db $C3		;[Wait] 4
	db $29		;[Note] 42
	db $C1		;[Wait] 2
	db $29		;[Note] 42
				;[Skip delay] 2
	db $27		;[Note] 40
				;[Skip delay] 2
	db $29		;[Note] 42
				;[Skip delay] 2
	db $BF		;[End-Of-Track]
.track_22:
	db $C7		;[Wait] 8
	db $32		;[Note] 51
	db $C1		;[Wait] 2
	db $32		;[Note] 51
				;[Skip delay] 2
	db $33		;[Note] 52
				;[Skip delay] 2
	db $35		;[Note] 54
				;[Skip delay] 2
	db $37		;[Note] 56
	db $CD		;[Wait] 14
	db $37		;[Note] 56
	db $C1		;[Wait] 2
	db $37		;[Note] 56
				;[Skip delay] 2
	db $37		;[Note] 56
				;[Skip delay] 2
	db $35		;[Note] 54
				;[Skip delay] 2
	db $33		;[Note] 52
				;[Skip delay] 2
	db $35		;[Note] 54
	db $C3		;[Wait] 4
	db $33		;[Note] 52
	db $C1		;[Wait] 2
	db $32		;[Note] 51
	db $CB		;[Wait] 12
	db $32		;[Note] 51
	db $C5		;[Wait] 6
	db $BF		;[End-Of-Track]
.track_23:
	db $C8		;[Wait] 9
	db $32		;[Note] 51
	db $C1		;[Wait] 2
	db $32		;[Note] 51
				;[Skip delay] 2
	db $33		;[Note] 52
				;[Skip delay] 2
	db $35		;[Note] 54
				;[Skip delay] 2
	db $37		;[Note] 56
	db $CD		;[Wait] 14
	db $37		;[Note] 56
	db $C1		;[Wait] 2
	db $37		;[Note] 56
				;[Skip delay] 2
	db $37		;[Note] 56
				;[Skip delay] 2
	db $35		;[Note] 54
				;[Skip delay] 2
	db $33		;[Note] 52
				;[Skip delay] 2
	db $35		;[Note] 54
	db $C3		;[Wait] 4
	db $33		;[Note] 52
	db $C1		;[Wait] 2
	db $32		;[Note] 51
	db $CB		;[Wait] 12
	db $32		;[Note] 51
	db $C4		;[Wait] 5
	db $BF		;[End-Of-Track]
.track_24:
	db $18		;[Note] 25
	db $80		;[Instrument] 17
	db $C5		;[Wait] 6
	db $18		;[Note] 25
	db $81		;[Instrument] 18
	db $C1		;[Wait] 2
	db $30		;[Note] 49
	db $83		;[Instrument] 20
				;[Skip delay] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $18		;[Note] 25
	db $80		;[Instrument] 17
	db $C5		;[Wait] 6
	db $18		;[Note] 25
	db $81		;[Instrument] 18
	db $C1		;[Wait] 2
	db $30		;[Note] 49
	db $83		;[Instrument] 20
				;[Skip delay] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $18		;[Note] 25
	db $80		;[Instrument] 17
	db $C5		;[Wait] 6
	db $18		;[Note] 25
	db $81		;[Instrument] 18
	db $C1		;[Wait] 2
	db $30		;[Note] 49
	db $83		;[Instrument] 20
				;[Skip delay] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $18		;[Note] 25
	db $80		;[Instrument] 17
	db $C5		;[Wait] 6
	db $18		;[Note] 25
	db $81		;[Instrument] 18
	db $C1		;[Wait] 2
	db $30		;[Note] 49
	db $83		;[Instrument] 20
				;[Skip delay] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $18		;[Note] 25
	db $80		;[Instrument] 17
	db $C5		;[Wait] 6
	db $18		;[Note] 25
	db $81		;[Instrument] 18
	db $C1		;[Wait] 2
	db $30		;[Note] 49
	db $83		;[Instrument] 20
				;[Skip delay] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $18		;[Note] 25
	db $80		;[Instrument] 17
	db $C3		;[Wait] 4
	db $BF		;[End-Of-Track]
.track_25:
	db $08		;[Note] 9
	db $C5		;[Wait] 6
	db $08		;[Note] 9
	db $C1		;[Wait] 2
	db $08		;[Note] 9
				;[Skip delay] 2
	db $07		;[Note] 8
				;[Skip delay] 2
	db $08		;[Note] 9
	db $C5		;[Wait] 6
	db $08		;[Note] 9
	db $C1		;[Wait] 2
	db $08		;[Note] 9
				;[Skip delay] 2
	db $08		;[Note] 9
				;[Skip delay] 2
	db $07		;[Note] 8
	db $C5		;[Wait] 6
	db $07		;[Note] 8
	db $C1		;[Wait] 2
	db $07		;[Note] 8
				;[Skip delay] 2
	db $05		;[Note] 6
				;[Skip delay] 2
	db $07		;[Note] 8
	db $C5		;[Wait] 6
	db $07		;[Note] 8
	db $C1		;[Wait] 2
	db $07		;[Note] 8
				;[Skip delay] 2
	db $07		;[Note] 8
				;[Skip delay] 2
	db $09		;[Note] 10
	db $C5		;[Wait] 6
	db $09		;[Note] 10
	db $C1		;[Wait] 2
	db $09		;[Note] 10
				;[Skip delay] 2
	db $07		;[Note] 8
				;[Skip delay] 2
	db $09		;[Note] 10
	db $C3		;[Wait] 4
	db $BF		;[End-Of-Track]
.track_26:
	db $C0		;[Wait] 1
	db $2C		;[Note] 45
				;[Skip delay] 1
	db $30		;[Note] 49
				;[Skip delay] 1
	db $33		;[Note] 52
				;[Skip delay] 1
	db $38		;[Note] 57
				;[Skip delay] 1
	db $3C		;[Note] 61
	db $C1		;[Wait] 2
	db $3C		;[Note] 61
	db $C0		;[Wait] 1
	db $38		;[Note] 57
	db $C4		;[Wait] 5
	db $2C		;[Note] 45
	db $C0		;[Wait] 1
	db $30		;[Note] 49
				;[Skip delay] 1
	db $33		;[Note] 52
				;[Skip delay] 1
	db $3C		;[Note] 61
	db $C1		;[Wait] 2
	db $3C		;[Note] 61
	db $C0		;[Wait] 1
	db $38		;[Note] 57
				;[Skip delay] 1
	db $33		;[Note] 52
				;[Skip delay] 1
	db $30		;[Note] 49
				;[Skip delay] 1
	db $2C		;[Note] 45
	db $C1		;[Wait] 2
	db $2B		;[Note] 44
	db $C0		;[Wait] 1
	db $33		;[Note] 52
				;[Skip delay] 1
	db $3A		;[Note] 59
				;[Skip delay] 1
	db $37		;[Note] 56
				;[Skip delay] 1
	db $3E		;[Note] 63
	db $C1		;[Wait] 2
	db $3E		;[Note] 63
	db $C0		;[Wait] 1
	db $3A		;[Note] 59
	db $C4		;[Wait] 5
	db $2B		;[Note] 44
	db $C0		;[Wait] 1
	db $2E		;[Note] 47
				;[Skip delay] 1
	db $32		;[Note] 51
				;[Skip delay] 1
	db $37		;[Note] 56
				;[Skip delay] 1
	db $3A		;[Note] 59
	db $C1		;[Wait] 2
	db $3A		;[Note] 59
	db $C0		;[Wait] 1
	db $37		;[Note] 56
				;[Skip delay] 1
	db $32		;[Note] 51
				;[Skip delay] 1
	db $2E		;[Note] 47
				;[Skip delay] 1
	db $2B		;[Note] 44
	db $C1		;[Wait] 2
	db $2D		;[Note] 46
	db $C0		;[Wait] 1
	db $31		;[Note] 50
				;[Skip delay] 1
	db $34		;[Note] 53
				;[Skip delay] 1
	db $39		;[Note] 58
				;[Skip delay] 1
	db $3D		;[Note] 62
	db $C1		;[Wait] 2
	db $3D		;[Note] 62
	db $C0		;[Wait] 1
	db $39		;[Note] 58
	db $C8		;[Wait] 9
	db $BF		;[End-Of-Track]
.track_27:
	db $14		;[Note] 21
	db $C5		;[Wait] 6
	db $14		;[Note] 21
	db $C1		;[Wait] 2
	db $14		;[Note] 21
				;[Skip delay] 2
	db $13		;[Note] 20
				;[Skip delay] 2
	db $14		;[Note] 21
	db $C5		;[Wait] 6
	db $14		;[Note] 21
	db $C1		;[Wait] 2
	db $14		;[Note] 21
				;[Skip delay] 2
	db $14		;[Note] 21
				;[Skip delay] 2
	db $13		;[Note] 20
	db $C5		;[Wait] 6
	db $13		;[Note] 20
	db $C1		;[Wait] 2
	db $13		;[Note] 20
				;[Skip delay] 2
	db $11		;[Note] 18
				;[Skip delay] 2
	db $13		;[Note] 20
	db $C5		;[Wait] 6
	db $13		;[Note] 20
	db $C1		;[Wait] 2
	db $13		;[Note] 20
				;[Skip delay] 2
	db $13		;[Note] 20
				;[Skip delay] 2
	db $15		;[Note] 22
	db $C5		;[Wait] 6
	db $15		;[Note] 22
	db $C1		;[Wait] 2
	db $15		;[Note] 22
				;[Skip delay] 2
	db $13		;[Note] 20
				;[Skip delay] 2
	db $15		;[Note] 22
	db $C3		;[Wait] 4
	db $BF		;[End-Of-Track]
.track_28:
	db $C0		;[Wait] 1
	db $27		;[Note] 40
	db $C2		;[Wait] 3
	db $27		;[Note] 40
	db $C0		;[Wait] 1
	db $26		;[Note] 39
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $27		;[Note] 40
	db $C3		;[Wait] 4
	db $27		;[Note] 40
	db $C0		;[Wait] 1
	db $29		;[Note] 42
				;[Skip delay] 1
	db $2B		;[Note] 44
	db $C5		;[Wait] 6
	db $29		;[Note] 42
	db $C2		;[Wait] 3
	db $27		;[Note] 40
				;[Skip delay] 3
	db $26		;[Note] 39
				;[Skip delay] 3
	db $26		;[Note] 39
	db $C0		;[Wait] 1
	db $24		;[Note] 37
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $26		;[Note] 39
	db $C2		;[Wait] 3
	db $26		;[Note] 39
	db $C1		;[Wait] 2
	db $27		;[Note] 40
	db $C0		;[Wait] 1
	db $29		;[Note] 42
	db $C5		;[Wait] 6
	db $27		;[Note] 40
	db $C2		;[Wait] 3
	db $26		;[Note] 39
				;[Skip delay] 3
	db $25		;[Note] 38
	db $C5		;[Wait] 6
	db $25		;[Note] 38
	db $C3		;[Wait] 4
	db $26		;[Note] 39
	db $C1		;[Wait] 2
	db $28		;[Note] 41
	db $C2		;[Wait] 3
	db $BF		;[End-Of-Track]
.track_29:
	db $27		;[Note] 40
	db $C2		;[Wait] 3
	db $27		;[Note] 40
	db $C0		;[Wait] 1
	db $26		;[Note] 39
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $27		;[Note] 40
	db $C3		;[Wait] 4
	db $27		;[Note] 40
	db $C0		;[Wait] 1
	db $29		;[Note] 42
				;[Skip delay] 1
	db $2B		;[Note] 44
	db $C5		;[Wait] 6
	db $29		;[Note] 42
	db $C2		;[Wait] 3
	db $27		;[Note] 40
				;[Skip delay] 3
	db $26		;[Note] 39
				;[Skip delay] 3
	db $26		;[Note] 39
	db $C0		;[Wait] 1
	db $24		;[Note] 37
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $26		;[Note] 39
	db $C2		;[Wait] 3
	db $26		;[Note] 39
	db $C1		;[Wait] 2
	db $27		;[Note] 40
	db $C0		;[Wait] 1
	db $29		;[Note] 42
	db $C5		;[Wait] 6
	db $27		;[Note] 40
	db $C2		;[Wait] 3
	db $26		;[Note] 39
				;[Skip delay] 3
	db $25		;[Note] 38
	db $C5		;[Wait] 6
	db $25		;[Note] 38
	db $C3		;[Wait] 4
	db $26		;[Note] 39
	db $C1		;[Wait] 2
	db $28		;[Note] 41
	db $C3		;[Wait] 4
	db $BF		;[End-Of-Track]
.track_30:
	db $30		;[Note] 49
	db $C2		;[Wait] 3
	db $30		;[Note] 49
	db $C0		;[Wait] 1
	db $32		;[Note] 51
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $33		;[Note] 52
	db $CB		;[Wait] 12
	db $32		;[Note] 51
	db $C2		;[Wait] 3
	db $30		;[Note] 49
				;[Skip delay] 3
	db $2E		;[Note] 47
				;[Skip delay] 3
	db $2E		;[Note] 47
	db $C0		;[Wait] 1
	db $30		;[Note] 49
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $32		;[Note] 51
	db $D1		;[Wait] 18
	db $2D		;[Note] 46
	db $C2		;[Wait] 3
	db $2D		;[Note] 46
	db $C0		;[Wait] 1
	db $2F		;[Note] 48
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $31		;[Note] 50
	db $C9		;[Wait] 10
	db $BF		;[End-Of-Track]
.track_31:
	db $C0		;[Wait] 1
	db $30		;[Note] 49
	db $C2		;[Wait] 3
	db $30		;[Note] 49
	db $C0		;[Wait] 1
	db $32		;[Note] 51
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $33		;[Note] 52
	db $CB		;[Wait] 12
	db $32		;[Note] 51
	db $C2		;[Wait] 3
	db $30		;[Note] 49
				;[Skip delay] 3
	db $2E		;[Note] 47
				;[Skip delay] 3
	db $2E		;[Note] 47
	db $C0		;[Wait] 1
	db $30		;[Note] 49
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $32		;[Note] 51
	db $D1		;[Wait] 18
	db $2D		;[Note] 46
	db $C2		;[Wait] 3
	db $2D		;[Note] 46
	db $C0		;[Wait] 1
	db $2F		;[Note] 48
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $31		;[Note] 50
	db $C8		;[Wait] 9
	db $BF		;[End-Of-Track]
.track_32:
	db $C1		;[Wait] 2
	db $18		;[Note] 25
	db $81		;[Instrument] 18
	db $C5		;[Wait] 6
	db $18		;[Note] 25
	db $80		;[Instrument] 17
				;[Skip delay] 6
	db $0C		;[Note] 13
	db $81		;[Instrument] 18
	db $C2		;[Wait] 3
	db $0C		;[Note] 13
	db $C0		;[Wait] 1
	db $0C		;[Note] 13
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $0C		;[Note] 13
	db $80		;[Instrument] 17
	db $C2		;[Wait] 3
	db $0C		;[Note] 13
	db $81		;[Instrument] 18
	db $C0		;[Wait] 1
	db $0C		;[Note] 13
	db $80		;[Instrument] 17
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $0C		;[Note] 13
	db $C2		;[Wait] 3
	db $0C		;[Note] 13
				;[Skip delay] 3
	db $0C		;[Note] 13
	db $C5		;[Wait] 6
	db $0C		;[Note] 13
	db $81		;[Instrument] 18
	db $C3		;[Wait] 4
	db $0C		;[Note] 13
	db $80		;[Instrument] 17
	db $C7		;[Wait] 8
	db $0C		;[Note] 13
	db $81		;[Instrument] 18
	db $C5		;[Wait] 6
	db $0C		;[Note] 13
	db $80		;[Instrument] 17
	db $C4		;[Wait] 5
	db $81		;[Instrument] 18
	db $C0		;[Wait] 1
	db $0C		;[Note] 13
	db $C1		;[Wait] 2
	db $BF		;[End-Of-Track]
.track_33:
	db $C1		;[Wait] 2
	db $09		;[Note] 10
				;[Skip delay] 2
	db $09		;[Note] 10
				;[Skip delay] 2
	db $09		;[Note] 10
				;[Skip delay] 2
	db $02		;[Note] 3
	db $C5		;[Wait] 6
	db $02		;[Note] 3
				;[Skip delay] 6
	db $02		;[Note] 3
				;[Skip delay] 6
	db $04		;[Note] 5
	db $C2		;[Wait] 3
	db $06		;[Note] 7
				;[Skip delay] 3
	db $07		;[Note] 8
	db $C5		;[Wait] 6
	db $07		;[Note] 8
	db $C1		;[Wait] 2
	db $07		;[Note] 8
				;[Skip delay] 2
	db $05		;[Note] 6
				;[Skip delay] 2
	db $07		;[Note] 8
	db $C5		;[Wait] 6
	db $07		;[Note] 8
				;[Skip delay] 6
	db $05		;[Note] 6
				;[Skip delay] 6
	db $05		;[Note] 6
	db $C1		;[Wait] 2
	db $BF		;[End-Of-Track]
.track_34:
	db $60		;[Note] 97
	db $DA		;[Wait] 27
	db $32		;[Note] 51
	db $C0		;[Wait] 1
	db $33		;[Note] 52
	db $C1		;[Wait] 2
	db $35		;[Note] 54
	db $C0		;[Wait] 1
	db $36		;[Note] 55
	db $C1		;[Wait] 2
	db $2B		;[Note] 44
	db $C0		;[Wait] 1
	db $2F		;[Note] 48
				;[Skip delay] 1
	db $32		;[Note] 51
				;[Skip delay] 1
	db $37		;[Note] 56
				;[Skip delay] 1
	db $3B		;[Note] 60
	db $C1		;[Wait] 2
	db $3B		;[Note] 60
	db $C0		;[Wait] 1
	db $37		;[Note] 56
	db $C4		;[Wait] 5
	db $2B		;[Note] 44
	db $C0		;[Wait] 1
	db $2F		;[Note] 48
				;[Skip delay] 1
	db $32		;[Note] 51
				;[Skip delay] 1
	db $37		;[Note] 56
				;[Skip delay] 1
	db $3B		;[Note] 60
	db $C1		;[Wait] 2
	db $3B		;[Note] 60
	db $C0		;[Wait] 1
	db $37		;[Note] 56
				;[Skip delay] 1
	db $32		;[Note] 51
				;[Skip delay] 1
	db $2F		;[Note] 48
				;[Skip delay] 1
	db $2B		;[Note] 44
	db $C1		;[Wait] 2
	db $29		;[Note] 42
	db $C0		;[Wait] 1
	db $2D		;[Note] 46
				;[Skip delay] 1
	db $32		;[Note] 51
				;[Skip delay] 1
	db $35		;[Note] 54
				;[Skip delay] 1
	db $39		;[Note] 58
	db $C1		;[Wait] 2
	db $39		;[Note] 58
	db $C0		;[Wait] 1
	db $BF		;[End-Of-Track]
.track_35:
	db $C1		;[Wait] 2
	db $15		;[Note] 22
				;[Skip delay] 2
	db $15		;[Note] 22
				;[Skip delay] 2
	db $15		;[Note] 22
				;[Skip delay] 2
	db $0E		;[Note] 15
	db $C5		;[Wait] 6
	db $0E		;[Note] 15
				;[Skip delay] 6
	db $0E		;[Note] 15
				;[Skip delay] 6
	db $10		;[Note] 17
	db $C2		;[Wait] 3
	db $12		;[Note] 19
				;[Skip delay] 3
	db $13		;[Note] 20
	db $C5		;[Wait] 6
	db $13		;[Note] 20
	db $C1		;[Wait] 2
	db $13		;[Note] 20
				;[Skip delay] 2
	db $11		;[Note] 18
				;[Skip delay] 2
	db $13		;[Note] 20
	db $C5		;[Wait] 6
	db $13		;[Note] 20
				;[Skip delay] 6
	db $11		;[Note] 18
				;[Skip delay] 6
	db $11		;[Note] 18
	db $C1		;[Wait] 2
	db $BF		;[End-Of-Track]
.track_36:
	db $C0		;[Wait] 1
	db $28		;[Note] 41
				;[Skip delay] 1
	db $2A		;[Note] 43
				;[Skip delay] 1
	db $2B		;[Note] 44
	db $C2		;[Wait] 3
	db $2D		;[Note] 46
				;[Skip delay] 3
	db $2A		;[Note] 43
				;[Skip delay] 3
	db $1E		;[Note] 31
	db $C0		;[Wait] 1
	db $1E		;[Note] 31
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $1E		;[Note] 31
	db $C2		;[Wait] 3
	db $1E		;[Note] 31
	db $C0		;[Wait] 1
	db $1E		;[Note] 31
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $1E		;[Note] 31
	db $C2		;[Wait] 3
	db $1E		;[Note] 31
	db $C0		;[Wait] 1
	db $1E		;[Note] 31
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $1E		;[Note] 31
	db $C2		;[Wait] 3
	db $1E		;[Note] 31
				;[Skip delay] 3
	db $23		;[Note] 36
	db $C5		;[Wait] 6
	db $23		;[Note] 36
	db $C1		;[Wait] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $23		;[Note] 36
	db $C3		;[Wait] 4
	db $23		;[Note] 36
	db $C1		;[Wait] 2
	db $23		;[Note] 36
	db $C0		;[Wait] 1
	db $24		;[Note] 37
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $26		;[Note] 39
	db $C0		;[Wait] 1
	db $27		;[Note] 40
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $29		;[Note] 42
	db $C3		;[Wait] 4
	db $2B		;[Note] 44
	db $C1		;[Wait] 2
	db $2B		;[Note] 44
	db $C0		;[Wait] 1
	db $BF		;[End-Of-Track]
.track_37:
	db $28		;[Note] 41
	db $C0		;[Wait] 1
	db $2A		;[Note] 43
				;[Skip delay] 1
	db $2B		;[Note] 44
	db $C2		;[Wait] 3
	db $2D		;[Note] 46
				;[Skip delay] 3
	db $2A		;[Note] 43
				;[Skip delay] 3
	db $1E		;[Note] 31
	db $C0		;[Wait] 1
	db $1E		;[Note] 31
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $1E		;[Note] 31
	db $C2		;[Wait] 3
	db $1E		;[Note] 31
	db $C0		;[Wait] 1
	db $1E		;[Note] 31
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $1E		;[Note] 31
	db $C2		;[Wait] 3
	db $1E		;[Note] 31
	db $C0		;[Wait] 1
	db $1E		;[Note] 31
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $1E		;[Note] 31
	db $C2		;[Wait] 3
	db $1E		;[Note] 31
				;[Skip delay] 3
	db $23		;[Note] 36
	db $C5		;[Wait] 6
	db $23		;[Note] 36
	db $C1		;[Wait] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $23		;[Note] 36
	db $C3		;[Wait] 4
	db $23		;[Note] 36
	db $C1		;[Wait] 2
	db $23		;[Note] 36
	db $C0		;[Wait] 1
	db $24		;[Note] 37
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $26		;[Note] 39
	db $C0		;[Wait] 1
	db $27		;[Note] 40
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $29		;[Note] 42
	db $C3		;[Wait] 4
	db $2B		;[Note] 44
	db $C1		;[Wait] 2
	db $2B		;[Note] 44
	db $C0		;[Wait] 1
	db $2D		;[Note] 46
	db $A1, $02	; note delay
				;[Skip delay] 1
	db $BF		;[End-Of-Track]
.track_38:
	db $C1		;[Wait] 2
	db $34		;[Note] 53
	db $C5		;[Wait] 6
	db $32		;[Note] 51
	db $C2		;[Wait] 3
	db $26		;[Note] 39
	db $C0		;[Wait] 1
	db $26		;[Note] 39
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $26		;[Note] 39
	db $C2		;[Wait] 3
	db $26		;[Note] 39
	db $C0		;[Wait] 1
	db $26		;[Note] 39
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $26		;[Note] 39
	db $C2		;[Wait] 3
	db $26		;[Note] 39
	db $C0		;[Wait] 1
	db $26		;[Note] 39
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $26		;[Note] 39
	db $C2		;[Wait] 3
	db $26		;[Note] 39
				;[Skip delay] 3
	db $2B		;[Note] 44
	db $C5		;[Wait] 6
	db $26		;[Note] 39
	db $C9		;[Wait] 10
	db $2B		;[Note] 44
	db $C1		;[Wait] 2
	db $2B		;[Note] 44
	db $C0		;[Wait] 1
	db $2D		;[Note] 46
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $2F		;[Note] 48
	db $C0		;[Wait] 1
	db $30		;[Note] 49
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $32		;[Note] 51
	db $C7		;[Wait] 8
	db $BF		;[End-Of-Track]
.track_39:
	db $C2		;[Wait] 3
	db $34		;[Note] 53
	db $C5		;[Wait] 6
	db $32		;[Note] 51
	db $C2		;[Wait] 3
	db $26		;[Note] 39
	db $C0		;[Wait] 1
	db $26		;[Note] 39
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $26		;[Note] 39
	db $C2		;[Wait] 3
	db $26		;[Note] 39
	db $C0		;[Wait] 1
	db $26		;[Note] 39
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $26		;[Note] 39
	db $C2		;[Wait] 3
	db $26		;[Note] 39
	db $C0		;[Wait] 1
	db $26		;[Note] 39
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $26		;[Note] 39
	db $C2		;[Wait] 3
	db $26		;[Note] 39
				;[Skip delay] 3
	db $2B		;[Note] 44
	db $C5		;[Wait] 6
	db $26		;[Note] 39
	db $C9		;[Wait] 10
	db $2B		;[Note] 44
	db $C1		;[Wait] 2
	db $2B		;[Note] 44
	db $C0		;[Wait] 1
	db $2D		;[Note] 46
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $2F		;[Note] 48
	db $C0		;[Wait] 1
	db $30		;[Note] 49
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $32		;[Note] 51
	db $C6		;[Wait] 7
	db $BF		;[End-Of-Track]
.track_40:
	db $C1		;[Wait] 2
	db $0C		;[Note] 13
	db $80		;[Instrument] 17
	db $C7		;[Wait] 8
	db $0C		;[Note] 13
	db $81		;[Instrument] 18
	db $C5		;[Wait] 6
	db $0C		;[Note] 13
	db $80		;[Instrument] 17
				;[Skip delay] 6
	db $0C		;[Note] 13
	db $81		;[Instrument] 18
	db $C3		;[Wait] 4
	db $0C		;[Note] 13
	db $80		;[Instrument] 17
	db $C1		;[Wait] 2
	db $0C		;[Note] 13
	db $C5		;[Wait] 6
	db $0C		;[Note] 13
	db $81		;[Instrument] 18
				;[Skip delay] 6
	db $0C		;[Note] 13
	db $80		;[Instrument] 17
	db $C3		;[Wait] 4
	db $0C		;[Note] 13
	db $C1		;[Wait] 2
	db $0C		;[Note] 13
	db $81		;[Instrument] 18
				;[Skip delay] 2
	db $0C		;[Note] 13
				;[Skip delay] 2
	db $0C		;[Note] 13
	db $80		;[Instrument] 17
				;[Skip delay] 2
	db $0C		;[Note] 13
	db $C5		;[Wait] 6
	db $0C		;[Note] 13
	db $81		;[Instrument] 18
				;[Skip delay] 6
	db $BF		;[End-Of-Track]
.track_41:
	db $05		;[Note] 6
	db $C1		;[Wait] 2
	db $03		;[Note] 4
				;[Skip delay] 2
	db $05		;[Note] 6
	db $C5		;[Wait] 6
	db $05		;[Note] 6
				;[Skip delay] 6
	db $03		;[Note] 4
				;[Skip delay] 6
	db $03		;[Note] 4
	db $C1		;[Wait] 2
	db $03		;[Note] 4
				;[Skip delay] 2
	db $01		;[Note] 2
				;[Skip delay] 2
	db $03		;[Note] 4
	db $C5		;[Wait] 6
	db $03		;[Note] 4
				;[Skip delay] 6
	db $02		;[Note] 3
				;[Skip delay] 6
	db $02		;[Note] 3
	db $C1		;[Wait] 2
	db $02		;[Note] 3
				;[Skip delay] 2
	db $00		;[Note] 1
				;[Skip delay] 2
	db $02		;[Note] 3
	db $C5		;[Wait] 6
	db $02		;[Note] 3
				;[Skip delay] 6
	db $BF		;[End-Of-Track]
.track_42:
	db $35		;[Note] 54
	db $C3		;[Wait] 4
	db $39		;[Note] 58
	db $C0		;[Wait] 1
	db $29		;[Note] 42
				;[Skip delay] 1
	db $2D		;[Note] 46
				;[Skip delay] 1
	db $32		;[Note] 51
				;[Skip delay] 1
	db $35		;[Note] 54
				;[Skip delay] 1
	db $39		;[Note] 58
	db $C1		;[Wait] 2
	db $39		;[Note] 58
	db $C0		;[Wait] 1
	db $35		;[Note] 54
				;[Skip delay] 1
	db $32		;[Note] 51
				;[Skip delay] 1
	db $2D		;[Note] 46
				;[Skip delay] 1
	db $29		;[Note] 42
	db $C1		;[Wait] 2
	db $2B		;[Note] 44
	db $C0		;[Wait] 1
	db $2E		;[Note] 47
				;[Skip delay] 1
	db $33		;[Note] 52
				;[Skip delay] 1
	db $37		;[Note] 56
				;[Skip delay] 1
	db $3A		;[Note] 59
	db $C1		;[Wait] 2
	db $3A		;[Note] 59
	db $C0		;[Wait] 1
	db $37		;[Note] 56
	db $C4		;[Wait] 5
	db $2B		;[Note] 44
	db $C0		;[Wait] 1
	db $2E		;[Note] 47
				;[Skip delay] 1
	db $33		;[Note] 52
				;[Skip delay] 1
	db $37		;[Note] 56
				;[Skip delay] 1
	db $3A		;[Note] 59
	db $C1		;[Wait] 2
	db $3A		;[Note] 59
	db $C0		;[Wait] 1
	db $37		;[Note] 56
				;[Skip delay] 1
	db $33		;[Note] 52
				;[Skip delay] 1
	db $2E		;[Note] 47
				;[Skip delay] 1
	db $2B		;[Note] 44
	db $C1		;[Wait] 2
	db $2B		;[Note] 44
	db $C0		;[Wait] 1
	db $2E		;[Note] 47
	db $D5		;[Wait] 22
	db $BF		;[End-Of-Track]
.track_43:
	db $11		;[Note] 18
	db $C1		;[Wait] 2
	db $0F		;[Note] 16
				;[Skip delay] 2
	db $11		;[Note] 18
	db $C5		;[Wait] 6
	db $11		;[Note] 18
				;[Skip delay] 6
	db $0F		;[Note] 16
				;[Skip delay] 6
	db $0F		;[Note] 16
	db $C1		;[Wait] 2
	db $0F		;[Note] 16
				;[Skip delay] 2
	db $0D		;[Note] 14
				;[Skip delay] 2
	db $0F		;[Note] 16
	db $C5		;[Wait] 6
	db $0F		;[Note] 16
				;[Skip delay] 6
	db $0E		;[Note] 15
				;[Skip delay] 6
	db $0E		;[Note] 15
	db $C1		;[Wait] 2
	db $0E		;[Note] 15
				;[Skip delay] 2
	db $0C		;[Note] 13
				;[Skip delay] 2
	db $0E		;[Note] 15
	db $C5		;[Wait] 6
	db $0E		;[Note] 15
				;[Skip delay] 6
	db $BF		;[End-Of-Track]
.track_44:
	db $C1		;[Wait] 2
	db $2F		;[Note] 48
	db $C0		;[Wait] 1
	db $30		;[Note] 49
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $32		;[Note] 51
	db $C3		;[Wait] 4
	db $32		;[Note] 51
	db $C1		;[Wait] 2
	db $29		;[Note] 42
				;[Skip delay] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $2D		;[Note] 46
				;[Skip delay] 2
	db $2E		;[Note] 47
	db $C3		;[Wait] 4
	db $27		;[Note] 40
	db $C1		;[Wait] 2
	db $27		;[Note] 40
	db $C0		;[Wait] 1
	db $29		;[Note] 42
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $2B		;[Note] 44
	db $C0		;[Wait] 1
	db $2D		;[Note] 46
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $2E		;[Note] 47
	db $C5		;[Wait] 6
	db $31		;[Note] 50
				;[Skip delay] 6
	db $30		;[Note] 49
				;[Skip delay] 6
	db $2D		;[Note] 46
	db $CB		;[Wait] 12
	db $2A		;[Note] 43
	db $C4		;[Wait] 5
	db $BF		;[End-Of-Track]
.track_45:
	db $C0		;[Wait] 1
	db $2F		;[Note] 48
				;[Skip delay] 1
	db $30		;[Note] 49
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $32		;[Note] 51
	db $C3		;[Wait] 4
	db $32		;[Note] 51
	db $C1		;[Wait] 2
	db $29		;[Note] 42
				;[Skip delay] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $2D		;[Note] 46
				;[Skip delay] 2
	db $2E		;[Note] 47
	db $C3		;[Wait] 4
	db $27		;[Note] 40
	db $C1		;[Wait] 2
	db $27		;[Note] 40
	db $C0		;[Wait] 1
	db $29		;[Note] 42
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $2B		;[Note] 44
	db $C0		;[Wait] 1
	db $2D		;[Note] 46
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $2E		;[Note] 47
	db $C5		;[Wait] 6
	db $31		;[Note] 50
				;[Skip delay] 6
	db $30		;[Note] 49
				;[Skip delay] 6
	db $2D		;[Note] 46
	db $CB		;[Wait] 12
	db $2A		;[Note] 43
	db $C5		;[Wait] 6
	db $BF		;[End-Of-Track]
.track_46:
	db $C7		;[Wait] 8
	db $32		;[Note] 51
	db $C1		;[Wait] 2
	db $32		;[Note] 51
				;[Skip delay] 2
	db $33		;[Note] 52
				;[Skip delay] 2
	db $35		;[Note] 54
				;[Skip delay] 2
	db $37		;[Note] 56
	db $D1		;[Wait] 18
	db $37		;[Note] 56
	db $C5		;[Wait] 6
	db $37		;[Note] 56
				;[Skip delay] 6
	db $36		;[Note] 55
	db $CB		;[Wait] 12
	db $32		;[Note] 51
	db $C5		;[Wait] 6
	db $BF		;[End-Of-Track]
.track_47:
	db $C8		;[Wait] 9
	db $32		;[Note] 51
	db $C1		;[Wait] 2
	db $32		;[Note] 51
				;[Skip delay] 2
	db $33		;[Note] 52
				;[Skip delay] 2
	db $35		;[Note] 54
				;[Skip delay] 2
	db $37		;[Note] 56
	db $D1		;[Wait] 18
	db $37		;[Note] 56
	db $C5		;[Wait] 6
	db $37		;[Note] 56
				;[Skip delay] 6
	db $36		;[Note] 55
	db $CB		;[Wait] 12
	db $32		;[Note] 51
	db $C4		;[Wait] 5
	db $BF		;[End-Of-Track]
.track_48:
	db $0C		;[Note] 13
	db $80		;[Instrument] 17
	db $C3		;[Wait] 4
	db $18		;[Note] 25
	db $83		;[Instrument] 20
	db $C1		;[Wait] 2
	db $18		;[Note] 25
	db $C3		;[Wait] 4
	db $18		;[Note] 25
	db $C1		;[Wait] 2
	db $18		;[Note] 25
	db $C3		;[Wait] 4
	db $0C		;[Note] 13
	db $80		;[Instrument] 17
	db $C1		;[Wait] 2
	db $0C		;[Note] 13
	db $81		;[Instrument] 18
				;[Skip delay] 2
	db $0C		;[Note] 13
				;[Skip delay] 2
	db $0C		;[Note] 13
	db $80		;[Instrument] 17
				;[Skip delay] 2
	db $0C		;[Note] 13
	db $C5		;[Wait] 6
	db $0C		;[Note] 13
	db $81		;[Instrument] 18
				;[Skip delay] 6
	db $0C		;[Note] 13
	db $80		;[Instrument] 17
				;[Skip delay] 6
	db $0C		;[Note] 13
	db $81		;[Instrument] 18
				;[Skip delay] 6
	db $0C		;[Note] 13
	db $80		;[Instrument] 17
	db $C3		;[Wait] 4
	db $18		;[Note] 25
	db $83		;[Instrument] 20
	db $C1		;[Wait] 2
	db $18		;[Note] 25
	db $C3		;[Wait] 4
	db $18		;[Note] 25
	db $C1		;[Wait] 2
	db $18		;[Note] 25
	db $C3		;[Wait] 4
	db $BF		;[End-Of-Track]
.track_49:
	db $01		;[Note] 2
	db $C1		;[Wait] 2
	db $07		;[Note] 8
				;[Skip delay] 2
	db $0A		;[Note] 11
				;[Skip delay] 2
	db $0D		;[Note] 14
				;[Skip delay] 2
	db $13		;[Note] 20
				;[Skip delay] 2
	db $16		;[Note] 23
				;[Skip delay] 2
	db $19		;[Note] 26
	db $CB		;[Wait] 12
	db $1A		;[Note] 27
	db $C5		;[Wait] 6
	db $02		;[Note] 3
	db $C1		;[Wait] 2
	db $02		;[Note] 3
				;[Skip delay] 2
	db $02		;[Note] 3
				;[Skip delay] 2
	db $02		;[Note] 3
	db $CB		;[Wait] 12
	db $01		;[Note] 2
	db $C1		;[Wait] 2
	db $07		;[Note] 8
				;[Skip delay] 2
	db $0A		;[Note] 11
				;[Skip delay] 2
	db $0D		;[Note] 14
				;[Skip delay] 2
	db $13		;[Note] 20
				;[Skip delay] 2
	db $16		;[Note] 23
				;[Skip delay] 2
	db $19		;[Note] 26
	db $C3		;[Wait] 4
	db $BF		;[End-Of-Track]
.track_50:
	db $60		;[Note] 97
	db $FF		;[Wait] 64
	db $BF		;[End-Of-Track]
.track_51:
	db $0D		;[Note] 14
	db $C1		;[Wait] 2
	db $13		;[Note] 20
				;[Skip delay] 2
	db $16		;[Note] 23
				;[Skip delay] 2
	db $19		;[Note] 26
				;[Skip delay] 2
	db $1F		;[Note] 32
				;[Skip delay] 2
	db $22		;[Note] 35
				;[Skip delay] 2
	db $25		;[Note] 38
	db $CB		;[Wait] 12
	db $26		;[Note] 39
	db $C5		;[Wait] 6
	db $0E		;[Note] 15
	db $C1		;[Wait] 2
	db $0E		;[Note] 15
				;[Skip delay] 2
	db $0E		;[Note] 15
				;[Skip delay] 2
	db $0E		;[Note] 15
	db $CB		;[Wait] 12
	db $0D		;[Note] 14
	db $C1		;[Wait] 2
	db $13		;[Note] 20
				;[Skip delay] 2
	db $16		;[Note] 23
				;[Skip delay] 2
	db $19		;[Note] 26
				;[Skip delay] 2
	db $1F		;[Note] 32
				;[Skip delay] 2
	db $22		;[Note] 35
				;[Skip delay] 2
	db $25		;[Note] 38
	db $C3		;[Wait] 4
	db $BF		;[End-Of-Track]
.track_52:
	db $C0		;[Wait] 1
	db $2C		;[Note] 45
	db $D1		;[Wait] 18
	db $2E		;[Note] 47
	db $C5		;[Wait] 6
	db $2D		;[Note] 46
				;[Skip delay] 6
	db $2A		;[Note] 43
	db $CB		;[Wait] 12
	db $2A		;[Note] 43
	db $C5		;[Wait] 6
	db $2C		;[Note] 45
	db $CE		;[Wait] 15
	db $BF		;[End-Of-Track]
.track_53:
	db $2C		;[Note] 45
	db $D1		;[Wait] 18
	db $2E		;[Note] 47
	db $C5		;[Wait] 6
	db $2D		;[Note] 46
				;[Skip delay] 6
	db $2A		;[Note] 43
	db $CB		;[Wait] 12
	db $2A		;[Note] 43
	db $C5		;[Wait] 6
	db $2C		;[Note] 45
	db $CF		;[Wait] 16
	db $BF		;[End-Of-Track]
.track_54:
	db $33		;[Note] 52
	db $D1		;[Wait] 18
	db $37		;[Note] 56
	db $C5		;[Wait] 6
	db $36		;[Note] 55
				;[Skip delay] 6
	db $32		;[Note] 51
	db $CB		;[Wait] 12
	db $32		;[Note] 51
	db $C5		;[Wait] 6
	db $33		;[Note] 52
	db $CF		;[Wait] 16
	db $BF		;[End-Of-Track]
.track_55:
	db $C0		;[Wait] 1
	db $33		;[Note] 52
	db $D1		;[Wait] 18
	db $37		;[Note] 56
	db $C5		;[Wait] 6
	db $36		;[Note] 55
				;[Skip delay] 6
	db $32		;[Note] 51
	db $CB		;[Wait] 12
	db $32		;[Note] 51
	db $C5		;[Wait] 6
	db $33		;[Note] 52
	db $CE		;[Wait] 15
	db $BF		;[End-Of-Track]
.track_56:
	db $0C		;[Note] 13
	db $80		;[Instrument] 17
	db $C1		;[Wait] 2
	db $0C		;[Note] 13
	db $81		;[Instrument] 18
				;[Skip delay] 2
	db $0C		;[Note] 13
				;[Skip delay] 2
	db $0C		;[Note] 13
	db $80		;[Instrument] 17
				;[Skip delay] 2
	db $0C		;[Note] 13
	db $C5		;[Wait] 6
	db $0C		;[Note] 13
	db $81		;[Instrument] 18
				;[Skip delay] 6
	db $0C		;[Note] 13
	db $80		;[Instrument] 17
				;[Skip delay] 6
	db $0C		;[Note] 13
	db $81		;[Instrument] 18
	db $C3		;[Wait] 4
	db $0C		;[Note] 13
	db $80		;[Instrument] 17
	db $C1		;[Wait] 2
	db $0C		;[Note] 13
	db $C3		;[Wait] 4
	db $18		;[Note] 25
	db $83		;[Instrument] 20
	db $C1		;[Wait] 2
	db $0C		;[Note] 13
	db $81		;[Instrument] 18
	db $C3		;[Wait] 4
	db $18		;[Note] 25
	db $83		;[Instrument] 20
	db $C1		;[Wait] 2
	db $0C		;[Note] 13
	db $80		;[Instrument] 17
	db $C3		;[Wait] 4
	db $18		;[Note] 25
	db $83		;[Instrument] 20
	db $C1		;[Wait] 2
	db $0C		;[Note] 13
	db $81		;[Instrument] 18
	db $C3		;[Wait] 4
	db $0C		;[Note] 13
	db $80		;[Instrument] 17
	db $C1		;[Wait] 2
	db $0C		;[Note] 13
	db $C3		;[Wait] 4
	db $18		;[Note] 25
	db $83		;[Instrument] 20
	db $C1		;[Wait] 2
	db $0C		;[Note] 13
	db $81		;[Instrument] 18
				;[Skip delay] 2
	db $BF		;[End-Of-Track]
.track_57:
	db $C7		;[Wait] 8
	db $1A		;[Note] 27
	db $C5		;[Wait] 6
	db $02		;[Note] 3
	db $C1		;[Wait] 2
	db $02		;[Note] 3
				;[Skip delay] 2
	db $02		;[Note] 3
				;[Skip delay] 2
	db $02		;[Note] 3
	db $CB		;[Wait] 12
	db $08		;[Note] 9
	db $C5		;[Wait] 6
	db $08		;[Note] 9
	db $C1		;[Wait] 2
	db $08		;[Note] 9
				;[Skip delay] 2
	db $07		;[Note] 8
				;[Skip delay] 2
	db $08		;[Note] 9
	db $C5		;[Wait] 6
	db $08		;[Note] 9
	db $C1		;[Wait] 2
	db $08		;[Note] 9
				;[Skip delay] 2
	db $08		;[Note] 9
				;[Skip delay] 2
	db $07		;[Note] 8
	db $C5		;[Wait] 6
	db $07		;[Note] 8
	db $C1		;[Wait] 2
	db $BF		;[End-Of-Track]
.track_58:
	db $C7		;[Wait] 8
	db $26		;[Note] 39
	db $C5		;[Wait] 6
	db $0E		;[Note] 15
	db $C1		;[Wait] 2
	db $0E		;[Note] 15
				;[Skip delay] 2
	db $0E		;[Note] 15
				;[Skip delay] 2
	db $0E		;[Note] 15
	db $CB		;[Wait] 12
	db $14		;[Note] 21
	db $C5		;[Wait] 6
	db $14		;[Note] 21
	db $C1		;[Wait] 2
	db $14		;[Note] 21
				;[Skip delay] 2
	db $13		;[Note] 20
				;[Skip delay] 2
	db $14		;[Note] 21
	db $C5		;[Wait] 6
	db $14		;[Note] 21
	db $C1		;[Wait] 2
	db $14		;[Note] 21
				;[Skip delay] 2
	db $14		;[Note] 21
				;[Skip delay] 2
	db $13		;[Note] 20
	db $C5		;[Wait] 6
	db $13		;[Note] 20
	db $C1		;[Wait] 2
	db $BF		;[End-Of-Track]
.track_59:
	db $C2		;[Wait] 3
	db $2E		;[Note] 47
	db $C5		;[Wait] 6
	db $2D		;[Note] 46
				;[Skip delay] 6
	db $2A		;[Note] 43
	db $CB		;[Wait] 12
	db $2A		;[Note] 43
	db $C5		;[Wait] 6
	db $27		;[Note] 40
	db $D1		;[Wait] 18
	db $2C		;[Note] 45
	db $C5		;[Wait] 6
	db $2B		;[Note] 44
				;[Skip delay] 6
	db $26		;[Note] 39
	db $C0		;[Wait] 1
	db $BF		;[End-Of-Track]
.track_60:
	db $C1		;[Wait] 2
	db $2E		;[Note] 47
	db $C5		;[Wait] 6
	db $2D		;[Note] 46
				;[Skip delay] 6
	db $2A		;[Note] 43
	db $CB		;[Wait] 12
	db $2A		;[Note] 43
	db $C5		;[Wait] 6
	db $27		;[Note] 40
	db $D1		;[Wait] 18
	db $2C		;[Note] 45
	db $C5		;[Wait] 6
	db $2B		;[Note] 44
				;[Skip delay] 6
	db $26		;[Note] 39
	db $C1		;[Wait] 2
	db $BF		;[End-Of-Track]
.track_61:
	db $C1		;[Wait] 2
	db $37		;[Note] 56
	db $C5		;[Wait] 6
	db $36		;[Note] 55
				;[Skip delay] 6
	db $32		;[Note] 51
	db $CB		;[Wait] 12
	db $2F		;[Note] 48
	db $C5		;[Wait] 6
	db $30		;[Note] 49
	db $D1		;[Wait] 18
	db $33		;[Note] 52
	db $C5		;[Wait] 6
	db $32		;[Note] 51
				;[Skip delay] 6
	db $2E		;[Note] 47
	db $C1		;[Wait] 2
	db $BF		;[End-Of-Track]
.track_62:
	db $C2		;[Wait] 3
	db $37		;[Note] 56
	db $C5		;[Wait] 6
	db $36		;[Note] 55
				;[Skip delay] 6
	db $32		;[Note] 51
	db $CB		;[Wait] 12
	db $2F		;[Note] 48
	db $C5		;[Wait] 6
	db $30		;[Note] 49
	db $D1		;[Wait] 18
	db $33		;[Note] 52
	db $C5		;[Wait] 6
	db $32		;[Note] 51
				;[Skip delay] 6
	db $2E		;[Note] 47
	db $C0		;[Wait] 1
	db $BF		;[End-Of-Track]
.track_63:
	db $C1		;[Wait] 2
	db $18		;[Note] 25
	db $83		;[Instrument] 20
				;[Skip delay] 2
	db $0C		;[Note] 13
	db $80		;[Instrument] 17
	db $C3		;[Wait] 4
	db $18		;[Note] 25
	db $83		;[Instrument] 20
	db $C1		;[Wait] 2
	db $0C		;[Note] 13
	db $81		;[Instrument] 18
	db $C3		;[Wait] 4
	db $0C		;[Note] 13
	db $80		;[Instrument] 17
	db $C1		;[Wait] 2
	db $0C		;[Note] 13
	db $C3		;[Wait] 4
	db $18		;[Note] 25
	db $83		;[Instrument] 20
	db $C1		;[Wait] 2
	db $0C		;[Note] 13
	db $81		;[Instrument] 18
	db $C3		;[Wait] 4
	db $18		;[Note] 25
	db $83		;[Instrument] 20
	db $C1		;[Wait] 2
	db $0C		;[Note] 13
	db $80		;[Instrument] 17
	db $C3		;[Wait] 4
	db $18		;[Note] 25
	db $83		;[Instrument] 20
	db $C1		;[Wait] 2
	db $0C		;[Note] 13
	db $81		;[Instrument] 18
	db $C5		;[Wait] 6
	db $0C		;[Note] 13
	db $80		;[Instrument] 17
	db $C1		;[Wait] 2
	db $BF		;[End-Of-Track]
.track_64:
	db $07		;[Note] 8
	db $C1		;[Wait] 2
	db $05		;[Note] 6
				;[Skip delay] 2
	db $07		;[Note] 8
	db $C5		;[Wait] 6
	db $07		;[Note] 8
	db $C1		;[Wait] 2
	db $07		;[Note] 8
				;[Skip delay] 2
	db $07		;[Note] 8
				;[Skip delay] 2
	db $09		;[Note] 10
	db $C5		;[Wait] 6
	db $09		;[Note] 10
	db $C1		;[Wait] 2
	db $09		;[Note] 10
				;[Skip delay] 2
	db $09		;[Note] 10
				;[Skip delay] 2
	db $09		;[Note] 10
	db $C5		;[Wait] 6
	db $09		;[Note] 10
	db $C1		;[Wait] 2
	db $09		;[Note] 10
				;[Skip delay] 2
	db $09		;[Note] 10
				;[Skip delay] 2
	db $02		;[Note] 3
				;[Skip delay] 2
	db $BF		;[End-Of-Track]
.track_65:
	db $E9		;[Wait] 42
	db $BF		;[End-Of-Track]
.track_66:
	db $13		;[Note] 20
	db $C1		;[Wait] 2
	db $11		;[Note] 18
				;[Skip delay] 2
	db $13		;[Note] 20
	db $C5		;[Wait] 6
	db $13		;[Note] 20
	db $C1		;[Wait] 2
	db $13		;[Note] 20
				;[Skip delay] 2
	db $13		;[Note] 20
				;[Skip delay] 2
	db $15		;[Note] 22
	db $C5		;[Wait] 6
	db $15		;[Note] 22
	db $C1		;[Wait] 2
	db $15		;[Note] 22
				;[Skip delay] 2
	db $15		;[Note] 22
				;[Skip delay] 2
	db $15		;[Note] 22
	db $C5		;[Wait] 6
	db $15		;[Note] 22
	db $C1		;[Wait] 2
	db $15		;[Note] 22
				;[Skip delay] 2
	db $15		;[Note] 22
				;[Skip delay] 2
	db $0E		;[Note] 15
				;[Skip delay] 2
	db $BF		;[End-Of-Track]
.track_67:
	db $CA		;[Wait] 11
	db $22		;[Note] 35
	db $C5		;[Wait] 6
	db $25		;[Note] 38
				;[Skip delay] 6
	db $25		;[Note] 38
	db $C3		;[Wait] 4
	db $26		;[Note] 39
	db $C1		;[Wait] 2
	db $28		;[Note] 41
	db $C3		;[Wait] 4
	db $28		;[Note] 41
	db $C0		;[Wait] 1
	db $2A		;[Note] 43
				;[Skip delay] 1
	db $2B		;[Note] 44
	db $C2		;[Wait] 3
	db $2D		;[Note] 46
				;[Skip delay] 3
	db $2C		;[Note] 45
	db $C0		;[Wait] 1
	db $BF		;[End-Of-Track]
.track_68:
	db $C9		;[Wait] 10
	db $22		;[Note] 35
	db $C5		;[Wait] 6
	db $25		;[Note] 38
				;[Skip delay] 6
	db $25		;[Note] 38
	db $C3		;[Wait] 4
	db $26		;[Note] 39
	db $C1		;[Wait] 2
	db $28		;[Note] 41
	db $C3		;[Wait] 4
	db $28		;[Note] 41
	db $C0		;[Wait] 1
	db $2A		;[Note] 43
				;[Skip delay] 1
	db $2B		;[Note] 44
	db $C2		;[Wait] 3
	db $2D		;[Note] 46
				;[Skip delay] 3
	db $2C		;[Note] 45
	db $C1		;[Wait] 2
	db $BF		;[End-Of-Track]
.track_69:
	db $C9		;[Wait] 10
	db $2B		;[Note] 44
	db $C5		;[Wait] 6
	db $2D		;[Note] 46
	db $C2		;[Wait] 3
	db $2D		;[Note] 46
	db $C0		;[Wait] 1
	db $2F		;[Note] 48
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $31		;[Note] 50
	db $CB		;[Wait] 12
	db $34		;[Note] 53
	db $C5		;[Wait] 6
	db $32		;[Note] 51
	db $C1		;[Wait] 2
	db $BF		;[End-Of-Track]
.track_70:
	db $CA		;[Wait] 11
	db $2B		;[Note] 44
	db $C5		;[Wait] 6
	db $2D		;[Note] 46
	db $C2		;[Wait] 3
	db $2D		;[Note] 46
	db $C0		;[Wait] 1
	db $2F		;[Note] 48
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $31		;[Note] 50
	db $CB		;[Wait] 12
	db $34		;[Note] 53
	db $C5		;[Wait] 6
	db $32		;[Note] 51
	db $C0		;[Wait] 1
	db $BF		;[End-Of-Track]
.track_71:
	db $C3		;[Wait] 4
	db $18		;[Note] 25
	db $81		;[Instrument] 18
	db $C1		;[Wait] 2
	db $18		;[Note] 25
	db $83		;[Instrument] 20
				;[Skip delay] 2
	db $18		;[Note] 25
				;[Skip delay] 2
	db $18		;[Note] 25
	db $80		;[Instrument] 17
	db $C2		;[Wait] 3
	db $18		;[Note] 25
	db $6A		;[Volume] 10
	db $81		;[Instrument] 18
				;[Skip delay] 3
	db $18		;[Note] 25
	db $6F		;[Volume] 15
				;[Skip delay] 3
	db $18		;[Note] 25
	db $80		;[Instrument] 17
				;[Skip delay] 3
	db $18		;[Note] 25
	db $C5		;[Wait] 6
	db $18		;[Note] 25
	db $81		;[Instrument] 18
	db $C3		;[Wait] 4
	db $18		;[Note] 25
	db $80		;[Instrument] 17
	db $C1		;[Wait] 2
	db $18		;[Note] 25
	db $C5		;[Wait] 6
	db $18		;[Note] 25
	db $81		;[Instrument] 18
				;[Skip delay] 6
	db $18		;[Note] 25
	db $80		;[Instrument] 17
				;[Skip delay] 6
	db $0C		;[Note] 13
	db $81		;[Instrument] 18
	db $C1		;[Wait] 2
	db $BF		;[End-Of-Track]
.track_72:
	db $C3		;[Wait] 4
	db $02		;[Note] 3
	db $C5		;[Wait] 6
	db $02		;[Note] 3
				;[Skip delay] 6
	db $04		;[Note] 5
	db $C2		;[Wait] 3
	db $06		;[Note] 7
				;[Skip delay] 3
	db $07		;[Note] 8
	db $C5		;[Wait] 6
	db $07		;[Note] 8
	db $C1		;[Wait] 2
	db $07		;[Note] 8
				;[Skip delay] 2
	db $05		;[Note] 6
				;[Skip delay] 2
	db $07		;[Note] 8
	db $C5		;[Wait] 6
	db $07		;[Note] 8
				;[Skip delay] 6
	db $05		;[Note] 6
				;[Skip delay] 6
	db $05		;[Note] 6
	db $C1		;[Wait] 2
	db $BF		;[End-Of-Track]
.track_73:
	db $C6		;[Wait] 7
	db $98, $09	; Speed 
				;[Skip delay] 7
	db $98, $10	; Speed 
	db $C0		;[Wait] 1
	db $98, $09	; Speed 
				;[Skip delay] 1
	db $98, $10	; Speed 
				;[Skip delay] 1
	db $98, $09	; Speed 
				;[Skip delay] 1
	db $98, $10	; Speed 
				;[Skip delay] 1
	db $98, $09	; Speed 
				;[Skip delay] 1
	db $98, $10	; Speed 
	db $C1		;[Wait] 2
	db $98, $08	; Speed 
	db $C0		;[Wait] 1
	db $2B		;[Note] 44
				;[Skip delay] 1
	db $2F		;[Note] 48
				;[Skip delay] 1
	db $32		;[Note] 51
				;[Skip delay] 1
	db $37		;[Note] 56
				;[Skip delay] 1
	db $3B		;[Note] 60
	db $C1		;[Wait] 2
	db $3B		;[Note] 60
	db $C0		;[Wait] 1
	db $37		;[Note] 56
	db $C4		;[Wait] 5
	db $2B		;[Note] 44
	db $C0		;[Wait] 1
	db $2F		;[Note] 48
				;[Skip delay] 1
	db $32		;[Note] 51
				;[Skip delay] 1
	db $37		;[Note] 56
				;[Skip delay] 1
	db $3B		;[Note] 60
	db $C1		;[Wait] 2
	db $3B		;[Note] 60
	db $C0		;[Wait] 1
	db $37		;[Note] 56
				;[Skip delay] 1
	db $32		;[Note] 51
				;[Skip delay] 1
	db $2F		;[Note] 48
				;[Skip delay] 1
	db $2B		;[Note] 44
	db $C1		;[Wait] 2
	db $29		;[Note] 42
	db $C0		;[Wait] 1
	db $2D		;[Note] 46
				;[Skip delay] 1
	db $32		;[Note] 51
				;[Skip delay] 1
	db $35		;[Note] 54
				;[Skip delay] 1
	db $39		;[Note] 58
	db $C1		;[Wait] 2
	db $39		;[Note] 58
	db $C0		;[Wait] 1
	db $BF		;[End-Of-Track]
.track_74:
	db $C3		;[Wait] 4
	db $0E		;[Note] 15
	db $C5		;[Wait] 6
	db $0E		;[Note] 15
				;[Skip delay] 6
	db $10		;[Note] 17
	db $C2		;[Wait] 3
	db $12		;[Note] 19
				;[Skip delay] 3
	db $13		;[Note] 20
	db $C5		;[Wait] 6
	db $13		;[Note] 20
	db $C1		;[Wait] 2
	db $13		;[Note] 20
				;[Skip delay] 2
	db $11		;[Note] 18
				;[Skip delay] 2
	db $13		;[Note] 20
	db $C5		;[Wait] 6
	db $13		;[Note] 20
				;[Skip delay] 6
	db $11		;[Note] 18
				;[Skip delay] 6
	db $11		;[Note] 18
	db $C1		;[Wait] 2
	db $BF		;[End-Of-Track]
.track_75:
	db $C1		;[Wait] 2
	db $1E		;[Note] 31
	db $C0		;[Wait] 1
	db $1E		;[Note] 31
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $1E		;[Note] 31
	db $C2		;[Wait] 3
	db $1E		;[Note] 31
	db $C0		;[Wait] 1
	db $1E		;[Note] 31
	db $A1, $03	; note delay
	db $C1		;[Wait] 2
	db $1E		;[Note] 31
	db $C2		;[Wait] 3
	db $1E		;[Note] 31
	db $C0		;[Wait] 1
	db $1E		;[Note] 31
	db $A1, $04	; note delay
	db $C1		;[Wait] 2
	db $1E		;[Note] 31
	db $C2		;[Wait] 3
	db $1E		;[Note] 31
				;[Skip delay] 3
	db $23		;[Note] 36
	db $C5		;[Wait] 6
	db $23		;[Note] 36
	db $C1		;[Wait] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $23		;[Note] 36
	db $C3		;[Wait] 4
	db $23		;[Note] 36
	db $C1		;[Wait] 2
	db $23		;[Note] 36
	db $C0		;[Wait] 1
	db $24		;[Note] 37
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $26		;[Note] 39
	db $C0		;[Wait] 1
	db $27		;[Note] 40
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $29		;[Note] 42
	db $C3		;[Wait] 4
	db $2B		;[Note] 44
	db $C1		;[Wait] 2
	db $2B		;[Note] 44
	db $C0		;[Wait] 1
	db $BF		;[End-Of-Track]
.track_76:
	db $C0		;[Wait] 1
	db $1E		;[Note] 31
				;[Skip delay] 1
	db $1E		;[Note] 31
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $1E		;[Note] 31
	db $C2		;[Wait] 3
	db $1E		;[Note] 31
	db $C0		;[Wait] 1
	db $1E		;[Note] 31
	db $A1, $03	; note delay
	db $C1		;[Wait] 2
	db $1E		;[Note] 31
	db $C2		;[Wait] 3
	db $1E		;[Note] 31
	db $C0		;[Wait] 1
	db $1E		;[Note] 31
	db $A1, $04	; note delay
	db $C1		;[Wait] 2
	db $1E		;[Note] 31
	db $C2		;[Wait] 3
	db $1E		;[Note] 31
				;[Skip delay] 3
	db $23		;[Note] 36
	db $C5		;[Wait] 6
	db $23		;[Note] 36
	db $C1		;[Wait] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $23		;[Note] 36
	db $C3		;[Wait] 4
	db $23		;[Note] 36
	db $C1		;[Wait] 2
	db $23		;[Note] 36
	db $C0		;[Wait] 1
	db $24		;[Note] 37
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $26		;[Note] 39
	db $C0		;[Wait] 1
	db $27		;[Note] 40
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $29		;[Note] 42
	db $C3		;[Wait] 4
	db $2B		;[Note] 44
	db $C1		;[Wait] 2
	db $2B		;[Note] 44
	db $C0		;[Wait] 1
	db $2D		;[Note] 46
	db $A1, $02	; note delay
				;[Skip delay] 1
	db $BF		;[End-Of-Track]
.track_77:
	db $C0		;[Wait] 1
	db $26		;[Note] 39
				;[Skip delay] 1
	db $26		;[Note] 39
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $26		;[Note] 39
	db $C2		;[Wait] 3
	db $26		;[Note] 39
	db $C0		;[Wait] 1
	db $26		;[Note] 39
	db $A1, $03	; note delay
	db $C1		;[Wait] 2
	db $26		;[Note] 39
	db $C2		;[Wait] 3
	db $26		;[Note] 39
	db $C0		;[Wait] 1
	db $26		;[Note] 39
	db $A1, $04	; note delay
	db $C1		;[Wait] 2
	db $26		;[Note] 39
	db $C2		;[Wait] 3
	db $26		;[Note] 39
				;[Skip delay] 3
	db $2B		;[Note] 44
	db $C5		;[Wait] 6
	db $26		;[Note] 39
	db $C9		;[Wait] 10
	db $2B		;[Note] 44
	db $C1		;[Wait] 2
	db $2B		;[Note] 44
	db $C0		;[Wait] 1
	db $2D		;[Note] 46
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $2F		;[Note] 48
	db $C0		;[Wait] 1
	db $30		;[Note] 49
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $32		;[Note] 51
	db $C7		;[Wait] 8
	db $BF		;[End-Of-Track]
.track_78:
	db $C1		;[Wait] 2
	db $26		;[Note] 39
	db $C0		;[Wait] 1
	db $26		;[Note] 39
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $26		;[Note] 39
	db $C2		;[Wait] 3
	db $26		;[Note] 39
	db $C0		;[Wait] 1
	db $26		;[Note] 39
	db $A1, $03	; note delay
	db $C1		;[Wait] 2
	db $26		;[Note] 39
	db $C2		;[Wait] 3
	db $26		;[Note] 39
	db $C0		;[Wait] 1
	db $26		;[Note] 39
	db $A1, $04	; note delay
	db $C1		;[Wait] 2
	db $26		;[Note] 39
	db $C2		;[Wait] 3
	db $26		;[Note] 39
				;[Skip delay] 3
	db $2B		;[Note] 44
	db $C5		;[Wait] 6
	db $26		;[Note] 39
	db $C9		;[Wait] 10
	db $2B		;[Note] 44
	db $C1		;[Wait] 2
	db $2B		;[Note] 44
	db $C0		;[Wait] 1
	db $2D		;[Note] 46
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $2F		;[Note] 48
	db $C0		;[Wait] 1
	db $30		;[Note] 49
	db $A1, $02	; note delay
	db $C1		;[Wait] 2
	db $32		;[Note] 51
	db $C6		;[Wait] 7
	db $BF		;[End-Of-Track]
.track_79:
	db $15		;[Note] 22
	db $6F		;[Volume] 15
	db $70		;[Instrument] 1
	db $AC, $03	; envelope shape
	db $C4		;[Wait] 5
	db $5F		;[Note] 96
	db $72		;[Instrument] 3
	db $C0		;[Wait] 1
	db $5F		;[Note] 96
				;[Skip delay] 1
	db $5F		;[Note] 96
				;[Skip delay] 1
	db $26		;[Note] 39
	db $71		;[Instrument] 2
	db $C3		;[Wait] 4
	db $1D		;[Note] 30
	db $6E		;[Volume] 14
	db $84		;[Instrument] 21
				;[Skip delay] 4
	db $15		;[Note] 22
	db $6F		;[Volume] 15
	db $70		;[Instrument] 1
	db $AC, $03	; envelope shape
	db $C5		;[Wait] 6
	db $5F		;[Note] 96
	db $72		;[Instrument] 3
	db $C0		;[Wait] 1
	db $5F		;[Note] 96
				;[Skip delay] 1
	db $26		;[Note] 39
	db $71		;[Instrument] 2
	db $C3		;[Wait] 4
	db $1D		;[Note] 30
	db $6E		;[Volume] 14
	db $84		;[Instrument] 21
				;[Skip delay] 4
	db $15		;[Note] 22
	db $6F		;[Volume] 15
	db $70		;[Instrument] 1
	db $AC, $03	; envelope shape
	db $C4		;[Wait] 5
	db $5F		;[Note] 96
	db $72		;[Instrument] 3
	db $C0		;[Wait] 1
	db $5F		;[Note] 96
				;[Skip delay] 1
	db $5F		;[Note] 96
				;[Skip delay] 1
	db $26		;[Note] 39
	db $71		;[Instrument] 2
	db $C3		;[Wait] 4
	db $1D		;[Note] 30
	db $6E		;[Volume] 14
	db $84		;[Instrument] 21
				;[Skip delay] 4
	db $15		;[Note] 22
	db $6F		;[Volume] 15
	db $70		;[Instrument] 1
	db $AC, $03	; envelope shape
	db $C1		;[Wait] 2
	db $15		;[Note] 22
	db $AC, $03	; envelope shape
				;[Skip delay] 2
	db $17		;[Note] 24
	db $6E		;[Volume] 14
	db $84		;[Instrument] 21
				;[Skip delay] 2
	db $11		;[Note] 18
				;[Skip delay] 2
	db $26		;[Note] 39
	db $6F		;[Volume] 15
	db $71		;[Instrument] 2
				;[Skip delay] 2
	db $26		;[Note] 39
				;[Skip delay] 2
	db $26		;[Note] 39
				;[Skip delay] 2
	db $26		;[Note] 39
				;[Skip delay] 2
	db $BF		;[End-Of-Track]
.track_80:
	db $09		;[Note] 10
	db $6D		;[Volume] 13
	db $7A		;[Instrument] 11
	db $C3		;[Wait] 4
	db $A5, $08; slide-down
	db $C0		;[Wait] 1
	db $AF, $03; slide-down rep
	db $C2		;[Wait] 3
	db $09		;[Note] 10
	db $C3		;[Wait] 4
	db $A5, $08; slide-down
	db $C0		;[Wait] 1
	db $AF, $03; slide-down rep
	db $C2		;[Wait] 3
	db $15		;[Note] 22
	db $C3		;[Wait] 4
	db $A5, $08; slide-down
	db $C0		;[Wait] 1
	db $AF, $03; slide-down rep
	db $C2		;[Wait] 3
	db $15		;[Note] 22
	db $C1		;[Wait] 2
	db $A5, $10; slide-down
	db $C0		;[Wait] 1
	db $AF, $01; slide-down rep
				;[Skip delay] 1
	db $13		;[Note] 20
	db $C1		;[Wait] 2
	db $15		;[Note] 22
				;[Skip delay] 2
	db $09		;[Note] 10
	db $6F		;[Volume] 15
	db $C3		;[Wait] 4
	db $A5, $08; slide-down
	db $C0		;[Wait] 1
	db $AF, $03; slide-down rep
	db $C2		;[Wait] 3
	db $09		;[Note] 10
	db $C3		;[Wait] 4
	db $A5, $08; slide-down
	db $C0		;[Wait] 1
	db $AF, $03; slide-down rep
	db $C2		;[Wait] 3
	db $15		;[Note] 22
	db $C3		;[Wait] 4
	db $A5, $08; slide-down
	db $C0		;[Wait] 1
	db $AF, $03; slide-down rep
	db $C2		;[Wait] 3
	db $15		;[Note] 22
	db $C1		;[Wait] 2
	db $12		;[Note] 19
				;[Skip delay] 2
	db $13		;[Note] 20
				;[Skip delay] 2
	db $14		;[Note] 21
				;[Skip delay] 2
	db $BF		;[End-Of-Track]
.track_81:
	db $39		;[Note] 58
	db $67		;[Volume] 7
	db $74		;[Instrument] 5
	db $C0		;[Wait] 1
	db $2D		;[Note] 46
	db $65		;[Volume] 5
				;[Skip delay] 1
	db $45		;[Note] 70
	db $67		;[Volume] 7
				;[Skip delay] 1
	db $39		;[Note] 58
	db $65		;[Volume] 5
				;[Skip delay] 1
	db $51		;[Note] 82
	db $68		;[Volume] 8
				;[Skip delay] 1
	db $2D		;[Note] 46
	db $66		;[Volume] 6
				;[Skip delay] 1
	db $45		;[Note] 70
	db $68		;[Volume] 8
				;[Skip delay] 1
	db $34		;[Note] 53
	db $66		;[Volume] 6
				;[Skip delay] 1
	db $39		;[Note] 58
	db $69		;[Volume] 9
				;[Skip delay] 1
	db $2D		;[Note] 46
	db $67		;[Volume] 7
				;[Skip delay] 1
	db $45		;[Note] 70
	db $69		;[Volume] 9
				;[Skip delay] 1
	db $39		;[Note] 58
	db $67		;[Volume] 7
				;[Skip delay] 1
	db $51		;[Note] 82
	db $6A		;[Volume] 10
				;[Skip delay] 1
	db $2D		;[Note] 46
	db $68		;[Volume] 8
				;[Skip delay] 1
	db $45		;[Note] 70
	db $6A		;[Volume] 10
				;[Skip delay] 1
	db $34		;[Note] 53
	db $68		;[Volume] 8
				;[Skip delay] 1
	db $51		;[Note] 82
	db $6A		;[Volume] 10
				;[Skip delay] 1
	db $2D		;[Note] 46
	db $68		;[Volume] 8
				;[Skip delay] 1
	db $45		;[Note] 70
	db $6A		;[Volume] 10
				;[Skip delay] 1
	db $34		;[Note] 53
	db $68		;[Volume] 8
				;[Skip delay] 1
	db $39		;[Note] 58
	db $6A		;[Volume] 10
				;[Skip delay] 1
	db $2D		;[Note] 46
	db $68		;[Volume] 8
				;[Skip delay] 1
	db $45		;[Note] 70
	db $6A		;[Volume] 10
				;[Skip delay] 1
	db $39		;[Note] 58
	db $68		;[Volume] 8
				;[Skip delay] 1
	db $39		;[Note] 58
	db $6A		;[Volume] 10
				;[Skip delay] 1
	db $2D		;[Note] 46
	db $68		;[Volume] 8
				;[Skip delay] 1
	db $45		;[Note] 70
	db $6A		;[Volume] 10
				;[Skip delay] 1
	db $39		;[Note] 58
	db $68		;[Volume] 8
				;[Skip delay] 1
	db $51		;[Note] 82
	db $6A		;[Volume] 10
				;[Skip delay] 1
	db $2D		;[Note] 46
	db $68		;[Volume] 8
				;[Skip delay] 1
	db $45		;[Note] 70
	db $6A		;[Volume] 10
				;[Skip delay] 1
	db $34		;[Note] 53
	db $68		;[Volume] 8
				;[Skip delay] 1
	db $39		;[Note] 58
	db $6A		;[Volume] 10
				;[Skip delay] 1
	db $2D		;[Note] 46
	db $68		;[Volume] 8
				;[Skip delay] 1
	db $45		;[Note] 70
	db $6A		;[Volume] 10
				;[Skip delay] 1
	db $39		;[Note] 58
	db $68		;[Volume] 8
				;[Skip delay] 1
	db $51		;[Note] 82
	db $6A		;[Volume] 10
				;[Skip delay] 1
	db $2D		;[Note] 46
	db $68		;[Volume] 8
				;[Skip delay] 1
	db $45		;[Note] 70
	db $6A		;[Volume] 10
				;[Skip delay] 1
	db $34		;[Note] 53
	db $68		;[Volume] 8
				;[Skip delay] 1
	db $39		;[Note] 58
	db $6A		;[Volume] 10
				;[Skip delay] 1
	db $2D		;[Note] 46
	db $68		;[Volume] 8
				;[Skip delay] 1
	db $45		;[Note] 70
	db $6A		;[Volume] 10
				;[Skip delay] 1
	db $39		;[Note] 58
	db $68		;[Volume] 8
				;[Skip delay] 1
	db $51		;[Note] 82
	db $6A		;[Volume] 10
				;[Skip delay] 1
	db $2D		;[Note] 46
	db $68		;[Volume] 8
				;[Skip delay] 1
	db $45		;[Note] 70
	db $6A		;[Volume] 10
				;[Skip delay] 1
	db $34		;[Note] 53
	db $68		;[Volume] 8
				;[Skip delay] 1
	db $51		;[Note] 82
	db $66		;[Volume] 6
				;[Skip delay] 1
	db $2D		;[Note] 46
	db $67		;[Volume] 7
				;[Skip delay] 1
	db $45		;[Note] 70
	db $65		;[Volume] 5
				;[Skip delay] 1
	db $34		;[Note] 53
	db $66		;[Volume] 6
				;[Skip delay] 1
	db $39		;[Note] 58
	db $64		;[Volume] 4
				;[Skip delay] 1
	db $2D		;[Note] 46
	db $65		;[Volume] 5
				;[Skip delay] 1
	db $45		;[Note] 70
	db $63		;[Volume] 3
				;[Skip delay] 1
	db $39		;[Note] 58
	db $65		;[Volume] 5
				;[Skip delay] 1
	db $39		;[Note] 58
	db $63		;[Volume] 3
				;[Skip delay] 1
	db $2D		;[Note] 46
	db $66		;[Volume] 6
				;[Skip delay] 1
	db $45		;[Note] 70
	db $64		;[Volume] 4
				;[Skip delay] 1
	db $39		;[Note] 58
	db $66		;[Volume] 6
				;[Skip delay] 1
	db $51		;[Note] 82
	db $64		;[Volume] 4
				;[Skip delay] 1
	db $2D		;[Note] 46
	db $66		;[Volume] 6
				;[Skip delay] 1
	db $45		;[Note] 70
	db $64		;[Volume] 4
				;[Skip delay] 1
	db $34		;[Note] 53
	db $66		;[Volume] 6
				;[Skip delay] 1
	db $BF		;[End-Of-Track]
.track_82:
	db $09		;[Note] 10
	db $6F		;[Volume] 15
	db $79		;[Instrument] 10
	db $C3		;[Wait] 4
	db $A5, $08; slide-down
	db $C0		;[Wait] 1
	db $AF, $03; slide-down rep
	db $C2		;[Wait] 3
	db $09		;[Note] 10
	db $C3		;[Wait] 4
	db $A5, $08; slide-down
	db $C0		;[Wait] 1
	db $AF, $03; slide-down rep
	db $C2		;[Wait] 3
	db $15		;[Note] 22
	db $C3		;[Wait] 4
	db $A5, $08; slide-down
	db $C0		;[Wait] 1
	db $AF, $03; slide-down rep
	db $C2		;[Wait] 3
	db $15		;[Note] 22
	db $C1		;[Wait] 2
	db $A5, $10; slide-down
	db $C0		;[Wait] 1
	db $AF, $01; slide-down rep
				;[Skip delay] 1
	db $13		;[Note] 20
	db $C1		;[Wait] 2
	db $15		;[Note] 22
				;[Skip delay] 2
	db $09		;[Note] 10
	db $C3		;[Wait] 4
	db $A5, $08; slide-down
	db $C0		;[Wait] 1
	db $AF, $03; slide-down rep
	db $C2		;[Wait] 3
	db $09		;[Note] 10
	db $C3		;[Wait] 4
	db $A5, $08; slide-down
	db $C0		;[Wait] 1
	db $AF, $03; slide-down rep
	db $C2		;[Wait] 3
	db $15		;[Note] 22
	db $C3		;[Wait] 4
	db $A5, $08; slide-down
	db $C0		;[Wait] 1
	db $AF, $03; slide-down rep
	db $C2		;[Wait] 3
	db $15		;[Note] 22
	db $C1		;[Wait] 2
	db $12		;[Note] 19
				;[Skip delay] 2
	db $13		;[Note] 20
				;[Skip delay] 2
	db $14		;[Note] 21
				;[Skip delay] 2
	db $BF		;[End-Of-Track]
.track_83:
	db $34		;[Note] 53
	db $6F		;[Volume] 15
	db $7C		;[Instrument] 13
	db $C5		;[Wait] 6
	db $A7, $44	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $05	;[CMD vibrato] rep
	db $C4		;[Wait] 5
	db $A5, $07; slide-down
	db $C0		;[Wait] 1
	db $AF, $03; slide-down rep
	db $C2		;[Wait] 3
	db $37		;[Note] 56
	db $C5		;[Wait] 6
	db $A7, $45	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $05	;[CMD vibrato] rep
	db $C4		;[Wait] 5
	db $A5, $07; slide-down
	db $C0		;[Wait] 1
	db $AF, $03; slide-down rep
	db $C2		;[Wait] 3
	db $36		;[Note] 55
	db $C5		;[Wait] 6
	db $A7, $44	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $05	;[CMD vibrato] rep
	db $C4		;[Wait] 5
	db $A5, $10; slide-down
	db $C0		;[Wait] 1
	db $AF, $03; slide-down rep
	db $C2		;[Wait] 3
	db $35		;[Note] 54
	db $C5		;[Wait] 6
	db $A7, $44	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $05	;[CMD vibrato] rep
	db $C4		;[Wait] 5
	db $A5, $10; slide-down
	db $C0		;[Wait] 1
	db $AF, $03; slide-down rep
	db $C2		;[Wait] 3
	db $BF		;[End-Of-Track]
.track_84:
	db $2B		;[Note] 44
	db $6F		;[Volume] 15
	db $8A		;[Instrument] 27
	db $CF		;[Wait] 16
	db $30		;[Note] 49
				;[Skip delay] 16
	db $2F		;[Note] 48
				;[Skip delay] 16
	db $2D		;[Note] 46
				;[Skip delay] 16
	db $BF		;[End-Of-Track]
.track_85:
	db $24		;[Note] 37
	db $6E		;[Volume] 14
	db $86		;[Instrument] 23
	db $C1		;[Wait] 2
	db $92, $22	; new morph from instrument
	db $C9		;[Wait] 10
	db $93, $18	; continue from current
	db $C3		;[Wait] 4
	db $28		;[Note] 41
	db $CF		;[Wait] 16
	db $27		;[Note] 40
	db $90, $18; set waveform
				;[Skip delay] 16
	db $26		;[Note] 39
	db $C3		;[Wait] 4
	db $92, $12	; new morph from instrument
	db $CB		;[Wait] 12
	db $BF		;[End-Of-Track]
.track_86:
	db $28		;[Note] 41
	db $6A		;[Volume] 10
	db $86		;[Instrument] 23
	db $C1		;[Wait] 2
	db $91	; Morph slave
	db $C9		;[Wait] 10
	db $91	; Morph slave
	db $C3		;[Wait] 4
	db $2B		;[Note] 44
	db $CF		;[Wait] 16
	db $2A		;[Note] 43
	db $90, $18; set waveform
				;[Skip delay] 16
	db $29		;[Note] 42
	db $C7		;[Wait] 8
	db $91	; Morph slave
				;[Skip delay] 8
	db $BF		;[End-Of-Track]
.track_87:
	db $BF		;[End-Of-Track]
; [ Song sub-track data ]
