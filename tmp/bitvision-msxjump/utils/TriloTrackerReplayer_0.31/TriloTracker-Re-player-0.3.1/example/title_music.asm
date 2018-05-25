; Compiled using tt_compile.exe V0.3 [12-04-2015]
; Copyright 2015 Richard Cornelisse

; Song: Green Gravity Guy - Title       
; By:   John Hassink, December 2016     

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
		dw .track_8,.track_24,.track_25,.track_11,.track_26,.track_27,.track_28,.track_29		; Sequence step 3 /pattern 3
		dw .track_30,.track_31,.track_32,.track_33,.track_34,.track_35,.track_36,.track_37		; Sequence step 4 /pattern 4
		dw .track_8,.track_24,.track_10,.track_11,.track_12,.track_13,.track_14,.track_38		; Sequence step 5 /pattern 5
		dw 0x0000, .restart			; End of sequence delimiter + restart address.

.waveform_start:
	db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; Waveform 0(was 0)
	db $00,$19,$31,$47,$5A,$6A,$75,$7D,$7F,$7D,$75,$6A,$5A,$47,$31,$19,$00,$E0,$C0,$A0,$80,$A0,$C0,$E0,$00,$20,$40,$60,$7F,$60,$40,$20	; Waveform 1(was 2)
	db $80,$C8,$20,$7F,$30,$C8,$80,$90,$A8,$C0,$E0,$00,$20,$38,$50,$60,$70,$78,$7C,$7F,$7C,$78,$70,$60,$50,$38,$20,$00,$E0,$C0,$A8,$90	; Waveform 2(was 3)
	db $00,$7F,$00,$80,$A0,$C0,$D8,$F0,$08,$20,$30,$40,$50,$60,$70,$78,$7C,$7F,$7C,$78,$70,$60,$50,$40,$30,$20,$08,$F0,$D8,$C0,$A0,$80	; Waveform 3(was 4)
	db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; Waveform 4(was 31)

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
.ins_1:						;                 
		db 24					; Waveform (was 4)
		db $11,$0D
		db $11,$0D
		db $11,$0C
		db $11,$0C
		db $11,$0B
		db $11,$0B
		db $11,$0A
		db $11,$0A
		db $11,$09
		db $11,$09
		db $11,$08
		db $11,$08
		db $11,$07
		db $11,$07
		db $11,$06
.rst_i1:
		db $1B,$FF
		dw .rst_i1
.ins_2:						;                 
.ins_3:						;                 
.ins_4:						;                 
		db 0					; Waveform (was 0)
		db $11,$0E
.rst_i4:
		db $89,$00
		dw .rst_i4
.ins_5:						;                 
		db 0					; Waveform (was 0)
		db $91,$0C
		db $91,$06
.rst_i5:
		db $99,$00
		dw .rst_i5
.ins_6:						;                 
.ins_7:						;                 
.ins_8:						;                 
.ins_9:						;                 
		db 0					; Waveform (was 0)
		db $15,$0F,$05,$00
		db $85,$0D,$FB,$FF
		db $81,$0C
		db $81,$0C
		db $81,$0B
		db $81,$0B
		db $81,$0B
		db $81,$0A
		db $81,$0A
		db $81,$09
		db $81,$08
		db $81,$07
		db $81,$05
		db $81,$04
.rst_i9:
		db $89,$02
		dw .rst_i9
.ins_10:						; Ride Cymbal     
		db 0					; Waveform (was 0)
		db $C1,$0C,$E1
		db $C1,$0B,$E1
		db $C1,$0A,$E1
.rst_i10:
		db $8B,$FF
		dw .rst_i10
.ins_11:						;                 
.ins_12:						;                 
.ins_13:						;                 
.ins_14:						;                 
.ins_15:						;                 
		db 24					; Waveform (was 4)
		db $11,$0A
		db $11,$0A
		db $11,$09
		db $11,$09
		db $11,$08
		db $11,$08
		db $11,$07
		db $11,$07
		db $11,$06
		db $11,$06
		db $11,$05
		db $11,$05
		db $11,$04
		db $11,$04
		db $11,$03
.rst_i15:
		db $1B,$FF
		dw .rst_i15
.ins_16:						;                 
.ins_17:						;                 
		db 8					; Waveform (was 2)
		db $11,$0D
		db $11,$0D
		db $11,$0C
		db $11,$0C
		db $11,$0B
		db $11,$0B
		db $11,$0A
		db $11,$0A
		db $11,$09
		db $11,$09
		db $11,$08
		db $11,$08
		db $11,$07
		db $11,$07
		db $11,$06
.rst_i17:
		db $1B,$FF
		dw .rst_i17
.ins_18:						;                 
		db 16					; Waveform (was 3)
		db $11,$01
		db $11,$01
		db $11,$01
		db $11,$02
		db $11,$02
		db $11,$02
		db $11,$03
		db $11,$03
		db $11,$03
		db $11,$04
		db $11,$04
		db $11,$04
.rst_i18:
		db $11,$04
		db $11,$04
		db $11,$04
		db $19,$04
		dw .rst_i18
.ins_19:						;                 
		db 16					; Waveform (was 3)
.rst_i19:
		db $19,$04
		dw .rst_i19
.ins_20:						;                 
		db 8					; Waveform (was 2)
		db $11,$0D
		db $11,$0D
		db $11,$0C
		db $11,$0C
		db $15,$0B,$02,$00
		db $15,$0B,$FE,$FF
		db $11,$0A
		db $11,$0A
		db $11,$09
		db $11,$09
		db $11,$08
		db $11,$08
		db $11,$07
		db $11,$07
		db $11,$06
.rst_i20:
		db $1B,$FF
		dw .rst_i20

; [ Song track data ]
.track_0:
	db $47		;[Note] 72
	db $6F		;[Volume] 15
	db $79		;[Instrument] 10
	db $C1		;[Wait] 2
	db $5F		;[Note] 96
	db $74		;[Instrument] 5
				;[Skip delay] 2
	db $5F		;[Note] 96
				;[Skip delay] 2
	db $0B		;[Note] 12
	db $73		;[Instrument] 4
				;[Skip delay] 2
	db $5F		;[Note] 96
	db $74		;[Instrument] 5
				;[Skip delay] 2
	db $0B		;[Note] 12
	db $73		;[Instrument] 4
				;[Skip delay] 2
	db $23		;[Note] 36
	db $78		;[Instrument] 9
				;[Skip delay] 2
	db $0B		;[Note] 12
	db $73		;[Instrument] 4
				;[Skip delay] 2
	db $23		;[Note] 36
	db $78		;[Instrument] 9
				;[Skip delay] 2
	db $5F		;[Note] 96
	db $74		;[Instrument] 5
				;[Skip delay] 2
	db $23		;[Note] 36
	db $78		;[Instrument] 9
				;[Skip delay] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $BF		;[End-Of-Track]
