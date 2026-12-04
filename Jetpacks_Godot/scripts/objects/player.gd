extends GMInst
## Objeto GML: player

var _cthulu_shield = null
var c_color = null
var chargeinst1 = null
var chargeinst2 = null
var chargexp = null
var cht = null
var count = null
var ctrl = null
var v_draw = null
var framecounter = null
var fusion = null
var fusionTime = null
var fx = null
var ghost_delay = null
var ghost_ini_x = null
var ghost_ini_y = null
var guilty = null
var gun = null
var hitted = null
var hittedtime = null
var i = null
var jedirelease = null
var jedishoot = null
var jpi = null
var jpt = null
var movementlock = null
var movex = null
var v_name = null
var o_color = null
var permashoot = null
var player_o = null
var playernum = null
var powerup_snd_ID = null
var prev_gun = null
var random_player = null
var scale = null
var shielded = null
var ship_object = null
var shoot_snd_ID = null
var shootblock = null
var shootdelay = null
var shooted = null
var shootflag = null
var shootsoundcount = null
var shootspark = null
var shootspark_C = null
var spr_trail_num = null
var spr_trail_x = null
var spr_trail_y = null
var supership = null
var supershoottime = null
var supershoottimeD = null
var supershoottimeM = null
var supershoottimeT = null
var sword = null
var talking = null
var timedistort_flag = null
var timelock = null
var transforming = null


func _init() -> void:
	obj = "player"
	sprite_index = "player3_spr"
	depth = 0.0
	visible = true


func create():
	fx = false
	framecounter = 0.0
	guilty = false
	player_o = null
	fusionTime = 0.0
	scale = 1.0
	fusion = false
	_cthulu_shield = null
	S.initGhost(self)
	talking = null
	powerup_snd_ID = null
	shoot_snd_ID = null
	random_player = false
	ship_object = null
	prev_gun = ""
	transforming = false
	shootsoundcount = 0.0
	sword = null
	shootspark = false
	shootspark_C = 0.0
	cht = 0.0
	permashoot = 0.0
	timedistort_flag = false
	shootdelay = 0.0
	jpt = 0.0
	movementlock = false
	shootblock = false
	timelock = false
	shooted = false
	jedishoot = false
	jedirelease = false
	jpi = 0.0
	movex = 0.0
	shootflag = false
	supershoottimeT = 0.7
	supershoottime = supershoottimeT
	supershoottimeD = (((supershoottimeT * 85.0)) / float(100.0))
	supershoottimeM = 0.2
	gun = G.BASE_GUN
	playernum = 1.0
	v_name = "p1"
	ctrl = ""
	hitted = false
	hittedtime = 0.0
	count = 0.0
	v_draw = true
	shielded = 0.0
	supership = 0.0
	chargexp = false
	chargeinst1 = null
	chargeinst2 = null
	c_color = G.c_white
	o_color = G.c_white
	image_speed = 0.0


