; Compiled using tt_compile.exe V0.3 [12-04-2015]
; Copyright 2015 Richard Cornelisse

; Song: Green Gravity Guy - Main Theme  
; By:   John Hassink, december 2016     

;	org $c000

; [ Song start data ]
	db $0A				; Initial song speed.
	dw .waveform_start 		; Start of the waveform data.
	dw .instrument_start 		; Start of the instrument data.

; [ Song order pointer list ]
		dw .track_0,.track_1,.track_2,.track_3,.track_4,.track_5,.track_6,.track_7		; Sequence step 0 /pattern 0
.restart:
		dw .track_8,.track_9,.track_10,.track_11,.track_12,.track_13,.track_14,.track_7		; Sequence step 1 /pattern 1
		dw .track_15,.track_16,.track_17,.track_16,.track_18,.track_19,.track_20,.track_7		; Sequence step 2 /pattern 2
		dw .track_21,.track_22,.track_23,.track_22,.track_24,.track_19,.track_25,.track_7		; Sequence step 3 /pattern 3
		dw .track_0,.track_1,.track_26,.track_3,.track_27,.track_5,.track_28,.track_7		; Sequence step 4 /pattern 4
		dw 0x0000, .restart			; End of sequence delimiter + restart address.

.waveform_start:
	db $80,$B0,$C0,$10,$1A,$2A,$2C,$1A,$00,$E0,$D0,$E0,$22,$53,$70,$75,$70,$31,$EA,$80,$88,$8A,$8C,$8E,$00,$7F,$75,$73,$62,$00,$C0,$90	; Waveform 0(was 1)
	db $AA,$AA,$AA,$AA,$EE,$EE,$EE,$EE,$EE,$FF,$FF,$FF,$FF,$CC,$CC,$CC,$CC,$C5,$55,$55,$55,$77,$77,$77,$77,$88,$88,$88,$88,$88,$88,$88	; Waveform 1(was 2)
	db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; Waveform 2(was 31)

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
.ins_1:						;                 
		db 8					; Waveform (was 2)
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
		db $11,$06
		db $11,$05
.rst_i1:
		db $1B,$FF
		dw .rst_i1
.ins_2:						;                 
.ins_3:						;                 
.ins_4:						;                 
		db 8					; Waveform (was 2)
		db $11,$0F
.rst_i4:
		db $89,$00
		dw .rst_i4
.ins_5:						;                 
		db 8					; Waveform (was 2)
		db $91,$0E
		db $91,$08
.rst_i5:
		db $99,$00
		dw .rst_i5
.ins_6:						;                 
.ins_7:						;                 
.ins_8:						; Ride Cymbal     
.ins_9:						;                 
		db 8					; Waveform (was 2)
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
.ins_10:						;                 
		db 8					; Waveform (was 2)
		db $75,$0C,$07,$2F,$00
		db $15,$0B,$2F,$00
.rst_i10:
		db $15,$0A,$2F,$00
		db $5F,$FF,$FF,$2F,$00
		dw .rst_i10
.ins_11:						;                 
		db 8					; Waveform (was 2)
		db $75,$0E,$07,$2F,$00
		db $15,$0D,$2F,$00
.rst_i11:
		db $15,$0C,$2F,$00
		db $5F,$FF,$FF,$2F,$00
		dw .rst_i11
.ins_12:						;                 
.ins_13:						;                 
.ins_14:						;                 
.ins_15:						;                 
.ins_16:						;                 
		db 0					; Waveform (was 1)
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
		db $11,$06
		db $11,$05
.rst_i16:
		db $1B,$FF
		dw .rst_i16
.ins_17:						;                 
		db 8					; Waveform (was 2)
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
		db $11,$06
		db $11,$05
.rst_i17:
		db $1B,$FF
		dw .rst_i17
.ins_18:						;                 
		db 8					; Waveform (was 2)
		db $11,$0B
		db $11,$0B
		db $11,$0B
		db $11,$0A
		db $11,$0A
		db $11,$0A
		db $11,$0A
		db $11,$09
		db $11,$09
.rst_i18:
		db $11,$08
		db $11,$08
		db $11,$08
		db $11,$08
		db $11,$08
		db $11,$08
		db $19,$08
		dw .rst_i18
.ins_19:						;                 
		db 8					; Waveform (was 2)
.rst_i19:
		db $15,$08,$01,$00
		db $15,$08,$02,$00
		db $15,$08,$FE,$FF
		db $15,$08,$FF,$FF
		db $15,$08,$FF,$FF
		db $15,$08,$FE,$FF
		db $15,$08,$02,$00
		db $1D,$08,$01,$00
		dw .rst_i19

; [ Song track data ]
.track_0:
	db $09		;[Note] 10
	db $6F		;[Volume] 15
	db $73		;[Instrument] 4
	db $C3		;[Wait] 4
	db $5F		;[Note] 96
	db $74		;[Instrument] 5
				;[Skip delay] 4
	db $21		;[Note] 34
	db $78		;[Instrument] 9
				;[Skip delay] 4
	db $5F		;[Note] 96
	db $74		;[Instrument] 5
				;[Skip delay] 4
	db $09		;[Note] 10
	db $73		;[Instrument] 4
				;[Skip delay] 4
	db $5F		;[Note] 96
	db $74		;[Instrument] 5
				;[Skip delay] 4
	db $21		;[Note] 34
	db $78		;[Instrument] 9
				;[Skip delay] 4
	db $5F		;[Note] 96
	db $74		;[Instrument] 5
				;[Skip delay] 4
	db $09		;[Note] 10
	db $73		;[Instrument] 4
				;[Skip delay] 4
	db $5F		;[Note] 96
	db $74		;[Instrument] 5
				;[Skip delay] 4
	db $21		;[Note] 34
	db $78		;[Instrument] 9
				;[Skip delay] 4
	db $5F		;[Note] 96
	db $74		;[Instrument] 5
				;[Skip delay] 4
	db $21		;[Note] 34
	db $79		;[Instrument] 10
	db $C1		;[Wait] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $1F		;[Note] 32
				;[Skip delay] 2
	db $1F		;[Note] 32
				;[Skip delay] 2
	db $1D		;[Note] 30
				;[Skip delay] 2
	db $1D		;[Note] 30
				;[Skip delay] 2
	db $1C		;[Note] 29
				;[Skip delay] 2
	db $1F		;[Note] 32
				;[Skip delay] 2
	db $BF		;[End-Of-Track]
.track_1:
	db $15		;[Note] 22
	db $6F		;[Volume] 15
	db $70		;[Instrument] 1
	db $C1		;[Wait] 2
	db $15		;[Note] 22
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $15		;[Note] 22
	db $C1		;[Wait] 2
	db $15		;[Note] 22
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $11		;[Note] 18
	db $C1		;[Wait] 2
	db $11		;[Note] 18
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $18		;[Note] 25
	db $C1		;[Wait] 2
	db $13		;[Note] 20
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $15		;[Note] 22
	db $C1		;[Wait] 2
	db $15		;[Note] 22
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $15		;[Note] 22
	db $C1		;[Wait] 2
	db $15		;[Note] 22
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $13		;[Note] 20
	db $C1		;[Wait] 2
	db $10		;[Note] 17
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $0E		;[Note] 15
	db $C1		;[Wait] 2
	db $0C		;[Note] 13
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $15		;[Note] 22
	db $C1		;[Wait] 2
	db $15		;[Note] 22
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $15		;[Note] 22
	db $C1		;[Wait] 2
	db $15		;[Note] 22
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $11		;[Note] 18
	db $C1		;[Wait] 2
	db $11		;[Note] 18
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $18		;[Note] 25
	db $C1		;[Wait] 2
	db $13		;[Note] 20
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $15		;[Note] 22
	db $C1		;[Wait] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $15		;[Note] 22
				;[Skip delay] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $10		;[Note] 17
				;[Skip delay] 2
	db $1C		;[Note] 29
				;[Skip delay] 2
	db $BF		;[End-Of-Track]