.track_1:
	db $17		;[Note] 24
	db $6F		;[Volume] 15
	db $70		;[Instrument] 1
	db $A1, $02	; note delay
	db $C5		;[Wait] 6
	db $12		;[Note] 19
	db $C1		;[Wait] 2
	db $17		;[Note] 24
	db $C3		;[Wait] 4
	db $15		;[Note] 22
	db $C2		;[Wait] 3
	db $23		;[Note] 36
	db $68		;[Volume] 8
	db $78		;[Instrument] 9
	db $C0		;[Wait] 1
	db $19		;[Note] 26
	db $6F		;[Volume] 15
	db $70		;[Instrument] 1
	db $C3		;[Wait] 4
	db $1C		;[Note] 29
	db $C2		;[Wait] 3
	db $23		;[Note] 36
	db $68		;[Volume] 8
	db $78		;[Instrument] 9
	db $C0		;[Wait] 1
	db $BF		;[End-Of-Track]
.track_2:
	db $60		;[Note] 97
	db $6F		;[Volume] 15
	db $7E		;[Instrument] 15
	db $A1, $02	; note delay
	db $D7		;[Wait] 24
	db $BF		;[End-Of-Track]
.track_3:
	db $17		;[Note] 24
	db $6B		;[Volume] 11
	db $70		;[Instrument] 1
	db $C1		;[Wait] 2
	db $A7, $77	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $03	;[CMD vibrato] rep
	db $C2		;[Wait] 3
	db $12		;[Note] 19
	db $C1		;[Wait] 2
	db $17		;[Note] 24
	db $C1		;[Wait..] 2
	db $A7, $77	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $15		;[Note] 22
	db $C1		;[Wait] 2
	db $A7, $77	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $19		;[Note] 26
	db $C1		;[Wait] 2
	db $A7, $77	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $1C		;[Note] 29
	db $C1		;[Wait] 2
	db $A7, $77	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $BF		;[End-Of-Track]
.track_4:
	db $3B		;[Note] 60
	db $6D		;[Volume] 13
	db $82		;[Instrument] 19
	db $C3		;[Wait] 4
	db $A7, $67	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $07	;[CMD vibrato] rep
	db $C4		;[Wait] 5
	db $6C		;[Volume] 12
	db $C0		;[Wait] 1
	db $6B		;[Volume] 11
				;[Skip delay] 1
	db $3D		;[Note] 62
	db $6D		;[Volume] 13
	db $C3		;[Wait] 4
	db $A7, $67	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $05	;[CMD vibrato] rep
	db $C2		;[Wait] 3
	db $6C		;[Volume] 12
	db $C0		;[Wait] 1
	db $6B		;[Volume] 11
				;[Skip delay] 1
	db $3B		;[Note] 60
	db $6D		;[Volume] 13
				;[Skip delay] 1
	db $3D		;[Note] 62
				;[Skip delay] 1
	db $BF		;[End-Of-Track]
.track_5:
	db $60		;[Note] 97
	db $6F		;[Volume] 15
	db $80		;[Instrument] 17
	db $D5		;[Wait] 22
	db $39		;[Note] 58
	db $C1		;[Wait] 2
	db $BF		;[End-Of-Track]
.track_6:
	db $23		;[Note] 36
	db $6F		;[Volume] 15
	db $83		;[Instrument] 20
	db $C1		;[Wait] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $1E		;[Note] 31
				;[Skip delay] 2
	db $1E		;[Note] 31
				;[Skip delay] 2
	db $1B		;[Note] 28
				;[Skip delay] 2
	db $1B		;[Note] 28
				;[Skip delay] 2
	db $17		;[Note] 24
				;[Skip delay] 2
	db $19		;[Note] 26
				;[Skip delay] 2
	db $1B		;[Note] 28
				;[Skip delay] 2
	db $1C		;[Note] 29
				;[Skip delay] 2
	db $1E		;[Note] 31
				;[Skip delay] 2
	db $22		;[Note] 35
				;[Skip delay] 2
	db $BF		;[End-Of-Track]
.track_7:
	db $60		;[Note] 97
	db $67		;[Volume] 7
	db $83		;[Instrument] 20
	db $A1, $03	; note delay
	db $C2		;[Wait] 3
	db $23		;[Note] 36
	db $C1		;[Wait] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $1E		;[Note] 31
				;[Skip delay] 2
	db $1E		;[Note] 31
				;[Skip delay] 2
	db $1B		;[Note] 28
				;[Skip delay] 2
	db $1B		;[Note] 28
				;[Skip delay] 2
	db $17		;[Note] 24
				;[Skip delay] 2
	db $19		;[Note] 26
				;[Skip delay] 2
	db $1B		;[Note] 28
				;[Skip delay] 2
	db $1C		;[Note] 29
				;[Skip delay] 2
	db $1E		;[Note] 31
	db $C0		;[Wait] 1
	db $BF		;[End-Of-Track]
.track_8:
	db $0B		;[Note] 12
	db $79		;[Instrument] 10
	db $C3		;[Wait] 4
	db $5F		;[Note] 96
	db $74		;[Instrument] 5
				;[Skip delay] 4
	db $5F		;[Note] 96
	db $C1		;[Wait] 2
	db $0B		;[Note] 12
	db $73		;[Instrument] 4
				;[Skip delay] 2
	db $23		;[Note] 36
	db $78		;[Instrument] 9
	db $C3		;[Wait] 4
	db $5F		;[Note] 96
	db $74		;[Instrument] 5
				;[Skip delay] 4
	db $5F		;[Note] 96
	db $C1		;[Wait] 2
	db $0B		;[Note] 12
	db $73		;[Instrument] 4
				;[Skip delay] 2
	db $0B		;[Note] 12
	db $C3		;[Wait] 4
	db $5F		;[Note] 96
	db $74		;[Instrument] 5
				;[Skip delay] 4
	db $5F		;[Note] 96
	db $C1		;[Wait] 2
	db $0B		;[Note] 12
	db $73		;[Instrument] 4
				;[Skip delay] 2
	db $23		;[Note] 36
	db $78		;[Instrument] 9
	db $C3		;[Wait] 4
	db $5F		;[Note] 96
	db $74		;[Instrument] 5
				;[Skip delay] 4
	db $5F		;[Note] 96
	db $C1		;[Wait] 2
	db $0B		;[Note] 12
	db $73		;[Instrument] 4
				;[Skip delay] 2
	db $BF		;[End-Of-Track]
