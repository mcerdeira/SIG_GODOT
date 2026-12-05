extends GMInst
## Objeto GML: deathray

var cht = null
var damage = null
var firsthit = null
var found = null
var hit = null
var life = null
var parent = null
var parent_obj = null
var starttodie = null
var xscale = null
var yscale = null


func _init() -> void:
	obj = "deathray"
	sprite_index = "deathray_spr"
	depth = 0.0
	visible = true


func create():
	life = 0.2
	parent = ""
	cht = 0.0
	parent_obj = null
	found = false
	damage = ((1.0 * G.DAMAGE_MULT) * G.LEVELUP)
	xscale = 0.0
	yscale = 1.5
	starttodie = false
	hit = false
	firsthit = true
	if ((G.PU_DESPERATE and G.eq(G.life, 0.0))):
		damage *= 1.4


func destroy_event():
	if ((parent == "p1")):
		for _w4 in G.with_iter(("player")):
			if _w4.destroyed or not _w4.gm_active:
				continue
			_w4.user_event(int(15.0))
	if ((parent == "p2")):
		for _w5 in G.with_iter(("player")):
			if _w5.destroyed or not _w5.gm_active:
				continue
			_w5.user_event(int(14.0))
	if ((parent == "p3") or (parent == "p4")):
		for _wn in G.with_iter(("player")):
			if _wn.destroyed or not _wn.gm_active or _wn.v_name != parent:
				continue
			_wn.shootblock = false
			_wn.movementlock = false
			_wn.shooted = false


func step():
	var l_i = null
	var l_p = null
	var l_inst = null
	var l_inst_l = null
	if (((not G.pause) and (not G.gameover))):
		if ((not starttodie)):
			if ((float(xscale) < 200.0)):
				xscale += (9000.0 / float(G.room_speed))
			if (G.eq(found, false)):
				found = true
				l_i = 0.0
				while (float(l_i) < float(G.instance_number("player"))):
					l_p = G.instance_find("player", l_i)
					if (G.eq(parent, l_p.v_name)):
						parent_obj = l_p
					l_i += 1.0
			x = ((parent_obj.x + 32.0) + 8.0)
			y = (parent_obj.y + 8.0)
			l_inst_l = S.collision_line_list(self, x, (y - 4.0), G.disp_W, (y + 4.0), "faker_obj", false)
			l_p = 0.0
			while (float(l_p) < float(min(float(float(l_inst_l.size())), float(5.0)))):
				l_inst = l_inst_l[int(l_p)]
				l_inst.damage += damage
				life -= (1.0 / float(G.room_speed))
				hit = true
				S.checkRay(self, l_inst)
				l_p += 1.0
			l_inst_l = S.collision_line_list(self, x, (y - 4.0), G.disp_W, (y + 4.0), "boss4_sword", false)
			l_p = 0.0
			while (float(l_p) < float(min(float(float(l_inst_l.size())), float(5.0)))):
				l_inst = l_inst_l[int(l_p)]
				l_inst.damage += damage
				life -= (1.0 / float(G.room_speed))
				hit = true
				S.checkRay(self, l_inst)
				l_p += 1.0
			l_inst_l = S.collision_line_list(self, x, (y - 4.0), G.disp_W, (y + 4.0), "enemy_obj", false)
			l_p = 0.0
			while (float(l_p) < float(min(float(float(l_inst_l.size())), float(5.0)))):
				l_inst = l_inst_l[int(l_p)]
				l_inst.damage += damage
				if ((l_inst.style != "boss4")):
					life -= (1.0 / float(G.room_speed))
					hit = true
					S.checkRay(self, l_inst)
				l_p += 1.0
			l_inst = self.collision_rectangle(x, (y - 4.0), G.disp_W, (y + 4.0), "obj_rtype_outslay_head1", false)
			if ((l_inst != null)):
				l_inst.damage += damage
				life -= (1.0 / float(G.room_speed))
				hit = true
				S.checkRay(self, l_inst)
			l_inst = self.collision_rectangle(x, y, G.disp_W, y, "snake_head2", false)
			if ((l_inst != null)):
				l_inst.damage += damage
				life -= (1.0 / float(G.room_speed))
				hit = true
				S.checkRay(self, l_inst)
			l_inst = self.collision_rectangle(x, y, G.disp_W, y, "snake_tail1", false)
			if ((l_inst != null)):
				l_inst.damage += damage
				life -= (1.0 / float(G.room_speed))
				hit = true
				S.checkRay(self, l_inst)
			l_inst = self.collision_rectangle(x, y, G.disp_W, y, "snake_tail2", false)
			if ((l_inst != null)):
				l_inst.damage += damage
				life -= (1.0 / float(G.room_speed))
				hit = true
				S.checkRay(self, l_inst)
			l_inst = self.collision_rectangle(x, y, G.disp_W, y, "snake_body", false)
			if ((l_inst != null)):
				l_inst.damage += damage
				life -= (1.0 / float(G.room_speed))
				hit = true
				S.checkRay(self, l_inst)
			if ((float(damage) < 0.0)):
				damage = 0.7
			if ((float(cht) > 1.0)):
				cht = 0.0
			else:
				cht += (10.0 / float(G.room_speed))
			life -= (1.0 / float(G.room_speed))
			if ((float(life) <= 0.0)):
				starttodie = true
		else:
			x = ((parent_obj.x + 32.0) + 8.0)
			y = (parent_obj.y + 8.0)
			yscale -= (10.0 / float(G.room_speed))
			if ((float(yscale) <= 0.0)):
				self.instance_destroy()


func draw():
	G.draw_set_blend_mode(1)
	G.draw_sprite_ext("deathray_spr", cht, x, (y + G.choose([1.0, (-1.0)])), xscale, yscale, 0.0, G.c_white, 0.8)
	G.draw_sprite_ext("deathrayball_spr", 0.0, x, y, 0.5, 0.5, 0.0, G.c_white, 0.8)
	G.draw_set_blend_mode(0)
