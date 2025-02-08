	output "gggplus_Kraken_port_range_50to5f.rom"



	include		"constants.asm"
	include		"macros.asm"
	include		"structs.asm"




/*

	MACRO setBlackBorder
		ld		hl,#0000
		ld		b,#00
		;di
		call	set_border_color_to_any_color		
		;ei	
	ENDM

	MACRO setWhiteBorder
		ld		hl,#1f1f
		ld		b,#1f
		;di
		call	set_border_color_to_any_color		
		;ei		
	ENDM


	MACRO setBlueBorder
		ld		hl,#0000
		ld		b,#1F
		;di
		call	set_border_color_to_any_color		
		;ei	
	ENDM

*/





	org	#4000
	
	
romheader:
		byte "AB"
		word BEGIN
		word 0,0,0,0,0,0
		
		db	"GREEN GRAVITY GUY +"
		db	"BITVISION 2018 "
		db	"BTV-004"
		db	4						;btv-004








		
IM1_AND_BIOS	equ			0


; -----------------------
; SEARCH_SLOTSET
; Posiciona en pagina 2
; Nuestro ROM.
; -----------------------

search_slotset:
		call search_slot
		jp ENASLT


; -----------------------
; SEARCH_SLOT
; Busca slot de nuestro rom
; -----------------------

search_slot:

	call RSLREG
	rrca
	rrca
	and 3
	ld c,a
	ld b,0
	ld hl,0FCC1h
	add hl,bc
	ld a,(hl)
	and 080h
	or c
	ld c,a
	inc hl
	inc hl
	inc hl
	inc hl
	ld a,(hl)
	and 0Ch
	or c
	ld h,080h
	ld (slotvar),a
	ret
	
	


		