.track_9:
	db $13		;[Note] 20
	db $6F		;[Volume] 15
	db $70		;[Instrument] 1
	db $C5		;[Wait] 6
	db $0E		;[Note] 15
	db $C1		;[Wait] 2
	db $13		;[Note] 20
	db $C3		;[Wait] 4
	db $13		;[Note] 20
	db $C2		;[Wait] 3
	db $23		;[Note] 36
	db $68		;[Volume] 8
	db $78		;[Instrument] 9
	db $C0		;[Wait] 1
	db $17		;[Note] 24
	db $6F		;[Volume] 15
	db $70		;[Instrument] 1
	db $C3		;[Wait] 4
	db $1A		;[Note] 27
				;[Skip delay] 4
	db $15		;[Note] 22
	db $C5		;[Wait] 6
	db $10		;[Note] 17
	db $C1		;[Wait] 2
	db $15		;[Note] 22
	db $C3		;[Wait] 4
	db $15		;[Note] 22
	db $C2		;[Wait] 3
	db $23		;[Note] 36
	db $68		;[Volume] 8
	db $78		;[Instrument] 9
	db $C0		;[Wait] 1
	db $19		;[Note] 26
	db $6F		;[Volume] 15
	db $70		;[Instrument] 1
	db $C3		;[Wait] 4
	db $1C		;[Note] 29
				;[Skip delay] 4
	db $BF		;[End-Of-Track]
.track_10:
	db $C0		;[Wait] 1
	db $39		;[Note] 58
	db $6F		;[Volume] 15
	db $C1		;[Wait] 2
	db $3B		;[Note] 60
	db $C3		;[Wait] 4
	db $39		;[Note] 58
	db $C1		;[Wait] 2
	db $3B		;[Note] 60
	db $C5		;[Wait] 6
	db $3B		;[Note] 60
	db $67		;[Volume] 7
	db $C3		;[Wait] 4
	db $39		;[Note] 58
	db $C1		;[Wait] 2
	db $3B		;[Note] 60
				;[Skip delay] 2
	db $39		;[Note] 58
	db $6F		;[Volume] 15
	db $C0		;[Wait] 1
	db $3B		;[Note] 60
	db $C2		;[Wait] 3
	db $39		;[Note] 58
	db $C3		;[Wait] 4
	db $34		;[Note] 53
	db $C7		;[Wait] 8
	db $39		;[Note] 58
	db $67		;[Volume] 7
	db $C3		;[Wait] 4
	db $34		;[Note] 53
	db $C4		;[Wait] 5
	db $BF		;[End-Of-Track]
.track_11:
	db $13		;[Note] 20
	db $C1		;[Wait] 2
	db $A7, $77	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $03	;[CMD vibrato] rep
	db $C2		;[Wait] 3
	db $0E		;[Note] 15
	db $C1		;[Wait] 2
	db $13		;[Note] 20
	db $C1		;[Wait..] 2
	db $A7, $77	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $13		;[Note] 20
	db $C1		;[Wait] 2
	db $A7, $77	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $17		;[Note] 24
	db $C1		;[Wait] 2
	db $A7, $77	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $1A		;[Note] 27
	db $C1		;[Wait] 2
	db $A7, $77	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $15		;[Note] 22
	db $C1		;[Wait] 2
	db $A7, $77	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $03	;[CMD vibrato] rep
	db $C2		;[Wait] 3
	db $10		;[Note] 17
	db $C1		;[Wait] 2
	db $15		;[Note] 22
	db $C1		;[Wait..] 2
	db $A7, $77	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $15		;[Note] 22
	db $C1		;[Wait] 2
	db $A7, $77	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $19		;[Note] 26
	db $C1		;[Wait] 2
	db $A7, $77	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $1C		;[Note] 29
	db $C1		;[Wait] 2
	db $A7, $77	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $BF		;[End-Of-Track]
.track_12:
	db $3E		;[Note] 63
	db $6D		;[Volume] 13
	db $82		;[Instrument] 19
	db $C7		;[Wait] 8
	db $A7, $67	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $0F	;[CMD vibrato] rep
	db $CC		;[Wait] 13
	db $6C		;[Volume] 12
	db $C0		;[Wait] 1
	db $6B		;[Volume] 11
				;[Skip delay] 1
	db $3D		;[Note] 62
	db $6D		;[Volume] 13
	db $C7		;[Wait] 8
	db $A7, $67	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $0B	;[CMD vibrato] rep
	db $C8		;[Wait] 9
	db $6C		;[Volume] 12
	db $C0		;[Wait] 1
	db $6B		;[Volume] 11
				;[Skip delay] 1
	db $39		;[Note] 58
	db $6D		;[Volume] 13
	db $C3		;[Wait] 4
	db $BF		;[End-Of-Track]
.track_13:
	db $3B		;[Note] 60
	db $6F		;[Volume] 15
	db $80		;[Instrument] 17
	db $C1		;[Wait] 2
	db $A7, $78	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $39		;[Note] 58
	db $C1		;[Wait] 2
	db $3B		;[Note] 60
	db $C1		;[Wait..] 2
	db $A7, $78	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $03	;[CMD vibrato] rep
	db $C2		;[Wait] 3
	db $3B		;[Note] 60
	db $67		;[Volume] 7
	db $C1		;[Wait] 2
	db $A7, $78	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $39		;[Note] 58
	db $C1		;[Wait] 2
	db $3B		;[Note] 60
				;[Skip delay] 2
	db $39		;[Note] 58
	db $6F		;[Volume] 15
	db $C0		;[Wait] 1
	db $3B		;[Note] 60
	db $C1		;[Wait] 2
	db $A7, $78	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $39		;[Note] 58
	db $C1		;[Wait] 2
	db $A7, $78	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $34		;[Note] 53
	db $C1		;[Wait] 2
	db $A7, $78	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $05	;[CMD vibrato] rep
	db $C4		;[Wait] 5
	db $39		;[Note] 58
	db $67		;[Volume] 7
	db $C1		;[Wait] 2
	db $A7, $78	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $34		;[Note] 53
	db $C1		;[Wait] 2
	db $A7, $78	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $03	;[CMD vibrato] rep
	db $C2		;[Wait] 3
	db $34		;[Note] 53
	db $6F		;[Volume] 15
	db $C1		;[Wait] 2
	db $BF		;[End-Of-Track]
