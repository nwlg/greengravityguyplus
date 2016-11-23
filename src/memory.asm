	org		#e000
	
	
	
	
slotvar						db	0

puntero_g9b			dw	0
block_size			dw	0
blocks				db	0
;bitbuster stuff
source_length:			dw	0		; length of source string




vram_first_pattern_name	dw	0


spr_attrib				ds	4		;sprites attrib in ram ...  Y, pattern, X, more info (pal ,etc)



mem_end:
