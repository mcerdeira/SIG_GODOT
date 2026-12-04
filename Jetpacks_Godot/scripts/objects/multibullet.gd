extends GMInst
## Objeto GML: multibullet

var damage = null
var dir = null
var movex = null
var movey = null
var rico = null


func _init() -> void:
	obj = "multibullet"
	sprite_index = "multibullet_spr"
	depth = 0.0
	visible = true
	has_outside = true


func create():
	dir = ""
	image_speed = 0.2
	damage = ((1.0 * G.DAMAGE_MULT) * G.LEVELUP)
	movex = 1.0
	movey = 0.0
	rico = false
	if ((G.PU_DESPERATE and G.eq(G.life, 0.0))):
		damage *= 1.4


func step():
	var l_hit = null
	var l_inst = null
	var l_b = null
	if (((not G.pause) and (not G.gameover))):
		x += (((((G.time * 2.0)) / float(G.room_speed))) * movex)
		if ((dir == "u")):
			y -= ((G.time) / float(G.room_speed))
		if ((dir == "d")):
			y += ((G.time) / float(G.room_speed))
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
			l_hit = true
			l_inst.damage += damage
			if ((l_inst.style == "shield")):
				if ((not rico)):
					rico = true
					Snd.play("ricochet_snd", false)
				movex *= (-1.0)
				if ((float(l_inst.y) > float(G.disp_H))):
					dir = "d"
				else:
					dir = "u"
			else:
				self.user_event(int(0.0))
		if (l_hit):
			l_b = G.instance_create(x, y, "bullet_hit")
			l_b.sprite_index = "multibullet_hit_spr"


func outside_view():
	self.instance_destroy()


func _ev_user0():
	self.instance_destroy()


func user_event(n: int):
	match n:
		0:
			_ev_user0()