.track_14:
	db $1F		;[Note] 32
	db $6F		;[Volume] 15
	db $80		;[Instrument] 17
	db $C3		;[Wait] 4
	db $26		;[Note] 39
	db $C1		;[Wait] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $26		;[Note] 39
				;[Skip delay] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $1F		;[Note] 32
	db $C3		;[Wait] 4
	db $26		;[Note] 39
	db $C1		;[Wait] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $26		;[Note] 39
				;[Skip delay] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $21		;[Note] 34
	db $C3		;[Wait] 4
	db $25		;[Note] 38
	db $C1		;[Wait] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $25		;[Note] 38
				;[Skip delay] 2
	db $28		;[Note] 41
				;[Skip delay] 2
	db $21		;[Note] 34
	db $C3		;[Wait] 4
	db $25		;[Note] 38
	db $C1		;[Wait] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $25		;[Note] 38
				;[Skip delay] 2
	db $28		;[Note] 41
				;[Skip delay] 2
	db $BF		;[End-Of-Track]
.track_15:
	db $C0		;[Wait] 1
	db $22		;[Note] 35
	db $C1		;[Wait] 2
	db $1F		;[Note] 32
	db $C3		;[Wait] 4
	db $26		;[Note] 39
	db $C1		;[Wait] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $26		;[Note] 39
				;[Skip delay] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $1F		;[Note] 32
	db $C3		;[Wait] 4
	db $26		;[Note] 39
	db $C1		;[Wait] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $26		;[Note] 39
				;[Skip delay] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $21		;[Note] 34
	db $C3		;[Wait] 4
	db $25		;[Note] 38
	db $C1		;[Wait] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $25		;[Note] 38
				;[Skip delay] 2
	db $28		;[Note] 41
				;[Skip delay] 2
	db $21		;[Note] 34
	db $C3		;[Wait] 4
	db $25		;[Note] 38
	db $C1		;[Wait] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $25		;[Note] 38
	db $C0		;[Wait] 1
	db $BF		;[End-Of-Track]
.track_16:
	db $0B		;[Note] 12
	db $73		;[Instrument] 4
	db $C3		;[Wait] 4
	db $5F		;[Note] 96
	db $74		;[Instrument] 5
				;[Skip delay] 4
	db $5F		;[Note] 96
	db $C1		;[Wait] 2
	db $0B		;[Note] 12
	db $73		;[Instrument] 4
				;[Skip delay] 2
	db $23		;[Note] 36
	db $78		;[Instrument] 9
	db $C3		;[Wait] 4
	db $5F		;[Note] 96
	db $74		;[Instrument] 5
				;[Skip delay] 4
	db $5F		;[Note] 96
	db $C1		;[Wait] 2
	db $0B		;[Note] 12
	db $73		;[Instrument] 4
				;[Skip delay] 2
	db $0B		;[Note] 12
	db $C3		;[Wait] 4
	db $5F		;[Note] 96
	db $74		;[Instrument] 5
				;[Skip delay] 4
	db $5F		;[Note] 96
	db $C1		;[Wait] 2
	db $0B		;[Note] 12
	db $73		;[Instrument] 4
				;[Skip delay] 2
	db $23		;[Note] 36
	db $78		;[Instrument] 9
	db $C3		;[Wait] 4
	db $5F		;[Note] 96
	db $74		;[Instrument] 5
				;[Skip delay] 4
	db $5F		;[Note] 96
	db $C1		;[Wait] 2
	db $23		;[Note] 36
	db $78		;[Instrument] 9
				;[Skip delay] 2
	db $BF		;[End-Of-Track]
.track_17:
	db $17		;[Note] 24
	db $C5		;[Wait] 6
	db $12		;[Note] 19
	db $C1		;[Wait] 2
	db $17		;[Note] 24
	db $C3		;[Wait] 4
	db $15		;[Note] 22
	db $C2		;[Wait] 3
	db $23		;[Note] 36
	db $68		;[Volume] 8
	db $78		;[Instrument] 9
				;[Skip delay] 3
	db $10		;[Note] 17
	db $6F		;[Volume] 15
	db $70		;[Instrument] 1
	db $C1		;[Wait] 2
	db $15		;[Note] 22
	db $C3		;[Wait] 4
	db $13		;[Note] 20
	db $C5		;[Wait] 6
	db $0E		;[Note] 15
	db $C1		;[Wait] 2
	db $13		;[Note] 20
	db $C3		;[Wait] 4
	db $15		;[Note] 22
	db $C2		;[Wait] 3
	db $23		;[Note] 36
	db $68		;[Volume] 8
	db $78		;[Instrument] 9
	db $C0		;[Wait] 1
	db $19		;[Note] 26
	db $6F		;[Volume] 15
	db $70		;[Instrument] 1
	db $C3		;[Wait] 4
	db $1C		;[Note] 29
				;[Skip delay] 4
	db $BF		;[End-Of-Track]
.track_18:
	db $C0		;[Wait] 1
	db $34		;[Note] 53
	db $6F		;[Volume] 15
	db $C1		;[Wait] 2
	db $36		;[Note] 55
	db $C3		;[Wait] 4
	db $34		;[Note] 53
	db $68		;[Volume] 8
	db $C1		;[Wait] 2
	db $36		;[Note] 55
	db $C3		;[Wait] 4
	db $34		;[Note] 53
	db $65		;[Volume] 5
	db $C1		;[Wait] 2
	db $36		;[Note] 55
	db $C3		;[Wait] 4
	db $34		;[Note] 53
	db $64		;[Volume] 4
	db $C1		;[Wait] 2
	db $36		;[Note] 55
	db $C5		;[Wait] 6
	db $2F		;[Note] 48
	db $6F		;[Volume] 15
	db $CB		;[Wait] 12
	db $23		;[Note] 36
	db $C7		;[Wait] 8
	db $39		;[Note] 58
	db $C0		;[Wait] 1
	db $BF		;[End-Of-Track]
