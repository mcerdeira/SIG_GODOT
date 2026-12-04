extends GMInst
## Objeto GML: ship_itm

var active = null
var i = null
var item = null


func _init() -> void:
	obj = "ship_itm"
	sprite_index = "ship_item_spr"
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
	var l_p = null
	if (((not G.pause) and (not G.gameover))):
		if (active):
			x -= (((G.time / float(2.0))) / float(G.room_speed))
			l_inst = self.instance_place(x, y, "player")
			if ((l_inst != null)):
				if ((G.eq(l_inst.supership, 0.0) and (float(l_inst.shielded) <= 0.0))):
					l_sm = G.instance_create(0.0, 0.0, "ship_manager")
					l_inst.transforming = true
					l_sm.target = l_inst
					Snd.play("ship_voice_snd", false)
					G.weapon_sign = "meteor crusher!"
					G.weapon_sign_time = 1.2
					active = false
					if ((l_inst.gun == "jedi")):
						i = 0.0
						while (float(i) < float(G.instance_number("jedi"))):
							l_p = G.instance_find("jedi", i)
							if (G.eq(l_inst.v_name, l_p.parent)):
								l_inst.sword = null
								for _w77 in G.with_iter((l_p)):
									if _w77.destroyed or not _w77.gm_active:
										continue
									_w77.instance_destroy()
							i += 1.0
					l_inst.permashoot = 0.0
					l_inst.jedishoot = false
					l_inst.jedirelease = false
					l_inst.shootdelay = 0.0
					l_inst.prev_gun = l_inst.gun
					l_inst.gun = ""
				elif ((not G.eq(l_inst.supership, 0.0))):
					for _w78 in G.with_iter((l_inst)):
						if _w78.destroyed or not _w78.gm_active:
							continue
						_w78.user_event(int(10.0))
				Snd.play("shield_snd", false)
				self.instance_destroy()


func outside_view():
	if ((float(x) < float((-15.0)))):
		self.instance_destroy()
