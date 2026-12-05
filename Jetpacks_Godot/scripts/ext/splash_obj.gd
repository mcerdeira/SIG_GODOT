extends "res://scripts/objects/splash_obj.gd"
## Extensión del port (no está en el GML): el menú principal agrega "Multiplayer" (lobby online).
## Es el step / draw_gui de splash_obj generado, con un ítem más:
##   0 Start Game · 1 Multiplayer · 2 Options · 3 Credits · 4 Stats · 5 Boss Rush! · 6 Quit
## Los demás ítems llaman a doAction con el índice original (pos - 1).

const ITEMS := ["Start Game", "Multiplayer", "Options", "Credits", "Stats", "Boss Rush!", "Quit"]
const MP := 1
const BOSS := 5
const LAST := 6


func step():
	if G.ARGENTRON:
		super()
		return
	var l_c = null
	if (S.quitForce(self)):
		G.game_end()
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
	# con el lobby abierto el menú no responde; al cerrarlo hay que soltar "enter" antes de volver a elegir
	if Net.lobby_open or Net.in_game:
		ctrlswitch = false
		aldown = true
		return
	if (S.someCtrl(self, "enter", aldown)):
		if (ctrlswitch):
			Snd.play("enter_snd", false)
			if G.eq(pos, MP):
				Net.open_lobby()
			else:
				S.doAction(self, pos if pos < MP else pos - 1, "main")
	else:
		ctrlswitch = true
	if (S.someCtrl(self, "up", aldown)):
		if ((G.eq(pos, BOSS + 1) and (not G.BOSSCHALLENGEMODE))):
			pos -= 2.0
		else:
			pos -= 1.0
		Snd.play("blip_snd", false)
	if (S.someCtrl(self, "down", aldown)):
		if ((G.eq(pos, BOSS - 1) and (not G.BOSSCHALLENGEMODE))):
			pos += 2.0
		else:
			pos += 1.0
		Snd.play("blip_snd", false)
	if ((float(pos) > LAST)):
		pos = 0.0
	if ((float(pos) < 0.0)):
		pos = float(LAST)
	aldown = ((S.someCtrl(self, "up", false) or S.someCtrl(self, "down", false)))


func draw_gui():
	if G.ARGENTRON:
		super()
		return
	var l_disp_W = G.disp_GUI_W
	var l_disp_H = G.disp_GUI_H
	G.draw_set_halign(1)
	G.draw_set_valign(0)
	G.draw_set_font("title_font")
	G.draw_set_color(G.c_white)
	G.draw_text_transformed((l_disp_W / float(2.0)), 0.0, (("== " + G.GAMENAME) + " =="), G.font_size, G.font_size, 0.0)
	var l_d = G.string_height("H")
	var l_l = (G.string_width(("== " + G.GAMENAME)) * G.font_size)
	G.draw_set_halign(2)
	G.draw_set_valign(0)
	G.draw_set_font("title2_font")
	G.draw_set_color(G.c_fuchsia)
	G.draw_text_transformed(l_l, (l_d + ((5.0 * G.font_size))), "HD", G.font_size, G.font_size, 0.0)
	if Net.lobby_open:
		return
	G.draw_set_halign(1)
	G.draw_set_valign(2)
	G.draw_set_font("time_timer")
	for i in ITEMS.size():
		if G.eq(pos, i):
			G.draw_set_color(G.c_yellow)
		elif i == BOSS and not G.BOSSCHALLENGEMODE:
			G.draw_set_color(G.c_ltgray)
		else:
			G.draw_set_color(G.c_white)
		G.draw_text((l_disp_W / float(2.0)), (l_disp_H - ((G.string_height("Q") * (LAST - i)))), ITEMS[i])
