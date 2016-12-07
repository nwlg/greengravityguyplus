;lists constants
LIST_NULL			equ		#ff
MAX_LIST_SIZE		equ		15		
LIST_BLOCK_SIZE		equ		32


	include	"structs.asm"
	
	
	org		#e000
		
	
slotvar					db	0

puntero_g9b				dw	0
block_size				dw	0
blocks					db	0
;bitbuster stuff
source_length:			dw	0		; length of source string


scroll_B_updated		db	0		;0 false, 1 true
b_cutre_scroll			ds	3
vram_first_pattern_name	dw	0



pl1 					PLAYER_STR
lastHitPlatform			dw		0

controller_status		db		0

random_index			db		0
current_list_index		db		0
current_list_address	dw		0
current_sprite_attrib_list_pointer		dw	0
number_sprites_used_current				db	0
number_sprites_used_prev				db	0
number_bytes_spat_with_ff_to_send		dw	0
number_platforms						db	0
render_sprite			db		0				;0 false, 1 true
its_player_dead			db		0			;0 false, 1 true
enemy_generation_mask	db		0
falling_counter			db		0

last_score_enemy_rendered	dw		0


shiftDown				db		0				;0 false, 1 true
samePlatform			db		0				;0 false, 1 true
score					dw		0
creationCounter			db		0
maxCreationCounter		db		0				;threshold ... game difficulty depends on this ... from 30*1 to 30*4
cycle_counter			db		0

up_key_down				db		0


SDV						db		0
DSDS					db		0				;DOODLE SCROLL DOWN SPEED (higher number to fall faster)
BSDS					db		0				;PLATFORM SCROLL DOWN SPEED (higher number to fall faster)

;acceleration			db		0
;velocity				db		0
;movement_counter		db		0

update_score_request			db		0		;0 false, 1 true
current_score					ds		4,0
text_buffer_to_set_on_VRAM		ds		65		;max 32 characters , first byte: number of bytes to send, next bytes: pairs with the right tile number




player_sprites_attribs				ds	4*4	
character_sprites_attribs			ds	(4*125) - (4*4)				;max 125*4-4*4!

list1								ds		MAX_LIST_SIZE,0

heap1								ds		MAX_LIST_SIZE*LIST_BLOCK_SIZE


mem_end:
