



	
		STRUCT EBULLET_STR
x						byte
y						byte
scene					byte
movement_counter		byte
er						byte
dx						byte
dy						byte
sx						byte
sy						byte
bullet_type				byte			;0 round, 1 laser
		ENDSTRUCT
	
	
	
		STRUCT ENEMY_STR			; position -1 (bit 7 it's for left of right for meteorites)
x						byte
y						byte
scene					byte
movement_counter		byte
enemy_type				byte
current_action			word
repeat_state_counter	byte		;repeat_state_counter+general_value form vram address for ground enemies
general_value			byte
first_scene				byte
last_scene				byte
generic_value			byte			;+ 1 sprite attrib
										;+ 2 counter some enemies (enemy 0 second stage)
		ENDSTRUCT						;+ 3  ...speed for some enemies
										;+ 4  bit 7 on->extra hard regular enemy, off -> on shot regular enemy. Rest of the bits are energy counter
										
										;final boss
										;+2  frames per fade in step
										;+3 fade in steps
										;final boss 1
										;+4 scene counter
										;+5 scene value (it's just one sprite, so , sprite scene)
										
										;partner
										;ENEMY_STR.generic_value + 4 = x				partner
										;ENEMY_STR.generic_value + 5 = y				partner
										;ENEMY_STR.generic_value + 6 = scene index		partner
										;third boss
										;ENEMY_STR.generic_value + 7 = scene delay counter   partner & boss 
										
										;enemies straight line
										; ENEMY_STR.generic_value + 4 = dx
										; ENEMY_STR.generic_value + 5 = dy
										; ENEMY_STR.generic_value + 6 = sx
										; ENEMY_STR.generic_value + 7 = sy
										; ENEMY_STR.generic_value + 8 = err											
										
										;collectable item
										;ENEMY_STR.generic_value + 4			counter TTL1
										;ENEMY_STR.generic_value + 5			counter TTL2
										
										;fighters last scene
										;ENEMY_STR.generic_value + 5			units going left or right
										;ENEMY_STR.repeat_state_counter 		counter before flying away
										
										
										; 5th stage final boss
										;ENEMY_STR.generic_value + 10 = multi_ebullet counter
										;ENEMY_STR.generic_value + 11 = multi_ebullet state
																				
																				
										;all enemies
										;ENEMY_STR.generic_value + 9	=	movement_counter reset value  (how often should we change animation scene)
										
	
		STRUCT EXPLOSION_STR
x						byte
y						byte
scene					byte
delay					byte
explosion_type			byte
		ENDSTRUCT




		STRUCT WAVE_STR
type						byte
items						byte
delay						byte
max_delay					byte
reserved					byte
		ENDSTRUCT



                STRUCT G9K_COPY_XY_XY
sourceX         WORD
sourceY         WORD    
destX           WORD
destY           WORD
width           WORD
height          WORD
                ENDS





;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


		STRUCT G9B_OBJECT
fileHandle	WORD        ; Dos2 file handle of the openend G9B file
bitDepth	BYTE        ; 2,4,8 or 16 bit
colorType	BYTE	    ; 0=64 color palette mode,64=256 color fixed ,128=YJK and 192=YUV mode
nrColors	BYTE        ; Number of colors in palette mode
width		WORD	    ; Width
height	        WORD        ; Height
compression	BYTE        ; 0 = no compression, other value = compression used
dataSize	ds 3         ; 24 bit data size	
		ENDS












