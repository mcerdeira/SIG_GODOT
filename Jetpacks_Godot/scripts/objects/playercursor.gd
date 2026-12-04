extends GMInst
## Objeto GML: playercursor

var ctrl = null
var ctrlswitch = null
var cur = null
var guilty = null
var movementlock = null
var v_name = null
var p = null
var playernum = null
var real_sprite_index = null
var release = null
var selected = null
var selectedtilt = null
var selectedtilt2 = null
var show = null
var tilt = null


func _init() -> void:
	obj = "playercursor"
	sprite_index = ""
	depth = 0.0
	visible = true


func create():
	guilty = false
	cur = 0.0
	tilt = 0.2
	selectedtilt = 0.0
	selectedtilt2 = 0.0
	selected = false
	show = false
	p = ""
	v_name = ""
	playernum = 1.0
	ctrlswitch = false
	ctrl = ""
	movementlock = false
	release = true
	real_sprite_index = "player_spr"
	sprite_index = "sel_player_spr"
	image_speed = 0.0
	image_xscale = 0.5
	image_yscale = 0.5


func step():
	var l_left = null
	var l_right = null
	if (S.quitForce(self)):
		G.game_end()
	l_left = S.getCtrl(self, playernum, "left", ctrl)
	l_right = S.getCtrl(self, playernum, "right", ctrl)
	if (S.getCtrl(self, playernum, "enter", ctrl)):
		if (ctrlswitch):
			ctrlswitch = false
			if (G.eq(cur, (-1.0))):
				l_right = true
			else:
				selectedtilt = 0.0
				selectedtilt2 = 0.0
				selected = (not (selected))
				for _w66 in G.with_iter(("playersel")):
					if _w66.destroyed or not _w66.gm_active:
						continue
					_w66.user_event(int(0.0))
				selectedtilt = 0.0
				if (selected):
					image_index = 1.0
					Snd.play("enter_snd", false)
					if ((p == "p1")):
						G.p1style = sprite_index
						G.p1realstyle = real_sprite_index
					else:
						G.p2style = sprite_index
						G.p2realstyle = real_sprite_index
					guilty = true
				else:
					image_index = 0.0
					Snd.play("retner_snd", false)
	else:
		ctrlswitch = true
	if (selected):
		if ((float(selectedtilt) < 0.6)):
			if (G.eq(selectedtilt, 0.0)):
				selectedtilt = 0.1
				guilty = true
			else:
				if ((p == "p1")):
					sprite_index = G.p1style
					real_sprite_index = G.p1realstyle
					guilty = false
				else:
					sprite_index = G.p2style
					real_sprite_index = G.p2realstyle
					guilty = false
				selectedtilt -= (1.0 / float(G.room_speed))
			selectedtilt += (1.0 / float(G.room_speed))
	if ((((not selected) and G.eq(release, true)) and l_left)):
		release = false
		Snd.play("blip_snd", false)
		S.playerPrev(self, cur)
	if ((((not selected) and G.eq(release, true)) and l_right)):
		release = false
		Snd.play("blip_snd", false)
		S.playerNext(self, cur)
	if (((not l_left) and (not l_right))):
		release = true


func _ev_user0():
	S.characterName(self)


func draw():
	var l_disp_W = null
	var l_disp_H = null
	var l_yy = null
	var l_xx = null
	var l_adju = null
	var l_adju2 = null
	if (guilty):
		G.d3d_set_fog(true, G.c_white)
	self.draw_self()
	if (guilty):
		G.d3d_set_fog(false, 0.0)
	l_disp_W = G.disp_W
	l_disp_H = G.disp_H
	G.draw_set_halign(1)
	G.draw_set_valign(0)
	G.draw_set_font("time_timer")
	G.draw_set_color(G.c_white)
	if ((p == "p1")):
		l_yy = ((l_disp_H / float(2.0)))
	elif ((p == "p2")):
		l_yy = ((l_disp_H / float(2.0)))
	l_xx = x
	l_adju = sprite_height
	l_adju2 = ((sprite_height * 0.6))
	if (G.eq(cur, (-1.0))):
		if ((p == "p1")):
			G.draw_text(l_xx, (l_yy - l_adju), "Player 1")
		elif ((p == "p2")):
			G.draw_text(l_xx, (l_yy - l_adju), "Player 2")
	else:
		if ((float(tilt) >= 0.3)):
			tilt = 0.0
			show = (not (show))
		else:
			tilt += (1.0 / float(G.room_speed))
		if ((show or selected)):
			if ((p == "p1")):
				G.draw_text(l_xx, (l_yy - l_adju), "Player 1")
			elif ((p == "p2")):
				G.draw_text(l_xx, (l_yy - l_adju), "Player 2")
	G.draw_text_transformed(l_xx, (l_yy + l_adju2), v_name, G.font_size, G.font_size, 0.0)


func user_event(n: int):
	match n:
		0:
			_ev_user0()
