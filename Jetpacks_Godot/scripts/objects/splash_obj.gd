extends GMInst
## Objeto GML: splash_obj

var aldown = null
var comet_delay = null
var ctrlswitch = null
var initdelay = null
var pos = null


func _init() -> void:
	obj = "splash_obj"
	sprite_index = ""
	depth = 0.0
	visible = true
	has_gui = true


func create():
	S.ScreenInit(self)
	G.LEVELUPTIME = 0.0
	G.NEXT_LEVELUP = 1700.0
	G.LEVELUP = 1.0
	G.SCORE = 0.0
	G.maxLifes = 3.0
	G.fakepause = false
	comet_delay = 0.0
	pos = 0.0
	aldown = false
	ctrlswitch = false
	Snd.audio_stop_all()
	Snd.play("Title_Theme", true)
	initdelay = 2.3


func step():
	var l_c = null
	if (S.quitForce(self)):
		G.game_end()
	if (G.ARGENTRON):
		if (((float(initdelay) <= 0.0) or S.someCtrl(self, "enter", aldown))):
			S.doAction(self, pos, "main")
		else:
			initdelay -= (1.0 / float(G.room_speed))
	else:
		if ((float(comet_delay) <= 0.0)):
			if (G.eq(G.irandom(10.0), 0.0)):
				comet_delay = 0.5
			else:
				comet_delay = (G.irandom(10.0) + 3.0)
			l_c = G.instance_create(G.irandom(G.disp_W), (-5.0), "comet")
			l_c.direction = G.point_direction(l_c.x, l_c.y, G.irandom(G.disp_W), (G.disp_H + 10.0))
			l_c.image_angle = l_c.direction
			l_c.speed = (G.irandom(10.0) + 4.0)
		else:
			comet_delay -= (1.0 / float(G.room_speed))
		if (S.someCtrl(self, "enter", aldown)):
			if (ctrlswitch):
				Snd.play("enter_snd", false)
				S.doAction(self, pos, "main")
		else:
			ctrlswitch = true
		if (S.someCtrl(self, "up", aldown)):
			if ((G.eq(pos, 5.0) and (not G.BOSSCHALLENGEMODE))):
				pos -= 2.0
			else:
				pos -= 1.0
			Snd.play("blip_snd", false)
		if (S.someCtrl(self, "down", aldown)):
			if ((G.eq(pos, 3.0) and (not G.BOSSCHALLENGEMODE))):
				pos += 2.0
			else:
				pos += 1.0
			Snd.play("blip_snd", false)
		if ((float(pos) > 5.0)):
			pos = 0.0
		if ((float(pos) < 0.0)):
			pos = 5.0
		aldown = ((S.someCtrl(self, "up", false) or S.someCtrl(self, "down", false)))


func draw_gui():
	var l_disp_W = null
	var l_disp_H = null
	var l_d = null
	var l_l = null
	l_disp_W = G.disp_GUI_W
	l_disp_H = G.disp_GUI_H
	G.draw_set_halign(1)
	G.draw_set_valign(0)
	G.draw_set_font("title_font")
	G.draw_set_color(G.c_white)
	G.draw_text_transformed((l_disp_W / float(2.0)), 0.0, (("== " + G.GAMENAME) + " =="), G.font_size, G.font_size, 0.0)
	l_d = G.string_height("H")
	l_l = (G.string_width(("== " + G.GAMENAME)) * G.font_size)
	G.draw_set_halign(2)
	G.draw_set_valign(0)
	G.draw_set_font("title2_font")
	G.draw_set_color(G.c_fuchsia)
	G.draw_text_transformed(l_l, (l_d + ((5.0 * G.font_size))), "HD", G.font_size, G.font_size, 0.0)
	if ((not G.ARGENTRON)):
		G.draw_set_halign(1)
		G.draw_set_valign(2)
		G.draw_set_font("time_timer")
		if (G.eq(pos, 0.0)):
			G.draw_set_color(G.c_yellow)
		else:
			G.draw_set_color(G.c_white)
		G.draw_text((l_disp_W / float(2.0)), (l_disp_H - ((G.string_height("Q") * 5.0))), "Start Game")
		if (G.eq(pos, 1.0)):
			G.draw_set_color(G.c_yellow)
		else:
			G.draw_set_color(G.c_white)
		G.draw_text((l_disp_W / float(2.0)), (l_disp_H - ((G.string_height("Q") * 4.0))), "Options")
		if (G.eq(pos, 2.0)):
			G.draw_set_color(G.c_yellow)
		else:
			G.draw_set_color(G.c_white)
		G.draw_text((l_disp_W / float(2.0)), (l_disp_H - ((G.string_height("Q") * 3.0))), "Credits")
		if (G.eq(pos, 3.0)):
			G.draw_set_color(G.c_yellow)
		else:
			G.draw_set_color(G.c_white)
		G.draw_text((l_disp_W / float(2.0)), (l_disp_H - ((G.string_height("Q") * 2.0))), "Stats")
		if (G.eq(pos, 4.0)):
			G.draw_set_color(G.c_yellow)
		else:
			G.draw_set_color(G.c_white)
		if ((not G.BOSSCHALLENGEMODE)):
			G.draw_set_color(G.c_ltgray)
		G.draw_text((l_disp_W / float(2.0)), (l_disp_H - G.string_height("Q")), "Boss Rush!")
		if (G.eq(pos, 5.0)):
			G.draw_set_color(G.c_yellow)
		else:
			G.draw_set_color(G.c_white)
		G.draw_text((l_disp_W / float(2.0)), l_disp_H, "Quit")
