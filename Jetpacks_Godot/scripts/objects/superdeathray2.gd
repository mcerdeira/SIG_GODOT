extends GMInst
## Objeto GML: superdeathray2

var c_color = null
var cht = null
var damage = null
var diff_x = null
var diff_y = null
var draw_elec = null
var draw_frames = null
var found = null
var fusion = null
var life = null
var parent = null
var parent_obj = null
var scale = null
var starttodie = null
var style = null
var yscale = null


func _init() -> void:
	obj = "superdeathray2"
	sprite_index = "deathray2_spr"
	depth = 0.0
	visible = true


func create():
	diff_x = 0.0
	diff_y = 0.0
	fusion = false
	scale = 1.0
	c_color = G.c_white
	S.StartBIGShake(self, 2.5)
	life = 2.0
	parent = ""
	cht = 0.0
	parent_obj = null
	found = false
	damage = 10.0
	starttodie = false
	yscale = 14.0
	draw_frames = 6.0
	style = ""
	draw_elec = draw_frames


func destroy_event():
	if ((parent == "p1")):
		for _w100 in G.with_iter(("player")):
			if _w100.destroyed or not _w100.gm_active:
				continue
			_w100.user_event(int(15.0))
	if ((parent == "p2")):
		for _w101 in G.with_iter(("player")):
			if _w101.destroyed or not _w101.gm_active:
				continue
			_w101.user_event(int(14.0))


func step():
	var l_i = null
	var l_p = null
	var l_inst = null
	var l_inst_l = null
	var l_e = null
	if (((not G.pause) and (not G.gameover))):
		if ((not starttodie)):
			if (G.eq(found, false)):
				found = true
				l_i = 0.0
				while (float(l_i) < float(G.instance_number("player"))):
					l_p = G.instance_find("player", l_i)
					if (G.eq(parent, l_p.v_name)):
						parent_obj = l_p
					l_i += 1.0
			if ((style == "robotnik")):
				x = (parent_obj.x + ((G.sprite_get_width("ship_spr") / float(3.0))))
				y = (parent_obj.y + ((G.sprite_get_height("ship_spr") / float(2.0))))
			else:
				x = ((parent_obj.x + 32.0) + 8.0)
				y = (parent_obj.y + 8.0)
			if (fusion):
				x = (parent_obj.x + diff_x)
				y = (parent_obj.y + diff_y)
			l_inst = self.collision_rectangle(x, (y - ((4.0 * yscale))), G.disp_W, (y + ((4.0 * yscale))), "faker_obj", false)
			if ((l_inst != null)):
				self.user_event(int(0.0))
			l_inst = self.collision_rectangle(x, (y - ((4.0 * yscale))), G.disp_W, (y + ((4.0 * yscale))), "boss4_sword", false)
			if ((l_inst != null)):
				self.user_event(int(0.0))
			l_inst = self.collision_rectangle(x, (y - ((4.0 * yscale))), G.disp_W, (y + ((4.0 * yscale))), "obj_rtype_outslay_head1", false)
			if ((l_inst != null)):
				l_inst.damage += damage
				damage -= 1.0
				if ((float(damage) < 0.0)):
					damage = 0.0
			l_inst = self.collision_rectangle(x, (y - ((4.0 * yscale))), G.disp_W, (y + ((4.0 * yscale))), "snake_head2", false)
			if ((l_inst != null)):
				l_inst.damage += damage
				damage -= 1.0
				if ((float(damage) < 0.0)):
					damage = 0.0
			l_inst = self.collision_rectangle(x, (y - ((4.0 * yscale))), G.disp_W, (y + ((4.0 * yscale))), "snake_body", false)
			if ((l_inst != null)):
				self.user_event(int(0.0))
			l_inst = self.collision_rectangle(x, (y - ((4.0 * yscale))), G.disp_W, (y + ((4.0 * yscale))), "trail_obj", false)
			if ((l_inst != null)):
				self.user_event(int(0.0))
			l_inst = self.collision_rectangle(x, (y - ((4.0 * yscale))), G.disp_W, (y + ((4.0 * yscale))), "snake_tail1", false)
			if ((l_inst != null)):
				self.user_event(int(0.0))
			l_inst = self.collision_rectangle(x, (y - ((4.0 * yscale))), G.disp_W, (y + ((4.0 * yscale))), "snake_tail2", false)
			if ((l_inst != null)):
				self.user_event(int(0.0))
			l_inst_l = S.collision_line_list(self, x, (y - ((4.0 * yscale))), G.disp_W, (y + ((4.0 * yscale))), "enemy_obj", false)
			l_p = 0.0
			while (float(l_p) < float(min(float(float(l_inst_l.size())), float(5.0)))):
				l_inst = l_inst_l[int(l_p)]
				if ((l_inst != null)):
					l_inst.damage += damage
					if ((float(damage) < 0.0)):
						damage = 0.0
					if (l_inst.shootdestroyer):
						self.instance_destroy()
					if (G.eq(damage, 2.0)):
						l_e = G.instance_create(l_inst.x, l_inst.y, "explosion_obj")
						l_e.sprite_index = "explode5_spr"
						l_e.image_xscale = 2.0
						l_e.image_yscale = 2.0
						if (G.eq(G.time, G.timeT)):
							l_e.image_speed = 0.5
						else:
							l_e.image_speed = 0.2
					damage -= 0.1
				l_p += 1.0
			if ((float(cht) > 1.0)):
				cht = 0.0
			else:
				cht += (10.0 / float(G.room_speed))
			life -= (1.0 / float(G.room_speed))
			if ((float(life) <= 0.0)):
				starttodie = true
		else:
			if ((style == "robotnik")):
				x = (parent_obj.x + ((G.sprite_get_width("ship_spr") / float(3.0))))
				y = (parent_obj.y + ((G.sprite_get_height("ship_spr") / float(2.0))))
			else:
				x = ((parent_obj.x + 32.0) + 8.0)
				y = (parent_obj.y + 8.0)
			if (fusion):
				x = (parent_obj.x + diff_x)
				y = (parent_obj.y + diff_y)
			yscale -= (10.0 / float(G.room_speed))
			if ((float(yscale) <= 0.0)):
				self.instance_destroy()


func draw():
	if ((style == "robotnik")):
		c_color = G.choose([G.c_white, G.c_blue, G.c_red])
	if ((not G.eq(scale, 1.0))):
		c_color = G.choose([G.c_white, G.c_blue, G.c_red, G.c_green, G.c_yellow])
	G.draw_set_blend_mode(1)
	G.draw_sprite_ext("deathray2_spr", cht, x, y, 200.0, (yscale * scale), 0.0, c_color, 0.8)
	G.draw_sprite_ext("deathray2ball_spr", 0.0, x, y, (3.0 * scale), (3.0 * scale), 0.0, c_color, 0.8)
	G.draw_set_blend_mode(0)
	if (G.eq(draw_elec, draw_frames)):
		draw_elec = 0.0
		S.draw_electricity(self, x, y, G.disp_W, y, G.c_white, 10.0, 6.0, 12.0, false)
	draw_elec += 1.0
