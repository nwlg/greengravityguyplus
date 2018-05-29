

/*	this is the base
;		STRUCT CHARACTER_STR
type					byte
id						byte
x						byte
y						byte
width					byte
height					byte
;		ENDSTRUCT
*/
	
	
		STRUCT PLAYER_STR
type					byte
id						byte
x						byte
y						byte
width					byte
height					byte

velocity				byte
hvelocity				byte
movement_counter		byte
hfacing					byte
previous_hfacing		byte
acceleration			byte
pack_countdown			byte		;pack_animation
pack_delay				byte		;pack animation delay
pack_scene				byte		;-1 or 1
jetpac_available		byte		;0 available !=0 cooling down
		ENDSTRUCT
	
	
	
	
		STRUCT PLATFORM_STR		;;; ITEMS ON PLATFORMS TOO
type					byte
id						byte	;;;TODO: remove this one
x						byte
y						byte
width					byte
height					byte

stepy					byte				;y excess ... pos or negative
hv						byte
vv						byte
vcount					byte				;path length counter
max_vcount				byte
there_is_item			byte				;0 false !=0 true
;;;;items
item_type					byte
item_x						byte
item_y						byte
item_width					byte
item_height					byte

		ENDSTRUCT





		STRUCT ENEMY_STR
type					byte
id						byte
x						byte
y						byte
width					byte
height					byte

velocity				byte			;positive and negative
scene					byte
scene_delay_change		byte

dying					byte			;0 false, 1 true
dying_speed_counter		byte			;
dying_counter			byte			;

variable_behaviour_type	byte			;0,3 - normal, 1- waving , 2 - stopping
variable_behaviour_list_pointer		word
variable_behaviour_before_stopping	byte
variable_behaviour_delay			byte
variable_behaviour_delay_moving		byte	;0 false, 1 true
		ENDSTRUCT





		STRUCT BACKGROUND_ANIMATION_STR
type					byte
id						byte
x						byte			;no in use
y						byte
;width					byte
;height					byte

vram_ptr				word			;very important
code_action				word			;pointer to deal with this animation
max_delay_counter		byte
current_delay_counter	word			;extra byte for 6 frames background animations
current_delay_counter_extra_max	byte	;
stile_first_scene		byte		
stile_last_scene		byte
stile_current			byte			;next stile to render

		ENDSTRUCT





/*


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





                STRUCT G9K_COPY_XY_XY
sourceX         WORD
sourceY         WORD    
destX           WORD
destY           WORD
width           WORD
height          WORD
                ENDS
*/
