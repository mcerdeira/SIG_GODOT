extends GMInst
## Objeto GML: powerup_selector

var aldown = null
var ctrlswitch = null
var die_delay = null
var item1 = null
var item2 = null
var maxitem = null
var pos = null
var seconds = null
var x1 = null
var x2 = null
var y1 = null
var y2 = null


func _init() -> void:
	obj = "powerup_selector"
	sprite_index = ""
	depth = 0.0
	visible = true
	has_gui = true


func create():
	var l_disp_W = null
	var l_disp_H = null
	S.resetTimeDistort(self)
	pos = 0.0
	aldown = false
	ctrlswitch = false
	die_delay = 0.7
	seconds = 10.0
	maxitem = 16.0
	item1 = (-1.0)
	item2 = (-2.0)
	while (true):
		item1 = S.PU_choose(self)
		item2 = S.PU_choose(self)
		if ((not G.eq(item1, item2))):
			break
	l_disp_W = G.disp_W
	l_disp_H = G.disp_H
	y1 = (l_disp_H / float(2.0))
	y2 = y1
	x1 = (((l_disp_W / float(2.0))) - (64.0 * 5.0))
	x2 = (((l_disp_W / float(2.0))) + (64.0 * 5.0))


func step():
	if ((float(die_delay) <= 0.0)):
		if (S.someCtrl(self, "enter", aldown)):
			if (ctrlswitch):
				self.user_event(int(0.0))
		else:
			ctrlswitch = true
		if (S.someCtrl(self, "left", aldown)):
			pos -= 1.0
			Snd.play("blip_snd", false)
		if (S.someCtrl(self, "right", aldown)):
			pos += 1.0
			Snd.play("blip_snd", false)
		if ((float(pos) > 1.0)):
			pos = 0.0
		if ((float(pos) < 0.0)):
			pos = 1.0
		aldown = ((S.someCtrl(self, "left", false) or S.someCtrl(self, "right", false)))
		seconds -= (1.0 / float(G.room_speed))
		if ((float(seconds) <= 0.0)):
			self.user_event(int(0.0))
	else:
		die_delay -= (1.0 / float(G.room_speed))


func _ev_user0():
	S.applyPowerUP(self)
	G.pause = false
	G.fakepause = false
	G.POWERUP_PAUSE = false
	G.delayEnemy = G.delayEnemyTOTAL
	G.displayStage = 2.5
	G.minibossTime = false
	G.bossTime = false
	for _w68 in G.with_iter(("player")):
		if _w68.destroyed or not _w68.gm_active:
			continue
		_w68.user_event(int(11.0))
	Snd.play("powerup_voice_snd", false)
	self.instance_destroy()


func draw_gui():
	var l_disp_W = null
	var l_disp_H = null
	var l_itm = null
	var l_text = null
	var l_adj = null
	l_disp_W = G.disp_W
	l_disp_H = G.disp_H
	G.draw_set_alpha(0.95)
	G.draw_set_color(G.c_black)
	G.draw_rectangle(0.0, 0.0, l_disp_W, l_disp_H, 0.0)
	G.draw_set_alpha(1.0)
	G.draw_sprite_ext("powerup_spr", item1, x1, y1, 1.0, 1.0, 0.0, G.c_white, 1.0)
	G.draw_sprite_ext("powerup_spr", item2, x2, y2, 1.0, 1.0, 0.0, G.c_white, 1.0)
	if (G.eq(pos, 0.0)):
		G.draw_sprite_ext("powerupcursor_spr", 0.0, x1, y1, 1.0, 1.0, 0.0, G.c_white, 1.0)
	else:
		G.draw_sprite_ext("powerupcursor_spr", 0.0, x2, y2, 1.0, 1.0, 0.0, G.c_white, 1.0)
	l_itm = (-1.0)
	l_text = ""
	if (G.eq(pos, 0.0)):
		l_itm = item1
	else:
		l_itm = item2
	var _sw69 = (l_itm)
	if G.eq(_sw69, 0.0):
		l_text = "+1 life container"
	elif G.eq(_sw69, 1.0):
		l_text = "TIME GOD: Time distort duration increases"
	elif G.eq(_sw69, 2.0):
		l_text = "Re-fill life"
	elif G.eq(_sw69, 3.0):
		l_text = "DANGEROUS: Damage x 2"
	elif G.eq(_sw69, 4.0):
		l_text = "STAMINA: Time distort refill speed increases"
	elif G.eq(_sw69, 5.0):
		l_text = "GOTTA POWER: Hyper shield duration x 2"
	elif G.eq(_sw69, 11.0):
		l_text = "AUTOHEAL: Get a life after 40 seconds#of not being hit"
	elif G.eq(_sw69, 12.0):
		l_text = "DESPERATE: If NO lifes, shoots#do more damage"
	elif G.eq(_sw69, 13.0):
		l_text = "FOCUS: Speed increases when#using time distort'"
	elif G.eq(_sw69, 14.0):
		l_text = "LUCKY: 25% more chances of item drops"
	elif G.eq(_sw69, 15.0):
		l_text = "BERSERK: Increases fire rate"
	elif G.eq(_sw69, 16.0):
		l_text = "REVENGE: Being hit deals damage#to all enemies on screen"
	G.draw_set_halign(1)
	G.draw_set_valign(0)
	G.draw_set_font("time_timer")
	G.draw_set_color(G.c_white)
	G.draw_set_alpha(0.5)
	G.draw_text((l_disp_W / float(2.0)), (l_disp_H - ((G.string_height("Q") * 3.0))), l_text)
	G.draw_set_alpha(1.0)
	G.draw_set_halign(1)
	G.draw_set_valign(0)
	G.draw_set_font("powerup_fnt")
	G.draw_set_color(G.c_white)
	G.draw_text((l_disp_W / float(2.0)), 0.0, (G.gm_string(roundf(seconds)) + " s"))
	l_adj = G.string_height("M")
	G.draw_set_alpha(0.5)
	G.draw_set_font("time_timer")
	G.draw_text(((l_disp_W / float(2.0))), (l_adj + ((l_adj / float(2.0)))), "SELECT A POWER-UP!")
	G.draw_set_alpha(1.0)


func user_event(n: int):
	match n:
		0:
			_ev_user0()