.track_19:
	db $17		;[Note] 24
	db $C1		;[Wait] 2
	db $A7, $77	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $03	;[CMD vibrato] rep
	db $C2		;[Wait] 3
	db $12		;[Note] 19
	db $C1		;[Wait] 2
	db $17		;[Note] 24
	db $C1		;[Wait..] 2
	db $A7, $77	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $15		;[Note] 22
	db $C1		;[Wait] 2
	db $A7, $77	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
	db $C2		;[Wait] 3
	db $10		;[Note] 17
	db $A7, $77	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $15		;[Note] 22
	db $C1		;[Wait] 2
	db $A7, $77	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $13		;[Note] 20
	db $C1		;[Wait] 2
	db $A7, $77	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $03	;[CMD vibrato] rep
	db $C2		;[Wait] 3
	db $0E		;[Note] 15
	db $C1		;[Wait] 2
	db $13		;[Note] 20
	db $C1		;[Wait..] 2
	db $A7, $77	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $15		;[Note] 22
	db $C1		;[Wait] 2
	db $A7, $77	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $19		;[Note] 26
	db $C1		;[Wait] 2
	db $A7, $77	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $1C		;[Note] 29
	db $C1		;[Wait] 2
	db $A7, $77	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $BF		;[End-Of-Track]
.track_20:
	db $3F		;[Note] 64
	db $6D		;[Volume] 13
	db $82		;[Instrument] 19
	db $C7		;[Wait] 8
	db $A7, $67	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $0F	;[CMD vibrato] rep
	db $CC		;[Wait] 13
	db $6C		;[Volume] 12
	db $C0		;[Wait] 1
	db $6B		;[Volume] 11
				;[Skip delay] 1
	db $47		;[Note] 72
	db $6D		;[Volume] 13
	db $81		;[Instrument] 18
	db $C3		;[Wait] 4
	db $A7, $67	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $07	;[CMD vibrato] rep
	db $C4		;[Wait] 5
	db $6C		;[Volume] 12
	db $C0		;[Wait] 1
	db $6B		;[Volume] 11
				;[Skip delay] 1
	db $34		;[Note] 53
	db $6D		;[Volume] 13
	db $82		;[Instrument] 19
	db $C1		;[Wait] 2
	db $3D		;[Note] 62
				;[Skip delay] 2
	db $42		;[Note] 67
				;[Skip delay] 2
	db $3E		;[Note] 63
				;[Skip delay] 2
	db $42		;[Note] 67
				;[Skip delay] 2
	db $47		;[Note] 72
				;[Skip delay] 2
	db $BF		;[End-Of-Track]
.track_21:
	db $36		;[Note] 55
	db $C1		;[Wait] 2
	db $A7, $78	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $34		;[Note] 53
	db $68		;[Volume] 8
	db $C1		;[Wait] 2
	db $36		;[Note] 55
	db $C1		;[Wait..] 2
	db $A7, $78	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $34		;[Note] 53
	db $65		;[Volume] 5
	db $C1		;[Wait] 2
	db $36		;[Note] 55
	db $C1		;[Wait..] 2
	db $A7, $78	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $34		;[Note] 53
	db $64		;[Volume] 4
	db $C1		;[Wait] 2
	db $36		;[Note] 55
	db $C1		;[Wait..] 2
	db $A7, $78	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $03	;[CMD vibrato] rep
	db $C2		;[Wait] 3
	db $2F		;[Note] 48
	db $6F		;[Volume] 15
	db $C1		;[Wait] 2
	db $A7, $78	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $09	;[CMD vibrato] rep
	db $C8		;[Wait] 9
	db $23		;[Note] 36
	db $C1		;[Wait] 2
	db $A7, $78	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $05	;[CMD vibrato] rep
	db $C4		;[Wait] 5
	db $39		;[Note] 58
	db $C1		;[Wait] 2
	db $A7, $78	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $BF		;[End-Of-Track]
.track_22:
	db $23		;[Note] 36
	db $C3		;[Wait] 4
	db $27		;[Note] 40
	db $C1		;[Wait] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $27		;[Note] 40
				;[Skip delay] 2
	db $2A		;[Note] 43
				;[Skip delay] 2
	db $21		;[Note] 34
	db $C3		;[Wait] 4
	db $27		;[Note] 40
	db $C1		;[Wait] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $27		;[Note] 40
				;[Skip delay] 2
	db $2A		;[Note] 43
				;[Skip delay] 2
	db $1F		;[Note] 32
	db $C3		;[Wait] 4
	db $2A		;[Note] 43
	db $C1		;[Wait] 2
	db $2A		;[Note] 43
				;[Skip delay] 2
	db $27		;[Note] 40
				;[Skip delay] 2
	db $27		;[Note] 40
				;[Skip delay] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $25		;[Note] 38
				;[Skip delay] 2
	db $27		;[Note] 40
				;[Skip delay] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $27		;[Note] 40
				;[Skip delay] 2
	db $2A		;[Note] 43
				;[Skip delay] 2
	db $BF		;[End-Of-Track]
.track_23:
	db $C0		;[Wait] 1
	db $28		;[Note] 41
	db $C1		;[Wait] 2
	db $23		;[Note] 36
	db $C3		;[Wait] 4
	db $27		;[Note] 40
	db $C1		;[Wait] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $27		;[Note] 40
				;[Skip delay] 2
	db $2A		;[Note] 43
				;[Skip delay] 2
	db $21		;[Note] 34
	db $C3		;[Wait] 4
	db $27		;[Note] 40
	db $C1		;[Wait] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $27		;[Note] 40
				;[Skip delay] 2
	db $2A		;[Note] 43
				;[Skip delay] 2
	db $1F		;[Note] 32
	db $C3		;[Wait] 4
	db $2A		;[Note] 43
	db $C1		;[Wait] 2
	db $2A		;[Note] 43
				;[Skip delay] 2
	db $27		;[Note] 40
				;[Skip delay] 2
	db $27		;[Note] 40
				;[Skip delay] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $25		;[Note] 38
				;[Skip delay] 2
	db $27		;[Note] 40
				;[Skip delay] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $27		;[Note] 40
	db $C0		;[Wait] 1
	db $BF		;[End-Of-Track]