func step():
	var l_t = null
	var l_p = null
	var l_inst = null
	if (((not G.pause) and (not G.gameover))):
		if ((float(shootdelay) > 0.0)):
			shootdelay -= (1.0 / float(G.room_speed))
		if ((fusion and (v_name == "p1"))):
			fusionTime -= (1.0 / float(G.room_speed))
			if ((float(fusionTime) <= 0.0)):
				for _w46 in G.with_iter(("player")):
					if _w46.destroyed or not _w46.gm_active:
						continue
					_w46.user_event(int(2.0))
				l_t = Snd.play("maxpower_snd", false)
				Snd.audio_sound_pitch(l_t, 0.5)
				for _o47 in G.all("game_obj"):
					_o47.white_count = 2.3
		if (((float(shielded) > 0.0) and (not fusion))):
			G.SOMESHIELD = true
			if ((prev_gun == "")):
				if ((gun == "jedi")):
					i = 0.0
					while (float(i) < float(G.instance_number("jedi"))):
						l_p = G.instance_find("jedi", i)
						if (G.eq(v_name, l_p.parent)):
							sword = null
							for _w48 in G.with_iter((l_p)):
								if _w48.destroyed or not _w48.gm_active:
									continue
								_w48.instance_destroy()
						i += 1.0
				permashoot = 0.0
				jedishoot = false
				jedirelease = false
				shootdelay = 0.0
				prev_gun = gun
				gun = ""
			if (((not G.bossTime) and (not G.minibossTime))):
				shielded -= (1.0 / float(G.room_speed))
			else:
				shielded -= (2.0 / float(G.room_speed))
			if ((float(shielded) <= 0.0)):
				G.SOMESHIELD = false
				gun = ""
				self.user_event(int(12.0))
				shielded = 0.0
				gun = prev_gun
				prev_gun = ""
				Snd.play("maxpower_snd", false)
				for _o49 in G.all("game_obj"):
					_o49.white_count = 2.0
				if ((gun == "jedi")):
					shootspark = false
					shootspark_C = 0.0
					self.user_event(int(12.0))
				permashoot = 0.0
				jedishoot = false
				jedirelease = false
				shootdelay = 0.0
		jpt += ((1.0 / float(G.room_speed)))
		if ((float(jpt) > 0.1)):
			jpt = 0.0
			jpi += 1.0
		if ((float(jpi) > 3.0)):
			jpi = 0.0
		if ((float(shootsoundcount) > 0.0)):
			shootsoundcount -= (1.0 / float(G.room_speed))
		if ((float(hittedtime) > 0.0)):
			count -= 1.0
			if ((float(count) <= 0.0)):
				count = 2.0
				v_draw = (not (v_draw))
			hittedtime -= (1.0 / float(G.room_speed))
			if ((float(hittedtime) <= 0.0)):
				v_draw = true
				hitted = false
		movex = 0.0
		if (fusion):
			x = player_o.x
			y = player_o.y
		if (S.getCtrl(self, playernum, "up", ctrl)):
			if ((G.PU_FOCUS and (not G.eq(G.time, G.timeT)))):
				y -= (((G.time * 3.0)) / float(G.room_speed))
			else:
				y -= ((G.time) / float(G.room_speed))
		if (S.getCtrl(self, playernum, "down", ctrl)):
			if ((G.PU_FOCUS and (not G.eq(G.time, G.timeT)))):
				y += (((G.time * 3.0)) / float(G.room_speed))
			else:
				y += ((G.time) / float(G.room_speed))
		if (S.getCtrl(self, playernum, "left", ctrl)):
			if ((G.PU_FOCUS and (not G.eq(G.time, G.timeT)))):
				x -= (((G.time * 3.0)) / float(G.room_speed))
			else:
				x -= ((G.time) / float(G.room_speed))
			movex = (-1.0)
		if (S.getCtrl(self, playernum, "right", ctrl)):
			if ((G.PU_FOCUS and (not G.eq(G.time, G.timeT)))):
				x += (((G.time * 3.0)) / float(G.room_speed))
			else:
				x += ((G.time) / float(G.room_speed))
			movex = 1.0
		if (((float(G.timedistort) > 0.0) and (not timelock))):
			if (S.getCtrl(self, playernum, "time", ctrl)):
				if (G.eq(timedistort_flag, false)):
					timedistort_flag = true
					if (G.eq(G.time, G.timeT)):
						G.time = (G.time / float(3.0))
						G.bg_hspeed[int(1.0)] = (G.bg_hspeed[int(1.0)] / float(3.0))
						G.bg_hspeed[int(2.0)] = (G.bg_hspeed[int(2.0)] / float(3.0))
						Snd.audio_sound_pitch(G.Main_Theme_ID, 0.5)
						for _w50 in G.with_iter(("player")):
							if _w50.destroyed or not _w50.gm_active:
								continue
							_w50.user_event(int(9.0))
					Snd.play("time_distort_snd", false)
					for _o51 in G.all("game_obj"):
						_o51.slow_xscale = 0.0
					G.timestoped += 1.0
					for _o52 in G.all("game_obj"):
						_o52.timer = G.TIME_DISTORT_MAX
					G.timedistort -= 1.0
			else:
				timedistort_flag = false
		if ((not G.eq(G.time, G.timeT))):
			if (((not G.eq(ghost_ini_x, x)) or (not G.eq(ghost_ini_y, y)))):
				ghost_ini_x = (-1.0)
				ghost_ini_y = (-1.0)
				if ((float(ghost_delay) >= float(get("ghost_delay_total")))):
					ghost_delay = 0.0
					spr_trail_x = G.aset(spr_trail_x, spr_trail_num, x)
					spr_trail_y = G.aset(spr_trail_y, spr_trail_num, y)
					spr_trail_num += 1.0
					if (G.eq(spr_trail_num, get("spr_trail_total"))):
						spr_trail_num = 0.0
				else:
					ghost_delay += (1.0 / float(G.room_speed))
		if (G.eq(permashoot, 0.0)):
			if (S.getCtrl(self, playernum, "fire", ctrl)):
				if (G.eq(shootflag, false)):
					if ((gun != "jedi")):
						cht = 0.0
						supershoottime = supershoottimeT
					S.Shoot(self, self, gun)
					if ((gun != "jedi")):
						shootflag = true
			else:
				S.releaseFire(self)
		else:
			S.superShoot(self, self, gun)
			permashoot -= (1.0 / float(G.room_speed))
		if ((not fusion)):
			if ((((G.eq(shootflag, true) and (float(supershoottime) <= float(supershoottimeD))) and (not chargexp)) and (gun != "jedi"))):
				chargeinst1 = G.instance_create(x, y, "explosion_obj")
				chargeinst1.sprite_index = "explode2_spr"
				chargeinst1.image_speed = 1.0
				chargeinst2 = G.instance_create(x, y, "explosion_obj")
				chargeinst2.sprite_index = "explode2_spr"
				chargeinst2.image_angle = 270.0
				chargeinst2.image_speed = 0.8
				chargexp = true
		if (((chargeinst1 != null) and G.instance_exists(chargeinst1))):
			chargeinst1.x = x
			chargeinst1.y = y
		if (((chargeinst2 != null) and G.instance_exists(chargeinst1))):
			chargeinst2.x = x
			chargeinst2.y = y
		if ((G.eq(shootflag, true) and (gun != "jedi"))):
			supershoottime -= (1.0 / float(G.room_speed))
			if ((float(cht) > 1.0)):
				cht = 0.0
			else:
				cht += (10.0 / float(G.room_speed))
		if ((movementlock or (float(permashoot) > 0.0))):
			x -= (250.0 / float(G.room_speed))
			y += (5.0 * (G.choose([1.0, (-1.0)])))
		if (G.BOSS5FORCE):
			if (G.eq(speed, 0.0)):
				self.move_towards_point(G.BOSS5FORCE_X, G.BOSS5FORCE_Y, 9.0)
			elif (G.eq(G.time, G.timeT)):
				speed = G.choose([9.0, 9.0, 9.0, 9.0, 10.0, 10.0, 11.0, 8.0])
			else:
				speed = G.choose([2.0, 2.0, 2.0, 4.0])
		if (((not G.eq(G.BOSS5FORCE_X, 0.0)) and (not G.BOSS5FORCE))):
			speed = 0.0
		if ((not G.BOSS5FORCE)):
			if (((float(shielded) > 0.0) and (not fusion))):
				if ((v_name == "p1")):
					S.MakeFusionEasier(self)
					l_inst = self.instance_place(x, y, "player")
					if ((l_inst != null)):
						if (((float(l_inst.shielded) > 0.0) and (l_inst.v_name == "p2"))):
							fusion = true
							l_inst.fusion = true
							S.Fusion(self)
			elif ((not G.eq(speed, 0.0))):
				speed = 0.0
		S.controlBoundaries(self)
	elif ((G.BOSS5FORCE or (not G.eq(speed, 0.0)))):
		speed = 0.0


