extends GMInst
## Objeto GML: enemybullet

var _speed = null
var count = null
var dir = null
var follow = null
var go_str = null
var init_speed = null
var move_x = null
var move_y = null
var oldspeed = null
var ric_dir = null
var ric_speed = null
var rotate = null
var style = null
var target = null


func _init() -> void:
	obj = "enemybullet"
	sprite_index = ""
	depth = 0.0
	visible = true
	has_outside = true


func create():
	init_speed = 0.2
	count = 0.0
	dir = ""
	style = ""
	target = false
	rotate = true
	oldspeed = 0.0
	follow = true
	ric_dir = 1.0
	ric_speed = 0.0
	go_str = false
	move_x = (-1.0)
	move_y = (-1.0)
	_speed = 0.0


func step():
	var l_hit = null
	var l_t = null
	var l_inst = null
	var l_b = null
	var l_destroy = null
	if (((not G.pause) and (not G.gameover))):
		l_hit = false
		var _sw28 = (style)
		var _ci29 = -1
		if (typeof(_sw28) == TYPE_STRING and _sw28 == "turtle_cannon"):
			_ci29 = 0
		elif (typeof(_sw28) == TYPE_STRING and _sw28 == "missile_zoom"):
			_ci29 = 1
		elif (typeof(_sw28) == TYPE_STRING and _sw28 == "laserbullet"):
			_ci29 = 2
		elif (typeof(_sw28) == TYPE_STRING and _sw28 == "bulletminiboss5"):
			_ci29 = 3
		elif (typeof(_sw28) == TYPE_STRING and _sw28 == "bulletboss3"):
			_ci29 = 4
		elif (typeof(_sw28) == TYPE_STRING and _sw28 == "bulletminiboss32"):
			_ci29 = 5
		elif (typeof(_sw28) == TYPE_STRING and _sw28 == "bulletminiboss2"):
			_ci29 = 6
		elif (typeof(_sw28) == TYPE_STRING and _sw28 == "miniboss1"):
			_ci29 = 7
		elif (typeof(_sw28) == TYPE_STRING and _sw28 == "bullet2boss5"):
			_ci29 = 8
		elif (typeof(_sw28) == TYPE_STRING and _sw28 == "bulletminiboss3"):
			_ci29 = 9
		elif (typeof(_sw28) == TYPE_STRING and _sw28 == "bulletboss5"):
			_ci29 = 10
		elif (typeof(_sw28) == TYPE_STRING and _sw28 == "boss4up"):
			_ci29 = 11
		elif (typeof(_sw28) == TYPE_STRING and _sw28 == "dumb") or (typeof(_sw28) == TYPE_STRING and _sw28 == "column") or (typeof(_sw28) == TYPE_STRING and _sw28 == "seeker"):
			_ci29 = 12
		while _ci29 >= 0:
			if _ci29 <= 0:
				if (G.eq(speed, 0.0)):
					speed = _speed
				if (G.eq(G.time, G.timeT)):
					speed = _speed
				else:
					speed = (_speed / float(2.0))
				if ((float(image_angle) > 360.0)):
					image_angle = (image_angle - 360.0)
				if (G.eq(G.time, G.timeT)):
					image_angle += (600.0 / float(G.room_speed))
				else:
					image_angle += (150.0 / float(G.room_speed))
				break
			if _ci29 <= 1:
				if ((float(image_alpha) < 1.0)):
					image_alpha += (1.0 / float(G.room_speed))
				image_xscale += (init_speed / float(G.room_speed))
				image_yscale += (init_speed / float(G.room_speed))
				if (((float(image_xscale) >= 1.0) and (not G.eq(image_alpha, 1.0)))):
					image_alpha = 1.0
				if ((float(init_speed) < 5.0)):
					init_speed += (3.0 / float(G.room_speed))
				x -= (G.choose([100.0, 50.0, 20.0]) / float(G.room_speed))
				y -= (G.choose([100.0, 50.0, 20.0]) / float(G.room_speed))
				if ((float(image_xscale) >= 7.0)):
					self.instance_destroy()
			if _ci29 <= 2:
				break
			if _ci29 <= 3:
				if (go_str):
					y += ((((G.time * 5.0)) / float(G.room_speed)))
				else:
					x -= ((((G.time * 5.0)) / float(G.room_speed)))
				break
			if _ci29 <= 4:
				x -= (((G.time * 3.0)) / float(G.room_speed))
				break
			if _ci29 <= 5:
				y += (((G.time / float(2.0))) / float(G.room_speed))
				if ((float(image_angle) > 360.0)):
					image_angle = (image_angle - 360.0)
				if (G.eq(G.time, G.timeT)):
					image_angle += (600.0 / float(G.room_speed))
				else:
					image_angle += (150.0 / float(G.room_speed))
				break
			if _ci29 <= 6:
				y += (((G.time / float(2.0))) / float(G.room_speed))
				break
			if _ci29 <= 7:
				if ((not follow)):
					follow = true
				if (G.eq(G.time, G.timeT)):
					speed = (5.0 + (ric_speed * ric_dir))
				else:
					speed = (1.5 + (ric_speed * ric_dir))
				if ((not target)):
					target = true
					if (G.eq(G.irandom(1.0), 0.0)):
						l_t = G.instance_furthest(x, y, "player")
					else:
						l_t = G.instance_nearest(x, y, "player")
					self.move_towards_point(l_t.x, l_t.y, 5.0)
				break
			if _ci29 <= 8:
				x -= G.random_range((-5.0), 5.0)
				if ((dir == "up")):
					y -= (((G.time * 2.0)) / float(G.room_speed))
				else:
					y += (((G.time * 2.0)) / float(G.room_speed))
				break
			if _ci29 <= 9:
				x -= (((G.time * 3.0)) / float(G.room_speed))
				y += G.random_range((-5.0), 5.0)
				break
			if _ci29 <= 10:
				x -= (((G.time * 2.0)) / float(G.room_speed))
				y += (get("y_amount") * move_y)
				y += G.random_range((-5.0), 5.0)
				break
			if _ci29 <= 11:
				x -= (((G.time * 5.0)) / float(G.room_speed))
				y -= (((G.time * 5.0)) / float(G.room_speed))
				break
			if _ci29 <= 12:
				if (rotate):
					if ((float(image_angle) > 360.0)):
						image_angle = (image_angle - 360.0)
					if (G.eq(G.time, G.timeT)):
						image_angle += (600.0 / float(G.room_speed))
					else:
						image_angle += (150.0 / float(G.room_speed))
				if (G.eq(ric_speed, 0.0)):
					if (G.eq(G.time, G.timeT)):
						if ((style == "column")):
							speed = 10.0
						else:
							speed = 5.0
					elif ((style == "column")):
						speed = 3.0
					else:
						speed = 1.5
				if (follow):
					if ((not target)):
						target = true
						if (G.eq(G.irandom(1.0), 0.0)):
							l_t = G.instance_furthest(x, y, "player")
						else:
							l_t = G.instance_nearest(x, y, "player")
						self.move_towards_point(l_t.x, l_t.y, 5.0)
				break
			break
		if ((not go_str)):
			if ((G.eq(ric_speed, 50.0) and G.eq(speed, 0.0))):
				self.move_towards_point(G.disp_W, y, 5.0)
			if (((G.eq(ric_speed, 0.0) and (style != "laserbullet")) and (style != "bulletminiboss3"))):
				l_inst = self.instance_place(x, y, "jedi")
				if ((l_inst != null)):
					self.instance_destroy()
					l_b = G.instance_create(x, y, "enemybulletfake")
					l_b.sprite_index = sprite_index
					l_b.image_speed = image_speed
					l_hit = true
				if ((l_inst == null)):
					l_inst = self.instance_place(x, y, "cthulu_shield")
					if ((l_inst != null)):
						self.instance_destroy()
						l_b = G.instance_create(x, y, "enemybulletfake")
						l_b.sprite_index = sprite_index
						l_b.image_speed = image_speed
						l_hit = true
		l_destroy = false
		l_inst = self.instance_place(x, y, "shield_itm")
		if ((l_inst != null)):
			l_destroy = true
		l_inst = self.instance_place(x, y, "ship_itm")
		if ((l_inst != null)):
			l_destroy = true
		l_inst = self.instance_place(x, y, "life_itm")
		if ((l_inst != null)):
			l_destroy = true
		l_inst = self.instance_place(x, y, "weapon_itm")
		if ((l_inst != null)):
			l_destroy = true
		l_inst = self.instance_place(x, y, "cthulu_itm")
		if ((l_inst != null)):
			l_destroy = true
		if ((style == "laserbullet")):
			l_destroy = false
		if (l_destroy):
			self.instance_destroy()
		else:
			l_inst = self.instance_place(x, y, "ship_obj")
			if ((l_inst != null)):
				for _w30 in G.with_iter((l_inst)):
					if _w30.destroyed or not _w30.gm_active:
						continue
					_w30.user_event(int(0.0))
				if ((style != "laserbullet")):
					self.instance_destroy()
				l_hit = true
			l_inst = self.instance_place(x, y, "player")
			if ((l_inst != null)):
				if ((float(l_inst.shielded) > 0.0)):
					if ((style != "laserbullet")):
						self.instance_destroy()
					l_b = G.instance_create(x, y, "enemybulletfake")
					l_b.sprite_index = sprite_index
					l_b.image_speed = image_speed
				else:
					for _w31 in G.with_iter((l_inst)):
						if _w31.destroyed or not _w31.gm_active:
							continue
						_w31.user_event(int(0.0))
					if ((style != "laserbullet")):
						self.instance_destroy()
				l_hit = true
			if (l_hit):
				l_b = G.instance_create(x, y, "bullet_hit")
				l_b.sprite_index = "bullet_hitfake_spr"
	else:
		speed = 0.0


func outside_view():
	self.instance_destroy()


func draw():
	if ((style == "turtle_missile_zoom_pre")):
		G.draw_set_color(G.c_black)
	self.draw_self()
	if ((style == "turtle_missile_zoom_pre")):
		G.draw_set_color(G.c_white)
