extends GMInst
## Objeto GML: granade

var damage = null
var i = null
var rico = null
var ych = null


func _init() -> void:
	obj = "granade"
	sprite_index = "granade_spr"
	depth = 0.0
	visible = true
	has_outside = true


func create():
	image_speed = 0.3
	damage = ((6.0 * G.DAMAGE_MULT) * G.LEVELUP)
	ych = 6.0
	rico = false
	if ((G.PU_DESPERATE and G.eq(G.life, 0.0))):
		damage *= 1.4


func step():
	var l_displayexp = null
	var l_inst = null
	var l_e = null
	if (((not G.pause) and (not G.gameover))):
		l_displayexp = false
		if (G.eq(G.time, G.timeT)):
			x += (500.0 / float(G.room_speed))
			y -= ych
			ych -= (10.0 / float(G.room_speed))
		else:
			x += (350.0 / float(G.room_speed))
			y -= ych
			ych -= (7.0 / float(G.room_speed))
		if ((float(image_angle) > 360.0)):
			image_angle = (image_angle - 360.0)
		if (G.eq(G.time, G.timeT)):
			image_angle += (300.0 / float(G.room_speed))
		else:
			image_angle += (50.0 / float(G.room_speed))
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
			l_inst.damage += damage
			damage -= 1.0
			l_displayexp = true
			if ((float(damage) < 0.0)):
				damage = 0.0
		l_inst = self.instance_place(x, y, "snake_head2")
		if ((l_inst != null)):
			l_inst.damage += damage
			damage -= 1.0
			l_displayexp = true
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
			l_inst.damage += damage
			if (((l_inst.style != "megashield") and (not l_inst.boss))):
				l_inst.expansive = true
			damage -= 1.0
			if ((float(damage) < 0.0)):
				damage = 0.0
			if ((l_inst.style == "shield")):
				ych = 6.0
				if ((not rico)):
					rico = true
					Snd.play("ricochet_snd", false)
			else:
				l_displayexp = true
				self.user_event(int(0.0))
		if (l_displayexp):
			l_e = G.instance_create((x + 16.0), (y + 16.0), "explosion_obj")
			l_e.sprite_index = "explode3bis_spr"
			l_e.image_xscale = 1.5
			l_e.image_yscale = 1.5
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


func outside_view():
	if ((float(x) < 0.0)):
		self.instance_destroy()


func _ev_user0():
	var l_dist = null
	var l_dir = null
	var l_xx = null
	var l_yy = null
	var l_e = null
	i = 0.0
	while (float(i) < 10.0):
		l_dist = G.irandom((200.0 / float(2.0)))
		l_dir = G.irandom((359.0 / float(2.0)))
		l_xx = min(float(max(float((G.lengthdir_x(l_dist, l_dir) + x)), float(0.0))), float(G.disp_W))
		l_yy = min(float(max(float((G.lengthdir_y(l_dist, l_dir) + y)), float(0.0))), float(G.disp_H))
		l_e = G.instance_create(l_xx, l_yy, "explosion")
		l_e.DELAY = (i / float(10.0))
		i += 1.0
	if (G.eq(G.irandom(1.0), 0.0)):
		Snd.play("explosion1_snd", false)
	else:
		Snd.play("explosion2_snd", false)
	self.instance_destroy()


func user_event(n: int):
	match n:
		0:
			_ev_user0()
