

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
		ENDSTRUCT
	
	
	
	
		STRUCT PLATFORM_STR
type					byte
id						byte
x						byte
y						byte
width					byte
height					byte

stepy					byte				;y excess ... pos or negative
hv						byte
vv						byte
vcount					byte				;path length counter
max_vcount				byte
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
