extends GMInst
## Objeto GML: disc

var damage = null
var i = null
var main = null
var movex = null
var movey = null
var v_super = null
var x_mult = null
var y_mult = null


func _init() -> void:
	obj = "disc"
	sprite_index = "disc_spr"
	depth = 0.0
	visible = true
	has_outside = true


func create():
	image_speed = 0.3
	damage = ((5.0 * G.DAMAGE_MULT) * G.LEVELUP)
	movex = 1.0
	movey = 0.0
	main = true
	x_mult = 2.0
	y_mult = 2.0
	v_super = false
	if ((G.PU_DESPERATE and G.eq(G.life, 0.0))):
		damage *= 1.4


func step():
	var l_hit = null
	var l_inst = null
	var l_e = null
	if (((not G.pause) and (not G.gameover))):
		l_hit = false
		x += (((((G.time * x_mult)) / float(G.room_speed))) * movex)
		if ((not G.eq(movey, 0.0))):
			y += (((((G.time * y_mult)) / float(G.room_speed))) * movey)
		if ((float(image_angle) > 360.0)):
			image_angle = (image_angle - 360.0)
		if (G.eq(G.time, G.timeT)):
			image_angle += (600.0 / float(G.room_speed))
		else:
			image_angle += (150.0 / float(G.room_speed))
		l_inst = self.instance_place(x, y, "faker_obj")
		if ((l_inst != null)):
			l_hit = true
			self.user_event(int(0.0))
		l_inst = self.instance_place(x, y, "boss4_sword")
		if ((l_inst != null)):
			l_hit = true
			self.user_event(int(0.0))
		l_inst = self.instance_place(x, y, "obj_rtype_outslay_head1")
		if ((l_inst != null)):
			l_hit = true
			l_inst.damage += damage
			damage -= 1.0
			if ((float(damage) < 0.0)):
				damage = 0.0
		l_inst = self.instance_place(x, y, "snake_head2")
		if ((l_inst != null)):
			l_hit = true
			l_inst.damage += damage
			damage -= 1.0
			if ((float(damage) < 0.0)):
				damage = 0.0
		l_inst = self.instance_place(x, y, "snake_body")
		if ((l_inst != null)):
			l_hit = true
			self.user_event(int(0.0))
		l_inst = self.instance_place(x, y, "trail_obj")
		if ((l_inst != null)):
			l_hit = true
			self.user_event(int(0.0))
		l_inst = self.instance_place(x, y, "snake_tail1")
		if ((l_inst != null)):
			l_hit = true
			self.user_event(int(0.0))
		l_inst = self.instance_place(x, y, "snake_tail2")
		if ((l_inst != null)):
			l_hit = true
			self.user_event(int(0.0))
		l_inst = self.instance_place(x, y, "enemy_obj")
		if ((l_inst != null)):
			l_hit = true
			l_inst.damage += damage
			if ((l_inst.style == "shield")):
				l_hit = false
				movex *= (-1.0)
				if ((float(l_inst.y) > float(G.disp_H))):
					movey = 1.0
				else:
					movey = (-1.0)
			else:
				self.user_event(int(0.0))
		if (l_hit):
			l_e = G.instance_create((x + 16.0), (y + 16.0), "explosion_obj")
			l_e.sprite_index = "explode3bis_spr"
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
	self.instance_destroy()


func _ev_user0():
	var l_shoot_snd_ID = null
	var l_b = null
	if (main):
		if (v_super):
			l_shoot_snd_ID = Snd.play("shoo10", false)
			if ((not G.eq(G.time, G.timeT))):
				Snd.audio_sound_pitch(l_shoot_snd_ID, 0.6)
		i = 0.0
		while (float(i) < 20.0):
			l_b = G.instance_create(x, y, "disc")
			l_b.main = v_super
			if (v_super):
				l_b.image_xscale = 2.0
				l_b.image_yscale = 2.0
			while (true):
				if (v_super):
					l_b.movey = G.choose([1.0, (-1.0)])
					l_b.movex = G.choose([0.0, (-1.0)])
				else:
					l_b.movey = G.choose([1.0, (-1.0)])
					l_b.movex = G.choose([0.0, (-1.0)])
				if (((not G.eq(l_b.movey, 0.0)) or (not G.eq(l_b.movex, 0.0)))):
					break
			l_b.damage = G.choose([1.0, 2.0])
			l_b.x_mult = (G.random(3.0) + 1.0)
			l_b.y_mult = (G.random(3.0) + 1.0)
			i += 1.0
	self.instance_destroy()


func user_event(n: int):
	match n:
		0:
			_ev_user0()
