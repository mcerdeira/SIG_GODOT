extends GMInst
## Objeto GML: bullet_robotnik

var damage = null
var dw = null
var framecount = null
var movex = null
var movey = null
var rico = null


func _init() -> void:
	obj = "bullet_robotnik"
	sprite_index = "enemybullet32_spr"
	depth = 0.0
	visible = true
	has_outside = true


func create():
	image_speed = 0.3
	damage = 4.0
	movex = 1.0
	movey = 0.0
	framecount = 10.0
	dw = 0.0
	rico = false


func step():
	var l_hit = null
	var l_inst = null
	var l_b = null
	if (((not G.pause) and (not G.gameover))):
		x += (((((500.0 * 5.0)) / float(G.room_speed))) * movex)
		if ((not G.eq(movey, 0.0))):
			y += (((((500.0 * 5.0)) / float(G.room_speed))) * movey)
		elif ((float(framecount) <= 0.0)):
			if (G.eq(dw, 1.0)):
				y -= (((60.0 * 4.0)) / float(G.room_speed))
			elif (G.eq(dw, 2.0)):
				y += (((60.0 * 4.0)) / float(G.room_speed))
		else:
			framecount -= 1.0
		if ((float(image_angle) > 360.0)):
			image_angle = (image_angle - 360.0)
		if (G.eq(G.time, G.timeT)):
			image_angle += (600.0 / float(G.room_speed))
		else:
			image_angle += (150.0 / float(G.room_speed))
		l_hit = false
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
			l_inst.damage += damage
			damage -= 1.0
			if ((float(damage) < 0.0)):
				damage = 0.0
		l_inst = self.instance_place(x, y, "snake_tail2")
		if ((l_inst != null)):
			l_hit = true
			l_inst.damage += damage
			damage -= 1.0
			if ((float(damage) < 0.0)):
				damage = 0.0
		l_inst = self.instance_place(x, y, "enemy_obj")
		if ((l_inst != null)):
			if ((l_inst.style == "meteor")):
				l_inst.nodamage = false
			l_hit = true
			l_inst.damage += damage
			damage -= 1.0
			if ((float(damage) < 0.0)):
				damage = 0.0
			if ((l_inst.style == "tentacle")):
				Snd.play("ricochet_snd", false)
			if ((l_inst.style == "shield")):
				movex *= (-1.0)
				if ((not rico)):
					rico = true
					Snd.play("ricochet_snd", false)
				if ((float(l_inst.y) > float(G.disp_H))):
					movey = 1.0
				else:
					movey = (-1.0)
			else:
				self.user_event(int(0.0))
		if (l_hit):
			l_b = G.instance_create(x, y, "bullet_hit")
			l_b.sprite_index = "bullet_hit_spr"


func outside_view():
	self.instance_destroy()


func _ev_user0():
	self.instance_destroy()


func user_event(n: int):
	match n:
		0:
			_ev_user0()
