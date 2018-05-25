; Compiled using tt_compile.exe V0.3 [12-04-2015]
; Copyright 2015 Richard Cornelisse

; Song:                                 
; By:                                   

;	org $c000

; [ Song start data ]
	db $08				; Initial song speed.
	dw .waveform_start 		; Start of the waveform data.
	dw .instrument_start 		; Start of the instrument data.

; [ Song order pointer list ]
		dw .track_0,.track_1,.track_2,.track_3,.track_3,.track_4,.track_1,.track_1		; Sequence step 0 /pattern 0
.restart:
		dw .track_5,.track_6,.track_7,.track_8,.track_9,.track_10,.track_8,.track_8		; Sequence step 1 /pattern 1
		dw .track_5,.track_11,.track_12,.track_13,.track_11,.track_14,.track_8,.track_8		; Sequence step 2 /pattern 2
		dw .track_5,.track_15,.track_16,.track_17,.track_15,.track_18,.track_8,.track_8		; Sequence step 3 /pattern 3
		dw .track_5,.track_19,.track_20,.track_8,.track_19,.track_21,.track_8,.track_8		; Sequence step 4 /pattern 4
		dw 0x0000, .restart			; End of sequence delimiter + restart address.

.waveform_start:
	db $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00	; Waveform 0(was 0)
	db $00,$19,$31,$47,$5A,$6A,$75,$7D,$7F,$7D,$75,$6A,$5A,$47,$31,$19,$00,$E0,$C0,$A0,$80,$A0,$C0,$E0,$00,$20,$40,$60,$7F,$60,$40,$20	; Waveform 1(was 2)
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
.ins_1:						;                 
		db 0					; Waveform (was 0)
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
.ins_10:						;                 
.ins_11:						;                 
.ins_12:						;                 
.ins_13:						;                 
.ins_14:						;                 
.ins_15:						;                 
		db 0					; Waveform (was 0)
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

; [ Song track data ]
.track_0:
	db $0B		;[Note] 12
	db $73		;[Instrument] 4
	db $CD		;[Wait] 14
	db $0B		;[Note] 12
	db $C1		;[Wait] 2
	db $23		;[Note] 36
	db $78		;[Instrument] 9
	db $C7		;[Wait] 8
	db $BF		;[End-Of-Track]
.track_1:
	db $D7		;[Wait] 24
	db $BF		;[End-Of-Track]
.track_2:
	db $60		;[Note] 97
	db $6F		;[Volume] 15
	db $7E		;[Instrument] 15
	db $A1, $02	; note delay
	db $C2		;[Wait] 3
	db $2F		;[Note] 48
	db $C1		;[Wait] 2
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
	db $23		;[Note] 36
				;[Skip delay] 2
	db $27		;[Note] 40
	db $C0		;[Wait] 1
	db $BF		;[End-Of-Track]
.track_3:
	db $60		;[Note] 97
	db $6F		;[Volume] 15
	db $80		;[Instrument] 17
	db $D7		;[Wait] 24
	db $BF		;[End-Of-Track]
.track_4:
	db $2F		;[Note] 48
	db $6F		;[Volume] 15
	db $80		;[Instrument] 17
	db $C1		;[Wait] 2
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
	db $23		;[Note] 36
				;[Skip delay] 2
	db $27		;[Note] 40
				;[Skip delay] 2
	db $39		;[Note] 58
				;[Skip delay] 2
	db $BF		;[End-Of-Track]
.track_5:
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
	db $0B		;[Note] 12
	db $73		;[Instrument] 4
				;[Skip delay] 2
	db $BF		;[End-Of-Track]
.track_6:
	db $13		;[Note] 20
	db $6F		;[Volume] 15
	db $70		;[Instrument] 1
	db $C3		;[Wait] 4
	db $26		;[Note] 39
	db $C1		;[Wait] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $26		;[Note] 39
				;[Skip delay] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $13		;[Note] 20
	db $C3		;[Wait] 4
	db $26		;[Note] 39
	db $C1		;[Wait] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $26		;[Note] 39
				;[Skip delay] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $15		;[Note] 22
	db $C3		;[Wait] 4
	db $25		;[Note] 38
	db $C1		;[Wait] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $25		;[Note] 38
				;[Skip delay] 2
	db $28		;[Note] 41
				;[Skip delay] 2
	db $15		;[Note] 22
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
.track_7:
	db $C0		;[Wait] 1
	db $39		;[Note] 58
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
.track_8:
	db $EF		;[Wait] 48
	db $BF		;[End-Of-Track]
.track_9:
	db $13		;[Note] 20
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
	db $13		;[Note] 20
	db $C3		;[Wait] 4
	db $26		;[Note] 39
	db $C1		;[Wait] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $26		;[Note] 39
				;[Skip delay] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $15		;[Note] 22
	db $C3		;[Wait] 4
	db $25		;[Note] 38
	db $C1		;[Wait] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $25		;[Note] 38
				;[Skip delay] 2
	db $28		;[Note] 41
				;[Skip delay] 2
	db $15		;[Note] 22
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
.track_10:
	db $3B		;[Note] 60
	db $6F		;[Volume] 15
	db $80		;[Instrument] 17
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
	db $C5		;[Wait] 6
	db $34		;[Note] 53
	db $6F		;[Volume] 15
	db $C1		;[Wait] 2
	db $BF		;[End-Of-Track]
