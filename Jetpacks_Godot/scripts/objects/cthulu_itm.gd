extends GMInst
## Objeto GML: cthulu_itm

var active = null
var count = null


func _init() -> void:
	obj = "cthulu_itm"
	sprite_index = "cthulu_item_spr"
	depth = 0.0
	visible = true
	has_outside = true


func create():
	count = 0.0
	active = true
	image_speed = 0.1


func step():
	var l_inst = null
	var l_sndID = null
	var l_R = null
	var l_tmp = null
	if (((not G.pause) and (not G.gameover))):
		if (active):
			x -= (((G.time / float(2.0))) / float(G.room_speed))
			l_inst = self.instance_place(x, y, "player")
			if ((l_inst != null)):
				Snd.play("weapon_snd", false)
				if (((float(l_inst.supership) > 0.0) or (l_inst._cthulu_shield != null))):
					active = false
					self.instance_destroy()
					return 0.0
				l_sndID = Snd.play("cthulhu_shield_snd", false)
				G.weapon_sign = "cthulhu shield!"
				G.weapon_sign_time = 1.2
				if ((not G.eq(G.time, G.timeT))):
					Snd.audio_sound_pitch(l_sndID, 0.5)
				active = false
				l_R = (G.sprite_get_height("player_spr") + ((G.sprite_get_height("player_spr") / float(2.0))))
				l_tmp = G.instance_create(x, (y + l_R), "cthulu_shield")
				l_inst._cthulu_shield = l_tmp
				l_tmp.shootdestroyer = true
				l_tmp.life = 1.0
				l_tmp.iniY = (-1.0)
				l_tmp.dir = (-1.0)
				l_tmp.endY = (-1.0)
				l_tmp.follow = l_inst
				l_tmp.shootdestroyer = true
				l_tmp.tentstyle = "R"
				l_tmp.style = "shield"
				l_tmp.tspeed = 40.0
				l_tmp.radius = l_R
				l_tmp.sprite_index = "shield_spr"
				l_tmp.image_speed = 0.3
				l_tmp.image_xscale = 0.25
				l_tmp.image_yscale = 0.25
				self.instance_destroy()


func outside_view():
	if ((float(x) < float((-15.0)))):
		self.instance_destroy()
