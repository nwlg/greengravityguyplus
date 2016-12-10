;SapphiRe's code! Thanks Fernando !!!

		; ------------------------------------------------
		; --- BUSQUEDA DE STREAMS POR SLOTS Y SUBSLOTS ---
		; ------------------------------------------------
		; --- UTILIZACION                              ---
		; ---        CALL SEARCHSTREAM                 ---
		; --- .DW    DIRECCION,LONGITUD                ---
		; --- .DB    STREAM DE DATOS A BUSCAR          ---
		; --- (los datos deben estar encriptados)      ---
		; ------------------------------------------------
		; --- Devuelve a=0  si no lo encuentra         ---
		; ---          a=1  si lo encuentra            ---
		; ------------------------------------------------
		


SEARCHSTREAM:	pop	IX				; Recuperamos la direccion con los datos
		ld	l,[IX]				; Direccion de busqueda (baja)
		inc	IX				; Incrementamos
		ld	h,[IX]				; Direccion de busqueda (alta)
		inc	IX				; Incrementamos
		ld	c,[IX]				; Longitud de busqueda (baja)
		inc	IX				; Incrementamos
		ld	b,[IX]				; Longitud de busqueda (alta)
		inc	IX				; Incrementamos
		; Iniciamos la busqueda por todos los Slots y Subslots
		ld	d,$80				; Slot/Subslot inicial (0/0 todos ampliados)
.BUCLE:	push	de				; Guardamos Slot/Subslot			+1
		push	hl				; Guardamos la direccion de busqueda		+2
		push	IX				; Guardamos la direccion de comparacion		+3
		push	bc				; Guardamos la longitud				+4
		call	.SEARCH			; Buscamos la cadena
		pop	bc				; Recuperamos la longitud			-4
		pop	IX				; Recuperamos la direccion de comparacion	-3
		pop	hl				; Recuperamos la direccion de busqueda		-2
		pop	de				; Recuperamos Slot/Subslot			-1
		or	a				; Si a es igual a cero...
		jr	z,.ENCONTRADO			; ...saltamos a .ENCONTRADO
		inc	d				; Incrementamos Slot/Subslot
		ld	a,$10				; Bit que se activa si hemos terminado
		and	d				; Miramos a ver si hemos terminado
		jr	z,.BUCLE			; Si no, volvemos al bucle
		; --- Si llegamos aqui NO hemos encontrado la cadena que buscabamos ---
		xor	a				; a = 0 (no lo hemos encontrado)
.VUELVE:	add	IX,bc				; Direccion de retorno...
		push	IX				; ...en la cima de la pila
		ret					; Volvemos
		; --- Si llegamos aqui SI hemos encontrado la cadena que buscabamos ---
.ENCONTRADO:	inc	a				; a = 1 (lo hemos encontrado)
		jr	.VUELVE			; Volvemos
.SEARCH:	; --- Subrutina que comprueba si la cadena en el Slot/Subslot D, direccion HL coincide con lo buscado ---
		ld	a,d				; Recuperamos Slot/Subslot
		push	af				; Guardamos Slot/Subslot			+1
		push	bc				; Guardamos longitud				+2
		call	RDSLT				; Leemos la direccion del Slot/Subslot
		cp	[IX]				; Comparamos con el valor que buscamos...
		jr	nz,.NOT			; ...y si no es cero saltamos a .NOT
		pop	bc				; Recuperamos longitud				-2
		pop	af				; Recuperamos Slot/Subslot			-1
		ld	d,a				; Guardamos Slot/Subslot
		inc	IX				; Incrementamos el origen
		inc	hl				; Incrementamos direccion de busqueda
		dec	bc				; Decrementamos longitud
		ld	a,b				; a = b
		or	c				; a = b OR c
		jr	nz,.SEARCH			; Si no es cero, cerramos el bucle
		ret					; Volvemos con un valor de a = 0
.NOT:		pop	bc				; Restauramos la pila...			-2
		pop	bc				; ...dos valores				-1
		LD A,1
		ret					; Volvemos con un valor de a <> 0
		; --- Subrutina que comprueba si la cadena en el Slot/Subslot D, direccion HL coincide con lo buscado ---
		





intruder_cheat_text:
	db	"BTV-002 found!"


look_for_other_bitvision_carts_inserted:
	
	call	SEARCHSTREAM			; Buscamos el siguiente STREAM por todos los SLOTS
	dw		#4031,8
	db		#42,#54,#56,#2D,#30,#30,#32,#02		;"BTV-002"2

	
	or		a
	ret		z;jr		z,.other_cart_no_present
	
	ld		a,1
	ld		[cheat],a
	
	ld		hl,intruder_cheat_text
	ld		bc,14
	ld		de,40*5 + 14
	jp		#5c	
	
;.other_cart_no_present:	
;	ret
