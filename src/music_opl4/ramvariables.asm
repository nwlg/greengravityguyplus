;.area _DATA

waves:          #48*25 ;ds 48 * 25
tones_data:     #64

play_table_wav: #480 ;#wav_tbl_end - wav_tbl_start  ;ds wav_tbl_end - wav_tbl_start ; 480 bytes

play_busy:      #1      ; status:   0 = not playing
songdata_adres: #2      ; address of song data
play_pos:       #1      ; current position
play_step:      #1      ; current step
status:         #3      ; status bytes (0 = off)
step_buffer:    #25     ; decrunched step, played next int
play_speed:     #1      ; current play speed
play_tspval:    #1      ; current transpose
play_timercnt:  #1      ; tempo counter
current_pat:    #1
play_fading:    #1
play_fadecnt:   #1
play_fadespd:   #1
play_fadetcnt:  #1

;; song settings loaded from file
xleng:          #1      ; Song length
xloop:          #1      ; Loop position
xwvstpr:        #24     ; Stereo settings Wave
xtempo:         #1      ; Tempo
xhzequal:       #1      ; Base frequency
xdetune:        #24     ; Detune settings
xmodtab:        #3*16   ; Modulation tables
xbegwav:        #24     ; Start waves
xwavnrs:        #48     ; Wave numbers
xwavvols:       #48     ; Wave volumes

pat_address:    #2
pos_address:    #2
songdata_ptr:   #2

;; ISR
old_int:        #5
new_int:        #10;#opl4_isr_end - opl4_isr_start

;; extra-lfo settings
xls_tabel:      #18

;.area _CODE
