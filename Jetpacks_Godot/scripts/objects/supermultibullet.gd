extends GMInst
## Objeto GML: supermultibullet

var damage = null
var dir = null
var dircount = null
var movex = null
var rico = null


func _init() -> void:
	obj = "supermultibullet"
	sprite_index = "multibullet_spr"
	depth = 0.0
	visible = true
	has_outside = true


func create():
	dir = ""
	image_xscale = 2.0
	image_yscale = 2.0
	image_speed = 0.2
	dircount = 0.0
	damage = ((2.0 * G.DAMAGE_MULT) * G.LEVELUP)
	movex = 1.0
	rico = false
	if ((G.PU_DESPERATE and G.eq(G.life, 0.0))):
		damage *= 1.4


func step():
	var l_displayexp = null
	var l_inst = null
	var l_e = null
	if (((not G.pause) and (not G.gameover))):
		l_displayexp = false
		if ((dir != "")):
			x += (((((500.0 + G.time)) / float(G.room_speed))) * movex)
		else:
			x += (((((700.0 + G.time)) / float(G.room_speed))) * movex)
		if ((dir == "u")):
			y -= (G.time / float(G.room_speed))
		if ((dir == "d")):
			y += (G.time / float(G.room_speed))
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
			l_inst.damage += damage
			damage -= 1.0
			l_displayexp = true
			if ((float(damage) < 0.0)):
				damage = 0.0
				self.instance_destroy()
		l_inst = self.instance_place(x, y, "snake_head2")
		if ((l_inst != null)):
			l_inst.damage += damage
			damage -= 1.0
			l_displayexp = true
			if ((float(damage) < 0.0)):
				damage = 0.0
				self.instance_destroy()
		l_inst = self.instance_place(x, y, "snake_body")
		if ((l_inst != null)):
			l_displayexp = true
			self.instance_destroy()
		l_inst = self.instance_place(x, y, "trail_obj")
		if ((l_inst != null)):
			l_displayexp = true
			self.instance_destroy()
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
			else:
				if (l_inst.shootdestroyer):
					self.instance_destroy()
				l_displayexp = true
		if (l_displayexp):
			l_e = G.instance_create((x + 16.0), (y + 16.0), "explosion_obj")
			l_e.sprite_index = "explode1_spr"
			if (G.eq(G.time, G.timeT)):
				l_e.image_speed = 0.5
			else:
				l_e.image_speed = 0.2
		if ((dir != "")):
			if (G.eq(G.time, G.timeT)):
				dircount += (1.0 / float(G.room_speed))
			else:
				dircount += (((1.0 / float(3.0))) / float(G.room_speed))
			if ((float(dircount) >= 0.3)):
				dircount = 0.0
				if ((dir == "d")):
					dir = "u"
				else:
					dir = "d"


func outside_view():
	if ((float(x) > float(G.disp_W))):
		self.instance_destroy()
