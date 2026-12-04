extends GMInst
## Objeto GML: intro_obj

var count = null
var ctrlswitch = null
var enemy = null
var text = null
var ypos = null


func _init() -> void:
	obj = "intro_obj"
	sprite_index = ""
	depth = 0.0
	visible = true
	has_gui = true


func create():
	S.ScreenInit(self)
	if ((not G.ARGENTRON)):
		Snd.audio_stop_all()
		Snd.play("Intro_snd", true)
	enemy = false
	count = 0.0
	G.bg_alpha[int(1.0)] = 0.5
	G.fakepause = false
	ypos = G.disp_H
	ctrlswitch = false
	text = "A long time ago, in a galaxy far, far away...\n\n\nI mean, it's the Milky Way so, if you are \nfrom Earth, it's pretty close.\n\nAnyway...\n\nAfter a period of peace, an army of\naliens came from outer space to attack the Earth! \n\nOnly a highly trained team could handle \nthis situation: \n\nThe -- Super Intergalactic Gang -- (aka SIG)\n\nThey were the only hope to restore \npeace to the galaxy ..."
	if (G.ARGENTRON):
		G.room_goto("ControllerSC")


func step():
	var l_e = null
	if (S.someCtrl(self, "enter", false)):
		if (ctrlswitch):
			G.room_goto("ControllerSC")
	else:
		ctrlswitch = true
	count += 1.0
	ypos -= (50.0 / float(G.room_speed))
	if ((float(count) > 100.0)):
		if ((float(G.bg_hspeed[int(1.0)]) > 0.0)):
			if ((not enemy)):
				enemy = true
				l_e = G.instance_create((G.disp_W + G.sprite_get_height("seeker_spr")), 0.0, "intro_enemy")
				l_e.sprite_index = "seeker_spr"
				l_e.image_speed = 0.1
				l_e.image_xscale = 2.5
				l_e.image_yscale = 2.5
				l_e = G.instance_create(G.disp_W, G.sprite_get_height("seeker_spr"), "intro_enemy")
				l_e.sprite_index = "seeker_spr"
				l_e.image_speed = 0.1
				l_e.image_xscale = 1.0
				l_e.image_yscale = 1.0
				l_e = G.instance_create((G.disp_W + G.sprite_get_height("seeker_spr")), (G.sprite_get_height("seeker_spr") * 2.0), "intro_enemy")
				l_e.sprite_index = "seeker_spr"
				l_e.image_speed = 0.1
				l_e.image_xscale = 0.5
				l_e.image_yscale = 0.5
				l_e = G.instance_create((G.disp_W + ((G.sprite_get_height("seeker_spr") * 2.0))), (G.sprite_get_height("seeker_spr") * 3.0), "intro_enemy")
				l_e.sprite_index = "seeker_spr"
				l_e.image_speed = 0.1
				l_e.image_xscale = 1.0
				l_e.image_yscale = 1.0
				for _w37 in G.with_iter(("intro_enemy")):
					if _w37.destroyed or not _w37.gm_active:
						continue
					_w37.user_event(int(1.0))
			G.bg_hspeed[int(1.0)] -= (0.07 / float(G.room_speed))
			if ((float(G.bg_alpha[int(1.0)]) > 0.1)):
				G.bg_alpha[int(1.0)] -= (0.07 / float(G.room_speed))
				for _w38 in G.with_iter(("intro_enemy")):
					if _w38.destroyed or not _w38.gm_active:
						continue
					_w38.user_event(int(1.0))
			else:
				for _w39 in G.with_iter(("intro_enemy")):
					if _w39.destroyed or not _w39.gm_active:
						continue
					_w39.user_event(int(0.0))


func draw_gui():
	var l_disp_W = null
	var l_disp_H = null
	l_disp_W = G.disp_GUI_W
	l_disp_H = G.disp_GUI_H
	G.draw_set_halign(1)
	G.draw_set_valign(0)
	G.draw_set_font("time_timer")
	G.draw_set_color(G.c_white)
	G.draw_text_transformed((l_disp_W / float(2.0)), ypos, text, G.font_size, G.font_size, 0.0)