func _ev_user15():
	if ((v_name == "p1")):
		shootblock = false
		movementlock = false
		shooted = false


func _ev_user14():
	if ((v_name == "p2")):
		shootblock = false
		movementlock = false
		shooted = false


func _ev_user13():
	var l_b = null
	if ((not fusion)):
		if ((talking != null)):
			if ((not G.instance_exists(talking))):
				talking = null
			for _w53 in G.with_iter((talking)):
				if _w53.destroyed or not _w53.gm_active:
					continue
				_w53.instance_destroy()
			talking = null
		l_b = G.instance_create(x, y, "ballon")
		l_b.parent = v_name
		talking = l_b


func _ev_user12():
	S.releaseFire(self)


func _ev_user11():
	hittedtime = 3.5
	hitted = true


func _ev_user10():
	if ((ship_object != null)):
		for _w54 in G.with_iter((ship_object)):
			if _w54.destroyed or not _w54.gm_active:
				continue
			_w54.user_event(int(10.0))


func _ev_user9():
	S.initGhost(self)


func _ev_user2():
	self.user_event(int(12.0))
	G.FUSION_TIME = false
	G.SOMESHIELD = false
	gun = G.BASE_GUN
	for _w55 in G.with_iter((sword)):
		if _w55.destroyed or not _w55.gm_active:
			continue
		_w55.instance_destroy()
	sword = null
	jedishoot = false
	jedirelease = false
	shootdelay = 0.0
	permashoot = 0.0
	shootdelay = 0.0
	shootblock = false
	movementlock = false
	shooted = false
	player_o = null
	shielded = 0.0
	fusionTime = 0.0
	fusion = false
	visible = true
	scale = 1.0
	c_color = o_color
	hitted = true
	hittedtime = 1.5
	for _w56 in G.with_iter((chargeinst2)):
		if _w56.destroyed or not _w56.gm_active:
			continue
		_w56.instance_destroy()
	for _w57 in G.with_iter((chargeinst1)):
		if _w57.destroyed or not _w57.gm_active:
			continue
		_w57.instance_destroy()
	Snd.audio_stop_sound(powerup_snd_ID)
	Snd.audio_stop_sound("powerup_snd")
	S.releaseFire(self)


