extends GMInst
## Objeto GML: shield_itm

var active = null
var item = null


func _init() -> void:
	obj = "shield_itm"
	sprite_index = "shield_item_spr"
	depth = 0.0
	visible = true
	has_outside = true


func create():
	item = ""
	active = true
	image_speed = 0.1


func step():
	var l_inst = null
	var l_sm = null
	if (((not G.pause) and (not G.gameover))):
		if (active):
			x -= (((G.time / float(2.0))) / float(G.room_speed))
			l_inst = self.instance_place(x, y, "player")
			if ((l_inst != null)):
				if (G.eq(l_inst.supership, 0.0)):
					if ((float(l_inst.shielded) > 0.0)):
						l_inst.shielded = G.shielded_TIME
					else:
						l_sm = G.instance_create(0.0, 0.0, "shield_manager")
						l_inst.transforming = true
						l_sm.target = l_inst
					G.weapon_sign = "HYPER shield!"
					G.weapon_sign_time = 1.2
					Snd.play("shield_voice_snd", false)
					active = false
				elif ((not G.eq(l_inst.supership, 0.0))):
					for _w74 in G.with_iter((l_inst)):
						if _w74.destroyed or not _w74.gm_active:
							continue
						_w74.user_event(int(10.0))
				Snd.play("shield_snd", false)
				self.instance_destroy()


func outside_view():
	if ((float(x) < float((-15.0)))):
		self.instance_destroy()