.track_2:
	db $60		;[Note] 97
	db $6D		;[Volume] 13
	db $81		;[Instrument] 18
	db $A1, $02	; note delay
	db $C2		;[Wait] 3
	db $1C		;[Note] 29
	db $C3		;[Wait] 4
	db $1C		;[Note] 29
	db $82		;[Instrument] 19
	db $C2		;[Wait] 3
	db $69		;[Volume] 9
	db $C0		;[Wait] 1
	db $26		;[Note] 39
	db $6D		;[Volume] 13
	db $80		;[Instrument] 17
	db $C1		;[Wait] 2
	db $24		;[Note] 37
				;[Skip delay] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $21		;[Note] 34
	db $67		;[Volume] 7
				;[Skip delay] 2
	db $1C		;[Note] 29
	db $6D		;[Volume] 13
	db $81		;[Instrument] 18
	db $C3		;[Wait] 4
	db $1C		;[Note] 29
	db $82		;[Instrument] 19
	db $C2		;[Wait] 3
	db $69		;[Volume] 9
	db $C0		;[Wait] 1
	db $23		;[Note] 36
	db $6D		;[Volume] 13
	db $80		;[Instrument] 17
	db $C1		;[Wait] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $1F		;[Note] 32
				;[Skip delay] 2
	db $1C		;[Note] 29
	db $C0		;[Wait] 1
	db $1D		;[Note] 30
				;[Skip delay] 1
	db $1C		;[Note] 29
	db $81		;[Instrument] 18
	db $C3		;[Wait] 4
	db $1C		;[Note] 29
	db $82		;[Instrument] 19
	db $C2		;[Wait] 3
	db $69		;[Volume] 9
	db $C0		;[Wait] 1
	db $2B		;[Note] 44
	db $6D		;[Volume] 13
	db $80		;[Instrument] 17
	db $C1		;[Wait] 2
	db $28		;[Note] 41
				;[Skip delay] 2
	db $26		;[Note] 39
				;[Skip delay] 2
	db $24		;[Note] 37
				;[Skip delay] 2
	db $21		;[Note] 34
	db $6C		;[Volume] 12
	db $79		;[Instrument] 10
				;[Skip delay] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $1F		;[Note] 32
				;[Skip delay] 2
	db $1F		;[Note] 32
				;[Skip delay] 2
	db $1D		;[Note] 30
				;[Skip delay] 2
	db $1D		;[Note] 30
				;[Skip delay] 2
	db $1C		;[Note] 29
	db $C0		;[Wait] 1
	db $BF		;[End-Of-Track]
.track_3:
	db $15		;[Note] 22
	db $6F		;[Volume] 15
	db $7F		;[Instrument] 16
	db $C1		;[Wait] 2
	db $15		;[Note] 22
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $15		;[Note] 22
	db $C1		;[Wait] 2
	db $15		;[Note] 22
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $11		;[Note] 18
	db $C1		;[Wait] 2
	db $11		;[Note] 18
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $18		;[Note] 25
	db $C1		;[Wait] 2
	db $13		;[Note] 20
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $15		;[Note] 22
	db $C1		;[Wait] 2
	db $15		;[Note] 22
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $15		;[Note] 22
	db $C1		;[Wait] 2
	db $15		;[Note] 22
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $13		;[Note] 20
	db $C1		;[Wait] 2
	db $10		;[Note] 17
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $0E		;[Note] 15
	db $C1		;[Wait] 2
	db $0C		;[Note] 13
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $15		;[Note] 22
	db $C1		;[Wait] 2
	db $15		;[Note] 22
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $15		;[Note] 22
	db $C1		;[Wait] 2
	db $15		;[Note] 22
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $11		;[Note] 18
	db $C1		;[Wait] 2
	db $11		;[Note] 18
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $18		;[Note] 25
	db $C1		;[Wait] 2
	db $13		;[Note] 20
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $15		;[Note] 22
	db $C1		;[Wait] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $15		;[Note] 22
				;[Skip delay] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $10		;[Note] 17
				;[Skip delay] 2
	db $1C		;[Note] 29
				;[Skip delay] 2
	db $BF		;[End-Of-Track]
.track_4:
	db $1C		;[Note] 29
	db $6F		;[Volume] 15
	db $81		;[Instrument] 18
	db $C3		;[Wait] 4
	db $1C		;[Note] 29
	db $82		;[Instrument] 19
	db $C2		;[Wait] 3
	db $6B		;[Volume] 11
	db $C0		;[Wait] 1
	db $26		;[Note] 39
	db $6F		;[Volume] 15
	db $80		;[Instrument] 17
	db $C1		;[Wait] 2
	db $24		;[Note] 37
				;[Skip delay] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $21		;[Note] 34
	db $69		;[Volume] 9
				;[Skip delay] 2
	db $1C		;[Note] 29
	db $6F		;[Volume] 15
	db $81		;[Instrument] 18
	db $C3		;[Wait] 4
	db $1C		;[Note] 29
	db $82		;[Instrument] 19
	db $C2		;[Wait] 3
	db $6B		;[Volume] 11
	db $C0		;[Wait] 1
	db $23		;[Note] 36
	db $6F		;[Volume] 15
	db $80		;[Instrument] 17
	db $C1		;[Wait] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $1F		;[Note] 32
				;[Skip delay] 2
	db $1C		;[Note] 29
	db $C0		;[Wait] 1
	db $1D		;[Note] 30
				;[Skip delay] 1
	db $1C		;[Note] 29
	db $81		;[Instrument] 18
	db $C3		;[Wait] 4
	db $1C		;[Note] 29
	db $82		;[Instrument] 19
	db $C2		;[Wait] 3
	db $6B		;[Volume] 11
	db $C0		;[Wait] 1
	db $2B		;[Note] 44
	db $6F		;[Volume] 15
	db $80		;[Instrument] 17
	db $C1		;[Wait] 2
	db $28		;[Note] 41
				;[Skip delay] 2
	db $26		;[Note] 39
				;[Skip delay] 2
	db $24		;[Note] 37
				;[Skip delay] 2
	db $21		;[Note] 34
	db $6E		;[Volume] 14
	db $79		;[Instrument] 10
				;[Skip delay] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $1F		;[Note] 32
				;[Skip delay] 2
	db $1F		;[Note] 32
				;[Skip delay] 2
	db $1D		;[Note] 30
				;[Skip delay] 2
	db $1D		;[Note] 30
				;[Skip delay] 2
	db $1C		;[Note] 29
				;[Skip delay] 2
	db $1F		;[Note] 32
				;[Skip delay] 2
	db $BF		;[End-Of-Track]
.track_5:
	db $34		;[Note] 53
	db $6F		;[Volume] 15
	db $80		;[Instrument] 17
	db $C2		;[Wait] 3
	db $60		;[Note] 97
	db $C0		;[Wait] 1
	db $37		;[Note] 56
	db $C2		;[Wait] 3
	db $60		;[Note] 97
	db $C0		;[Wait] 1
	db $35		;[Note] 54
	db $C1		;[Wait] 2
	db $34		;[Note] 53
				;[Skip delay] 2
	db $32		;[Note] 51
	db $C2		;[Wait] 3
	db $60		;[Note] 97
	db $C0		;[Wait] 1
	db $30		;[Note] 49
	db $C2		;[Wait] 3
	db $60		;[Note] 97
	db $C0		;[Wait] 1
	db $34		;[Note] 53
	db $C2		;[Wait] 3
	db $60		;[Note] 97
	db $C0		;[Wait] 1
	db $32		;[Note] 51
	db $C1		;[Wait] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $2F		;[Note] 48
	db $C2		;[Wait] 3
	db $60		;[Note] 97
	db $C0		;[Wait] 1
	db $2D		;[Note] 46
	db $C2		;[Wait] 3
	db $60		;[Note] 97
	db $C0		;[Wait] 1
	db $30		;[Note] 49
	db $C2		;[Wait] 3
	db $60		;[Note] 97
	db $C0		;[Wait] 1
	db $2F		;[Note] 48
	db $C1		;[Wait] 2
	db $2D		;[Note] 46
				;[Skip delay] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $28		;[Note] 41
				;[Skip delay] 2
	db $2D		;[Note] 46
	db $C7		;[Wait] 8
	db $30		;[Note] 49
	db $C3		;[Wait] 4
	db $32		;[Note] 51
				;[Skip delay] 4
	db $BF		;[End-Of-Track]