.track_24:
	db $13		;[Note] 20
	db $C5		;[Wait] 6
	db $0E		;[Note] 15
	db $C1		;[Wait] 2
	db $13		;[Note] 20
	db $C3		;[Wait] 4
	db $13		;[Note] 20
	db $C2		;[Wait] 3
	db $23		;[Note] 36
	db $68		;[Volume] 8
	db $78		;[Instrument] 9
	db $C0		;[Wait] 1
	db $17		;[Note] 24
	db $6F		;[Volume] 15
	db $70		;[Instrument] 1
	db $C3		;[Wait] 4
	db $1A		;[Note] 27
				;[Skip delay] 4
	db $15		;[Note] 22
	db $C5		;[Wait] 6
	db $10		;[Note] 17
	db $C1		;[Wait] 2
	db $15		;[Note] 22
	db $C3		;[Wait] 4
	db $15		;[Note] 22
	db $C2		;[Wait] 3
	db $23		;[Note] 36
	db $68		;[Volume] 8
	db $78		;[Instrument] 9
	db $C0		;[Wait] 1
	db $19		;[Note] 26
	db $6F		;[Volume] 15
	db $70		;[Instrument] 1
	db $C3		;[Wait] 4
	db $1C		;[Note] 29
				;[Skip delay] 4
	db $BF		;[End-Of-Track]
.track_25:
	db $C2		;[Wait] 3
	db $3B		;[Note] 60
	db $C3		;[Wait] 4
	db $39		;[Note] 58
	db $C1		;[Wait] 2
	db $3B		;[Note] 60
	db $C3		;[Wait] 4
	db $3B		;[Note] 60
	db $67		;[Volume] 7
				;[Skip delay] 4
	db $39		;[Note] 58
	db $C1		;[Wait] 2
	db $3B		;[Note] 60
	db $C3		;[Wait] 4
	db $3B		;[Note] 60
	db $6F		;[Volume] 15
				;[Skip delay] 4
	db $39		;[Note] 58
				;[Skip delay] 4
	db $3B		;[Note] 60
	db $C1		;[Wait] 2
	db $39		;[Note] 58
	db $C0		;[Wait] 1
	db $3B		;[Note] 60
	db $C2		;[Wait] 3
	db $39		;[Note] 58
	db $C5		;[Wait] 6
	db $3B		;[Note] 60
	db $67		;[Volume] 7
	db $C3		;[Wait] 4
	db $39		;[Note] 58
	db $C0		;[Wait] 1
	db $BF		;[End-Of-Track]
.track_26:
	db $43		;[Note] 68
	db $6D		;[Volume] 13
	db $82		;[Instrument] 19
	db $C7		;[Wait] 8
	db $A7, $67	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $0F	;[CMD vibrato] rep
	db $CC		;[Wait] 13
	db $6C		;[Volume] 12
	db $C0		;[Wait] 1
	db $6B		;[Volume] 11
				;[Skip delay] 1
	db $40		;[Note] 65
	db $6D		;[Volume] 13
	db $C7		;[Wait] 8
	db $A7, $67	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $0B	;[CMD vibrato] rep
	db $C8		;[Wait] 9
	db $6C		;[Volume] 12
	db $C0		;[Wait] 1
	db $6B		;[Volume] 11
				;[Skip delay] 1
	db $42		;[Note] 67
	db $6D		;[Volume] 13
	db $C1		;[Wait] 2
	db $40		;[Note] 65
				;[Skip delay] 2
	db $BF		;[End-Of-Track]
.track_27:
	db $3B		;[Note] 60
	db $C1		;[Wait] 2
	db $A7, $78	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $39		;[Note] 58
	db $C1		;[Wait] 2
	db $3B		;[Note] 60
	db $C1		;[Wait..] 2
	db $A7, $78	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $3B		;[Note] 60
	db $67		;[Volume] 7
	db $C1		;[Wait] 2
	db $A7, $78	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $39		;[Note] 58
	db $C1		;[Wait] 2
	db $3B		;[Note] 60
	db $C1		;[Wait..] 2
	db $A7, $78	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $3B		;[Note] 60
	db $6F		;[Volume] 15
	db $C1		;[Wait] 2
	db $A7, $78	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $39		;[Note] 58
	db $C1		;[Wait] 2
	db $A7, $78	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $3B		;[Note] 60
	db $C1		;[Wait] 2
	db $39		;[Note] 58
	db $C0		;[Wait] 1
	db $3B		;[Note] 60
	db $C1		;[Wait] 2
	db $A7, $78	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $39		;[Note] 58
	db $C1		;[Wait] 2
	db $A7, $78	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $03	;[CMD vibrato] rep
	db $C2		;[Wait] 3
	db $3B		;[Note] 60
	db $67		;[Volume] 7
	db $C1		;[Wait] 2
	db $A7, $78	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $39		;[Note] 58
	db $C1		;[Wait] 2
	db $39		;[Note] 58
	db $6F		;[Volume] 15
				;[Skip delay] 2
	db $BF		;[End-Of-Track]
.track_28:
	db $1F		;[Note] 32
	db $C3		;[Wait] 4
	db $26		;[Note] 39
	db $C1		;[Wait] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $26		;[Note] 39
				;[Skip delay] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $1F		;[Note] 32
	db $C3		;[Wait] 4
	db $26		;[Note] 39
	db $C1		;[Wait] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $26		;[Note] 39
				;[Skip delay] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $21		;[Note] 34
	db $C3		;[Wait] 4
	db $25		;[Note] 38
	db $C1		;[Wait] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $25		;[Note] 38
				;[Skip delay] 2
	db $28		;[Note] 41
				;[Skip delay] 2
	db $21		;[Note] 34
	db $C3		;[Wait] 4
	db $25		;[Note] 38
	db $C1		;[Wait] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $25		;[Note] 38
				;[Skip delay] 2
	db $28		;[Note] 41
				;[Skip delay] 2
	db $BF		;[End-Of-Track]
