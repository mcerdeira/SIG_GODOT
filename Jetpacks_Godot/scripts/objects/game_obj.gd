extends GMInst
## Objeto GML: game_obj

var RUNXPCALCULATED = null
var SXP = null
var XP = null
var XP_INDICATOR_COUNT = null
var XP_INDICATOR_VISIBLE = null
var XP_MINI_DELAY = null
var XP_POINTER = null
var aldown = null
var ctrlswitch = null
var currentDuration = null
var die_delay = null
var heal_count = null
var i = null
var killobj = null
var player_hit = null
var playingloop = null
var pos = null
var slow_xscale = null
var tiltbar = null
var tilttext = null
var timeout = null
var timeoutT = null
var timer = null
var timer_alpha = null
var timer_alpha2 = null
var timer_scale = null
var totalgametime = null
var white = null
var white_count = null


func _init() -> void:
	obj = "game_obj"
	sprite_index = ""
	depth = -99999.0
	visible = true
	has_gui = true


func create():
	var l_p = null
	var l_ps = null
	G.RND_MACHINE = G.aset(G.RND_MACHINE, G.ENEMYSPAWN, 1.0)
	S.ScreenInit(self)
	G.FUSION_TIME = false
	G.SOMESHIELD = false
	G.delayEnemy = 0.0
	tilttext = ""
	tiltbar = 0.0
	XP_MINI_DELAY = 2.2
	XP_INDICATOR_VISIBLE = true
	XP_INDICATOR_COUNT = 0.3
	SXP = G.aset(SXP, 0.0, 0.0)
	SXP = G.aset(SXP, 1.0, 0.0)
	SXP = G.aset(SXP, 2.0, 0.0)
	XP = G.aset(XP, 0.0, 0.0)
	XP = G.aset(XP, 1.0, 0.0)
	XP = G.aset(XP, 2.0, 0.0)
	XP_POINTER = 0.0
	RUNXPCALCULATED = false
	G.p1style = G.p1realstyle
	G.p2style = G.p2realstyle
	G.PU_TIME = false
	G.PU_DAMAGE = false
	G.PU_REF_SPEED = false
	G.PU_SHI_LAST = false
	G.PU_AUTOHEAL = false
	G.PU_DESPERATE = false
	G.PU_FOCUS = false
	G.PU_CLOVER = false
	G.PU_BERSERK = false
	G.PU_REVENGE = false
	G.DAMAGE_MULT = 1.0
	G.SLOW_SPEED = 1.0
	G.TIME_DISTORT_MAX = 5.0
	G.shielded_TIME = 15.0
	G.POWERUP_PAUSE = false
	player_hit = 0.0
	heal_count = 0.0
	slow_xscale = 0.0
	white = 0.0
	timer_scale = 1.0
	timer_alpha = 1.0
	timer_alpha2 = 1.0
	G.weapon_sign = ""
	G.weapon_sign_time = 0.0
	Snd.audio_stop_all()
	G.GAMEEND = false
	G.BOSS5FORCE = false
	G.BOSS5FORCE_X = 0.0
	G.BOSS5FORCE_Y = 0.0
	totalgametime = 0.0
	white_count = 0.0
	G.lastWeapon = (-1.0)
	G.timestoped = 0.0
	G.fakepause = false
	S.getJoyCount(self)
	G.kills = 0.0
	G.hits = 0.0
	G.level = 1.0
	G.level_show = (G.gm_string(G.level) + " - 1")
	G.levelDuration = S.getLevelDuration(self)
	G.minibossDead = false
	G.bossDead = false
	G.minibossTime = false
	G.bossTime = false
	G.showEnemyAnim = true
	G.shakecount = 0.0
	G.shaking = false
	G.BIGshakecount = 0.0
	G.BIGshaking = false
	G.MEGAshakecount = 0.0
	G.MEGAshaking = false
	G.gameover = false
	G.minishakecount = 0.0
	G.minishaking = false
	G.pause = false
	G.time = G.timeT
	G.timedistort = 1.0
	G.uniqueLaser = 0.0
	G.uniqueCount = 0.0
	G.uniqueWall = 0.0
	G.uniqueMeta = 0.0
	G.uniqueTurtle = 0.0
	if (((float(G.players) >= 2.0) and G.eq(G.maxLifes, 3.0))):
		G.maxLifes = 4.0
	G.life = G.maxLifes
	G.TOTAL_maxLifes = 10.0
	G.displayStage = 2.5
	i = 0.0
	while (float(i) < 11.0):
		G.map = G.aset(G.map, i, 0.0)
		i += 1.0
	G.map = G.aset(G.map, 0.0, 3.0)
	playingloop = false
	die_delay = 1.4
	currentDuration = 0.0
	timeoutT = 3.0
	timeout = timeoutT
	timer = 0.0
	killobj = ""
	G.bg_hspeed[int(1.0)] = (-10.0)
	G.bg_hspeed[int(2.0)] = (-3.0)
	i = 0.0
	while (float(i) < float(G.players)):
		l_p = G.instance_create(64.0, ((64.0 + G.sprite_get_height("player1_sign")) + ((i * 200.0))), "player")
		if (G.eq(i, 0.0)):
			if (G.player1RND):
				G.p1style = S.randomChar(self)
			l_p.sprite_index = G.p1style
			l_p.ctrl = S.shortName(self, G.p1control)
			l_p.v_name = "p1"
			l_p.c_color = G.c_white
			l_p.playernum = 1.0
			l_p.o_color = l_p.c_color
			l_ps = G.instance_create(0.0, 0.0, "player_sign")
			l_ps.parent = l_p
			l_ps.sprite_index = "player1_sign"
			l_ps.image_speed = 0.2
			l_ps.visible = false
		else:
			if (G.player2RND):
				G.p2style = S.randomChar(self)
			l_p.ctrl = S.shortName(self, G.p2control)
			l_p.v_name = "p2"
			l_p.c_color = G.c_white
			if (G.eq(G.p2style, G.p1style)):
				if (G.player2RND):
					while (true):
						G.p2style = S.randomChar(self)
						if ((not G.eq(G.p2style, G.p1style))):
							break
				else:
					l_p.c_color = G.c_orange
			l_p.o_color = l_p.c_color
			l_p.sprite_index = G.p2style
			l_ps = G.instance_create(0.0, 0.0, "player_sign")
			l_ps.parent = l_p
			l_ps.sprite_index = "player2_sign"
			l_ps.image_speed = 0.2
			l_ps.visible = false
			if (G.ARGENTRON):
				l_p.playernum = 2.0
			elif ((l_p.ctrl == "joy")):
				if (G.joy1exists):
					l_p.playernum = 2.0
				else:
					l_p.playernum = 1.0
		i += 1.0
	pos = 0.0
	aldown = false
	ctrlswitch = false