.track_11:
	db $17		;[Note] 24
	db $C3		;[Wait] 4
	db $27		;[Note] 40
	db $C1		;[Wait] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $27		;[Note] 40
				;[Skip delay] 2
	db $2A		;[Note] 43
				;[Skip delay] 2
	db $15		;[Note] 22
	db $C3		;[Wait] 4
	db $27		;[Note] 40
	db $C1		;[Wait] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $27		;[Note] 40
				;[Skip delay] 2
	db $2A		;[Note] 43
				;[Skip delay] 2
	db $13		;[Note] 20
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
	db $15		;[Note] 22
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
.track_12:
	db $C0		;[Wait] 1
	db $34		;[Note] 53
	db $C1		;[Wait] 2
	db $36		;[Note] 55
	db $C3		;[Wait] 4
	db $34		;[Note] 53
	db $6B		;[Volume] 11
	db $C1		;[Wait] 2
	db $36		;[Note] 55
	db $C3		;[Wait] 4
	db $34		;[Note] 53
	db $67		;[Volume] 7
	db $C1		;[Wait] 2
	db $36		;[Note] 55
	db $C3		;[Wait] 4
	db $34		;[Note] 53
	db $63		;[Volume] 3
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
.track_13:
	db $E3		;[Wait] 36
	db $2F		;[Note] 48
	db $80		;[Instrument] 17
	db $C1		;[Wait] 2
	db $31		;[Note] 50
				;[Skip delay] 2
	db $36		;[Note] 55
				;[Skip delay] 2
	db $32		;[Note] 51
				;[Skip delay] 2
	db $36		;[Note] 55
				;[Skip delay] 2
	db $3B		;[Note] 60
				;[Skip delay] 2
	db $BF		;[End-Of-Track]
.track_14:
	db $36		;[Note] 55
	db $C3		;[Wait] 4
	db $34		;[Note] 53
	db $6B		;[Volume] 11
	db $C1		;[Wait] 2
	db $36		;[Note] 55
	db $C3		;[Wait] 4
	db $34		;[Note] 53
	db $67		;[Volume] 7
	db $C1		;[Wait] 2
	db $36		;[Note] 55
	db $C3		;[Wait] 4
	db $34		;[Note] 53
	db $63		;[Volume] 3
	db $C1		;[Wait] 2
	db $36		;[Note] 55
	db $C5		;[Wait] 6
	db $2F		;[Note] 48
	db $6F		;[Volume] 15
	db $CB		;[Wait] 12
	db $23		;[Note] 36
	db $C7		;[Wait] 8
	db $39		;[Note] 58
	db $C3		;[Wait] 4
	db $BF		;[End-Of-Track]
.track_15:
	db $13		;[Note] 20
	db $C3		;[Wait] 4
	db $26		;[Note] 39
	db $C1		;[Wait] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $26		;[Note] 39
				;[Skip delay] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $13		;[Note] 20
	db $C3		;[Wait] 4
	db $26		;[Note] 39
	db $C1		;[Wait] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $26		;[Note] 39
				;[Skip delay] 2
	db $2B		;[Note] 44
				;[Skip delay] 2
	db $15		;[Note] 22
	db $C3		;[Wait] 4
	db $25		;[Note] 38
	db $C1		;[Wait] 2
	db $21		;[Note] 34
				;[Skip delay] 2
	db $25		;[Note] 38
				;[Skip delay] 2
	db $28		;[Note] 41
				;[Skip delay] 2
	db $15		;[Note] 22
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
.track_16:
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
.track_17:
	db $37		;[Note] 56
	db $EF		;[Wait] 48
	db $BF		;[End-Of-Track]
.track_18:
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
	db $C1		;[Wait] 2
	db $39		;[Note] 58
	db $6F		;[Volume] 15
				;[Skip delay] 2
	db $BF		;[End-Of-Track]
.track_19:
	db $17		;[Note] 24
	db $C3		;[Wait] 4
	db $27		;[Note] 40
	db $C1		;[Wait] 2
	db $23		;[Note] 36
				;[Skip delay] 2
	db $27		;[Note] 40
				;[Skip delay] 2
	db $2A		;[Note] 43
				;[Skip delay] 2
	db $17		;[Note] 24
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
.track_20:
	db $C1		;[Wait] 2
	db $39		;[Note] 58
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
	db $69		;[Volume] 9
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
	db $65		;[Volume] 5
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
.track_21:
	db $3E		;[Note] 63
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
	db $69		;[Volume] 9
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
	db $65		;[Volume] 5
	db $C1		;[Wait] 2
	db $3D		;[Note] 62
				;[Skip delay] 2
	db $3B		;[Note] 60
				;[Skip delay] 2
	db $39		;[Note] 58
				;[Skip delay] 2
	db $3B		;[Note] 60
	db $CF		;[Wait] 16
	db $BF		;[End-Of-Track]
.track_22:
	db $BF		;[End-Of-Track]
; [ Song sub-track data ]
