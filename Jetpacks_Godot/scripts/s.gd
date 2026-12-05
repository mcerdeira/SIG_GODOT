extends Node
## Scripts GML transpilados. 'me' es la instancia que llama (self en GML).



func BIGShake(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	if (argument0):
		G.view_xview = G.random_range((-45.0), 45.0)
		G.view_yview = G.random_range((-45.0), 45.0)
	else:
		G.view_xview = 0.0
		G.view_yview = 0.0


func BossLife(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_blife = null
	l_blife = G.instance_create((G.disp_W / float(2.0)), (-G.sprite_get_height("boss_empty_bar")), "boss_life")
	l_blife.parent = argument0
	l_blife.total = argument1
	if (G.GODMODE):
		argument0.life = 20.0
		l_blife.total = 20.0


func ChooseMusic(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	if ((not G.BOSSCHALLENGE)):
		G.Main_Theme_ID = Snd.play(G.choose(["Main_Theme0", "Main_Theme", "Main_Theme2", "Main_Theme3"]), true)
	else:
		G.Main_Theme_ID = null


func ChooseMusicBoss(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	G.Main_Theme_ID = Snd.play("Boss_Theme", true)


func ControlLevelUp(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	if ((float(G.SCORE) >= float(G.NEXT_LEVELUP))):
		Snd.audio_pause_sound(G.Main_Theme_ID)
		Snd.play("super_snd", false)
		G.LEVELUP += 1.0
		G.weapon_sign = (("LEVEL UP " + G.gm_string(G.LEVELUP)) + "!!")
		G.weapon_sign_time = 2.4
		G.SCORE = 0.0
		G.NEXT_LEVELUP += (((250.0 * G.LEVELUP)) + 500.0)
		G.LEVELUPTIME = 2.0
		G.fakepause = true
		G.pause = true


func CustRandom(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_rnd = null
	l_rnd = fmod((7.0 * G.aget(G.RND_MACHINE, argument0)), ((argument1 + 1.0)))
	G.RND_MACHINE = G.aset(G.RND_MACHINE, argument0, (G.aget(G.RND_MACHINE, argument0) + 1.0))
	return l_rnd


func Fusion(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_be = null
	var l_t = null
	var l_i = null
	var l_p = null
	var l_c = null
	var l_p1 = null
	var l_p2 = null
	me.fx = false
	me.framecounter = 0.0
	G.FUSION_TIME = true
	G.SOMESHIELD = false
	Snd.audio_pause_sound(G.Main_Theme_ID)
	l_be = G.instance_create(me.x, me.y, "big_explode_obj")
	l_be.fusion = true
	l_be.grow_speed = 600.0
	l_be.f_color = G.c_white
	l_be.unpause = true
	l_be = G.instance_create(me.x, me.y, "big_explode_obj")
	l_be.fusion = true
	l_be.grow_speed = 700.0
	l_be.f_color = G.c_black
	l_be = G.instance_create(me.x, me.y, "big_explode_obj")
	l_be.fusion = true
	l_be.grow_speed = 800.0
	l_be.f_color = G.c_yellow
	l_be = G.instance_create(me.x, me.y, "big_explode_obj")
	l_be.fusion = true
	l_be.grow_speed = 1000.0
	l_be.f_color = G.c_red
	G.fakepause = true
	me.scale = 0.75
	for _w107 in G.with_iter(("player")):
		if _w107.destroyed or not _w107.gm_active:
			continue
		_w107.visible = false
	me.fusionTime = (G.shielded_TIME + 5.0)
	l_t = Snd.play("maxpower_snd", false)
	Snd.audio_sound_pitch(l_t, 0.5)
	l_t = Snd.play("maxpower_snd", false)
	Snd.audio_sound_pitch(l_t, 0.2)
	l_t = Snd.play("maxpower_snd", false)
	Snd.audio_sound_pitch(l_t, 0.1)
	l_i = 0.0
	while (float(l_i) < float(G.instance_number("player"))):
		l_p = G.instance_find("player", l_i)
		if ((l_p.v_name == "p1")):
			l_p1 = l_p
		elif ((l_p.v_name == "p2")):
			l_p2 = l_p
		l_i += 1.0
	l_p1.player_o = l_p2
	l_p2.player_o = l_p1
	l_p2.scale = me.scale


func GamePadBTN_1(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	if (G.eq(argument0, 1.0)):
		if (G.joy0xbox):
			if (G.gamepad_button_check(0.0, JOY_BUTTON_A)):
				return true
		elif (G.joystick_check_button(argument0, 1.0)):
			return true
	elif (G.eq(argument0, 2.0)):
		if (G.joy1xbox):
			if (G.gamepad_button_check(1.0, JOY_BUTTON_A)):
				return true
		elif (G.joystick_check_button(argument0, 1.0)):
			return true
	return false


func GamePadBTN_2(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	if (G.eq(argument0, 1.0)):
		if (G.joy0xbox):
			if (G.gamepad_button_check(0.0, JOY_BUTTON_B)):
				return true
		elif (G.joystick_check_button(argument0, 2.0)):
			return true
	elif (G.eq(argument0, 2.0)):
		if (G.joy1xbox):
			if (G.gamepad_button_check(1.0, JOY_BUTTON_B)):
				return true
		elif (G.joystick_check_button(argument0, 2.0)):
			return true
	return false


func GamePadDown(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	if (G.eq(argument0, 1.0)):
		if (G.joy0xbox):
			if (G.gamepad_button_check(0.0, JOY_BUTTON_DPAD_DOWN)):
				return true
		elif (((G.eq(G.joystick_direction(argument0), KEY_KP_2) or G.eq(G.joystick_direction(argument0), KEY_KP_3)) or G.eq(G.joystick_direction(argument0), KEY_KP_1))):
			return true
	elif (G.eq(argument0, 2.0)):
		if (G.joy1xbox):
			if (G.gamepad_button_check(1.0, JOY_BUTTON_DPAD_DOWN)):
				return true
		elif (((G.eq(G.joystick_direction(argument0), KEY_KP_2) or G.eq(G.joystick_direction(argument0), KEY_KP_3)) or G.eq(G.joystick_direction(argument0), KEY_KP_1))):
			return true
	return false


func GamePadLeft(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	if (G.eq(argument0, 1.0)):
		if (G.joy0xbox):
			if (G.gamepad_button_check(0.0, JOY_BUTTON_DPAD_LEFT)):
				return true
		elif (((G.eq(G.joystick_direction(argument0), KEY_KP_4) or G.eq(G.joystick_direction(argument0), KEY_KP_1)) or G.eq(G.joystick_direction(argument0), KEY_KP_7))):
			return true
	elif (G.eq(argument0, 2.0)):
		if (G.joy1xbox):
			if (G.gamepad_button_check(1.0, JOY_BUTTON_DPAD_LEFT)):
				return true
		elif (((G.eq(G.joystick_direction(argument0), KEY_KP_4) or G.eq(G.joystick_direction(argument0), KEY_KP_1)) or G.eq(G.joystick_direction(argument0), KEY_KP_7))):
			return true
	return false


func GamePadRight(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	if (G.eq(argument0, 1.0)):
		if (G.joy0xbox):
			if (G.gamepad_button_check(0.0, JOY_BUTTON_DPAD_RIGHT)):
				return true
		elif (((G.eq(G.joystick_direction(argument0), KEY_KP_6) or G.eq(G.joystick_direction(argument0), KEY_KP_9)) or G.eq(G.joystick_direction(argument0), KEY_KP_3))):
			return true
	elif (G.eq(argument0, 2.0)):
		if (G.joy1xbox):
			if (G.gamepad_button_check(1.0, JOY_BUTTON_DPAD_RIGHT)):
				return true
		elif (((G.eq(G.joystick_direction(argument0), KEY_KP_6) or G.eq(G.joystick_direction(argument0), KEY_KP_9)) or G.eq(G.joystick_direction(argument0), KEY_KP_3))):
			return true
	return false


func GamePadUp(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	if (G.eq(argument0, 1.0)):
		if (G.joy0xbox):
			if (G.gamepad_button_check(0.0, JOY_BUTTON_DPAD_UP)):
				return true
		elif (((G.eq(G.joystick_direction(argument0), KEY_KP_8) or G.eq(G.joystick_direction(argument0), KEY_KP_9)) or G.eq(G.joystick_direction(argument0), KEY_KP_7))):
			return true
	elif (G.eq(argument0, 2.0)):
		if (G.joy1xbox):
			if (G.gamepad_button_check(1.0, JOY_BUTTON_DPAD_UP)):
				return true
		elif (((G.eq(G.joystick_direction(argument0), KEY_KP_8) or G.eq(G.joystick_direction(argument0), KEY_KP_9)) or G.eq(G.joystick_direction(argument0), KEY_KP_7))):
			return true
	return false


func GetData(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	pass


func GetRealDisplay(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	G.disp_W = G.disp_W
	G.disp_H = G.disp_H


func Laugh(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	me.y += (3.0 * me.laugh)
	me.laugh *= (-1.0)


func LoadOptions(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_autoconf = null
	G.ini_open("options.dat")
	G.noop()
	G.audio_disabled = G.ini_read_string("Options", "audioon", "ON")
	G.showtutorial = G.ini_read_string("Options", "showtutorial", "NO")
	G.p1control = G.ini_read_string("Options", "p1control", ".")
	G.p2control = G.ini_read_string("Options", "p2control", ".")
	G.totalkills = G.ini_read_real("Options", "totalkills", 0.0)
	G.totalhits = G.ini_read_real("Options", "totalhits", 0.0)
	G.timeplayed = G.ini_read_real("Options", "timeplayed", 0.0)
	G.Ttimestoped = G.ini_read_real("Options", "Ttimestoped", 0.0)
	G.BOSSCHALLENGEMODE = G.ini_read_real("Options", "BossMode", 0.0)
	l_autoconf = false
	if (((G.p1control == "GAMEPAD") and (not G.joy0exists))):
		l_autoconf = true
	if (((((G.p1control == "GAMEPAD") or (G.p2control == "GAMEPAD"))) and (not G.joy0exists))):
		l_autoconf = true
	if ((((G.p1control == "GAMEPAD") and (G.p2control == "GAMEPAD")) and (((not G.joy0exists) or (not G.joy1exists))))):
		l_autoconf = true
	if ((G.p1control == "NONE")):
		l_autoconf = true
	if ((G.p2control == "NONE")):
		l_autoconf = true
	if ((((G.joy0exists or G.joy1exists)) and (G.p2control == "NONE"))):
		l_autoconf = true
	if (((((((G.p1control != "GAMEPAD") and (G.p2control != "GAMEPAD")) and (G.p1control != "KEYBOARD")) and (G.p2control != "KEYBOARD")) and (G.p1control != "NONE")) and (G.p2control != "NONE"))):
		l_autoconf = true
	if (l_autoconf):
		if ((G.joy0exists and G.joy1exists)):
			G.p1control = "GAMEPAD"
			G.p2control = "GAMEPAD"
		if ((G.joy0exists and (not G.joy1exists))):
			G.p1control = "GAMEPAD"
			G.p2control = "KEYBOARD"
		if (((not G.joy0exists) and G.joy1exists)):
			G.p1control = "KEYBOARD"
			G.p2control = "GAMEPAD"
		if (((not G.joy0exists) and (not G.joy1exists))):
			G.p1control = "KEYBOARD"
			G.p2control = "NONE"
	if (((G.audio_disabled != "ON") and (G.audio_disabled != "OFF"))):
		G.audio_disabled = "ON"
	G.ini_close()
	if ((G.audio_disabled == "OFF")):
		Snd.audio_master_gain(0.0)
	else:
		Snd.audio_master_gain(1.0)
	if (G.ARGENTRON):
		G.p1control = "KEYBOARD"
		G.p2control = "KEYBOARD"
	S.SaveOptions(me)


func MEGAShake(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	if (argument0):
		G.view_xview = G.random_range((-90.0), 90.0)
		G.view_yview = G.random_range((-90.0), 90.0)
	else:
		G.view_xview = 0.0
		G.view_yview = 0.0


func MakeFusionEasier(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_i = null
	var l_p = null
	var l_c = null
	var l_p1 = null
	var l_p2 = null
	if ((float(G.players) >= 2.0)):
		l_c = 0.0
		l_i = 0.0
		while (float(l_i) < float(G.instance_number("player"))):
			l_p = G.instance_find("player", l_i)
			if ((l_p.v_name == "p1")):
				l_p1 = l_p
			elif ((l_p.v_name == "p2")):
				l_p2 = l_p
			if (((l_p.v_name == "p1") or (l_p.v_name == "p2")) and (float(l_p.shielded) > 0.0)):
				l_c += 1.0
			l_i += 1.0
		if (G.eq(l_c, 2.0)):
			for _w108 in G.with_iter((l_p1)):
				if _w108.destroyed or not _w108.gm_active:
					continue
				_w108.move_towards_point(l_p2.x, l_p2.y, 2.0)
			for _w109 in G.with_iter((l_p2)):
				if _w109.destroyed or not _w109.gm_active:
					continue
				_w109.move_towards_point(l_p1.x, l_p1.y, 2.0)


func PU_choose(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_temp = null
	var l_i = null
	var l_choice = null
	l_temp = []
	l_i = 0.0
	while (float(l_i) < 17.0):
		if ((((((((((((((G.eq(l_i, 1.0) and (not G.PU_TIME)) and (not G.PU_REF_SPEED))) or ((G.eq(l_i, 3.0) and (not G.PU_DAMAGE)))) or (((G.eq(l_i, 4.0) and (not G.PU_REF_SPEED)) and (not G.PU_TIME)))) or ((G.eq(l_i, 5.0) and (not G.PU_SHI_LAST)))) or ((G.eq(l_i, 11.0) and (not G.PU_AUTOHEAL)))) or ((G.eq(l_i, 12.0) and (not G.PU_DESPERATE)))) or ((G.eq(l_i, 13.0) and (not G.PU_FOCUS)))) or ((G.eq(l_i, 14.0) and (not G.PU_CLOVER)))) or ((G.eq(l_i, 15.0) and (not G.PU_BERSERK)))) or ((G.eq(l_i, 16.0) and (not G.PU_REVENGE)))) or ((G.eq(l_i, 0.0) or G.eq(l_i, 2.0))))):
			l_temp.append(l_i)
		l_i += 1.0
	G.shuffle(l_temp)
	l_choice = l_temp[int(0.0)]
	G.noop()
	return l_choice


func SaveOptions(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	G.ini_open("options.dat")
	G.ini_write_string("Options", "audioon", G.audio_disabled)
	G.ini_write_string("Options", "showtutorial", G.showtutorial)
	G.ini_write_string("Options", "p1control", G.p1control)
	G.ini_write_string("Options", "p2control", G.p2control)
	G.ini_write_real("Options", "totalkills", G.totalkills)
	G.ini_write_real("Options", "totalhits", G.totalhits)
	G.ini_write_real("Options", "timeplayed", G.timeplayed)
	G.ini_write_real("Options", "Ttimestoped", G.Ttimestoped)
	G.ini_write_real("Options", "BossMode", G.BOSSCHALLENGEMODE)
	G.ini_close()


func ScoreUP(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_s = null
	var l_so = null
	l_s = argument0
	if ((float(l_s) > 0.0)):
		if (G.eq(G.instance_number("scoreup_obj"), 0.0)):
			l_so = G.instance_create(0.0, 0.0, "scoreup_obj")
			l_so.value = l_s
		else:
			for _o110 in G.all("scoreup_obj"):
				_o110.revalue = l_s
		G.SCORE += l_s


func ScreenInit(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_base_w = null
	var l_base_h = null
	var l_aspect = null
	var l_ww = null
	var l_hh = null
	l_base_w = 1366.0
	l_base_h = 768.0
	l_aspect = (l_base_w / float(l_base_h))
	if ((float(G.disp_W) < float(G.disp_H))):
		l_ww = min(float(l_base_w), float(G.disp_W))
		l_hh = (l_ww / float(l_aspect))
	else:
		l_hh = min(float(l_base_h), float(G.disp_H))
		l_ww = (l_hh * l_aspect)
	G.noop()
	G.display_set_gui_size((-1.0), (-1.0))
	G.disp_W = G.disp_W
	G.disp_H = G.disp_H
	G.disp_GUI_W = l_ww
	G.disp_GUI_H = l_hh
	G.font_size = (G.disp_W / float(1366.0))
	S.GetRealDisplay(me)


func Screen_Init(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	pass


func SendData(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	pass


func Shake(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	if (argument0):
		G.view_xview = G.random_range((-10.0), 10.0)
		G.view_yview = G.random_range((-10.0), 10.0)
	else:
		G.view_xview = 0.0
		G.view_yview = 0.0


func Shoot(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_d = null
	var l_sc = null
	var l_b = null
	if ((float(me.shielded) > 0.0)):
		if ((not me.shootblock)):
			if ((not me.fusion)):
				me.shootspark = true
				l_d = G.instance_create((argument0.x + ((((32.0 + 16.0)) * (me.scale)))), (argument0.y + ((8.0 * me.scale))), "bullet_roboto")
			else:
				me.shootspark = true
				l_d = G.instance_create(argument0.x, argument0.y, "bullet_roboto")
				l_d.x += 100.0
				l_d.sprite_index = "fusion_disc_spr"
				l_d.image_speed = 0.1
				l_sc = G.choose([2.0, 3.0, 2.5])
				l_d.image_xscale = l_sc
				l_d.image_yscale = l_sc
				l_d.depth = (me.depth - 10.0)
				l_d = G.instance_create((argument0.x + 100.0), (argument0.y + 10.0), "bullet_roboto")
				l_d.x += 10.0
				l_d.sprite_index = "fusion_disc_red_spr"
				l_d.image_speed = 0.1
				l_sc = G.choose([2.0, 3.0, 2.5])
				l_d.image_xscale = l_sc
				l_d.image_yscale = l_sc
				l_d.depth = (me.depth - 10.0)
			l_d.dw = G.irandom(2.0)
			if (((not Snd.audio_is_playing("shoot1_roboto")) or (float(me.shootsoundcount) <= 0.0))):
				me.shootsoundcount = 0.09
				me.shoot_snd_ID = Snd.play("shoot1_roboto", false)
				if ((not G.eq(G.time, G.timeT))):
					Snd.audio_sound_pitch(me.shoot_snd_ID, 0.1)
				else:
					Snd.audio_sound_pitch(me.shoot_snd_ID, 0.3)
	elif ((float(me.supership) > 0.0)):
		if ((float(me.shootdelay) <= 0.0)):
			me.shootdelay = 0.3
			l_d = G.instance_create((argument0.x + ((G.sprite_get_width("ship_spr") / float(2.0)))), (argument0.y + 12.0), "bullet_robotnik")
			l_d.dw = G.irandom(2.0)
			l_d.image_speed = 0.4
			l_d.image_xscale = 2.0
			l_d.image_yscale = 2.0
			l_d.image_angle = 90.0
			l_d.depth = (me.depth - 250.0)
			l_d = G.instance_create((argument0.x + ((G.sprite_get_width("ship_spr") / float(2.0)))), (argument0.y + 54.0), "bullet_robotnik")
			l_d.dw = G.irandom(2.0)
			l_d.image_speed = 0.4
			l_d.image_xscale = 2.0
			l_d.image_yscale = 2.0
			l_d.image_angle = 90.0
			l_d.depth = (me.depth - 250.0)
			me.shootspark = true
			if (((not Snd.audio_is_playing("shoot1_roboto")) or (float(me.shootsoundcount) <= 0.0))):
				me.shootsoundcount = 0.2
				me.shoot_snd_ID = Snd.play("shoot1_roboto", false)
				if ((not G.eq(G.time, G.timeT))):
					Snd.audio_sound_pitch(me.shoot_snd_ID, 0.1)
				else:
					Snd.audio_sound_pitch(me.shoot_snd_ID, 0.3)
	else:
		var _sw111 = (argument1)
		if (typeof(_sw111) == TYPE_STRING and _sw111 == "basic"):
			l_d = G.instance_create(((argument0.x + 32.0) + 16.0), (argument0.y + 8.0), "bullet")
			l_d.dw = G.irandom(2.0)
			me.shootspark = true
			if (((not Snd.audio_is_playing("shoo1")) or (float(me.shootsoundcount) <= 0.0))):
				me.shootsoundcount = 0.09
				me.shoot_snd_ID = Snd.play("shoo1", false)
				if ((not G.eq(G.time, G.timeT))):
					Snd.audio_sound_pitch(me.shoot_snd_ID, 0.3)
		elif (typeof(_sw111) == TYPE_STRING and _sw111 == "fist"):
			if ((float(me.shootdelay) <= 0.0)):
				me.shootspark = true
				me.shootdelay = 0.3
				if (G.PU_BERSERK):
					me.shootdelay = 0.2
				l_d = G.instance_create(((argument0.x + 32.0) + 16.0), (argument0.y + 8.0), "fist")
				if (((not Snd.audio_is_playing("shoo9")) or (float(me.shootsoundcount) <= 0.0))):
					me.shootsoundcount = 0.09
					me.shoot_snd_ID = Snd.play("shoo9", false)
					if ((not G.eq(G.time, G.timeT))):
						Snd.audio_sound_pitch(me.shoot_snd_ID, 0.3)
		elif (typeof(_sw111) == TYPE_STRING and _sw111 == "jedi"):
			if ((not me.jedishoot)):
				if ((me.sword == null)):
					l_d = G.instance_create(((argument0.x + 32.0) + 8.0), (argument0.y + 8.0), "jedi")
					l_d.parent = me.v_name
					me.sword = l_d
					me.jedishoot = true
					me.shoot_snd_ID = Snd.play("shoo7", false)
					if ((not G.eq(G.time, G.timeT))):
						Snd.audio_sound_pitch(me.shoot_snd_ID, 0.3)
			elif (me.jedirelease):
				me.shoot_snd_ID = Snd.play("shoo7", false)
				me.jedirelease = false
				for _w112 in G.with_iter((me.sword)):
					if _w112.destroyed or not _w112.gm_active:
						continue
					_w112.user_event(int(15.0))
				me.sword.anim = 3.0
		elif (typeof(_sw111) == TYPE_STRING and _sw111 == "granade"):
			if ((float(me.shootdelay) <= 0.0)):
				me.shootspark = true
				me.shootdelay = 0.3
				if (G.PU_BERSERK):
					me.shootdelay = 0.1
				G.instance_create(((argument0.x + 32.0) + 8.0), (argument0.y + 8.0), "granade")
				if (((not Snd.audio_is_playing("shoo3")) or (float(me.shootsoundcount) <= 0.0))):
					me.shootsoundcount = 0.09
					me.shoot_snd_ID = Snd.play("shoo3", false)
					if ((not G.eq(G.time, G.timeT))):
						Snd.audio_sound_pitch(me.shoot_snd_ID, 0.3)
		elif (typeof(_sw111) == TYPE_STRING and _sw111 == "bow"):
			if ((float(me.shootdelay) <= 0.0)):
				me.shootdelay = 0.2
				if (G.PU_BERSERK):
					me.shootdelay = 0.1
				l_d = G.instance_create((((argument0.x + 32.0) + 16.0) + ((G.sprite_get_width("bow_spr") / float(2.0)))), (argument0.y + 8.0), "bow")
				if (((not Snd.audio_is_playing("shoo8")) or (float(me.shootsoundcount) <= 0.0))):
					me.shootsoundcount = 0.09
					me.shoot_snd_ID = Snd.play("shoo8", false)
					if ((not G.eq(G.time, G.timeT))):
						Snd.audio_sound_pitch(me.shoot_snd_ID, 0.3)
		elif (typeof(_sw111) == TYPE_STRING and _sw111 == "machinegun"):
			l_b = G.instance_create(((argument0.x + 32.0) + 8.0), (argument0.y + 8.0), "machine")
			l_b.dir = ""
			l_b = G.instance_create(((argument0.x + 32.0) + 8.0), (argument0.y + 8.0), "machine")
			l_b.dir = "u"
			l_b.image_angle = 20.0
			l_b = G.instance_create(((argument0.x + 32.0) + 8.0), (argument0.y + 8.0), "machine")
			l_b.image_angle = 340.0
			l_b.dir = "d"
			me.shootspark = true
			if (((not Snd.audio_is_playing("shoo2")) or (float(me.shootsoundcount) <= 0.0))):
				me.shootsoundcount = 0.09
				me.shoot_snd_ID = Snd.play("shoo2", false)
		elif (typeof(_sw111) == TYPE_STRING and _sw111 == "missile"):
			if ((float(me.shootdelay) <= 0.0)):
				me.shootspark = true
				me.shootdelay = 0.3
				if (G.PU_BERSERK):
					me.shootdelay = 0.2
				l_d = G.instance_create(((argument0.x + 32.0) + 8.0), (argument0.y + 8.0), "missile")
				l_d.dw = G.irandom(2.0)
				if (((not Snd.audio_is_playing("shoo4")) or (float(me.shootsoundcount) <= 0.0))):
					me.shootsoundcount = 0.09
					me.shoot_snd_ID = Snd.play("shoo4", false)
					if ((not G.eq(G.time, G.timeT))):
						Snd.audio_sound_pitch(me.shoot_snd_ID, 0.3)
		elif (typeof(_sw111) == TYPE_STRING and _sw111 == "home"):
			if ((float(me.shootdelay) <= 0.0)):
				me.shootspark = true
				if ((G.bossTime or G.minibossTime)):
					me.shootdelay = 0.3
				else:
					me.shootdelay = 0.4
				if (G.PU_BERSERK):
					me.shootdelay = 0.2
				G.instance_create(((argument0.x + 32.0) + 8.0), (argument0.y + 8.0), "home")
				if (((not Snd.audio_is_playing("shoo4")) or (float(me.shootsoundcount) <= 0.0))):
					me.shootsoundcount = 0.09
					me.shoot_snd_ID = Snd.play("shoo4", false)
					if ((not G.eq(G.time, G.timeT))):
						Snd.audio_sound_pitch(me.shoot_snd_ID, 0.3)
		elif (typeof(_sw111) == TYPE_STRING and _sw111 == "multi"):
			if ((float(me.shootdelay) <= 0.0)):
				me.shootdelay = 0.1
				if (G.PU_BERSERK):
					me.shootdelay = 0.0
				l_b = G.instance_create(((argument0.x + 32.0) + 8.0), (argument0.y + 8.0), "multibullet")
				l_b.dir = ""
				l_b = G.instance_create(((argument0.x + 32.0) + 8.0), (argument0.y + 8.0), "multibullet")
				l_b.dir = "u"
				l_b = G.instance_create(((argument0.x + 32.0) + 8.0), (argument0.y + 8.0), "multibullet")
				l_b.dir = "d"
				if (((not Snd.audio_is_playing("shoo5")) or (float(me.shootsoundcount) <= 0.0))):
					me.shootsoundcount = 0.09
					me.shoot_snd_ID = Snd.play("shoo5", false)
					if ((not G.eq(G.time, G.timeT))):
						Snd.audio_sound_pitch(me.shoot_snd_ID, 0.3)
		elif (typeof(_sw111) == TYPE_STRING and _sw111 == "deathray"):
			if ((G.eq(me.shooted, false) and (float(me.shootdelay) <= 0.0))):
				me.shootdelay = 0.3
				if (G.PU_BERSERK):
					me.shootdelay = 0.1
				me.shooted = true
				l_d = G.instance_create(((argument0.x + 32.0) + 8.0), (argument0.y + 8.0), "deathray")
				l_d.parent = me.v_name
				if (((not Snd.audio_is_playing("shoo6")) or (float(me.shootsoundcount) <= 0.0))):
					me.shootsoundcount = 0.09
					me.shoot_snd_ID = Snd.play("shoo6", false)
					if ((not G.eq(G.time, G.timeT))):
						Snd.audio_sound_pitch(me.shoot_snd_ID, 0.3)
		elif (typeof(_sw111) == TYPE_STRING and _sw111 == "disc"):
			if ((float(me.shootdelay) <= 0.0)):
				me.shootspark = true
				me.shootdelay = 0.4
				if (G.PU_BERSERK):
					me.shootdelay = 0.2
				l_b = G.instance_create(((argument0.x + 32.0) + 8.0), (argument0.y + 8.0), "disc")
				l_b.image_xscale = 2.0
				l_b.image_yscale = 2.0
				if (((not Snd.audio_is_playing("shoo10")) or (float(me.shootsoundcount) <= 0.0))):
					me.shootsoundcount = 0.09
					me.shoot_snd_ID = Snd.play("shoo10", false)
					if ((not G.eq(G.time, G.timeT))):
						Snd.audio_sound_pitch(me.shoot_snd_ID, 0.6)


func Sleep(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_time = null
	l_time = G.current_time()
	while ((float(G.current_time()) < float(((l_time + (argument0 * 1000.0)))))):
		pass


func SpanEnemies(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_f = null
	var l_xx = null
	var l_yy = null
	var l_tmp = null
	var l_inc = null
	var l_sw = null
	var l_follow = null
	l_f = G.choose([0.0, 0.0, 1.0, 1.0, 2.0, 2.0, 3.0, 4.0])
	var _sw113 = (l_f)
	if G.eq(_sw113, 0.0):
		l_inc = 0.0
		l_xx = G.disp_W
		l_yy = G.irandom(G.disp_H)
		me.i = 0.0
		while (float(me.i) < 5.0):
			l_tmp = G.instance_create((l_xx + l_inc), l_yy, "enemy_obj")
			l_tmp.life = 3.0
			l_tmp.style = "seeker"
			l_inc += ((G.sprite_get_width("lolo") * 1.5))
			me.i += 1.0
	elif G.eq(_sw113, 1.0):
		l_inc = 0.0
		l_xx = G.disp_W
		l_yy = G.irandom(G.disp_H)
		me.i = 0.0
		while (float(me.i) < 3.0):
			l_tmp = G.instance_create((l_xx + l_inc), l_yy, "enemy_obj")
			l_tmp.life = 4.0
			l_tmp.style = "dumb"
			l_inc += ((G.sprite_get_width("lolo") * 3.0))
			me.i += 1.0
	elif G.eq(_sw113, 2.0):
		l_inc = 0.0
		l_sw = 1.0
		l_xx = G.disp_W
		l_yy = G.irandom(G.disp_H)
		me.i = 0.0
		while (float(me.i) < 6.0):
			l_sw = (l_sw * (-1.0))
			l_tmp = G.instance_create((l_xx + l_inc), l_yy, "enemy_obj")
			l_tmp.life = 1.0
			l_tmp.sw = l_sw
			l_tmp.style = "mover"
			l_inc += ((G.sprite_get_width("lolo") * 1.5))
			me.i += 1.0
	elif G.eq(_sw113, 3.0):
		if (G.eq(G.uniqueCount, 0.0)):
			G.uniqueCount = 1.0
			l_xx = G.disp_W
			l_yy = (G.disp_H / float(2.0))
			l_tmp = G.instance_create(l_xx, l_yy, "enemy_obj")
			l_follow = l_tmp
			l_tmp.life = 40.0
			l_tmp.style = "armor"
			l_tmp.sprite_index = "armor_spr"
			l_tmp.bigexplode = true
			l_tmp = G.instance_create(me.x, ((me.y + ((G.sprite_get_height("armor_spr") / float(2.0)))) + ((G.sprite_get_height("shield_spr") / float(2.0)))), "enemy_obj")
			l_tmp.visible = false
			l_tmp.nodamage = true
			l_tmp.shootdestroyer = true
			l_tmp.life = 1.0
			l_tmp.iniY = (-1.0)
			l_tmp.dir = (-1.0)
			l_tmp.endY = (-1.0)
			l_tmp.follow = l_follow
			l_tmp.shootdestroyer = true
			l_tmp.tentstyle = "R"
			l_tmp.style = "shield"
			l_tmp.tspeed = 40.0
			l_tmp.radius = (((G.sprite_get_height("armor_spr") / float(2.0))))
			l_tmp.sprite_index = "shield_spr"
			l_tmp.tentacleshoot = true
	elif G.eq(_sw113, 4.0):
		if (G.eq(G.irandom(1.0), 0.0)):
			l_inc = 0.0
			l_xx = G.disp_W
			l_yy = 0.0
			me.i = 0.0
			while (float(me.i) < 10.0):
				l_tmp = G.instance_create(l_xx, (l_yy + l_inc), "enemy_obj")
				l_tmp.life = 4.0
				l_tmp.style = "column"
				l_inc += ((G.sprite_get_height("lolo") * 3.0))
				me.i += 1.0


func StartBIGShake(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	G.BIGshakecount = argument0
	G.BIGshaking = true


func StartMEGAShake(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	G.MEGAshakecount = argument0
	G.MEGAshaking = true


func StartShake(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	G.shakecount = argument0
	G.shaking = true


func XPByHits(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_retval = null
	l_retval = (argument0 - 4.0)
	if ((float(l_retval) < 0.0)):
		l_retval = 0.0
	return l_retval


func XPByKills(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	return argument0


func XPByLevel(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	if (G.eq(G.level, 1.0)):
		return 1.0
	else:
		return (argument0 * 150.0)


func applyPowerUP(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_itm = null
	var l_text = null
	var l_gun = null
	l_itm = (-1.0)
	l_text = ""
	l_gun = ""
	if (G.eq(me.pos, 0.0)):
		l_itm = me.item1
	else:
		l_itm = me.item2
	var _sw114 = (l_itm)
	if G.eq(_sw114, 0.0):
		G.maxLifes += 1.0
		if ((float(G.maxLifes) > float(G.TOTAL_maxLifes))):
			G.maxLifes = G.TOTAL_maxLifes
	elif G.eq(_sw114, 1.0):
		G.TIME_DISTORT_MAX += 1.0
		G.PU_TIME = true
	elif G.eq(_sw114, 2.0):
		G.life = G.maxLifes
	elif G.eq(_sw114, 3.0):
		G.DAMAGE_MULT += 0.7
		G.PU_DAMAGE = true
	elif G.eq(_sw114, 4.0):
		G.SLOW_SPEED += 0.7
		G.PU_REF_SPEED = true
	elif G.eq(_sw114, 5.0):
		G.shielded_TIME += 6.0
		G.PU_SHI_LAST = true
	elif G.eq(_sw114, 11.0):
		G.PU_AUTOHEAL = true
	elif G.eq(_sw114, 12.0):
		G.PU_DESPERATE = true
	elif G.eq(_sw114, 13.0):
		G.PU_FOCUS = true
	elif G.eq(_sw114, 14.0):
		G.PU_CLOVER = true
	elif G.eq(_sw114, 15.0):
		G.PU_BERSERK = true
	elif G.eq(_sw114, 16.0):
		G.PU_REVENGE = true


func bow_hit(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	me.xdiff = (me.x - me.parent.x)
	me.ydiff = (me.y - me.parent.y)
	if ((float(me.ydiff) > 0.0)):
		me.image_angle = (G.irandom(10.0) + 5.0)
	else:
		me.image_angle = (((G.irandom(10.0) + 5.0)) * (-1.0))
	me.xdiff += G.choose([5.0, 6.0, 7.0, 8.0, 9.0])


func characterName(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_maxpla = null
	l_maxpla = (G.selectableplayers + 1.0)
	var _sw115 = (me.cur)
	if G.eq(_sw115, (-2.0)):
		me.v_name = "WAITING"
	elif G.eq(_sw115, (-1.0)):
		me.v_name = "PRESS TO JOIN!!"
	elif G.eq(_sw115, 0.0):
		me.v_name = "John O' Connor"
	elif G.eq(_sw115, 1.0):
		me.v_name = "Luke Skycrawler"
	elif G.eq(_sw115, 2.0):
		me.v_name = "Chock Nurris"
	elif G.eq(_sw115, 3.0):
		me.v_name = "'Lolo' the bear"
	elif G.eq(_sw115, 4.0):
		me.v_name = "Robo-Corp"
	elif G.eq(_sw115, 5.0):
		me.v_name = "Rombo"
	elif G.eq(_sw115, 6.0):
		me.v_name = "Motokano"
	elif G.eq(_sw115, 7.0):
		me.v_name = "Reptillio"
	elif G.eq(_sw115, 8.0):
		me.v_name = "Mr 'R'"
	elif G.eq(_sw115, 9.0):
		me.v_name = "Mistery Ninja"
	elif G.eq(_sw115, 10.0):
		me.v_name = "El Muerto"
	elif G.eq(_sw115, 11.0):
		me.v_name = "Hell Kid"
	elif G.eq(_sw115, 12.0):
		me.v_name = "Enigma"
	elif G.eq(_sw115, 13.0):
		me.v_name = "J-Son"
	elif G.eq(_sw115, 14.0):
		me.v_name = "Super Beef Boy"
	elif G.eq(_sw115, 15.0):
		me.v_name = "Bob Zombie"
	elif G.eq(_sw115, 16.0):
		me.v_name = "'Klown'"
	elif G.eq(_sw115, 17.0):
		me.v_name = "Mutant Poop"
	elif G.eq(_sw115, 18.0):
		me.v_name = "Metal-Man"
	elif G.eq(_sw115, 19.0):
		me.v_name = "Rocky Dude"
	elif G.eq(_sw115, 20.0):
		me.v_name = "Hoolk"
	elif G.eq(_sw115, 21.0):
		me.v_name = "Silver Sk8er"
	elif G.eq(_sw115, 22.0):
		me.v_name = "Jupitron"
	elif G.eq(_sw115, 23.0):
		me.v_name = "Swimming Pool"
	elif G.eq(_sw115, 24.0):
		me.v_name = "Fizh"
	elif G.eq(_sw115, 25.0):
		me.v_name = "Naked Guy"
	elif G.eq(_sw115, l_maxpla):
		me.v_name = "Random"


func checkRay(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_e = null
	if ((me.firsthit and me.hit)):
		me.damage = 0.3
		if ((argument0.style == "shield")):
			me.life -= 2.0
			me.damage = 0.0
		me.firsthit = false
		l_e = G.instance_create(argument0.x, argument0.y, "explosion_obj")
		l_e.sprite_index = "explode5_spr"
		if (G.eq(G.time, G.timeT)):
			l_e.image_speed = 0.5
		else:
			l_e.image_speed = 0.2


func collision_line_list(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_list = null
	l_list = []
	for _w116 in G.with_iter((argument4)):
		if _w116.destroyed or not _w116.gm_active:
			continue
		if (_w116.collision_rectangle(argument0, argument1, argument2, argument3, _w116, false)):
			l_list.append(_w116)
	return l_list


func controlBoundaries(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	if ((float((me.x - 50.0)) < 0.0)):
		me.x = 50.0
	if ((float((me.x + 32.0)) > float(G.disp_W))):
		me.x = (G.disp_W - 32.0)
	if ((float((me.y - 35.0)) < 0.0)):
		me.y = 35.0
	if ((float((me.y + 35.0)) > float(G.disp_H))):
		me.y = (G.disp_H - 35.0)


func createBallon(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	for _w117 in G.with_iter(("player")):
		if _w117.destroyed or not _w117.gm_active:
			continue
		_w117.user_event(int(13.0))


func createStars(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_s = null
	me.i = 0.0
	while (float(me.i) < float(argument0)):
		l_s = G.instance_create(G.irandom((G.disp_W / float(2.0))), G.irandom(G.disp_H), "star")
		if (G.eq(argument1, (-1.0))):
			l_s.mspeed = G.choose([30.0, 40.0, 50.0])
		else:
			l_s.mspeed = argument1
		l_s.depth = (me.depth - 1.0)
		me.i += 1.0


func cycle(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_result = null
	var l_delta = null
	l_delta = ((argument2 - argument1))
	l_result = fmod(((argument0 - argument1)), l_delta)
	if ((float(l_result) < 0.0)):
		l_result += l_delta
	return (l_result + argument1)


func doAExplosion(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_e_count = null
	var l_dist = null
	var l_dir = null
	var l_xx = null
	var l_yy = null
	var l_e = null
	var l_i = null
	var l_p = null
	l_e_count = 10.0
	l_i = 0.0
	while (float(l_i) < float(l_e_count)):
		if ((((me.style == "bulletminiboss1") or (me.style == "megashield")) or (me.style == "ship"))):
			l_dist = G.irandom((200.0 / float(2.0)))
			l_dir = G.irandom((359.0 / float(2.0)))
		else:
			l_dist = (G.irandom((200.0 / float(2.0))) / float(2.0))
			l_dir = (G.irandom((359.0 / float(2.0))) / float(2.0))
		l_xx = min(float(max(float((G.lengthdir_x(l_dist, l_dir) + me.x)), float(0.0))), float(G.disp_W))
		l_yy = min(float(max(float((G.lengthdir_y(l_dist, l_dir) + me.y)), float(0.0))), float(G.disp_H))
		l_e = G.instance_create(l_xx, l_yy, "explosion")
		l_e.DELAY = (l_i / float(10.0))
		if ((me.style == "boss5")):
			l_e.depth = ((me.depth - 10.0))
		if ((((me.style == "bulletminiboss1") or (me.style == "megashield")) or (me.style == "ship"))):
			l_e.image_xscale = (l_e.image_xscale / float(2.0))
			l_e.image_yscale = (l_e.image_yscale / float(2.0))
		l_e.expansive = me.expansive
		l_e.playerhurt = me.playerhurt
		if (((me.style == "ship") or (me.style == "die_ship"))):
			l_e.depth = (me.depth - 10.0)
		l_i += 1.0
	if ((((me.style == "bulletminiboss1") or (me.style == "megashield")) or (me.style == "ship"))):
		Snd.play("explosion2_snd", false)
	else:
		Snd.play("explosion1_snd", false)
	if ((((me.style == "train") or (me.style == "train2")) or (me.style == "snaky"))):
		l_i = 0.0
		while (float(l_i) < float(G.instance_number("trail_obj"))):
			l_p = G.instance_find("trail_obj", l_i)
			if (G.eq(l_p.parent, me)):
				for _w118 in G.with_iter((l_p)):
					if _w118.destroyed or not _w118.gm_active:
						continue
					_w118.user_event(int(0.0))
			l_i += 1.0


func doAExplosionN(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_e_count = null
	var l_dist = null
	var l_dir = null
	var l_xx = null
	var l_yy = null
	var l_e = null
	var l_i = null
	var l_p = null
	l_e_count = argument0
	l_i = 0.0
	while (float(l_i) < float(l_e_count)):
		if ((((me.style == "bulletminiboss1") or (me.style == "megashield")) or (me.style == "ship"))):
			l_dist = G.irandom((200.0 / float(2.0)))
			l_dir = G.irandom((359.0 / float(2.0)))
		else:
			l_dist = (G.irandom((200.0 / float(2.0))) / float(2.0))
			l_dir = (G.irandom((359.0 / float(2.0))) / float(2.0))
		l_xx = min(float(max(float((G.lengthdir_x(l_dist, l_dir) + me.x)), float(0.0))), float(G.disp_W))
		l_yy = min(float(max(float((G.lengthdir_y(l_dist, l_dir) + me.y)), float(0.0))), float(G.disp_H))
		l_e = G.instance_create(l_xx, l_yy, "explosion")
		l_e.DELAY = (l_i / float(10.0))
		if ((me.style == "boss5")):
			l_e.depth = ((me.depth - 10.0))
		if ((((me.style == "bulletminiboss1") or (me.style == "megashield")) or (me.style == "ship"))):
			l_e.image_xscale = (l_e.image_xscale / float(2.0))
			l_e.image_yscale = (l_e.image_yscale / float(2.0))
		l_e.expansive = me.expansive
		l_e.playerhurt = me.playerhurt
		if (((me.style == "ship") or (me.style == "die_ship"))):
			l_e.depth = (me.depth - 10.0)
		l_i += 1.0
	if ((((me.style == "bulletminiboss1") or (me.style == "megashield")) or (me.style == "ship"))):
		Snd.play("explosion2_snd", false)
	else:
		Snd.play("explosion1_snd", false)
	if ((((me.style == "train") or (me.style == "train2")) or (me.style == "snaky"))):
		l_i = 0.0
		while (float(l_i) < float(G.instance_number("trail_obj"))):
			l_p = G.instance_find("trail_obj", l_i)
			if (G.eq(l_p.parent, me)):
				for _w119 in G.with_iter((l_p)):
					if _w119.destroyed or not _w119.gm_active:
						continue
					_w119.user_event(int(0.0))
			l_i += 1.0


func doAExplosionN_MISSILE(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_e_count = null
	var l_dist = null
	var l_dir = null
	var l_xx = null
	var l_yy = null
	var l_e = null
	var l_b = null
	var l_i = null
	var l_p = null
	l_e_count = argument0
	l_i = 0.0
	while (float(l_i) < float(l_e_count)):
		if ((((me.style == "bulletminiboss1") or (me.style == "megashield")) or (me.style == "ship"))):
			l_dist = G.irandom((200.0 / float(2.0)))
			l_dir = G.irandom((359.0 / float(2.0)))
		else:
			l_dist = (G.irandom((200.0 / float(2.0))) / float(2.0))
			l_dir = (G.irandom((359.0 / float(2.0))) / float(2.0))
		l_xx = min(float(max(float((G.lengthdir_x(l_dist, l_dir) + me.x)), float(0.0))), float(G.disp_W))
		l_yy = min(float(max(float((G.lengthdir_y(l_dist, l_dir) + me.y)), float(0.0))), float(G.disp_H))
		l_e = G.instance_create(l_xx, l_yy, "explosion")
		l_e.DELAY = (l_i / float(10.0))
		if ((me.style == "boss5")):
			l_e.depth = ((me.depth - 10.0))
		if ((((me.style == "bulletminiboss1") or (me.style == "megashield")) or (me.style == "ship"))):
			l_e.image_xscale = (l_e.image_xscale / float(2.0))
			l_e.image_yscale = (l_e.image_yscale / float(2.0))
		l_e.expansive = me.expansive
		l_e.playerhurt = me.playerhurt
		if (((me.style == "ship") or (me.style == "die_ship"))):
			l_e.depth = (me.depth - 10.0)
		l_b = G.instance_create(l_xx, l_yy, "enemybullet")
		l_b.style = "turtle_missile"
		l_b._speed = G.choose([(120.0 * 3.0), (100.0 * 3.0), (150.0 * 3.0), (200.0 * 3.0)])
		l_b.sprite_index = "turtlemissile_spr"
		l_i += 1.0
	if ((((me.style == "bulletminiboss1") or (me.style == "megashield")) or (me.style == "ship"))):
		Snd.play("explosion2_snd", false)
	else:
		Snd.play("explosion1_snd", false)
	if ((((me.style == "train") or (me.style == "train2")) or (me.style == "snaky"))):
		l_i = 0.0
		while (float(l_i) < float(G.instance_number("trail_obj"))):
			l_p = G.instance_find("trail_obj", l_i)
			if (G.eq(l_p.parent, me)):
				for _w120 in G.with_iter((l_p)):
					if _w120.destroyed or not _w120.gm_active:
						continue
					_w120.user_event(int(0.0))
			l_i += 1.0


func doAction(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	if ((argument1 == "main")):
		var _sw121 = (argument0)
		if G.eq(_sw121, 0.0):
			G.BOSSCHALLENGE = false
			G.room_goto("Intro")
		elif G.eq(_sw121, 1.0):
			S.LoadOptions(me)
			if ((not G.ARGENTRON)):
				G.room_goto("Options")
		elif G.eq(_sw121, 2.0):
			G.room_goto("Credits")
		elif G.eq(_sw121, 3.0):
			G.room_goto("Stats")
		elif G.eq(_sw121, 4.0):
			if (G.BOSSCHALLENGEMODE):
				G.BOSSCHALLENGE = true
				G.room_goto("ControllerSC")
		elif G.eq(_sw121, 5.0):
			S.SaveOptions(me)
			G.game_end()
	elif ((argument1 == "ingame")):
		var _sw122 = (argument0)
		if G.eq(_sw122, 0.0):
			if (G.pause):
				G.pause = false
				G.bg_hspeed[int(1.0)] = G.backgroundspeed
				G.bg_hspeed[int(2.0)] = G.backgroundspeed2
			elif (G.gameover):
				G.room_restart()
		elif G.eq(_sw122, 1.0):
			G.timeplayed += me.totalgametime
			G.Ttimestoped += G.timestoped
			G.fakepause = false
			G.room_goto("Splash")
	else:
		var _sw123 = (argument0)
		if G.eq(_sw123, 0.0):
			me.value = G.aset(me.value, argument0, S.switchValue(me, G.aget(me.value, argument0)))
			me.ctrlswitch = false
			G.audio_disabled = G.aget(me.value, 0.0)
			if ((G.audio_disabled == "OFF")):
				Snd.audio_master_gain(0.0)
			else:
				Snd.audio_master_gain(1.0)
		elif G.eq(_sw123, 1.0):
			me.value = G.aset(me.value, argument0, S.switchValue(me, G.aget(me.value, argument0)))
			me.ctrlswitch = false
			G.p1control = G.aget(me.value, 1.0)
		elif G.eq(_sw123, 2.0):
			if (((not G.joy0exists) and (not G.joy1exists))):
				me.value = G.aset(me.value, argument0, "NONE")
				me.ctrlswitch = false
				G.p2control = "NONE"
			else:
				me.value = G.aset(me.value, argument0, S.switchValue(me, G.aget(me.value, argument0)))
				me.ctrlswitch = false
				G.p2control = G.aget(me.value, 2.0)
		elif G.eq(_sw123, 3.0):
			S.SaveOptions(me)
			S.LoadOptions(me)
			G.fakepause = false
			G.room_goto("Splash")


func doMExplosion(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_yad = null
	var l_dist = null
	var l_dir = null
	var l_xx = null
	var l_yy = null
	var l_e = null
	l_yad = 0.0
	l_e = 0.0
	while (float(l_e) < float((G.disp_H / float(20.0)))):
		me.i = 0.0
		while (float(me.i) < 10.0):
			l_dist = G.irandom((200.0 / float(2.0)))
			l_dir = G.irandom((359.0 / float(2.0)))
			l_xx = min(float(max(float((G.lengthdir_x(l_dist, l_dir) + me.x)), float(0.0))), float(G.disp_W))
			l_yy = min(float(max(float((G.lengthdir_y(l_dist, l_dir) + me.y)), float(0.0))), float(G.disp_H))
			l_e = G.instance_create(l_xx, (l_yy + l_yad), "explosion")
			l_e.DELAY = (me.i / float(10.0))
			l_yad += 100.0
			if (G.eq(G.irandom(2.0), 0.0)):
				Snd.play("explosion2_snd", false)
			me.i += 1.0
		l_e = G.inst_num(l_e) + 1.0
	Snd.play("explosion1_snd", false)


func doMExplosion_MEGA(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_yad = null
	var l_scale = null
	var l_dist = null
	var l_dir = null
	var l_xx = null
	var l_yy = null
	var l_e = null
	l_yad = 0.0
	S.StartMEGAShake(me, 2.5)
	l_e = 0.0
	while (float(l_e) < float((G.disp_H / float(20.0)))):
		me.i = 0.0
		while (float(me.i) < 80.0):
			l_dist = G.irandom((1000.0 / float(2.0)))
			l_dir = G.irandom((459.0 / float(2.0)))
			l_xx = min(float(max(float((G.lengthdir_x(l_dist, l_dir) + me.x)), float(0.0))), float(G.disp_W))
			l_yy = min(float(max(float((G.lengthdir_y(l_dist, l_dir) + me.y)), float(0.0))), float(G.disp_H))
			l_e = G.instance_create(l_xx, l_yy, "explosion")
			l_e.expansive = true
			l_e.playerhurt = true
			l_e.DELAY = (me.i / float(10.0))
			l_scale = G.choose([1.0, 1.0, 1.0, 1.5, 2.0])
			l_scale *= 1.2
			l_e.image_xscale = l_scale
			l_e.image_yscale = l_scale
			if (G.eq(G.irandom(2.0), 0.0)):
				Snd.play("explosion2_snd", false)
			me.i += 1.0
		l_e = G.inst_num(l_e) + 1.0
	Snd.play("explodebig_snd", false)


func draw_electricity(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_xx = null
	var l_yy = null
	var l_last_x = null
	var l_last_y = null
	var l_amount = null
	var l_dir = null
	var l_old_colour = null
	l_old_colour = G.draw_color
	G.draw_set_color(argument4)
	l_xx = argument0
	l_yy = argument1
	l_last_x = argument0
	l_last_y = argument1
	l_dir = G.point_direction(l_xx, l_yy, argument2, argument3)
	for _r124 in range(int((((G.point_distance(l_xx, l_yy, argument2, argument3) / float(argument5))) + 5.0))):
		if G.eq(argument8, true):
			l_dir = G.point_direction(l_xx, l_yy, argument2, argument3)
		l_xx += (cos(deg_to_rad(l_dir)) * argument5)
		l_yy -= (sin(deg_to_rad(l_dir)) * argument5)
		l_amount = (argument6 - G.random(argument7))
		l_xx += (cos(deg_to_rad((l_dir - 90.0))) * l_amount)
		l_yy -= (sin(deg_to_rad((l_dir - 90.0))) * l_amount)
		G.draw_line(l_xx, l_yy, l_last_x, l_last_y)
		G.draw_set_alpha(0.2)
		G.draw_line_width(l_xx, l_yy, l_last_x, l_last_y, 4.0)
		G.draw_set_alpha(1.0)
		l_last_x = l_xx
		l_last_y = l_yy
	G.draw_set_color(l_old_colour)


func draw_sprite_blur(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	me.quality = 10.0
	me.dx = argument0
	me.dy = argument1
	me.sprite = argument2
	me.subimage = argument3
	me.radius = argument4
	me.xscale = argument5
	me.yscale = argument6
	me.rot = argument7
	me.alpha = argument8
	me.color = argument9
	me.dir = 0.0
	me.rad = 0.0
	for _r125 in range(int((me.radius * 2.0))):
		for _r126 in range(int(me.quality)):
			G.draw_sprite_ext(me.sprite, me.subimage, (me.dx + (me.rad * cos(((me.dir * PI) / float(180.0))))), (me.dy - (me.rad * sin(((me.dir * PI) / float(180.0))))), me.xscale, me.yscale, me.rot, me.color, ((1.0 / float(((me.quality * 2.0)))) * me.alpha))
			me.dir += (360.0 / float(me.quality))
		me.rad += 0.5


func enemiesTypeB(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_f = null
	var l_xx = null
	var l_yy = null
	var l_tmp = null
	var l_inc = null
	var l_sw = null
	var l_follow = null
	l_f = G.choose([0.0, 0.0, 1.0, 1.0, 2.0, 2.0, 3.0, 4.0])
	var _sw127 = (l_f)
	if G.eq(_sw127, 0.0):
		l_inc = 0.0
		l_xx = G.disp_W
		l_yy = G.irandom(G.disp_H)
		me.i = 0.0
		while (float(me.i) < 5.0):
			l_tmp = G.instance_create((l_xx + l_inc), l_yy, "enemy_obj")
			l_tmp.life = 3.0
			l_tmp.style = "seeker"
			l_inc += ((G.sprite_get_width("lolo") * 1.5))
			me.i += 1.0
	elif G.eq(_sw127, 1.0):
		l_inc = 0.0
		l_xx = G.disp_W
		l_yy = G.irandom(G.disp_H)
		me.i = 0.0
		while (float(me.i) < 3.0):
			l_tmp = G.instance_create((l_xx + l_inc), l_yy, "enemy_obj")
			l_tmp.life = 4.0
			l_tmp.style = "dumb"
			l_inc += ((G.sprite_get_width("lolo") * 3.0))
			me.i += 1.0
	elif G.eq(_sw127, 2.0):
		l_inc = 0.0
		l_sw = 1.0
		l_xx = G.disp_W
		l_yy = G.irandom(G.disp_H)
		me.i = 0.0
		while (float(me.i) < 6.0):
			l_sw = (l_sw * (-1.0))
			l_tmp = G.instance_create((l_xx + l_inc), l_yy, "enemy_obj")
			l_tmp.life = 1.0
			l_tmp.sw = l_sw
			l_tmp.style = "mover"
			l_inc += ((G.sprite_get_width("lolo") * 1.5))
			me.i += 1.0
	elif G.eq(_sw127, 3.0):
		if (G.eq(G.uniqueCount, 0.0)):
			G.uniqueCount = 1.0
			l_xx = G.disp_W
			l_yy = (G.disp_H / float(2.0))
			l_tmp = G.instance_create(l_xx, l_yy, "enemy_obj")
			l_follow = l_tmp
			l_tmp.life = 40.0
			l_tmp.style = "armor"
			l_tmp.sprite_index = "armor_spr"
			l_tmp.bigexplode = true
			l_tmp = G.instance_create(me.x, ((me.y + ((G.sprite_get_height("armor_spr") / float(2.0)))) + ((G.sprite_get_height("shield_spr") / float(2.0)))), "enemy_obj")
			l_tmp.visible = false
			l_tmp.nodamage = true
			l_tmp.shootdestroyer = true
			l_tmp.life = 1.0
			l_tmp.iniY = (-1.0)
			l_tmp.dir = (-1.0)
			l_tmp.endY = (-1.0)
			l_tmp.follow = l_follow
			l_tmp.shootdestroyer = true
			l_tmp.tentstyle = "R"
			l_tmp.style = "shield"
			l_tmp.tspeed = 40.0
			l_tmp.radius = (((G.sprite_get_height("armor_spr") / float(2.0))))
			l_tmp.sprite_index = "shield_spr"
			l_tmp.tentacleshoot = true
	elif G.eq(_sw127, 4.0):
		if (G.eq(G.irandom(1.0), 0.0)):
			l_inc = 0.0
			l_xx = G.disp_W
			l_yy = 0.0
			me.i = 0.0
			while (float(me.i) < 10.0):
				l_tmp = G.instance_create(l_xx, (l_yy + l_inc), "enemy_obj")
				l_tmp.life = 4.0
				l_tmp.style = "column"
				l_inc += ((G.sprite_get_height("lolo") * 3.0))
				me.i += 1.0


func enemiesTypeC(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	pass


func enemiesTypeD(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	pass


func enemiesTypeE(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	pass


func enemyShoot(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_b = null
	var l_snd = null
	var l_a = null
	var l_cosa = null
	var l_sina = null
	var l_b_x = null
	var l_xx = null
	var l_yy = null
	var l_DX = null
	var l_DY = null
	var l_Len = null
	var l_Angle = null
	var l_e = null
	var l_sc = null
	var l_tmp = null
	var _sw128 = (me.style)
	if (typeof(_sw128) == TYPE_STRING and _sw128 == "boss5"):
		if ((me.special_attack or (float(me.bombcount) < 3.0))):
			if (me.special2):
				l_b = G.instance_create(me.x, (me.y - ((me.sprite_height / float(2.0)))), "enemybullet")
				l_b.sprite_index = "boss5_cannon2_spr"
				l_b.style = "bullet2boss5"
				l_b.image_speed = 0.2
				l_b.dir = "up"
				l_b = G.instance_create(me.x, (me.y + ((me.sprite_height / float(2.0)))), "enemybullet")
				l_b.sprite_index = "boss5_cannon2_spr"
				l_b.style = "bullet2boss5"
				l_b.image_speed = 0.2
				l_b.dir = "down"
				if (((float(me.timer) <= 5.0) and (float(me.timer) > 3.0))):
					l_b = G.instance_create(me.rad_x1, G.disp_H, "enemybullet")
					l_b.sprite_index = "boss5_cannon2_spr"
					l_b.style = "bullet2boss5"
					l_b.image_speed = 0.2
					l_b.dir = "up"
					if ((not me.audio1)):
						me.audio1 = true
						l_snd = Snd.play("boss5_shoot_snd", false)
						if ((not G.eq(G.time, G.timeT))):
							Snd.audio_sound_pitch(l_snd, 0.4)
				if ((float(me.timer) <= 3.0)):
					l_b = G.instance_create(me.rad_x2, 0.0, "enemybullet")
					l_b.sprite_index = "boss5_cannon2_spr"
					l_b.style = "bullet2boss5"
					l_b.image_speed = 0.2
					l_b.dir = "down"
					if ((not me.audio2)):
						me.audio2 = true
						l_snd = Snd.play("boss5_shoot_snd", false)
						if ((not G.eq(G.time, G.timeT))):
							Snd.audio_sound_pitch(l_snd, 0.4)
			else:
				if (((not me.special_attack) or (float(me.boss5_timer) <= 0.0))):
					l_b = G.instance_create((me.x - 134.0), (me.y - ((-83.0))), "enemy_obj")
					l_b.style = "bulletboss5"
					l_b.fakebullet = true
					l_b.life = 1.0
					l_b.sprite_index = "boss5_bombullet_spr"
					l_b.image_xscale = 3.0
					l_b.image_yscale = 3.0
					l_b.image_speed = 0.1
					l_b.depth = (me.depth - 1.0)
				if (me.special_attack):
					if ((not Snd.audio_is_playing("boss5_wind_snd"))):
						l_snd = Snd.play("boss5_wind_snd", false)
						if ((not G.eq(G.time, G.timeT))):
							Snd.audio_sound_pitch(l_snd, 0.4)
					S.createStars(me, 10.0, (-1.0))
		else:
			var _sw129 = (me.point)
			if G.eq(_sw129, 1.0):
				l_b = G.instance_create((me.x - 195.0), (me.y - 19.0), "enemybullet")
				l_b.sprite_index = "boss5_cannon_spr"
				l_b.style = "bulletboss5"
				l_b.image_speed = 0.2
				l_b.image_xscale = 2.0
				l_b.image_yscale = 2.0
				l_b.y_amount = 4.5
				l_b.move_y = (-1.0)
				l_b.depth = (me.depth - 1.0)
				l_b = G.instance_create((me.x - 44.0), (me.y - 19.0), "enemybullet")
				l_b.sprite_index = "boss5_cannon_spr"
				l_b.style = "bulletboss5"
				l_b.image_speed = 0.2
				l_b.image_xscale = 2.0
				l_b.image_yscale = 2.0
				l_b.y_amount = 4.5
				l_b.move_y = 1.0
				l_b.depth = (me.depth - 1.0)
			elif G.eq(_sw129, 2.0):
				l_b = G.instance_create((me.x - 153.0), (me.y - ((-26.0))), "enemybullet")
				l_b.sprite_index = "boss5_cannon_spr"
				l_b.style = "bulletboss5"
				l_b.image_speed = 0.2
				l_b.y_amount = 3.5
				l_b.move_y = (-1.0)
				l_b.depth = (me.depth - 1.0)
				l_b = G.instance_create((me.x - 107.0), (me.y - ((-26.0))), "enemybullet")
				l_b.sprite_index = "boss5_cannon_spr"
				l_b.style = "bulletboss5"
				l_b.image_speed = 0.2
				l_b.y_amount = 3.5
				l_b.move_y = 1.0
				l_b.depth = (me.depth - 1.0)
			elif G.eq(_sw129, 3.0):
				l_b = G.instance_create((me.x - ((-184.0))), (me.y - 113.0), "enemybullet")
				l_b.sprite_index = "boss5_bullet_spr"
				l_b.style = "bulletboss5"
				l_b.image_speed = 0.2
				l_b.y_amount = 1.5
				l_b.move_y = (-1.0)
				l_b.depth = (me.depth - 1.0)
				l_b = G.instance_create((me.x - ((-213.0))), (me.y - 81.0), "enemybullet")
				l_b.sprite_index = "boss5_bullet_spr"
				l_b.style = "bulletboss5"
				l_b.image_speed = 0.2
				l_b.y_amount = 0.0
				l_b.move_y = 0.0
				l_b.depth = (me.depth - 1.0)
				l_b = G.instance_create((me.x - ((-186.0))), (me.y - 40.0), "enemybullet")
				l_b.sprite_index = "boss5_bullet_spr"
				l_b.style = "bulletboss5"
				l_b.image_speed = 0.2
				l_b.y_amount = 2.5
				l_b.move_y = 1.0
				l_b.depth = (me.depth - 1.0)
	elif (typeof(_sw128) == TYPE_STRING and _sw128 == "miniboss5"):
		if (me.special_attack):
			l_b = G.instance_create((me.x + 8.0), ((me.y + 32.0) + 16.0), "enemybullet")
			l_b.style = "bulletminiboss5"
			l_b.go_str = true
			l_b.sprite_index = "bulletmini5_spr"
			l_b.image_speed = 0.0
			l_b.image_angle = 90.0
		else:
			l_b = G.instance_create(((me.x - 32.0) - 16.0), (me.y + 8.0), "enemybullet")
			l_b.style = "bulletminiboss5"
			l_b.go_str = false
			l_b.sprite_index = "bulletmini5_spr"
			l_b.image_speed = 0.0
		l_snd = Snd.play("monkeyshoot_snd", false)
		if ((not G.eq(G.time, G.timeT))):
			Snd.audio_sound_pitch(l_snd, 0.4)
		me.shootspark = true
	elif (typeof(_sw128) == TYPE_STRING and _sw128 == "boss4"):
		if (me.flag):
			if (G.eq(me.count, 5.0)):
				me.i = 0.0
				while (float(me.i) < 5.0):
					l_b = G.instance_create(G.irandom((G.disp_W / float(2.0))), 0.0, "enemybullet")
					l_b.style = "bulletminiboss2"
					l_b.go_str = true
					l_b.sprite_index = "big_bullet_2_spr"
					l_b.image_speed = 0.1
					l_b.image_angle = 90.0
					me.i += 1.0
			else:
				l_a = (((-10.0) * PI) / float(180.0))
				l_cosa = cos(l_a)
				l_sina = sin(l_a)
				l_b_x = (me.x - G.sprite_get_width("boss4sword_spr"))
				l_xx = ((l_b_x * l_cosa) - (me.y * l_sina))
				l_yy = ((l_b_x * l_sina) + (me.y * l_cosa))
				l_b = G.instance_create(l_b_x, (l_yy + ((G.sprite_get_width("big_bullet_2_spr") / float(2.0)))), "enemybullet")
				l_b.sprite_index = "big_bullet_2_spr"
				l_b.image_speed = 0.1
				l_b.style = "boss4up"
				l_b.follow = false
				l_snd = Snd.play("birdshoot_snd", false)
				if ((not G.eq(G.time, G.timeT))):
					Snd.audio_sound_pitch(l_snd, 0.4)
		elif ((float(me.bombcount) < 3.0)):
			me.bombcount += 1.0
			l_b = G.instance_create((me.x - G.sprite_get_width("boss4sword_spr")), me.y, "enemy_obj")
			l_b.style = "bulletminiboss1"
			l_b.fakebullet = true
			l_b.life = 1.0
			l_b.sprite_index = "other_bullet2_spr"
			l_b.image_xscale = 2.0
			l_b.image_yscale = 2.0
			l_b.image_speed = 0.1
	elif (typeof(_sw128) == TYPE_STRING and _sw128 == "littleshield"):
		l_b = G.instance_create(me.x, me.y, "enemybullet")
		l_b.sprite_index = "dumb_bullet_spr"
		l_b.image_speed = 1.0
		l_b.style = "dumb"
		l_b.follow = false
		l_b.speed = 4.0
		l_b.direction = G.irandom(360.0)
	elif (typeof(_sw128) == TYPE_STRING and _sw128 == "boss3"):
		l_b = G.instance_create(me.x, me.y, "enemybullet")
		l_b.style = "bulletboss3"
		l_b.go_str = true
		l_b.sprite_index = "enemybullet22_spr"
		l_b.image_xscale = 1.5
		l_b.image_yscale = 1.5
		l_b.image_speed = 0.4
		if ((float(me.delaysound) <= 0.0)):
			l_a = Snd.play("boss3_shoot2", false)
			if ((not G.eq(G.time, G.timeT))):
				Snd.audio_sound_pitch(l_a, 0.5)
			me.delaysound = 0.2
	elif (typeof(_sw128) == TYPE_STRING and _sw128 == "boss2"):
		l_b = G.instance_create(me.x, me.y, "enemybullet")
		l_b.sprite_index = "big_bullet_spr"
		l_b.image_speed = 1.0
		l_b.style = "dumb"
	elif (typeof(_sw128) == TYPE_STRING and _sw128 == "shield"):
		l_b = G.instance_create(me.x, me.y, "enemybullet")
		l_b.sprite_index = "dumb_bullet3_spr"
		l_b.image_speed = 1.0
		l_b.style = "dumb"
	elif (typeof(_sw128) == TYPE_STRING and _sw128 == "tentacle"):
		l_b = G.instance_create(me.x, me.y, "enemybullet")
		l_b.sprite_index = "other_bullet_spr"
		l_b.image_speed = 0.2
		l_b.style = "dumb"
	elif (typeof(_sw128) == TYPE_STRING and _sw128 == "snaky"):
		l_b = G.instance_create(me.x, me.y, "enemybullet")
		l_b.sprite_index = "dumb_bullet4_spr"
		l_b.image_speed = 1.0
		l_b.style = "dumb"
	elif (typeof(_sw128) == TYPE_STRING and _sw128 == "turtle_cannon"):
		l_DX = (G.sprite_get_width("turtle_cannon") - 96.0)
		l_DY = 32.0
		l_Len = G.point_distance(96.0, 32.0, l_DX, l_DY)
		l_Angle = G.point_direction(96.0, 32.0, l_DX, l_DY)
		l_xx = (me.x + G.lengthdir_x(l_Len, (l_Angle + me.image_angle)))
		l_yy = (((me.y + G.lengthdir_y(l_Len, (l_Angle + me.image_angle)))) - 30.0)
		l_b = G.instance_create(l_xx, l_yy, "enemybullet")
		l_b.sprite_index = "turtle_bullet_spr"
		l_b.image_speed = 1.0
		l_b.direction = me.image_angle
		l_b._speed = (-4.0)
		l_b.speed = l_b._speed
		l_b.style = me.style
		l_e = G.instance_create((l_xx - 10.0), l_yy, "explosion_obj")
		l_e.sprite_index = "shoot_ball_spr"
		l_e.depth = (-9999.0)
	elif (typeof(_sw128) == TYPE_STRING and _sw128 == "snakeboss"):
		l_b = G.instance_create(me.x, me.y, "enemy_obj")
		l_b.style = "bulletminiboss1"
		l_b.fakebullet = true
		l_b.life = 2.0
		l_b.sprite_index = "snake_bullet_spr"
		l_b.image_xscale = 3.0
		l_b.image_yscale = 3.0
		l_b.image_speed = 0.1
		l_b.rotate = true
	elif (typeof(_sw128) == TYPE_STRING and _sw128 == "dumb") or (typeof(_sw128) == TYPE_STRING and _sw128 == "column"):
		l_b = G.instance_create(me.x, me.y, "enemybullet")
		l_b.sprite_index = "dumb_bullet_spr"
		l_b.image_speed = 1.0
		l_b.style = me.style
	elif (typeof(_sw128) == TYPE_STRING and _sw128 == "seeker"):
		l_b = G.instance_create(me.x, me.y, "enemybullet")
		l_b.sprite_index = "dumb_bullet2_spr"
		l_b.image_speed = 1.0
		l_b.style = me.style
	elif (typeof(_sw128) == TYPE_STRING and _sw128 == "miniboss3"):
		if ((float(me.bombcount) < 6.0)):
			me.bombcount += 1.0
			l_b = G.instance_create((me.x - me.sprite_width), me.y, "enemy_obj")
			l_b.style = "bulletminiboss3"
			l_b.fakebullet = true
			l_b.life = 1.0
			l_b.nodamage = true
			l_b.sprite_index = "bombullet_spr"
			l_b.image_speed = 0.1
			l_b.image_xscale = 2.0
			l_b.image_yscale = 2.0
			l_b.image_speed = 0.1
			if (G.eq(me.bombcount, 6.0)):
				me.timer = 3.0
		else:
			l_b = G.instance_create((me.x - me.sprite_width), me.y, "enemybullet")
			l_b.sprite_index = "cannon_spr"
			l_b.style = "bulletminiboss3"
			l_b.image_speed = 0.2
	elif (typeof(_sw128) == TYPE_STRING and _sw128 == "miniboss2"):
		l_b = G.instance_create(G.irandom((G.disp_W / float(2.0))), 0.0, "enemybullet")
		l_sc = G.irandom(3.0)
		l_b.style = "bulletminiboss2"
		l_b.go_str = true
		l_b.sprite_index = "enemybullet2_spr"
		l_b.image_speed = 0.4
		l_b.image_xscale = (2.0 + l_sc)
		l_b.image_yscale = (2.0 + l_sc)
		l_b.image_angle = 90.0
		if (((float(me.life) <= 100.0) and G.eq(G.irandom(10.0), 0.0))):
			l_b = G.instance_create(me.x, me.y, "enemybullet")
			l_b.sprite_index = "big_bullet_spr"
			l_b.image_speed = 1.0
			l_b.style = "dumb"
	elif (typeof(_sw128) == TYPE_STRING and _sw128 == "metaenemy"):
		if ((float(me.shootdelay) <= 0.0)):
			if (G.eq(me.shoot_kind, 0.0)):
				me.shootdelay = 0.15
				l_tmp = G.instance_create(me.x, me.y, "enemy_obj")
				l_tmp.life = 1.5
				l_tmp.style = "fly2"
				l_tmp.dir = G.choose([1.0, (-1.0)])
				l_tmp.sprite_index = "fly2_spr"
				l_tmp.image_speed = 0.4
			else:
				l_b = G.instance_create(me.x, (me.y + 64.0), "enemy_obj")
				l_b.style = "metabulet1"
				l_b.fakebullet = true
				l_b.life = 1.0
				l_b.sprite_index = "metabullet_spr"
				l_b.image_speed = 0.1
	elif (typeof(_sw128) == TYPE_STRING and _sw128 == "miniboss4"):
		l_b = G.instance_create(me.x, me.y, "enemy_obj")
		l_b.style = "bulletminiboss1"
		l_b.fakebullet = true
		l_b.life = 2.0
		l_b.sprite_index = "life_bullet_spr"
		l_b.image_xscale = 2.0
		l_b.image_yscale = 2.0
		l_b.image_speed = 0.1
		l_b = G.instance_create(me.x, me.y, "enemybullet")
		l_b.sprite_index = "other_bullet2_spr"
		l_b.image_speed = 0.2
		l_b.style = "dumb"
		l_b.rotate = false
	elif (typeof(_sw128) == TYPE_STRING and _sw128 == "miniboss1"):
		l_b = G.instance_create(me.x, me.y, "enemy_obj")
		l_b.style = "bulletminiboss1"
		l_b.fakebullet = true
		l_b.life = 2.0
		l_b.sprite_index = "enemybullet1_spr"
		l_b.image_xscale = 2.0
		l_b.image_yscale = 2.0
		l_b.image_speed = 0.1
	elif (typeof(_sw128) == TYPE_STRING and _sw128 == "boss1"):
		l_b = G.instance_create((me.x - 62.0), (me.y - ((-20.0))), "enemy_obj")
		l_b.style = "bulletminiboss1"
		l_b.fakebullet = true
		l_b.life = 2.0
		l_b.sprite_index = "enemybullet1_spr"
		l_b.image_xscale = 2.0
		l_b.image_yscale = 2.0
		l_b.image_speed = 0.1
		l_b.depth = (me.depth - 1.0)


func explodeAndDie(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	if ((((me.style == "wall") or (me.style == "metaenemy")) or me.boss)):
		S.doMExplosion(me)
	elif ((me.style == "flying_nuke")):
		S.doMExplosion_MEGA(me)
	else:
		S.doAExplosion(me)
	me.instance_destroy()


func fall(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	me.alive = false
	if ((not me.boss)):
		me.life = 2.0
		me.count = 1.5
		if ((me.style == "mover")):
			Snd.play("fallout_snd", false)
		else:
			Snd.play("fall_snd", false)


func getCtrl(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	if (G.fakepause):
		return false
	if (me.movementlock):
		return false
	if Net.in_game:
		return Net.ctrl(argument0, argument1)
	if (G.ARGENTRON):
		if (G.eq(argument0, 1.0)):
			var _sw130 = (argument1)
			if (typeof(_sw130) == TYPE_STRING and _sw130 == "enter"):
				if ((((((((G.keyboard_check(KEY_KP_1) or G.keyboard_check(G.ord("1"))) or G.keyboard_check(G.ord("F"))) or G.keyboard_check(G.ord("G"))) or G.keyboard_check(G.ord("H"))) or G.keyboard_check(G.ord("C"))) or G.keyboard_check(G.ord("V"))) or G.keyboard_check(G.ord("B")))):
					return true
				else:
					return false
			elif (typeof(_sw130) == TYPE_STRING and _sw130 == "fire"):
				if (G.keyboard_check(G.ord("F"))):
					return true
				else:
					return false
			elif (typeof(_sw130) == TYPE_STRING and _sw130 == "time"):
				if (G.keyboard_check(G.ord("G"))):
					return true
				else:
					return false
			elif (typeof(_sw130) == TYPE_STRING and _sw130 == "left"):
				if (G.keyboard_check(G.ord("A"))):
					return true
				else:
					return false
			elif (typeof(_sw130) == TYPE_STRING and _sw130 == "right"):
				if (G.keyboard_check(G.ord("D"))):
					return true
				else:
					return false
			elif (typeof(_sw130) == TYPE_STRING and _sw130 == "up"):
				if (G.keyboard_check(G.ord("W"))):
					return true
				else:
					return false
			elif (typeof(_sw130) == TYPE_STRING and _sw130 == "down"):
				if (G.keyboard_check(G.ord("S"))):
					return true
				else:
					return false
		else:
			var _sw131 = (argument1)
			if (typeof(_sw131) == TYPE_STRING and _sw131 == "enter"):
				if ((((((((G.keyboard_check(KEY_KP_2) or G.keyboard_check(G.ord("2"))) or G.keyboard_check(G.ord("I"))) or G.keyboard_check(G.ord("O"))) or G.keyboard_check(G.ord("P"))) or G.keyboard_check(G.ord("J"))) or G.keyboard_check(G.ord("K"))) or G.keyboard_check(G.ord("L")))):
					return true
				else:
					return false
			elif (typeof(_sw131) == TYPE_STRING and _sw131 == "fire"):
				if (G.keyboard_check(G.ord("I"))):
					return true
				else:
					return false
			elif (typeof(_sw131) == TYPE_STRING and _sw131 == "time"):
				if (G.keyboard_check(G.ord("O"))):
					return true
				else:
					return false
			elif (typeof(_sw131) == TYPE_STRING and _sw131 == "left"):
				if (G.keyboard_check(KEY_LEFT)):
					return true
				else:
					return false
			elif (typeof(_sw131) == TYPE_STRING and _sw131 == "right"):
				if (G.keyboard_check(KEY_RIGHT)):
					return true
				else:
					return false
			elif (typeof(_sw131) == TYPE_STRING and _sw131 == "up"):
				if (G.keyboard_check(KEY_UP)):
					return true
				else:
					return false
			elif (typeof(_sw131) == TYPE_STRING and _sw131 == "down"):
				if (G.keyboard_check(KEY_DOWN)):
					return true
				else:
					return false
	else:
		if ((argument2 == "joy")):
			if ((G.eq(argument0, 1.0) and (not G.joy0exists))):
				return false
			if ((G.eq(argument0, 2.0) and (not G.joy1exists))):
				return false
		if ((argument2 == "joy")):
			var _sw132 = (argument1)
			if (typeof(_sw132) == TYPE_STRING and _sw132 == "enter"):
				if ((S.GamePadBTN_1(me, argument0) or S.GamePadBTN_2(me, argument0))):
					return true
				else:
					return false
			elif (typeof(_sw132) == TYPE_STRING and _sw132 == "fire"):
				if (S.GamePadBTN_1(me, argument0)):
					return true
				else:
					return false
			elif (typeof(_sw132) == TYPE_STRING and _sw132 == "time"):
				if (S.GamePadBTN_2(me, argument0)):
					return true
				else:
					return false
			elif (typeof(_sw132) == TYPE_STRING and _sw132 == "left"):
				if (S.GamePadLeft(me, argument0)):
					return true
				else:
					return false
			elif (typeof(_sw132) == TYPE_STRING and _sw132 == "right"):
				if (S.GamePadRight(me, argument0)):
					return true
				else:
					return false
			elif (typeof(_sw132) == TYPE_STRING and _sw132 == "up"):
				if (S.GamePadUp(me, argument0)):
					return true
				else:
					return false
			elif (typeof(_sw132) == TYPE_STRING and _sw132 == "down"):
				if (S.GamePadDown(me, argument0)):
					return true
				else:
					return false
		elif ((argument2 == "key")):
			var _sw133 = (argument1)
			if (typeof(_sw133) == TYPE_STRING and _sw133 == "enter"):
				if ((((G.keyboard_check(G.ord("Z")) or G.keyboard_check(G.ord("X"))) or G.keyboard_check(KEY_ENTER)) or G.keyboard_check(KEY_SPACE))):
					return true
				else:
					return false
			elif (typeof(_sw133) == TYPE_STRING and _sw133 == "fire"):
				if (G.keyboard_check(G.ord("Z"))):
					return true
				else:
					return false
			elif (typeof(_sw133) == TYPE_STRING and _sw133 == "time"):
				if (G.keyboard_check(G.ord("X"))):
					return true
				else:
					return false
			elif (typeof(_sw133) == TYPE_STRING and _sw133 == "left"):
				if (G.keyboard_check(KEY_LEFT)):
					return true
				else:
					return false
			elif (typeof(_sw133) == TYPE_STRING and _sw133 == "right"):
				if (G.keyboard_check(KEY_RIGHT)):
					return true
				else:
					return false
			elif (typeof(_sw133) == TYPE_STRING and _sw133 == "up"):
				if (G.keyboard_check(KEY_UP)):
					return true
				else:
					return false
			elif (typeof(_sw133) == TYPE_STRING and _sw133 == "down"):
				if (G.keyboard_check(KEY_DOWN)):
					return true
				else:
					return false


func getGUN(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_inst = null
	var l_item = null
	var l_p = null
	l_inst = argument0
	l_item = argument1
	if ((float(l_inst.shielded) > 0.0)):
		l_inst.prev_gun = l_item
		me.active = false
		return 0.0
	if ((l_inst.gun == "jedi")):
		me.i = 0.0
		while (float(me.i) < float(G.instance_number("jedi"))):
			l_p = G.instance_find("jedi", me.i)
			if (G.eq(l_inst.v_name, l_p.parent)):
				l_inst.sword = null
				for _w134 in G.with_iter((l_p)):
					if _w134.destroyed or not _w134.gm_active:
						continue
					_w134.instance_destroy()
			me.i += 1.0
	if ((l_item == "jedi")):
		l_inst.shootspark = false
		l_inst.shootspark_C = 0.0
		for _w135 in G.with_iter((l_inst)):
			if _w135.destroyed or not _w135.gm_active:
				continue
			_w135.user_event(int(12.0))
	l_inst.permashoot = 0.0
	l_inst.gun = l_item
	l_inst.jedishoot = false
	l_inst.jedirelease = false
	l_inst.shootdelay = 0.0


func getJoyCount(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	G.joy0exists = G.joystick_exists(1.0)
	G.joy1exists = G.joystick_exists(2.0)
	if ((not G.joy0exists)):
		G.joy0exists = G.gamepad_is_connected(0.0)
		if (G.joy0exists):
			G.joy0xbox = true
	elif (G.gamepad_is_connected(0.0)):
		G.joy0xbox = true
	if ((not G.joy1exists)):
		G.joy1exists = G.gamepad_is_connected(1.0)
		if (G.joy1exists):
			G.joy1xbox = true
	elif (G.gamepad_is_connected(1.0)):
		G.joy1xbox = true


func getLevelDuration(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_b_color = null
	G.bg_visible[int(2.0)] = true
	G.bg_alpha[int(1.0)] = 1.0
	G.bg_foreground[int(1.0)] = false
	var _sw136 = (G.level)
	if G.eq(_sw136, 1.0):
		l_b_color = G.make_color_rgb(8.0, 1.0, 14.0)
		G.bg_alpha[int(1.0)] = 0.3
		G.bg_foreground[int(1.0)] = true
		G.bg_index[int(1.0)] = "background4"
	elif G.eq(_sw136, 2.0):
		l_b_color = G.make_color_rgb(3.0, 11.0, 30.0)
		G.bg_index[int(1.0)] = "background0"
		G.bg_visible[int(2.0)] = false
	elif G.eq(_sw136, 3.0):
		l_b_color = G.make_color_rgb(3.0, 11.0, 30.0)
		G.bg_index[int(1.0)] = "background0"
	elif G.eq(_sw136, 4.0):
		l_b_color = G.make_color_rgb(1.0, 5.0, 9.0)
		G.bg_index[int(1.0)] = "background0"
	elif G.eq(_sw136, 5.0) or G.eq(_sw136, 6.0):
		l_b_color = G.make_color_rgb(24.0, 0.0, 9.0)
		G.bg_index[int(1.0)] = "background0"
	G.background_color = l_b_color
	var _sw137 = (G.level)
	var _ci138 = -1
	if G.eq(_sw137, 1.0):
		_ci138 = 0
	elif G.eq(_sw137, 2.0):
		_ci138 = 1
	elif G.eq(_sw137, 3.0):
		_ci138 = 2
	elif G.eq(_sw137, 4.0):
		_ci138 = 3
	elif G.eq(_sw137, 5.0):
		_ci138 = 4
	elif G.eq(_sw137, 6.0):
		_ci138 = 5
	while _ci138 >= 0:
		if _ci138 <= 0:
			if (G.BOSSCHALLENGE):
				return 1.0
			elif (G.GODMODE):
				return 30.0
			else:
				return (1.5 * 60.0)
		if _ci138 <= 1:
			G.map = G.aset(G.map, 2.0, 2.0)
			if (G.BOSSCHALLENGE):
				return 1.0
			elif (G.GODMODE):
				return 30.0
			else:
				return (((2.5 * 60.0)) + G.delayEnemyTOTAL)
		if _ci138 <= 2:
			G.map = G.aset(G.map, 4.0, 2.0)
			if (G.BOSSCHALLENGE):
				return 1.0
			elif (G.GODMODE):
				return 30.0
			else:
				return (((2.5 * 60.0)) + G.delayEnemyTOTAL)
		if _ci138 <= 3:
			G.map = G.aset(G.map, 6.0, 2.0)
			if (G.BOSSCHALLENGE):
				return 1.0
			elif (G.GODMODE):
				return 30.0
			else:
				return (((3.5 * 60.0)) + G.delayEnemyTOTAL)
		if _ci138 <= 4:
			G.map = G.aset(G.map, 8.0, 2.0)
			if (G.BOSSCHALLENGE):
				return 1.0
			elif (G.GODMODE):
				return 30.0
			else:
				return (((3.5 * 60.0)) + G.delayEnemyTOTAL)
		if _ci138 <= 5:
			G.map = G.aset(G.map, 8.0, 2.0)
			if (G.BOSSCHALLENGE):
				return 1.0
			elif (G.GODMODE):
				return 30.0
			else:
				return (80.0 * 60.0)
		break


func getShortName(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var _sw139 = (argument0)
	if (typeof(_sw139) == TYPE_STRING and _sw139 == "basic"):
		return "A"
	elif (typeof(_sw139) == TYPE_STRING and _sw139 == "jedi"):
		return "J"
	elif (typeof(_sw139) == TYPE_STRING and _sw139 == "granade"):
		return "G"
	elif (typeof(_sw139) == TYPE_STRING and _sw139 == "machinegun"):
		return "F"
	elif (typeof(_sw139) == TYPE_STRING and _sw139 == "missile"):
		return "M"
	elif (typeof(_sw139) == TYPE_STRING and _sw139 == "home"):
		return "S"
	elif (typeof(_sw139) == TYPE_STRING and _sw139 == "multi"):
		return "X"
	elif (typeof(_sw139) == TYPE_STRING and _sw139 == "deathray"):
		return "R"
	elif (typeof(_sw139) == TYPE_STRING and _sw139 == "bow"):
		return "B"
	elif (typeof(_sw139) == TYPE_STRING and _sw139 == "fist"):
		return "P"
	elif (typeof(_sw139) == TYPE_STRING and _sw139 == "disc"):
		return "D"
	elif (typeof(_sw139) == TYPE_STRING and _sw139 == ""):
		return ""


func gradually_turn(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_objToTurn = null
	var l_target_x = null
	var l_target_y = null
	var l_turnSpeed = null
	var l_accuracy = null
	var l_targetDir = null
	var l_facingDir = null
	var l_facingMinusTarget = null
	var l_angleDiff = null
	var l_leastAccurateAim = null
	l_objToTurn = argument0
	l_target_x = argument1
	l_target_y = argument2
	l_turnSpeed = (argument3 / float(100000.0))
	l_accuracy = clampf(argument4, 0.05, 0.95)
	if ((not G.instance_exists(l_objToTurn))):
		return (-1.0)
	if ((not G.instance_exists(me.target))):
		return (-1.0)
	l_accuracy = absf((l_accuracy - 1.0))
	l_targetDir = G.point_direction(l_objToTurn.x, l_objToTurn.y, l_target_x, l_target_y)
	l_facingDir = l_objToTurn.direction
	l_facingMinusTarget = (l_facingDir - l_targetDir)
	l_angleDiff = l_facingMinusTarget
	if ((float(absf(l_facingMinusTarget)) > 180.0)):
		if ((float(l_facingDir) > float(l_targetDir))):
			l_angleDiff = ((-1.0) * ((((360.0 - l_facingDir)) + l_targetDir)))
		else:
			l_angleDiff = (((360.0 - l_targetDir)) + l_facingDir)
	l_leastAccurateAim = 30.0
	if ((float(l_angleDiff) > float((l_leastAccurateAim * l_accuracy)))):
		l_objToTurn.direction -= (l_turnSpeed * G.delta_time)
	elif ((float(l_angleDiff) < float((l_leastAccurateAim * l_accuracy)))):
		l_objToTurn.direction += (l_turnSpeed * G.delta_time)


func gunSelect(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_i = null
	while (true):
		l_i = G.irandom(10.0)
		if (G.eq(l_i, 0.0)):
			G.lastWeapon = G.choose([0.0, G.lastWeapon])
		if ((not G.eq(l_i, G.lastWeapon))):
			G.lastWeapon = l_i
			break
	var _sw140 = (l_i)
	if G.eq(_sw140, 0.0):
		return "basic"
	elif G.eq(_sw140, 1.0):
		return "missile"
	elif G.eq(_sw140, 2.0):
		return "home"
	elif G.eq(_sw140, 3.0):
		return "multi"
	elif G.eq(_sw140, 4.0):
		return "deathray"
	elif G.eq(_sw140, 5.0):
		return "jedi"
	elif G.eq(_sw140, 6.0):
		return "granade"
	elif G.eq(_sw140, 7.0):
		return "machinegun"
	elif G.eq(_sw140, 8.0):
		return "bow"
	elif G.eq(_sw140, 9.0):
		return "fist"
	elif G.eq(_sw140, 10.0):
		return "disc"


func handleBoss(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var _sw141 = (G.level)
	if G.eq(_sw141, 1.0):
		pass
	elif G.eq(_sw141, 2.0):
		pass
	elif G.eq(_sw141, 3.0):
		pass
	elif G.eq(_sw141, 4.0):
		pass
	elif G.eq(_sw141, 5.0):
		pass


func handleminiBoss(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var _sw142 = (G.level)
	if G.eq(_sw142, 1.0):
		pass
	elif G.eq(_sw142, 2.0):
		pass
	elif G.eq(_sw142, 3.0):
		pass
	elif G.eq(_sw142, 4.0):
		pass
	elif G.eq(_sw142, 5.0):
		pass


func initGhost(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	me.ghost_ini_x = me.x
	me.ghost_ini_y = me.y
	me.ghost_delay_total = 0.01
	me.ghost_delay = 0.0
	me.spr_trail_total = 50.0
	me.i = 0.0
	while (float(me.i) < float(me.spr_trail_total)):
		me.spr_trail_x = G.aset(me.spr_trail_x, me.i, me.x)
		me.spr_trail_y = G.aset(me.spr_trail_y, me.i, me.y)
		me.i += 1.0
	me.spr_trail_num = 0.0


func levelController(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_pla = null
	var l_en = null
	var l_v = null
	if (((not G.bossTime) and (not G.minibossTime))):
		if ((float(G.delayEnemy) > 0.0)):
			G.delayEnemy -= (1.0 / float(G.room_speed))
			if ((float(G.delayEnemy) <= 0.0)):
				G.delayEnemy = 0.0
		if ((float(me.timeout) <= 0.0)):
			if ((float(me.timeoutT) > 1.5)):
				me.timeoutT = (me.timeoutT - 0.5)
			else:
				me.timeoutT = 1.5
			me.timeout = me.timeoutT
			S.spawnEnemies(me)
		elif (G.eq(G.time, G.timeT)):
			me.timeout -= (1.0 / float(G.room_speed))
		else:
			me.timeout -= (0.4 / float(G.room_speed))
		if ((not G.showEnemyAnim)):
			var _sw143 = (G.level)
			if G.eq(_sw143, 1.0):
				l_pla = 900.0
			elif G.eq(_sw143, 2.0):
				l_pla = 800.0
			elif G.eq(_sw143, 3.0):
				l_pla = 700.0
			elif G.eq(_sw143, 4.0):
				l_pla = 800.0
			elif G.eq(_sw143, 5.0):
				l_pla = 650.0
			elif G.eq(_sw143, 6.0):
				l_pla = 650.0
			l_pla += 200.0
			if (G.eq(G.irandom(l_pla), 0.0)):
				S.spawnPlanet(me)
		if ((not G.showEnemyAnim)):
			var _sw144 = (G.level)
			if G.eq(_sw144, 1.0) or G.eq(_sw144, 2.0) or G.eq(_sw144, 3.0):
				l_en = 900.0
			elif G.eq(_sw144, 4.0):
				l_en = 500.0
			elif G.eq(_sw144, 5.0):
				l_en = 400.0
			elif G.eq(_sw144, 6.0):
				l_en = 400.0
			if (G.eq(G.irandom(l_en), 0.0)):
				G.showEnemyAnim = true
		if ((float(G.delayEnemy) > 0.0)):
			G.showEnemyAnim = true
		if (G.showEnemyAnim):
			l_v = 500.0
			if ((float(G.delayEnemy) > 0.0)):
				l_v = 200.0
			if (G.eq(G.irandom(l_v), 0.0)):
				G.showEnemyAnim = false
				S.spawnFakeEnemies(me)
				S.spawnFakeEnemies_back(me, G.level)
		else:
			l_pla = 2000.0
			if (G.eq(G.irandom(l_pla), 0.0)):
				S.spawnFakeEnemies_back(me, (-1.0))
		if (((not G.bossTime) and (not G.minibossTime))):
			if (G.eq(G.time, G.timeT)):
				me.currentDuration += (1.0 / float(G.room_speed))
			else:
				me.currentDuration += (0.3 / float(G.room_speed))
		if ((((float(me.currentDuration) >= float(G.levelDuration)) and (not G.bossDead)) and (not G.bossTime))):
			G.bossTime = true
			S.setBoss(me)
			for _w145 in G.with_iter(("game_music_ctrl")):
				if _w145.destroyed or not _w145.gm_active:
					continue
				_w145.user_event(int(0.0))
			for _w146 in G.with_iter(("game_music_ctrl")):
				if _w146.destroyed or not _w146.gm_active:
					continue
				_w146.user_event(int(4.0))
		elif ((((float(me.currentDuration) >= float((G.levelDuration / float(2.0)))) and (not G.minibossDead)) and (not G.minibossTime))):
			G.minibossTime = true
			S.setminiBoss(me)
			for _w147 in G.with_iter(("game_music_ctrl")):
				if _w147.destroyed or not _w147.gm_active:
					continue
				_w147.user_event(int(0.0))
			for _w148 in G.with_iter(("game_music_ctrl")):
				if _w148.destroyed or not _w148.gm_active:
					continue
				_w148.user_event(int(4.0))
	if (G.GODMODE):
		if (G.keyboard_check_pressed(KEY_SPACE)):
			if ((G.minibossTime or G.bossTime)):
				for _w149 in G.with_iter(("enemy_obj")):
					if _w149.destroyed or not _w149.gm_active:
						continue
					_w149.damage = 1000000000000000.0
					_w149.life -= 10000000.0
				for _w150 in G.with_iter(("obj_rtype_outslay_head1")):
					if _w150.destroyed or not _w150.gm_active:
						continue
					_w150.damage = 1000000000000000.0
					_w150.life -= 10000000.0
				for _w151 in G.with_iter(("dialog_cin")):
					if _w151.destroyed or not _w151.gm_active:
						continue
					_w151.instance_destroy()


func littleShieldCtrl(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_tcount = null
	var l_R = null
	var l_S = null
	var l_tmp = null
	l_tcount = 14.0
	l_S = 20.0
	if ((float(me.tentacle_L) < float(l_tcount))):
		me.tentacle_L += 1.0
		l_tmp = G.instance_create(me.x, ((me.y + ((G.sprite_get_height("boss1_spr") / float(2.0)))) + ((G.sprite_get_height("tentacle_spr") / float(2.0)))), "enemy_obj")
		l_tmp.nodamage = true
		l_tmp.shootdestroyer = true
		l_tmp.life = 1.0
		l_tmp.iniY = (-1.0)
		l_tmp.dir = (-1.0)
		l_tmp.endY = (-1.0)
		l_tmp.linkX = argument0
		l_tmp.linkY = argument1
		l_tmp.shootdestroyer = true
		l_tmp.tentstyle = "L"
		l_tmp.style = "littleshield"
		l_tmp.tspeed = l_S
		l_R = ((((G.sprite_get_height("boss1_spr") / float(2.0)))) + ((10.0 * ((me.tentacle_L - 1.0)))))
		l_tmp.radius = l_R
		l_tmp.sprite_index = "tentacle_spr"
		if (G.eq(me.tentacle_L, l_tcount)):
			l_tmp.tentacleshoot = true
	if ((float(me.tentacle_R) < float(l_tcount))):
		me.tentacle_R += 1.0
		l_tmp = G.instance_create(me.x, ((me.y - ((G.sprite_get_height("boss1_spr") / float(2.0)))) - ((G.sprite_get_height("tentacle_spr") / float(2.0)))), "enemy_obj")
		l_tmp.nodamage = true
		l_tmp.shootdestroyer = true
		l_tmp.life = 1.0
		l_tmp.iniY = (-1.0)
		l_tmp.dir = 1.0
		l_tmp.endY = (-1.0)
		l_tmp.linkX = argument0
		l_tmp.linkY = argument1
		l_tmp.shootdestroyer = true
		l_tmp.tentstyle = "R"
		l_tmp.style = "littleshield"
		l_tmp.tspeed = l_S
		l_tmp.radius = l_R
		l_tmp.sprite_index = "tentacle_spr"
		if (G.eq(me.tentacle_R, l_tcount)):
			l_tmp.tentacleshoot = true
	if ((G.eq(me.tentacle_L, l_tcount) and G.eq(me.tentacle_R, l_tcount))):
		me.bossOK = true


func megashieldCtrl(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_tcount = null
	var l_tmp = null
	l_tcount = 100.0
	if ((float(me.tentacle_L) < float(l_tcount))):
		me.tentacle_L += 1.0
		l_tmp = G.instance_create(me.x, ((me.y + ((162.0 / float(2.0)))) + ((G.sprite_get_height("miniball_spr") / float(2.0)))), "enemy_obj")
		l_tmp.image_speed = 0.1
		l_tmp.life = G.choose([10.0, 5.0])
		l_tmp.shootdestroyer = true
		l_tmp.sw = (-1.0)
		l_tmp.nodamage = true
		l_tmp.iniX = l_tmp.x
		l_tmp.iniY = l_tmp.y
		l_tmp.endX = l_tmp.x
		l_tmp.endY = ((me.y - ((162.0 / float(2.0)))) - ((G.sprite_get_height("miniball_spr") / float(2.0))))
		l_tmp.linkX = argument0
		l_tmp.linkY = argument1
		l_tmp.shootdestroyer = false
		l_tmp.style = "megashield"
		l_tmp.tspeed = (200.0 / float(G.room_speed))
		l_tmp.radius = (((162.0 - 16.0)) + ((2.0 * ((me.tentacle_L - 1.0)))))
		l_tmp.sprite_index = "miniball_spr"
		l_tmp.tentacley = (G.sprite_get_height("miniball_spr") * me.tentacle_L)
		if (G.eq(me.tentacle_L, l_tcount)):
			l_tmp.tentacleshoot = true
		if (G.eq(me.tentacle_L, l_tcount)):
			me.bossOK = true
			S.timeLock(me, false)
			for _w152 in G.with_iter(("enemy_obj")):
				if _w152.destroyed or not _w152.gm_active:
					continue
				_w152.user_event(int(14.0))


func miniShake(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	if (argument0):
		G.view_xview = G.random_range((-2.0), 2.0)
		G.view_yview = G.random_range((-2.0), 2.0)
	else:
		G.view_xview = 0.0
		G.view_yview = 0.0


func playerNext(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	me.cur += 1.0
	if ((float(me.cur) > float((G.selectableplayers + 1.0)))):
		me.cur = 0.0
	S.setPlayerSprite(me)


func playerPrev(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	me.cur -= 1.0
	if ((float(me.cur) < 0.0)):
		me.cur = (G.selectableplayers + 1.0)
	S.setPlayerSprite(me)


func powerUPSelector(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	for _w153 in G.with_iter(("player")):
		if _w153.destroyed or not _w153.gm_active:
			continue
		_w153.user_event(int(11.0))
	G.instance_create(me.x, me.y, "prePowerUP")


func quitForce(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	if (G.ARGENTRON):
		if (G.keyboard_check_pressed(KEY_ESCAPE)):
			return true


func randomChar(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_char = null
	l_char = G.irandom(G.selectableplayers)
	var _sw154 = (l_char)
	if G.eq(_sw154, 0.0):
		return "player_spr"
	elif G.eq(_sw154, 1.0):
		return "player1_spr"
	elif G.eq(_sw154, 2.0):
		return "player2_spr"
	elif G.eq(_sw154, 3.0):
		return "player3_spr"
	elif G.eq(_sw154, 4.0):
		return "player4_spr"
	elif G.eq(_sw154, 5.0):
		return "player5_spr"
	elif G.eq(_sw154, 6.0):
		return "player6_spr"
	elif G.eq(_sw154, 7.0):
		return "player7_spr"
	elif G.eq(_sw154, 8.0):
		return "player8_spr"
	elif G.eq(_sw154, 9.0):
		return "player9_spr"
	elif G.eq(_sw154, 10.0):
		return "player10_spr"
	elif G.eq(_sw154, 11.0):
		return "player11_spr"
	elif G.eq(_sw154, 12.0):
		return "player12_spr"
	elif G.eq(_sw154, 13.0):
		return "player13_spr"
	elif G.eq(_sw154, 14.0):
		return "player14_spr"
	elif G.eq(_sw154, 15.0):
		return "player15_spr"
	elif G.eq(_sw154, 16.0):
		return "player16_spr"
	elif G.eq(_sw154, 17.0):
		return "player17_spr"
	elif G.eq(_sw154, 18.0):
		return "player18_spr"
	elif G.eq(_sw154, 19.0):
		return "player19_spr"
	elif G.eq(_sw154, 20.0):
		return "player20_spr"
	elif G.eq(_sw154, 21.0):
		return "player21_spr"
	elif G.eq(_sw154, 22.0):
		return "player22_spr"
	elif G.eq(_sw154, 23.0):
		return "player23_spr"
	elif G.eq(_sw154, 24.0):
		return "player24_spr"
	elif G.eq(_sw154, 25.0):
		if (G.KIDMODE):
			return "player25_censored_spr"
		elif (me.ABACABBB):
			return "player25_naked_spr"
		else:
			return "player25_spr"


func releaseFire(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	if ((me.gun == "jedi")):
		if (G.eq(me.jedirelease, false)):
			me.jedirelease = true
			for _w155 in G.with_iter((me.sword)):
				if _w155.destroyed or not _w155.gm_active:
					continue
				_w155.user_event(int(14.0))
	elif (G.eq(me.shootflag, true)):
		if ((float(me.supershoottime) <= 0.0)):
			if ((not G.gameover)):
				if ((me.gun == "machinegun")):
					me.permashoot = 1.5
				S.superShoot(me, me, me.gun)
			for _w156 in G.with_iter((me.chargeinst1)):
				if _w156.destroyed or not _w156.gm_active:
					continue
				_w156.instance_destroy()
			for _w157 in G.with_iter((me.chargeinst2)):
				if _w157.destroyed or not _w157.gm_active:
					continue
				_w157.instance_destroy()
			me.chargexp = false
			if ((not G.gameover)):
				if (G.eq(G.time, G.timeT)):
					me.x -= 40.0
			me.movex = true
		else:
			me.chargexp = false
			if ((not G.gameover)):
				S.Shoot(me, me, me.gun)
		me.supershoottime = me.supershoottimeT
		me.shootflag = false


func resetTimeDistort(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	for _o158 in G.all("game_obj"):
		_o158.timer = 0.0
	G.time = G.timeT
	G.bg_hspeed[int(1.0)] = (-10.0)
	G.bg_hspeed[int(2.0)] = (-3.0)
	if (G.instance_exists("obj_rtype_outslay_head1")):
		for _w159 in G.with_iter(("obj_rtype_outslay_head1")):
			if _w159.destroyed or not _w159.gm_active:
				continue
			_w159.user_event(int(0.0))


func screenShoot(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_fname = null
	l_fname = (me.style + ".png")
	G.screen_save_part((("user://" + "\\Screens\\Screen_") + l_fname), 0.0, 0.0, G.disp_W, (G.disp_H - 52.0))


func setBoss(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_tmp = null
	var l_xx = null
	var l_yy = null
	var l_s = null
	var l_h = null
	var l_di = null
	for _w160 in G.with_iter(("enemy_obj")):
		if _w160.destroyed or not _w160.gm_active:
			continue
		_w160.user_event(int(10.0))
	var _sw161 = (G.level)
	if G.eq(_sw161, 1.0):
		G.map = G.aset(G.map, 1.0, 2.0)
		G.map = G.aset(G.map, 2.0, 1.0)
		l_xx = G.disp_W
		l_yy = (G.disp_H / float(2.0))
		l_tmp = G.instance_create(l_xx, l_yy, "enemy_obj")
		l_tmp.life = (((200.0 * 2.0)) * G.LEVELUP)
		l_tmp.sw = (-1.0)
		l_tmp.style = "boss1"
		l_tmp.sprite_index = "boss1_spr"
		l_tmp.image_speed = 0.0
		l_tmp.nodamage = true
		l_tmp.bigexplode = true
		l_tmp.boss = true
		S.BossLife(me, l_tmp, l_tmp.life)
	elif G.eq(_sw161, 2.0):
		G.map = G.aset(G.map, 3.0, 2.0)
		G.map = G.aset(G.map, 4.0, 1.0)
		l_xx = G.disp_W
		l_yy = (G.disp_H / float(2.0))
		l_tmp = G.instance_create(l_xx, l_yy, "enemy_obj")
		l_tmp.life = (((435.0 * 2.0)) * G.LEVELUP)
		l_tmp.sw = (-1.0)
		l_tmp.style = "boss3"
		l_tmp.image_speed = 0.4
		l_tmp.sprite_index = "boss3_spr"
		l_tmp.nodamage = true
		l_tmp.bigexplode = true
		l_tmp.boss = true
		S.BossLife(me, l_tmp, l_tmp.life)
	elif G.eq(_sw161, 3.0):
		G.map = G.aset(G.map, 5.0, 2.0)
		G.map = G.aset(G.map, 6.0, 1.0)
		l_xx = (G.disp_W + G.sprite_get_width("snake_head_spr"))
		l_yy = (G.disp_H / float(2.0))
		if (G.eq(G.instance_number("obj_rtype_outslay_head1"), 0.0)):
			G.instance_create(l_xx, l_yy, "obj_rtype_outslay_head1")
	elif G.eq(_sw161, 4.0):
		G.map = G.aset(G.map, 7.0, 2.0)
		G.map = G.aset(G.map, 8.0, 1.0)
		l_xx = G.disp_W
		l_yy = (G.disp_H / float(2.0))
		l_tmp = G.instance_create(l_xx, l_yy, "enemy_obj")
		l_tmp.life = 1.0
		l_tmp.sw = (-1.0)
		l_tmp.style = "boss4"
		l_tmp.sprite_index = "boss4_spr"
		l_tmp.image_speed = 0.1
		l_tmp.nodamage = true
		l_tmp.bigexplode = true
		l_tmp.boss = true
		l_tmp.arrow_fall = true
		l_s = G.instance_create(l_xx, l_yy, "boss4_sword")
		l_s.link = l_tmp
		l_h = G.instance_create(l_xx, l_yy, "enemy_obj")
		l_tmp.link = l_h
		l_tmp.sword = l_s
		l_h.sprite_index = "boss4hit_spr"
		l_h.image_speed = 0.0
		l_h.depth = (((l_tmp.depth * (-1.0))) - 1.0)
		l_h.link = l_tmp
		l_h.life = (((310.0 * 2.0)) * G.LEVELUP)
		l_h.style = "bosshit4"
		l_h.nodamage = true
		l_h.bigexplode = true
		l_h.boss = true
		S.BossLife(me, l_h, l_h.life)
	elif G.eq(_sw161, 5.0):
		G.map = G.aset(G.map, 9.0, 2.0)
		G.map = G.aset(G.map, 10.0, 1.0)
		l_xx = G.disp_W
		l_yy = (G.disp_H / float(2.0))
		l_tmp = G.instance_create(l_xx, l_yy, "enemy_obj")
		l_tmp.life = (((2000.0 * 2.0)) * G.LEVELUP)
		l_tmp.sw = (-1.0)
		l_tmp.standby = true
		l_tmp.style = "boss5"
		l_tmp.sprite_index = "boss5_spr"
		l_tmp.image_speed = 0.2
		l_tmp.nodamage = true
		l_tmp.bigexplode = true
		l_tmp.boss = true
		S.BossLife(me, l_tmp, l_tmp.life)
		l_di = G.instance_create(0.0, 0.0, "dialog_cin")
		l_di.image_speed = 0.1
		l_di.sprite_index = "dialog_cin_2_spr"
		l_di.link = l_tmp
		l_di.link_name = l_tmp.style
		l_di.text = G.aset(l_di.text, 0.0, "Ok...")
		l_di.text = G.aset(l_di.text, 1.0, "You defeated me once, but...")
		l_di.text = G.aset(l_di.text, 2.0, "This wont happen again!!!")
		l_di.text = G.aset(l_di.text, 3.0, "Now is time for S.I.G. to...")
		l_di.text = G.aset(l_di.text, 4.0, "DISAPPEAR!!!!!!!!!!!!")
		l_di.text = G.aset(l_di.text, 5.0, "HA HA HA HA HA!!!")
		l_di.interval = 3.5
	S.timeLock(me, true)
	S.resetTimeDistort(me)
	S.createBallon(me)


func setPlayerSprite(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_maxpla = null
	l_maxpla = (G.selectableplayers + 1.0)
	var _sw162 = (me.cur)
	if G.eq(_sw162, 0.0):
		me.sprite_index = "sel_player_spr"
		me.real_sprite_index = "player_spr"
	elif G.eq(_sw162, 1.0):
		me.sprite_index = "sel_player1_spr"
		me.real_sprite_index = "player1_spr"
	elif G.eq(_sw162, 2.0):
		me.sprite_index = "sel_player2_spr"
		me.real_sprite_index = "player2_spr"
	elif G.eq(_sw162, 3.0):
		me.sprite_index = "sel_player3_spr"
		me.real_sprite_index = "player3_spr"
	elif G.eq(_sw162, 4.0):
		me.sprite_index = "sel_player4_spr"
		me.real_sprite_index = "player4_spr"
	elif G.eq(_sw162, 5.0):
		me.sprite_index = "sel_player5_spr"
		me.real_sprite_index = "player5_spr"
	elif G.eq(_sw162, 6.0):
		me.sprite_index = "sel_player6_spr"
		me.real_sprite_index = "player6_spr"
	elif G.eq(_sw162, 7.0):
		me.sprite_index = "sel_player7_spr"
		me.real_sprite_index = "player7_spr"
	elif G.eq(_sw162, 8.0):
		me.sprite_index = "sel_player8_spr"
		me.real_sprite_index = "player8_spr"
	elif G.eq(_sw162, 9.0):
		me.sprite_index = "sel_player9_spr"
		me.real_sprite_index = "player9_spr"
	elif G.eq(_sw162, 10.0):
		me.sprite_index = "sel_player10_spr"
		me.real_sprite_index = "player10_spr"
	elif G.eq(_sw162, 11.0):
		me.sprite_index = "sel_player11_spr"
		me.real_sprite_index = "player11_spr"
	elif G.eq(_sw162, 12.0):
		me.sprite_index = "sel_player12_spr"
		me.real_sprite_index = "player12_spr"
	elif G.eq(_sw162, 13.0):
		me.sprite_index = "sel_player13_spr"
		me.real_sprite_index = "player13_spr"
	elif G.eq(_sw162, 14.0):
		me.sprite_index = "sel_player14_spr"
		me.real_sprite_index = "player14_spr"
	elif G.eq(_sw162, 15.0):
		me.sprite_index = "sel_player15_spr"
		me.real_sprite_index = "player15_spr"
	elif G.eq(_sw162, 16.0):
		me.sprite_index = "sel_player16_spr"
		me.real_sprite_index = "player16_spr"
	elif G.eq(_sw162, 17.0):
		me.sprite_index = "sel_player17_spr"
		me.real_sprite_index = "player17_spr"
	elif G.eq(_sw162, 18.0):
		me.sprite_index = "sel_player18_spr"
		me.real_sprite_index = "player18_spr"
	elif G.eq(_sw162, 19.0):
		me.sprite_index = "sel_player19_spr"
		me.real_sprite_index = "player19_spr"
	elif G.eq(_sw162, 20.0):
		me.sprite_index = "sel_player20_spr"
		me.real_sprite_index = "player20_spr"
	elif G.eq(_sw162, 21.0):
		me.sprite_index = "sel_player21_spr"
		me.real_sprite_index = "player21_spr"
	elif G.eq(_sw162, 22.0):
		me.sprite_index = "sel_player22_spr"
		me.real_sprite_index = "player22_spr"
	elif G.eq(_sw162, 23.0):
		me.sprite_index = "sel_player23_spr"
		me.real_sprite_index = "player23_spr"
	elif G.eq(_sw162, 24.0):
		me.sprite_index = "sel_player24_spr"
		me.real_sprite_index = "player24_spr"
	elif G.eq(_sw162, 25.0):
		if (G.KIDMODE):
			me.sprite_index = "sel_player_censored_spr"
			me.real_sprite_index = "player25_censored_spr"
		elif (G.ABACABB):
			me.sprite_index = "sel_player_naked_spr"
			me.real_sprite_index = "player25_naked_spr"
		else:
			me.sprite_index = "sel_player25_spr"
			me.real_sprite_index = "player25_spr"
	elif G.eq(_sw162, l_maxpla):
		me.sprite_index = "sel_random_spr"
		me.real_sprite_index = "random_spr"
	me.image_xscale = 0.5
	me.image_yscale = 0.5
	S.characterName(me)


func setminiBoss(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_tmp = null
	var l_xx = null
	var l_yy = null
	var l_li = null
	var l_di = null
	l_li = G.LEVELUP
	for _w163 in G.with_iter(("enemy_obj")):
		if _w163.destroyed or not _w163.gm_active:
			continue
		_w163.user_event(int(10.0))
	var _sw164 = (G.level)
	if G.eq(_sw164, 1.0):
		G.map = G.aset(G.map, 1.0, 1.0)
		l_xx = G.disp_W
		l_yy = (G.disp_H / float(2.0))
		l_tmp = G.instance_create(l_xx, l_yy, "enemy_obj")
		l_tmp.life = (((130.0 * 2.0)) * G.LEVELUP)
		l_tmp.sw = (-1.0)
		l_tmp.style = "miniboss1"
		l_tmp.sprite_index = "miniboss1_spr"
		l_tmp.image_speed = 0.1
		l_tmp.nodamage = true
		l_tmp.bigexplode = true
		l_tmp.boss = true
		S.BossLife(me, l_tmp, l_tmp.life)
	elif G.eq(_sw164, 2.0):
		G.map = G.aset(G.map, 3.0, 1.0)
		l_xx = G.disp_W
		l_yy = (G.disp_H / float(2.0))
		l_tmp = G.instance_create(l_xx, l_yy, "enemy_obj")
		l_tmp.life = (((100.0 * 2.0)) * G.LEVELUP)
		l_tmp.sw = (-1.0)
		l_tmp.style = "miniboss2"
		l_tmp.sprite_index = "miniboss2_spr"
		l_tmp.image_speed = 0.0
		l_tmp.nodamage = true
		l_tmp.bigexplode = true
		l_tmp.boss = true
		S.BossLife(me, l_tmp, l_tmp.life)
		l_di = G.instance_create(0.0, 0.0, "dialog_cin")
		l_di.image_speed = 0.1
		l_di.sprite_index = "dialog_ball_spr"
		l_di.link = l_tmp
		l_di.link_name = l_tmp.style
		l_di.text = G.aset(l_di.text, 0.0, "Hmmm...")
		l_di.text = G.aset(l_di.text, 1.0, "Seems like you're doing pretty well, S.I.G.")
		l_di.text = G.aset(l_di.text, 2.0, "But now...")
		l_di.text = G.aset(l_di.text, 3.0, "I'm going to stop you...")
		l_di.text = G.aset(l_di.text, 4.0, "With my awesome Uber-Shields!!!!!")
		l_di.text = G.aset(l_di.text, 5.0, "HA HA HA!!!")
		if (G.eq(G.players, 1.0)):
			l_di.text = G.aset(l_di.text, 6.0, "DIE SUCKER!!!")
		else:
			l_di.text = G.aset(l_di.text, 6.0, "DIE SUCKERS!!!")
		l_di.interval = 3.5
	elif G.eq(_sw164, 3.0):
		G.map = G.aset(G.map, 5.0, 1.0)
		l_xx = G.disp_W
		l_yy = (G.disp_H / float(2.0))
		l_tmp = G.instance_create(l_xx, l_yy, "enemy_obj")
		l_tmp.life = 100.0
		l_tmp.sw = (-1.0)
		l_tmp.style = "miniboss3"
		l_tmp.sprite_index = "miniboss3_spr"
		l_tmp.image_speed = 0.1
		l_tmp.nodamage = true
		l_tmp.forcedamage = false
		l_tmp.bigexplode = true
		l_tmp.boss = true
		S.BossLife(me, l_tmp, l_tmp.life)
	elif G.eq(_sw164, 4.0):
		G.map = G.aset(G.map, 7.0, 1.0)
		l_xx = G.disp_W
		l_yy = (G.disp_H / float(2.0))
		l_tmp = G.instance_create(l_xx, l_yy, "faker_obj")
		l_tmp.sprite_index = "miniboss4_spr"
		l_tmp.image_speed = 0.0
		l_tmp.replace = "heart"
		l_tmp.anim_speed = 0.1
	elif G.eq(_sw164, 5.0):
		G.map = G.aset(G.map, 9.0, 1.0)
		l_xx = G.disp_W
		l_yy = (G.disp_H / float(2.0))
		l_tmp = G.instance_create(l_xx, l_yy, "enemy_obj")
		l_tmp.life = (((800.0 * 2.0)) * G.LEVELUP)
		l_tmp.sw = (-1.0)
		l_tmp.style = "miniboss5"
		l_tmp.standby = true
		l_tmp.sprite_index = "miniboss5_spr"
		l_tmp.image_speed = 0.1
		l_tmp.nodamage = true
		l_tmp.bigexplode = true
		l_tmp.boss = true
		S.BossLife(me, l_tmp, l_tmp.life)
		l_di = G.instance_create(0.0, 0.0, "dialog_cin")
		l_di.image_speed = 0.1
		l_di.sprite_index = "dialog_cin_spr"
		l_di.link = l_tmp
		l_di.link_name = l_tmp.style
		l_di.text = G.aset(l_di.text, 0.0, "Well...")
		l_di.text = G.aset(l_di.text, 1.0, "It's been a long time since we were together in the gang.")
		l_di.text = G.aset(l_di.text, 2.0, "I'm impressed, I must say.")
		l_di.text = G.aset(l_di.text, 3.0, "I didn't think you could get this far.")
		l_di.text = G.aset(l_di.text, 4.0, "But everything has an end.")
		if (G.eq(G.players, 1.0)):
			l_di.text = G.aset(l_di.text, 5.0, "and now, my friend...")
		else:
			l_di.text = G.aset(l_di.text, 5.0, "and now, my friends...")
		l_di.text = G.aset(l_di.text, 6.0, "YOU MUST DIE!!!")
		l_di.interval = 3.5
	S.timeLock(me, true)
	S.resetTimeDistort(me)
	S.createBallon(me)


func shortName(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var _sw165 = (argument0)
	if (typeof(_sw165) == TYPE_STRING and _sw165 == "KEYBOARD"):
		return "key"
	elif (typeof(_sw165) == TYPE_STRING and _sw165 == "GAMEPAD"):
		return "joy"
	elif (typeof(_sw165) == TYPE_STRING and _sw165 == "NONE"):
		return "none"
	elif (typeof(_sw165) == TYPE_STRING and _sw165 == "ONLINE"):
		return "online"


func showdescriptionPUP(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	pass


func someCtrl(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	if (argument1):
		return false
	if ((G.fakepause and (not G.POWERUP_PAUSE))):
		return false
	if (G.ARGENTRON):
		var _sw166 = (argument0)
		if (typeof(_sw166) == TYPE_STRING and _sw166 == "enter"):
			if ((((((((((((((((G.keyboard_check(KEY_KP_1) or G.keyboard_check(KEY_KP_2)) or G.keyboard_check(G.ord("1"))) or G.keyboard_check(G.ord("2"))) or G.keyboard_check(G.ord("C"))) or G.keyboard_check(G.ord("V"))) or G.keyboard_check(G.ord("B"))) or G.keyboard_check(G.ord("F"))) or G.keyboard_check(G.ord("G"))) or G.keyboard_check(G.ord("H"))) or G.keyboard_check(G.ord("I"))) or G.keyboard_check(G.ord("O"))) or G.keyboard_check(G.ord("P"))) or G.keyboard_check(G.ord("J"))) or G.keyboard_check(G.ord("K"))) or G.keyboard_check(G.ord("L")))):
				return true
			else:
				return false
		elif (typeof(_sw166) == TYPE_STRING and _sw166 == "up"):
			if ((G.keyboard_check(KEY_UP) or G.keyboard_check(G.ord("W")))):
				return true
			else:
				return false
		elif (typeof(_sw166) == TYPE_STRING and _sw166 == "down"):
			if ((G.keyboard_check(KEY_DOWN) or G.keyboard_check(G.ord("S")))):
				return true
			else:
				return false
		elif (typeof(_sw166) == TYPE_STRING and _sw166 == "left"):
			if ((G.keyboard_check(KEY_LEFT) or G.keyboard_check(G.ord("A")))):
				return true
			else:
				return false
		elif (typeof(_sw166) == TYPE_STRING and _sw166 == "right"):
			if ((G.keyboard_check(KEY_RIGHT) or G.keyboard_check(G.ord("D")))):
				return true
			else:
				return false
	else:
		var _sw167 = (argument0)
		if (typeof(_sw167) == TYPE_STRING and _sw167 == "enter"):
			if (G.joy0exists):
				if ((S.GamePadBTN_1(me, 1.0) or S.GamePadBTN_2(me, 1.0))):
					return true
			if (G.joy1exists):
				if ((S.GamePadBTN_1(me, 2.0) or S.GamePadBTN_2(me, 2.0))):
					return true
			if ((G.keyboard_check(KEY_ENTER) or G.keyboard_check(KEY_SPACE))):
				return true
			else:
				return false
		elif (typeof(_sw167) == TYPE_STRING and _sw167 == "up"):
			if (G.joy0exists):
				if (S.GamePadUp(me, 1.0)):
					return true
			if (G.joy1exists):
				if (S.GamePadUp(me, 2.0)):
					return true
			if (G.keyboard_check(KEY_UP)):
				return true
			else:
				return false
		elif (typeof(_sw167) == TYPE_STRING and _sw167 == "down"):
			if (G.joy0exists):
				if (S.GamePadDown(me, 1.0)):
					return true
			if (G.joy1exists):
				if (S.GamePadDown(me, 2.0)):
					return true
			if (G.keyboard_check(KEY_DOWN)):
				return true
			else:
				return false
		elif (typeof(_sw167) == TYPE_STRING and _sw167 == "left"):
			if (G.joy0exists):
				if (S.GamePadLeft(me, 1.0)):
					return true
			if (G.joy1exists):
				if (S.GamePadLeft(me, 2.0)):
					return true
			if (G.keyboard_check(KEY_LEFT)):
				return true
			else:
				return false
		elif (typeof(_sw167) == TYPE_STRING and _sw167 == "right"):
			if (G.joy0exists):
				if (S.GamePadRight(me, 1.0)):
					return true
			if (G.joy1exists):
				if (S.GamePadRight(me, 2.0)):
					return true
			if (G.keyboard_check(KEY_RIGHT)):
				return true
			else:
				return false


func spawnEnemies(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_nuke_chance = null
	var l_f = null
	var l_xx = null
	var l_yy = null
	var l_tmp = null
	var l_limit_enemy = null
	var l_display_height = null
	var l_inc = null
	var l_sw = null
	var l_some = null
	var l_follow = null
	var l_sc = null
	var l_d = null
	var l_s = null
	var l_t = null
	var l_e = null
	var l_de = null
	var l_height = null
	var l_tmp1 = null
	var l_c = null
	var l_cannon = null
	if ((float(G.delayEnemy) > 0.0)):
		return 0.0
	l_nuke_chance = (200.0 - ((10.0 * G.level)))
	if ((not G.GAMEEND)):
		var _sw168 = (G.level)
		if G.eq(_sw168, 1.0):
			if (G.eq(G.irandom(l_nuke_chance), 0.0)):
				l_f = G.choose([12.0, 12.0, 13.0])
			else:
				l_f = G.choose([0.0, 1.0, 2.0])
		elif G.eq(_sw168, 2.0):
			if (G.eq(G.irandom(l_nuke_chance), 0.0)):
				l_f = 12.0
			else:
				l_f = G.choose([0.0, 0.0, 1.0, 1.0, 2.0, 2.0, 3.0, 4.0, 4.0, 11.0, 13.0])
		elif G.eq(_sw168, 3.0):
			if (G.eq(G.irandom(l_nuke_chance), 0.0)):
				l_f = 12.0
			else:
				l_f = G.choose([0.0, 0.0, 1.0, 1.0, 2.0, 2.0, 3.0, 4.0, 5.0, 5.0, 6.0, 6.0, 11.0, 13.0])
		elif G.eq(_sw168, 4.0):
			if (G.eq(G.irandom(l_nuke_chance), 0.0)):
				l_f = 12.0
			elif (G.eq(G.irandom(1.0), 0.0)):
				l_f = G.choose([6.0, 6.0, 7.0, 8.0, 8.0, 11.0, 13.0])
			else:
				l_f = G.choose([0.0, 0.0, 1.0, 1.0, 2.0, 2.0, 3.0, 4.0, 5.0, 5.0, 13.0])
		elif G.eq(_sw168, 5.0):
			if (G.eq(G.irandom(l_nuke_chance), 0.0)):
				l_f = 12.0
			elif (G.eq(G.irandom(1.0), 0.0)):
				l_f = G.choose([3.0, 4.0, 5.0, 5.0, 6.0, 6.0, 7.0, 8.0, 8.0, 11.0, 11.0])
			else:
				l_f = G.choose([0.0, 0.0, 1.0, 1.0, 2.0, 2.0, 9.0, 9.0, 10.0, 10.0, 11.0, 13.0])
		elif G.eq(_sw168, 6.0):
			l_f = (-1.0)
		l_limit_enemy = 15.0
		l_display_height = (G.disp_H - 130.0)
		if (G.eq(G.level, 2.0)):
			l_limit_enemy = 35.0
		if ((float(G.level) >= 3.0)):
			l_limit_enemy = 45.0
		if (((((((not G.eq(G.uniqueCount, 0.0)) or (not G.eq(G.uniqueMeta, 0.0))) or (not G.eq(G.uniqueWall, 0.0))) or (not G.eq(G.uniqueLaser, 0.0))) or (not G.eq(G.uniqueTurtle, 0.0))) or (float(G.instance_number("enemy_obj")) > float(l_limit_enemy)))):
			if ((((((not G.eq(G.uniqueCount, 0.0)) or (not G.eq(G.uniqueMeta, 0.0))) or (not G.eq(G.uniqueWall, 0.0))) or (not G.eq(G.uniqueTurtle, 0.0))) or (not G.eq(G.uniqueLaser, 0.0)))):
				if ((float(G.level) > 3.0)):
					if ((not G.eq(G.irandom(1.0), 0.0))):
						l_f = (-1.0)
			elif ((not G.eq(G.irandom(3.0), 0.0))):
				l_f = (-1.0)
		var _sw169 = (l_f)
		var _ci170 = -1
		if G.eq(_sw169, 0.0):
			_ci170 = 0
		elif G.eq(_sw169, 1.0):
			_ci170 = 1
		elif G.eq(_sw169, 2.0):
			_ci170 = 2
		elif G.eq(_sw169, 3.0):
			_ci170 = 3
		elif G.eq(_sw169, 4.0):
			_ci170 = 4
		elif G.eq(_sw169, 5.0):
			_ci170 = 5
		elif G.eq(_sw169, 6.0):
			_ci170 = 6
		elif G.eq(_sw169, 7.0):
			_ci170 = 7
		elif G.eq(_sw169, 8.0):
			_ci170 = 8
		elif G.eq(_sw169, 9.0):
			_ci170 = 9
		elif G.eq(_sw169, 10.0):
			_ci170 = 10
		elif G.eq(_sw169, 11.0):
			_ci170 = 11
		elif G.eq(_sw169, 12.0):
			_ci170 = 12
		elif G.eq(_sw169, 13.0):
			_ci170 = 13
		while _ci170 >= 0:
			if _ci170 <= 0:
				l_inc = 0.0
				l_xx = G.disp_W
				l_yy = G.irandom_range(G.sprite_get_height("seeker_spr"), l_display_height)
				me.i = 0.0
				while (float(me.i) < 5.0):
					l_tmp = G.instance_create((l_xx + l_inc), l_yy, "enemy_obj")
					l_tmp.life = 3.0
					l_tmp.style = "seeker"
					l_tmp.sprite_index = "seeker_spr"
					l_tmp.image_speed = 0.2
					l_inc += ((G.sprite_get_width("seeker_spr") * 1.5))
					me.i += 1.0
				break
			if _ci170 <= 1:
				l_inc = 0.0
				l_xx = G.disp_W
				l_yy = G.irandom_range(G.sprite_get_height("dumb_spr"), l_display_height)
				me.i = 0.0
				while (float(me.i) < 3.0):
					l_tmp = G.instance_create((l_xx + l_inc), l_yy, "enemy_obj")
					l_tmp.life = 4.0
					l_tmp.style = "dumb"
					l_tmp.sprite_index = "dumb_spr"
					l_tmp.image_speed = 0.5
					l_inc += ((G.sprite_get_width("dumb_spr") * 3.0))
					me.i += 1.0
				break
			if _ci170 <= 2:
				l_inc = 0.0
				l_sw = 1.0
				l_some = G.irandom(6.0)
				l_xx = G.disp_W
				l_yy = G.irandom_range(G.sprite_get_height("mover_spr"), l_display_height)
				me.i = 0.0
				while (float(me.i) < 6.0):
					l_sw = (l_sw * (-1.0))
					l_tmp = G.instance_create((l_xx + l_inc), l_yy, "enemy_obj")
					l_tmp.life = 1.0
					l_tmp.sprite_index = "mover_spr"
					l_tmp.image_speed = 0.0
					l_tmp.sw = l_sw
					l_tmp.style = "mover"
					l_tmp.drawnImageIndex = 0.0
					if (G.eq(l_some, me.i)):
						l_tmp.jump = true
						l_tmp.drawnImageIndex = 1.0
					l_inc += ((G.sprite_get_width("mover_spr") * 1.5))
					me.i += 1.0
				break
			if _ci170 <= 3:
				if (G.eq(G.uniqueCount, 0.0)):
					l_sc = (G.choose([1.0, 1.5, 2.0, 2.5]) * 0.25)
					G.uniqueCount = 1.0
					l_xx = G.disp_W
					l_yy = (G.disp_H / float(2.0))
					l_tmp = G.instance_create(l_xx, l_yy, "enemy_obj")
					l_follow = l_tmp
					l_tmp.life = 40.0
					l_tmp.style = "armor"
					l_tmp.sprite_index = "armor_spr"
					l_tmp.image_xscale = l_sc
					l_tmp.image_yscale = l_sc
					l_tmp.bigexplode = true
					l_tmp.image_speed = 0.2
					l_tmp = G.instance_create(me.x, ((me.y + ((((G.sprite_get_height("armor_spr") * l_sc)) / float(2.0)))) + ((((G.sprite_get_height("shield_spr") * l_sc)) / float(2.0)))), "enemy_obj")
					l_tmp.visible = false
					l_tmp.nodamage = true
					l_tmp.shootdestroyer = true
					l_tmp.life = 1.0
					l_tmp.iniY = (-1.0)
					l_tmp.dir = (-1.0)
					l_tmp.endY = (-1.0)
					l_tmp.follow = l_follow
					l_tmp.shootdestroyer = true
					l_tmp.tentstyle = "R"
					l_tmp.style = "shield"
					l_tmp.tspeed = 40.0
					l_tmp.radius = (((((G.sprite_get_height("armor_spr") * l_sc)) / float(2.0))))
					l_tmp.sprite_index = "shield_spr"
					l_tmp.image_speed = 0.3
					l_tmp.image_xscale = l_sc
					l_tmp.image_yscale = l_sc
					l_tmp.tentacleshoot = true
				break
			if _ci170 <= 4:
				l_xx = G.disp_W
				l_yy = G.irandom_range(G.sprite_get_height("fly_spr"), l_display_height)
				l_inc = 0.0
				l_d = 1.0
				l_s = G.irandom(1.0)
				if (G.eq(l_s, 0.0)):
					me.i = 0.0
					while (float(me.i) < 3.0):
						l_tmp = G.instance_create((l_xx + l_inc), l_yy, "enemy_obj")
						l_tmp.life = 5.0
						l_tmp.style = "fly"
						l_tmp.sprite_index = "fly_spr"
						l_tmp.image_speed = 0.4
						l_inc += ((G.sprite_get_width("fly_spr") * 1.5))
						me.i += 1.0
				else:
					me.i = 0.0
					while (float(me.i) < 3.0):
						l_tmp = G.instance_create((l_xx + l_inc), (l_yy + l_inc), "enemy_obj")
						l_tmp.life = 5.0
						l_tmp.style = "fly2"
						l_tmp.dir = l_d
						l_tmp.sprite_index = "fly2_spr"
						l_tmp.image_speed = 0.4
						l_d *= (-1.0)
						l_inc += ((G.sprite_get_width("fly2_spr") * 1.5))
						me.i += 1.0
				break
			if _ci170 <= 5:
				l_t = G.irandom(1.0)
				l_xx = G.disp_W
				l_yy = G.irandom_range(G.sprite_get_height("train_spr"), l_display_height)
				l_tmp = G.instance_create(l_xx, l_yy, "enemy_obj")
				l_tmp.life = 7.0
				l_tmp.sprite_index = "train_spr"
				l_tmp.image_speed = 0.2
				if (G.eq(l_t, 0.0)):
					l_tmp.style = "train"
				else:
					l_tmp.style = "train2"
				break
			if _ci170 <= 6:
				l_xx = G.disp_W
				l_e = (G.irandom(6.0) + 1.0)
				l_inc = 0.0
				me.i = 0.0
				while (float(me.i) < float(l_e)):
					l_yy = G.irandom(G.disp_H)
					l_tmp = G.instance_create((l_xx + l_inc), l_yy, "enemy_obj")
					l_tmp.life = 1.0
					l_tmp.nodamage = true
					l_tmp.style = "meteor"
					l_tmp.sprite_index = "meteor_spr"
					l_sc = G.choose([1.0, 1.0, 1.0, 1.0, 2.0, 1.5, 1.5])
					l_tmp.image_xscale = l_sc
					l_tmp.image_yscale = l_sc
					l_tmp.rotspeed = (G.choose([100.0, 10.0, 50.0, 20.0, 40.0, 80.0]) * G.choose([1.0, (-1.0)]))
					l_inc += ((G.sprite_get_width("meteor_spr") * 1.2))
					me.i += 1.0
				break
			if _ci170 <= 7:
				if (G.eq(G.uniqueWall, 0.0)):
					G.uniqueWall = 1.0
					l_yy = (G.sprite_get_height("wall_body_spr") / float(2.0))
					l_xx = G.disp_W
					l_tmp = G.instance_create(l_xx, l_yy, "enemy_obj")
					l_tmp.life = 150.0
					l_tmp.style = "wall"
					l_tmp.bigexplode = true
					l_tmp.sprite_index = "wall_head_spr"
					l_tmp.image_speed = 0.2
				break
			if _ci170 <= 8:
				l_de = G.choose([1.0, 0.5, 0.2, 0.3, 0.7])
				l_xx = G.choose([(G.disp_W / float(2.0)), (G.disp_W / float(3.0)), (G.disp_W / float(4.0))])
				l_yy = (G.disp_H + (G.sprite_get_width("snaky_spr")))
				l_e = 15.0
				l_tmp = G.instance_create(l_xx, l_yy, "enemy_obj")
				l_tmp.life = 7.0
				l_tmp.style = "snaky"
				l_tmp.sprite_index = "snaky_spr"
				l_tmp.image_speed = 0.2
				l_tmp.activedelay = l_de
				break
			if _ci170 <= 9:
				l_xx = G.disp_W
				l_yy = G.irandom_range(G.sprite_get_height("bigfat_spr"), l_display_height)
				l_tmp = G.instance_create(l_xx, l_yy, "enemy_obj")
				l_tmp.life = 90.0
				l_tmp.style = "bigfat"
				l_tmp.sprite_index = "bigfat_spr"
				l_tmp.image_speed = 0.5
				l_tmp.bigexplode = true
				break
			if _ci170 <= 10:
				l_xx = G.choose([(G.disp_W / float(2.0)), (((G.disp_W / float(2.0))) + ((G.disp_W / float(3.0))))])
				l_yy = (G.disp_H + (G.sprite_get_width("meta_spr")))
				if (G.eq(G.uniqueMeta, 0.0)):
					G.uniqueMeta = 1.0
					l_tmp = G.instance_create(l_xx, l_yy, "enemy_obj")
					l_tmp.life = 100.0
					l_tmp.style = "metaenemy"
					l_tmp.ymove = G.choose([(G.disp_H / float(2.0)), (G.disp_H / float(3.0)), (G.disp_H / float(4.0))])
					l_tmp.sprite_index = "meta_spr"
					l_tmp.bigexplode = true
					l_tmp.nodamage = true
				break
			if _ci170 <= 11:
				if (G.eq(G.uniqueLaser, 0.0)):
					l_height = G.choose([80.0, 100.0, 150.0, 160.0, 180.0, 200.0, 300.0])
					G.uniqueLaser = 1.0
					l_xx = G.disp_W
					l_yy = (((l_display_height / float(2.0))) - l_height)
					l_tmp = G.instance_create(l_xx, l_yy, "enemy_obj")
					l_tmp.life = 1.0
					l_tmp.scale = l_height
					l_tmp.style = "lasers"
					l_tmp.sprite_index = "lasers_spr"
					l_tmp.image_speed = 0.5
					l_tmp.bigexplode = true
					l_tmp.nodamage = true
					l_yy = (((l_display_height / float(2.0))) + l_height)
					l_tmp1 = G.instance_create(l_xx, l_yy, "enemy_obj")
					l_tmp.child = l_tmp1
					l_tmp1.child = null
					l_tmp1.life = 1.0
					l_tmp1.style = "lasers"
					l_tmp1.sprite_index = "lasers_spr"
					l_tmp1.image_angle = 180.0
					l_tmp1.image_speed = 0.5
					l_tmp1.bigexplode = true
					l_tmp1.nodamage = true
					break
			if _ci170 <= 12:
				me.timeout = ((me.timeoutT + 0.3))
				l_inc = 0.0
				l_c = G.choose([1.0, 1.0, 1.0, 2.0, 2.0, 2.0, 3.0])
				l_xx = G.disp_W
				l_yy = G.irandom_range(G.sprite_get_height("flying_nuke_spr"), l_display_height)
				me.i = 0.0
				while (float(me.i) < float(l_c)):
					l_tmp = G.instance_create(l_xx, (l_yy + l_inc), "enemy_obj")
					l_tmp.life = 30.0
					l_tmp.style = "flying_nuke"
					l_tmp.sprite_index = "flying_nuke_spr"
					l_tmp.image_speed = 0.1
					l_inc += ((G.sprite_get_width("flying_nuke_spr") * 3.0))
					me.i += 1.0
				break
			if _ci170 <= 13:
				if (G.eq(G.uniqueTurtle, 0.0)):
					G.uniqueTurtle = 1.0
					l_xx = G.disp_W
					l_yy = (l_display_height - ((G.sprite_get_height("turtle_spr") / float(2.0))))
					l_cannon = G.instance_create(l_xx, l_yy, "enemy_obj")
					l_cannon.style = "turtle_cannon"
					l_cannon.life = 1.0
					l_cannon.nodamage = true
					l_cannon.sprite_index = "turtle_cannon"
					l_tmp = G.instance_create(l_xx, l_yy, "enemy_obj")
					l_cannon.parent = l_tmp
					l_tmp.dir = 1.0
					l_tmp.child = l_cannon
					l_tmp.life = (100.0 + ((10.0 * G.LEVELUP)))
					l_tmp.style = "turtle"
					l_tmp.sprite_index = "turtle_spr"
					l_tmp.image_speed = 0.1
				break
			break


func spawnFakeEnemies(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_f = null
	var l_xx = null
	var l_yy = null
	var l_tmp = null
	var l_inc = null
	var l_sc = null
	var l_kant = null
	if ((not G.GAMEEND)):
		var _sw171 = (G.level)
		if G.eq(_sw171, 1.0):
			l_f = 1.0
		elif G.eq(_sw171, 2.0):
			l_f = (G.choose([1.0, 2.0]))
		elif G.eq(_sw171, 3.0):
			l_f = G.choose([0.0, 0.0, 1.0, 1.0, 2.0, 2.0, 3.0, 4.0, 5.0, 5.0, 11.0, 6.0, 6.0])
		elif G.eq(_sw171, 4.0):
			if (G.eq(G.irandom(1.0), 0.0)):
				l_f = G.choose([0.0, 0.0, 1.0, 1.0, 2.0, 2.0, 3.0, 4.0])
			else:
				l_f = G.choose([4.0, 5.0, 5.0, 6.0, 6.0, 7.0, 8.0, 8.0, 11.0, 11.0])
		elif G.eq(_sw171, 5.0):
			if (G.eq(G.irandom(1.0), 0.0)):
				l_f = G.choose([3.0, 4.0, 5.0, 5.0, 6.0, 6.0, 7.0, 8.0, 8.0, 11.0, 11.0])
			else:
				l_f = G.choose([0.0, 0.0, 1.0, 1.0, 2.0, 2.0, 9.0, 9.0, 10.0, 10.0])
		elif G.eq(_sw171, 6.0):
			l_f = (-1.0)
		l_inc = 0.0
		l_sc = G.choose([5.0, 7.0])
		l_kant = 0.0
		l_xx = 0.0
		l_yy = G.irandom(G.disp_H)
		if (G.eq(l_f, 1.0)):
			l_kant = G.choose([4.0, 5.0, 6.0, 7.0])
		else:
			l_kant = G.choose([2.0, 3.0, 4.0])
		me.i = 0.0
		while (float(me.i) < float(l_kant)):
			l_tmp = G.instance_create((l_xx + l_inc), l_yy, "fake_enemy")
			var _sw172 = (l_f)
			if G.eq(_sw172, 1.0):
				l_tmp.sprite_index = "dumb_spr"
			elif G.eq(_sw172, 2.0):
				l_tmp.sprite_index = "fly_spr"
			elif G.eq(_sw172, 3.0):
				l_tmp.sprite_index = "fly2_spr"
			elif G.eq(_sw172, 4.0):
				l_tmp.sprite_index = "seeker_spr"
			elif G.eq(_sw172, 5.0):
				l_tmp.sprite_index = "armor_spr"
			elif G.eq(_sw172, 11.0):
				l_tmp.sprite_index = "meteor_spr"
			else:
				l_tmp.sprite_index = G.choose(["dumb_spr", "fly_spr", "fly2_spr", "seeker_spr"])
			l_tmp.xspeed = 1900.0
			l_tmp.dir = 1.0
			l_tmp.depth = (-9989.0)
			l_tmp.dark = true
			l_tmp.image_speed = 0.5
			if (G.eq(l_tmp.sprite_index, "armor_spr")):
				l_sc = 0.25
			l_tmp.image_xscale = (-l_sc)
			l_tmp.image_yscale = l_sc
			l_inc -= ((G.sprite_get_width("dumb_spr") * 25.0))
			me.i += 1.0


func spawnFakeEnemies_back(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_f = null
	var l_xx = null
	var l_yy = null
	var l_tmp = null
	var l_inc = null
	var l_yinc = null
	var l_sc = null
	var l_kant = null
	if ((not G.GAMEEND)):
		me.f_level = argument0
		if (G.eq(me.f_level, (-1.0))):
			me.f_level = (G.irandom(4.0) + 1.0)
		var _sw173 = (me.f_level)
		if G.eq(_sw173, 1.0):
			l_f = 1.0
		elif G.eq(_sw173, 2.0):
			l_f = (G.choose([1.0, 2.0]))
		elif G.eq(_sw173, 3.0):
			l_f = G.choose([0.0, 0.0, 1.0, 1.0, 2.0, 2.0, 3.0, 4.0, 5.0, 5.0, 6.0, 6.0])
		elif G.eq(_sw173, 4.0):
			if (G.eq(G.irandom(1.0), 0.0)):
				l_f = G.choose([0.0, 0.0, 1.0, 1.0, 2.0, 2.0, 3.0, 4.0, 5.0, 5.0])
			else:
				l_f = G.choose([6.0, 6.0, 7.0, 8.0, 8.0, 11.0, 11.0])
		elif G.eq(_sw173, 5.0):
			if (G.eq(G.irandom(1.0), 0.0)):
				l_f = G.choose([3.0, 4.0, 5.0, 5.0, 6.0, 6.0, 7.0, 8.0, 8.0, 11.0, 11.0])
			else:
				l_f = G.choose([0.0, 0.0, 1.0, 1.0, 2.0, 2.0, 9.0, 9.0, 10.0, 10.0])
		elif G.eq(_sw173, 6.0):
			l_f = (-1.0)
		l_inc = 0.0
		l_yinc = 0.0
		l_kant = 0.0
		l_xx = G.disp_W
		l_kant = (G.choose([4.0, 5.0, 6.0, 7.0]) * G.level)
		me.i = 0.0
		while (float(me.i) < float(l_kant)):
			l_sc = G.choose([0.5, 0.6, 0.7, 0.8, 0.3])
			l_yy = G.random_range((G.disp_H - 100.0), 100.0)
			l_tmp = G.instance_create((l_xx + l_inc), l_yy, "fake_enemy")
			var _sw174 = (l_f)
			if G.eq(_sw174, 1.0):
				l_tmp.sprite_index = "dumb_spr"
			elif G.eq(_sw174, 2.0):
				l_tmp.sprite_index = "fly_spr"
			elif G.eq(_sw174, 3.0):
				l_tmp.sprite_index = "fly2_spr"
			elif G.eq(_sw174, 4.0):
				l_tmp.sprite_index = "seeker_spr"
			elif G.eq(_sw174, 5.0):
				l_tmp.sprite_index = "armor_spr"
			elif G.eq(_sw174, 11.0):
				l_tmp.sprite_index = "meteor_spr"
			else:
				l_tmp.sprite_index = G.choose(["dumb_spr", "fly_spr", "fly2_spr", "seeker_spr", "armor_spr"])
			l_tmp.background = true
			l_tmp.xspeed = G.choose([3.0, 2.0, 2.0, 1.0])
			l_tmp.dir = (-1.0)
			l_tmp.depth = 9999.0
			l_tmp.image_speed = 0.2
			l_tmp.image_xscale = l_sc
			l_tmp.image_yscale = l_sc
			l_tmp.image_alpha = 0.7
			l_tmp.c_color = G.c_black
			l_inc += ((((G.sprite_get_width("dumb_spr") * l_sc)) + 50.0))
			me.i += 1.0


func spawnPlanet(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_f = null
	var l_xx = null
	var l_yy = null
	var l_tmp = null
	var l_inc = null
	var l_sc = null
	l_f = G.irandom(1.0)
	l_inc = 0.0
	l_sc = G.choose([5.0, 7.0])
	l_xx = G.disp_W
	l_yy = G.irandom(G.disp_H)
	l_tmp = G.instance_create(l_xx, l_yy, "fake_enemy")
	if (G.eq(G.level, 1.0)):
		l_tmp.sprite_index = "cloud_spr"
	elif (G.eq(l_f, 0.0)):
		l_tmp.sprite_index = "planet_spr"
	elif (G.eq(l_f, 1.0)):
		l_tmp.sprite_index = "hole_spr"
	l_tmp.xspeed = 1900.0
	l_tmp.dir = (-1.0)
	l_tmp.depth = (-9989.0)
	l_tmp.image_speed = 0.5
	l_tmp.image_xscale = l_sc
	l_tmp.image_yscale = l_sc


func startminiShake(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	G.minishakecount = argument0
	G.minishaking = true


func superShoot(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_d = null
	var l_b = null
	var l_c = null
	if ((float(me.shielded) > 0.0)):
		me.shoot_snd_ID = Snd.play("laser2_snd", false)
		if ((not G.eq(G.time, G.timeT))):
			Snd.audio_sound_pitch(me.shoot_snd_ID, 0.5)
		me.shootblock = true
		if (me.fusion):
			l_d = G.instance_create(argument0.x, argument0.y, "superdeathray2")
			l_d.parent = me.v_name
			l_d.scale = me.scale
			l_d.depth = (me.depth - 1.0)
			l_d.fusion = true
			l_d.diff_x = 0.0
			l_d.diff_y = 0.0
			l_d = G.instance_create((argument0.x + 100.0), (argument0.y + 10.0), "superdeathray2")
			l_d.parent = me.v_name
			l_d.scale = me.scale
			l_d.depth = (me.depth - 1.0)
			l_d.fusion = true
			l_d.diff_x = 100.0
			l_d.diff_y = 10.0
		else:
			l_d = G.instance_create((argument0.x + ((((32.0 + 8.0)) * me.scale))), (argument0.y + ((8.0 * me.scale))), "superdeathray2")
			l_d.parent = me.v_name
			l_d.scale = me.scale
	elif ((float(me.supership) > 0.0)):
		me.shoot_snd_ID = Snd.play("missile_snd", false)
		if ((not G.eq(G.time, G.timeT))):
			Snd.audio_sound_pitch(me.shoot_snd_ID, 0.3)
		me.ship_object.turn_into_gun = true
	else:
		var _sw175 = (argument1)
		if (typeof(_sw175) == TYPE_STRING and _sw175 == "basic"):
			l_b = G.instance_create((argument0.x + 64.0), argument0.y, "super_bullet")
			me.shoot_snd_ID = Snd.play("shoo1", false)
			if ((not G.eq(G.time, G.timeT))):
				Snd.audio_sound_pitch(me.shoot_snd_ID, 0.1)
			else:
				Snd.audio_sound_pitch(me.shoot_snd_ID, 0.5)
		elif (typeof(_sw175) == TYPE_STRING and _sw175 == "fist"):
			l_d = G.instance_create(((argument0.x + 32.0) + 16.0), (argument0.y + 8.0), "fist")
			l_d.sprite_index = "fist_big_spr"
			l_d.v_super = true
			l_d.maxlife = 4.0
			if (((not Snd.audio_is_playing("shoo9")) or (float(me.shootsoundcount) <= 0.0))):
				me.shootsoundcount = 0.09
				me.shoot_snd_ID = Snd.play("shoo9", false)
				if ((not G.eq(G.time, G.timeT))):
					Snd.audio_sound_pitch(me.shoot_snd_ID, 0.2)
				else:
					Snd.audio_sound_pitch(me.shoot_snd_ID, 0.8)
		elif (typeof(_sw175) == TYPE_STRING and _sw175 == "jedi"):
			pass
		elif (typeof(_sw175) == TYPE_STRING and _sw175 == "machinegun"):
			l_b = G.instance_create(((argument0.x + 32.0) + 8.0), (argument0.y + 8.0), "machine")
			l_b.dir = ""
			l_b.damage = 0.2
			l_b = G.instance_create(((argument0.x + 32.0) + 8.0), (argument0.y + 8.0), "machine")
			l_b.dir = "u"
			l_b.damage = 0.2
			l_b.image_angle = 20.0
			l_b = G.instance_create(((argument0.x + 32.0) + 8.0), (argument0.y + 8.0), "machine")
			l_b.image_angle = 340.0
			l_b.dir = "d"
			l_b.damage = 0.2
			if (((not Snd.audio_is_playing("machine_snd")) or (float(me.shootsoundcount) <= 0.0))):
				me.shootsoundcount = 0.09
				Snd.play("machine_snd", false)
				if ((not G.eq(G.time, G.timeT))):
					Snd.audio_sound_pitch(me.shoot_snd_ID, 0.3)
				if (G.eq(G.irandom(3.0), 0.0)):
					me.shootspark = true
		elif (typeof(_sw175) == TYPE_STRING and _sw175 == "bow"):
			l_d = G.instance_create((((argument0.x + 32.0) + 16.0) + ((G.sprite_get_width("bow_spr") / float(2.0)))), (argument0.y + 8.0), "bow")
			l_d.v_super = true
			l_d.image_xscale = 1.5
			l_d.image_yscale = 1.5
			l_d.damage *= 7.0
			me.shoot_snd_ID = Snd.play("shoo8", false)
			if ((not G.eq(G.time, G.timeT))):
				Snd.audio_sound_pitch(me.shoot_snd_ID, 0.3)
		elif (typeof(_sw175) == TYPE_STRING and _sw175 == "granade"):
			me.shoot_snd_ID = Snd.play("granade_snd", false)
			if ((not G.eq(G.time, G.timeT))):
				Snd.audio_sound_pitch(me.shoot_snd_ID, 0.3)
			G.instance_create(((argument0.x + 32.0) + 8.0), (argument0.y + 8.0), "granade")
			G.instance_create((((argument0.x + 32.0) + 8.0) + 8.0), ((argument0.y + 8.0) + 8.0), "granade")
			G.instance_create((((argument0.x + 32.0) + 8.0) - 8.0), ((argument0.y + 8.0) - 8.0), "granade")
			G.instance_create((((argument0.x + 32.0) + 8.0) + 8.0), ((argument0.y + 8.0) - 8.0), "granade")
			G.instance_create((((argument0.x + 32.0) + 8.0) - 8.0), ((argument0.y + 8.0) + 8.0), "granade")
			G.instance_create((((argument0.x + 32.0) + 8.0) + 16.0), ((argument0.y + 8.0) + 16.0), "granade")
			G.instance_create((((argument0.x + 32.0) + 8.0) - 16.0), ((argument0.y + 8.0) - 16.0), "granade")
			G.instance_create((((argument0.x + 32.0) + 8.0) + 16.0), ((argument0.y + 8.0) - 16.0), "granade")
			G.instance_create((((argument0.x + 32.0) + 8.0) - 16.0), ((argument0.y + 8.0) + 16.0), "granade")
		elif (typeof(_sw175) == TYPE_STRING and _sw175 == "home"):
			me.shoot_snd_ID = Snd.play("missile_snd", false)
			if ((not G.eq(G.time, G.timeT))):
				Snd.audio_sound_pitch(me.shoot_snd_ID, 0.3)
			if (((not G.bossTime) and (not G.minibossTime))):
				l_c = 12.0
			else:
				l_c = G.choose([9.0, 12.0])
			me.i = 0.0
			while (float(me.i) < float(l_c)):
				l_b = G.instance_create(((argument0.x + 32.0) + 8.0), (argument0.y + 8.0), "home")
				l_b.b_speed = (G.irandom(11.0) + 9.0)
				l_b.damage = G.choose([1.0, 2.0])
				if (G.eq(G.irandom(3.0), 0.0)):
					l_b.ignoreBoss = true
				else:
					l_b.ignoreBoss = false
				me.i += 1.0
		elif (typeof(_sw175) == TYPE_STRING and _sw175 == "missile"):
			me.shoot_snd_ID = Snd.play("missile_snd", false)
			if ((not G.eq(G.time, G.timeT))):
				Snd.audio_sound_pitch(me.shoot_snd_ID, 0.3)
			G.instance_create(((argument0.x + 32.0) + 8.0), (argument0.y + 8.0), "supermissile")
		elif (typeof(_sw175) == TYPE_STRING and _sw175 == "multi"):
			me.shoot_snd_ID = Snd.play("multi_snd", false)
			if ((not G.eq(G.time, G.timeT))):
				Snd.audio_sound_pitch(me.shoot_snd_ID, 0.3)
			l_b = G.instance_create(((argument0.x + 32.0) + 8.0), (argument0.y + 8.0), "supermultibullet")
			l_b.dir = ""
			l_b = G.instance_create(((argument0.x + 32.0) + 8.0), (argument0.y + 8.0), "supermultibullet")
			l_b.dir = "u"
			l_b = G.instance_create(((argument0.x + 32.0) + 8.0), (argument0.y + 8.0), "supermultibullet")
			l_b.dir = "d"
		elif (typeof(_sw175) == TYPE_STRING and _sw175 == "deathray"):
			me.shoot_snd_ID = Snd.play("laser_snd", false)
			if ((not G.eq(G.time, G.timeT))):
				Snd.audio_sound_pitch(me.shoot_snd_ID, 0.3)
			me.movementlock = true
			l_d = G.instance_create(((argument0.x + 32.0) + 8.0), (argument0.y + 8.0), "superdeathray")
			l_d.parent = me.v_name
		elif (typeof(_sw175) == TYPE_STRING and _sw175 == "disc"):
			me.shoot_snd_ID = Snd.play("shoo10", false)
			if ((not G.eq(G.time, G.timeT))):
				Snd.audio_sound_pitch(me.shoot_snd_ID, 0.2)
			else:
				Snd.audio_sound_pitch(me.shoot_snd_ID, 0.3)
			l_b = G.instance_create(((argument0.x + 32.0) + 8.0), (argument0.y + 8.0), "disc")
			l_b.image_xscale = 4.0
			l_b.image_yscale = 4.0
			l_b.v_super = true
			l_b.x_mult = 0.4
			l_b.y_mult = 0.4


func switchValue(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	if ((argument0 == "ON")):
		return "OFF"
	if ((argument0 == "OFF")):
		return "ON"
	if ((argument0 == "KEYBOARD")):
		if ((G.joy0exists or G.joy1exists)):
			return "GAMEPAD"
		else:
			return argument0
	if ((argument0 == "GAMEPAD")):
		return "KEYBOARD"


func tentacleCtrl(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_tcount = null
	var l_R = null
	var l_S = null
	var l_tmp = null
	l_tcount = 14.0
	l_S = 20.0
	if ((float(me.tentacle_L) < float(l_tcount))):
		me.tentacle_L += 1.0
		l_tmp = G.instance_create(me.x, ((me.y + ((G.sprite_get_height("boss1_spr") / float(2.0)))) + ((G.sprite_get_height("tentacle_spr") / float(2.0)))), "enemy_obj")
		l_tmp.visible = false
		l_tmp.nodamage = true
		l_tmp.shootdestroyer = true
		l_tmp.life = 1.0
		l_tmp.iniY = (-1.0)
		l_tmp.dir = (-1.0)
		l_tmp.endY = (-1.0)
		l_tmp.linkX = argument0
		l_tmp.linkY = argument1
		l_tmp.shootdestroyer = true
		l_tmp.tentstyle = "L"
		l_tmp.style = "tentacle"
		l_tmp.tspeed = l_S
		l_R = ((((G.sprite_get_height("boss1_spr") / float(2.0)))) + ((10.0 * ((me.tentacle_L - 1.0)))))
		l_tmp.radius = l_R
		l_tmp.sprite_index = "tentacle_spr"
		if (G.eq(me.tentacle_L, l_tcount)):
			l_tmp.tentacleshoot = true
	if ((float(me.tentacle_R) < float(l_tcount))):
		me.tentacle_R += 1.0
		l_tmp = G.instance_create(me.x, ((me.y - ((G.sprite_get_height("boss1_spr") / float(2.0)))) - ((G.sprite_get_height("tentacle_spr") / float(2.0)))), "enemy_obj")
		l_tmp.visible = false
		l_tmp.nodamage = true
		l_tmp.shootdestroyer = true
		l_tmp.life = 1.0
		l_tmp.iniY = (-1.0)
		l_tmp.dir = 1.0
		l_tmp.endY = (-1.0)
		l_tmp.linkX = argument0
		l_tmp.linkY = argument1
		l_tmp.shootdestroyer = true
		l_tmp.tentstyle = "R"
		l_tmp.style = "tentacle"
		l_tmp.tspeed = l_S
		l_tmp.radius = l_R
		l_tmp.sprite_index = "tentacle_spr"
		if (G.eq(me.tentacle_R, l_tcount)):
			l_tmp.tentacleshoot = true
	if ((G.eq(me.tentacle_L, l_tcount) and G.eq(me.tentacle_R, l_tcount))):
		me.bossOK = true


func timeLock(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	me.i = 0.0
	while (float(me.i) < float(G.instance_number("player"))):
		me.p = G.instance_find("player", me.i)
		me.p.timelock = argument0
		me.i += 1.0


func tooManyDrops(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_drop_counts = null
	l_drop_counts = G.instance_number("shield_itm")
	l_drop_counts += G.instance_number("ship_itm")
	l_drop_counts += G.instance_number("life_itm")
	l_drop_counts += G.instance_number("weapon_itm")
	l_drop_counts += G.instance_number("cthulu_itm")
	if (((float(l_drop_counts) > 10.0) or G.FUSION_TIME)):
		return true
	else:
		return false


func turn_towards_direction(me, argument0 = null, argument1 = null, argument2 = null, argument3 = null, argument4 = null, argument5 = null, argument6 = null, argument7 = null, argument8 = null, argument9 = null):
	var l_wdir = null
	var l_tempdir = null
	var l_turnspeed = null
	l_wdir = argument0
	l_turnspeed = argument1
	if ((float(absf((l_wdir - me.direction))) > 180.0)):
		if ((float(l_wdir) > 180.0)):
			l_tempdir = (l_wdir - 360.0)
			if ((float(absf((l_tempdir - me.direction))) > float(l_turnspeed))):
				me.direction -= l_turnspeed
			else:
				me.direction = l_wdir
		else:
			l_tempdir = (l_wdir + 360.0)
			if ((float(absf((l_tempdir - me.direction))) > float(l_turnspeed))):
				me.direction += l_turnspeed
			else:
				me.direction = l_wdir
	elif ((float(absf((l_wdir - me.direction))) > float(l_turnspeed))):
		if ((float(l_wdir) > float(me.direction))):
			me.direction += l_turnspeed
		else:
			me.direction -= l_turnspeed
	else:
		me.direction = l_wdir


func room_code_Init(me):
	var l_a = null
	G.LEVELUPTIME = 0.0
	G.NEXT_LEVELUP = 1700.0
	G.LEVELUP = 1.0
	G.SCORE = 0.0
	G.ENEMYSPAWN = 0.0
	G.ENEMYPOS = 1.0
	G.GODMODE = false
	G.KIDMODE = false
	G.ABACABB = false
	G.delayEnemyTOTAL = 2.8
	if ((float(G.parameter_count()) >= 1.0)):
		l_a = G.parameter_string(1.0)
		if ((l_a == "-god_mode_jupitronic")):
			G.GODMODE = true
		if ((l_a == "-kiddy_mode")):
			G.KIDMODE = true
		if ((l_a == "-ABACABB")):
			G.ABACABB = true
	G.BASE_GUN = "basic"
	G.fakepause = false
	G.map = G.aset(G.map, 10.0, 0.0)
	me.i = 0.0
	while (float(me.i) < 11.0):
		G.map = G.aset(G.map, me.i, 0.0)
		me.i += 1.0
	G.GAMENAME = "Super Intergalactic Gang"
	G.joy0xbox = false
	G.joy1xbox = false
	G.selectableplayers = 25.0
	S.getJoyCount(me)
	G.level = 0.0
	G.players = 1.0
	G.gameover = false
	G.pause = false
	G.timeT = 500.0
	S.LoadOptions(me)
	G.rng.randomize()
	G.room_goto_next()


func room_code_Splash(me):
	G.bg_vspeed[int(0.0)] = 0.3
	G.bg_index[int(1.0)] = "earthback"
	G.bg_visible[int(1.0)] = true
	G.bg_alpha[int(1.0)] = 1.0
	G.player1RND = false
	G.player2RND = false


func room_code_ControllerSC(me):
	G.bg_vspeed[int(0.0)] = 0.3
	G.bg_index[int(1.0)] = "earthback"
	G.bg_visible[int(1.0)] = true
	G.bg_alpha[int(1.0)] = 1.0


func room_code_Credits(me):
	pass


func room_code_Stats(me):
	pass


func room_code_Options(me):
	pass


func room_code_PlayerSelect(me):
	pass


func room_code_PlayerSelectMP(me):
	pass


func room_code_LevelSelect(me):
	G.level = 1.0
	G.levelDuration = S.getLevelDuration(me)
	G.room_goto("Main")


func room_code_Intro(me):
	pass


func room_code_Finale(me):
	G.BOSSCHALLENGEMODE = true
	S.SaveOptions(me)


func room_code_Main(me):
	pass
