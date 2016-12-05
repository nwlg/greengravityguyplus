proc update_overlay {} {
	
	osd configure barbarian_p1_x -text [peek 0xE02B]
	osd configure barbarian_p2_x -text [peek 0xE030]
	osd configure barbarian_p3_x -text [peek 0xE031]


	after frame update_overlay

}


proc debug_barbarian_msx2 {} {

	if {[osd exists barbarian_scene]} {
		osd destroy barbarian_scene
	}

	osd create text barbarian_p1_x -x 16 -rgba 0xffffffff -size 10 -text "X1"
	osd create text barbarian_p3_x -x 16 -y 32 -rgba 0xffffffff -size 10 -text "X3"
	osd create text barbarian_p2_x -x 48 -y 32 -rgba 0xffffffff -size 10 -text "X2"


	after frame update_overlay

}
