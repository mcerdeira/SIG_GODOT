extends GMInst
## Objeto GML: bow

var TTL = null
var anglediff = null
var damage = null
var fall_rotate = null
var movex = null
var movey = null
var parent = null
var q0 = null
var q1 = null
var r = null
var rico = null
var rotate_speed = null
var s_fall = null
var v_super = null
var xdiff = null
var ydiff = null


func _init() -> void:
	obj = "bow"
	sprite_index = "bow_spr"
	depth = 0.0
	visible = true
	has_outside = true


func create():
	s_fall = false
	fall_rotate = (-1.0)
	rotate_speed = 0.0
	image_speed = 0.0
	damage = ((1.5 * G.DAMAGE_MULT) * G.LEVELUP)
	movex = 1.0
	movey = 0.0
	rico = false
	v_super = false
	ydiff = 0.0
	xdiff = 0.0
	anglediff = 0.0
	parent = null
	r = 0.0
	q0 = 0.0
	q1 = 0.0
	TTL = 10.0
	if ((G.PU_DESPERATE and G.eq(G.life, 0.0))):
		damage *= 1.4


func step():
	var l_sp = null
	var l_hit = null
	var l_inst = null
	if (((not G.pause) and (not G.gameover))):
		if ((not s_fall)):
			if ((parent == null)):
				if (v_super):
					l_sp = 10.0
				else:
					l_sp = 7.0
				x += (((((G.time * l_sp)) / float(G.room_speed))) * movex)
				if ((not G.eq(movey, 0.0))):
					y += (((((G.time * l_sp)) / float(G.room_speed))) * movey)
				l_hit = false
				l_inst = self.instance_place(x, y, "faker_obj")
				if ((l_inst != null)):
					l_hit = true
					parent = l_inst
					l_inst.arrowed = true
					S.bow_hit(self)
				l_inst = self.instance_place(x, y, "boss4_sword")
				if ((l_inst != null)):
					l_hit = true
					parent = l_inst
					l_inst.arrowed = true
					S.bow_hit(self)
					s_fall = true
				l_inst = self.instance_place(x, y, "obj_rtype_outslay_head1")
				if ((l_inst != null)):
					l_hit = true
					l_inst.damage += damage
					damage -= 1.0
					if ((float(damage) < 0.0)):
						damage = 0.0
					parent = l_inst
					l_inst.arrowed = true
					S.bow_hit(self)
					s_fall = true
				l_inst = self.instance_place(x, y, "snake_head2")
				if ((l_inst != null)):
					l_hit = true
					l_inst.damage += damage
					damage -= 1.0
					if ((float(damage) < 0.0)):
						damage = 0.0
					parent = l_inst
					l_inst.arrowed = true
					S.bow_hit(self)
					s_fall = true
				l_inst = self.instance_place(x, y, "snake_body")
				if ((l_inst != null)):
					l_hit = true
					parent = l_inst
					l_inst.arrowed = true
					S.bow_hit(self)
					s_fall = true
				l_inst = self.instance_place(x, y, "trail_obj")
				if ((l_inst != null)):
					l_hit = true
					parent = l_inst
					l_inst.arrowed = true
					S.bow_hit(self)
				l_inst = self.instance_place(x, y, "snake_tail1")
				if ((l_inst != null)):
					l_hit = true
					l_inst.damage += damage
					damage -= 1.0
					if ((float(damage) < 0.0)):
						damage = 0.0
					parent = l_inst
					l_inst.arrowed = true
					S.bow_hit(self)
				l_inst = self.instance_place(x, y, "snake_tail2")
				if ((l_inst != null)):
					l_hit = true
					l_inst.damage += damage
					damage -= 1.0
					if ((float(damage) < 0.0)):
						damage = 0.0
					parent = l_inst
					l_inst.arrowed = true
					S.bow_hit(self)
				l_inst = self.instance_place(x, y, "enemy_obj")
				if ((l_inst != null)):
					parent = l_inst
					l_inst.arrowed = true
					S.bow_hit(self)
					l_hit = true
					l_inst.damage += damage
					damage -= 1.0
					if ((float(damage) < 0.0)):
						damage = 0.0
					if ((l_inst.style == "tentacle")):
						Snd.play("ricochet_snd", false)
					if (((((l_inst.style == "shield") or (l_inst.style == "meteor")) or (l_inst.style == "flying_nuke")) or (l_inst.style == "turtle_cannon"))):
						s_fall = true
						fall_rotate = 0.0
						rotate_speed = 3.0
						movex *= (-1.0)
						if ((not rico)):
							rico = true
							Snd.play("ricochet_snd", false)
						if ((float(l_inst.y) > float(G.disp_H))):
							movey = 1.0
						else:
							movey = (-1.0)
			elif ((not G.instance_exists(parent))):
				self.instance_destroy()
			elif (parent.arrow_fall):
				s_fall = true
			else:
				x = (parent.x + xdiff)
				y = (parent.y + ydiff)
				TTL -= (1.0 / float(G.room_speed))
				if ((float(TTL) <= 0.0)):
					s_fall = true
					fall_rotate = G.irandom(1.0)
					rotate_speed = 1.0
		else:
			if (G.eq(image_speed, 0.0)):
				image_speed = 0.3
				parent = null
			y += (G.time / float(G.room_speed))
			if ((float(fall_rotate) <= 0.0)):
				if ((float(image_angle) > 360.0)):
					image_angle = (image_angle - 360.0)
				if (G.eq(G.time, G.timeT)):
					image_angle += (((100.0 * rotate_speed)) / float(G.room_speed))
				else:
					image_angle += (((10.0 * rotate_speed)) / float(G.room_speed))


func outside_view():
	self.instance_destroy()