func step():
	var l_i = null
	var l_f = null
	var l_e = null
	var l_xx = null
	var l_yy = null
	var l_ex = null
	if (G.POWERUP_PAUSE):
		return 0.0
	if ((G.keyboard_check_pressed(KEY_ESCAPE) or G.keyboard_check_pressed(KEY_BACKSPACE))):
		if (((not G.pause) and (not G.gameover))):
			G.backgroundspeed = G.bg_hspeed[int(1.0)]
			G.backgroundspeed2 = G.bg_hspeed[int(2.0)]
			G.bg_hspeed[int(1.0)] = 0.0
			G.bg_hspeed[int(2.0)] = 0.0
			G.pause = true
			for _w34 in G.with_iter(("game_music_ctrl")):
				if _w34.destroyed or not _w34.gm_active:
					continue
				_w34.user_event(int(2.0))
	if (S.quitForce(self)):
		G.game_end()
	if (((not G.pause) and (not G.gameover))):
		if ((float(timer) > 0.0)):
			timer -= (1.0 / float(G.room_speed))
			if ((float(timer) <= 0.0)):
				S.resetTimeDistort(self)
				Snd.audio_sound_pitch(G.Main_Theme_ID, 1.0)
		S.ControlLevelUp(self)
		S.levelController(self)
		totalgametime += (G.delta_time / float(1000000.0))
		if (G.GODMODE):
			if ((float(G.life) < float(G.maxLifes))):
				G.life = G.maxLifes
		if (G.PU_AUTOHEAL):
			heal_count += (1.0 / float(G.room_speed))
			if ((float(heal_count) >= 40.0)):
				heal_count = 0.0
				if ((float(G.life) < float(G.maxLifes))):
					G.life += 1.0
					Snd.play("life_snd", false)
	else:
		if (G.gameover):
			if ((float(XP_MINI_DELAY) <= 0.0)):
				if ((not RUNXPCALCULATED)):
					RUNXPCALCULATED = true
					XP = G.aset(XP, 0.0, S.XPByLevel(self, G.level))
					XP = G.aset(XP, 1.0, S.XPByKills(self, G.kills))
					XP = G.aset(XP, 2.0, S.XPByHits(self, G.hits))
					SXP = G.aset(SXP, 0.0, G.aget(XP, 0.0))
					SXP = G.aset(SXP, 1.0, G.aget(XP, 1.0))
					SXP = G.aset(SXP, 2.0, G.aget(XP, 2.0))
				else:
					if ((float(XP_POINTER) <= 2.0)):
						if ((float(G.aget(XP, XP_POINTER)) >= 0.0)):
							if ((float(G.aget(XP, XP_POINTER)) > 0.0)):
								XP = G.aset(XP, XP_POINTER, (G.aget(XP, XP_POINTER) - (G.aget(SXP, XP_POINTER) / float(G.room_speed))))
								G.SCORE += (G.aget(SXP, XP_POINTER) / float(G.room_speed))
								S.ControlLevelUp(self)
							if ((float(G.aget(XP, XP_POINTER)) <= 0.0)):
								XP_POINTER += 1.0
					if ((float(XP_POINTER) > 2.0)):
						die_delay = (-1.0)
						S.Shake(self, false)
			if ((float(XP_MINI_DELAY) > 0.0)):
				XP_MINI_DELAY -= (1.0 / float(G.room_speed))
		if (((float(die_delay) <= 0.0) or G.pause)):
			if (S.someCtrl(self, "enter", aldown)):
				if (ctrlswitch):
					S.doAction(self, pos, "ingame")
					Snd.play("enter_snd", false)
					for _w35 in G.with_iter(("game_music_ctrl")):
						if _w35.destroyed or not _w35.gm_active:
							continue
						_w35.user_event(int(3.0))
			else:
				ctrlswitch = true
			if ((S.someCtrl(self, "down", aldown) or S.someCtrl(self, "left", aldown))):
				pos -= 1.0
				Snd.play("blip_snd", false)
			if ((S.someCtrl(self, "up", aldown) or S.someCtrl(self, "right", aldown))):
				pos += 1.0
				Snd.play("blip_snd", false)
			if ((float(pos) > 1.0)):
				pos = 0.0
			if ((float(pos) < 0.0)):
				pos = 1.0
			aldown = ((S.someCtrl(self, "down", false) or S.someCtrl(self, "up", false)) or ((S.someCtrl(self, "left", false) or S.someCtrl(self, "right", false))))
		elif (G.gameover):
			G.bg_hspeed[int(1.0)] = 0.0
			G.bg_hspeed[int(2.0)] = 0.0
	if ((killobj != "")):
		l_f = false
		l_i = 0.0
		while (float(l_i) < float(G.instance_number("enemy_obj"))):
			l_e = G.instance_find("enemy_obj", l_i)
			if (G.eq(l_e.style, killobj)):
				l_f = true
				l_xx = l_e.x
				l_yy = l_e.y
				l_ex = G.instance_create(l_xx, l_yy, "explosion")
				l_ex.image_xscale = 1.0
				l_ex.image_yscale = 1.0
				l_ex.DELAY = 0.0
				for _w36 in G.with_iter((l_e)):
					if _w36.destroyed or not _w36.gm_active:
						continue
					_w36.instance_destroy()
				break
			l_i += 1.0
		if ((not l_f)):
			killobj = ""
	if (G.MEGAshaking):
		if ((float(G.MEGAshakecount) > 0.0)):
			S.BIGShake(self, true)
		G.MEGAshakecount -= (1.0 / float(G.room_speed))
		if ((float(G.MEGAshakecount) <= 0.0)):
			S.MEGAShake(self, false)
			G.MEGAshaking = false
		G.BIGshaking = false
		G.BIGshakecount = 0.0
		G.shaking = false
		G.shakecount = 0.0
		G.minishaking = false
		G.minishakecount = 0.0
	if (G.BIGshaking):
		if ((float(G.BIGshakecount) > 0.0)):
			S.BIGShake(self, true)
		G.BIGshakecount -= (1.0 / float(G.room_speed))
		if ((float(G.BIGshakecount) <= 0.0)):
			S.BIGShake(self, false)
			G.BIGshaking = false
		G.shaking = false
		G.shakecount = 0.0
		G.minishaking = false
		G.minishakecount = 0.0
	if (G.shaking):
		if ((float(G.shakecount) > 0.0)):
			S.Shake(self, true)
		G.shakecount -= (1.0 / float(G.room_speed))
		if ((float(G.shakecount) <= 0.0)):
			S.Shake(self, false)
			G.shaking = false
	if (G.minishaking):
		if ((float(G.minishakecount) > 0.0)):
			S.miniShake(self, true)
		G.minishakecount -= (1.0 / float(G.room_speed))
		if ((float(G.minishakecount) <= 0.0)):
			S.miniShake(self, false)
			G.minishaking = false