.track_6:
	db $60		;[Note] 97
	db $69		;[Volume] 9
	db $80		;[Instrument] 17
	db $A1, $02	; note delay
	db $C2		;[Wait] 3
	db $34		;[Note] 53
				;[Skip delay] 3
	db $60		;[Note] 97
	db $C0		;[Wait] 1
	db $37		;[Note] 56
	db $C2		;[Wait] 3
	db $60		;[Note] 97
	db $C0		;[Wait] 1
	db $35		;[Note] 54
	db $C1		;[Wait] 2
	db $34		;[Note] 53
				;[Skip delay] 2
	db $32		;[Note] 51
	db $C2		;[Wait] 3
	db $60		;[Note] 97
	db $C0		;[Wait] 1
	db $30		;[Note] 49
	db $C2		;[Wait] 3
	db $60		;[Note] 97
	db $C0		;[Wait] 1
	db $34		;[Note] 53
	db $C2		;[Wait] 3
	db $60		;[Note] 97
	db $C0		;[Wait] 1
	db $32		;[Note] 51
	db $C1		;[Wait] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $2F		;[Note] 48
	db $C2		;[Wait] 3
	db $60		;[Note] 97
	db $C0		;[Wait] 1
	db $2D		;[Note] 46
	db $C2		;[Wait] 3
	db $60		;[Note] 97
	db $C0		;[Wait] 1
	db $30		;[Note] 49
	db $C2		;[Wait] 3
	db $60		;[Note] 97
	db $C0		;[Wait] 1
	db $2F		;[Note] 48
	db $C1		;[Wait] 2
	db $2D		;[Note] 46
				;[Skip delay] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $28		;[Note] 41
				;[Skip delay] 2
	db $2D		;[Note] 46
	db $C7		;[Wait] 8
	db $30		;[Note] 49
	db $C3		;[Wait] 4
	db $32		;[Note] 51
	db $C0		;[Wait] 1
	db $BF		;[End-Of-Track]
.track_7:
	db $FF		;[Wait] 64
	db $BF		;[End-Of-Track]
.track_8:
	db $09		;[Note] 10
	db $73		;[Instrument] 4
	db $C1		;[Wait] 2
	db $09		;[Note] 10
				;[Skip delay] 2
	db $5F		;[Note] 96
	db $74		;[Instrument] 5
	db $C3		;[Wait] 4
	db $21		;[Note] 34
	db $78		;[Instrument] 9
				;[Skip delay] 4
	db $5F		;[Note] 96
	db $74		;[Instrument] 5
				;[Skip delay] 4
	db $09		;[Note] 10
	db $73		;[Instrument] 4
				;[Skip delay] 4
	db $5F		;[Note] 96
	db $74		;[Instrument] 5
				;[Skip delay] 4
	db $21		;[Note] 34
	db $78		;[Instrument] 9
				;[Skip delay] 4
	db $5F		;[Note] 96
	db $74		;[Instrument] 5
				;[Skip delay] 4
	db $09		;[Note] 10
	db $73		;[Instrument] 4
	db $C1		;[Wait] 2
	db $09		;[Note] 10
				;[Skip delay] 2
	db $5F		;[Note] 96
	db $74		;[Instrument] 5
	db $C3		;[Wait] 4
	db $21		;[Note] 34
	db $78		;[Instrument] 9
				;[Skip delay] 4
	db $5F		;[Note] 96
	db $74		;[Instrument] 5
				;[Skip delay] 4
	db $09		;[Note] 10
	db $73		;[Instrument] 4
	db $C1		;[Wait] 2
	db $5F		;[Note] 96
	db $74		;[Instrument] 5
				;[Skip delay] 2
	db $5F		;[Note] 96
				;[Skip delay] 2
	db $09		;[Note] 10
	db $73		;[Instrument] 4
				;[Skip delay] 2
	db $21		;[Note] 34
	db $78		;[Instrument] 9
				;[Skip delay] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $09		;[Note] 10
	db $73		;[Instrument] 4
				;[Skip delay] 2
	db $21		;[Note] 34
	db $78		;[Instrument] 9
				;[Skip delay] 2
	db $BF		;[End-Of-Track]
.track_9:
	db $11		;[Note] 18
	db $70		;[Instrument] 1
	db $C1		;[Wait] 2
	db $11		;[Note] 18
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $11		;[Note] 18
	db $C1		;[Wait] 2
	db $11		;[Note] 18
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $0E		;[Note] 15
	db $C1		;[Wait] 2
	db $0E		;[Note] 15
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $15		;[Note] 22
	db $C1		;[Wait] 2
	db $15		;[Note] 22
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $11		;[Note] 18
	db $C1		;[Wait] 2
	db $11		;[Note] 18
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $11		;[Note] 18
	db $C1		;[Wait] 2
	db $11		;[Note] 18
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $13		;[Note] 20
	db $C1		;[Wait] 2
	db $15		;[Note] 22
				;[Skip delay] 2
	db $17		;[Note] 24
				;[Skip delay] 2
	db $18		;[Note] 25
				;[Skip delay] 2
	db $11		;[Note] 18
				;[Skip delay] 2
	db $11		;[Note] 18
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $11		;[Note] 18
	db $C1		;[Wait] 2
	db $11		;[Note] 18
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $0E		;[Note] 15
	db $C1		;[Wait] 2
	db $0E		;[Note] 15
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $15		;[Note] 22
	db $C1		;[Wait] 2
	db $15		;[Note] 22
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $11		;[Note] 18
	db $C1		;[Wait] 2
	db $1D		;[Note] 30
				;[Skip delay] 2
	db $1D		;[Note] 30
				;[Skip delay] 2
	db $11		;[Note] 18
				;[Skip delay] 2
	db $1D		;[Note] 30
				;[Skip delay] 2
	db $1D		;[Note] 30
				;[Skip delay] 2
	db $13		;[Note] 20
				;[Skip delay] 2
	db $1F		;[Note] 32
				;[Skip delay] 2
	db $BF		;[End-Of-Track]