func _ev_user1():
	var l_b = null
	if ((not fusion)):
		if ((talking != null)):
			if ((not G.instance_exists(talking))):
				talking = null
			for _w58 in G.with_iter((talking)):
				if _w58.destroyed or not _w58.gm_active:
					continue
				_w58.instance_destroy()
			talking = null
		l_b = G.instance_create(x, y, "ballon")
		l_b.parent = v_name
		l_b.life = 1.5
		l_b.image_index = 5.0
		talking = l_b


func _ev_user0():
	if ((not G.GAMEEND)):
		if ((not hitted)):
			if ((_cthulu_shield != null)):
				for _w59 in G.with_iter((_cthulu_shield)):
					if _w59.destroyed or not _w59.gm_active:
						continue
					_w59.user_event(int(0.0))
				_cthulu_shield = null
				c_color = o_color
				hitted = true
				hittedtime = 1.5
				return 0.0
			G.totalhits += 1.0
			G.hits += 1.0
			self.user_event(int(1.0))
			for _o60 in G.all("game_obj"):
				_o60.player_hit = 3.0
			Snd.play("hurt_snd", false)
			gun = G.BASE_GUN
			for _w61 in G.with_iter((sword)):
				if _w61.destroyed or not _w61.gm_active:
					continue
				_w61.instance_destroy()
			sword = null
			permashoot = 0.0
			jedishoot = false
			jedirelease = false
			shootdelay = 0.0
			if (G.PU_AUTOHEAL):
				for _o62 in G.all("game_obj"):
					_o62.heal_count = 0.0
			hitted = true
			hittedtime = 1.5
			count = 2.0
			if (((not G.KIDMODE) or ((G.KIDMODE and (v_name == "p1"))))):
				G.life -= 1.0
			if ((float(G.life) < 0.0)):
				guilty = true
				G.gameover = true
				G.bg_hspeed[int(1.0)] = 0.0
				G.bg_hspeed[int(2.0)] = 0.0
				Snd.play("gameover_snd", false)
				for _w63 in G.with_iter(("game_music_ctrl")):
					if _w63.destroyed or not _w63.gm_active:
						continue
					_w63.user_event(int(0.0))
				Snd.play("gameovervoice_snd", false)
				S.resetTimeDistort(self)
			elif (G.PU_REVENGE):
				for _w64 in G.with_iter(("enemy_obj")):
					if _w64.destroyed or not _w64.gm_active:
						continue
					_w64.user_event(int(15.0))
			S.releaseFire(self)