.track_29:
	db $C0		;[Wait] 1
	db $2A		;[Note] 43
	db $C1		;[Wait] 2
	db $1F		;[Note] 32
	db $C3		;[Wait] 4
	db $26		;[Note] 39
	db $C1		;[Wait] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $26		;[Note] 39
				;[Skip delay] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $1F		;[Note] 32
	db $C3		;[Wait] 4
	db $26		;[Note] 39
	db $C1		;[Wait] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $26		;[Note] 39
				;[Skip delay] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $21		;[Note] 34
	db $C3		;[Wait] 4
	db $25		;[Note] 38
	db $C1		;[Wait] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $25		;[Note] 38
				;[Skip delay] 2
	db $28		;[Note] 41
				;[Skip delay] 2
	db $21		;[Note] 34
	db $C3		;[Wait] 4
	db $25		;[Note] 38
	db $C1		;[Wait] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $25		;[Note] 38
	db $C0		;[Wait] 1
	db $BF		;[End-Of-Track]
.track_30:
	db $0B		;[Note] 12
	db $73		;[Instrument] 4
	db $C3		;[Wait] 4
	db $5F		;[Note] 96
	db $74		;[Instrument] 5
				;[Skip delay] 4
	db $5F		;[Note] 96
	db $C1		;[Wait] 2
	db $0B		;[Note] 12
	db $73		;[Instrument] 4
				;[Skip delay] 2
	db $23		;[Note] 36
	db $78		;[Instrument] 9
	db $C3		;[Wait] 4
	db $5F		;[Note] 96
	db $74		;[Instrument] 5
				;[Skip delay] 4
	db $5F		;[Note] 96
	db $C1		;[Wait] 2
	db $0B		;[Note] 12
	db $73		;[Instrument] 4
				;[Skip delay] 2
	db $0B		;[Note] 12
	db $C3		;[Wait] 4
	db $5F		;[Note] 96
	db $74		;[Instrument] 5
				;[Skip delay] 4
	db $5F		;[Note] 96
	db $C1		;[Wait] 2
	db $0B		;[Note] 12
	db $73		;[Instrument] 4
				;[Skip delay] 2
	db $23		;[Note] 36
	db $78		;[Instrument] 9
				;[Skip delay] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $5F		;[Note] 96
	db $74		;[Instrument] 5
	db $C3		;[Wait] 4
	db $5F		;[Note] 96
	db $C1		;[Wait] 2
	db $0B		;[Note] 12
	db $73		;[Instrument] 4
				;[Skip delay] 2
	db $BF		;[End-Of-Track]
.track_31:
	db $17		;[Note] 24
	db $C5		;[Wait] 6
	db $12		;[Note] 19
	db $C1		;[Wait] 2
	db $17		;[Note] 24
	db $C3		;[Wait] 4
	db $15		;[Note] 22
	db $C2		;[Wait] 3
	db $23		;[Note] 36
	db $68		;[Volume] 8
	db $78		;[Instrument] 9
				;[Skip delay] 3
	db $10		;[Note] 17
	db $6F		;[Volume] 15
	db $70		;[Instrument] 1
	db $C1		;[Wait] 2
	db $15		;[Note] 22
	db $C3		;[Wait] 4
	db $10		;[Note] 17
	db $C5		;[Wait] 6
	db $0D		;[Note] 14
	db $C1		;[Wait] 2
	db $10		;[Note] 17
	db $C3		;[Wait] 4
	db $15		;[Note] 22
	db $C2		;[Wait] 3
	db $23		;[Note] 36
	db $68		;[Volume] 8
	db $78		;[Instrument] 9
	db $C0		;[Wait] 1
	db $19		;[Note] 26
	db $6F		;[Volume] 15
	db $70		;[Instrument] 1
				;[Skip delay] 1
	db $23		;[Note] 36
	db $68		;[Volume] 8
	db $78		;[Instrument] 9
	db $C2		;[Wait] 3
	db $1C		;[Note] 29
	db $6F		;[Volume] 15
	db $70		;[Instrument] 1
	db $C3		;[Wait] 4
	db $BF		;[End-Of-Track]
.track_32:
	db $C1		;[Wait] 2
	db $39		;[Note] 58
	db $6F		;[Volume] 15
				;[Skip delay] 2
	db $3E		;[Note] 63
				;[Skip delay] 2
	db $3D		;[Note] 62
				;[Skip delay] 2
	db $3B		;[Note] 60
				;[Skip delay] 2
	db $39		;[Note] 58
				;[Skip delay] 2
	db $3B		;[Note] 60
	db $C3		;[Wait] 4
	db $3E		;[Note] 63
	db $67		;[Volume] 7
	db $C1		;[Wait] 2
	db $3D		;[Note] 62
				;[Skip delay] 2
	db $3B		;[Note] 60
				;[Skip delay] 2
	db $39		;[Note] 58
				;[Skip delay] 2
	db $3B		;[Note] 60
	db $C3		;[Wait] 4
	db $3E		;[Note] 63
	db $64		;[Volume] 4
	db $C1		;[Wait] 2
	db $3D		;[Note] 62
				;[Skip delay] 2
	db $3B		;[Note] 60
				;[Skip delay] 2
	db $39		;[Note] 58
				;[Skip delay] 2
	db $3B		;[Note] 60
	db $CB		;[Wait] 12
	db $BF		;[End-Of-Track]
.track_33:
	db $17		;[Note] 24
	db $C1		;[Wait] 2
	db $A7, $77	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $03	;[CMD vibrato] rep
	db $C2		;[Wait] 3
	db $12		;[Note] 19
	db $C1		;[Wait] 2
	db $17		;[Note] 24
	db $C1		;[Wait..] 2
	db $A7, $77	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $15		;[Note] 22
	db $C1		;[Wait] 2
	db $A7, $77	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
	db $C2		;[Wait] 3
	db $10		;[Note] 17
	db $A7, $77	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $15		;[Note] 22
	db $C1		;[Wait] 2
	db $A7, $77	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $10		;[Note] 17
	db $C1		;[Wait] 2
	db $A7, $77	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $03	;[CMD vibrato] rep
	db $C2		;[Wait] 3
	db $0D		;[Note] 14
	db $C1		;[Wait] 2
	db $10		;[Note] 17
	db $C1		;[Wait..] 2
	db $A7, $77	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $15		;[Note] 22
	db $C1		;[Wait] 2
	db $A7, $77	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $19		;[Note] 26
	db $C1		;[Wait] 2
	db $A7, $77	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $1C		;[Note] 29
	db $C1		;[Wait] 2
	db $A7, $77	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $BF		;[End-Of-Track]