.track_10:
	db $C0		;[Wait] 1
	db $1F		;[Note] 32
	db $C1		;[Wait] 2
	db $18		;[Note] 25
	db $6D		;[Volume] 13
	db $81		;[Instrument] 18
	db $C3		;[Wait] 4
	db $18		;[Note] 25
	db $82		;[Instrument] 19
	db $C2		;[Wait] 3
	db $69		;[Volume] 9
	db $C0		;[Wait] 1
	db $39		;[Note] 58
	db $6D		;[Volume] 13
	db $80		;[Instrument] 17
	db $C1		;[Wait] 2
	db $37		;[Note] 56
				;[Skip delay] 2
	db $35		;[Note] 54
				;[Skip delay] 2
	db $1A		;[Note] 27
	db $81		;[Instrument] 18
				;[Skip delay] 2
	db $18		;[Note] 25
	db $C3		;[Wait] 4
	db $18		;[Note] 25
	db $82		;[Instrument] 19
	db $C2		;[Wait] 3
	db $69		;[Volume] 9
	db $C0		;[Wait] 1
	db $2F		;[Note] 48
	db $6D		;[Volume] 13
	db $80		;[Instrument] 17
	db $C1		;[Wait] 2
	db $2D		;[Note] 46
				;[Skip delay] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $17		;[Note] 24
	db $81		;[Instrument] 18
				;[Skip delay] 2
	db $18		;[Note] 25
	db $C3		;[Wait] 4
	db $18		;[Note] 25
	db $82		;[Instrument] 19
	db $C2		;[Wait] 3
	db $69		;[Volume] 9
	db $C0		;[Wait] 1
	db $32		;[Note] 51
	db $6D		;[Volume] 13
	db $80		;[Instrument] 17
	db $C1		;[Wait] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $2F		;[Note] 48
				;[Skip delay] 2
	db $18		;[Note] 25
	db $81		;[Instrument] 18
	db $C0		;[Wait] 1
	db $1A		;[Note] 27
				;[Skip delay] 1
	db $18		;[Note] 25
	db $C3		;[Wait] 4
	db $18		;[Note] 25
	db $82		;[Instrument] 19
	db $C0		;[Wait] 1
	db $69		;[Volume] 9
				;[Skip delay] 1
	db $18		;[Note] 25
	db $6D		;[Volume] 13
	db $81		;[Instrument] 18
	db $C3		;[Wait] 4
	db $18		;[Note] 25
	db $C1		;[Wait] 2
	db $1A		;[Note] 27
	db $C0		;[Wait] 1
	db $BF		;[End-Of-Track]
.track_11:
	db $11		;[Note] 18
	db $C1		;[Wait] 2
	db $11		;[Note] 18
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $11		;[Note] 18
	db $C1		;[Wait] 2
	db $11		;[Note] 18
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $0E		;[Note] 15
	db $C1		;[Wait] 2
	db $0E		;[Note] 15
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $15		;[Note] 22
	db $C1		;[Wait] 2
	db $15		;[Note] 22
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $11		;[Note] 18
	db $C1		;[Wait] 2
	db $11		;[Note] 18
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $11		;[Note] 18
	db $C1		;[Wait] 2
	db $11		;[Note] 18
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $13		;[Note] 20
	db $C1		;[Wait] 2
	db $15		;[Note] 22
				;[Skip delay] 2
	db $17		;[Note] 24
				;[Skip delay] 2
	db $18		;[Note] 25
				;[Skip delay] 2
	db $11		;[Note] 18
				;[Skip delay] 2
	db $11		;[Note] 18
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $11		;[Note] 18
	db $C1		;[Wait] 2
	db $11		;[Note] 18
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $0E		;[Note] 15
	db $C1		;[Wait] 2
	db $0E		;[Note] 15
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $15		;[Note] 22
	db $C1		;[Wait] 2
	db $15		;[Note] 22
	db $C0		;[Wait] 1
	db $60		;[Note] 97
				;[Skip delay] 1
	db $11		;[Note] 18
	db $C1		;[Wait] 2
	db $1D		;[Note] 30
				;[Skip delay] 2
	db $1D		;[Note] 30
				;[Skip delay] 2
	db $11		;[Note] 18
				;[Skip delay] 2
	db $1D		;[Note] 30
				;[Skip delay] 2
	db $1D		;[Note] 30
				;[Skip delay] 2
	db $13		;[Note] 20
				;[Skip delay] 2
	db $1F		;[Note] 32
				;[Skip delay] 2
	db $BF		;[End-Of-Track]
.track_12:
	db $18		;[Note] 25
	db $6F		;[Volume] 15
	db $81		;[Instrument] 18
	db $C3		;[Wait] 4
	db $18		;[Note] 25
	db $82		;[Instrument] 19
	db $C2		;[Wait] 3
	db $6B		;[Volume] 11
	db $C0		;[Wait] 1
	db $39		;[Note] 58
	db $6F		;[Volume] 15
	db $80		;[Instrument] 17
	db $C1		;[Wait] 2
	db $37		;[Note] 56
				;[Skip delay] 2
	db $35		;[Note] 54
				;[Skip delay] 2
	db $1A		;[Note] 27
	db $81		;[Instrument] 18
				;[Skip delay] 2
	db $18		;[Note] 25
	db $C3		;[Wait] 4
	db $18		;[Note] 25
	db $82		;[Instrument] 19
	db $C2		;[Wait] 3
	db $6B		;[Volume] 11
	db $C0		;[Wait] 1
	db $2F		;[Note] 48
	db $6F		;[Volume] 15
	db $80		;[Instrument] 17
	db $C1		;[Wait] 2
	db $2D		;[Note] 46
				;[Skip delay] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $17		;[Note] 24
	db $81		;[Instrument] 18
				;[Skip delay] 2
	db $18		;[Note] 25
	db $C3		;[Wait] 4
	db $18		;[Note] 25
	db $82		;[Instrument] 19
	db $C2		;[Wait] 3
	db $6B		;[Volume] 11
	db $C0		;[Wait] 1
	db $32		;[Note] 51
	db $6F		;[Volume] 15
	db $80		;[Instrument] 17
	db $C1		;[Wait] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $2F		;[Note] 48
				;[Skip delay] 2
	db $18		;[Note] 25
	db $81		;[Instrument] 18
	db $C0		;[Wait] 1
	db $1A		;[Note] 27
				;[Skip delay] 1
	db $18		;[Note] 25
	db $C3		;[Wait] 4
	db $18		;[Note] 25
	db $82		;[Instrument] 19
	db $C0		;[Wait] 1
	db $6B		;[Volume] 11
				;[Skip delay] 1
	db $18		;[Note] 25
	db $6F		;[Volume] 15
	db $81		;[Instrument] 18
	db $C3		;[Wait] 4
	db $18		;[Note] 25
	db $C1		;[Wait] 2
	db $1A		;[Note] 27
				;[Skip delay] 2
	db $1A		;[Note] 27
	db $82		;[Instrument] 19
				;[Skip delay] 2
	db $BF		;[End-Of-Track]
.track_13:
	db $34		;[Note] 53
	db $C1		;[Wait] 2
	db $2F		;[Note] 48
				;[Skip delay] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $2F		;[Note] 48
				;[Skip delay] 2
	db $35		;[Note] 54
				;[Skip delay] 2
	db $34		;[Note] 53
				;[Skip delay] 2
	db $32		;[Note] 51
				;[Skip delay] 2
	db $34		;[Note] 53
				;[Skip delay] 2
	db $2D		;[Note] 46
				;[Skip delay] 2
	db $2F		;[Note] 48
				;[Skip delay] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $2D		;[Note] 46
				;[Skip delay] 2
	db $32		;[Note] 51
				;[Skip delay] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $2F		;[Note] 48
				;[Skip delay] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $34		;[Note] 53
				;[Skip delay] 2
	db $2F		;[Note] 48
				;[Skip delay] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $2F		;[Note] 48
				;[Skip delay] 2
	db $35		;[Note] 54
				;[Skip delay] 2
	db $34		;[Note] 53
				;[Skip delay] 2
	db $37		;[Note] 56
				;[Skip delay] 2
	db $35		;[Note] 54
				;[Skip delay] 2
	db $2D		;[Note] 46
				;[Skip delay] 2
	db $2F		;[Note] 48
				;[Skip delay] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $2D		;[Note] 46
				;[Skip delay] 2
	db $32		;[Note] 51
				;[Skip delay] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $2F		;[Note] 48
				;[Skip delay] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $BF		;[End-Of-Track]
