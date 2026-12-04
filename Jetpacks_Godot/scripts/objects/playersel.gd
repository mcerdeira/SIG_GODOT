extends GMInst
## Objeto GML: playersel

var p = null
var prev_player = null
var start = null
var startcount = null


func _init() -> void:
	obj = "playersel"
	sprite_index = ""
	depth = 0.0
	visible = true
	has_gui = true


func create():
	var l_p = null
	S.ScreenInit(self)
	start = false
	startcount = 0.0
	prev_player = (-1.0)
	G.p1style = null
	G.p2style = null
	G.p1realstyle = null
	G.p2realstyle = null
	l_p = G.instance_create((((G.disp_W / float(2.0))) - (64.0 * 5.0)), (G.disp_H / float(2.0)), "playercursor")
	l_p.ctrl = S.shortName(self, G.p1control)
	l_p.p = "p1"
	l_p.playernum = 1.0
	l_p = G.instance_create((((G.disp_W / float(2.0))) + (64.0 * 5.0)), (G.disp_H / float(2.0)), "playercursor")
	l_p.ctrl = S.shortName(self, G.p2control)
	l_p.p = "p2"
	l_p.cur = (-1.0)
	if (G.ARGENTRON):
		l_p.playernum = 2.0
	elif ((l_p.ctrl == "joy")):
		if (G.joy1exists):
			l_p.playernum = 2.0
		else:
			l_p.playernum = 1.0
	l_p.sprite_index = "sel_playerwait_spr"
	for _w67 in G.with_iter(("playercursor")):
		if _w67.destroyed or not _w67.gm_active:
			continue
		_w67.user_event(int(0.0))


func step():
	if (S.quitForce(self)):
		G.game_end()
	if (start):
		startcount += (1.0 / float(G.room_speed))
		if ((float(startcount) >= 0.8)):
			if (G.eq(G.p1style, "sel_random_spr")):
				G.player1RND = true
			if (G.eq(G.p2style, "sel_random_spr")):
				G.player2RND = true
			prev_player = (-1.0)
			G.room_goto("LevelSelect")
	else:
		G.bg_hspeed[int(0.0)] = (-10.0)
		startcount = 0.0


func _ev_user0():
	var l_i = null
	var l_sel1 = null
	var l_sel2 = null
	var l_only1 = null
	l_sel1 = false
	l_sel2 = false
	l_only1 = false
	start = false
	l_i = 0.0
	while (float(l_i) < float(G.instance_number("playercursor"))):
		p = G.instance_find("playercursor", l_i)
		if (G.eq(l_i, 0.0)):
			l_sel1 = p.selected
		else:
			l_sel2 = p.selected
			if (G.eq(p.cur, (-1.0))):
				l_only1 = true
		l_i += 1.0
	if ((l_sel1 and l_sel2)):
		G.players = 2.0
		start = true
	elif ((l_sel1 and l_only1)):
		G.players = 1.0
		start = true


func draw_gui():
	var l_disp_W = null
	var l_disp_H = null
	l_disp_W = G.disp_W
	l_disp_H = G.disp_H
	G.draw_set_halign(1)
	G.draw_set_valign(2)
	G.draw_set_font("time_timer")
	G.draw_text((l_disp_W / float(2.0)), l_disp_H, "Move LEFT/RIGHT to select")


func user_event(n: int):
	match n:
		0:
			_ev_user0()
