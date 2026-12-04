extends GMInst
## Objeto GML: jedi

var anim = null
var damage = null
var found = null
var parent = null
var parent_obj = null
var pos = null


func _init() -> void:
	obj = "jedi"
	sprite_index = "jedi_spr"
	depth = 0.0
	visible = true


func create():
	parent = ""
	parent_obj = null
	anim = 0.0
	found = false
	pos = "H"
	damage = ((0.3 * G.DAMAGE_MULT) * G.LEVELUP)
	if ((G.PU_DESPERATE and G.eq(G.life, 0.0))):
		damage *= 1.4
	image_speed = 0.5


func step():
	var l_i = null
	var l_p = null
	var l_inst = null
	var l_e = null
	if (((not G.pause) and (not G.gameover))):
		if (G.eq(found, false)):
			found = true
			l_i = 0.0
			while (float(l_i) < float(G.instance_number("player"))):
				l_p = G.instance_find("player", l_i)
				if (G.eq(parent, l_p.v_name)):
					parent_obj = l_p
				l_i += 1.0
		x = ((parent_obj.x + 16.0) + 8.0)
		y = (parent_obj.y + 8.0)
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
		l_inst = self.instance_place(x, y, "snake_head2")
		if ((l_inst != null)):
			l_inst.damage += damage
			damage -= 1.0
			if ((float(damage) < 0.0)):
				damage = 0.0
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
			l_e = G.instance_create(l_inst.x, l_inst.y, "explosion_obj")
			l_e.sprite_index = "explode1_spr"
			if (G.eq(G.time, G.timeT)):
				l_e.image_speed = 0.5
			else:
				l_e.image_speed = 0.2
			l_e.image_xscale = 0.5
			l_e.image_yscale = 0.5
		if ((G.eq(anim, 0.0) and G.eq(sprite_index, "jediattk_spr"))):
			sprite_index = "jedi_spr"
			damage = (0.3 * G.DAMAGE_MULT)
			if ((G.PU_DESPERATE and G.eq(G.life, 0.0))):
				damage *= 1.4
		if ((float(anim) > 0.0)):
			sprite_index = "jediattk_spr"
			image_angle = 90.0
			anim -= 1.0
			damage += 1.0
		if ((pos == "V")):
			image_angle = 0.0
		else:
			image_angle = 90.0


func _ev_user15():
	pos = "V"


func _ev_user14():
	pos = "H"


func user_event(n: int):
	match n:
		14:
			_ev_user14()
		15:
			_ev_user15()