.track_14:
	db $C2		;[Wait] 3
	db $34		;[Note] 53
	db $C1		;[Wait] 2
	db $2F		;[Note] 48
				;[Skip delay] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $2F		;[Note] 48
				;[Skip delay] 2
	db $35		;[Note] 54
				;[Skip delay] 2
	db $34		;[Note] 53
				;[Skip delay] 2
	db $32		;[Note] 51
				;[Skip delay] 2
	db $34		;[Note] 53
				;[Skip delay] 2
	db $2D		;[Note] 46
				;[Skip delay] 2
	db $2F		;[Note] 48
				;[Skip delay] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $2D		;[Note] 46
				;[Skip delay] 2
	db $32		;[Note] 51
				;[Skip delay] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $2F		;[Note] 48
				;[Skip delay] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $34		;[Note] 53
				;[Skip delay] 2
	db $2F		;[Note] 48
				;[Skip delay] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $2F		;[Note] 48
				;[Skip delay] 2
	db $35		;[Note] 54
				;[Skip delay] 2
	db $34		;[Note] 53
				;[Skip delay] 2
	db $37		;[Note] 56
				;[Skip delay] 2
	db $35		;[Note] 54
				;[Skip delay] 2
	db $2D		;[Note] 46
				;[Skip delay] 2
	db $2F		;[Note] 48
				;[Skip delay] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $2D		;[Note] 46
				;[Skip delay] 2
	db $32		;[Note] 51
				;[Skip delay] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $2F		;[Note] 48
	db $C0		;[Wait] 1
	db $BF		;[End-Of-Track]
.track_15:
	db $09		;[Note] 10
	db $73		;[Instrument] 4
	db $C1		;[Wait] 2
	db $5D		;[Note] 94
	db $74		;[Instrument] 5
	db $C0		;[Wait] 1
	db $5D		;[Note] 94
				;[Skip delay] 1
	db $21		;[Note] 34
	db $78		;[Instrument] 9
	db $C1		;[Wait] 2
	db $5D		;[Note] 94
	db $74		;[Instrument] 5
	db $C0		;[Wait] 1
	db $5D		;[Note] 94
				;[Skip delay] 1
	db $09		;[Note] 10
	db $73		;[Instrument] 4
	db $C1		;[Wait] 2
	db $5D		;[Note] 94
	db $74		;[Instrument] 5
	db $C0		;[Wait] 1
	db $5D		;[Note] 94
				;[Skip delay] 1
	db $21		;[Note] 34
	db $78		;[Instrument] 9
	db $C1		;[Wait] 2
	db $5D		;[Note] 94
	db $74		;[Instrument] 5
	db $C0		;[Wait] 1
	db $5D		;[Note] 94
				;[Skip delay] 1
	db $09		;[Note] 10
	db $73		;[Instrument] 4
	db $C1		;[Wait] 2
	db $5D		;[Note] 94
	db $74		;[Instrument] 5
	db $C0		;[Wait] 1
	db $5D		;[Note] 94
				;[Skip delay] 1
	db $21		;[Note] 34
	db $78		;[Instrument] 9
	db $C1		;[Wait] 2
	db $5D		;[Note] 94
	db $74		;[Instrument] 5
	db $C0		;[Wait] 1
	db $5D		;[Note] 94
				;[Skip delay] 1
	db $09		;[Note] 10
	db $73		;[Instrument] 4
	db $C1		;[Wait] 2
	db $5D		;[Note] 94
	db $74		;[Instrument] 5
	db $C0		;[Wait] 1
	db $5D		;[Note] 94
				;[Skip delay] 1
	db $21		;[Note] 34
	db $78		;[Instrument] 9
	db $C1		;[Wait] 2
	db $5D		;[Note] 94
	db $74		;[Instrument] 5
	db $C0		;[Wait] 1
	db $5D		;[Note] 94
				;[Skip delay] 1
	db $09		;[Note] 10
	db $73		;[Instrument] 4
	db $C1		;[Wait] 2
	db $5D		;[Note] 94
	db $74		;[Instrument] 5
	db $C0		;[Wait] 1
	db $5D		;[Note] 94
				;[Skip delay] 1
	db $21		;[Note] 34
	db $78		;[Instrument] 9
	db $C1		;[Wait] 2
	db $5D		;[Note] 94
	db $74		;[Instrument] 5
	db $C0		;[Wait] 1
	db $5D		;[Note] 94
				;[Skip delay] 1
	db $09		;[Note] 10
	db $73		;[Instrument] 4
	db $C1		;[Wait] 2
	db $5D		;[Note] 94
	db $74		;[Instrument] 5
	db $C0		;[Wait] 1
	db $5D		;[Note] 94
				;[Skip delay] 1
	db $21		;[Note] 34
	db $78		;[Instrument] 9
	db $C1		;[Wait] 2
	db $5D		;[Note] 94
	db $74		;[Instrument] 5
	db $C0		;[Wait] 1
	db $5D		;[Note] 94
				;[Skip delay] 1
	db $09		;[Note] 10
	db $73		;[Instrument] 4
	db $C1		;[Wait] 2
	db $5D		;[Note] 94
	db $74		;[Instrument] 5
	db $C0		;[Wait] 1
	db $5D		;[Note] 94
				;[Skip delay] 1
	db $21		;[Note] 34
	db $78		;[Instrument] 9
	db $C1		;[Wait] 2
	db $5D		;[Note] 94
	db $74		;[Instrument] 5
	db $C0		;[Wait] 1
	db $5D		;[Note] 94
				;[Skip delay] 1
	db $09		;[Note] 10
	db $73		;[Instrument] 4
	db $C1		;[Wait] 2
	db $5D		;[Note] 94
	db $74		;[Instrument] 5
	db $C0		;[Wait] 1
	db $5D		;[Note] 94
				;[Skip delay] 1
	db $21		;[Note] 34
	db $78		;[Instrument] 9
	db $C1		;[Wait] 2
	db $5D		;[Note] 94
	db $74		;[Instrument] 5
	db $C0		;[Wait] 1
	db $5D		;[Note] 94
				;[Skip delay] 1
	db $BF		;[End-Of-Track]
.track_16:
	db $15		;[Note] 22
	db $C1		;[Wait] 2
	db $15		;[Note] 22
	db $C0		;[Wait] 1
	db $15		;[Note] 22
				;[Skip delay] 1
	db $21		;[Note] 34
	db $C0		;[Wait..] 1
	db $6D		;[Volume] 13
	db $A7, $77	;[CMD vibrato]
				;[Skip delay] 1
	db $15		;[Note] 22
	db $6F		;[Volume] 15
				;[Skip delay] 1
	db $15		;[Note] 22
				;[Skip delay] 1
	db $15		;[Note] 22
	db $C1		;[Wait] 2
	db $15		;[Note] 22
	db $C0		;[Wait] 1
	db $15		;[Note] 22
				;[Skip delay] 1
	db $1F		;[Note] 32
	db $C1		;[Wait] 2
	db $21		;[Note] 34
	db $C0		;[Wait] 1
	db $6D		;[Volume] 13
	db $A7, $77	;[CMD vibrato]
				;[Skip delay] 1
	db $15		;[Note] 22
	db $6F		;[Volume] 15
				;[Skip delay] 1
	db $15		;[Note] 22
				;[Skip delay] 1
	db $15		;[Note] 22
				;[Skip delay] 1
	db $15		;[Note] 22
				;[Skip delay] 1
	db $21		;[Note] 34
				;[Skip delay] 1
	db $15		;[Note] 22
				;[Skip delay] 1
	db $15		;[Note] 22
				;[Skip delay] 1
	db $21		;[Note] 34
	db $C1		;[Wait] 2
	db $15		;[Note] 22
	db $C0		;[Wait] 1
	db $15		;[Note] 22
				;[Skip delay] 1
	db $15		;[Note] 22
				;[Skip delay] 1
	db $21		;[Note] 34
				;[Skip delay] 1
	db $1C		;[Note] 29
				;[Skip delay] 1
	db $1A		;[Note] 27
				;[Skip delay] 1
	db $18		;[Note] 25
				;[Skip delay] 1
	db $15		;[Note] 22
	db $C1		;[Wait] 2
	db $15		;[Note] 22
	db $C0		;[Wait] 1
	db $15		;[Note] 22
				;[Skip delay] 1
	db $21		;[Note] 34
	db $C1		;[Wait] 2
	db $15		;[Note] 22
	db $C0		;[Wait] 1
	db $15		;[Note] 22
				;[Skip delay] 1
	db $15		;[Note] 22
	db $C1		;[Wait] 2
	db $15		;[Note] 22
	db $C0		;[Wait] 1
	db $15		;[Note] 22
				;[Skip delay] 1
	db $21		;[Note] 34
	db $C1		;[Wait] 2
	db $15		;[Note] 22
	db $C0		;[Wait] 1
	db $15		;[Note] 22
				;[Skip delay] 1
	db $15		;[Note] 22
	db $C1		;[Wait] 2
	db $15		;[Note] 22
	db $C0		;[Wait] 1
	db $15		;[Note] 22
				;[Skip delay] 1
	db $21		;[Note] 34
	db $C1		;[Wait] 2
	db $15		;[Note] 22
	db $C0		;[Wait] 1
	db $15		;[Note] 22
				;[Skip delay] 1
	db $15		;[Note] 22
	db $C1		;[Wait] 2
	db $15		;[Note] 22
	db $C0		;[Wait] 1
	db $15		;[Note] 22
				;[Skip delay] 1
	db $17		;[Note] 24
	db $C1		;[Wait] 2
	db $18		;[Note] 25
				;[Skip delay] 2
	db $BF		;[End-Of-Track]
