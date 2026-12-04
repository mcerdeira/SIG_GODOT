extends GMInst
## Objeto GML: supermissile

var damage = null
var hit = null
var movex = null
var movey = null


func _init() -> void:
	obj = "supermissile"
	sprite_index = "missile_spr"
	depth = 0.0
	visible = true
	has_outside = true


func create():
	image_speed = 0.3
	image_xscale = 2.0
	image_yscale = 2.0
	damage = ((7.0 * G.DAMAGE_MULT) * G.LEVELUP)
	hit = false
	movex = 1.0
	movey = 0.0
	if ((G.PU_DESPERATE and G.eq(G.life, 0.0))):
		damage *= 1.4


func step():
	var l_e = null
	var l_inst = null
	if (((not G.pause) and (not G.gameover))):
		l_e = G.instance_create(x, y, "explosion_obj")
		l_e.sprite_index = "minitrail2_spr"
		l_e.image_xscale = 2.0
		l_e.image_yscale = 2.0
		if (G.eq(G.time, G.timeT)):
			l_e.image_speed = 0.5
		else:
			l_e.image_speed = 0.2
		x += ((((G.time) / float(G.room_speed))) * movex)
		if ((not G.eq(movey, 0.0))):
			y += (((((G.time * 2.0)) / float(G.room_speed))) * movey)
			image_angle = 120.0
		l_inst = self.instance_place(x, y, "faker_obj")
		if ((l_inst != null)):
			self.user_event(int(0.0))
		l_inst = self.instance_place(x, y, "boss4_sword")
		if ((l_inst != null)):
			self.user_event(int(0.0))
		l_inst = self.instance_place(x, y, "obj_rtype_outslay_head1")
		if ((l_inst != null)):
			l_inst.damage += damage
			damage -= 1.0
			if ((float(damage) < 0.0)):
				damage = 0.0
			if (hit):
				self.user_event(int(0.0))
			else:
				hit = true
		l_inst = self.instance_place(x, y, "snake_head2")
		if ((l_inst != null)):
			l_inst.damage += damage
			damage -= 1.0
			if ((float(damage) < 0.0)):
				damage = 0.0
			if (hit):
				self.user_event(int(0.0))
			else:
				hit = true
		l_inst = self.instance_place(x, y, "snake_body")
		if ((l_inst != null)):
			self.user_event(int(0.0))
		l_inst = self.instance_place(x, y, "trail_obj")
		if ((l_inst != null)):
			self.user_event(int(0.0))
		l_inst = self.instance_place(x, y, "snake_tail1")
		if ((l_inst != null)):
			self.user_event(int(0.0))
		l_inst = self.instance_place(x, y, "snake_tail2")
		if ((l_inst != null)):
			self.user_event(int(0.0))
		l_inst = self.instance_place(x, y, "enemy_obj")
		if ((l_inst != null)):
			l_inst.damage += damage
			if (((l_inst.style != "megashield") and (not l_inst.boss))):
				l_inst.expansive = true
			if ((l_inst.style == "shield")):
				movex *= (-1.0)
				if ((float(l_inst.y) > float(G.disp_H))):
					movey = 1.0
				else:
					movey = (-1.0)
			elif (hit):
				self.user_event(int(0.0))
			else:
				hit = true


func outside_view():
	self.instance_destroy()


func _ev_user0():
	var l_e = null
	l_e = G.instance_create((x + 16.0), (y + 16.0), "explosion_obj")
	l_e.sprite_index = "explode3bis_spr"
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
	self.instance_destroy()


func user_event(n: int):
	match n:
		0:
			_ev_user0()
