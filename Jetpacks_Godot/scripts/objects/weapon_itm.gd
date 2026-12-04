extends GMInst
## Objeto GML: weapon_itm

var active = null
var count = null
var i = null
var item = null
var item_S = null


func _init() -> void:
	obj = "weapon_itm"
	sprite_index = ""
	depth = 0.0
	visible = true
	has_outside = true


func create():
	item = S.gunSelect(self)
	item_S = S.getShortName(self, item)
	count = 0.0
	active = true
	var _sw103 = (item)
	if (typeof(_sw103) == TYPE_STRING and _sw103 == "basic"):
		sprite_index = "gun_basic_spr"
	elif (typeof(_sw103) == TYPE_STRING and _sw103 == "jedi"):
		sprite_index = "gun_jedi_spr"
	elif (typeof(_sw103) == TYPE_STRING and _sw103 == "granade"):
		sprite_index = "gun_granade_spr"
	elif (typeof(_sw103) == TYPE_STRING and _sw103 == "machinegun"):
		sprite_index = "gun_machinegun_spr"
	elif (typeof(_sw103) == TYPE_STRING and _sw103 == "missile"):
		sprite_index = "gun_missile_spr"
	elif (typeof(_sw103) == TYPE_STRING and _sw103 == "home"):
		sprite_index = "gun_home_spr"
	elif (typeof(_sw103) == TYPE_STRING and _sw103 == "multi"):
		sprite_index = "gun_multi_spr"
	elif (typeof(_sw103) == TYPE_STRING and _sw103 == "deathray"):
		sprite_index = "gun_deathray_spr"
	elif (typeof(_sw103) == TYPE_STRING and _sw103 == "bow"):
		sprite_index = "gun_bow_spr"
	elif (typeof(_sw103) == TYPE_STRING and _sw103 == "fist"):
		sprite_index = "gun_fist_spr"
	elif (typeof(_sw103) == TYPE_STRING and _sw103 == "disc"):
		sprite_index = "gun_disc_spr"
	image_speed = 0.1


func step():
	var l_inst = null
	var l_sndID = null
	var l_p = null
	if (((not G.pause) and (not G.gameover))):
		if (active):
			x -= (((G.time / float(2.0))) / float(G.room_speed))
			l_inst = self.instance_place(x, y, "player")
			if ((l_inst != null)):
				Snd.play("weapon_snd", false)
				if (((float(l_inst.shielded) > 0.0) or (float(l_inst.supership) > 0.0))):
					l_inst.prev_gun = item
					active = false
					self.instance_destroy()
					return 0.0
				var _sw104 = (item)
				if (typeof(_sw104) == TYPE_STRING and _sw104 == "basic"):
					l_sndID = Snd.play("plasma_pistol_snd", false)
					G.weapon_sign = "plasma pistol!"
				elif (typeof(_sw104) == TYPE_STRING and _sw104 == "jedi"):
					l_sndID = Snd.play("jedi_sword_snd", false)
					G.weapon_sign = "jedi sword!"
				elif (typeof(_sw104) == TYPE_STRING and _sw104 == "granade"):
					l_sndID = Snd.play("grenade_snd", false)
					G.weapon_sign = "grenade launcher!"
				elif (typeof(_sw104) == TYPE_STRING and _sw104 == "machinegun"):
					l_sndID = Snd.play("machine_gun_snd", false)
					G.weapon_sign = "machine gun!"
				elif (typeof(_sw104) == TYPE_STRING and _sw104 == "missile"):
					l_sndID = Snd.play("missile_gun_snd", false)
					G.weapon_sign = "missile launcher!"
				elif (typeof(_sw104) == TYPE_STRING and _sw104 == "home"):
					l_sndID = Snd.play("homing_snd", false)
					G.weapon_sign = "homing missile!"
				elif (typeof(_sw104) == TYPE_STRING and _sw104 == "multi"):
					l_sndID = Snd.play("plasma_balls_snd", false)
					G.weapon_sign = "plasma balls!"
				elif (typeof(_sw104) == TYPE_STRING and _sw104 == "deathray"):
					l_sndID = Snd.play("death_ray_snd", false)
					G.weapon_sign = "death ray!"
				elif (typeof(_sw104) == TYPE_STRING and _sw104 == "bow"):
					l_sndID = Snd.play("bow_snd", false)
					G.weapon_sign = "bow and arrow!"
				elif (typeof(_sw104) == TYPE_STRING and _sw104 == "fist"):
					l_sndID = Snd.play("megapunch_snd", false)
					G.weapon_sign = "mega punch!"
				elif (typeof(_sw104) == TYPE_STRING and _sw104 == "disc"):
					l_sndID = Snd.play("energydisc_snd", false)
					G.weapon_sign = "energy disc!"
				G.weapon_sign_time = 1.2
				if ((not G.eq(G.time, G.timeT))):
					Snd.audio_sound_pitch(l_sndID, 0.5)
				if ((l_inst.gun == "jedi")):
					i = 0.0
					while (float(i) < float(G.instance_number("jedi"))):
						l_p = G.instance_find("jedi", i)
						if (G.eq(l_inst.v_name, l_p.parent)):
							l_inst.sword = null
							for _w105 in G.with_iter((l_p)):
								if _w105.destroyed or not _w105.gm_active:
									continue
								_w105.instance_destroy()
						i += 1.0
				if ((item == "jedi")):
					l_inst.shootspark = false
					l_inst.shootspark_C = 0.0
					for _w106 in G.with_iter((l_inst)):
						if _w106.destroyed or not _w106.gm_active:
							continue
						_w106.user_event(int(12.0))
				l_inst.permashoot = 0.0
				l_inst.gun = item
				l_inst.jedishoot = false
				l_inst.jedirelease = false
				l_inst.shootdelay = 0.0
				active = false
				S.ScoreUP(self, 20.0)
				self.instance_destroy()


func outside_view():
	if ((float(x) < float((-15.0)))):
		self.instance_destroy()