.track_34:
	db $42		;[Note] 67
	db $6D		;[Volume] 13
	db $82		;[Instrument] 19
	db $CF		;[Wait] 16
	db $A7, $67	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $07	;[CMD vibrato] rep
	db $C4		;[Wait] 5
	db $6C		;[Volume] 12
	db $C0		;[Wait] 1
	db $6B		;[Volume] 11
				;[Skip delay] 1
	db $3B		;[Note] 60
	db $6D		;[Volume] 13
	db $C7		;[Wait] 8
	db $A7, $67	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $03	;[CMD vibrato] rep
				;[Skip delay] 1
	db $6C		;[Volume] 12
				;[Skip delay] 1
	db $6B		;[Volume] 11
				;[Skip delay] 1
	db $3D		;[Note] 62
	db $6D		;[Volume] 13
	db $C3		;[Wait] 4
	db $A7, $67	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $07	;[CMD vibrato] rep
	db $C4		;[Wait] 5
	db $6C		;[Volume] 12
	db $C0		;[Wait] 1
	db $6B		;[Volume] 11
				;[Skip delay] 1
	db $BF		;[End-Of-Track]
.track_35:
	db $3E		;[Note] 63
	db $C1		;[Wait] 2
	db $3D		;[Note] 62
				;[Skip delay] 2
	db $3B		;[Note] 60
				;[Skip delay] 2
	db $39		;[Note] 58
				;[Skip delay] 2
	db $3B		;[Note] 60
	db $C1		;[Wait..] 2
	db $A7, $78	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $3E		;[Note] 63
	db $67		;[Volume] 7
	db $C1		;[Wait] 2
	db $3D		;[Note] 62
				;[Skip delay] 2
	db $3B		;[Note] 60
				;[Skip delay] 2
	db $39		;[Note] 58
				;[Skip delay] 2
	db $3B		;[Note] 60
	db $C1		;[Wait..] 2
	db $A7, $78	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $01	;[CMD vibrato] rep
				;[Skip delay] 1
	db $3E		;[Note] 63
	db $64		;[Volume] 4
	db $C1		;[Wait] 2
	db $3D		;[Note] 62
				;[Skip delay] 2
	db $3B		;[Note] 60
				;[Skip delay] 2
	db $39		;[Note] 58
				;[Skip delay] 2
	db $3B		;[Note] 60
	db $C1		;[Wait..] 2
	db $A7, $78	;[CMD vibrato]
	db $C0		;[Wait] 1
	db $B1, $0B	;[CMD vibrato] rep
	db $CA		;[Wait] 11
	db $39		;[Note] 58
	db $6F		;[Volume] 15
	db $C1		;[Wait] 2
	db $BF		;[End-Of-Track]
.track_36:
	db $23		;[Note] 36
	db $C3		;[Wait] 4
	db $27		;[Note] 40
	db $C1		;[Wait] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $27		;[Note] 40
				;[Skip delay] 2
	db $2A		;[Note] 43
				;[Skip delay] 2
	db $21		;[Note] 34
	db $C3		;[Wait] 4
	db $27		;[Note] 40
	db $C1		;[Wait] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $27		;[Note] 40
				;[Skip delay] 2
	db $2A		;[Note] 43
				;[Skip delay] 2
	db $2F		;[Note] 48
				;[Skip delay] 2
	db $2F		;[Note] 48
				;[Skip delay] 2
	db $2A		;[Note] 43
				;[Skip delay] 2
	db $2A		;[Note] 43
				;[Skip delay] 2
	db $27		;[Note] 40
				;[Skip delay] 2
	db $27		;[Note] 40
				;[Skip delay] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $25		;[Note] 38
				;[Skip delay] 2
	db $27		;[Note] 40
				;[Skip delay] 2
	db $28		;[Note] 41
				;[Skip delay] 2
	db $2A		;[Note] 43
				;[Skip delay] 2
	db $2E		;[Note] 47
				;[Skip delay] 2
	db $BF		;[End-Of-Track]
.track_37:
	db $C0		;[Wait] 1
	db $28		;[Note] 41
	db $C1		;[Wait] 2
	db $23		;[Note] 36
	db $C3		;[Wait] 4
	db $27		;[Note] 40
	db $C1		;[Wait] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $27		;[Note] 40
				;[Skip delay] 2
	db $2A		;[Note] 43
				;[Skip delay] 2
	db $21		;[Note] 34
	db $C3		;[Wait] 4
	db $27		;[Note] 40
	db $C1		;[Wait] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $27		;[Note] 40
				;[Skip delay] 2
	db $2A		;[Note] 43
				;[Skip delay] 2
	db $2F		;[Note] 48
				;[Skip delay] 2
	db $2F		;[Note] 48
				;[Skip delay] 2
	db $2A		;[Note] 43
				;[Skip delay] 2
	db $2A		;[Note] 43
				;[Skip delay] 2
	db $27		;[Note] 40
				;[Skip delay] 2
	db $27		;[Note] 40
				;[Skip delay] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $25		;[Note] 38
				;[Skip delay] 2
	db $27		;[Note] 40
				;[Skip delay] 2
	db $28		;[Note] 41
				;[Skip delay] 2
	db $2A		;[Note] 43
	db $C0		;[Wait] 1
	db $BF		;[End-Of-Track]
.track_38:
	db $C0		;[Wait] 1
	db $2E		;[Note] 47
	db $C1		;[Wait] 2
	db $1F		;[Note] 32
	db $C3		;[Wait] 4
	db $26		;[Note] 39
	db $C1		;[Wait] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $26		;[Note] 39
				;[Skip delay] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $1F		;[Note] 32
	db $C3		;[Wait] 4
	db $26		;[Note] 39
	db $C1		;[Wait] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $26		;[Note] 39
				;[Skip delay] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $21		;[Note] 34
	db $C3		;[Wait] 4
	db $25		;[Note] 38
	db $C1		;[Wait] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $25		;[Note] 38
				;[Skip delay] 2
	db $28		;[Note] 41
				;[Skip delay] 2
	db $21		;[Note] 34
	db $C3		;[Wait] 4
	db $25		;[Note] 38
	db $C1		;[Wait] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $25		;[Note] 38
	db $C0		;[Wait] 1
	db $BF		;[End-Of-Track]
.track_39:
	db $BF		;[End-Of-Track]
; [ Song sub-track data ]
