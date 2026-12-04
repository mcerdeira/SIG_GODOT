extends GMInst
## Objeto GML: home

var b_speed = null
var bossfound = null
var damage = null
var ignoreBoss = null
var instance = null


func _init() -> void:
	obj = "home"
	sprite_index = "home_spr"
	depth = 0.0
	visible = true
	has_outside = true


func create():
	image_speed = 0.3
	damage = ((5.0 * G.DAMAGE_MULT) * G.LEVELUP)
	bossfound = false
	b_speed = 8.0
	instance = null
	ignoreBoss = false
	if ((G.PU_DESPERATE and G.eq(G.life, 0.0))):
		damage *= 1.4


func step():
	var l_displayexp = null
	var l_e = null
	var l_dest = null
	var l_turn = null
	var l_i = null
	var l_p = null
	var l_d1 = null
	var l_d2 = null
	var l_inst = null
	if (((not G.pause) and (not G.gameover))):
		l_displayexp = false
		l_e = G.instance_create(x, y, "explosion_obj")
		l_e.sprite_index = "minitrail_spr"
		if (G.eq(G.time, G.timeT)):
			l_e.image_speed = 0.5
		else:
			l_e.image_speed = 0.2
		if (((((not G.bossTime) and (not G.minibossTime))) or ignoreBoss)):
			if (G.eq(b_speed, 8.0)):
				if (((instance == null) or (not G.instance_exists(instance)))):
					instance = G.instance_nearest(x, y, "enemy_obj")
			elif (((instance == null) or (not G.instance_exists(instance)))):
				instance = G.instance_find("enemy_obj", G.random(G.instance_number("enemy_obj")))
			l_dest = instance
			if ((l_dest != null)):
				if ((float((l_dest.x - 90.0)) >= float(x))):
					self.move_towards_point(l_dest.x, l_dest.y, b_speed)
					l_turn = G.point_direction(x, y, l_dest.x, l_dest.y)
					image_angle = l_turn
				else:
					x += (((G.time / float(2.0))) / float(G.room_speed))
			else:
				x += (((G.time / float(2.0))) / float(G.room_speed))
		elif (((not bossfound) or G.eq(speed, 0.0))):
			if (((G.eq(G.level, 3.0) and G.bossTime) and G.instance_exists("snake_tail2"))):
				bossfound = true
				l_d1 = self.distance_to_object("obj_rtype_outslay_head1")
				l_d2 = self.distance_to_object("snake_tail2")
				if ((float(l_d1) < float(l_d2))):
					self.move_towards_point(G.first("obj_rtype_outslay_head1").x, G.first("obj_rtype_outslay_head1").y, b_speed)
					l_turn = G.point_direction(x, y, G.first("obj_rtype_outslay_head1").x, G.first("obj_rtype_outslay_head1").y)
				else:
					self.move_towards_point(G.first("snake_tail2").x, G.first("snake_tail2").y, b_speed)
					l_turn = G.point_direction(x, y, G.first("snake_tail2").x, G.first("snake_tail2").y)
				image_angle = l_turn
			else:
				bossfound = true
				l_i = 0.0
				while (float(l_i) < float(G.instance_number("enemy_obj"))):
					l_p = G.instance_find("enemy_obj", l_i)
					if (((((((((((l_p.style == "boss1") or (l_p.style == "boss2")) or (l_p.style == "boss3")) or (l_p.style == "boss4")) or (l_p.style == "boss5")) or (l_p.style == "miniboss1")) or (l_p.style == "miniboss2")) or (l_p.style == "miniboss3")) or (l_p.style == "miniboss4")) or (l_p.style == "miniboss5"))):
						self.move_towards_point(l_p.x, l_p.y, b_speed)
						l_turn = G.point_direction(x, y, l_p.x, l_p.y)
						image_angle = l_turn
					l_i += 1.0
		l_inst = self.instance_place(x, y, "faker_obj")
		if ((l_inst != null)):
			l_displayexp = true
			self.user_event(int(0.0))
		l_inst = self.instance_place(x, y, "boss4_sword")
		if ((l_inst != null)):
			l_displayexp = true
			self.user_event(int(0.0))
		l_inst = self.instance_place(x, y, "obj_rtype_outslay_head1")
		if ((l_inst != null)):
			l_displayexp = true
			l_inst.damage += damage
			damage -= 1.0
			if ((float(damage) < 0.0)):
				damage = 0.0
		l_inst = self.instance_place(x, y, "snake_head2")
		if ((l_inst != null)):
			l_displayexp = true
			l_inst.damage += damage
			damage -= 1.0
			if ((float(damage) < 0.0)):
				damage = 0.0
		l_inst = self.instance_place(x, y, "snake_body")
		if ((l_inst != null)):
			l_displayexp = true
			self.user_event(int(0.0))
		l_inst = self.instance_place(x, y, "trail_obj")
		if ((l_inst != null)):
			l_displayexp = true
			self.user_event(int(0.0))
		l_inst = self.instance_place(x, y, "snake_tail1")
		if ((l_inst != null)):
			l_displayexp = true
			self.user_event(int(0.0))
		l_inst = self.instance_place(x, y, "snake_tail2")
		if ((l_inst != null)):
			l_displayexp = true
			self.user_event(int(0.0))
		l_inst = self.instance_place(x, y, "enemy_obj")
		if ((l_inst != null)):
			l_displayexp = true
			l_inst.damage += damage
			self.user_event(int(0.0))
		if (l_displayexp):
			l_e = G.instance_create((x + 16.0), (y + 16.0), "explosion_obj")
			l_e.sprite_index = "explode3_spr"
			if (G.eq(G.time, G.timeT)):
				l_e.image_speed = 0.5
			else:
				l_e.image_speed = 0.2
			l_e = G.instance_create((x + 16.0), (y + 16.0), "explosion_obj")
			l_e.sprite_index = "explode4_spr"
			if (G.eq(G.time, G.timeT)):
				l_e.image_speed = 0.5
			else:
				l_e.image_speed = 0.2
	else:
		speed = 0.0


func outside_view():
	self.instance_destroy()


func _ev_user0():
	self.instance_destroy()


func user_event(n: int):
	match n:
		0:
			_ev_user0()