clean_mem:		
		xor		a
		ld		hl,#c000
		ld		[hl],a
		ld 		de,#c001
		ld		bc,(mem_end - #c000) - 1
		ldir
		ret
	


/*
;h - r
;l - g
;b - b
set_border_color_to_any_color:
	ld	a,14;g9k_palette_ptr
	out	[G9K_REG_SELECT],a
	xor		a
	out	[G9K_REG_DATA],a
	ld	c,G9K_PALETTE; g9k_palette
	out	[c],h
	out	[c],l
	out	[c],b

	ret
*/




		
BEGIN:
		di
		im 		1
		ld 		sp,0xF380



		ld		a,#c9
		ld		[#fd9f],a			;Sony HB-G900P BIOS is ...simply shit 

;clean memory
		
		xor		a
		ld		[#6000],a
		inc		a
		ld		[#77FF],a			;openMSX to autodetect ASCII16 needs to see many accesses to #6000 and #77FF

		call	clean_mem


		;save ram page 2 location	
		;call	search_ram_page2_slot			;saves the current slot/subslot for ram page 2 on page2mem_slot
		call	search_slotset					;we will have rom from #4000 up to #c000 and slotvar with page 2 rom slot value

		xor		a
		ld		[CLIKSW],a
		jp		carry_on
		



	include "music_opl4/tables/tabdiv12.asm"
	include "music_opl4/tables/frqtab_441khz.asm"
	include "music_opl4/tables/frqtab_amiga.asm"
	include "music_opl4/tables/frqtab_turbo.asm"
	include "music_opl4/tables/play_table_wav.asm"
	include "music_opl4/tables/patches.asm"


;b - port number
;c - data
write_opl4_port:
			;port
			ld      a,b
			out     [#7e],a
			ld      a,c
			nop
			nop
			;data
			out     [#7f],a
			ret
		   
		   

;b - port number
; returns
; a - value read
read_opl4_port:
			;port
			ld     a,b
			out    [#7e],a
			nop
			nop
			nop
			;data
			in     a,[#7f]
			ret
		
		
;set the right page on the megarom before calling this guy
load_16kb_chunk:
			push	af
			ld      hl,#8000
			ld      de,#4000			;16kb
			ld      b,#06                                                     ;read/write OPL4 wave register
loop_data:
			ld      c,[hl]
		   
			call    write_opl4_port
			inc     hl
			dec     de
			ld      a,d
			or      e
			jr      nz,loop_data
			pop		af
			ret		



;d - sample number		   
speak:
			ld		a,[sample_channel_out]
			or		a
			jr		z,.channel_0
			dec		a
			jr		z,.channel_1
			;.channel_2:
			xor		a							;next channel will be the first (0)
			ld		[sample_channel_out],a
			ld     bc,#6A00                                             
			call   write_opl4_port                                               ;silence please
			ld     bc,#5200                                             
			call   write_opl4_port                                      		 ; this could be done just once!!! it's to don't attenuate the volumen. Replayer set this in the begining
			ld    b,#0A                                                              
			ld	  c,d															;sample number
			call   write_opl4_port                              

			ld		bc,#3AF0
			call   write_opl4_port                              				;if channel used by replayer, fix its mess		
		
			ld      bc,#6A80                                                              ;play that                                            
			jp     write_opl4_port                                              

.channel_0:
			inc		a
			ld		[sample_channel_out],a
			ld     bc,#6800                                             
			call   write_opl4_port                                               ;silence please
			ld     bc,#5000                                             
			call   write_opl4_port                                               ; this could be done just once!!! it's to don't attenuate the volumen. Replayer set this in the begining
			ld    b,#08                                                              
			ld	  c,d															;sample number
			call   write_opl4_port                              

			ld		bc,#38F0
			call   write_opl4_port                              			;if channel used by replayer, fix its mess

			ld      bc,#6880                                                              ;play that                                            
			jp     write_opl4_port                                              

.channel_1:
			add		2						;comming as 0, set as 2
			ld		[sample_channel_out],a
			ld     bc,#6900                                             
			call   write_opl4_port                                               ;silence please
			ld     bc,#5100                                             
			call   write_opl4_port                                               ; this could be done just once!!! it's to don't attenuate the volumen. Replayer set this in the begining
			ld    b,#09                                                              
			ld	  c,d															;sample number
			call   write_opl4_port                              

			ld		bc,#39F0
			call   write_opl4_port                              			;if channel used by replayer, fix its mess

			ld      bc,#6980                                                              ;play that                                            
			jp     write_opl4_port                                              





business_as_usualB:	
		ld		iy,btsB						;buffer base
			
		ld		hl,[current_map_pointerB]
		
		di
		ld		a,28;21
		ld		[#77FF],a
		ld		a,[hl]						;16x16 tile id		
		push	af
		ld		a,1
		ld		[#77FF],a
		ei
		pop		af
		
		ld		b,a							;save tile id for enemy ground generation
		
		push	hl							;preserve hl
		
		call	get_16x16_tile_record		
		;ix 	record address
		
		ld		a,[low_rowB]
		bit		0,a
		jr		z,_low_rowB
		;upper	row

; 0 1  2 3     8 9  10 11   
; 4 5  6 7    1213  14 15
;
;
		ld		a,b
		;background animations
		cp		13*16		
		ld		de,0		;offset to apply on vram_scroll_pointer
		call	nc,generate_background_animation


		call	copy_tiles_from_lookuptable_to_buffer_upper_row
		
		pop		hl
		inc		hl							;pointer to the next supertile on the map
		
		di
		ld		a,28;21
		ld		[#77FF],a
		ld		a,[hl]						;16x16 tile id		
		push	af
		ld		a,1
		ld		[#77FF],a
		ei
		pop		af

		;background animations
		cp		13*16		
		ld		de,4		;offset to apply on vram_scroll_pointer
		call	nc,generate_background_animation
		
		call	get_16x16_tile_record
		
[4]		inc		iy
		
		call	copy_tiles_from_lookuptable_to_buffer_upper_row
		ret			;done!
		
_low_rowB:
			
		call	copy_tiles_from_lookuptable_to_buffer_low_row
		
		pop		hl
		inc		hl
		
		di
		ld		a,28;21
		ld		[#77FF],a
		ld		a,[hl]						;16x16 tile id		
		push	af
		ld		a,1
		ld		[#77FF],a
		ei
		pop		af
		call	get_16x16_tile_record
		
[4]		inc		iy
		
		call	copy_tiles_from_lookuptable_to_buffer_low_row
		
		ret		;done!




G9kSetVramWrite:
; Function :    Sets Vram write address
; Input    : 	E:HL VRAM address
; Output   : 	none
; Modifies : 	A,C

                 LD      A,G9K_WRITE_ADDR
                 OUT     (G9K_REG_SELECT),A
                 LD      C,G9K_REG_DATA
                 OUT     (C),L
                 OUT     (C),H
                 OUT     (C),E
                 RET


/*
load_and_loop_bitvision_logo:
	di
	ld		a,2
	ld		[#77FF],a
	
	ld		iyl,0
	ld		de,#0000
	ld		a,0		;Palette pointer
	ld		ix,bitvision_logo0
	call	carga_grafico_g9b
	ld		iyl,0
	ld		de,#6A00 + 512
	ld		a,0		;Palette pointer
	ld		ix,bitvision_logo1
	call	carga_grafico_g9b
	ld		iyl,0
	ld		de,#D400 + 512*2
	ld		a,0		;Palette pointer
	ld		ix,bitvision_logo2
	call	carga_grafico_g9b
	ld		a,3
	ld		[#77FF],a		
	ld		iyl,#1
	ld		de,#3E00 + 512*3
	ld		a,0		;Palette pointer
	ld		ix,bitvision_logo3
	call	carga_grafico_g9b
	ld		a,1
	ld		[#77FF],a
	ei
	jp		loop_bitvision_logo
*/








carry_on:
		
		;screen 0
		ld		a,0
		call	#5f

		;cls
		ld		a,0
		ld		bc,40*24
		ld		hl,0
		call	#56
		
		xor		a
		ld		[cheat],a
		call	look_for_other_bitvision_carts_inserted
;;;;;;;;;;;;
;;		ld		a,1
;;		ld		[cheat],a
;;;;;;;;;;;;

	
		
		CALL    G9kDetect
		call    nz,v9990_no_detetected
		call	v9990_detetected

		CALL    G9kReset

		ld		e,000001110b
		call	setup_graphic_mode_and_blitter

		ei
		halt	
		CALL    G9kDisplayDisable
	


		;detect OPL4
		in		a,[#c4]
		inc		a			;#ff?
		jr.		z,skip_opl4
;------------------------------------------------------------
		;di

		;load samples
			;activate reading/writting
			;setup OPL4 (parte FM)
			;enable new2:wave registers						(Manual pag 42)
			ld       a,5
			out      [#c6],a                                ;#c4+2
			ld       a,2
			out      [#c7],a                                ;#c4+2+1

			ld 		bc,#0210				;device ID 0, Wave table header 100b = 5 => from wave 384 to 511 starts at #200000 (Check manual pages 14,15)
			call    write_opl4_port
		   
			;activate channels for samples (sfxs). It will be 3 channels, All channels: 0-23 , selected channels 0,1,2  
			ld      bc,#2001				;channel 0, wave most significant bit (MSB) always 1 ... so 1xxxxxxxxb 
			call    write_opl4_port
			ld      bc,#2101				;channel 1, wave most significant bit (MSB) always 1 ... so 1xxxxxxxxb 
			call    write_opl4_port
			ld      bc,#2201				;channel 2, wave most significant bit (MSB) always 1 ... so 1xxxxxxxxb 
			call    write_opl4_port

			ld      bc,#38F0				;channel 0, octave 15 (max). Play this with FNumber (Check manual page 17). Our samples are 11Kz
			call    write_opl4_port
			ld      bc,#39F0				;channel 1, octave 15 (max). Play this with FNumber (Check manual page 17). Our samples are 11Kz
			call    write_opl4_port
			ld      bc,#3AF0				;channel 2, octave 15 (max). Play this with FNumber (Check manual page 17). Our samples are 11Kz
			call    write_opl4_port
						
			ld      b,2
			call    read_opl4_port
			or      1                                        ;bit 0 to 1 => reading/writting wave memory
		   
;           ld      b,2                                      ;b keeps value
			ld      c,a
			call    write_opl4_port
		   
			;uploading values extracted from openMSX
			;set up wave ram writting address		#200000
			ld      bc,#0320
			call    write_opl4_port
			ld      bc,#0400
			call    write_opl4_port
			ld      bc,#0500
			call    write_opl4_port                              
		   
			

			ld      a,5
loop_load_sram_data:			
			ld      [#77FF],a								;megarom block from #8000
			call	load_16kb_chunk			
			inc		a
			cp		23+5;16+5
			jr.		nz,loop_load_sram_data
		    
		   
		   	;restore regular operation (play music!)
			ld      b,2
			call    read_opl4_port
			and     11111110b                                    ;bit 0 to 0 => reading/writting wave memory disabled
;           ld                            b,2                    ;b keeps value
			ld      c,a
			call    write_opl4_port		;will ret from here

		ld		a,1
		ld		[#77FF],a
;------------------------------------------------------------
skip_opl4:





	ld		hl,0
	ld		[vram_first_pattern_name],hl	
		call	setup_nametable_Aplane


	ld		iyl,0
	ld		de,#0000
	ld		a,2		;Palette pointer
	ld		ix,logoV9990;DATA_BUFFER;sprites_g9b
	call	carga_grafico_g9b



	
	CALL    G9kDisplayEnable
	
.logo_loop:
		call	update_controllers_status	
		;a holds  0P2TRLDU
		bit		4,a
		jr.		nz,.cont
		jp		.logo_loop

.cont:		
		
		CALL    G9kDisplayDisable
		
		;;call	setup_nametable
		
		;;call	load_and_loop_bitvision_logo
		
		ld		a,2
		ld		[#77FF],a

		ld		iyl,0
		ld		de,#0000
		ld		a,2		;Palette pointer
		ld		ix,bitvision_logo0
		call	carga_grafico_g9b
		
		ld		a,1
		ld		[#77FF],a
		
		CALL    G9kDisplayEnable
		
		ld		b,200
.bitvision_loop:		
		halt
		djnz	.bitvision_loop


		;;;;;;;;;;;;;;;;;;;;;;;;;;call	start_v9990_ints_stop_vdp_ints


		CALL    G9kDisplayDisable
		

		call	clean_pattern_model_table





	di
;;;;;;;;;;;;;;;;;;;;;;;planeB background , presentation
		ld		iyl,5
		ld		de,#0000
		ld		a,3		;Palette pointer
		ld		ix,title_background_B_file
		call	carga_grafico_g9b
	ei



	di
;B plane tiles image
		ld		a,28;21
		ld		[#77FF],a
		ld		iyl,4
		ld		de,#0000
		ld		a,3 		;Palette pointer
		ld		ix,background_tiles_G9B ;tiles_file
		call	carga_grafico_g9b
		ld		a,1
		ld		[#77FF],a		
	ei


	
;;;;;;;;;;;;;;;;;;;;;;;;sprites	
	di
		G9kWriteReg G9K_PAT_GEN_TABLE,#02		;P1 sprite generator table at #8000

		call	G9kSpritesEnable
;;;;0-5 pags de 8kb   fix:0,1,   2,3  4,5 NOT ANYMORE
		ld		a,2
		ld		[#77FF],a

		ld		iyl,0
		ld		de,#8000
		ld		a,0		;Palette pointer
		ld		ix,sprites_file
		call	carga_grafico_g9b
		
		ld		a,1
		ld		[#77FF],a

	ei	
		
		

		;no more pink borders
		call	set_border_color_to_pitch_black
		
		
		
		call	clean_mem
		;di  ; already does it
		call	setIM2tableAndHook
		;still di
		
		
		ld		a,4
		ld		[#77FF],a		
		ld		hl,#8000					;opl4 replayer 
		ld		de,opl4_replayer_mem_start
		ld		bc,opl4_replayer_inmegarompage_end-opl4_replayer_inmegarompage_start
		ldir		
		ld		a,1
		ld		[#77FF],a


		call	start_v9990_ints_stop_vdp_ints



;;;;;;;;;;;;;;;;;;;;;;;		

		ld		a,1
		ld		[#77FF],a

		ld		hl,#ff00
		ld		[last_height],hl			;set initially a stupid height !=0
		
		;ei
		ld		hl,#0000					;just in case
		ld		[hi_score],hl
		ld		[hi_score+2],hl




		
		
restart_game:
		di

		call	clean_shield_sprites
		call	clean_last_height_sprite

		call	setup_presentation		
		call	do_presentation		
	
		di
		
		call	clean_mem		


		CALL _msx_opl4_initDriver
		call opl4_isr_start


		ld		hl,mwk_header
		call	load_mwkdata				;populates waves and tones_data RAM variables
		ld		a,3
		ld		[#77FF],a		
		LD HL,MUSICA_opening
		CALL _msx_opl4_playMusic			;start music
		ld		a,1
		ld  	[#77FF],a

		ei

		call	print_bitvision_minilogo




		ld		hl,hi_score_text
		call	update_text_on_plane_A
		ld		hl,#c980+(2*3)
		call	print_text_on_plane_A

		;current_score is BCD we need to move it as ASCII
		ld		ix,hi_score
		ld		iy,text_buffer_to_set_on_VRAM		
		ld		a,8				;4 tiles, 4 double tiles names
		ld		[iy],a
		inc		iy
		repeat	4
		ld		[iy+1],#07
		ld		a,[ix]		
		add		(#a0-32)+'0'		
		ld		[iy],a
[2]		inc		iy
		inc		ix
		endrepeat
		ld		hl,#c980+(2*3)+(8*2)+(1*2)
		call	print_text_on_plane_A

		ld		a,1
		ld		[palette_cycling],a					;switch palette cycling on
		ld		hl,#0008						
		ld		[press_fire_delay_state],hl			;delay, status
		
		push	hl
		call	play_music_chunk
		call	myG9KVSync
		pop		hl
		
		
.reset_palette_round:
		ld		hl,logo_glowing_effect
		ld		[puntero_paleta_logo],hl			;init for the isr int rountine
		ld		b,14
		;ld		c,#4c			;color start
.end:
		push	bc
		push	hl
		call	update_controllers_status	
		pop		hl
		;a holds  0P2TRLDU
		bit		4,a
		jr.		nz,.cont

.after_keyboard
		;G9kWaitVsync


		call	play_music_chunk
		call	myG9KVSync
		call	play_music_chunk
		call	myG9KVSync
		call	play_music_chunk
		call	myG9KVSync



;;;;[3]		call	myG9KVSync

		ld		hl,[press_fire_delay_state]
		dec		l
		jr		nz,.store
		ld		l,#08
		ld		a,h
		cpl			;it doesn't update Z flag 
		or		a
		ld		h,a
		push	hl
		jr		nz,.show
	;hide
		ld		hl,press_fire_to_start_blank
		jr.		.display
.show:	
		ld		hl,press_fire_to_start
.display:
		call	update_text_on_plane_A
		ld		hl,#c880
		call	print_text_on_plane_A		
		pop		hl
.store:
		ld		[press_fire_delay_state],hl


	

		;palette load on the isr

		ld		hl,[puntero_paleta_logo]
		ld		de,3*3
		add		hl,de
		ld		[puntero_paleta_logo],hl
		
		pop		bc
		dec		b
		jr.		z,.reset_palette_round
		
		
		
		jr		.end


.cont:

		call	stop_music

		CALL    G9kDisplayDisable
		call	myG9KVSync

		xor		a
		ld		[palette_cycling],a					;switch palette cycling on
		
		di
		;restore A scroll
		ld		l,0
		G9kWriteReg	G9K_SCROLL_LOW_Y,l
		G9kWriteReg	G9K_SCROLL_HIGH_Y,l
		call	myG9KVSync
		ei

		ld		e,000001110b
		call	setup_graphic_mode_and_blitter
		di
		call	setup_nametable
		call	print_ending_spaceship_on_planeA
		di
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
		;palette 0 , sprites 0
		;palette 1,  sprites 1
		;palette 2,  sprites 2
		;palette 3,  plane A & B 3
		ld		a,16
		ld		hl,pal2_file			;palette start
		ld		c,1
		call	carga_paleta_g9b	

		ld		a,16
		ld		hl,pal3_file			;palette start
		ld		c,2
		call	carga_paleta_g9b			
		
		
		ld		a,28;21
		ld  	[#77FF],a
		ld		a,16
		ld		hl,background_tiles_G9B+#10			;palette start
		ld		c,3
		call	carga_paleta_g9b		
		ld		a,1
		ld  	[#77FF],a

	di
		;we may sync here 
		call	clean_sprites
	ei
		;no more pink borders
		call	set_border_color_to_pitch_black

	
		call	init_reset_game
		
	di
		ld		hl,score_text
		call	update_text_on_plane_A
		ld		hl,#c000 + #80*25 + (14*2)
		call	print_text_on_plane_A
		
		ld		hl,height_text
		call	update_text_on_plane_A
		ld		hl,#c000 + #80*26 - (6*2)
		call	print_text_on_plane_A
		
		
	ei
		ld		a,1
		ld		[update_score_request],a
		call	check_if_update_score






		di

		ld		hl,mwk_header
		call	load_mwkdata				;populates waves and tones_data RAM variables
		ld		a,3
		ld		[#77FF],a		
		LD HL,MUSICA
		CALL _msx_opl4_playMusic
		ld		a,1
		ld  	[#77FF],a
		
		ei


		call	clean_shield_sprites
		call	clean_last_height_sprite



		xor		a
		ld		b,a		
		G9kWriteReg G9K_SCROLL_LOW_Y_B,b	
		G9kWriteReg G9K_SCROLL_HIGH_Y_B,b	
		G9kWriteReg G9K_SCROLL_LOW_X_B,b	
		G9kWriteReg G9K_SCROLL_HIGH_X_B,b	


		ld		hl,255
		ld		[cutre_scrollB],a

		call	init_displayed_map
		call	init_scrollB




		call	write_eight_scroll_VRAM_B		;avoid empty buffer to send to VRAM for the very first time

		CALL    G9kDisplayEnable
		call	myG9KVSync

main_loop:
		
		
		ld		a,[scroll_B_updated]
		or		a
		jr		z,.no_scroll_b
	di
		;;;;call	do_scroll_B_plane

		call	do_scrollB
		call	feed_scrollB	
		call	write_eight_scroll_VRAM_B	


	ei
.no_scroll_b:

	di
	
	
	
		call	render_sprites	
	ei

		call	update_bplane_palette


		xor		a
		ld		[scroll_B_updated],a

		
		ld		a,[update_score_request]
		or		a
		jr		z,.dont_update_score
		xor		a
		ld		[update_score_request],a		;remove request
	di
		ld		hl,#c000+#80*25+19*2+2		
		call	print_text_on_plane_A
		;move height to buffer
		ld		hl,text_buffer_to_set_on_VRAM2
		ld		de,text_buffer_to_set_on_VRAM
		ld		bc,65
		ldir
		ld		hl,#c000+#80*25 +(1*2)
		call	print_text_on_plane_A
		
		
	ei
.dont_update_score:

		ld		hl,character_sprites_attribs
		ld		[current_sprite_attrib_list_pointer],hl
		
		call	process_dead_scene
		call	update_jetpac_available
		call	update_battery_visual_status
		call	bomb_flash_fx
		
		call	setup_shiftdown							;set up shiftdown value
		call	update_scroll_B
		
		call	update_all_elements_on_list				;enemies & platforms

		xor		a
		ld		[kill_all_enemies_at_this_frame],a		;to kill everybody just in current frame

		call	check_on_controller_p1
		
		call	move_player
		call	update_boost_rocket_fire
		call	update_player_sprites_attribs
		call	update_inmunity
		call	update_rocket_on
		call	update_shield_sprites		
		call	update_background_spaceship

		call 	fix_sprite_attribs
		
		call	check_if_update_score
		call	check_if_update_background_palette
		call 	check_if_background_spaceship_showsup

		ld		hl,cycle_counter
		inc		[hl]



		call	play_music_chunk
		call	myG9KVSync		
		call	play_music_chunk
		call	myG9KVSync		



/*
		ld		b,DELAY
.delay_loop:
		ei
		push	bc
		call	play_music_chunk
		call	myG9KVSync		

		pop		bc
		djnz	.delay_loop
*/				
		jp				main_loop





play_music_chunk:
		;setBlueBorder
		ld		a,3					;megarom page where MUSIC is stored
		ld		[#77FF],a		
	;call	opl4_int_han
	call	play_int
		ld		a,1
		ld  	[#77FF],a
		;setBlackBorder
		ret







isr:
	push	hl
	push	de
	push	bc
	push	af
	exx
	ex		af,af'
	push	hl
	push	de
	push	bc
	push	af
	push	iy
	push	ix

	
	
	in		a,[G9K_INT_FLAG]
	and		7
	out		[G9K_INT_FLAG],a
		
		
	bit		0,a
	jr.		z,.no_update		




	
	;first update palette if needed
	ld		a,[palette_cycling]
	or		a
	jr		z,.palette_stuff_done
	
	
		ld		hl,[puntero_paleta_logo]		
		ld		b,3*3
		ld		c,#4c			;color start
		di
		call	load_palette_from_color	
		;;;;;ld		[puntero_paleta_logo],hl  ;;;will be updated whenever is needed on the opening loop
		
	
.palette_stuff_done:	


	ld		hl,music_frame_counter
	dec		[hl]
	jr		nz,.cont
	ld		[hl],10
	;ld		a,[music_frame_counter]					
	;dec		a
	;jr		nz,.cont
	;ld		a,10			;lower ... slower
	;ld		[music_frame_counter],a
	;jr.		.no_update
.cont:
	;ld		[music_frame_counter],a	
	
		
	xor		a
	ld		[int_flag],a		
	

	ld	a,2
	ld  (0x9000),a
.no_update:

		pop ix
		pop iy
		pop af
		pop bc
		pop de
		pop	hl
		
		ex	af,af'
		exx
	
		pop af
		pop bc
		pop de
		pop	hl

	
	ei
	ret






;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;; g9klib bits END


v9990_no_detetected:
		
		ld		bc,26;32
		ld		de,123+4
		ld		hl,error_txt
		call	#5c

		jr			$


v9990_detetected:
		ld		bc,23;36
		ld		de,120+9
		ld		hl,switch_txt
		jp	#5c



error_txt:
	db	"V9990 expansion not found!"		;26

switch_txt:
	db	"Switch to V9990 display"	;23




;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;e - ;bits 3-2 select B plane palette (out of 4), bits 1-0 selects A plane palette (out of 4)
setup_graphic_mode_and_blitter:

	LD      A,G9K_MODE_P1
    LD      BC,G9K_SCR0_4BIT*256 + G9K_SCR0_XIM256
	LD      D,0										; no interlazed (P1 mode doesn't make sense)
	;ld		e,000001111b                           ; Set pallete for layer b on second pallete
													;bits 3-2 select B plane palette (out of 4), bits 1-0 selects A plane palette (out of 4)
	CALL    G9kSetScreenMode	
	
	
	; Set default blitter settings
	G9kWriteReg G9K_ARG,0
	G9kWriteReg G9K_LOP, G9K_LOP_WCSC ;copy as it is
	LD      HL,#00FF;#FFFF
	JP	    G9kSetCmdWriteMask
	
	
	
	
	
	
	
	
	


;indices a la cabecera del fichero g9b
g9b_object_bitdepth	equ 5 ;byte        ; 2,4,8 or 16 bit
g9b_object_colortype	equ 6 ;byte	    ; 0=64 color palette mode,64=256 color fixed ,128=yjk and 192=yuv mode
g9b_object_nrcolors	equ 7 ;byte        ; number of colors in palette mode
g9b_object_width	equ 8 ;word	    ; width
g9b_object_height       equ 10 ;word        ; height
g9b_object_compression	equ 12 ;byte        ; 0 = no compression, other value = compression used
g9b_object_datasize	equ 13 ;d24         ; 24 bit data size
g9b_object_palete_pointer equ 16
;ends

g9b_compression_bitbust equ	1




carga_grafico_g9b:
;carga un fichero G9B en VRAM
; ix: ubicacion del fichero en ROM
; IYL:DE = Vram destination address
;    A = Palette offset in bytes. Only valid with in palette modes
	
	
	ld b,a
    xor a
	out [G9K_REG_SELECT],a
	ld c,G9K_REG_DATA
	out [c],e
	out [c],d
	ld a,iyl
	out [c],a

	ld	c,b    ; c = palette pointer
	ld	a,[ix+g9b_object_nrcolors]
	or	a

	push de
	push ix
	pop hl
	ld e,g9b_object_palete_pointer
	ld d,0
	add hl,de
	;HL contiene el puntero a la paleta
	;si no hay paleta, HL apunta al inicio de los datos de imagen, ya que comparten posición si no hay paleta
	;si hay paleta, HL al terminar, apuntará al inicio de los datos de imagen
	call nz,carga_paleta_g9b
	pop de

	jp	 G9kBitBustLinear
	;cargamos el grafico
	
	;ret






set_border_color_to_pitch_black:

	ld	a,14;g9k_palette_ptr
	out	[G9K_REG_SELECT],a
	xor		a
	out	[G9K_REG_DATA],a
	ld	c,G9K_PALETTE; g9k_palette
	out	[c],a
	out	[c],a
	out	[c],a

	ret






carga_paleta_g9b:
; A = Number of colors
; HL = Pointer to palette
;  C = Palette pointer  (0-3)  ... >3 => ret (you may do this just with 16 colors palettes)

	push af
	ld a,c
	cp 4
	jr.	nc,.exit
.paletavram:
	pop af	
	rrc c
	rrc c ;c*64 (16 colores*4 bytes)
	ld	b,a
	add	a,a
	add	a,b	; number of colors * 3 = size
	ld	b,a    ;bytes a escribir


	ld	a,14;g9k_palette_ptr
	out	[G9K_REG_SELECT],a
	ld	a,c
	out	[G9K_REG_DATA],a
	ld	c,G9K_PALETTE; g9k_palette
	otir
	ret

.exit:
	pop	af
	ld		de,#30			;WARNING, if you skip palette ... it should be for 16 colors always
	add		hl,de
	ret




;hl - pointer to palette RGB . 
;c - color start (0-255) ... first palette from #00 to #3F , next #40 to #7F and so...
;b - number of bytes (regardless that 0)
load_palette_from_color:

	ld	a,14;g9k_palette_ptr
	out	[G9K_REG_SELECT],a
	ld	a,c
	out	[G9K_REG_DATA],a
	ld	c,G9K_PALETTE; g9k_palette
.loop:
	outi
	outi
	outi
	;extra 0			;NOT NEEDED!!
	;xor	a
	;out	[c],a

	ld	a,b
	or	a
	jr	nz,.loop

	ret






G9kBitBustLinear:
	;	LD	HL,CopyRamToVram

G9kBitBust:
	;	LD	[.copyFunction+1],HL

		ld a,[hl]
		ld [blocks],a
		inc hl
		ld [puntero_g9b],hl
.loop:
		ld hl,[puntero_g9b]
		ld a,[hl]
		ld [block_size],a
		inc hl
		ld a,[hl]
		ld [block_size+1],a
		inc hl

		call depack_raw
		; de = address of first byte after decompressed data
		ld [puntero_g9b],hl ;comienzo del siguiente bloque, para el siguiente ciclo


		ld	a,[blocks]
		dec	a
		ld	[blocks],a
		jp	nz,.loop
		ret





; FUNCTION:	depack_raw
;	Depack data that was packed with Bitbuster.
;	Decompresses the RAW data, i.e. the data that is storead after the block
;	count and block size!
;
; ENTRY:
;	HL - Address of packed data
;	DE - Address to depack to
;
; EXIT:
;	HL - Address of first byte after compressed data
;	DE - Address of first byte after decompressed data
;
; MODIFIES:
;	#AF, BC, BC', DE, DE', HL, HL'#
;
depack_raw:
                ld	a,128

depack_loop:    GET_BIT_FROM_BITSTREAM		; get compression type bit
		jp	c,output_compressed	; if set, we got lz77 compression
		ex af,af'
		ld a,[hl]
		out [G9K_VRAM],a
		ex af,af'
		inc hl
		inc e
		jr nz,.no_mas_inc_iylde
		inc d
		jr nz,.no_mas_inc_iylde
		inc iyl
.no_mas_inc_iylde:		
		dec bc
;		ldi				; copy byte from compressed data to destination [literal byte]
l1:
		GET_BIT_FROM_BITSTREAM		; get compression type bit
		jp	c,output_compressed	; if set, we got lz77 compression
		ex af,af'
		ld a,[hl]
		out [G9K_VRAM],a
		ex af,af'
		inc hl
		inc e
		jr nz,.no_mas_inc_iylde
		inc d
		jr nz,.no_mas_inc_iylde
		inc iyl
.no_mas_inc_iylde:		
		dec bc
;		ldi				; copy byte from compressed data to destination [literal byte]
l2:
		GET_BIT_FROM_BITSTREAM		; get compression type bit
		jp	c,output_compressed	; if set, we got lz77 compression
		ex af,af'
		ld a,[hl]
		out [G9K_VRAM],a
		ex af,af'
		inc hl
		inc e
		jr nz,.no_mas_inc_iylde
		inc d
		jr nz,.no_mas_inc_iylde
		inc iyl
.no_mas_inc_iylde:		
		dec bc
;		ldi				; copy byte from compressed data to destination [literal byte]

		jp	depack_loop


;handle compressed data
output_compressed:
; calculate length value
		ld	bc,1
get_gamma_value:
	  	GET_BIT_FROM_BITSTREAM   	; get more bits
	  	jr 	nc,get_gamma_value_end
l3:
	  	GET_BIT_FROM_BITSTREAM   	; get next bit of value from bitstream
	  	rl	c
	  	rl	b
	  	jp 	nc,get_gamma_value  	; repeat unless overflow occurred [=end of block marker]
	  	ret

get_gamma_value_end:
	  	inc 	bc  			; length was stored as length-2 so correct this

		ld	[source_length],bc

		ld	c,[hl]			; get lowest 7 bits of offset, plus offset extension bit
		inc	hl			; to next byte in compressed data

		ld	b,0
		bit	7,c
		jr	z,output_match1		; no need to get extra bits if carry not set

		GET_BIT_FROM_BITSTREAM		; get offset bit 10
		rl	b
l4:
		GET_BIT_FROM_BITSTREAM		; get offset bit 9
		rl	b
l5:
		GET_BIT_FROM_BITSTREAM		; get offset bit 8
		rl	b
l6:
		GET_BIT_FROM_BITSTREAM		; get offset bit 7

		jp	c,output_match2		; since extension mark already makes bit 7 set
		res	7,c			; only clear it if the bit should be cleared
output_match1:  scf
output_match2:	push	hl			; address compressed data on stack

		ex af',af
		ld 	a,iyl
		ld 	iyh,a
		ex af',af
		ld	h,d
		ld	l,e			; destination address in HL...
		sbc	hl,bc			; calculate source address
		jr nc,.no_dec_iyh
.sidec:
		dec iyh
.no_dec_iyh:		
		ld	bc,[source_length]
		;
		ex af,af'
.otro:

.otrobyte:


	        ld a,3
	        out [G9K_REG_SELECT],a
	        ld a,l
	        out [G9K_REG_DATA],a
	        ld a,h
	        out [G9K_REG_DATA],a
	        ld a,iyh
	        out [G9K_REG_DATA],a


		in a,[G9K_VRAM]
		dec bc
		inc l
                jr nz,.no_mas_inc_iyhhl
                inc h
                jr nz,.no_mas_inc_iyhhl
                inc iyh
.no_mas_inc_iyhhl:
		inc e
		jr nz,.no_mas_inc_iylde
		inc d
		jr nz,.no_mas_inc_iylde
		inc iyl
.no_mas_inc_iylde:		
		out [G9K_VRAM],a
		ld a,b
		or c
		jr nz,.otrobyte

		ex af,af'
		;
		;ldir				; transfer data

		pop	hl			; address compressed data back from stack

		GET_BIT_FROM_BITSTREAM		; get compression type bit
		jp	c,output_compressed	; if set, we got lz77 compression
		ex af,af'
		ld a,[hl]
		out [G9K_VRAM],a
		ex af,af'
		inc hl
		inc e
		jr nz,.no_mas_inc_iylde2
		inc d
		jr nz,.no_mas_inc_iylde2
		inc iyl
.no_mas_inc_iylde2:		
		dec bc
	;ldi
l8:
		GET_BIT_FROM_BITSTREAM		; get compression type bit
		jp	c,output_compressed	; if set, we got lz77 compression
		ex af,af'
		ld a,[hl]
		out [G9K_VRAM],a
		ex af,af'
		inc hl
		inc e
		jr nz,.no_mas_inc_iylde
		inc d
		jr nz,.no_mas_inc_iylde
		inc iyl
.no_mas_inc_iylde:		
		dec bc
	;ldi
		jp	depack_loop





;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;









update_boost_rocket_fire:
		ld		a,[rocket_on]
		or		a
		ret		z
		
		ld		a,[rocket_countdown]		;lower byte
		cp		30
		jr		nc,.not_flashing

		ld		a,[music_frame_counter]
		and		00000010b
		rrca								;;Z flag active?
		ret		z							;don't print it this time (will be fading)
		
		
.not_flashing		
		ld		a,[rocket_countdown]		;lower byte
		and		00000100b
		jr		z,.scene0
		;scene1
		ld		a,8*16+8
		jr		.cont
.scene0:
		ld		a,8*16+8+1
.cont:
		push	af
		
		ld		ix,pl1				;set player struct
		
		;update sprite attribs
		;it's 1 sprite only
		ld		iy,[current_sprite_attrib_list_pointer]
		;Y
		ld		a,[ix+PLAYER_STR.y]
		add		32				;below
		ld		[iy],a
		;X
		ld		a,[ix+PLAYER_STR.x]
		add		8				;center
		ld		[iy+2],a
		;pattern
		pop		af
		ld		[iy+1],a
		;attribs
		ld		a,10100000b
		ld		[iy+3],a
		;done
		;increase pointer
		ld		b,0
		ld		c,4
		add		iy,bc					;next sprite attributes
		ld		[current_sprite_attrib_list_pointer],iy
		ld		hl,number_sprites_used_current
		inc		[hl]					;one sprite more!
		ret







update_battery_visual_status:
		ld		a,[flash_battery]
		or		a
		jr		z,.remove
		;show
		ld		hl,flash_battery_sign
		jr		.cont
.remove:
		ld		hl,flash_battery_delete
		
.cont:		
		call	update_text_on_plane_A
		ld		hl,#c000 + #80*25 + 7*2
		call	print_text_on_plane_A		

		
		ret






update_rocket_on:
		ld		a,[rocket_on]
		or		a
		ret		z
		
		ld		ix,pl1
		ld		a,[SDV]
		ld		[ix+PLAYER_STR.velocity],a			;maximun ascension speed
		
		ld		hl,[rocket_countdown]
		dec		hl
		ld		[rocket_countdown],hl
		ld		a,h
		or		l
		ret		nz

		xor		a
		ld		[rocket_on],a
		ld		[inmune_flag],a
		ret




clean_shield_sprites:
		ld		hl,shield_sprites_attribs
		ld		[hl],#ff
		ld		de,shield_sprites_attribs+1
		ld		bc,(4*4)-1
		ldir
		ret


clean_last_height_sprite:
		push	af
		ld		hl,last_height_sprite_attribs
		ld		de,last_height_sprite_attribs+1
		ld		[hl],#ff
		ld		bc,3
		ldir
		pop		af
		ret








update_shield_sprites:
		ld		a,[inmune_flag]
		or		a
		ret		z
		ld		a,[rocket_on]
		or		a
		ret		nz				;if inmune & rocket on ... don't show shield
		

		;flashing shield ? (running out of shield)
		ld		a,[inmune_countdown+1]		;;;upper byte
		or		a
		jr.		nz,.cont
		ld		a,[inmune_countdown]		;;;lower byte
		cp		90
		jr.		nc,.cont
		ld		a,[music_frame_counter]
		and		00000010b
		rrca								;;Z flag active?
		jr.		z,clean_shield_sprites


.cont:		
		ld		a,[inmune_countdown]		;;;lower byte
		and		00000100b
[2]		rrca
		ld		[shield_scene],a			;;TODO: it ought to be removed ...
		ld		ix,shield_sprites_attribs
		ld		iy,pl1
		;y
		ld		a,[iy+PLAYER_STR.y]
		ld		[ix+0],a
		ld		[ix+4],a
		add		16
		ld		[ix+8],a
		ld		[ix+12],a
		;scene		
		ld		a,[shield_scene]
		rlca	;x2
		add		192+12				;base + (scene*2) => base or base+2
		ld		[ix+0+1],a
		inc		a
		ld		[ix+4+1],a
		add		15
		ld		[ix+8+1],a
		inc		a
		ld		[ix+12+1],a
		;x
		ld		a,[iy+PLAYER_STR.x]
		ld		[ix+0+2],a
		ld		[ix+8+2],a
		add		16
		ld		[ix+4+2],a
		ld		[ix+12+2],a
		;;palette
		ld		a,10100000b
		ld		[ix+0+3],a
		ld		[ix+4+3],a
		ld		[ix+8+3],a
		ld		[ix+12+3],a		
		ret












update_inmunity:
		ld		a,[inmune_flag]
		or		a
		ret		z
		ld		a,[rocket_on]
		or		a
		ret		nz				;if inmune & rocket on ... don't show shield
		
		ld		hl,[inmune_countdown]
		dec		hl
		ld		[inmune_countdown],hl
		ld		a,h
		or		l
		ret		nz
		xor		a
		ld		[inmune_flag],a
		;clean sprites
		jr.		clean_shield_sprites
		






;;background_spaceship trigger here!!
check_if_background_spaceship_showsup:
		ld		a,[background_spaceship_on]
		or		a
		ret		nz		;get out if already active

		ld		hl,[height]
		ld		a,h
		or		a
		jr.		z,.h_is_zero
		;h is 1
		ld		a,l
		cp		14			;means height is 270 (or so)
		jr.		z,.show_background_spaceship
		ret
.h_is_zero:
		ld		a,l
		cp		90
		jr.		z,.show_background_spaceship
		cp		90*2		
		jr.		z,.show_background_spaceship
		ret
.show_background_spaceship:
		ld		a,1
		ld		[background_spaceship_on],a
		call	rand
		and		#03
		dec		a	
		jr		nz,.cont1			;1?
		ld		hl,movement_background_spaceship_2
		jr		.carry_on		
.cont1:
		dec		a
		jr		nz,.cont2			;2?
		ld		hl,movement_background_spaceship_1
		jr		.carry_on		
.cont2:		
		ld		hl,movement_background_spaceship_0		;3 or 0
.carry_on:
		ld		[background_spaceship_command_pointer],hl
		ld		d,UFO_COMING_UP
		jp		speak		







;if background_spaceship is on ... this one consumes trajectory and get ready sprite attribs
update_background_spaceship:
		ld		a,[background_spaceship_on]
		or		a
		ret		z
		ld		hl,[background_spaceship_command_pointer]
		
		di
		ld		a,2
		ld		[#77FF],a					;set megarom page
		
		ld		a,[hl]
		cp		#ff					;end of trajectory?
		jr.		z,.disable_background_spaceship
		;regular coordinates list consumption
		;set sprite attribs
		ld		iy,[current_sprite_attrib_list_pointer]
		;X
		ld		[iy+2],a
		add		a,16	
		ld		[iy+2+4],a		
		inc		hl
		;Y
		ld		a,[hl]
		ld		[iy],a
		ld		[iy+4],a
		
		ld		a,1
		ei
		ld		[#77FF],a					;set megarom page


		inc		hl					;get ready list for next iteration
		ld		[background_spaceship_command_pointer],hl
		
		;pattern
		ld		a,(5*16)+4
		ld		[iy+1],a
		inc		a
		ld		[iy+1+4],a
		;attribs
		ld		a,00100000b
		ld		[iy+3],a
		ld		[iy+3+4],a		
		;done
		;increase pointer
		ld		b,0
		ld		c,4*2
		add		iy,bc					;next sprite attributes
		ld		[current_sprite_attrib_list_pointer],iy
		ld		hl,number_sprites_used_current
[2]		inc		[hl]					;one sprite more!
		ret

.disable_background_spaceship:
		ld		a,1
		ei
		ld		[#77FF],a					;set megarom page

		xor		a
		ld		[background_spaceship_on],a
		ret







;TODO: optimize!!!

check_if_update_background_palette:
	ld		hl,[height]
	
	ld		a,h
	cp		1	
	jr		z,.top
		
	ld		a,[last_palette_height_updated]
	ld		b,a
	ld		a,l
	cp		b
	ret		z

	cp		40
	jr		z,.ok
	cp		80
	jr		z,.ok
	cp		120
	jr		z,.ok
	cp		150
	jr		z,.ok
	cp		180
	jr		z,.ok
	cp		210
	jr		z,.ok
	cp		235
	jr		z,.ok
	cp		255
	jr		z,.ok
	ret		nz
	
.top:
	ld		a,[last_palette_height_updated]
	ld		b,a
	ld		a,l
	cp		b
	ret		z

	cp		10
	jr		z,.ok
	cp		20
	jr		z,.ok
	cp		30
	jr		z,.ok
	cp		40
	jr		z,.ok
	cp		50
	jr		z,.ok
	ret		nz



.ok:
	ld		[last_palette_height_updated],a
	
	ld		a,1
	ld		[update_Bplane_palette_flag],a			;flag set
	;get ready
	jp	fade_out_14_palette_colors_make15th_brighter





 ;  HL=pointer to buffer wherin palette data is stored: 1 byte per colour
 ;   C=Palette pointer offset <-El indice se calcula contando cada color con 4 bytes
 ;   B=Number of bytes to read <-Cada color solo usa 3 bytes al leer o escribir 
 ;   B=16*3 <- complete palette

update_bplane_palette:
	ld		a,[update_Bplane_palette_flag]
	or		a
	ret		z
	xor		a
	ld		[update_Bplane_palette_flag],a		;flag reset
	
	ld		hl,paleta_planoB				;starts already in the color 1 (no color 0)
	ld		c,#c0+4
	ld		b,15*3
	jp		my_writepalette








do_presentation:
;el tio esperando como 3 sg o asi cambio de escena cada 0.5 sg

		;hide logo
		ld		l,#60
		G9kWriteReg	G9K_SCROLL_LOW_Y,l
		ld		h,#39
		G9kWriteReg	G9K_SCROLL_HIGH_X,h

		xor		a
		ld		[number_sprites_used_prev],a
		ld		hl,0
		ld		[number_bytes_spat_with_ff_to_send],hl
		

		;heap1 will store current X as temporary var
		ld		a,16
		ld		[heap1],a
		


		ld		b,4
.loop_waiting:
		push	bc
		
		;wait 0
		ld		hl,green_guy_standingup_scene0
		ld		b,1*30
		call	update_presentation_scene


		call	update_controllers_status	
		;a holds  0P2TRLDU
		bit		4,a
		jr.		nz,.jump_logo_stuff_fix_stack

		
		;wait 1
		ld		hl,green_guy_standingup_scene1
		ld		b,1*30
		call	update_presentation_scene


		call	update_controllers_status	
		;a holds  0P2TRLDU
		bit		4,a
		jr.		nz,.jump_logo_stuff_fix_stack

		
		pop		bc
		djnz	.loop_waiting
		
		
		
		xor		a				;UFO x
		ld		[heap1+2],a
			
		ld		a,2
		ld		[number_sprites_used_prev],a		
		;ld		[number_bytes_spat_with_ff_to_send],a			
		
		
		
		;;ld		bc,$0201			;
		;;call	ttsfx_psg_start		
		ld		d,UFO_COMING_UP
		call	speak
		
		ld		b,39
.loop_ufo1
		push	bc

		ld		hl,UFO_scene
		ld		de,character_sprites_attribs
		ld		bc,4*2
		ldir
		
		ld		a,[heap1+2]
		add		6
		ld		[heap1+2],a
		ld		b,a
		ld		a,[character_sprites_attribs+2]
		add		b
		ld		[character_sprites_attribs+2],a
		add		16
		ld		[character_sprites_attribs+2+4],a

		call	render_sprites
		
		ld		b,5
.loop_delay_ufo
		ei
		call	myG9KVSync

		call	update_controllers_status	
		;a holds  0P2TRLDU
		bit		4,a
		jr.		nz,.jump_logo_stuff_fix_stack

		djnz		.loop_delay_ufo
		di
		
		pop		bc
		djnz	.loop_ufo1
		
		
		xor		a
		ld		[number_sprites_used_prev],a
		ld		hl,4*2
		ld		[number_bytes_spat_with_ff_to_send],hl
		
		
		ld		hl,character_sprites_attribs
		ld		a,#ff
		ld		[hl],a
		ld		de,character_sprites_attribs+1
		ld		bc,7
		ldir
		




;walking
		ld		b,8
.loop_walking:		
		push	bc

		ld		a,[heap1]
		add		6
		ld		[heap1],a
		
		
		;;ld		bc,$0502			;
		;;call	ttsfx_psg_start	
		ld		d,STEP1
		call	speak

		
		;walking 0
		ld		hl,green_guy_walking_scene0
		ld		b,1*8
		call	update_presentation_scene

		;;check trigger
		call	update_controllers_status	
		bit		4,a
		jr.		nz,.jump_logo_stuff_fix_stack


		ld		a,[heap1]
		add		6
		ld		[heap1],a




		;walking 1
		ld		hl,green_guy_walking_scene1
		ld		b,1*8
		call	update_presentation_scene

		;;check trigger
		call	update_controllers_status	
		bit		4,a
		jr.		nz,.jump_logo_stuff_fix_stack


		ld		a,[heap1]
		add		6
		ld		[heap1],a


		ld		d,STEP2
		call	speak



		;walking 2
		ld		hl,green_guy_walking_scene2
		ld		b,1*8
		call	update_presentation_scene

		;;check trigger
		call	update_controllers_status	
		bit		4,a
		jr.		nz,.jump_logo_stuff_fix_stack


		ld		a,[heap1]
		add		6
		ld		[heap1],a


		;walking 3
		ld		hl,green_guy_walking_scene3
		ld		b,1*8
		call	update_presentation_scene


		;;check trigger
		call	update_controllers_status	
		bit		4,a
		jr.		nz,.jump_logo_stuff_fix_stack


		pop		bc
		djnz	.loop_walking



;flying!
		ld		b,3
		ld		a,-2
		ld		[heap1+1],a
		
		
		
.loop_flying:
		push	bc

		ld		hl,green_guy_flying_scene0
		ld		de,player_sprites_attribs
		ld		bc,4*4
		ldir	
		
		ld		a,[heap1+1]
		add		a,a
		ld		[heap1+1],a
		call	update_y_coord_for_animation	
		ld		a,[heap1]
		add		4
		ld		[heap1],a		
		call	update_x_coord_for_animation	
		call	render_sprites


		ld		d,JET_IGNITION
		call	speak


		ld		b,10
		ei
.loop_1
		call	myG9KVSync

		call	update_controllers_status	
		;a holds  0P2TRLDU
		bit		4,a
		jr.		nz,.jump_logo_stuff_fix_stack

		djnz		.loop_1
		di	

		ld		hl,green_guy_flying_scene1
		ld		de,player_sprites_attribs
		ld		bc,4*4
		ldir	


		ld		a,[heap1+1]
		add		a,a
		ld		[heap1+1],a
		call	update_y_coord_for_animation	
		ld		a,[heap1]
		add		4
		ld		[heap1],a		
		call	update_x_coord_for_animation	
		call	render_sprites

		ld		b,10
		ei
.loop_2:

		call	myG9KVSync

		call	update_controllers_status	
		;a holds  0P2TRLDU
		bit		4,a
		jr.		nz,.jump_logo_stuff_fix_stack


		djnz		.loop_2
		di
		
		pop		bc
		djnz	.loop_flying



.jump_logo_stuff:
		
		call	clean_sprites	
		ei
		call	myG9KVSync


		;show logo
		ld		l,#6c
		;ld		h,0
.logo_scroll_loop:
		G9kWriteReg	G9K_SCROLL_LOW_Y,l
		;G9kWriteReg	G9K_SCROLL_HIGH_X,h		
		call	myG9KVSync
[4]		dec		l
		jr		nz,.logo_scroll_loop

		ld		l,0
		G9kWriteReg	G9K_SCROLL_LOW_Y,l
		call	myG9KVSync

		ld		l,#40
		G9kWriteReg	G9K_SCROLL_HIGH_Y,l
		ld		l,#FF
.logo_scroll_loop2:
		G9kWriteReg	G9K_SCROLL_LOW_Y,l
		call	myG9KVSync
[4]		dec		l
		ld		a,l
		cp		#d9
		jr		nc,.logo_scroll_loop2


		;ld		l,#FF
.logo_scroll_loop3:
		G9kWriteReg	G9K_SCROLL_LOW_Y,l
		call	myG9KVSync
[2]		inc		l
		ld		a,l
		cp		#e9
		jr		c,.logo_scroll_loop3


.logo_scroll_loop4:
		G9kWriteReg	G9K_SCROLL_LOW_Y,l
		call	myG9KVSync
[2]		dec		l
		ld		a,l
		cp		#d9
		jr		nz,.logo_scroll_loop4

		di

		ret


.jump_logo_stuff_fix_stack:
		pop		af
		jr.		.jump_logo_stuff










;a - delta y
update_y_coord_for_animation:
		ld		ix,player_sprites_attribs
		ld		b,a
		ld		a,[ix]			;x
		add		b
		ld		[ix],a
		ld		a,[ix+4]			;x
		add		b
		ld		[ix+4],a
		ld		a,[ix+8]			;x
		add		b
		ld		[ix+8],a
		ld		a,[ix+12]			;x
		add		b
		ld		[ix+12],a
		ret



update_x_coord_for_animation:
		ld		ix,player_sprites_attribs
		ld		a,[heap1]
		ld		b,a
		ld		a,[ix+2]			;x
		add		b
		ld		[ix+2],a
		ld		a,[ix+2+4]			;x
		add		b
		ld		[ix+2+4],a
		ld		a,[ix+2+8]			;x
		add		b
		ld		[ix+2+8],a
		ld		a,[ix+2+12]			;x
		add		b
		ld		[ix+2+12],a
		ret






;b - delay
;hl- scene
update_presentation_scene:
		push	bc
		;ld		hl,green_guy_walking_scene3
		ld		de,player_sprites_attribs
		ld		bc,4*4
		ldir	
		
		call	update_x_coord_for_animation	
		call	render_sprites

		pop		bc
		;ld		b,1*10
		ei
.loop
		call	myG9KVSync
		djnz		.loop
		di

		ret





BASE_Y		equ		132



;Will be copied to RAM because of X update
green_guy_standingup_scene0:
		db		BASE_Y,36,0,0,  BASE_Y,37,16,0,  BASE_Y+16,36+16,0,0,  BASE_Y+16,37+16,16,0
green_guy_standingup_scene1:
		db		BASE_Y,36+2,0,0,  BASE_Y,37+2,16,0,  BASE_Y+16,36+16+2,0,0,  BASE_Y+16,37+16+2,16,0
		
green_guy_walking_scene0:
		db		BASE_Y,36+4,0,0,  BASE_Y,37+4,16,0,  BASE_Y+16,36+16+4,0,0,  BASE_Y+16,37+16+4,16,0
green_guy_walking_scene1:
		db		BASE_Y,36+4+2,0,0,  BASE_Y,37+4+2,16,0,  BASE_Y+16,36+16+4+2,0,0,  BASE_Y+16,37+16+4+2,16,0
green_guy_walking_scene2:
		db		BASE_Y,36+4+4,0,0,  BASE_Y,37+4+4,16,0,  BASE_Y+16,36+16+4+4,0,0,  BASE_Y+16,37+16+4+4,16,0
green_guy_walking_scene3:
		db		BASE_Y,36+4+6,0,0,  BASE_Y,37+4+6,16,0,  BASE_Y+16,36+16+4+6,0,0,  BASE_Y+16,37+16+4+6,16,0

green_guy_flying_scene0:
		db		BASE_Y,4,0,0,  BASE_Y,5,16,0,  BASE_Y+16,4+16,0,0,  BASE_Y+16,5+16,16,0
green_guy_flying_scene1:
		db		BASE_Y,4+2,0,0,  BASE_Y,5+2,16,0,  BASE_Y+16,4+16+2,0,0,  BASE_Y+16,5+16+2,16,0


UFO_scene:
		db		0,84,0,0, 0,85,16,0




;from #50000 B plane background tiles
;sprites already loaded with game logo from #8000
setup_presentation:
		;setup pals
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
		;palette 0 , sprites 0			;fixed during the whole game
		;palette 1,  sprites 1
		;palette 2,  sprites 2
		;palette 3,  plane A & B 3		

		di
		ld		e,000001101b						;plane A palette 1, Plane B palette 3 (main sprites always palette 0 during the game)
		call	setup_graphic_mode_and_blitter
		
		;LOGO palette (plane A)
		ld		a,16
		ld		hl,pal_title_logo_file			;palette start
		ld		c,1
		call	carga_paleta_g9b	
		
		;background palette (plane B)
		ld		a,16
		ld		hl,title_background_B_file+#10			;palette start
		ld		c,3
		call	carga_paleta_g9b	

		;setup tiles on PNT (A & B)
		
		;first B plane
		;[vram_first_pattern_name] - first pattern name	
		ld		hl,2048
		ld		[vram_first_pattern_name],hl
		call	setup_nametable_Bplane

		call	clean_A_name_table
		call	write_gamelogo_on_Aplane


		ld		hl,0
		ld		[b_cutre_scroll],hl
		call	do_scroll_B_plane

		call	clean_sprites
		ei
		call	myG9KVSync

		CALL    G9kDisplayEnable

		ret





;with tile 0
clean_A_name_table:
		ld		e,#7
		ld		hl,#c000			
		CALL	G9kSetVramWrite

		ld		de,#2000

		LD		C,G9K_VRAM	
.loop:
		xor		a
		out		[c],a
		dec		de
		ld		a,d
		or		e
		jr		nz,.loop

		ret






write_gamelogo_on_Aplane:
;those tiles where loaded with the sprite image, but we are not going to use them as sprites. It will be a bunch of tiles, easier to scroll
;tile Y=18 to 28 (10 rows) , width 20 tiles (from 0 to 19)
;sprites pic is loaded at #8000 on the VRAM so, first tile there is 1024 
;18*32 tiles per row = 576 
;1024+576=1600 it's the first tile for this big square

		ld		e,#7
		ld		hl,#c000			
		push	hl
		CALL	G9kSetVramWrite

		;LD		C,G9K_VRAM	
		ld		hl,#640

		ld		b,11				;rows
.row_loop:
		push	bc
		ld		b,20				;tiles per row		
		LD		C,G9K_VRAM	
.loop:
		ld		a,l
		out		[c],a
		ld		a,h
		out		[c],a
		inc		hl
		
		djnz	.loop

		ld		d,0
		ld		e,32-20			
		add		hl,de
		ld		[vram_first_pattern_name],hl

		pop		bc

		pop		hl
		ld		d,0
		ld		e,32*2*2 ;(2 bytes per tile and right side plane *2) = #80
		add		hl,de
		
		ld		e,#7
		;ld		hl,#c000			
		CALL	G9kSetVramWrite

		push	hl


		ld		hl,[vram_first_pattern_name]	;next tile number

		djnz	.row_loop



		pop		hl		;leave stack ok

		ret











;updates text_buffer_to_set_on_VRAM with the current score
check_if_update_score:
		ld		a,[update_score_request]
		or		a
		ret		z
		
		;current_score is BCD we need to move it as ASCII
		ld		ix,current_score
		ld		iy,text_buffer_to_set_on_VRAM		
		ld		a,8				;4 tiles, 4 double tiles names
		ld		[iy],a
		inc		iy
	
		repeat	4
		ld		[iy+1],#07
		ld		a,[ix]		
		add		(#a0-32)+'0'		
		ld		[iy],a
[2]		inc		iy
		inc		ix
		endrepeat
		


		ld		ix,current_height
		ld		iy,text_buffer_to_set_on_VRAM2		
		ld		a,8				;4 tiles, 4 double tiles names
		ld		[iy],a
		inc		iy
	
		repeat	4
		ld		[iy+1],#07
		ld		a,[ix]		
		add		(#a0-32)+'0'		
		ld		[iy],a
[2]		inc		iy
		inc		ix
		endrepeat



		ret






;b- value to add
;c - position  
add_height:
	ld hl,current_height - 2560	
	jp	add_score.common_code


;b- value to add
;c - position  
add_score:
	ld hl,current_score - 2560
.common_code:
	ld a,b
	ld b,10
	add hl,bc
	add (hl)
	ld (hl),a
	sub b
	ret c
	ld (hl),a
	inc c
.add_loop:
	dec c
	ret z
	dec hl		;; You can test the value in C here to determine when to increment lives (eg. ld a,c:cp 2:call z,inc_lives)
	inc (hl)
	ld a,(hl)
	sub b
	ret nz
	ld (hl),a
	jr .add_loop  






;hl - text to print on text_buffer_to_set_on_VRAM. text should end with 0
;updates text_buffer_to_set_on_VRAM with the right tiles names & text_buffer_to_set_on_VRAM2
update_text_on_plane_A:
		ld		b,0			;set counter to 0
		ld		iy,text_buffer_to_set_on_VRAM+1			;pointing to first byte		
.loop:
		ld		a,[hl]
		cp		0
		jr		z,.set_number_of_bytes
		ld		[iy+1],#07					;first character ' ' is pattern #07a0
		;32->a0, 33->a1 ...
		add		(#a0-32)
		ld		[iy],a
		inc		hl
[2]		inc		iy		
[2]		inc		b
		jr.		.loop

.set_number_of_bytes:
		ld		a,b
		ld		[text_buffer_to_set_on_VRAM],a
		;done, updated
		ret








;hl - the whole vram address is 7CXXX ... the 7 is gonna be on always, so hl=CXXX
;			text_buffer_to_set_on_VRAM must be up to date
print_text_on_plane_A:

		ld		e,#7
		;ld		hl,#C000
		CALL	G9kSetVramWrite

		ld		C,G9K_VRAM
		ld		a,[text_buffer_to_set_on_VRAM]
		ld		b,a					;number of bytes set
		ld		hl,text_buffer_to_set_on_VRAM+1		;skip number of bytes 
		otir		

		ret






process_dead_scene:

		;;just in case 						;;TODO: remove if not needed
		call	clean_shield_sprites

		;checks if our player is really low (because was hit by an enemy and is falling or is falling)
		;if so triggers the falling down scene

		ld		a,[its_player_dead]
		or		a
		jr.		z,.check_if_very_low
		;ok...this guy is dead... Is he already falling?
		cp		DEAD_BECAUSE_OF_FALLING
		jr		z,.end							;die straight away
		ld		hl,falling_counter
		dec		[hl]
		ld		a,[hl]
		cp		200
		jr		z,.end
		
		ld		hl,[b_cutre_scroll]
[4]		inc		hl
		ld		[b_cutre_scroll],hl		
		
		ld		hl,[cutre_scrollB]
[4]		inc		hl
		ld		[cutre_scrollB],hl		

		ld		a,1
		ld		[scroll_B_updated],a		
		ret

.end:
		ld		hl,game_over_text
		call	update_text_on_plane_A
		ld		hl,#c000+#80*12 + 4*2
		call	print_text_on_plane_A

		;if falling and flashing , restore palette
		ld		a,1
		ld		[update_Bplane_palette_flag],a			;flag set
		call	update_bplane_palette
		ld		hl,[height]
		ld		[last_height],hl						;save height

		ld		ix,hi_score
		ld		iy,current_score
		ld		a,[ix]
		cp		[iy+0]				;hiscore - score  , nC-> hiscore is greater
		jr		z,.cont_0
		jr		c,.new_high_score
		jr.		.after_high_score
.cont_0:
		ld		a,[ix+1]
		cp		[iy+1]				
		jr		z,.cont_1
		jr		c,.new_high_score
		jr.		.after_high_score
.cont_1:
		ld		a,[ix+2]
		cp		[iy+2]				
		jr		z,.cont_2
		jr		c,.new_high_score
		jr.		.after_high_score
.cont_2:
		ld		a,[ix+3]
		cp		[iy+3]				
		jr		c,.new_high_score
		jr.		.after_high_score

.new_high_score:
		ld		hl,current_score
		ld		de,hi_score
		ld		bc,4
		ldir


.after_high_score:
		ld		b,200
.delay_loop_2:
		push	bc
		call	play_music_chunk
		pop		bc
		call	myG9KVSync
		djnz	.delay_loop_2

.end_1:
		call	play_music_chunk
		call	myG9KVSync
		call	update_controllers_status	
		;a holds  0P2TRLDU
		bit		4,a
		jr.		nz,.restart
		jr		.end_1
		

.restart:
		call	stop_music
		pop		af				;reset stack
		ei
		;;;;call	replay_pause
		CALL    G9kDisplayDisable
		call	myG9KVSync
		di
		;;;;call	replay_route		; first outout data
		;;;;call	replay_play			; calculate next output			
		ei
		ld		a,2
		ld  	(0x9000),a



		/*
		ld		hl,game_over_text
		call	update_text_on_plane_A
		ld		hl,#c000+#80*12 + 4*2
		call	print_text_on_plane_A
		ld		b,200
.delay_loop:
		call	myG9KVSync
		djnz	.delay_loop
		*/
		;di
		;int restore to nothing
		;ld	a,0xc3
		;ld	(0xFD9A),a
		
		;ei
		
		
		
		jp		restart_game ;BEGIN



.check_if_very_low:
		;if player y very low ...dead!
		ld		ix,pl1
		ld		a,[ix+PLAYER_STR.y]
		cp		212
		ret		nz
		ld		a,DEAD_BECAUSE_OF_FALLING
		ld		[its_player_dead],a
		
		;;;ld		bc,$0201			;
		;;;;;;call	ttsfx_scc_start		
		ld		d,FALLING
		jp		speak
					;next time wont come here













update_jetpac_available:
		ld		ix,pl1
		ld		a,[ix+PLAYER_STR.jetpac_available]
		or		a		
		jr		z,.available
		;not available at the moment
		dec		a
		ld		[ix+PLAYER_STR.jetpac_available],a
		ld		b,69				;greyed out
		ld		c,01100000b			;palette
		jr		.cont
.available:		
		ld		b,68				;jetpac on
		ld		c,00100000b					;palette
.cont:		
		;update sprite attribs
		;it's 1 sprite only
		ld		iy,[current_sprite_attrib_list_pointer]
		;Y
		;ld		a,-2;xor		a
		ld		a,211-16-2
		ld		[iy],a
		;X
		ld		a,255-(16*5)-(8*5)
		ld		[iy+2],a
		;pattern
		ld		[iy+1],b
		;attribs
		ld		[iy+3],c
		;done
		;increase pointer
		ld		b,0
		ld		c,4
		add		iy,bc					;next two sprites attributes
		ld		[current_sprite_attrib_list_pointer],iy
		ld		hl,number_sprites_used_current
		inc		[hl]					;one sprite more!

		ret







setup_shiftdown:
		ld		ix,pl1
		
;		ld		a,[rocket_on]
;		or		a
;		jr		nz,.rocketison
;		ld		b,40
;		jr.		.goto_extracheck
;.rocketison:
;		ld		b,64
;.goto_extracheck:		
		
		;extra check
		ld		a,[ix+PLAYER_STR.y]
		;cp		b;;;;;64;;;;;40;;;;40;;;32								;;;;;;;;;;;;;;;;;;;;when starts to push the scroll 
		cp		40
		jr.		c,.scroll_emergency_too_high

		ld		a,[ix+PLAYER_STR.velocity]
		bit		7,a
		jr.		z,.zero_or_positive
.negative:
		;negative
		
		;generate enemy?
		ld		hl,[last_score_enemy_rendered]
		ex		de,hl
		ld		hl,[height]
		ld		a,d
		cp		h
		jr		nz,.maybe_generate_enemy
		ld		a,e
		cp		l
		jr		z,.dont_generate_enemy			;so last_score_enemy_rendered == height
		;so 	last_score_enemy_rendered != height
.maybe_generate_enemy:
		ld		a,[enemy_generation_mask]
		ld		b,a								;mask on b
		;check on l reg ... if and with something ...generate it!
		ld		a,l
		and		b;00000001b			;every 64?	;apply mask
		jr		nz,.dont_generate_enemy
		call	rand
		and		00000011b
		call	generate_enemy

		ld		hl,[height]
		ld		[last_score_enemy_rendered],hl
		
		
		
		
		
.dont_generate_enemy:		
		;generate plaform?
		ld		a,1
		ld		[shiftDown],a
		ld		a,[samePlatform]				;maybe it's going to scroll platforms
		or		a
		ret		nz								;ret if sameplatform true (it's not going to advance platforms)
		
		
		ld		a,[maxCreationCounter]			;get ready for later
		ld		c,a								;c ready (*)
		;update	creationCounter and friends!
		ld		a,[BSDS]		;how many y pixels platforms are pushed!
		ld		b,a
		ld		a,[creationCounter]
		add		b		
		ld		[creationCounter],a
			
		;compare 2 16 bits number
		cp		c				;from 30*1 to 30*3 or a little bit more   (*)
		jr.		c,.skip

		;shall we create a new one?
		;
		;first check if too many platforms already (MAX_NUMBER_CHARACTERS)
		ld		a,[number_platforms]
		cp		MAX_NUMBER_PLATFORMS
		jr.		nc,.skip								;nc->number_platforms>MAX_NUMBER_CHARACTERS -> don't build more
	
		
		;call	rand
		;and		00001111b
		;cp		4
		;if creation counter greater ,,,
		;jr.		nz,.skip
		
		;creation counter greater
		xor		a
		ld		[creationCounter],a					;reset creation counter



		;generate live platform		
		;ld		a,[cycle_counter]
		;and		00000011b
		
		call	plaform_skill_level_generator
		
		;a holds platform type (0-3)
		call	create_random_live_platform



		ld		hl,number_platforms
		inc		[hl]								;update number of platforms		
		

        ld		bc,#0103							;score ... 1 points
        call	add_score	
        ld		bc,#0103							;height ... 1 more
        call	add_height	        	
		ld		a,1
		ld		[update_score_request],a


		;update non item creation logic
		ld		a,[flash_battery_already_generated]
		or		a
		jr		z,.check_rocket
		;;checking flash
		ld		hl,flash_battery_to_allow_generation_coundown
		dec		[hl]
		jr		nz,.check_rocket
		xor		a
		ld		[flash_battery_already_generated],a			;reset!

.check_rocket:
		ld		a,[rocket_already_generated]
		or		a
		jr		z,.check_inmune
		;;checking rocket
		ld		hl,rocket_to_allow_generation_coundown
		dec		[hl]
		jr		nz,.check_inmune
		xor		a
		ld		[rocket_already_generated],a			;reset!

.check_inmune:
		ld		a,[inmune_already_generated]
		or		a
		jr		z,.carry_on_inc_height
		;;checking inmune
		ld		hl,inmune_to_allow_generation_coundown
		dec		[hl]
		jr		nz,.carry_on_inc_height
		xor		a
		ld		[inmune_already_generated],a			;reset!




.carry_on_inc_height:
		ld		hl,[height]
		inc		hl
		ld		[height],hl				;inc height		;TODO:temporary code!!
		push	hl
		;let's spawn height
		ld		a,[last_height]
		cp		l
		jr		nz,.last_height_stuff_done
		ld		a,[last_height+1]
		cp		h
		jr		nz,.last_height_stuff_done
		;if we're here ... reached same height as last_height
		;spawn last_height memory str
		call	spawn_last_height
		
.last_height_stuff_done:		
		pop		hl
		
	
	
		
		
		
		
;hl - number to compare
;[ix] - lower word number
;[ix+2] - upper word numbe
		ld		ix,gameplay_level
		call	its_between_word
		or		a
		jr		nz,.apply_gameplay_level
		;;jp		game_ending_scene;;;;;;;;;;;;;;
		ld		ix,gameplay_level+9
		call	its_between_word
		or		a
		jr		nz,.apply_gameplay_level		
		ld		ix,gameplay_level+(2*9)
		call	its_between_word
		or		a
		jr		nz,.apply_gameplay_level
		ld		ix,gameplay_level+(3*9)
		call	its_between_word
		or		a
		jr		nz,.apply_gameplay_level
		ld		ix,gameplay_level+(4*9)
		call	its_between_word
		or		a
		jr		nz,.apply_gameplay_level
		ld		ix,gameplay_level+(5*9)
		call	its_between_word
		or		a
		jr		nz,.apply_gameplay_level
		ld		ix,gameplay_level+(6*9)
		call	its_between_word
		or		a
		jr		nz,.apply_gameplay_level

		ld		ix,gameplay_level+(7*9)
		call	its_between_word
		or		a
		jr		nz,.apply_gameplay_level
;if here ... game is sucessfully finished!

		;ld		ix,gameplay_level+(8*9)
		;call	its_between_word
		;or		a
		;jr		nz,.apply_gameplay_level

		jp		game_ending_scene

		
		;jr			$							;ERROR!!
		
		
.apply_gameplay_level:
		ld		[current_skill_level_pointer],ix
		ld		a,[ix+4]
		
		
.assign_new_mask:		

		ld		[enemy_generation_mask],a
		
		
.carry_on:		
		;(******) USED here ... 
		ld		a,[height]			;height lower byte
		;l reg holds the right value --- not anymore!
		and		00000011b
		;or		a
		ret		nz
		ld		a,[maxCreationCounter]
		cp		30*3							;maximun... more than this could make the game impossible
		ret		z
		inc		a
		ld		[maxCreationCounter],a
		
		


.skip:

		
		
		ret
		
		
.zero_or_positive:
		xor		a
		ld		[shiftDown],a
		ret								;it's not going to scroll platforms for sure

.scroll_emergency_too_high
		xor		a
		ld		[samePlatform],a
		jr.		.negative














game_ending_scene:
;;		cleans player fore sprite layer
		call	clean_shield_sprites
		
;;;cleans score
		ld		hl,score_text_delete
		call	update_text_on_plane_A
		ld		hl,#c000 + #80*25 + (14*2)
		call	print_text_on_plane_A

;;cleans height
		ld		hl,score_text_delete
		call	update_text_on_plane_A
		ld		hl,#c000 + #80*26 - (6*2)
		call	print_text_on_plane_A


		ld		hl,score_text_delete
		call	update_text_on_plane_A
		ld		hl,#c000+#80*25 +(1*2)
		call	print_text_on_plane_A


		di
		ld		a,2
		ld		[#77FF],a

		;palette change
		;palette 2 (the third!)
		ld		a,16
		ld		hl,sprites_file+#10			;palette start
		ld		c,2
		call	carga_paleta_g9b	
		
		ld		a,1
		ld		[#77FF],a
		ei
		
		
		ld		l,#FF

.loop:
		push	hl
		call	play_music_chunk
		pop		hl

		call	myG9KVSync
		G9kWriteReg	G9K_SCROLL_LOW_Y,l
		
		dec		l
		ld		a,l
		cp		128						;half screen
		jr		nz,.loop
		
		
.move_player_to_center:		
;Y
		ld		a,[ix+PLAYER_STR.y]
		cp		90
		jr		z,.done
		jr		nc,.reduce_y
		;increase_y
		inc		a
		jr		.cont
.reduce_y:
		dec		a
.cont:	
		ld		[ix+PLAYER_STR.y],a
.done:

;X
		ld		a,[ix+PLAYER_STR.x]
		cp		128-16
		jr		z,.done_2
		jr		nc,.reduce_x
		;increase_x
		inc		a
		jr		.cont_2
.reduce_x:
		dec		a
.cont_2:	
		ld		[ix+PLAYER_STR.x],a
.done_2:

			
		call	update_player_sprites_attribs

		call	play_music_chunk
		call	myG9KVSync
		call	render_sprites
		
		ld		a,[ix+PLAYER_STR.y]
		cp		90
		jr.		nz,.move_player_to_center
		ld		a,[ix+PLAYER_STR.x]
		cp		128-16
		jr.		nz,.move_player_to_center
		
.end_player_movement:
		;show funny scene
		
		;remove all sprites
		call	clean_sprites	
		xor		a
		ld		[number_sprites_used_prev],a
		ld		hl,0
		ld		[number_bytes_spat_with_ff_to_send],hl
		
		
		
		ld		iy,player_sprites_attribs
		ld		a,82
		ld		[ix+PLAYER_STR.y],a
		ld		a,128-16-8
		ld		[ix+PLAYER_STR.x],a
		
		ld		a,128
		ld		[heap1+1],a					;will be A scroll Y
		
.move_spaceship_and_player:
		;y
		ld		a,[ix+PLAYER_STR.y]
		ld		[iy],a
		ld		[iy+4],a
		ld		a,#ff				;hidden
		ld		[iy+8],a
		ld		[iy+12],a
		
		;x
		ld		a,[ix+PLAYER_STR.x]
		ld		[iy+2],a
		add		a,16
		ld		[iy+4+2],a
		ld		a,#ff
		ld		[iy+8+2],a			;just top
		ld		[iy+12+2],a			;just top

		;scene, easy
		ld		a,36
		ld		[iy+1],a
		inc		a
		ld		[iy+4+1],a
		ld		a,#ff
		ld		[iy+8+1],a
		ld		[iy+12+1],a

		;attribs
		ld		a,00000000b			;last two bits, palette number, bits 5&4 sprite priority (00=> front of A and B)
		ld		[iy+3],a
		ld		[iy+4+3],a
		ld		[iy+8+3],a
		ld		[iy+12+3],a

		ld		a,[heap1+1]
		inc		a
		ld		b,a
		ld		[heap1+1],a
		jr		z,.end_end_end

		ld		a,[ix+PLAYER_STR.y]
		dec		a
		ld		[ix+PLAYER_STR.y],a

		push	bc
		push	af
		push	ix
		push	iy
		call	play_music_chunk
		pop		iy
		pop		ix
		pop		af
		pop		bc
		call	myG9KVSync		

		G9kWriteReg	G9K_SCROLL_LOW_Y,b

		call	render_sprites

		jp		.move_spaceship_and_player


.end_end_end:
		;restore A plane
		ld		l,0
		G9kWriteReg	G9K_SCROLL_LOW_Y,l
		G9kWriteReg	G9K_SCROLL_HIGH_Y,l

		;palette change
		;palette 2 (the third!)
		ld		a,16
		ld		hl,pal3_file			;palette start
		ld		c,2
		call	carga_paleta_g9b	


		ld		hl,final_message
		call	update_text_on_plane_A
		ld		hl,#c000 + #80*12 + 2*1
		call	print_text_on_plane_A
		
.inf_loop:
		call	play_music_chunk
		call	myG9KVSync


		jp		.inf_loop












;based on current_skill_level_pointer
;returns a random plaform id (0-3)
plaform_skill_level_generator:

		call	rand
		ld		d,a				;save for later
		
		ld		ix,[current_skill_level_pointer]
		
		ld		b,0
		ld		c,[ix+5]
		call	its_between_byte
		or		a
		jr		nz,.ret_0

		ld		b,[ix+5]
		ld		c,[ix+6]
		ld		a,d
		call	its_between_byte
		or		a
		jr		nz,.ret_1

		ld		b,[ix+6]
		ld		c,[ix+7]
		ld		a,d
		call	its_between_byte
		or		a
		jr		nz,.ret_2
		;ret_3
		ld		a,3
		ret
.ret_0:
		xor		a
		ret
.ret_1:
		ld		a,1
		ret
.ret_2:
		ld		a,2
		ret
	







update_scroll_B:
		ld		a,[its_player_dead]
		or		a
		ret		nz
		
		ld		a,[samePlatform]
		or		a
		ret		nz
		ld		a,[shiftDown]
		or		a
		ret		z

		ld		a,1
		ld		[scroll_B_updated],a

;cutre scroll
		ld		a,[b_cutre_scroll+2]
		inc		a
		and		#03
		ld		[b_cutre_scroll+2],a
		jr		z,.scrollit
		ret	
.scrollit:

		ld		hl,[b_cutre_scroll]
		dec		hl
		ld		a,h
		and		00000001b						;ATENCION!!! DIFERENCIA CON OPENMSX .... SIN ESTO SE VUELVE LOCO!!!! no pude tener bits que no valgan ... estrictamente de 0-511
		ld		h,a
		or		l
		jr		nz,.no_reset
		ld		hl,512
.no_reset:	
		ld		[b_cutre_scroll],hl
		
		ret





do_scroll_B_plane:
	ld		hl,[b_cutre_scroll]
	G9kWriteReg	G9K_SCROLL_LOW_Y_B,l
	G9kWriteReg	G9K_SCROLL_HIGH_Y_B,h
	ret			





;ix	- ENEMY_STR
move_enemy:
		ld		a,[ix+ENEMY_STR.dying]
		or		a
		jr.		nz,.enemy_dying

		ld		a,[ix+ENEMY_STR.variable_behaviour_type]
		cp		2									;stopping enemy
		jr		nz,.carry_on_because_is_behaviour_type_not_2
		;type 2
		ld		a,[ix+ENEMY_STR.variable_behaviour_delay_moving]
		or		a
		jr		z,.stopped  ;if delay is 0 ... is on the move
		;on the move
		dec		[ix+ENEMY_STR.variable_behaviour_before_stopping]
		jr		nz,.carry_on_because_is_behaviour_type_not_2			;carry on moving
		;reset to stopped
		ld		a,BEHAVIOUR_ENEMY_DELAY_MAX
		ld		[ix+ENEMY_STR.variable_behaviour_delay],a
		xor		a														;dont move
		ld		[ix+ENEMY_STR.variable_behaviour_delay_moving],a	;
		ret
.stopped:
		;update delays
		dec		[ix+ENEMY_STR.variable_behaviour_delay]
		ret		nz
		;reset to moving
		ld		a,BEHAVIOUR_ENEMY_HOW_LONG_FOR_DELAY_MAX
		ld		[ix+ENEMY_STR.variable_behaviour_before_stopping],a
		ld		a,1
		ld		[ix+ENEMY_STR.variable_behaviour_delay_moving],a	;move
		ret		
		
		
		

.carry_on_because_is_behaviour_type_not_2:
		ld		a,[ix+ENEMY_STR.velocity]
		bit		7,a		;negative?
		jr		z,.lr_positive
		;lr_negative
		ld		a,[ix+ENEMY_STR.x]
		add		a,[ix+ENEMY_STR.velocity]
		ld		[ix+ENEMY_STR.x],a
		cp		6
		;jr		nc,.process_platform_regular
		jr.		nc,.update_Y_if_needed
		ld		a,[ix+ENEMY_STR.velocity]
		neg
		ld		[ix+ENEMY_STR.velocity],a			;change direction
		;jr.		.process_platform_regular
		jr.		.update_Y_if_needed
		
.lr_positive:		
		ld		a,[ix+ENEMY_STR.x]
		add		a,[ix+ENEMY_STR.velocity]
		ld		[ix+PLATFORM_STR.x],a
		cp		255-37
		;jr		c,.process_platform_regular
		jr.		c,.update_Y_if_needed
		ld		a,[ix+ENEMY_STR.velocity]
		neg
		ld		[ix+ENEMY_STR.velocity],a			;change direction


.update_Y_if_needed:
		ld		a,[ix+ENEMY_STR.variable_behaviour_type]
		cp		1									;waving 1
		ret		nz
		;waving guy
		ld		l,[ix+ENEMY_STR.variable_behaviour_list_pointer]
		ld		h,[ix+ENEMY_STR.variable_behaviour_list_pointer+1]
		ld		a,[hl]
		cp		128
		jr		nz,.carry_on
		;reset pointer
		ld		hl,enemy_waving_offset_table
		ld		[ix+ENEMY_STR.variable_behaviour_list_pointer],l
		ld		[ix+ENEMY_STR.variable_behaviour_list_pointer+1],h
		ld		a,[hl]
.carry_on:		
		ld		b,a
		ld		a,[ix+ENEMY_STR.y]
		add		b
		ld		[ix+ENEMY_STR.y],a					;save new Y
		;inc and update pointer
		inc		hl
		ld		[ix+ENEMY_STR.variable_behaviour_list_pointer],l
		ld		[ix+ENEMY_STR.variable_behaviour_list_pointer+1],h
		
		ret


.enemy_dying:
		ld		b,[ix+ENEMY_STR.dying_speed_counter]		
		ld		a,[ix+ENEMY_STR.y]
		add		b
		ld		[ix+ENEMY_STR.y],a
		ld		a,[ix+ENEMY_STR.dying_counter]
		dec		a
		jr		nz,.update_counter
		;Z , reset
		ld		[ix+ENEMY_STR.dying_counter],DYING_CHANGE_SPEED_MAXCOUNT
		ld		a,b
		cp		16
		jr		z,.update_counter			;;dont set b >16
		sla		b		
.update_counter:
		ld		[ix+ENEMY_STR.dying_counter],a
				
		ld		[ix+ENEMY_STR.dying_speed_counter],b
		ret





check_on_controller_p1:
		ld		a,[its_player_dead]
		or		a
		ret		nz						;if dead , controller is not read
		
		xor		a
		call	overrideLR
		
		call	update_controllers_status
		; a holds 0P2TRLDU			;2 means trigger2 (M on keyboard)

		;up
		;left
		push	af
		bit		2,a
		call	nz,.p1_left
		pop		af
		;right
		push	af
		bit		3,a
		call	nz,.p1_right
		pop		af

		;down
		bit		1,a
		call	nz,.p1_down


		ld		a,[rocket_on]			;if rocketing up ... abort any up/trigger action
		or		a
		ret		nz
		
		;up
		ld		a,[controller_status]
		bit		0,a							;up
		jr.		nz,.p1_up
		bit		4,a							;fire trigger one
		jr.		nz,.p1_up
		
.cont_after_key_cursor_up:
		xor		a
		ld		[up_key_down],a
		ret


.p1_left:
		ld		a,-1
		jp		overrideLR
		


.p1_right:
		ld		a,1
		jp		overrideLR



.p1_down:
		ld		a,[flash_battery]
		or		a
		ret		z
		ld		a,1
		ld		[kill_all_enemies_at_this_frame],a
		xor		a
		ld		[flash_battery],a
		ld		hl,#2001		;counter (#20), active (#01)
		ld		[bomb_flash_countdown],hl
		;;ld		bc,$0701				;
		;;call	ttsfx_psg_start
		ld		d,KILL_THEM_ALL
		call	speak
		ret



.p1_up:
		ld		a,[cheat]
		or		a
		jr.		nz,.jetpac_available			;cheat... jetpack always available
		
		ld		ix,pl1
		ld		a,[ix+PLAYER_STR.jetpac_available]
		or		a
		ret		nz

		
		ld		a,MAX_PAC_COOLDOWN
		ld		[ix+PLAYER_STR.jetpac_available],a					;not available

.jetpac_available:
		
		ld		a,[up_key_down]
		or		a
		ret		nz
		;jr.		nz,.cont_after_key_cursor_up
		
		
		;;ld		bc,$0101				;2  ... 3 empty? 4jump
		;call	ttsfx_scc_start
		;;call	ttsfx_psg_start
		ld		d,JET_IGNITION
		call	speak						;jet up

		
		
		ld		a,[SDV]
		;dec		a									;;;;;;;;;;;;;jet impulse!!!!!!!!!!!!!!!!!
		ld		[ix+PLAYER_STR.velocity],a
		ld		a,1
		ld		[up_key_down],a
		ld		a,MAX_PACK_SCENE_COUNTDOWN
		ld		[ix+PLAYER_STR.pack_countdown],a
		ld		a,MAX_PACK_SCENE_DELAY
		ld		[ix+PLAYER_STR.pack_delay],a
		ld		a,1
		ld		[ix+PLAYER_STR.pack_scene],a
		
		
		;jr.		.cont_after_key_cursor_up
		ret


;a = -1 , 1 or 0
overrideLR:
		ld		ix,pl1
		ld		[ix+PLAYER_STR.hfacing],a
		ret






move_player:
		ld		ix,pl1

		ld		a,[ix+PLAYER_STR.y]
		cp		211
		jr		c,.cont
		ld		a,212
		ld		[ix+PLAYER_STR.y],a
		ret

.cont:
		ld		a,1
		ld		[ix+PLAYER_STR.acceleration],a
		
		ld		a,[ix+PLAYER_STR.velocity]
		or		a
		jr		z,.velocity_0
		;velocity is not 0
		;acceleration is 1
		ld		a,[ix+PLAYER_STR.movement_counter]
		cp		3			;movement_counter>2?
		jr.		c,.counter_is_still_small
		;movement_counter is >2, so >=3
		ld		a,[ix+PLAYER_STR.velocity]
		;if negative
		bit		7,a
		jr		nz,.its_short
		;positive
		cp		20			;veloc<20 veloc<=19
		jr		nc,.veloc_quite_large
.its_short:
		;still short veloc
		ld		b,a								;save veloc
		ld		a,[ix+PLAYER_STR.acceleration]
		add		b								;zero flag may  be set!!!!!! 
		jr		nz,.recalc
		;accel + veloc = 0
		xor		a
		ld		[ix+PLAYER_STR.velocity],a
.recalc:		
		ld		a,[ix+PLAYER_STR.acceleration]
		ld		b,a								;save accel
		ld		a,[ix+PLAYER_STR.velocity]
		add		b							
		ld		[ix+PLAYER_STR.velocity],a		;save new veloc
.veloc_quite_large:	
		xor		a
		ld		[ix+PLAYER_STR.movement_counter],a	
.counter_is_still_small:
		;ld		hl,ix+PLAYER_STR.movement_counter
		inc		[ix+PLAYER_STR.movement_counter]
		
		ld		a,[ix+PLAYER_STR.velocity]
		ld		b,a
		ld		a,[ix+PLAYER_STR.y]
		add		b
		ld		[ix+PLAYER_STR.y],a
		
.velocity_0:		


		;X update
		ld		a,[ix+PLAYER_STR.hfacing]
		or		a
		jr.		z,.is_zero
		bit		7,a
		jr.		z,.is_one
		;is -1
		ld		a,[ix+PLAYER_STR.hvelocity]
		neg
		jr		.cont_updating_x
.is_one:
		ld		a,[ix+PLAYER_STR.hvelocity]
		jr		.cont_updating_x
.is_zero:
		xor		a
		
.cont_updating_x:
		ld		b,a
		ld		a,[ix+PLAYER_STR.x]
		add		b
		ld		[ix+PLAYER_STR.x],a
		
		call	checkPlayerBounds

;scroll player if it's needed
/*
            tempDoodle.move();
            if ((shiftDown == true) && (samePlatform == false)) {
                tempDoodle.changeY(DSDS + 2);
            }
*/		
		
		ld		a,[shiftDown]
		and		a
		ret		z				;out!
		ld		a,[samePlatform]
		and		a
		ret		nz				;out!
		
		ld		a,[DSDS]
		add		[ix+PLAYER_STR.y]
[2]		inc		a
		ld		[ix+PLAYER_STR.y],a				;scroll down player
	
		
		ret
		
		
		




checkPlayerBounds:
		ld		ix,pl1
		;;;;;
;		ld		a,[rocket_on]
;		or		a
;		jr		nz,.rocketison
;		ld		b,32
;		jr.		.goto_extracheck
;.rocketison:
;		ld		b,56
;.goto_extracheck:		
		;;;;;
		;check X
		ld		a,[ix+PLAYER_STR.x]
		cp		255-32
		jr		nc,.fix_x_to_lower		
		cp		4
		jr		c,.fix_x_to_higher
		
		;check Y
.after_fix_x_to_higher:
		ld		a,[ix+PLAYER_STR.y]
		;cp		b;;;;;56;;;;;32;;;;;62;;32;;;8
		cp		32
		jr		c,.fix_y_to_min			
		cp		211
		jr		nc,.fix_y_to_max
		ret


.fix_y_to_min:
		;ld		a,b;;;;;56;;;;;32;;32;;;8
		ld		a,32
		ld		[ix+PLAYER_STR.y],a
		ret

.fix_y_to_max:
		ld		a,212
		ld		[ix+PLAYER_STR.y],a
		ret


.fix_x_to_higher:
		;ld		a,255-32
		ld		a,4
		ld		[ix+PLAYER_STR.x],a
		jr.		.after_fix_x_to_higher


.fix_x_to_lower:
		;ld		a,4
		ld		a,255-32
		ld		[ix+PLAYER_STR.x],a
		jr.		.after_fix_x_to_higher







;number_sprites_used_prev and number_bytes_spat_with_ff_to_send must be up to date
render_sprites:

		ld		e,#3
		ld		hl,#FE00	;#3fe00 SPAT
		CALL	G9kSetVramWrite

		ld		a,[number_sprites_used_prev]
		add		9;8;4						;player+shield+last_height+background_spaceship
		ld		h,0
		ld		l,a	
		add		hl,hl					;x2
		add		hl,hl					;x4
		push	hl
		pop		de
		ld		hl,[number_bytes_spat_with_ff_to_send]			
		add		hl,de					;total number of bytes = (number_sprites_used_prev+9)*4 + number_bytes_spat_with_ff_to_send
		ex		de,hl

		;dump all sprites info to VRAM
		ld		C,G9K_VRAM
		ld		hl,shield_sprites_attribs;player_sprites_attribs
.loop:
		outi		
		
		dec		de
		ld		a,d
		or		e
		jr.		nz,.loop

		ret





fix_sprite_attribs:
		ld		hl,0
		ld		[number_bytes_spat_with_ff_to_send],hl						;clean by default
		;cleans from character_sprites_attribs
		ld		a,[number_sprites_used_current]
		ld		b,a
		ld		a,[number_sprites_used_prev]
		;is number_sprites_used_current>number_sprites_used_prev then nothing to do , else delete previous sprites
		sub		b				;a-b => number_sprites_used_prev - number_sprites_used_current => C=>(number_sprites_used_current is greater) nothing to do, if not clean
		jr.		c,.update_prev_counter			;TODO ... other way round? OPTIMIZE!!!!!!!!!!!!!!!!!!!!!!!!
		jr.		z,.update_prev_counter
		;more sprites used previously, number_sprites_used_prev is big
		;a holds number_sprites_used_prev-number_sprites_used_current
		ld		h,0
		ld		l,a
		add		hl,hl		;x2
		add		hl,hl		;x4		4 bytes per sprite attrib
		push	hl			
		pop		bc			
		dec		bc			;counter ready		;-1 because of ldir
		ld		[number_bytes_spat_with_ff_to_send],hl						;number of bytes with #FF to send to vram to clean previous sprites attribs
		
		
		ld		hl,[current_sprite_attrib_list_pointer]
		ld		a,#ff
		ld		[hl],a		
		push	hl
		pop		de
		inc		de
		ldir				;should clean them

.update_prev_counter:
		ld		a,[number_sprites_used_current]		;ready for next loop
		ld		[number_sprites_used_prev],a
		xor		a
		ld		[number_sprites_used_current],a

		ret














bomb_flash_fx:
	ld		hl,bomb_flash_countdown
	ld		a,[hl]
	or		a
	ret		z								;active?


	ld		hl,bomb_flash_countdown+1
	ld		a,[hl]
	dec		a
	jr		z,.fx_over
	ld		[hl],a							;store next countdown
	
	and		00000010b
	jr		z,.even				;stupid label
	;odd
	;A ok, B flash
	;A
;	ld		hl,paleta_planoA
;	ld		c,0
;	ld		b,3*16	
;	call	g9k_writepalette2		
	;B
	G9kWriteReg G9K_PALETTE_PTR,#C0
	LD	C,G9K_PALETTE     
	ld  a,#ff				;white
	ld	b,#30
.loop1:
	out		[c],a
	djnz	.loop1	
	
	;G9kWriteReg G9K_SCROLL_LOW_X,#4
	;G9kWriteReg G9K_SCROLL_LOW_X_B,#0
	G9kWriteReg G9K_DISPLAY_ADJUST,#70
	
	ret
.even
	;A flash, B ok
	;A
;	G9kWriteReg G9K_PALETTE_PTR,#00
;	LD	C,G9K_PALETTE 
;	ld  a,#ff				;white
;	ld	b,#30
;.loop2:
;	out		[c],a
;	djnz	.loop2
	
	;B
	;ld		hl,paleta_planoB
	;ld		c,64*3
	;ld		b,3*16	
	;call	g9k_writepalette2	
		di
		ld		a,28;21
		ld		[#77FF],a
		ld		a,16
		ld		hl,background_tiles_G9B+#10			;palette start
		ld		c,3
		call	carga_paleta_g9b
		ld		a,1
		ld		[#77FF],a
		ei

	
	;G9kWriteReg G9K_SCROLL_LOW_X,#2
	;G9kWriteReg G9K_SCROLL_LOW_X_B,#3
	G9kWriteReg G9K_DISPLAY_ADJUST,#F0	
	ret
	
.fx_over:
	xor		a
	ld		[bomb_flash_countdown],a		;switch this fx off
	
	;ld		hl,paleta_planoA
	;ld		c,0
	;ld		b,3*16	
	;call	g9k_writepalette2		
		
	;ld		hl,paleta_planoB
	;ld		c,64*3
	;ld		b,3*16	
	;call	g9k_writepalette2
	
	ld		a,1
	ld		[update_Bplane_palette_flag],a
	
	;	ld		a,16
	;	ld		hl,planeB_file+#10			;palette start
	;	ld		c,3
	;	call	carga_paleta_g9b	
	
	
	;G9kWriteReg G9K_SCROLL_LOW_X,#0
	;G9kWriteReg G9K_SCROLL_LOW_X_B,#0
	G9kWriteReg G9K_DISPLAY_ADJUST,#0
	
	ret











update_all_elements_on_list:
		ld		hl,list1
		ld		[current_list_address],hl
		xor		a
		ld		[current_list_index],a
		
.loop:	
		ld		hl,[current_list_address]
		ld		a,[hl]
		cp		LIST_NULL
		jr.		z,.end						;or retz , we will see

		ld		ix,heap1
		call	locate_block_in_heap		

		inc		ix			;skip first byte on block
		;ix block offset
		;b  index

		;case type
		ld		a,[ix+PLATFORM_STR.type]
		cp		PLATFORM_REGULAR
		jr.		z,.process_platform_regular
		cp		PLATFORM_LR
		jr.		z,.process_platform_lr
		cp		PLATFORM_UD
		jr.		z,.process_platform_ud
		cp		PLATFORM_ONE_TOUCH
		jr.		z,.process_platform_one_touch
		bit		4,a
		jr.		nz,.process_enemy
		bit		6,a							;LAST_HEIGHT_MARK
		jr.		nz,.process_LAST_HEIGHT_MARK
		bit		7,a							;BACKGROUND_ANIMATION
		jr.		nz,.process_BACKGROUND_ANIMATION
		
		
.list_item_processed:	


		ld		a,[current_list_index]
		inc		a
		ld		[current_list_index],a
		
		ld		hl,[current_list_address]
		inc		hl
		ld		[current_list_address],hl
		
		jr.		.loop
		
;		push	iy	;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


.end:		
		ret





.process_enemy:

		ld		a,[kill_all_enemies_at_this_frame]
		or		a
		jr		z,.cont_proccesing_enemy				;shall we kill all enemies at this frame?
		ld		a,1
		ld		[ix+ENEMY_STR.dying],a
		ld		[ix+ENEMY_STR.dying_speed_counter],a	;init falling speed
		ld		[ix+ENEMY_STR.dying_counter],DYING_CHANGE_SPEED_MAXCOUNT		



.cont_proccesing_enemy:
		call	move_enemy
		;ix enemy str
		ld		iy,pl1
		ld		a,[ix+ENEMY_STR.dying]
		or		a
		jr.		nz,.process_platform_regular	;if enemy dying don't check collisions with it
;		ld		a,[rocket_on]
;		or		a
;		jr.		nz,.process_platform_regular	;skip enemy collision if player flying rocket
		call	checkHitEnemy
		or		a
		jr.		nz,.end_because_of_enemy
		jr.		.process_platform_regular
	
.end_because_of_enemy:
;there is enemy collision but ... are you with your shield on?
		ld		a,[inmune_flag]
		or		a								;player inmune?
		jr.		z,.die_player	
		;skip enemy collision if player inmune, scores and kill enemy
		ld		a,1
		ld		[ix+ENEMY_STR.dying],a
		ld		[ix+ENEMY_STR.dying_speed_counter],a	;init falling speed
		ld		[ix+ENEMY_STR.dying_counter],DYING_CHANGE_SPEED_MAXCOUNT	
		ld		[update_score_request],a	
		ld		bc,#0503							;score ... 5 points
        call	add_score		
		;;ld		bc,$0001;#0701;				;2  ... 3 empty? 4jump
		;call	ttsfx_scc_start
		;;call	ttsfx_psg_start        
		ld		d,KILL_ENEMY
		call	speak
		jr.		.process_platform_regular

.die_player:
		ld	a,DEAD_BECAUSE_OF_ENEMY
		ld	[its_player_dead],a
		
		;;ld		bc,$0001			;
		;;;;;;call	ttsfx_scc_start		
		ld		d,BEEN_KILLED
		call	speak		
		
		jr.	.process_platform_regular
	

;.process_enemy0:
;		call	move_enemy
;		jr	.list_item_processed

;.process_enemy1:
;		call	move_enemy
;		jr	.list_item_processed
		
;.process_enemy2:
;		call	move_enemy
;		jr	.list_item_processed





.process_BACKGROUND_ANIMATION:
		call	update_BACKGROUND_ANIM
		
		;;similar to platform, but increases y just one unit
		;render sprite by default
		ld		a,1
		ld		[render_sprite],a		;true
		
		ld		a,[shiftDown]
		and		a
		jr.		z,.not_enemy				;out!		;no falling_counter check
		ld		a,[samePlatform]
		and		a
		jr.		nz,.not_enemy				;out!		;no falling_counter check
				
		inc		[ix+PLATFORM_STR.y]		;scroll speed
		
		jr.		.not_enemy			;







.process_platform_ud:
		;first check vv sign 
		bit		7,[ix+PLATFORM_STR.vv]
		jr		z,.positive
		;negative
		dec		[ix+PLATFORM_STR.vcount]
		jr		z,.reset_vcount_and_change_direction
		ld		a,[ix+PLATFORM_STR.y]
		add		[ix+PLATFORM_STR.vv]
		ld		[ix+PLATFORM_STR.y],a
		;ret
		jr		.process_platform_regular

.positive:
		dec		[ix+PLATFORM_STR.vcount]
		jr		z,.reset_vcount_and_change_direction
		ld		a,[ix+PLATFORM_STR.y]
		add		[ix+PLATFORM_STR.vv]
		ld		[ix+PLATFORM_STR.y],a
		;ret
		jr		.process_platform_regular

.reset_vcount_and_change_direction:
		ld		a,[ix+PLATFORM_STR.max_vcount]
		ld		[ix+PLATFORM_STR.vcount],a
		ld		a,[ix+PLATFORM_STR.vv]
		neg
		ld		[ix+PLATFORM_STR.vv],a
		;ret
		jr		.process_platform_regular










		
		
		
.process_platform_lr:

		ld		a,[ix+PLATFORM_STR.hv]
		bit		7,a		;negative?
		jr		z,.lr_positive
		;lr_negative
		ld		a,[ix+PLATFORM_STR.x]
		add		a,[ix+PLATFORM_STR.hv]
		ld		[ix+PLATFORM_STR.x],a
		cp		4
		jr		nc,.process_platform_regular
		ld		a,[ix+PLATFORM_STR.hv]
		neg
		ld		[ix+PLATFORM_STR.hv],a			;change direction
		jr.		.process_platform_regular
		
.lr_positive:		
		ld		a,[ix+PLATFORM_STR.x]
		add		a,[ix+PLATFORM_STR.hv]
		ld		[ix+PLATFORM_STR.x],a
		cp		255-36
		jr		c,.process_platform_regular
		ld		a,[ix+PLATFORM_STR.hv]
		neg
		ld		[ix+PLATFORM_STR.hv],a			;change direction



.process_platform_one_touch:
.process_platform_regular:	
.process_LAST_HEIGHT_MARK:	

		;b index
		;ix block start
		
		/* Common code for all platforms */
		
		;render sprite by default
		ld		a,1
		ld		[render_sprite],a		;true
		
		;move platform down if doodle is moving up
		;if shitDown and !samePlatform
		ld		a,[shiftDown]
		and		a
		jr		z,.cont1				;out!
		ld		a,[samePlatform]
		and		a
		jr		nz,.cont1				;out!
		;inside if
		ld		a,[BSDS]
		add		a,[ix+PLATFORM_STR.y]	;y=y+BSDS
		ld		[ix+PLATFORM_STR.y],a	;save new Y
		
		
		
.cont1:	

		;scroll up everything if player is dying
		ld		a,[falling_counter]
		or		a
		jr		z,.cont1_1				;jump if not falling
		
		
		ld		a,[ix+PLATFORM_STR.y]	;y=y+constant
		sub		8
		ld		[ix+PLATFORM_STR.y],a	;save new Y

.cont1_1:
		;;;;if platform moves off bottom of screen
		;;;;bottom is between 212<y<240 (not inclusive!)
		;algorith to remove platforms & enemies
		; if enemy and dying and y>=212 ... remove it
		; if another thing (platform or flying enemy) apply inf_lim<y<max_lim
;;;		ld		a,[ix+PLATFORM_STR.type]
;;;		bit		7,a
;;;		jr		nz,.not_enemy				;background animation?
		ld		a,[ix+PLATFORM_STR.type]
		bit		4,a
		jr		z,.not_enemy
		ld		a,[ix+ENEMY_STR.dying]
		or		a
		jr		z,.enemy_not_dying
		;enemy falling at hight speed!
		ld		a,[ix+ENEMY_STR.y]
		cp		212
		jr		c,.cont2				;out		;still on screen!
		cp		235
		jr		nc,.cont2				;out		;still on screen!
		jr.		.remove_enemy
.enemy_not_dying:		
.not_enemy:		
		ld		a,[ix+PLATFORM_STR.y]
		cp		222-4;213;213
		jr		c,.cont2				;out!
		cp		225;213+4;235;240
		jr		nc,.cont2				;out
		
.remove_enemy:	
		ld		a,[current_list_index]
		ld		hl,list1
		ld		de,heap1
		call	remove_element_list	
		ld		hl,current_list_index
		dec		[hl]								;fix list index
		ld		hl,[current_list_address]			
		dec		hl
		ld		[current_list_address],hl			;fix list address
		xor		a
		ld		[render_sprite],a					;don't render this sprite
		
		
		ld		a,[ix+PLATFORM_STR.type]
		bit		6,a									;removed last_height sprite?
		call	nz,clean_last_height_sprite
		jr		nz,.no_creation_so_carry_on			;flags for bit 6 are still available. If it's just the last_height sprite doesn't count as platform so don't decrease number of platforms
		bit		4,a
		jr.		nz,.no_creation_so_carry_on			;skip platform number update if it's not a platform		
		bit		7,a
		jr.		nz,.no_creation_so_carry_on			;skip platform number dec if it's just a background animation
		
		ld		hl,number_platforms
		dec		[hl]								;update number of platforms

		
.no_creation_so_carry_on:		
		ld		a,[render_sprite]
		or		a
		jr.		z,.list_item_processed				;if not render , it's not on list.. .so skip


.cont2:
		
		;first check if platform or enemy
		ld		a,[ix+PLATFORM_STR.type]
		bit		4,a
		jr.		nz,.process_enemy_last_logic
		;ld		a,[ix+PLATFORM_STR.type]
		bit		6,a
		jr.		nz,.process_LAST_HEIGHT_MARK_last_logic
		bit		7,a
		jr.		nz,.list_item_processed				;nothing else to do with Background Animation
		
		
		
		;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;; CHECK HIT ITEM
		ld		iy,pl1
		;;;;;check if player collides with this platform
		;;first check if this platform has got an active item
		ld		a,[ix+PLATFORM_STR.there_is_item]
		or		a
		jr		z,.no_item_hit								;;;skip if there isn't  item
		ld		a,[rocket_on]
		or		a
		jr		nz,.no_item_hit								;;;skip if player fliying		
		ld		a,[its_player_dead]
		or		a
		jr		nz,.no_item_hit								;;;skip if player fliying		
		call	checkHitItem
		or		a
		jr		z,.no_item_hit
		;;item taken sfx
		;;ld		bc,$0401				
		;;call	ttsfx_psg_start	
		ld		d,ITEM_TAKEN
		call	speak
		;;hide item
		ld		[ix+PLATFORM_STR.there_is_item],0
		;;caset item type
		ld		a,[ix+PLATFORM_STR.item_type]
		cp		ITEM_ADD_SCORE
		jr.		z,.process_add_score_item
		cp		ITEM_SHIELD
		jr.		z,.process_get_shield
		cp		ITEM_BOOST
		jr.		z,.process_start_boost
		cp		ITEM_XXXXX
		jr.		z,.process_xxxxx
						
				
.process_add_score_item:
		ld		bc,#0503							;score ... 5 extra points
        call	add_score		
		jr.		.update_score_item_taken

.process_get_shield:
		ld		a,1
		ld		[inmune_flag],a
		ld		hl,SHIELD_INMUNE_COUNTDOWN
		ld		[inmune_countdown],hl
		jr.		.update_score_item_taken

.process_start_boost:
		ld		a,1
		ld		[rocket_on],a
		;xor		a		
		ld		[inmune_flag],a						;inmunity item disabled
		call	clean_shield_sprites
		ld		hl,ROCKET_ON_TIME
		ld		[rocket_countdown],hl
		;;ld		bc,$0801		
		;;call	ttsfx_psg_start		
		ld		d,ROCKET_FLYING
		call	speak
		jr.		.update_score_item_taken
				
.process_xxxxx:
		;battery
		ld		a,1
		ld		[flash_battery],a

.update_score_item_taken:
		ld		bc,#0503							;score ... 5 extra points
        call	add_score		
		ld		a,1
		ld		[update_score_request],a


		
.no_item_hit:
.item_effect_done:		
		;check if platform hit
		
		ld		a,[iy+PLAYER_STR.velocity]
		;if velocity is positive (so, it's falling) >0 (not ==0 ojo!)
		bit		7,a
		jr.		nz,.update_platform_sprites_attribs		;if nz is negative for sure, skip 
		or		a
		jr		z,.update_platform_sprites_attribs		;if cero is not  >0 so skip			;TODO: this could be optimized for sure 
		;>0!, let's check plat collision
		call	checkHitPlatform
		or		a
		jr		z,.update_platform_sprites_attribs		;not hitting, false , skip
		;hitting platform
		
		;;;;;;ld		bc,$0301			;
		;;;;;;call	ttsfx_scc_start
		ld		d,BOUNCE
		call	speak
		
		;if it's PLATFORM_ONE_TOUCH make it dissapear
		ld		a,[ix+PLATFORM_STR.type]
		cp		PLATFORM_ONE_TOUCH
		jr.		nz,.carry_on_ITS_NOT_ONE_TOUCH_PLATFORM_touched
		;ONE TOUCH PLATFORM ...TOUCHED!
		ld		a,[current_list_index]
		ld		hl,list1
		ld		de,heap1
		call	remove_element_list	
		ld		hl,current_list_index
		dec		[hl]								;fix list index
		ld		hl,[current_list_address]			
		dec		hl
		ld		[current_list_address],hl			;fix list address
		xor		a
		ld		[render_sprite],a					;don't render this sprite
		
		ld		hl,number_platforms
		dec		[hl]								;update number of platforms
		;jr.		z,.list_item_processed				;this guy isn't gonna be rendered
		;;;xor		a									;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;TODO: remove this??????
		;;;ld		a,[render_sprite]					;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;TODO: remove this??????
		
.carry_on_ITS_NOT_ONE_TOUCH_PLATFORM_touched:		
		;set new velocity
		ld		a,[SDV]
		ld		[iy+PLAYER_STR.velocity],a
		
		;check if lastHitPlatform is #ffff => samePlatform
		ld		hl,[lastHitPlatform]
		inc		hl			;if #ffff now it's 00 00
		ld		a,h
		or		l			;if z it was #ffff, first previous value
		jr		z,.samePlatform_true
		;not #ffff, check
		;(lastHitPlatform.getX() != t2.getX()) && (temp.getY() < lastHitPlatform.getY())
		ld		iy,[lastHitPlatform]
		ld		a,[iy+PLATFORM_STR.x]	;lastHitPlatform.getX()
		sub		a,[ix+PLATFORM_STR.x]	;t2.getX()
		;z? equal?
		jr.		z,.samePlatform_true		;out!
		push	ix
		ld		ix,pl1
		ld		a,[ix+PLAYER_STR.y]		;temp.getY() 
		cp		[iy+PLATFORM_STR.y]		;temp.getY() < lastHitPlatform.getY() ?
		pop		ix
		jr		nc,.samePlatform_true
		;temp.getY() < lastHitPlatform.getY() for sure
		;;;;;;;;;;;;;;ADD SCORE??
		xor		a
		ld		[samePlatform],a		;samePlatform=false
		jr.		.samePlatform_set			;continue
		
		
.samePlatform_true:
		ld		a,1
		ld		[samePlatform],a
		
.samePlatform_set:
		;setting lastHitPlatform		
		ld		[lastHitPlatform],ix
		
		
		
		
		
.update_platform_sprites_attribs:
		
;update platform sprite

		ld		a,[render_sprite]
		and		a
		jr.		z,.list_item_processed			;skip if render_sprite=false
		
		;update sprite platform
		;it's 2 sprites
		ld		iy,[current_sprite_attrib_list_pointer]
		;Y
		ld		a,[ix+PLATFORM_STR.y]
		ld		[iy],a
		ld		[iy+4],a				;same y
		;X
		ld		a,[ix+PLATFORM_STR.x]
		ld		[iy+2],a
		add		16
		ld		[iy+4+2],a				;same y
		;pattern
		ld		a,[ix+PLATFORM_STR.type]
		cp		PLATFORM_REGULAR
		jr.		z,.set_regular
		cp		PLATFORM_LR
		jr.		z,.set_lr
		cp		PLATFORM_ONE_TOUCH
		jr.		z,.set_onetouch
		;else UD
		ld		a,01100000b				;palete bits 7 and 6 pal
		push	af
		ld		a,34
		jr.		.cont		
.set_onetouch:
		ld		a,00100000b				;palete bits 7 and 6 
		push	af
		ld		a,50		
		jr.		.cont		
.set_regular:
		ld		a,01100000b				;palete bits 7 and 6 
		push	af
		ld		a,32
		jr.		.cont		
.set_lr:
		ld		a,00100000b				;palete bits 7 and 6 
		push	af
		ld		a,48		
.cont:
		ld		[iy+1],a
		inc		a
		ld		[iy+4+1],a
		;attribs
		pop		af						;recover palette		
		ld		[iy+3],a
		ld		[iy+4+3],a
		;done
		;increase pointer
		ld		b,0
		ld		c,8
		add		iy,bc					;next two sprites attributes
		ld		[current_sprite_attrib_list_pointer],iy
		ld		hl,number_sprites_used_current
[2]		inc		[hl]					;two sprites more!


		;now let's update item & render it
		
		ld		a,[ix+PLATFORM_STR.there_is_item]
		or		a
		jr.		z,.list_item_processed
		;;;; there is a single item on this platform
		;;upate item location		
		;y
		ld		a,[ix+PLATFORM_STR.y]			;platform Y
		sub		16								;-16
		ld		[ix+PLATFORM_STR.item_y],a
		;x
		ld		a,[ix+PLATFORM_STR.x]			;platform X
		add		8
		ld		[ix+PLATFORM_STR.item_x],a
		

.update_item_sprites_attribs:
		
;update item sprite
		
		;update sprite platform
		;it's 2 sprites
		ld		iy,[current_sprite_attrib_list_pointer]
		;Y
		ld		a,[ix+PLATFORM_STR.item_y]
		ld		[iy],a
		;X
		ld		a,[ix+PLATFORM_STR.item_x]
		ld		[iy+2],a
		;pattern
		ld		a,[ix+PLATFORM_STR.item_type]
		cp		ITEM_ADD_SCORE
		jr.		z,.set_addscore
		cp		ITEM_SHIELD
		jr.		z,.set_shield
		cp		ITEM_BOOST
		jr.		z,.set_boost
		;else ITEM_XXXXX
		ld		a,10100000b				;palette bits 7 and 6 pal		;pal 2
		push	af		
		ld		a,[music_frame_counter]
		cp		5
		jr.		c,.scene_0_xxxxx
		;.scene_1_xxxxx
		ld		a,132
		jr.		.cont_item		
.scene_0_xxxxx:		
		ld		a,131
		jr.		.cont_item		
.set_addscore:
		ld		a,01100000b	;			;pal 1
		push	af
		ld		a,128		
		jr.		.cont_item		
.set_shield:
		ld		a,10100000b				;pal 2
		push	af
		ld		a,[music_frame_counter]
		cp		5
		jr.		c,.scene_0_shield
		;.scene_1_xxxxx
		ld		a,133
		jr.		.cont_item		
.scene_0_shield:				
		ld		a,129
		jr.		.cont_item		
.set_boost:
		ld		a,00100000b				;pal0
		push	af
		ld		a,130		
.cont_item:		
		ld		[iy+1],a
		;attribs
		;ld		a,01100000b					; palette		
		pop		af
		ld		[iy+3],a
.item_increase_sprite_pointer:
		;done
		;increase pointer
		ld		b,0
		ld		c,4						;;;TODO: just one ld
		add		iy,bc					;next two sprites attributes
		ld		[current_sprite_attrib_list_pointer],iy
		ld		hl,number_sprites_used_current
		inc		[hl]					;one sprite more!

		jr.		.list_item_processed








.process_enemy_last_logic:
		ld		a,[render_sprite]
		and		a
		jr.		z,.list_item_processed			;skip if render_sprite=false

		;check collision  TODO:
		
		;get sprites ready to render
		;it's 4 sprites
		ld		iy,[current_sprite_attrib_list_pointer]
		;Y
		ld		a,[ix+ENEMY_STR.y]
		ld		[iy],a
		ld		[iy+4],a				;same y
		add		16
		ld		[iy+8],a
		ld		[iy+12],a				;same y
		
		;X
		ld		a,[ix+ENEMY_STR.x]
		ld		[iy+2],a
		ld		[iy+8+2],a
		add		16
		ld		[iy+4+2],a				;same x
		ld		[iy+12+2],a				;same x
		
		;pattern
		ld		a,[ix+PLATFORM_STR.type]
		cp		ENEMY_1
		jr.		z,.set_enemy1_base_pattern
		cp		ENEMY_2
		jr.		z,.set_enemy2_base_pattern
		;else ENEMY 0 or 3
		ld		a,10100000b
		push	af								;(**) save sprite attribs byte for later (palette)
		ld		a,72
		jr		.cont_enemy_sprite_pattern
.set_enemy1_base_pattern:
		ld		a,10100000b
		push	af								;(**) save sprite attribs byte for later (palette)
		ld		a,96
		jr		.cont_enemy_sprite_pattern
.set_enemy2_base_pattern:
		ld		a,01100000b
		push	af								;(**) save sprite attribs byte for later (palette)
		ld		a,104

.cont_enemy_sprite_pattern:
		ld		b,a								;save base for later
		ld		a,[ix+ENEMY_STR.velocity]
		bit		7,a				;pos or neg ... so facin left or right? right postive Z
		ld		a,b								;restore scene base
		jr		z,.enemy_facing_set
		;negative
		add		4
.enemy_facing_set:
		push	af				;save for the time being   (*)

		;scene?		
		dec		[ix+ENEMY_STR.scene_delay_change]
		jr		nz,.dont_change_scene
		;scene change
		ld		a,MAX_ENEMY_SCENE_DELAY
		ld		[ix+ENEMY_STR.scene_delay_change],a		;reset counter
		ld		a,[ix+ENEMY_STR.scene]
		neg
		ld		[ix+ENEMY_STR.scene],a					;just two scenes!		
.dont_change_scene:		
		pop		bc										;(*)		b holds the right value
		;update scene sprite attrib 
		ld		a,[ix+ENEMY_STR.scene]
		bit		7,a				;sign (-1 or 1)
		jr		z,.update_enemy_scene_attrib
[2]		inc		b
.update_enemy_scene_attrib:		
		ld		a,b
		ld		[iy+1],a
		inc		a
		ld		[iy+4+1],a
		add		15
		ld		[iy+8+1],a
		inc		a
		ld		[iy+12+1],a
		
		;attribs
		pop		af										; (**) restore paletted attribs
		ld		[iy+3],a
		ld		[iy+4+3],a
		ld		[iy+8+3],a
		ld		[iy+12+3],a
		
		
		;done
		;increase pointer
		ld		b,0
		ld		c,16
		add		iy,bc					;next two sprites attributes
		ld		[current_sprite_attrib_list_pointer],iy
		ld		hl,number_sprites_used_current
[4]		inc		[hl]					;two sprites more!		
		
		jr.		.list_item_processed



;set LAST_HEIGHT_MARK sprite to eventually been rendered
.process_LAST_HEIGHT_MARK_last_logic:
		ld		iy,last_height_sprite_attribs
		;Y
		ld		a,[ix+PLATFORM_STR.y]
		ld		[iy],a
		;X
		ld		a,[ix+PLATFORM_STR.x]
		ld		[iy+2],a
		;scene
		ld		a,191
		ld		[iy+1],a
		;attribs
		ld		a,10100000b
		ld		[iy+3],a
		jr.		.list_item_processed








;ix - platform struct
;iy - player struct
; ret
;	a - 0 false, 1 true
/*
Platform other
Player this
		if(getX()+getWidth()>=other.getX()&&
			other.getX()+other.getWidth()>=getX() &&
			getY()+getHeight() >=other.getY() &&
			other.getY()+other.getHeight()=>getY()+getHeight())
		   return true;
		return false;
*/
checkHitPlatform:
		ld		a,[its_player_dead]
		or		a
		jr		nz,.ret_false
		
		ld		a,[iy+PLAYER_STR.x]
		add		a,PLAYER_COLLISION_X_OFFSET+2
		add		a,PLAYER_COLLISION_X_WIDTH-4	
		;add		a,[iy+PLAYER_STR.width]				;getX()+getWidth()											
		;ld		b,[ix+PLATFORM_STR.x]				;other.getX()
		cp		[ix+PLATFORM_STR.x]					;Ab nc cont         ab nc cont   	 aB C out
		jr		c,.ret_false
		;true at the moment
			
		ld		a,[ix+PLATFORM_STR.x]
		add		a,[ix+PLATFORM_STR.width]			;other.getX()+other.getWidth()
		ld		c,a
		ld		a,[iy+PLAYER_STR.x]					;getX()
		add		a,PLAYER_COLLISION_X_OFFSET+2
		ld		b,a
		ld		a,c
		cp		b
		jr		c,.ret_false

		ld		a,[iy+PLAYER_STR.y]					
		add		a,[iy+PLAYER_STR.height]			;getY()+getHeight()
		ld		b,[ix+PLATFORM_STR.y]				;other.getY()
		cp		b
		jr		c,.ret_false
		

		ld		a,[iy+PLAYER_STR.y]
		add		a,[iy+PLAYER_STR.height]			;getY()+getHeight()
		ld		b,a
		ld		a,[ix+PLATFORM_STR.y]			
		add		a,[ix+PLATFORM_STR.height]			;other.getY()+other.getHeight()
		cp		b
		jr		c,.ret_false
		
		ld		a,1		;true
		ret
		
.ret_false:
		xor		a		;false
		ret





;ix - platform struct
;iy - player struct
; ret
;	a - 0 false, 1 true
;Similar to the previous routine but with several differences
checkHitEnemy:
		ld		a,[iy+PLAYER_STR.x]
		;add		a,[iy+PLAYER_STR.width]				;getX()+getWidth()
		add		a,PLAYER_COLLISION_X_OFFSET
		add		a,PLAYER_COLLISION_X_WIDTH
		ld		c,a
		ld		a,[ix+ENEMY_STR.x]					
		add		a,ENEMY_COLLISION_X_OFFSET
		ld		b,a
		ld		a,c
		cp		b
		jr		c,.ret_false
		;true at the moment
			
		ld		a,[ix+ENEMY_STR.x]
		add		ENEMY_COLLISION_X_OFFSET
		add		a,ENEMY_COLLISION_X_WIDTH;[ix+ENEMY_STR.width]			;other.getX()+other.getWidth()
		ld		c,a
		ld		a,[iy+PLAYER_STR.x]					;getX()
		add		PLAYER_COLLISION_X_OFFSET
		ld		b,a
		ld		a,c
		cp		b
		jr		c,.ret_false

		ld		a,[iy+PLAYER_STR.y]					
		add		a,PLAYER_COLLISION_Y_OFFSET
		add		a,PLAYER_COLLISION_Y_HEIGHT;[iy+PLAYER_STR.height]			;getY()+getHeight()
		ld		c,a
		ld		a,[ix+ENEMY_STR.y]				;other.getY()
		add		ENEMY_COLLISION_Y_OFFSET
		ld		b,a
		ld		a,c
		cp		b
		jr		c,.ret_false
		
;THIS BIT IS DIFFERENT TO THE PLATORM COLLISION ROUTINE
		ld		a,[iy+PLAYER_STR.y]
		add		PLAYER_COLLISION_Y_OFFSET
		ld		b,a
		;add		a,[iy+PLAYER_STR.height]			;getY()+getHeight()
		;ld		b,a
		ld		a,[ix+ENEMY_STR.y]
		add		ENEMY_COLLISION_Y_OFFSET
		add		a,ENEMY_COLLISION_Y_HEIGHT;[ix+ENEMY_STR.height]			;other.getY()+other.getHeight()
		cp		b
		jr		c,.ret_false
		
		ld		a,1		;true
		ret
		
.ret_false:
		xor		a		;false
		ret















;ix - platform struct
;iy - player struct
; ret
;	a - 0 false, 1 true
;Similar to the previous routine but with several differences
checkHitItem:
		ld		a,[iy+PLAYER_STR.x]
		;add		a,[iy+PLAYER_STR.width]				;getX()+getWidth()
		add		a,PLAYER_COLLISION_X_OFFSET
		add		a,PLAYER_COLLISION_X_WIDTH
		ld		c,a
		ld		a,[ix+PLATFORM_STR.item_x]					
		add		a,ITEM_COLLISION_X_OFFSET
		ld		b,a
		ld		a,c
		cp		b
		jr		c,.ret_false
		;true at the moment
			
		ld		a,[ix+PLATFORM_STR.item_x]
		add		ITEM_COLLISION_X_OFFSET
		add		a,ITEM_COLLISION_X_WIDTH;[ix+ENEMY_STR.width]			;other.getX()+other.getWidth()
		ld		c,a
		ld		a,[iy+PLAYER_STR.x]					;getX()
		add		PLAYER_COLLISION_X_OFFSET
		ld		b,a
		ld		a,c
		cp		b
		jr		c,.ret_false

		ld		a,[iy+PLAYER_STR.y]					
		add		a,PLAYER_COLLISION_Y_OFFSET
		add		a,PLAYER_COLLISION_Y_HEIGHT;[iy+PLAYER_STR.height]			;getY()+getHeight()
		ld		c,a
		ld		a,[ix+PLATFORM_STR.item_y]				;other.getY()
		add		ITEM_COLLISION_Y_OFFSET
		ld		b,a
		ld		a,c
		cp		b
		jr		c,.ret_false
		
;THIS BIT IS DIFFERENT TO THE PLATORM COLLISION ROUTINE
		ld		a,[iy+PLAYER_STR.y]
		add		PLAYER_COLLISION_Y_OFFSET
		ld		b,a
		;add		a,[iy+PLAYER_STR.height]			;getY()+getHeight()
		;ld		b,a
		ld		a,[ix+PLATFORM_STR.item_y]
		add		ITEM_COLLISION_Y_OFFSET
		add		a,ITEM_COLLISION_Y_HEIGHT;[ix+ENEMY_STR.height]			;other.getY()+other.getHeight()
		cp		b
		jr		c,.ret_false
		
		ld		a,1		;true
		ret
		
.ret_false:
		xor		a		;false
		ret
























;player var must be updated
update_player_sprites_attribs:

		ld		iy,player_sprites_attribs
		ld		ix,pl1
		
		;y
		ld		a,[ix+PLAYER_STR.y]
		ld		[iy],a
		ld		[iy+4],a
		add		a,16
		ld		[iy+8],a
		ld		[iy+12],a
		

		;x
		ld		a,[ix+PLAYER_STR.x]
		ld		[iy+2],a
		ld		[iy+8+2],a
		add		a,16
		ld		[iy+4+2],a
		ld		[iy+12+2],a


		ld		a,[rocket_on]
		or		a
		jr.		nz,.rocket_is_on
		
		;pattern
		ld		a,[ix+PLAYER_STR.hfacing]
		ld		c,a								;used later (***)
		or		a
		jr		nz,.check_current_facing
		;current hfacing is 0 , let's use previous
		ld		a,[ix+PLAYER_STR.previous_hfacing]
		ld		c,a								;overwrite invalid b (it was 0 and never should be 0)
.check_current_facing:
		bit		7,a
		jr		z,.right
		;left	
		ld		a,8
		jr.		.cont
.right:
		xor		a
.cont:
		;check if dead scene
		push	af
		ld		a,[its_player_dead]
		or		a
		jr.		z,.its_not_dead_yet
		;player dying 
		;b is 0 or 8 here .. should be 64 or 66
		;so 
		pop		af		;restore stack
[2]		sra		a		;/4 -->  0 or 2
		add		64		;done!

		jr.		.assign_scene_attribs
		
.its_not_dead_yet:
		pop		af
		bit		7,[ix+PLAYER_STR.velocity]
		jr		nz,.going_up
		;going down
		add		2
		jr.		.assign_scene_attribs
.going_up:
		ld		b,a					;save for later
		ld		a,[ix+PLAYER_STR.pack_countdown]
		or		a		;not active?
		ld		a,b							;if pack scene is not needed ...
		jr		z,.assign_scene_attribs		;regular sprites
		dec		[ix+PLAYER_STR.pack_countdown]
		;b				still holds current_scene
		;jetpac scene
		ld		a,[ix+PLAYER_STR.pack_delay]
		dec		a
		jr		nz,.dont_reset_delay
		ld		a,[ix+PLAYER_STR.pack_scene]
		neg
		ld		[ix+PLAYER_STR.pack_scene],a		;change scene
		ld		a,MAX_PACK_SCENE_DELAY				;reset delay counter
.dont_reset_delay:
		ld		[ix+PLAYER_STR.pack_delay],a
		bit		7,[ix+PLAYER_STR.pack_scene]
		ld		a,b									;restore current scene
		
		;now apply the right scene
		jr		z,.first_jet_scene
		;scecond jet scene
		add		2									;will be +4+2 next instrucction
.first_jet_scene:
		add		4									;+4 or +6 depending on the scene
		;done!!
		
		
.assign_scene_attribs:
		ld		[iy+1],a
		inc		a
		ld		[iy+4+1],a
		add		15
		ld		[iy+8+1],a
		inc		a
		ld		[iy+12+1],a
		
		ld		[ix+PLAYER_STR.previous_hfacing],c			;save for later (***)

.assing_attribs:
		;attribs
		ld		a,00100000b			;last two bits, palette number
		ld		[iy+3],a
		ld		[iy+4+3],a
		ld		[iy+8+3],a
		ld		[iy+12+3],a

		ret



.rocket_is_on:
		ld		a,70
		ld		[iy+1],a
		inc		a
		ld		[iy+4+1],a
		add		15
		ld		[iy+8+1],a
		inc		a
		ld		[iy+12+1],a
		jr.		.assing_attribs














init_reset_game:


		call	clean_mem

		;init vars
		ld		a,-8
		ld		[SDV],a
		ld		a,1
		ld		[DSDS],a
		ld		a,4;5
		ld		[BSDS],a

		ld		a,10
		ld		[music_frame_counter],a


		ld		hl,gameplay_level
		ld		[current_skill_level_pointer],hl

		
		xor		a
		ld		[number_sprites_used_current],a
		ld		[update_Bplane_palette_flag],a
		ld		[number_sprites_used_prev],a
		ld		[number_platforms],a
		ld		[controller_status],a
		ld		[cycle_counter],a	
		ld		[update_score_request],a	
		ld		[kill_all_enemies_at_this_frame],a
		ld		[last_palette_height_updated],a
		ld		[background_spaceship_on],a
		
		ld		[flash_battery_already_generated],a
		ld		[rocket_already_generated],a
		ld		[inmune_already_generated],a
		ld		[sample_channel_out],a

		ld		[flash_battery_to_allow_generation_coundown],a
		ld		[rocket_to_allow_generation_coundown],a
		ld		[inmune_to_allow_generation_coundown],a		
		
		ld		[inmune_flag],a
		ld		[rocket_on],a
		ld		[flash_battery],a
		
		ld		[up_key_down],a
		ld		[its_player_dead],a
		
		ld		a,#ff
		ld		[b_cutre_scroll],a

		ld		ix,pl1
		ld		[ix+PLAYER_STR.acceleration],a		
		ld		[ix+PLAYER_STR.movement_counter],a
		ld		[ix+PLAYER_STR.jetpac_available],a
		
		ld		hl,#ffff
		ld		[lastHitPlatform],hl		
		inc		hl
		ld		[number_bytes_spat_with_ff_to_send],hl		;#0000		
		ld		[height],hl
		ld		hl,0
		ld		[b_cutre_scroll+1],hl			
		ld		[current_score],hl
		ld		[current_score+2],hl
		ld		[current_height],hl
		ld		[current_height+2],hl

		ld		[inmune_countdown],hl
		ld		[rocket_countdown],hl

		ld		a,30
		ld		[creationCounter],a
		ld		[maxCreationCounter],a
		
		ld		a,INIT_ENEMY_CREATION_MASK
		ld		[enemy_generation_mask],a
		
		call	clean_shield_sprites
		
		;to start falling
		ld		a,[SDV]
		ld		[ix+PLAYER_STR.velocity],a
		
		ld		a,1
		ld		[samePlatform],a			;true by default
		ld		[scroll_B_updated],a
		
		
		;init lists
		ld		hl,list1
		call	init_list

		ld		hl,heap1
		call	clean_heap
		
		
		;init player
		ld		ix,pl1
		ld		a,8*12
		ld		[ix+PLAYER_STR.x],a
		ld		a,211-32
		ld		[ix+PLAYER_STR.y],a
		ld		a,4
		ld		[ix+PLAYER_STR.hvelocity],a
		ld		a,32
		ld		[ix+PLAYER_STR.width],a
		ld		[ix+PLAYER_STR.height],a
		ld		a,1				;starts facing right
		ld		[ix+PLAYER_STR.previous_hfacing],a
		xor		a
		ld		[ix+PLAYER_STR.jetpac_available],a
		
		
		;clean player sprites attribs
		ld		hl,player_sprites_attribs
		push	hl
		pop		de
		inc		de
		ld		a,#ff
		ld		[hl],a
		ld		bc,4*4
		ldir
		
		
		
		;init first platforms
		ld		b,8
.loop:
		push	bc
		call	create_random_initial_platform
		pop		bc
		djnz	.loop
		
		ld		a,8
		ld		[number_platforms],a				;update number of platforms
		
		ld	hl,paleta_planoB
		ld	c,#c0+4
		ld	b,3*15
		jp	my_readpalette		;skipping first color




clean_sprites:		
		ld		e,#3
		ld		hl,#FE00	;#3fe00 SPAT
		CALL	G9kSetVramWrite


		ld	hl,125*4
		ld	C,G9K_VRAM
		
.loop:
		ld	a,#ff
		out	[c],a
		dec	hl
		ld	a,h
		cp	l
		jr	nz,.loop

		ret













;a - type		0,1,2,3		... right now 0 and 3 are the same
generate_enemy:
		push	af
		
		ld		hl,list1
		ld		de,heap1
		call	add_element_list	
		;hl block start address or 0xFFFF if not more space
		;b block number
		push	hl
		pop		ix
		inc		ix			;first byte addressed		
	
		pop		af
		;entity id is heap block id ... it must be unique!
		;b holds block id
		ld		[ix+ENEMY_STR.id],b
		
		or		ENEMY_0					;we will get ENEMY_0,ENEMY_1,ENEMY_2,ENEMY_3  ...3 will be 0 too
		ld		[ix+ENEMY_STR.type],a
		xor		a
		ld		[ix+ENEMY_STR.dying],a		;initially not dying X-D

		ld		a,32
		ld		[ix+ENEMY_STR.width],a
		ld		a,30
		ld		[ix+ENEMY_STR.height],a		

		ld		a,1
		ld		[ix+ENEMY_STR.scene],a

		;X
/*		call	rand
		push	af
		ld		iy,pl1
		ld		a,[iy+PLAYER_STR.x]
		cp		128
		jr.		nc,.big_X
		;low X
		pop		af
		or		10000000b	;enemy X greater or equal than 128
		jr		.cont		
.big_X:
		pop		af
		and		01111111b	;enemy X smaller than 128	
.cont:			
*/		

		call	rand
		and		00001111b	;max 15
		ld		b,a
		ld		a,[pl1+PLAYER_STR.x]
		cp		128
		jr.		nc,.gggright
		;gggleft
		ld		a,128+64
		add		b
		jr.		.cont
.gggright:		
		ld		a,64
		sub		b
.cont:

		;quick fix to avoid >255-32
		and		11011111b
		ld		[ix+ENEMY_STR.x],a		
		
		
		bit		6,a
		push	af
		and		00000010b		
		inc		a				;3 or 1						
		ld		b,a
		pop		af
		ld		a,b
		jr		z,.set_veloc
		;neg veloc
		neg	
		;jr.		.set_veloc	
.set_veloc:		
		
		ld		[ix+ENEMY_STR.velocity],a	
		call	rand
		push	af
		ld		a,223
		;or		223; (255-32) #f0
		;ld		a,#f0							;enemy initial Y coord is always #f0
		ld		[ix+ENEMY_STR.y],a
		ld		a,MAX_ENEMY_SCENE_DELAY
		ld		[ix+ENEMY_STR.scene_delay_change],a


;beahviour	
		pop		af			;random number
		and		#03			;0-3
		;ld		a,2			;HACK!
		ld		[ix+ENEMY_STR.variable_behaviour_type],a
		;setup everything just in case
		ld		hl,enemy_waving_offset_table
		ld		[ix+ENEMY_STR.variable_behaviour_list_pointer],l
		ld		[ix+ENEMY_STR.variable_behaviour_list_pointer+1],h

		xor		a
		ld		[ix+ENEMY_STR.variable_behaviour_delay],a
		ld		a,BEHAVIOUR_ENEMY_HOW_LONG_FOR_DELAY_MAX
		ld		[ix+ENEMY_STR.variable_behaviour_before_stopping],a
		ld		a,1
		ld		[ix+ENEMY_STR.variable_behaviour_delay_moving],a	;moving
		

		ret








create_random_initial_platform:

		call	create_platform
		
		call	rand
		ld		[ix+PLATFORM_STR.y],a

		ld		a,PLATFORM_REGULAR	
		ld		[ix+PLATFORM_STR.type],a		
		
		
		ret







;return
;	Z flag set if true
;	A bits 0-1 item type (4 options)

shall_I_spawn_new_items:
		call	rand
		bit		2,a
		ret





;ix - platform str to leave item on
;a - bits 0-1 item type (4 options)   
create_item_on_platform:
		;so ix actual item str pointer
		;   iy parent platform str pointer
		
		;entity id is heap block id ... it must be unique!
		;b holds block id

		and		#03						;clean A value but item type
		push	af
		set		5,a						;item type
		ld		[ix+PLATFORM_STR.item_type],a

		ld		b,16							;all items fixed length/width
		ld		[ix+PLATFORM_STR.item_width],b
		ld		[ix+PLATFORM_STR.item_height],b

		;y
		ld		a,[ix+PLATFORM_STR.y]			;platform Y
		sub		b								;-16
		ld		[ix+PLATFORM_STR.item_y],a
		;x
		ld		a,[ix+PLATFORM_STR.x]			;platform X
		add		8
		ld		[ix+PLATFORM_STR.item_x],a
		pop		af
		;;now ix platform str & iy item str		
		
		or		a
		ret		z					;type 0 ... leave
		dec		a		;1?
		jr.		z,.set_inmune
		dec		a		;2?
		jr.		z,.set_rocket
		;3
		;set_flash
		ld		a,1
		ld		[flash_battery_already_generated],a
		ld		a,[height+1]
		or		a
		jr		nz,.easier1
		ld		a,FLASH_CREATION_COUNTDOWN
		jr.		.cont1
.easier1:
		ld		a,FLASH_CREATION_COUNTDOWN/4
.cont1:
		ld		[flash_battery_to_allow_generation_coundown],a
		ret
		
.set_rocket:		
		ld		a,1
		ld		[rocket_already_generated],a
		ld		a,[height+1]
		or		a
		jr		nz,.easier2
		ld		a,ROCKET_CREATION_COUNTDOWN
		jr.		.cont2
.easier2:
		ld		a,ROCKET_CREATION_COUNTDOWN/4
.cont2:
		ld		[rocket_to_allow_generation_coundown],a		
		ret
		
.set_inmune:
		ld		a,1
		ld		[inmune_already_generated],a
		ld		a,[height+1]
		or		a
		jr		nz,.easier3
		ld		a,INMUNE_CREATION_COUNTDOWN
		jr.		.cont3
.easier3:
		ld		a,INMUNE_CREATION_COUNTDOWN/4
.cont3:		
		ld		[inmune_to_allow_generation_coundown],a		
		ret






spawn_last_height:
		ld		hl,list1
		ld		de,heap1
		call	add_element_list	
		;hl block start address or 0xFFFF if not more space
		;b block number
		push	hl
		pop		ix
		inc		ix			;first byte addressed
		;it's got a platform struct (but different type!)
		ld		a,#f0
		ld		[ix+PLATFORM_STR.y],a
		ld		a,255-16
		ld		[ix+PLATFORM_STR.x],a
		ld		a,LAST_HEIGHT_MARK
		ld		[ix+PLATFORM_STR.type],a
		xor		a
		ld		a,[ix+PLATFORM_STR.there_is_item]
		ret





;live platform y should be between Y=#F0 and #FF
;a - platform type  0=normal, 1-LR , 2-UD, 3-One touch
create_random_live_platform:
		push	af
		call	create_platform
		call	rand
		or		#f0		
		ld		[ix+PLATFORM_STR.y],a		
		pop		af				
		or		a
		;ld		a,0			;HACK!!!!
		jr		z,.type_0_normal
		dec		a
		jr		z,.type_1_LR
		dec		a
		jr		z,.type_2_UD
		;3 One touch
		ld		a,PLATFORM_ONE_TOUCH
		ld		[ix+PLATFORM_STR.type],a
		jr.		.spawn_items
		
.type_0_normal:
		ld		a,PLATFORM_REGULAR	
		ld		[ix+PLATFORM_STR.type],a
		jr.		.spawn_items


.type_2_UD:
		call	rand
		bit		0,a
		ld		a,15
		jr		z,.short_path
		;long path
		add		5
.short_path:	
		ld		[ix+PLATFORM_STR.max_vcount],a
								;UD platforms path max length
		ld		[ix+PLATFORM_STR.vcount],a
		xor		a
		ld		[ix+PLATFORM_STR.stepy],a			;be sure excess is 0

		ld		b,1
		call	rand
		bit		0,a
		jr		z,.cero
[2]		inc		b
.cero:	
		ld		[ix+PLATFORM_STR.vv],b
		ld		a,PLATFORM_UD
		ld		[ix+PLATFORM_STR.type],a		
		jr.		.spawn_items
		
.type_1_LR:	
		ld		a,PLATFORM_LR
		ld		[ix+PLATFORM_STR.type],a
		
		ld		a,[ix+PLATFORM_STR.x]
		cp		16
		jr		c,.positive						;fix... if X too low ...go right always!
		;common code for LR and UD
		call	rand
		bit		7,a
		jr		z,.positive
		;negativo
		bit		0,a
		jr		z,.menosuno
		;menosdos
		ld		a,-4
		jr		.assign_vv_hv
.menosuno:
		ld		a,-2
		jr		.assign_vv_hv		
.positive:
		bit		0,a
		jr		z,.uno
		;dos
		ld		a,4
		jr		.assign_vv_hv
.uno:	
		ld		a,2
.assign_vv_hv:		
		ld		[ix+PLATFORM_STR.hv],a
		;ld		[ix+PLATFORM_STR.vv],a
		
		
;;ADD ITEM?
.spawn_items:
		
		call	shall_I_spawn_new_items
		jr.		nz,.skip_item_spawn
		ld		b,a
		and		#03
		jr		z,.carry_on_create_item
		;item is not type 0, so 1,2 or 3... let's see
		dec		a		;1?
		jr.		z,.check_inmune
		dec		a		;2?
		jr.		z,.check_rocket
		;3
		;check_flash
		ld		a,[flash_battery_already_generated]
		or		a
		jr.		z,.carry_on_create_item
		jr.		.skip_item_spawn				;NZ=> cannot create this item at the moment
.check_rocket:		
		ld		a,[rocket_already_generated]
		or		a
		jr.		z,.carry_on_create_item
		jr.		.skip_item_spawn				;NZ=> cannot create this item at the moment
.check_inmune:
		ld		a,[inmune_already_generated]
		or		a
		jr.		nz,.skip_item_spawn				;NZ=> cannot create this item at the moment
		
		
.carry_on_create_item:
		ld		a,b
		;a bits 0,1 holds item type
		;;;;related_item_ptr a #ffff sino se mete item en la plataforma
		call	create_item_on_platform				;;assigns index item number inside
		;;item pointer on iy
		;;;;inc		ix			;just to include heap block control byte
		;ix platform,   iy item
		;writing down on child about parent
		ld		[ix+PLATFORM_STR.there_is_item],1
		ret		
		

.skip_item_spawn:		
		ld		[ix+PLATFORM_STR.there_is_item],0
		ret
		
		






;common code for
;create_random_live_platform and create_random_initial_platform
create_platform:
		ld		hl,list1
		ld		de,heap1
		call	add_element_list	
		;hl block start address or 0xFFFF if not more space
		;b block number
		push	hl
		pop		ix
		inc		ix			;first byte addressed
		
		;entity id is heap block id ... it must be unique!
		;b holds block id
		ld		[ix+PLATFORM_STR.id],b

		ld		a,32
		ld		[ix+PLATFORM_STR.width],a
		ld		a,12
		ld		[ix+PLATFORM_STR.height],a
		xor		a
		ld		[ix+PLATFORM_STR.vcount],a

		;X
		call	rand
		;quick fix to avoid >255-32
		and		11011100b
		add		3								;if to close to 0 some LR platforms start getting through screen edges X-D
		ld		[ix+PLATFORM_STR.x],a


		ret





dump_sprites:
		;access to spat
		ld		e,#3
		ld		hl,#fe00			;#3fe00 spat sprite attribs
		CALL	G9kSetVramWrite	
		
		ld		C,G9K_VRAM
		ld		hl,player_sprites_attribs
[4*4]	outi	
		ret









;ret
;a - rnd number from 0 - 255  
rand:
	push	bc
	push	hl
	
	ld		hl,random_index
	inc		[hl]
	ld		a,[hl]
	ld		hl,random_file	
	ld		b,0
	ld		c,a
	add		hl,bc
	ld		a,[hl]						;get random number from random_file
	push	af
	ld		hl,random_index
	add		[hl]
	ld		[random_index],a
	
	ld		a,r
	ld		b,a
	pop		af
	
	add		b
	
	
	pop		hl
	pop		bc
	
	ret  
  
















;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; GENERAL CODE


;cleans  from #00000 to #3FE00-1 and #40000 to #7c000
clean_pattern_model_table:

	;let's clean tile 0 plane A at #00000
	ld		b,16
	ld		hl,0
.loop1:
	push	bc
	push	hl
	ld		e,#0
	;hl set
	CALL	G9kSetVramWrite	
	xor		a
	;4 bytes per 8x8 tile row (8 pixels)
	ld		c,G9K_VRAM
[4]	out		[c],a
	pop		hl
	ld		de,#80			;32 8x8 tiles per row, every line is 4 bytes long so 32x4=128=#80
	add		hl,de
	pop		bc
	djnz	.loop1
		


	;let's clean tile 0 plane B	at #40000
	ld		b,16
	ld		hl,0
.loop2:
	push	bc
	push	hl
	ld		e,#4
	;hl set
	CALL	G9kSetVramWrite	
	xor		a
	;ld		b,4				;4 bytes per 8x8 tile row (8 pixels)
	ld		c,G9K_VRAM
[4]	out		[c],a
	pop		hl
	ld		de,#80			;32 8x8 tiles per row, every line is 4 bytes long so 32x4=128=#80
	add		hl,de
	pop		bc
	djnz	.loop2


;now clean name tables
	;plane A, #7c000 - 7dfff
	;plane B, #7c000 - 7dfff
	
	ld		e,#7
	ld		hl,#c000
	CALL	G9kSetVramWrite	
	ld		hl,#4000
	ld		c,G9K_VRAM
	ld		b,0

.loop3:
	out		[c],b
	dec		hl
	
	ld		a,h
	or		l
	jr		nz,.loop3
	ret











setup_nametable:
;A PLANE fill attribs ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
		di

		;ld		hl,0
		;ld		[vram_first_pattern_name],hl
		;call	setup_nametable_Aplane

		ld		e,#7
		ld		hl,#c000			;form #e000 to #f000
		CALL	G9kSetVramWrite	

		ld		hl,#c000
		LD		C,G9K_VRAM	
		
.loop_a:
		xor		a
		out		[c],a
		inc		hl
		ld		a,h
		cp		#e0
		jr		nz,.loop_a
		


		
;B PLANE fill attribs ;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
		ld		e,#7
		ld		hl,#e000			;form #e000 to #f000
		CALL	G9kSetVramWrite	
		push	hl					;(**)
		
		ld		b,32
		
		ld		hl,#000	;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;		
		LD		C,G9K_VRAM		
.loop_b:
		ld		a,l
		out		[c],a
		ld		a,h
		out		[c],a
		inc		hl
		
		djnz	.loop_b
		
		pop		de
		push	hl				;current counter (*)
		ld		hl,128;32*2
		
		add		hl,de				
		ld		e,#7		
		CALL	G9kSetVramWrite	

		push	hl
		pop		de			;save on de for a while

		pop		hl		;continuamos  (*)
		push	de		;save for next row (**)
		
		ld		b,32
		LD		C,G9K_VRAM		
		
		ld		a,d
		cp		#00
		jr		nz,.loop_b
		ld		a,e
		or		a
		jr		z,.fin_b
		jr		.loop_b

.fin_b:
		pop		hl			;(**)
		ret
		
		
		
		
		
		
		
		


;[vram_first_pattern_name] - first pattern name	
setup_nametable_Aplane:
		
		ld		e,#7
		ld		hl,#c000			;form #c000 to #d000
		CALL	G9kSetVramWrite	
		push	hl					;(**)
		
		ld		b,32
		
		ld		hl,[vram_first_pattern_name]
		LD		C,G9K_VRAM		
.loop:
		ld		a,l
		out		[c],a
		ld		a,h
		out		[c],a
		inc		hl
		
		djnz	.loop
		
		pop		de
		push	hl				;current counter (*)
		ld		hl,128;32*2
		
		add		hl,de				
		ld		e,#7		
		CALL	G9kSetVramWrite	

		push	hl
		pop		de			;save on de for a while

		pop		hl		;continuamos  (*)
		push	de		;save for next row (**)
		
		ld		b,32
		LD		C,G9K_VRAM		
		
		ld		a,d
		cp		#e0
		jr		nz,.loop
		ld		a,e
		or		a
		jr		z,.fin
		jr		.loop

.fin:
		pop		hl			;(**)
		ret
		
		
		
		
		
		
		
		
		
;[vram_first_pattern_name] - first pattern name	
setup_nametable_Bplane:
		
		ld		e,#7
		ld		hl,#e000			;form #c000 to #d000
		CALL	G9kSetVramWrite	
		push	hl					;(**)
		
		ld		b,32
		
		ld		hl,[vram_first_pattern_name]
		LD		C,G9K_VRAM		
.loop:
		ld		a,l
		out		[c],a
		ld		a,h
		out		[c],a
		inc		hl
		
		djnz	.loop
		
		pop		de
		push	hl				;current counter (*)
		ld		hl,128;32*2
		
		add		hl,de				
		ld		e,#7		
		CALL	G9kSetVramWrite	

		push	hl
		pop		de			;save on de for a while

		pop		hl		;continuamos  (*)
		push	de		;save for next row (**)
		
		ld		b,32
		LD		C,G9K_VRAM		
		
		ld		a,d
		cp		#00
		jr		nz,.loop
		ld		a,e
		or		a
		jr		z,.fin
		jr		.loop

.fin:
		pop		hl			;(**)
		ret		
		
		
		
		
		
		
		
		
		
		
		
		

		
		
		
		
		
		
		
		













	
	
	
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


G9kDetect:
; Input    :    none
; Output   :    Z=detected , NZ=not detected
; Modifies :  A,C,E,H,L,F
; Works but could be saver
                  LD      E,0
                  LD	  H,E
                  LD      L,E
                  CALL    G9kSetVramWrite
                  LD      A,0A2h
                  OUT     (G9K_VRAM),A
                  LD      E,0
                  LD	  H,E
                  LD      L,E
                  CALL    G9kSetVramRead
                  IN      A,(G9K_VRAM)
                  CP      A,0A2h
                  RET


		
G9kReset:
; Function :    Resets v9990, Deletes Palette, Sprites off,stops current blit operation, puts V9990 in correct RAM config and disables display
; Input    :    None
; Output   :    None
; Notes    :    Doesn't change current adjust
; Modifies : 	A,B

                G9kReadReg G9K_DISPLAY_ADJUST + G9K_DIS_INC_READ
                PUSH    AF      ; Save adjust value

                ; Set reset state
                LD      A,G9K_SYS_CTRL_SRS
                OUT     (G9K_SYS_CTRL),A
                ; Clear reset state
                XOR     A,A
                OUT     (G9K_SYS_CTRL),A

                POP     AF
                OUT     (G9K_REG_DATA),A        	; Restore adjust value

                G9kWriteReg G9K_OPCODE,G9K_OPCODE_STOP
                G9kWriteReg G9K_CTRL,G9K_CTRL_DIS_SPD+G9K_CTRL_VRAM512

                ; Clear current palette
                G9kWriteReg G9K_PALETTE_PTR,0       ; A becomes 0
                LD      B,64 * 3
                      OUT     (G9K_PALETTE),A
                      DJNZ    $-2
                OUT (G9K_OUTPUT_CTRL),A    	   ; Set output GFX9000
                RET




G9kSetScreenMode:
; A = Mode
; B = Bit per dot
; C = Image size
; D = Interlace
; E = Palette control register

                LD      L,A
                ADD     A,A
                ADD     A,L     ; A  = A * 3
                LD      HL,G9K_MODE_TABLE
                ADD_HL_A
                LD      A,G9K_SCREEN_MODE0
                OUT     (G9K_REG_SELECT),A
                LD      A,(HL)  ; Get fixed settings for mode reg 6
                INC     HL
                OR      A,B     ; Set bits per dot
                OR      A,C     ; Set image size
                OUT     (G9K_REG_DATA),A
                LD      A,(HL)  ; Get fixed settings for mode reg 7
                INC     HL
                DEC     D
                INC     D       ; Is d 0?
                JR      Z,$+4
                     OR    A,G9K_SCR1_EO+G9K_SCR1_IL
                OUT     (G9K_REG_DATA),A
                LD      A,(HL)
                OUT     (G9K_SYS_CTRL),A
                G9kWriteReg G9K_PALETTE_CTRL,e
                RET


G9kSetCmdWriteMask:
; HL = mask value
		G9kWriteReg G9K_WRITE_MASK,L
		LD      A,H
		OUT     (G9K_REG_DATA),A
		RET



G9kDisplayEnable:
; Modifies A
                  G9kReadReg G9K_CTRL+G9K_DIS_INC_READ
                  OR      A,G9K_CTRL_DISP
                  OUT     (G9K_REG_DATA),A
                  RET

G9kDisplayDisable:
; Modifies A
                  G9kReadReg G9K_CTRL+G9K_DIS_INC_READ
                  AND     A,255-G9K_CTRL_DISP
                  OUT     (G9K_REG_DATA),A
                  RET

G9kSpritesEnable:
; Modifies A
                  G9kReadReg G9K_CTRL+G9K_DIS_INC_READ
                  AND     A,255-G9K_CTRL_DIS_SPD
                  OUT     (G9K_REG_DATA),A
                  RET

G9kSpritesDisable:
; Modifies A
                  G9kReadReg G9K_CTRL+G9K_DIS_INC_READ
                  OR      A,G9K_CTRL_DIS_SPD
                  OUT     (G9K_REG_DATA),A
                  RET        



G9kCopyRamToXY:
; HL = Pointer to data
; BC = Bytes to copy
		LD      A,B
		LD      B,C
		INC     B
		DEC     B
		JR      Z,$+3
                      INC    A
                LD      C,G9K_CMD_DATA
                      OTIR
                      DEC     A
                      JP   NZ,$-3
                RET







G9kCopyXYToXY:
; HL = Pointer to data  (format: SourceX,SourceY,DestX,DestY,Width,height) struct G9K_COPY_XY_XY
		
		LD      A,G9K_SC_X
		OUT     (G9K_REG_SELECT),A
		LD      BC,12*256+G9K_REG_DATA
		G9kCmdWait
		OTIR
		G9kWriteReg G9K_OPCODE,G9K_OPCODE_LMMM
		RET




G9kSetupCopyRamToXY:
; Input   : HL = pointer to parameters (format: left,top,width,height)
; Modifies: A,BC,HL
		LD      A,G9K_DS_X
		OUT     (G9K_REG_SELECT),A
		LD      BC,8*256+G9K_REG_DATA
		G9kCmdWait
		OTIR
		G9kWriteReg G9K_OPCODE,G9K_OPCODE_LMMC
		RET










G9kSetVramRead:
; Function :    Sets Vram read address
; Input    : 	E:HL VRAM address
; Output   : 	none
; Modifies : 	A,C

                 LD      A,G9K_READ_ADDR
                 OUT     (G9K_REG_SELECT),A
                 LD      C,G9K_REG_DATA
                 OUT     (C),L
                 OUT     (C),H
                 OUT     (C),E
                 RET







G9K_MODE_TABLE
                ; Pattern mode 1      (P1)
                DB      G9K_SCR0_P1+G9K_SCR0_DTCLK4
                DB      0
                DB      G9K_SYS_CTRL_XTAL
                ; Pattern mode 2      (P2)
                DB      G9K_SCR0_P2+G9K_SCR0_DTCLK4
                DB      0
                DB      G9K_SYS_CTRL_XTAL
                ; Bitmap 256 * 212    (B1)
                DB      G9K_SCR0_BITMAP+G9K_SCR0_DTCLK4
                DB      0
                DB      G9K_SYS_CTRL_XTAL
                ; Bitmap 384 * 240    (B2)
                DB      G9K_SCR0_BITMAP+G9K_SCR0_DTCLK2
                DB      0
                DB      G9K_SYS_CTRL_MCKIN
                ; Bitmap 512 * 212    (B3)
                DB      G9K_SCR0_BITMAP+G9K_SCR0_DTCLK2
                DB      0
                DB      G9K_SYS_CTRL_XTAL
                ; Bitmap 768 * 212    (B4)
                DB      G9K_SCR0_BITMAP+G9K_SCR0_DTCLK
                DB      0
                DB      G9K_SYS_CTRL_MCKIN
                ; Bitmap 640 * 400    (B5)
                DB      G9K_SCR0_BITMAP+G9K_SCR0_DTCLK
                DB      G9K_SCR1_HSCN
                DB      G9K_SYS_CTRL_XTAL
                ; Bitmap 640 * 480    (B6)
                DB      G9K_SCR0_BITMAP+G9K_SCR0_DTCLK
                DB      G9K_SCR1_HSCN+G9K_SCR1_C25M
                DB      G9K_SYS_CTRL_XTAL
                ; Bitmap 1024 * 212   (B7) (undocumented mode)
                DB      G9K_SCR0_BITMAP+G9K_SCR0_DTCLK
                DB      0
                DB      G9K_SYS_CTRL_XTAL









;controllers








;returns 0P2TRLDU on a and 	controller_status
; beware of this
;Philips VG8000  4th row is  6 K P ' # R 7 H  ..... so M will be R	
; Joystick works fine on this computer	
update_controllers_status:
		push	bc
		call	really_update_controllers_status
		;a holds  0P2TRLDU
		ld		[controller_status],a
		pop		bc
		ret









;depends on the next rountine
;	returns 
;	a - 0P2TRLDU
really_update_controllers_status:
		call	check_8th_keyboard_row
[4]		rrc		a
		ld		b,a		;save for later  xxxTRDUL
		
		and		#01		;save L
		sla		a
		sla		a		;now 00000L00
		ld		c,a		;save for later
		
		ld		a,b		;again we've got xxxTRDUL. I am interested on leaving 000000DU on a
		srl		a
		and		00000011b
						;we've got 000000DU on a
		or		c		;now we've got 00000LDU
		ld		c,a		;save for later
		
		ld		a,b
		and		00011000b ;we've got 000TR000
		or		c
		;finally		000TRLDU    
		
		;and		00000100			;preserve just 				
		ld		b,a		;save for later
		call	check_4th_keyboard_row			;check M & P
		push	af
		and		00000100b						;filter just M
		add		a
		add		a								
		add		a								;shift 3th to 6th bit
		or		b								;merge with previous
		ld		b,a
		
		call	read_joy_0
		and		00111111b	;we want just 002TRLDU  from joystick		(2 is second trigger)
		or		b			;added 000TRLDU from keyboard
		ld		b,a			;save for later
		pop		af			; let's check on P
		
		and		00100000b
		add		a			;P status on 6th bit  ... so 0P2TRLDU
		or		b

		ret




;ret
;	a -			RDULxxxT
check_8th_keyboard_row:
		di
		in		a,(#aa)
		and		#f0
		or		8
		out		(#aa),a
		in		a,(#a9)
		ei
		cpl		
		
		ret		
	
;ret
;	a -			xxxxxMxx
check_4th_keyboard_row:
		di
		in		a,(#aa)
		and		#f0
		or		4
		out		(#aa),a
		in		a,(#a9)
		ei
		cpl
		
		ret		



;ret 
;	a -            xxxTRLDU	
read_joy_0:
			di
			ld		a,15
			out		[PSG_A],a
			in		a,[PSG_R]
			and		10111111b				;joy0
			
			out		[PSG_W],a				;set joy0
		
			ld		a,14
			out		[PSG_A],a
			in		a,[PSG_R]
			
			ei
			cpl
			
			ret	






start_v9990_ints_stop_vdp_ints:
	di
	G9kWriteReg	G9K_INT_ENABLE,1			;activate v9990 interrupts!
	;y aqui desactivamos las interrupciones del vdp del MSX (ya no nos importa que fuese a 50Hz o 60Hz)
	ld	a,[RG1SAV]
	and	11011111b					;disables interrupt
	ld	[RG1SAV],a
	out	(#99),a
	ld	A,1+128
	;ei
	out	(#99),a	
	ret









;a - number to compare
;b - lower number
;c - higher number
; ret
;	a - 0 false, 1 true
its_between_byte:
	cp	b
	jr	c,.false
	cp	c
	jr	nc,.false
	;true
	ld	a,1	
	ret
.false:
	xor	a
	ret



;hl - number to compare
;[ix] - lower word number
;[ix+2] - upper word number
its_between_word:
	;high byte
	ld	a,h	
	cp	[ix+1]
	jr	c,.false
	jr	nz,.next_number
	;lower byte
	;if higher is equal
	ld	a,l
	cp	[ix]
	jr	c,.false
	
	;next number
.next_number:	
	ld	a,h
	cp	[ix+3]
	jr	c,.true
	jr	nz,.false
	;lower byte
	ld	a,l
	cp	[ix+2]
	jr	nc,.false
	;true
.true:	
	ld	a,1	
	ret
.false:
	xor	a
	ret








g9k_base equ 50h

my_readpalette:
 ;  HL=pointer to buffer wherin palette data is stored: 1 byte per colour
 ;   C=Palette pointer offset <-El indice se calcula contando cada color con 4 bytes
 ;   B=Number of bytes to read <-Cada color solo usa 3 bytes al leer o escribir 
 ;   B=16*3 <- complete palette
 ;
        ld a,14
        out [g9k_base+4],a
        ld a,c
        out [g9k_base+3],a
        ld c,G9K_PALETTE
.bucle:
        ;ini
        in a,[G9K_PALETTE]
        and 00011111b
        ld [hl],a
        inc hl
        dec b
        jr nz,.bucle
        ret        


 ;  HL=pointer to buffer wherin palette data is stored: 1 byte per colour
 ;   C=Palette pointer offset <-El indice se calcula contando cada color con 4 bytes
 ;   B=Number of bytes to read <-Cada color solo usa 3 bytes al leer o escribir 
 ;   B=16*3 <- complete palette

my_writepalette:
        ld a,14
        out [g9k_base+4],a
        ld a,c
        out [g9k_base+3],a
        ld c,G9K_PALETTE
.bucle:
		otir	
		ret





/*
;fades colors 1-14, increases color 15
;paleta_planoB mas be up to date
fade_out_14_palette_colors_make15th_brighter:
		ld		hl,paleta_planoB ; first colour is skipped already
		ld		b,3*14
.loop:
		ld		a,[hl]
		;srl		a				;/2
		or		a
		jr		z,.skip
		dec		a
		ld		[hl],a		
.skip:
		inc		hl
		djnz	.loop

;color 15
;hl	already in position
		ld		a,[hl]
		cp		#1f
		jr		nc,.next_1
		sla		a				;x2
		ld		[hl],a
.next_1:		
		inc		hl
		ld		a,[hl]
		cp		#1f
		jr		nc,.next_2
		sla		a				;x2
		ld		[hl],a
.next_2:		
		inc		hl
		ld		a,[hl]
		cp		#1f
		ret		nc
		sla		a				;x2
		ld		[hl],a

		ret
*/





fade_out_14_palette_colors_make15th_brighter:
		ld		hl,paleta_planoB+(2*3) ; first colour is skipped already ... focus on colour index 3
		ld		b,3*1
.loop:
		ld		a,[hl]
		;srl		a				;/2
		or		a
		jr		z,.skip
		dec		a
		ld		[hl],a		
.skip:
		inc		hl
		djnz	.loop
		ret








delay_palette_shit:
	;delay
	ld		hl,#406;[palette_delay] ;#4e0			;because of pallette change
.delay_loop:
	nop
	dec		hl
	ld		a,h
	or		l
	jr		nz,.delay_loop
	ret









setIM2tableAndHook:

; disable interrupts while we're install ours
	di
; set up the interrupt jump table to jump to $9A9A
	
	;ld a,#de
	ld a,#f0
	;ld (#df00),a
	ld (#f000),a
	;ld hl,#df00
	;ld de,#df01
	ld hl,#f000
	ld de,#f001	
	ld bc,256				;OJO... la tabla son 257 bytes!!! Tocatelaspelotas!!!
	ldir	
	
	;switch palette cycling to off
	xor		a
	ld		[palette_cycling],a
	
	
	ld		a,#c3
	;ld		[#dede],a
	ld		[#f0f0],a
	ld		hl,isr
	;ld		[#dedf],hl
	ld		[#f0f1],hl
	
; set $99 into I
	;ld a,$df
	ld a,$f0
	ld I,a
; set interrupt mode 2
	im 2
	
	;ei
	ret
		





myG9KVSync:
		ei
.loop_int:
		ld		a,[int_flag]
		or		a
		jr		nz,.loop_int

		di
		ld		a,1
		ei
		ld		[int_flag],a

		 IN      A,(G9K_STATUS)
		 AND     A,G9K_STATUS_VR
		 JR	Z,$-4	
		 
		 ret





print_ending_spaceship_on_planeA:

		;first tile #614
		;#c000+#80*13+2*8-2
		;


		ld		e,#7
		ld		hl,#cd00+#80	
		push	hl
		CALL	G9kSetVramWrite

		ld		hl,#614;#640

		ld		b,5				;rows
.row_loop:
		push	bc
		ld		b,12			;tiles per row		
		LD		C,G9K_VRAM	
.loop:
		ld		a,l
		out		[c],a
		ld		a,h
		out		[c],a
		inc		hl
		
		djnz	.loop

		ld		d,0
		ld		e,32-12			
		add		hl,de
		ld		[vram_first_pattern_name],hl

		pop		bc

		pop		hl
		ld		d,0
		ld		e,32*2*2 ;(2 bytes per tile and right side plane *2) = #80
		add		hl,de
		
		ld		e,#7
		;ld		hl,#c000			
		CALL	G9kSetVramWrite

		push	hl

		ld		hl,[vram_first_pattern_name]	;next tile number

		djnz	.row_loop

		pop		hl		;leave stack ok



		ld		e,#7
		ld		hl,#cd00+#80+(12*2)+#80	
		push	hl
		CALL	G9kSetVramWrite

		ld		hl,#614+192
		ld		b,4				;rows
.row_loop_2:
		push	bc
		ld		b,4			;tiles per row		
		LD		C,G9K_VRAM	
.loop_2:
		ld		a,l
		out		[c],a
		ld		a,h
		out		[c],a
		inc		hl
		
		djnz	.loop_2

		ld		d,0
		ld		e,32-4			
		add		hl,de
		ld		[vram_first_pattern_name],hl

		pop		bc

		pop		hl
		ld		d,0
		ld		e,32*2*2 ;(2 bytes per tile and right side plane *2) = #80
		add		hl,de
		
		ld		e,#7
		;ld		hl,#c000			
		CALL	G9kSetVramWrite

		push	hl

		ld		hl,[vram_first_pattern_name]	;next tile number

		djnz	.row_loop_2

		pop		hl		;leave stack ok

		ret



btv_logo:
		dw	   #06b8,	#06b9	,#06ba	 ,#06bb	  ,#06bc   ,#06bd
		dw	   #06b8+32,#06b9+32,#06ba+32,#06bb+32,#06bc+32,#06bd+32
		dw	   #06b8+64,#06b9+64,#06ba+64,#06bb+64,#06bc+64,#06bd+64
		

print_bitvision_minilogo:


		ld		e,#7
		ld		hl,#c610-2	
		CALL	G9kSetVramWrite
		
		LD		C,G9K_VRAM
		ld		hl,btv_logo
		ld		b,12
		otir
		
		ld		e,#7
		ld		hl,#c610+#80-2
		CALL	G9kSetVramWrite
		
		LD		C,G9K_VRAM
		ld		hl,btv_logo+12
		ld		b,12
		otir

		ld		e,#7
		ld		hl,#c610+#80+#80-2
		CALL	G9kSetVramWrite
		
		LD		C,G9K_VRAM
		ld		hl,btv_logo+12+12
		ld		b,12
		otir
		

		ret




/*

;a - hex val to print
;de - vram dest
print_debug_byte:
		push	bc
		push	de
		
		call	NumToHex
		;de ascii number

		ld		a,d
		ld		[aux],a
		ld		a,e
		ld		[aux+1],a
		
		ld		bc,2
		ld		hl,aux
		pop		de
		call	#5c


		pop		bc

		ret



;a - byte to convert
; return
;	de - ascii numbers for hex digits on d & e
NumToHex:    ld c, a   ; a = number to convert
            call Num1
            ld d, a
            ld a, c
            call Num2
            ld e, a
            ret  ; return with hex number in de

Num1:        rra
            rra
            rra
            rra
Num2:        or $F0
            daa
            add a, $A0
            adc a, $40 ; Ascii hex at this point (0 to F)   
            ret

*/




enemy_waving_offset_table:
			db		0,0,0,3,0,3,0,0,0,3,0,3,0,0,0,3,0,3,0,0,0,3,0,3,0,0,0,3,0,3,0,0,0,3,0,3,0,0,0
			db		-3,0,-3,0,0,0,-3,0,-3,0,0,0,-3,0,-3,0,0,-3,0,-3,0,0,0,-3,0,-3,0,0,0,-3,0,-3,128			;128 list end


logo_glowing_effect:
	db	#00,#18,#0C, #00,#1F,#0A, #12,#1F,#1A
	db	#00,#19,#0C, #00,#1e,#09, #12,#1e,#19
	db	#00,#1a,#0C, #00,#1d,#08, #12,#1d,#18
	db	#00,#1b,#0C, #00,#1c,#07, #12,#1c,#17
	db	#00,#1c,#0C, #00,#1b,#06, #12,#1b,#16
	db	#00,#1d,#0C, #00,#1a,#05, #12,#1a,#15
	db	#00,#1e,#0C, #00,#19,#04, #12,#19,#14
	db	#00,#1f,#0C, #00,#18,#03, #12,#18,#13
	                    
	db	#00,#1e,#0C, #00,#19,#04, #12,#19,#14
	db	#00,#1d,#0C, #00,#1a,#05, #12,#1a,#15
	db	#00,#1c,#0C, #00,#1b,#06, #12,#1b,#16
	db	#00,#1b,#0C, #00,#1c,#07, #12,#1c,#17
	db	#00,#1a,#0C, #00,#1d,#08, #12,#1d,#18
	db	#00,#19,#0C, #00,#1e,#09, #12,#1e,#19










gameplay_level:
		;lower_height, higher height. enemy_generation_mask, PLATFORM_REGULAR probability, PLATFORM_LR probability, PLATFORM_UD probability, PLATFORM_ONE_TOUCH probability
/*
	dw	0,70
	db	00001111b, 180, 190, 240, 255
	dw	70,120
	db	00000111b, 170, 180, 240, 255
	dw	120,180
	db	00000111b, 150, 180, 240, 255
	dw	180,230
	db	00000011b, 140, 180, 240, 255
	dw	230,290
	db	00000011b, 100, 150, 230, 255
	dw	290,350
	db	00000001b, 80, 200, 210, 255
	dw	350,400
	db	00000001b, 30, 150, 180, 255
	dw	400,450
	db	00000000b, 20, 180, 200, 255
	dw	450,1000
	db	00000000b, 10, 200, 210, 255
*/
    dw	0,40
	db	00001111b, 180, 190, 240, 255
	dw	40,80
	db	00000111b, 170, 180, 240, 255
	dw	80,110
	db	00000111b, 150, 180, 240, 255
	dw	110,150
	db	00000011b, 140, 180, 240, 255
	dw	150,190
	db	00000011b, 100, 150, 230, 255
	dw	190,230
	db	00000001b, 100, 200, 210, 255
	dw	230,270
	db	00000001b, 60, 160, 180, 255
	dw	270,310
	db	00000000b, 30, 180, 200, 255
	dw	310,1000
	db	00000000b, 10, 200, 210, 255











;;=============== BSCROLL

MAP_HEIGHT_B			equ		330;40;16 ;400
REMIENDO_FILL_STILE_ID	equ		1;33;46		;(see supertile map)

init_displayed_map:
	di
	
	call	remiendo		;we need to write un single line at #7ff80 to #7ffc0 (not included) .. so #40 bytes
	
	ld		hl,#e000
	ld		[vram_scroll_pointerB],hl



	
	ld		hl,initial_map
	ld		b,14			;14 16x16 rows (actually is 13.25 ;-) )
.next_map_row:	
	push	bc
	;upper file
	push	hl
	ld		b,16			;16 supertiles

	ld		iy,longBTS_low
	ld		[lower_iy_buffer],iy
	ld		iy,longBTS
	ld		[upper_iy_buffer],iy	
	
.loop_upper_line:
	ld		a,[hl]
	push	hl	
	call	get_16x16_tile_record		;ix - record start address
	ld		iy,[upper_iy_buffer]
	call	copy_tiles_from_lookuptable_to_buffer_upper_row		;4 bytes
[4]	inc		iy
	ld		[upper_iy_buffer],iy

	ld		iy,[lower_iy_buffer]
	call	copy_tiles_from_lookuptable_to_buffer_low_row		;4 bytes
[4]	inc		iy
	ld		[lower_iy_buffer],iy

	pop		hl
	inc		hl			;next map tile
	djnz	.loop_upper_line
	
	;set VRAM pointer upper row
	ld		hl,[vram_scroll_pointerB]
	ld		e,#7
	CALL	G9kSetVramWrite			
	ld		de,#80						;get ready for next row (it will be lower supertile row)
	ld		hl,[vram_scroll_pointerB]
	add		hl,de
	ld		[vram_scroll_pointerB],hl		

	ld		hl,longBTS
	LD		C,G9K_VRAM
	ld		b,4*16
	otir	;send upper row to VRAM
	

	;set VRAM pointer lower row
	ld		hl,[vram_scroll_pointerB]
	ld		e,#7
	CALL	G9kSetVramWrite			
	ld		de,#80						;get ready for next row (it will be upper supertile row)
	ld		hl,[vram_scroll_pointerB]
	add		hl,de
	ld		[vram_scroll_pointerB],hl		

	ld		hl,longBTS_low
	LD		C,G9K_VRAM
	ld		b,4*16
	otir	;send upper row to VRAM
	
	;upper and lower row written .. so let's jump to the next map row
	pop		hl				;restore map pointer 
	ld		de,16
	add		hl,de			;next map line
	
	pop		bc
	dec		b
	jr.		nz,.next_map_row

	ei
	ret





remiendo:			;si supertile esta hecho por 4 tiles, se usa solo el superior izquierda
	ld		hl,#ff80
	ld		e,#7
	CALL	G9kSetVramWrite			

	
	LD		C,G9K_VRAM
	ld		b,#20		;#20 x 2
.fill:
	ld		hl,(((REMIENDO_FILL_STILE_ID /16) * 64) + 2*(REMIENDO_FILL_STILE_ID mod 16)) and #FFFF
	out		[c],l
	
	ld		a,REMIENDO_FILL_STILE_ID
	out		[c],h
	
	djnz	.fill
	
	ret




init_scrollB:

	ld		hl,background_tilemap +  (16*MAP_HEIGHT_B)		;one byte per 16x16 big tile
	ld		[base_map_pointerB],hl
	ld		[current_map_pointerB],hl
	
	ld		hl,#e038+(#80*63);#E038 ;#F038;#D000-(64*2)+#100 - 8
	ld		[vram_scroll_pointerB],hl  	;64 tiles width (virtual resolution) 2 bytes per tile
	
	ld		a,7
	ld		[current_scroll_lineB],a
	
	ld		a,#ff
	ld		[low_rowB],a					;

	ret



;writes next scroll bit on VRAM
feed_scrollB:

		ld		e,#7
		ld		hl,[vram_scroll_pointerB]			;form #c000 to #d000
		CALL	G9kSetVramWrite	
	
		LD		C,G9K_VRAM		
		ld      hl,btsB

		ld		b,8						;4 tiles
		otir

		ret




do_scrollB:
	ld		hl,[cutre_scrollB]
	dec		hl
	ld		[cutre_scrollB],hl

	G9kWriteReg	G9K_SCROLL_LOW_Y_B,l
	ld		a,h
	and		#01
	ld		h,a
	G9kWriteReg	G9K_SCROLL_HIGH_Y_B,h
	
	ret







;a - 16x16 tile number
; destroys hl,de
; returns
;	ix - record start address
get_16x16_tile_record:

		ld		h,0
		ld		l,a
		
		add		hl,hl
		add		hl,hl						;x4
		add		hl,hl						;x8
			
		ld		de,map_tiles_lookup			;every record has 4 words (8 bytes)
		add		hl,de
		push	hl
		pop		ix							;ix has the address to the right record at the lookup table


		ret





;ix -  src
;iy -  dest
copy_tiles_from_lookuptable_to_buffer_low_row:
		;first tile
		ld		a,[ix+5]					;first low byte
		ld		[iy],a
		ld		a,[ix+4]					;second high byte
		ld		[iy+1],a
		
		;second tile
		ld		a,[ix+7]					;first low byte
		ld		[iy+2],a
		ld		a,[ix+6]					;second high byte
		ld		[iy+3],a

		ret


;ix -  src
;iy -  dest
copy_tiles_from_lookuptable_to_buffer_upper_row:
		;first tile
		ld		a,[ix+1]					;first low byte
		ld		[iy],a
		ld		a,[ix]						;second high byte
		ld		[iy+1],a
		
		;second tile
		ld		a,[ix+3]					;first low byte
		ld		[iy+2],a
		ld		a,[ix+2]					;second high byte
		ld		[iy+3],a

		ret

		
		
		

write_eight_scroll_VRAM_B:
	;think of VRAM working area will be from #7C000 to #7D000 ... #1000 = 4KB ... 64 tiles x 32  = 2048 ... but two bytes per tile = 4KB

	;first, let's calculate next vram address & next current_scroll_line
		ld		a,[current_scroll_lineB]
		push	af								;it's gonna update 
		call	update_vram_scroll_pointerB
		pop		af								;but we use previous current_scroll_line
		
	;now populate vram scroll buffer & update variables
		cp		7								;scroll line?
		jr		nz,update_just_current_map_pointerB
	
	;update variables
		ld		a,[low_rowB]
		cpl
		ld		[low_rowB],a
		bit		0,a		
		ld		hl,[base_map_pointerB]				;for case low_row==1 (upper)
		jr		nz,dont_change_base_map_pointerB ;  if 1 (upper) begin again with same base_map_pointer
		;low row again... this is a new tile row from map
		;base_map_pointer = base_map_pointer - 16, check if 0
		;new base_map_pointer!
		SCF
		CCF				;cf unset
		
		ld		hl,[base_map_pointerB]
		ld		de,background_tilemap ;map		
		
		sbc		hl,de				;substraction
		ld		a,h
		or		l				;0? did we reach the map top?
		jr		nz,didnt_reach_map_topB
		;reached map top
		ld		hl,background_tilemap + (16*MAP_HEIGHT_B)-16
		jr		update_base_mapB
didnt_reach_map_topB:		

		ld		hl,[base_map_pointerB]
		SCF
		CCF				;cf unset
		ld		de,16
		sbc		hl,de
		
update_base_mapB:		
		ld		[base_map_pointerB],hl
				
dont_change_base_map_pointerB:		
		ld		[current_map_pointerB],hl
		jr.		business_as_usualB
		
update_just_current_map_pointerB:		
		ld		hl,[current_map_pointerB]
[2]		inc		hl
		ld		[current_map_pointerB],hl		;next two map 16x16 map tiles
		jr.		business_as_usualB

	
	








    
  
;depends on current_scroll_line
update_vram_scroll_pointerB:
		
		ld		hl,[vram_scroll_pointerB]
		ld		a,[current_scroll_lineB]
		cp		7			;is it one?
		push	af
		dec		a
		and		#07
		ld		[current_scroll_lineB],a			;current_scroll_line updated! (0-7)
		pop		af		
		jr		nz,carry_onB
		;new situation here!
		
		;hl=#c000+128?							;checking if VRAM top is reached #c000+128
		ld		a,#e0	
		cp		h
		jr		nz,contB
		ld		a,#38
		cp		l
		jr		nz,contB
		;we've reached #c000+128
		ld		hl,0000-(64*2);#F000-(64*2) ;#D000-(64*2)
		ld		[vram_scroll_pointerB],hl
		ret
contB:		
		;previous line
		ld		de,#b8;(64*2*2) - 8
		SCF
		CCF				;cf unset
		sbc		hl,de
		ld		[vram_scroll_pointerB],hl
		ret


carry_onB:
		;updates vram_scroll_pointer bau
		ld		de,8
		add		hl,de
		ld		[vram_scroll_pointerB],hl
		ret




;;================ BSCROLL CODE ENDS







;
;it's just an entity on the list of enemies
;de - vram_scroll_pointer offset
;a - supertile
generate_background_animation:
		push	ix

		push	af
		push	de

		ld		hl,list1
		ld		de,heap1
		call	add_element_list	
		;hl block start address or 0xFFFF if not more space
		;b block number
		inc		hl			;skip first control byte
		push	hl
		pop		ix		

		pop		de
		ld		hl,[vram_scroll_pointerB]
		add		hl,de				;hl current vram pointer
		ld		[ix+BACKGROUND_ANIMATION_STR.vram_ptr],l
		ld		[ix+BACKGROUND_ANIMATION_STR.vram_ptr+1],h

		pop		af
		push	af
		call	get_background_animation_type_from_supertile
		;a holds background animation type
		ld		[ix+BACKGROUND_ANIMATION_STR.type],a
		ld		[ix+BACKGROUND_ANIMATION_STR.y],255-8				;******************************************************* WARNING ... if you change this tile will be killed at wrong time
		ld		[ix+BACKGROUND_ANIMATION_STR.max_delay_counter],b
		ld		[ix+BACKGROUND_ANIMATION_STR.current_delay_counter],1			
		ld		[ix+BACKGROUND_ANIMATION_STR.current_delay_counter+1],c
		ld		[ix+BACKGROUND_ANIMATION_STR.current_delay_counter_extra_max],c		
		ld		[ix+BACKGROUND_ANIMATION_STR.code_action],l 
		ld		[ix+BACKGROUND_ANIMATION_STR.code_action+1],h
		ld		[ix+BACKGROUND_ANIMATION_STR.stile_first_scene],d
		ld		[ix+BACKGROUND_ANIMATION_STR.stile_current],d
		ld		[ix+BACKGROUND_ANIMATION_STR.stile_last_scene],e

		pop		af
		pop		ix

		ret



;a - supertile id
; ret 
;	a - background_animation_type constant
;	hl - specific code to deal with such type
;	b - max delay counter
;	c - extra delay
;	d - first stile scene
;	e - last stile scene
get_background_animation_type_from_supertile:
		cp		15*16
		jr		z,.set_BACKGROUND_ANIM0
		cp		(15*16)+4
		jr		z,.set_BACKGROUND_ANIM0
		cp		(15*16)+8
		jr		z,.set_BACKGROUND_ANIM0
		cp		(13*16)+6
		jr		z,.set_BACKGROUND_ANIM0
		cp		(13*16)+10
		jr		z,.set_BACKGROUND_ANIM0
		cp		(14*16)+12
		jr		z,.set_BACKGROUND_ANIM0



		cp		13*16
		jr		z,.set_BACKGROUND_ANIM1
		cp		14*16
		jr		z,.set_BACKGROUND_ANIM1
		cp		(14*16)+6
		jr		z,.set_BACKGROUND_ANIM1	
		;if not found ... error!
		jr		$	
		;ret
.set_BACKGROUND_ANIM0:
		ld		d,a
		add		3
		ld		e,a
		ld		a,BACKGROUND_ANIM0
		ld		hl,update_BACKGROUND_ANIM0
		ld		b,6;4
		ld		c,0
		ret
.set_BACKGROUND_ANIM1:
		ld		d,a
		add		5
		ld		e,a
		ld		a,BACKGROUND_ANIM1
		ld		hl,update_BACKGROUND_ANIM1
		ld		b,5;3
		ld		c,3								;first frame set 4 countdowns
		ret




;ix - BACKGROUND_ANIMATION_STR
update_BACKGROUND_ANIM:
		dec		[ix+BACKGROUND_ANIMATION_STR.current_delay_counter]
		ret		nz

		ld		a,[ix+BACKGROUND_ANIMATION_STR.max_delay_counter]
		ld		[ix+BACKGROUND_ANIMATION_STR.current_delay_counter],a		;reset counter
		;render stile
		ld		a,[ix+BACKGROUND_ANIMATION_STR.stile_current]
		
		ld 		l,[ix+BACKGROUND_ANIMATION_STR.vram_ptr]
		ld		h,[ix+BACKGROUND_ANIMATION_STR.vram_ptr+1]

		push	ix							;save struct to be updated later		
		push	hl							;vram pointer
		call	get_16x16_tile_record
		;ix 	record address					
		pop		hl							;vram pointer
		push	ix							;save tiles from stile base		(*1)
		
		;send to vram		
		ld		e,#7
		push	hl							;save VRAM pointer
		CALL	G9kSetVramWrite	
		ld		a,[ix+1]					;I don't bloody remember why this table is not well sorted  ... TODO: Review this!!!
		out		[G9K_VRAM],a
		ld		a,[ix+0]
		out		[G9K_VRAM],a
		ld		a,[ix+3]
		out		[G9K_VRAM],a
		ld		a,[ix+2]
		out		[G9K_VRAM],a


		;stack here top-> ix  vrampointer, stile base, ix struct


		;;;ojo aqui! .. ahora deberiamos sumar 128 bytes para que pinte la fila de abajo de tiles del supertile
		;;;HAY PELIGRO DE QUE PINTE MAL EN EL BORDE DE LA VRAM #7E000- #7FFFF ... ES DECIR ... la direccion mas cercana al borde (#7FFFF) de la parte superior

		pop		hl					;get previous VRAM pointer
		ld		de,#80
		add		hl,de				;new pointer below the original vram address to draw lower row
		jr		nc,.not_overflow
		ld		h,#e0				;;;;fix if overflow for the lowerline (hl came as #FFA4, adding #80 is overflow ... (#0024) now will be #e024
.not_overflow:
		ld		e,#7
		CALL	G9kSetVramWrite		
		
		pop		ix					;restore tiles from stile source		(1*)
		ld		de,4
		add		ix,de				;skip 4 bytes
		ld		a,[ix+1]			;I don't bloody remember why this table is not well sorted  ... TODO: Review this!!!
		out		[G9K_VRAM],a
		ld		a,[ix+0]
		out		[G9K_VRAM],a
		ld		a,[ix+3]
		out		[G9K_VRAM],a
		ld		a,[ix+2]
		out		[G9K_VRAM],a
		
		pop		ix					;restore struct
			
		ld 		l,[ix+BACKGROUND_ANIMATION_STR.code_action]
		ld		h,[ix+BACKGROUND_ANIMATION_STR.code_action+1]
		jp		[hl]		;jp update_BACKGROUND_ANIM0 or jp update_BACKGROUND_ANIM1
	

		
		
;ix - BACKGROUND_ANIMATION_STR
update_BACKGROUND_ANIM0
		;next
		ld		a,[ix+BACKGROUND_ANIMATION_STR.stile_current]
		inc		a
		ld		b,[ix+BACKGROUND_ANIMATION_STR.stile_last_scene]
		inc		b
		cp		b	;if new a<b+1 everything ok
		jr		c,.set_new_scene
		;reset scene
		ld		a,[ix+BACKGROUND_ANIMATION_STR.stile_first_scene]
.set_new_scene:
		ld		[ix+BACKGROUND_ANIMATION_STR.stile_current],a
		ret



;ix - BACKGROUND_ANIMATION_STR
update_BACKGROUND_ANIM1:
		;next
		ld		a,[ix+BACKGROUND_ANIMATION_STR.stile_current]
		;if a is stile_first_scene ?
		ld		b,[ix+BACKGROUND_ANIMATION_STR.stile_first_scene]
		cp		b
		jr		nz,.carry_on
		dec		[ix+BACKGROUND_ANIMATION_STR.current_delay_counter+1]
		ret		nz
		push	af
		ld		a,[ix+BACKGROUND_ANIMATION_STR.current_delay_counter_extra_max]
		ld		[ix+BACKGROUND_ANIMATION_STR.current_delay_counter+1],a
		pop		af
		;current scene
.carry_on:		
		inc		a	;next scene
		ld		b,[ix+BACKGROUND_ANIMATION_STR.stile_last_scene]
		inc		b
		cp		b	;if new a<b+1 everything ok
		jr		c,.set_new_scene
		;reset scene
		ld		a,[ix+BACKGROUND_ANIMATION_STR.stile_first_scene]
.set_new_scene:
		ld		[ix+BACKGROUND_ANIMATION_STR.stile_current],a
		ret






	/*
loop_bitvision_logo:		
	CALL    G9kDisplayEnable

	ld		hl,#08
.loop:	
	push	hl
	
	ld		hl,falling_counter					;any var ... it will be a counter
	ld		a,BITVISION_LOGO_LOOP_DELAY
	ld		[hl],a	
.temp_loop_delay0:
	G9kWaitVsync
	dec		[hl]
	jr		nz,.temp_loop_delay0
	ld		hl,#0000
	ld		[vram_first_pattern_name],hl
	call	setup_nametable_Aplane


	ld		a,BITVISION_LOGO_LOOP_DELAY
	ld		[hl],a	
.temp_loop_delay1:
	G9kWaitVsync
	dec		[hl]
	jr		nz,.temp_loop_delay1
	ld		hl,#360
	ld		[vram_first_pattern_name],hl
	call	setup_nametable_Aplane

	ld		a,BITVISION_LOGO_LOOP_DELAY
	ld		[hl],a	
.temp_loop_delay2:
	G9kWaitVsync
	dec		[hl]
	jr		nz,.temp_loop_delay2
	ld		hl,#360 * 2
	ld		[vram_first_pattern_name],hl
	call	setup_nametable_Aplane


	ld		a,BITVISION_LOGO_LOOP_DELAY
	ld		[hl],a	
.temp_loop_delay3:
	G9kWaitVsync
	dec		[hl]
	jr		nz,.temp_loop_delay3
	ld		hl,#360 * 3
	ld		[vram_first_pattern_name],hl
	call	setup_nametable_Aplane
	
	pop		hl
	dec		hl
	ld		a,h
	or		l
	
	jr.		nz,.loop

	jp    G9kDisplayDisable

*/





press_fire_to_start:
		db		"PRESS FIRE TO START",0
press_fire_to_start_blank:
		db		"                   ",0	
hi_score_text:
		db		"HI-SCORE",0
score_text:
		db		"SCORE",0
height_text:
		db		"HEIGHT",0
bitvision_text:
		db		"BITVISION SOFTWARE",0
bitvision_year:
		db		"2016",0
score_text_delete:
		db		"                      ",0
final_message:
		db		"CONGRATULATIONS!!!",0
game_over_text:
		db		"GAME  OVER",0
flash_battery_sign:
		db		127,0					;last character
flash_battery_delete:
		db		" ",0		

;code includes
	include		"lists.asm"
	include		"search_cart.asm"







initial_map:
 INCBIN "bin/test_tilemap_initial.bin"


map_tiles_lookup:
	incbin	"maplookuptable.dat"



mwk_header:
	incbin		"music_opl4/ggg_mwk_header.dat"


random_file:
	incbin	"bin/randomnumbers.bin"
title_background_B_file:
	incbin		"bin/title_background.G9B"
pal2_file:
	incbin		"bin/pal2.bin"
pal3_file:
	incbin		"bin/pal3.bin"
pal_title_logo_file:
	incbin		"bin/title_logo_pal.bin"
logoV9990:
	incbin		"bin/logov9990.G9B"
	ds	#c000-$



;;;;page 4,5
;page 2
	org	#8000

sprites_file:
	incbin		"bin/sprites.G9B"

movement_background_spaceship_0:
	incbin		"bin/movement_double_loop.bin"
movement_background_spaceship_1:
	incbin		"bin/movement_z.bin"
movement_background_spaceship_2:
	incbin		"bin/movement_two_montains.bin"

bitvision_logo0:
	incbin	"bin/bitvision_logos/BITVISION1.G9B"

	ds	#c000-$


;;;;page 6
;page 3
	org  #8000
	
MUSICA
	INCBIN "music_opl4/tunes/main"
MUSICA_opening
	INCBIN "music_opl4/tunes/title"
;bitvision_logo0:
;	incbin	"bin/bitvision_logos/BITVISION1.G9B"
;bitvision_logo1:
;	incbin	"bin/bitvision_logos/BITVISION2.G9B"
;bitvision_logo2:
;	incbin	"bin/bitvision_logos/BITVISION3.G9B"
	ds	#c000-$
	


;page4
	org	opl4_replayer_mem_start ;#c000
opl4_replayer_inmegarompage_start:
	include "music_opl4/MBMACROS.asm"		
	include "music_opl4/defines.asm"





;opl4_isr_start:
;opl4_isr_end:
	include	"music_opl4/opl4code.asm"

opl4_replayer_inmegarompage_end:
	ds	#10000+(opl4_replayer_mem_start-#c000) - $


;page 5 & more 
	org	   #200000	  
	incbin	"music_opl4/moonsound_wav_mem_0x0_0x595a0.dat"
	ds     #200000 + (16384*23) - $	
		   
		   



;page 23+5=28;16+5=21

		org		#8000

background_tilemap:
 INCBIN "bin/test_tilemap.bin"

background_tiles_G9B:
 INCBIN "bin/plane_B_tiles.G9B"
		ds	#C000-$








	include "memory.asm"
