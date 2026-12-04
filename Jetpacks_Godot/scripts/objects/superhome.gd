extends GMInst
## Objeto GML: superhome

var bossfound = null
var damage = null
var hit = null


func _init() -> void:
	obj = "superhome"
	sprite_index = "home_spr"
	depth = 0.0
	visible = true
	has_outside = true


func create():
	image_speed = 0.3
	image_xscale = 2.0
	image_yscale = 2.0
	damage = ((7.0 * G.DAMAGE_MULT) * G.LEVELUP)
	hit = false
	if ((G.PU_DESPERATE and G.eq(G.life, 0.0))):
		damage *= 1.4


func step():
	var l_displayexp = null
	var l_e = null
	var l_i = null
	var l_p = null
	var l_turn = null
	var l_dest = null
	var l_inst = null
	if (((not G.pause) and (not G.gameover))):
		l_displayexp = false
		l_e = G.instance_create(x, y, "explosion_obj")
		l_e.sprite_index = "minitrail_spr"
		l_e.image_xscale = 2.0
		l_e.image_yscale = 2.0
		if (G.eq(G.time, G.timeT)):
			l_e.image_speed = 0.5
		else:
			l_e.image_speed = 0.2
		if (G.eq(G.level, 4.0)):
			bossfound = true
			self.move_towards_point(G.first("obj_rtype_outslay_head1").x, G.first("obj_rtype_outslay_head1").y, 8.0)
			l_turn = G.point_direction(x, y, l_p.x, l_p.y)
			image_angle = l_turn
		else:
			l_dest = G.instance_nearest(x, y, "enemy_obj")
			if ((l_dest != null)):
				if ((float((l_dest.x - 90.0)) >= float(x))):
					self.move_towards_point(l_dest.x, l_dest.y, 8.0)
					l_turn = G.point_direction(x, y, l_dest.x, l_dest.y)
					image_angle = l_turn
				else:
					x += (((G.time / float(3.0))) / float(G.room_speed))
			else:
				x += (((G.time / float(3.0))) / float(G.room_speed))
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
			if (((l_inst.style != "megashield") and (not l_inst.boss))):
				l_inst.expansive = true
			if (hit):
				self.user_event(int(0.0))
			else:
				hit = true
		if (l_displayexp):
			l_e = G.instance_create((x + 16.0), (y + 16.0), "explosion_obj")
			l_e.sprite_index = "explode3_spr"
			l_e.image_xscale = 2.0
			l_e.image_yscale = 2.0
			if (G.eq(G.time, G.timeT)):
				l_e.image_speed = 0.5
			else:
				l_e.image_speed = 0.2
			l_e = G.instance_create((x + 16.0), (y + 16.0), "explosion_obj")
			l_e.sprite_index = "explode4_spr"
			l_e.image_xscale = 2.0
			l_e.image_yscale = 2.0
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