func draw_gui():
	var l_disp_W = null
	var l_disp_H = null
	var l_init = null
	var l_ajus = null
	var l_texto = null
	var l_base = null
	var l_totalL = null
	var l_totalF = null
	var l_scale = null
	var l_divi = null
	var l_sp1 = null
	var l_sp2 = null
	var l_yoff = null
	var l_acum = null
	var l_xscale = null
	var l_sul = null
	var l_width = null
	var l_bcolor = null
	if (G.eq(G.instance_number("powerup_selector"), 0.0)):
		l_disp_W = G.disp_GUI_W
		l_disp_H = G.disp_GUI_H
		if ((float(white_count) > 0.0)):
			G.draw_set_color(G.c_white)
			G.draw_rectangle(0.0, 0.0, l_disp_W, l_disp_H, 0.0)
			white_count -= 1.0
		if ((not G.eq(player_hit, 0.0))):
			G.draw_set_color(G.c_red)
			G.draw_rectangle(0.0, 0.0, l_disp_W, l_disp_H, 0.0)
			player_hit -= 1.0
		if ((G.pause and (not G.fakepause))):
			G.draw_set_alpha(0.60)
			G.draw_set_color(G.c_black)
			G.draw_rectangle(0.0, 0.0, l_disp_W, l_disp_H, 0.0)
			G.draw_set_alpha(1.0)
			G.draw_set_font("time_timer")
			G.draw_set_color(G.c_white)
			G.draw_set_halign(1)
			G.draw_set_valign(1)
			G.draw_text(((l_disp_W / float(2.0))), (l_disp_H / float(2.0)), "PAUSED")
			G.draw_set_halign(1)
			G.draw_set_valign(2)
			G.draw_set_font("time_timer")
			if (G.eq(pos, 0.0)):
				G.draw_set_color(G.c_yellow)
			else:
				G.draw_set_color(G.c_white)
			G.draw_text((l_disp_W / float(2.0)), (l_disp_H - ((G.string_height("Q") * 3.0))), "Resume")
			if (G.eq(pos, 1.0)):
				G.draw_set_color(G.c_yellow)
			else:
				G.draw_set_color(G.c_white)
			G.draw_text((l_disp_W / float(2.0)), (l_disp_H - ((G.string_height("Q") * 2.0))), "Quit Game")
		elif (G.gameover):
			G.draw_set_font("title_font")
			G.draw_set_color(G.c_white)
			G.draw_set_halign(1)
			G.draw_set_valign(1)
			G.draw_text(((l_disp_W / float(2.0))), (G.string_height("G") / float(2.0)), "GAME OVER")
			l_init = (G.string_height("G") * 2.5)
			G.draw_set_halign(1)
			G.draw_set_valign(2)
			G.draw_set_font("time_timer")
			XP_INDICATOR_COUNT -= (1.0 / float(G.room_speed))
			if ((float(XP_INDICATOR_COUNT) <= 0.0)):
				XP_INDICATOR_VISIBLE = (not XP_INDICATOR_VISIBLE)
				XP_INDICATOR_COUNT = 0.3
			if (G.eq(XP_POINTER, 0.0)):
				if (XP_INDICATOR_VISIBLE):
					G.draw_text(((l_disp_W / float(2.0))), l_init, ("YOU REACHED STAGE: " + G.gm_string(G.level_show)))
			else:
				G.draw_text(((l_disp_W / float(2.0))), l_init, ("YOU REACHED STAGE: " + G.gm_string(G.level_show)))
			if (G.eq(XP_POINTER, 1.0)):
				if (XP_INDICATOR_VISIBLE):
					G.draw_text(((l_disp_W / float(2.0))), (l_init + G.string_height("G")), (("YOU KILLED: " + G.gm_string(G.kills)) + " ENEMIES"))
			else:
				G.draw_text(((l_disp_W / float(2.0))), (l_init + G.string_height("G")), (("YOU KILLED: " + G.gm_string(G.kills)) + " ENEMIES"))
			if (G.eq(XP_POINTER, 2.0)):
				if (XP_INDICATOR_VISIBLE):
					G.draw_text(((l_disp_W / float(2.0))), (l_init + ((G.string_height("G") * 2.0))), (("YOU'VE BEEN HIT: " + G.gm_string(G.hits)) + " TIMES"))
			else:
				G.draw_text(((l_disp_W / float(2.0))), (l_init + ((G.string_height("G") * 2.0))), (("YOU'VE BEEN HIT: " + G.gm_string(G.hits)) + " TIMES"))
			if ((float(die_delay) <= 0.0)):
				G.draw_set_halign(1)
				G.draw_set_valign(2)
				G.draw_set_font("time_timer")
				if (G.eq(pos, 0.0)):
					G.draw_set_color(G.c_yellow)
				else:
					G.draw_set_color(G.c_white)
				G.draw_text((((l_disp_W / float(2.0))) - ((G.string_width("Try againnnn") / float(2.0)))), (l_disp_H - (G.string_height("Q"))), "Try again")
				if (G.eq(pos, 1.0)):
					G.draw_set_color(G.c_yellow)
				else:
					G.draw_set_color(G.c_white)
				G.draw_text((((l_disp_W / float(2.0))) + ((G.string_width("Quit Gamee") / float(2.0)))), (l_disp_H - (G.string_height("Q"))), "Quit Game")
			l_ajus = 2.9
			G.draw_set_color(G.c_white)
			l_texto = ((("XP: " + G.gm_string(G.string_format(G.SCORE, 5.0, 0.0))) + " / ") + G.gm_string(G.NEXT_LEVELUP))
			G.draw_text((l_disp_W / float(2.0)), (l_disp_H - ((G.string_height("Q") * l_ajus))), l_texto)
			G.draw_set_halign(0)
			l_base = (((l_disp_W / float(2.0))) - ((G.string_width(l_texto) / float(2.0))))
			l_totalL = G.string_width(l_texto)
			l_totalF = (((G.SCORE * 100.0) / float(G.NEXT_LEVELUP)))
			G.draw_set_color(G.c_lime)
			G.draw_rectangle(l_base, (l_disp_H - ((G.string_height("Q") * l_ajus))), (l_base + l_totalL), ((l_disp_H - ((G.string_height("Q") * l_ajus))) + 20.0), true)
			G.draw_rectangle(l_base, (l_disp_H - ((G.string_height("Q") * l_ajus))), (l_base + (((l_totalL * l_totalF) / float(100.0)))), ((l_disp_H - ((G.string_height("Q") * l_ajus))) + 20.0), false)
			G.draw_set_color(G.c_white)
		G.draw_set_halign(0)
		G.draw_set_valign(2)
		G.draw_set_font("score_font")
		G.draw_set_color(G.c_white)
		l_scale = 0.7
		l_divi = (1.0 / float(l_scale))
		l_sp1 = (((G.sprite_get_width("life_spr") / float(2.0))) + 10.0)
		l_sp2 = (((G.sprite_get_width("time_item_spr") / float(l_divi))) / float(2.0))
		l_yoff = 5.0
		l_acum = 0.0
		if (G.eq(G.timedistort, 1.0)):
			l_xscale = 1.0
		else:
			if ((not G.pause)):
				slow_xscale += (((G.SLOW_SPEED / float(10.0))) / float(G.room_speed))
				if ((float(slow_xscale) >= 1.0)):
					slow_xscale = 1.0
					G.timedistort = 1.0
			l_xscale = slow_xscale
		l_sul = 0.0
		i = 0.0
		while (float(i) < float(G.maxLifes)):
			if ((float(G.life) >= float((i + 1.0)))):
				l_sul = 0.0
			else:
				l_sul = 1.0
			G.draw_sprite_ext("life_spr", l_sul, l_sp1, (l_disp_H - ((G.sprite_get_height("life_spr") / float(2.0)))), 1.0, 1.0, 0.0, G.c_white, 1.0)
			l_sp1 += (G.sprite_get_width("life_spr") + 5.0)
			i += 1.0
		l_sp1 = (((((G.sprite_get_width("life_spr") + 5.0)) * max(float(G.maxLifes), float(5.0)))) + 10.0)
		G.draw_sprite_ext("slowbar_spr", 0.0, l_sp1, (l_disp_H - ((G.sprite_get_height("slowbar_spr") / float(2.0)))), l_xscale, 1.0, 0.0, G.c_white, 1.0)
		G.draw_sprite_ext("slowbar_empty_spr", 0.0, l_sp1, (l_disp_H - ((G.sprite_get_height("slowbar_spr") / float(2.0)))), 1.0, 1.0, 0.0, G.c_white, 1.0)
		G.draw_set_font("score_font")
		G.draw_set_color(G.c_white)
		G.draw_set_halign(0)
		G.draw_set_valign(1)
		G.draw_text((l_sp1 + 5.0), (l_disp_H - ((G.sprite_get_height("slowbar_spr") / float(2.0)))), "TIME DISTORT")
		l_sp1 += ((G.sprite_get_width("slowbar_spr") + ((G.sprite_get_width("pu_time_spr") / float(2.0)))) + 5.0)
		if ((float(G.LEVELUPTIME) > 0.0)):
			G.draw_sprite_ext("xp_spr", G.LEVELUP, l_sp1, (l_disp_H - ((G.sprite_get_height("xp_spr") / float(2.0)))), 1.0, 1.0, G.random_range(2.0, (-2.0)), G.choose([G.c_red, G.c_white]), 1.0)
			G.LEVELUPTIME -= (1.0 / float(G.room_speed))
			if (((float(G.LEVELUPTIME) <= 1.0) and G.fakepause)):
				G.fakepause = false
				G.pause = false
				Snd.audio_resume_sound(G.Main_Theme_ID)
			if ((float(G.LEVELUPTIME) <= 0.0)):
				G.LEVELUPTIME = 0.0
		else:
			G.draw_sprite_ext("xp_spr", G.LEVELUP, l_sp1, (l_disp_H - ((G.sprite_get_height("xp_spr") / float(2.0)))), 1.0, 1.0, 0.0, G.c_white, 1.0)
		l_sp1 += (G.sprite_get_width("xp_spr") + 5.0)
		if (G.PU_TIME):
			G.draw_sprite_ext("pu_time_spr", 0.0, l_sp1, (l_disp_H - ((G.sprite_get_height("pu_time_spr") / float(2.0)))), 1.0, 1.0, 0.0, G.c_white, 1.0)
			l_sp1 += (G.sprite_get_width("pu_time_spr") + 5.0)
		if (G.PU_DAMAGE):
			G.draw_sprite_ext("pu_damage_spr", 0.0, l_sp1, (l_disp_H - ((G.sprite_get_height("pu_damage_spr") / float(2.0)))), 1.0, 1.0, 0.0, G.c_white, 1.0)
			l_sp1 += (G.sprite_get_width("pu_damage_spr") + 5.0)
		if (G.PU_REF_SPEED):
			G.draw_sprite_ext("pu_ref_speed_spr", 0.0, l_sp1, (l_disp_H - ((G.sprite_get_height("pu_ref_speed_spr") / float(2.0)))), 1.0, 1.0, 0.0, G.c_white, 1.0)
			l_sp1 += (G.sprite_get_width("pu_ref_speed_spr") + 5.0)
		if (G.PU_SHI_LAST):
			G.draw_sprite_ext("pu_shi_last_spr", 0.0, l_sp1, (l_disp_H - ((G.sprite_get_height("pu_shi_last_spr") / float(2.0)))), 1.0, 1.0, 0.0, G.c_white, 1.0)
			l_sp1 += (G.sprite_get_width("pu_shi_last_spr") + 5.0)
		if (G.PU_AUTOHEAL):
			G.draw_sprite_ext("pu_autoheal_spr", 0.0, l_sp1, (l_disp_H - ((G.sprite_get_height("pu_autoheal_spr") / float(2.0)))), 1.0, 1.0, 0.0, G.c_white, 1.0)
			l_sp1 += (G.sprite_get_width("pu_autoheal_spr") + 5.0)
		if (G.PU_DESPERATE):
			G.draw_sprite_ext("pu_desperate_spr", 0.0, l_sp1, (l_disp_H - ((G.sprite_get_height("pu_desperate_spr") / float(2.0)))), 1.0, 1.0, 0.0, G.c_white, 1.0)
			l_sp1 += (G.sprite_get_width("pu_desperate_spr") + 5.0)
		if (G.PU_FOCUS):
			G.draw_sprite_ext("pu_focus_spr", 0.0, l_sp1, (l_disp_H - ((G.sprite_get_height("pu_focus_spr") / float(2.0)))), 1.0, 1.0, 0.0, G.c_white, 1.0)
			l_sp1 += (G.sprite_get_width("pu_focus_spr") + 5.0)
		if (G.PU_CLOVER):
			G.draw_sprite_ext("pu_clover_spr", 0.0, l_sp1, (l_disp_H - ((G.sprite_get_height("pu_clover_spr") / float(2.0)))), 1.0, 1.0, 0.0, G.c_white, 1.0)
			l_sp1 += (G.sprite_get_width("pu_clover_spr") + 5.0)
		if (G.PU_BERSERK):
			G.draw_sprite_ext("pu_berserk_spr", 0.0, l_sp1, (l_disp_H - ((G.sprite_get_height("pu_berserk_spr") / float(2.0)))), 1.0, 1.0, 0.0, G.c_white, 1.0)
			l_sp1 += (G.sprite_get_width("pu_berserk_spr") + 5.0)
		if (G.PU_REVENGE):
			G.draw_sprite_ext("pu_revenge_spr", 0.0, l_sp1, (l_disp_H - ((G.sprite_get_height("pu_revenge_spr") / float(2.0)))), 1.0, 1.0, 0.0, G.c_white, 1.0)
			l_sp1 += (G.sprite_get_width("pu_revenge_spr") + 5.0)
		if ((((not G.pause) and (not G.gameover)) and (not G.fakepause))):
			if (((float(G.displayStage) > 0.0) and (float(timer) < 3.3))):
				if ((float((not timer)) > 0.0)):
					G.draw_set_font("title_font")
					G.draw_set_color(G.c_white)
					G.draw_set_halign(1)
					G.draw_set_valign(1)
					G.draw_set_alpha(0.2)
					G.draw_text(((l_disp_W / float(2.0))), (l_disp_H / float(2.0)), ("STAGE: " + G.gm_string(G.level_show)))
					G.draw_set_alpha(1.0)
				G.displayStage -= (1.0 / float(G.room_speed))
		G.draw_set_halign(1)
		G.draw_set_valign(0)
		G.draw_set_font("score_font")
		if ((((not G.bossTime) and (not G.minibossTime)) and (not G.gameover))):
			l_texto = ((("XP : " + G.gm_string(G.string_format(G.SCORE, 5.0, 0.0))) + " / ") + G.gm_string(G.NEXT_LEVELUP))
			l_width = G.string_width("XXXXXXXXXXXXXXXXXXXXXXXX")
			G.draw_set_alpha(0.3)
			if ((float(tiltbar) > 0.0)):
				G.draw_set_alpha(G.choose([1.0, 0.3]))
			G.draw_text((l_disp_W / float(2.0)), 0.0, l_texto)
			G.draw_set_halign(0)
			l_base = (((l_disp_W / float(2.0))) - ((l_width / float(2.0))))
			l_totalL = l_width
			l_totalF = (((G.SCORE * 100.0) / float(G.NEXT_LEVELUP)))
			l_bcolor = G.c_lime
			if ((float(tiltbar) > 0.0)):
				l_bcolor = G.choose([G.c_lime, G.c_white, G.c_red])
			G.draw_set_color(l_bcolor)
			G.draw_rectangle(l_base, G.string_height("W"), (l_base + l_totalL), (G.string_height("W") + 20.0), true)
			G.draw_rectangle(l_base, G.string_height("W"), (l_base + (((l_totalL * l_totalF) / float(100.0)))), (G.string_height("W") + 20.0), false)
			if ((float(tiltbar) > 0.0)):
				G.draw_set_halign(0)
				G.draw_set_valign(1)
				G.draw_text(((l_base + l_totalL) + 10.0), (G.string_height("W") + 10.0), tilttext)
			G.draw_set_color(G.c_white)
			G.draw_set_alpha(1.0)
		tiltbar -= (1.0 / float(G.room_speed))
		if ((float(timer) > 0.0)):
			G.draw_set_halign(1)
			G.draw_set_valign(0)
			G.draw_set_font("time_timer")
			if ((float(timer) > 2.0)):
				G.draw_set_color(G.c_white)
			elif (G.eq(G.irandom(1.0), 0.0)):
				G.draw_set_color(G.c_red)
			else:
				G.draw_set_color(G.c_white)
			G.draw_set_alpha(timer_alpha)
			G.draw_text((l_disp_W / float(2.0)), (G.string_height("S") + 3.0), (G.gm_string(timer) + " s"))
			G.draw_set_alpha(1.0)
			timer_alpha -= (1.0 / float(G.room_speed))
			timer_alpha2 -= (5.0 / float(G.room_speed))
			if ((float(timer_alpha2) <= 0.0)):
				timer_alpha2 = 1.0
			if ((float(timer_alpha) <= 0.0)):
				timer_alpha = 1.0
			if ((float(timer) >= 3.3)):
				G.draw_set_font("title_font")
				G.draw_set_color(G.c_white)
				G.draw_set_halign(1)
				G.draw_set_valign(1)
				G.draw_set_alpha(timer_alpha2)
				G.draw_text_transformed((l_disp_W / float(2.0)), (l_disp_H / float(4.0)), "TIME DISTORT", 1.0, 1.0, G.random_range(2.0, (-2.0)))
				G.draw_set_alpha(1.0)
		elif (((not G.eq(timer_alpha, 1.0)) or (not G.eq(timer_alpha2, 1.0)))):
			timer_alpha = 1.0
			timer_alpha2 = 1.0
		if ((float(G.weapon_sign_time) > 0.0)):
			if ((G.eq(G.displayStage, 0.0) and (float(timer) < 3.3))):
				G.draw_set_font("title_font")
				G.draw_set_halign(1)
				G.draw_set_valign(1)
				if ((not G.eq(G.weapon_sign, (("LEVEL UP " + G.gm_string(G.LEVELUP)) + "!!")))):
					G.draw_set_color(G.c_white)
					G.draw_set_alpha(G.random_range(0.2, 1.0))
				else:
					G.draw_set_color(G.choose([G.c_white, G.c_red]))
					G.draw_set_alpha(1.0)
				G.draw_text_transformed((l_disp_W / float(2.0)), (l_disp_H / float(4.0)), (("'" + G.weapon_sign) + "'"), 1.0, 1.0, G.random_range(2.0, (-2.0)))
				G.draw_set_alpha(1.0)
				G.draw_set_color(G.c_white)
			G.weapon_sign_time -= (1.0 / float(G.room_speed))
			if ((float(G.weapon_sign_time) <= 0.0)):
				G.weapon_sign_time = 0.0
				G.weapon_sign = ""


func draw():
	var l_sca = null
	var l_xacu = null
	var l_subimg = null
	if (G.gameover):
		G.draw_set_alpha(0.60)
		G.draw_set_color(G.c_black)
		G.draw_rectangle(0.0, 0.0, G.disp_W, G.disp_H, 0.0)
		G.draw_set_alpha(1.0)
		l_sca = 1.0
		l_xacu = ((((G.disp_W / float(2.0))) - ((G.sprite_get_width("mini_map_spr") * 5.0))) - ((G.sprite_get_width("mini_map_spr") / float(2.0))))
		l_subimg = 0.0
		i = 0.0
		while (float(i) < 10.0):
			l_subimg = G.aget(G.map, i)
			G.draw_sprite_ext("mini_map_spr", l_subimg, (0.0 + l_xacu), (G.disp_H / float(5.0)), l_sca, l_sca, 0.0, G.c_white, 1.0)
			l_xacu += G.sprite_get_width("mini_map_spr")
			i += 1.0
		l_subimg = G.aget(G.map, 10.0)
		G.draw_sprite_ext("mini_map_end_spr", 0.0, (0.0 + l_xacu), (G.disp_H / float(5.0)), l_sca, l_sca, 0.0, G.c_white, 1.0)
	if (G.GAMEEND):
		G.draw_set_alpha(white)
		G.draw_set_color(G.c_white)
		G.draw_rectangle((-100.0), (-100.0), (G.disp_W + 100.0), (G.disp_H + 100.0), 0.0)
		G.draw_set_alpha(1.0)
		white += (0.1 / float(G.room_speed))
		if ((float(white) >= 1.0)):
			G.room_goto("Finale")
