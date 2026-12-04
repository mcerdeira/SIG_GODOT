extends GMInst
## Objeto GML: super_bullet

var damage = null
var movex = null
var movey = null
var rico = null


func _init() -> void:
	obj = "super_bullet"
	sprite_index = "super_bullet_spr"
	depth = 0.0
	visible = true


func create():
	image_speed = 0.1
	damage = ((3.5 * G.DAMAGE_MULT) * G.LEVELUP)
	movex = 1.0
	movey = 0.0
	rico = false
	if ((G.PU_DESPERATE and G.eq(G.life, 0.0))):
		damage *= 1.4


func step():
	var l_displayexp = null
	var l_inst = null
	var l_e = null
	if (((not G.pause) and (not G.gameover))):
		l_displayexp = false
		x += (((((G.time * 2.0)) / float(G.room_speed))) * movex)
		if ((not G.eq(movey, 0.0))):
			y += (((((G.time * 2.0)) / float(G.room_speed))) * movey)
		if ((float(image_angle) > 360.0)):
			image_angle = (image_angle - 360.0)
		if (G.eq(G.time, G.timeT)):
			image_angle += (300.0 / float(G.room_speed))
		else:
			image_angle += (50.0 / float(G.room_speed))
		l_inst = self.instance_place(x, y, "faker_obj")
		if ((l_inst != null)):
			l_displayexp = true
			self.instance_destroy()
		l_inst = self.instance_place(x, y, "boss4_sword")
		if ((l_inst != null)):
			l_displayexp = true
			self.instance_destroy()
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
			self.instance_destroy()
		l_inst = self.instance_place(x, y, "trail_obj")
		if ((l_inst != null)):
			l_displayexp = true
			self.user_event(int(0.0))
		l_inst = self.instance_place(x, y, "snake_tail1")
		if ((l_inst != null)):
			l_displayexp = true
			self.instance_destroy()
		l_inst = self.instance_place(x, y, "snake_tail2")
		if ((l_inst != null)):
			l_displayexp = true
			self.instance_destroy()
		l_inst = self.instance_place(x, y, "enemy_obj")
		if ((l_inst != null)):
			l_displayexp = true
			l_inst.damage += damage
			damage -= 1.0
			if ((float(damage) < 0.0)):
				damage = 0.0
				self.instance_destroy()
			if ((l_inst.style == "shield")):
				if ((not rico)):
					rico = true
					Snd.play("ricochet_snd", false)
				movex *= (-1.0)
				if ((float(l_inst.y) > float(G.disp_H))):
					movey = 1.0
				else:
					movey = (-1.0)
			elif (l_inst.shootdestroyer):
				self.instance_destroy()
		if (l_displayexp):
			l_e = G.instance_create((x + 16.0), (y + 16.0), "explosion_obj")
			l_e.sprite_index = "explode1_spr"
			if (G.eq(G.time, G.timeT)):
				l_e.image_speed = 0.5
			else:
				l_e.image_speed = 0.2
