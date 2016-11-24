

;please define the following constants
;LIST_NULL
;MAX_LIST_SIZE
;LIST_BLOCK_SIZE
;
;
;


;--------------------------------------------- 
; list routines

;hl	- list start address
;modifies
; a, hl, bc , de
init_list:
	;init list with LIST_NULL everywhere
	ld		a,LIST_NULL
	ld		[hl],a
	ld		bc,MAX_LIST_SIZE-1
	ld		d,h
	ld		e,l
	inc		de
	ldir		
	ret



;hl - heap address
;modifies
; a, hl, bc , de
clean_heap:
	xor		a
	ld		[hl],a
	ld		d,h
	ld		e,l
	inc		de
	ld		bc,(LIST_BLOCK_SIZE*MAX_LIST_SIZE)-1
	ldir	
	ret
	
	
	
	
;hl list start address
;de heap for that list
;ret
;hl block start address or 0xFFFF if not more space
;b block number
;modifies
; af, hl, b ,de
add_element_list:
	;search for space
	ld		b,MAX_LIST_SIZE
.loop:
	ld		a,[hl]
	cp		LIST_NULL
	jr		z,.space_found
	inc		hl
	djnz	.loop
	;if here ... not found!
	ld		hl,0xffff
	ret

.space_found:
	;looking up for a free block at the heap
	push	hl						;save list position for later update
	ld		b,0
	ex		de,hl					;hl has the heap start address now (it was on de)
	;ld		hl,heap1
	ld		de,LIST_BLOCK_SIZE
.loop_space_found:
	ld		a,[hl]
	and		a								;if 0 ... available block found
	jr		z,.available_block_found
	add		hl,de							;hl points at next block first byte
	inc		b
	ld		a,b
	cp		MAX_LIST_SIZE					;255 blocks (0-254)
	jr		nz,.loop_space_found
	;if we are here ... not available blocks! (mmm... something is not right here!)
	;ERROR!!!!
	pop		hl
	ld		hl,0xffff
	ret

.available_block_found:
	pop		de								;de list position index

	ex		de,hl
	ld		[hl],b							;block number set on list
	ex		de,hl							;hl, block address number
	ld		a,1								;mark block as not available
	ld		[hl],a
	;hl holds block start address
	;b block number
	ret
	
	
	
	
	
	
;remove	from list
;a - list index (0-254)
;hl - list start address
;de	- heap start address
;modifies
; af, hl, bc , de
remove_element_list:
						
	push	af								;save list index for later use
	
	ld		b,0
	ld		c,a
	add		hl,bc
	push	hl								;save list address at index
	ld		a,[hl]							;a holds the block number
	;;;;;;;;;;;;
	;cp		255
	;jr.		z,hang_and_stop
	;;;;;;;;;;;;
	or		a
	ex		de,hl							;flags preserved		hl will hold the heap base address
	jr		z,.block_reached

	ld		b,a								;how many times the loop will be looping
	ld		de,LIST_BLOCK_SIZE
	
.loop:
	add		hl,de
	djnz	.loop
	
.block_reached:
	;hl is pointing at the block
	;mark block as available
	xor		a
	ld		[hl],a							;'block available'
	
	pop		hl								;hl at index address set!
	pop		af								;recovers index on a
	
	;now we have to update the list
	;for example
	; 0 2 3 4 7 1 5 6 255 255 .... 255
	;if we remove the index 2  (list(2)=3
	;it will finally be 
	; 0 2 4 7 1 5 6 255 255 ... 255
	
	ld		c,a								
	ld		a,MAX_LIST_SIZE-1;254
	sub		c								;a=254-index   , if index=0   a=254 ... if index=254 (max val for index!) a=0
	jr		z,.set_last_index
	ld		c,a
	dec		c								;ldir times - 1
	ld		b,0
	
	;ld		hl,								;it was set at previous pop  hl
	ld		d,h
	ld		e,l
	inc		de								;de set
	ex		de,hl
	ldir
	
.set_last_index:
	ld		a,LIST_NULL
	;inc		hl
	ld		[hl],a
	
	ret
	
	







;a 	- block number
;ix - heap pointer
;WARNING!!! THis method depends of LIST_BLOCK_SIZE  ... it must be power of two
; ret
;	ix - heap pointer. first byte is not 0, skip
;modifies
; af,hl,ix,de
locate_block_in_heap:
		push	hl
		push	de
		
		ld		h,0
		ld		l,a
		
[4]		add		hl,hl				;x16
		add		hl,hl				;x32
		
		ld		d,h
		ld		e,l

		add		ix,de

		pop		de
		pop		hl

		ret




	

;--------------------------------------------- 
;hang_and_stop:
;	di
;	halt
	