.track_17:
	db $C0		;[Wait] 1
	db $1A		;[Note] 27
	db $82		;[Instrument] 19
	db $C1		;[Wait] 2
	db $45		;[Note] 70
	db $65		;[Volume] 5
	db $80		;[Instrument] 17
	db $C0		;[Wait] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
	db $66		;[Volume] 6
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
	db $67		;[Volume] 7
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
	db $68		;[Volume] 8
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $BF		;[End-Of-Track]
.track_18:
	db $45		;[Note] 70
	db $67		;[Volume] 7
	db $80		;[Instrument] 17
	db $C0		;[Wait] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
	db $68		;[Volume] 8
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
	db $69		;[Volume] 9
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
	db $6A		;[Volume] 10
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $BF		;[End-Of-Track]
.track_19:
	db $2D		;[Note] 46
	db $C1		;[Wait] 2
	db $2F		;[Note] 48
				;[Skip delay] 2
	db $30		;[Note] 49
	db $C5		;[Wait] 6
	db $2F		;[Note] 48
	db $C1		;[Wait] 2
	db $2D		;[Note] 46
	db $C3		;[Wait] 4
	db $2D		;[Note] 46
	db $C1		;[Wait] 2
	db $2F		;[Note] 48
				;[Skip delay] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $2F		;[Note] 48
				;[Skip delay] 2
	db $34		;[Note] 53
				;[Skip delay] 2
	db $32		;[Note] 51
				;[Skip delay] 2
	db $37		;[Note] 56
				;[Skip delay] 2
	db $35		;[Note] 54
				;[Skip delay] 2
	db $2D		;[Note] 46
				;[Skip delay] 2
	db $2F		;[Note] 48
				;[Skip delay] 2
	db $30		;[Note] 49
	db $C5		;[Wait] 6
	db $2F		;[Note] 48
	db $C1		;[Wait] 2
	db $2D		;[Note] 46
	db $C3		;[Wait] 4
	db $2D		;[Note] 46
	db $C1		;[Wait] 2
	db $2F		;[Note] 48
				;[Skip delay] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $2F		;[Note] 48
				;[Skip delay] 2
	db $34		;[Note] 53
				;[Skip delay] 2
	db $32		;[Note] 51
				;[Skip delay] 2
	db $34		;[Note] 53
				;[Skip delay] 2
	db $35		;[Note] 54
				;[Skip delay] 2
	db $BF		;[End-Of-Track]
.track_20:
	db $C0		;[Wait] 1
	db $30		;[Note] 49
	db $C1		;[Wait] 2
	db $2D		;[Note] 46
				;[Skip delay] 2
	db $2F		;[Note] 48
				;[Skip delay] 2
	db $30		;[Note] 49
	db $C5		;[Wait] 6
	db $2F		;[Note] 48
	db $C1		;[Wait] 2
	db $2D		;[Note] 46
	db $C3		;[Wait] 4
	db $2D		;[Note] 46
	db $C1		;[Wait] 2
	db $2F		;[Note] 48
				;[Skip delay] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $2F		;[Note] 48
				;[Skip delay] 2
	db $34		;[Note] 53
				;[Skip delay] 2
	db $32		;[Note] 51
				;[Skip delay] 2
	db $37		;[Note] 56
				;[Skip delay] 2
	db $35		;[Note] 54
				;[Skip delay] 2
	db $2D		;[Note] 46
				;[Skip delay] 2
	db $2F		;[Note] 48
				;[Skip delay] 2
	db $30		;[Note] 49
	db $C5		;[Wait] 6
	db $2F		;[Note] 48
	db $C1		;[Wait] 2
	db $2D		;[Note] 46
	db $C3		;[Wait] 4
	db $2D		;[Note] 46
	db $C1		;[Wait] 2
	db $2F		;[Note] 48
				;[Skip delay] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $2F		;[Note] 48
				;[Skip delay] 2
	db $34		;[Note] 53
				;[Skip delay] 2
	db $32		;[Note] 51
				;[Skip delay] 2
	db $34		;[Note] 53
	db $C0		;[Wait] 1
	db $BF		;[End-Of-Track]
