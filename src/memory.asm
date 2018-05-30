;lists constants
LIST_NULL			equ		#ff
MAX_LIST_SIZE		equ		20		
LIST_BLOCK_SIZE		equ		32


	;;include	"structs.asm"
	
	
	;org		#c000    ;#C2DE
	map	0xc000	
;;	include	"music/ttreplayRAM.asm"
;;	include	"music/ttsfxplay_RAM.asm"


	include	"music_opl4/ramvariables.asm"

	
current_skill_level_pointer		#2 	;dw	0
puntero_g9b						#2	;dw	0
block_size						#2	;dw	0
blocks							#1	;db	0
;bitbuster stuff
source_length:					#2	;dw	0		; length of source string
aux								#2	;dw	0


scroll_B_updated				#1	;db	0		;0 false, 1 true
b_cutre_scroll					#3	;ds	3
vram_first_pattern_name			#2	;dw	0


press_fire_delay_state			#2	;dw	
puntero_paleta_logo				#2	;dw	0
palette_cycling					#1	;db	0		;0 - false, 1 -> true!
paleta_planoB					#3*15	;ds	3*15	;skip first color , so just 15 colors
update_Bplane_palette_flag		#1	;db	0	;0 false, 1 true
palette_delay					#2	;dw	0
last_palette_height_updated		#1	;db	0


pl1 							#16	;PLAYER_STR
lastHitPlatform					#2	;dw	0

controller_status				#1	;db	0

random_index					#1	;db	0
current_list_index				#1	;db	0
current_list_address			#2	;dw	0
current_sprite_attrib_list_pointer		#2	;dw	0
number_sprites_used_current				#1	;db	0
number_sprites_used_prev				#1	;db	0
number_bytes_spat_with_ff_to_send		#2	;dw	0
number_platforms						#1	;db	0
render_sprite							#1	;db	0				;0 false, 1 true
its_player_dead							#1	;db	0			;0 false, 1 true					;;;TODO: rename this var to is_player_dead
enemy_generation_mask					#1	;db	0
falling_counter							#1	;db	0

last_score_enemy_rendered				#2	;dw	0



background_spaceship_on:				#1	;db	0
background_spaceship_command_pointer:	#2	;dw	0


inmune_flag								#1	;db	0			;0 false, 1 true
inmune_countdown						#2	;dw	0			;ticks to finish inmunity & used to switch shield_scene
shield_scene							#1	;db	0			;0 or 1

rocket_on								#1	;db	0			;0 false, 1 true
rocket_countdown						#2	;dw	0			;ticks to finish rocket item


sample_channel_out						#1	;dw	0			;0->opl4 channel 21, 1->opl4 channel 22

flash_battery							#1	;db	0			;0 false, 1 true   (owns or not that battery)
kill_all_enemies_at_this_frame:			#1	;db	0		;0 false, 1 true   
bomb_flash_countdown					#2	;dw	0		;+0 active true/false +1 counter

flash_battery_already_generated			#1	;db	0		;0 false, 1 true			;to avoid several identical items at same screen
rocket_already_generated				#1	;db	0		;0 false, 1 true
inmune_already_generated				#1	;db	0		;0 false, 1 true


flash_battery_to_allow_generation_coundown	#1	;db	0		;until 0 not chance to generate this item again
rocket_to_allow_generation_coundown			#1	;db	0				
inmune_to_allow_generation_coundown			#1	;db	0				



shiftDown								#1	;db	0				;0 false, 1 true
samePlatform							#1	;db	0				;0 false, 1 true
height									#2	;dw	0
creationCounter							#1	;db	0
maxCreationCounter						#1	;db	0				;threshold ... game difficulty depends on this ... from 30*1 to 30*4
cycle_counter							#1	;db	0

up_key_down								#1	;db	0


SDV										#1	;db	0
DSDS									#1	;db	0				;DOODLE SCROLL DOWN SPEED (higher number to fall faster)
BSDS									#1	;db	0				;PLATFORM SCROLL DOWN SPEED (higher number to fall faster)

;acceleration			db		0
;velocity				db		0
;movement_counter		db		0

update_score_request					#1	;db	0		;0 false, 1 true
current_score							#4	;ds		4,0
current_height							#4	;ds		4,0
text_buffer_to_set_on_VRAM				#65	;ds		65		;max 32 characters , first byte: number of bytes to send, next bytes: pairs with the right tile number
text_buffer_to_set_on_VRAM2				#65	;ds		65		;max 32 characters , first byte: number of bytes to send, next bytes: pairs with the right tile number


int_flag								#1	;db	0

shield_sprites_attribs					#4*4	;ds	4*4
player_sprites_attribs					#4*4	;ds	4*4	
last_height_sprite_attribs				#1*4	;ds	1*4
character_sprites_attribs				#(4*125) - (9*4)  ;ds	(4*125) - (8*4)			




cutre_scrollB		#2  ; equ 0000E00Ah
base_map_pointerB	#2  ; equ 0000E00Bh
current_map_pointerB	#2  ; equ 0000E00Dh
low_rowB		#1  ; equ 0000E00Fh
btsB			#8  ; equ 0000E010h
vram_scroll_pointerB	#2  ; equ 0000E018h
current_scroll_lineB	#1  ; equ 0000E01Ah
longBTS			#(2*2)*16	;upper supertile row
longBTS_low		#(2*2)*16	;lower supertile row
upper_iy_buffer	#2
lower_iy_buffer	#2
		
list1									#MAX_LIST_SIZE ;ds		MAX_LIST_SIZE,0			;platforms & enemies

heap1									#MAX_LIST_SIZE*LIST_BLOCK_SIZE ;ds		MAX_LIST_SIZE*LIST_BLOCK_SIZE









mem_end:				#0	

cheat					#1	;db	0
slotvar					#1	;db	0
music_frame_counter		#1	;db	0
last_height				#2	;dw	0
hi_score				#4
;opl4 replayer from here!
opl4_replayer_mem_start	#0