func draw():
	var l_rot = null
	var l_ccolor = null
	var l_limit = null
	l_rot = 0.0
	if (G.eq(movex, 1.0)):
		l_rot = (-10.0)
	if (G.eq(movex, (-1.0))):
		l_rot = 10.0
	if ((not G.eq(supership, 0.0))):
		l_rot = 0.0
	if (((_cthulu_shield != null) and G.eq(shielded, 0.0))):
		c_color = G.choose([G.c_purple, G.c_fuchsia, G.make_color_rgb(64.0, 0.0, 64.0), G.make_color_rgb(192.0, 0.0, 192.0)])
	if (((float(supershoottime) <= 0.0) or ((fusion and (v_name == "p1"))))):
		if ((not fusion)):
			l_ccolor = G.choose([G.c_aqua, G.c_white, G.c_aqua])
			G.d3d_set_fog(true, l_ccolor)
			if (shielded):
				G.draw_sprite_ext("roboto_spr", cht, x, y, 1.2, 1.2, l_rot, G.c_white, 0.8)
			else:
				G.draw_sprite_ext(sprite_index, cht, x, y, 1.2, 1.2, l_rot, G.c_white, 0.8)
			G.d3d_set_fog(false, 0.0)
		if (((not G.instance_exists(chargeinst1)) and (not fusion))):
			chargeinst1 = G.instance_create(x, y, "explosion_obj")
			chargeinst1.sprite_index = "explode2_spr"
			chargeinst1.image_speed = 1.0
			chargeinst1.perpetual = true
			chargeinst1.image_xscale = scale
			chargeinst1.image_yscale = scale
			chargeinst2 = G.instance_create(x, y, "explosion_obj")
			chargeinst2.sprite_index = "explode2_spr"
			chargeinst2.image_angle = 270.0
			chargeinst2.image_speed = 0.8
			chargeinst2.perpetual = true
			chargeinst2.image_xscale = scale
			chargeinst2.image_yscale = scale
			powerup_snd_ID = Snd.play("powerup_snd", true)
	else:
		Snd.audio_stop_sound(powerup_snd_ID)
	if (G.gameover):
		c_color = G.c_white
	if (v_draw):
		G.draw_sprite_ext("jetpack_spr", jpi, (x - 16.0), y, scale, scale, l_rot, c_color, 1.0)
		if ((not G.eq(G.time, G.timeT))):
			if (((not G.eq(ghost_ini_x, x)) or (not G.eq(ghost_ini_y, y)))):
				i = 0.0
				while (float(i) < float(get("spr_trail_total"))):
					if ((float(shielded) > 0.0)):
						G.draw_sprite_ext("roboto_spr", 0.0, G.aget(spr_trail_x, i), G.aget(spr_trail_y, i), scale, scale, image_angle, G.c_white, 0.1)
					else:
						G.draw_sprite_ext(sprite_index, 0.0, G.aget(spr_trail_x, i), G.aget(spr_trail_y, i), scale, scale, image_angle, c_color, 0.1)
					if ((not G.eq(supership, 0.0))):
						G.draw_sprite_ext(ship_object.sprite_index, 0.0, G.aget(spr_trail_x, i), (G.aget(spr_trail_y, i) + 64.0), 1.0, 1.0, image_angle, G.c_white, 0.1)
					i += 1.0
		if ((float(shielded) > 0.0)):
			if (fusion):
				framecounter += 1.0
				if ((float(framecounter) >= 15.0)):
					framecounter = 0.0
					fx = (not fx)
				if (fx):
					G.d3d_set_fog(true, G.c_white)
				G.draw_sprite_ext("roboto_fusion_spr", 1.0, x, y, scale, scale, l_rot, c_color, 1.0)
				if (fx):
					G.d3d_set_fog(false, 0.0)
			else:
				G.draw_sprite_ext("roboto_spr", 1.0, x, y, scale, scale, l_rot, G.c_white, 1.0)
		elif (transforming):
			G.d3d_set_fog(true, G.c_white)
			G.draw_sprite_ext(sprite_index, 1.0, x, y, 1.0, 1.0, l_rot, G.c_white, 1.0)
			G.d3d_set_fog(false, 0.0)
		elif ((G.eq(shootflag, true) and (float(supershoottime) <= float(supershoottimeM)))):
			G.draw_sprite_ext(sprite_index, 1.0, x, y, 1.0, 1.0, l_rot, c_color, 1.0)
		else:
			G.draw_sprite_ext(sprite_index, 0.0, x, y, 1.0, 1.0, l_rot, c_color, 1.0)
		if (shootspark):
			l_limit = 2.0
			if ((float(shielded) > 0.0)):
				if (fusion):
					G.draw_sprite_ext("basic_shoot_ball_spr", 0.0, x, y, 1.0, 1.0, 0.0, G.c_white, 0.9)
					G.draw_sprite_ext("miniboss5_shootball_spr", 0.0, (x + 100.0), (y + 10.0), 1.0, 1.0, 0.0, G.c_white, 0.9)
				else:
					G.draw_sprite_ext("shoot_ball_spr", 0.0, (x + ((((32.0 + 16.0)) * scale))), (y + ((8.0 * scale))), (0.5 * scale), (0.5 * scale), 0.0, G.c_white, 0.9)
			elif ((float(supership) > 0.0)):
				G.draw_sprite_ext("shoot_ball_spr", 0.0, (x + ((G.sprite_get_width("ship_spr") / float(2.0)))), (y + 54.0), 0.5, 0.5, 0.0, G.c_white, 0.9)
				G.draw_sprite_ext("shoot_ball_spr", 0.0, (x + ((G.sprite_get_width("ship_spr") / float(2.0)))), (y + 12.0), 0.5, 0.5, 0.0, G.c_white, 0.9)
			else:
				var _sw65 = (gun)
				if (typeof(_sw65) == TYPE_STRING and _sw65 == "home"):
					l_limit = 3.0
					G.draw_sprite_ext("shoot_ball_spr", 0.0, ((x + 32.0) + 16.0), (y + 8.0), 1.0, 1.0, 0.0, G.c_white, 0.9)
				elif (typeof(_sw65) == TYPE_STRING and _sw65 == "missile"):
					l_limit = 3.0
					G.draw_sprite_ext("shoot_ball_spr", 0.0, ((x + 32.0) + 16.0), (y + 8.0), 1.0, 1.0, 0.0, G.c_white, 0.9)
				elif (typeof(_sw65) == TYPE_STRING and _sw65 == "basic"):
					G.draw_sprite_ext("basic_shoot_ball_spr", 0.0, ((x + 32.0) + 16.0), (y + 8.0), 0.5, 0.5, 0.0, G.c_white, 0.9)
				elif (typeof(_sw65) == TYPE_STRING and _sw65 == "granade"):
					G.draw_sprite_ext("basic_shoot_ball_spr", 0.0, ((x + 32.0) + 16.0), (y + 8.0), 1.0, 1.0, 0.0, G.c_white, 0.9)
				else:
					G.draw_sprite_ext("shoot_ball_spr", 0.0, ((x + 32.0) + 16.0), (y + 8.0), 0.5, 0.5, 0.0, G.c_white, 0.9)
			shootspark_C += 1.0
			if ((float(shootspark_C) >= float(l_limit))):
				shootspark_C = 0.0
				shootspark = false
	if ((G.eq(shootflag, true) and (float(supershoottime) <= float(supershoottimeD)))):
		if (((gun == "bow") and (not ((float(shielded) > 0.0))))):
			G.draw_sprite_ext("deathray_spr", 0.0, ((x + 32.0) + 8.0), (y + 8.0), 900.0, 0.2, 0.0, G.c_white, 1.0)
		if ((not fusion)):
			G.draw_sprite_ext("charge_spr", jpi, (x + ((32.0 * scale))), (y + ((8.0 * scale))), scale, scale, l_rot, G.c_white, 1.0)
		else:
			framecounter += 3.0
	if (((float(supershoottime) <= 0.0) or ((fusion and (v_name == "p1"))))):
		if (G.eq(G.irandom(1.0), 0.0)):
			if ((not fusion)):
				l_ccolor = G.choose([G.c_aqua, G.c_white, G.c_aqua])
				G.d3d_set_fog(true, l_ccolor)
				G.draw_sprite_ext(sprite_index, cht, x, y, 1.2, 1.2, l_rot, G.c_white, 0.8)
				G.d3d_set_fog(false, 0.0)


func user_event(n: int):
	match n:
		0:
			_ev_user0()
		1:
			_ev_user1()
		2:
			_ev_user2()
		9:
			_ev_user9()
		10:
			_ev_user10()
		11:
			_ev_user11()
		12:
			_ev_user12()
		13:
			_ev_user13()
		14:
			_ev_user14()
		15:
			_ev_user15()