.track_21:
	db $09		;[Note] 10
	db $73		;[Instrument] 4
	db $C1		;[Wait] 2
	db $5D		;[Note] 94
	db $74		;[Instrument] 5
	db $C0		;[Wait] 1
	db $5D		;[Note] 94
				;[Skip delay] 1
	db $21		;[Note] 34
	db $78		;[Instrument] 9
	db $C1		;[Wait] 2
	db $5D		;[Note] 94
	db $74		;[Instrument] 5
	db $C0		;[Wait] 1
	db $5D		;[Note] 94
				;[Skip delay] 1
	db $09		;[Note] 10
	db $73		;[Instrument] 4
	db $C1		;[Wait] 2
	db $5D		;[Note] 94
	db $74		;[Instrument] 5
	db $C0		;[Wait] 1
	db $5D		;[Note] 94
				;[Skip delay] 1
	db $21		;[Note] 34
	db $78		;[Instrument] 9
	db $C1		;[Wait] 2
	db $5D		;[Note] 94
	db $74		;[Instrument] 5
	db $C0		;[Wait] 1
	db $5D		;[Note] 94
				;[Skip delay] 1
	db $09		;[Note] 10
	db $73		;[Instrument] 4
	db $C1		;[Wait] 2
	db $5D		;[Note] 94
	db $74		;[Instrument] 5
	db $C0		;[Wait] 1
	db $5D		;[Note] 94
				;[Skip delay] 1
	db $21		;[Note] 34
	db $78		;[Instrument] 9
	db $C1		;[Wait] 2
	db $5D		;[Note] 94
	db $74		;[Instrument] 5
	db $C0		;[Wait] 1
	db $5D		;[Note] 94
				;[Skip delay] 1
	db $09		;[Note] 10
	db $73		;[Instrument] 4
	db $C1		;[Wait] 2
	db $5D		;[Note] 94
	db $74		;[Instrument] 5
	db $C0		;[Wait] 1
	db $5D		;[Note] 94
				;[Skip delay] 1
	db $21		;[Note] 34
	db $78		;[Instrument] 9
	db $C1		;[Wait] 2
	db $21		;[Note] 34
	db $C0		;[Wait] 1
	db $5D		;[Note] 94
	db $74		;[Instrument] 5
				;[Skip delay] 1
	db $09		;[Note] 10
	db $73		;[Instrument] 4
	db $C1		;[Wait] 2
	db $5D		;[Note] 94
	db $74		;[Instrument] 5
	db $C0		;[Wait] 1
	db $5D		;[Note] 94
				;[Skip delay] 1
	db $21		;[Note] 34
	db $78		;[Instrument] 9
	db $C1		;[Wait] 2
	db $5D		;[Note] 94
	db $74		;[Instrument] 5
	db $C0		;[Wait] 1
	db $5D		;[Note] 94
				;[Skip delay] 1
	db $09		;[Note] 10
	db $73		;[Instrument] 4
	db $C1		;[Wait] 2
	db $5D		;[Note] 94
	db $74		;[Instrument] 5
	db $C0		;[Wait] 1
	db $5D		;[Note] 94
				;[Skip delay] 1
	db $21		;[Note] 34
	db $78		;[Instrument] 9
	db $C1		;[Wait] 2
	db $5D		;[Note] 94
	db $74		;[Instrument] 5
	db $C0		;[Wait] 1
	db $5D		;[Note] 94
				;[Skip delay] 1
	db $21		;[Note] 34
	db $78		;[Instrument] 9
				;[Skip delay] 1
	db $09		;[Note] 10
	db $73		;[Instrument] 4
				;[Skip delay] 1
	db $09		;[Note] 10
				;[Skip delay] 1
	db $21		;[Note] 34
	db $78		;[Instrument] 9
				;[Skip delay] 1
	db $09		;[Note] 10
	db $73		;[Instrument] 4
				;[Skip delay] 1
	db $09		;[Note] 10
				;[Skip delay] 1
	db $21		;[Note] 34
	db $78		;[Instrument] 9
				;[Skip delay] 1
	db $5D		;[Note] 94
	db $74		;[Instrument] 5
				;[Skip delay] 1
	db $09		;[Note] 10
	db $73		;[Instrument] 4
	db $C1		;[Wait] 2
	db $21		;[Note] 34
	db $78		;[Instrument] 9
	db $C0		;[Wait] 1
	db $5D		;[Note] 94
	db $74		;[Instrument] 5
				;[Skip delay] 1
	db $21		;[Note] 34
	db $78		;[Instrument] 9
				;[Skip delay] 1
	db $21		;[Note] 34
				;[Skip delay] 1
	db $18		;[Note] 25
	db $7A		;[Instrument] 11
				;[Skip delay] 1
	db $18		;[Note] 25
				;[Skip delay] 1
	db $BF		;[End-Of-Track]
.track_22:
	db $11		;[Note] 18
	db $C1		;[Wait] 2
	db $11		;[Note] 18
	db $C0		;[Wait] 1
	db $11		;[Note] 18
				;[Skip delay] 1
	db $1D		;[Note] 30
	db $C1		;[Wait] 2
	db $11		;[Note] 18
	db $C0		;[Wait] 1
	db $11		;[Note] 18
				;[Skip delay] 1
	db $11		;[Note] 18
	db $C1		;[Wait] 2
	db $11		;[Note] 18
	db $C0		;[Wait] 1
	db $11		;[Note] 18
				;[Skip delay] 1
	db $1D		;[Note] 30
				;[Skip delay] 1
	db $1C		;[Note] 29
				;[Skip delay] 1
	db $1A		;[Note] 27
				;[Skip delay] 1
	db $18		;[Note] 25
				;[Skip delay] 1
	db $11		;[Note] 18
	db $C1		;[Wait] 2
	db $11		;[Note] 18
	db $C0		;[Wait] 1
	db $11		;[Note] 18
				;[Skip delay] 1
	db $1D		;[Note] 30
	db $C1		;[Wait] 2
	db $11		;[Note] 18
	db $C0		;[Wait] 1
	db $11		;[Note] 18
				;[Skip delay] 1
	db $11		;[Note] 18
	db $C1		;[Wait] 2
	db $11		;[Note] 18
	db $C0		;[Wait] 1
	db $11		;[Note] 18
				;[Skip delay] 1
	db $1D		;[Note] 30
	db $C1		;[Wait] 2
	db $10		;[Note] 17
				;[Skip delay] 2
	db $0E		;[Note] 15
				;[Skip delay] 2
	db $0E		;[Note] 15
	db $C0		;[Wait] 1
	db $0E		;[Note] 15
				;[Skip delay] 1
	db $1A		;[Note] 27
	db $C1		;[Wait] 2
	db $0E		;[Note] 15
	db $C0		;[Wait] 1
	db $0E		;[Note] 15
				;[Skip delay] 1
	db $0E		;[Note] 15
	db $C1		;[Wait] 2
	db $0E		;[Note] 15
	db $C0		;[Wait] 1
	db $0E		;[Note] 15
				;[Skip delay] 1
	db $1A		;[Note] 27
	db $C1		;[Wait] 2
	db $0E		;[Note] 15
	db $C0		;[Wait] 1
	db $0E		;[Note] 15
				;[Skip delay] 1
	db $1A		;[Note] 27
				;[Skip delay] 1
	db $0E		;[Note] 15
				;[Skip delay] 1
	db $0E		;[Note] 15
				;[Skip delay] 1
	db $1A		;[Note] 27
				;[Skip delay] 1
	db $0E		;[Note] 15
				;[Skip delay] 1
	db $0E		;[Note] 15
				;[Skip delay] 1
	db $1A		;[Note] 27
				;[Skip delay] 1
	db $0E		;[Note] 15
				;[Skip delay] 1
	db $0E		;[Note] 15
				;[Skip delay] 1
	db $1A		;[Note] 27
				;[Skip delay] 1
	db $0E		;[Note] 15
				;[Skip delay] 1
	db $0E		;[Note] 15
				;[Skip delay] 1
	db $13		;[Note] 20
	db $C1		;[Wait] 2
	db $14		;[Note] 21
				;[Skip delay] 2
	db $BF		;[End-Of-Track]
.track_23:
	db $40		;[Note] 65
	db $C0		;[Wait] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
	db $65		;[Volume] 5
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
	db $66		;[Volume] 6
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
	db $67		;[Volume] 7
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
	db $68		;[Volume] 8
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $BF		;[End-Of-Track]
.track_24:
	db $45		;[Note] 70
	db $67		;[Volume] 7
	db $C0		;[Wait] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
	db $68		;[Volume] 8
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
	db $69		;[Volume] 9
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
	db $6A		;[Volume] 10
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $45		;[Note] 70
				;[Skip delay] 1
	db $40		;[Note] 65
				;[Skip delay] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $BF		;[End-Of-Track]
.track_25:
	db $C0		;[Wait] 1
	db $35		;[Note] 54
	db $C1		;[Wait] 2
	db $2D		;[Note] 46
				;[Skip delay] 2
	db $2F		;[Note] 48
				;[Skip delay] 2
	db $30		;[Note] 49
	db $C5		;[Wait] 6
	db $2F		;[Note] 48
	db $C1		;[Wait] 2
	db $2D		;[Note] 46
	db $C3		;[Wait] 4
	db $2D		;[Note] 46
	db $C1		;[Wait] 2
	db $2F		;[Note] 48
				;[Skip delay] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $2F		;[Note] 48
				;[Skip delay] 2
	db $34		;[Note] 53
				;[Skip delay] 2
	db $32		;[Note] 51
				;[Skip delay] 2
	db $37		;[Note] 56
				;[Skip delay] 2
	db $35		;[Note] 54
				;[Skip delay] 2
	db $2D		;[Note] 46
				;[Skip delay] 2
	db $2F		;[Note] 48
				;[Skip delay] 2
	db $30		;[Note] 49
	db $C5		;[Wait] 6
	db $2F		;[Note] 48
	db $C3		;[Wait] 4
	db $2D		;[Note] 46
	db $C1		;[Wait] 2
	db $2D		;[Note] 46
				;[Skip delay] 2
	db $2F		;[Note] 48
				;[Skip delay] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $2F		;[Note] 48
				;[Skip delay] 2
	db $34		;[Note] 53
				;[Skip delay] 2
	db $32		;[Note] 51
				;[Skip delay] 2
	db $34		;[Note] 53
	db $C0		;[Wait] 1
	db $BF		;[End-Of-Track]
.track_26:
	db $40		;[Note] 65
	db $C0		;[Wait] 1
	db $3E		;[Note] 63
				;[Skip delay] 1
	db $3C		;[Note] 61
				;[Skip delay] 1
	db $1C		;[Note] 29
	db $6D		;[Volume] 13
	db $81		;[Instrument] 18
	db $C3		;[Wait] 4
	db $1C		;[Note] 29
	db $82		;[Instrument] 19
	db $C2		;[Wait] 3
	db $69		;[Volume] 9
	db $C0		;[Wait] 1
	db $26		;[Note] 39
	db $6D		;[Volume] 13
	db $80		;[Instrument] 17
	db $C1		;[Wait] 2
	db $24		;[Note] 37
				;[Skip delay] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $21		;[Note] 34
	db $67		;[Volume] 7
				;[Skip delay] 2
	db $1C		;[Note] 29
	db $6D		;[Volume] 13
	db $81		;[Instrument] 18
	db $C3		;[Wait] 4
	db $1C		;[Note] 29
	db $82		;[Instrument] 19
	db $C2		;[Wait] 3
	db $69		;[Volume] 9
	db $C0		;[Wait] 1
	db $23		;[Note] 36
	db $6D		;[Volume] 13
	db $80		;[Instrument] 17
	db $C1		;[Wait] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $1F		;[Note] 32
				;[Skip delay] 2
	db $1C		;[Note] 29
	db $C0		;[Wait] 1
	db $1D		;[Note] 30
				;[Skip delay] 1
	db $1C		;[Note] 29
	db $81		;[Instrument] 18
	db $C3		;[Wait] 4
	db $1C		;[Note] 29
	db $82		;[Instrument] 19
	db $C2		;[Wait] 3
	db $69		;[Volume] 9
	db $C0		;[Wait] 1
	db $2B		;[Note] 44
	db $6D		;[Volume] 13
	db $80		;[Instrument] 17
	db $C1		;[Wait] 2
	db $28		;[Note] 41
				;[Skip delay] 2
	db $26		;[Note] 39
				;[Skip delay] 2
	db $24		;[Note] 37
				;[Skip delay] 2
	db $21		;[Note] 34
	db $6C		;[Volume] 12
	db $79		;[Instrument] 10
	db $A1, $02	; note delay
				;[Skip delay] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $1F		;[Note] 32
				;[Skip delay] 2
	db $1F		;[Note] 32
				;[Skip delay] 2
	db $1D		;[Note] 30
				;[Skip delay] 2
	db $1D		;[Note] 30
				;[Skip delay] 2
	db $1C		;[Note] 29
	db $C0		;[Wait] 1
	db $BF		;[End-Of-Track]
.track_27:
	db $1C		;[Note] 29
	db $6F		;[Volume] 15
	db $81		;[Instrument] 18
	db $C3		;[Wait] 4
	db $1C		;[Note] 29
	db $82		;[Instrument] 19
	db $C2		;[Wait] 3
	db $6B		;[Volume] 11
	db $C0		;[Wait] 1
	db $26		;[Note] 39
	db $6F		;[Volume] 15
	db $80		;[Instrument] 17
	db $C1		;[Wait] 2
	db $24		;[Note] 37
				;[Skip delay] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $21		;[Note] 34
	db $69		;[Volume] 9
				;[Skip delay] 2
	db $1C		;[Note] 29
	db $6F		;[Volume] 15
	db $81		;[Instrument] 18
	db $C3		;[Wait] 4
	db $1C		;[Note] 29
	db $82		;[Instrument] 19
	db $C2		;[Wait] 3
	db $6B		;[Volume] 11
	db $C0		;[Wait] 1
	db $23		;[Note] 36
	db $6F		;[Volume] 15
	db $80		;[Instrument] 17
	db $C1		;[Wait] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $1F		;[Note] 32
				;[Skip delay] 2
	db $1C		;[Note] 29
	db $C0		;[Wait] 1
	db $1D		;[Note] 30
				;[Skip delay] 1
	db $1C		;[Note] 29
	db $81		;[Instrument] 18
	db $C3		;[Wait] 4
	db $1C		;[Note] 29
	db $82		;[Instrument] 19
	db $C2		;[Wait] 3
	db $6B		;[Volume] 11
	db $C0		;[Wait] 1
	db $2B		;[Note] 44
	db $6F		;[Volume] 15
	db $80		;[Instrument] 17
	db $C1		;[Wait] 2
	db $28		;[Note] 41
				;[Skip delay] 2
	db $26		;[Note] 39
				;[Skip delay] 2
	db $24		;[Note] 37
				;[Skip delay] 2
	db $21		;[Note] 34
	db $6E		;[Volume] 14
	db $79		;[Instrument] 10
	db $A1, $02	; note delay
				;[Skip delay] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $1F		;[Note] 32
				;[Skip delay] 2
	db $1F		;[Note] 32
				;[Skip delay] 2
	db $1D		;[Note] 30
				;[Skip delay] 2
	db $1D		;[Note] 30
				;[Skip delay] 2
	db $1C		;[Note] 29
				;[Skip delay] 2
	db $1F		;[Note] 32
				;[Skip delay] 2
	db $BF		;[End-Of-Track]
.track_28:
	db $C0		;[Wait] 1
	db $35		;[Note] 54
	db $C1		;[Wait] 2
	db $34		;[Note] 53
	db $C2		;[Wait] 3
	db $60		;[Note] 97
	db $C0		;[Wait] 1
	db $37		;[Note] 56
	db $C2		;[Wait] 3
	db $60		;[Note] 97
	db $C0		;[Wait] 1
	db $35		;[Note] 54
	db $C1		;[Wait] 2
	db $34		;[Note] 53
				;[Skip delay] 2
	db $32		;[Note] 51
	db $C2		;[Wait] 3
	db $60		;[Note] 97
	db $C0		;[Wait] 1
	db $30		;[Note] 49
	db $C2		;[Wait] 3
	db $60		;[Note] 97
	db $C0		;[Wait] 1
	db $34		;[Note] 53
	db $C2		;[Wait] 3
	db $60		;[Note] 97
	db $C0		;[Wait] 1
	db $32		;[Note] 51
	db $C1		;[Wait] 2
	db $30		;[Note] 49
				;[Skip delay] 2
	db $2F		;[Note] 48
	db $C2		;[Wait] 3
	db $60		;[Note] 97
	db $C0		;[Wait] 1
	db $2D		;[Note] 46
	db $C2		;[Wait] 3
	db $60		;[Note] 97
	db $C0		;[Wait] 1
	db $30		;[Note] 49
	db $C2		;[Wait] 3
	db $60		;[Note] 97
	db $C0		;[Wait] 1
	db $2F		;[Note] 48
	db $C1		;[Wait] 2
	db $2D		;[Note] 46
				;[Skip delay] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $28		;[Note] 41
				;[Skip delay] 2
	db $2D		;[Note] 46
	db $C7		;[Wait] 8
	db $30		;[Note] 49
	db $C3		;[Wait] 4
	db $32		;[Note] 51
	db $C0		;[Wait] 1
	db $BF		;[End-Of-Track]
.track_29:
	db $BF		;[End-Of-Track]
; [ Song sub-track data ]
