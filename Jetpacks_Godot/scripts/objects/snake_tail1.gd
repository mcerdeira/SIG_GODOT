extends GMInst
## Objeto GML: snake_tail1

var arrow_fall = null
var bigexplode = null
var damage = null
var damage_imgtime = null
var drawnImageIndex = null
var drawnImageNumber = null
var drawnImageSpeed = null
var expansive = null
var nodamage = null
var playerhurt = null
var style = null


func _init() -> void:
	obj = "snake_tail1"
	sprite_index = "snake_tail_spr"
	depth = 0.0
	visible = true


func create():
	arrow_fall = false
	nodamage = false
	expansive = false
	playerhurt = false
	damage = 0.0
	damage_imgtime = 0.0
	bigexplode = true
	style = ""
	drawnImageIndex = (-1.0)
	drawnImageSpeed = (-1.0)
	drawnImageNumber = (-1.0)


func step():
	var l_inst = null
	if (((not G.pause) and (not G.gameover))):
		if (G.instance_exists("obj_rtype_outslay_head1")):
			l_inst = self.instance_place(x, y, "player")
			if ((l_inst != null)):
				if ((float(l_inst.shielded) > 0.0)):
					damage = 3.0
				else:
					for _w94 in G.with_iter((l_inst)):
						if _w94.destroyed or not _w94.gm_active:
							continue
						_w94.user_event(int(0.0))
			if ((float(damage_imgtime) > 0.0)):
				damage_imgtime -= (1.0 / float(G.room_speed))
				if ((float(damage_imgtime) <= 0.0)):
					image_speed = 0.0
					image_index = 0.0
			if ((float(damage) > 0.0)):
				damage_imgtime = 0.7
				image_speed = 0.5
				for _o95 in G.all("obj_rtype_outslay_head1"):
					_o95.life -= damage
				damage = 0.0
		if ((not G.instance_exists("obj_rtype_outslay_head1"))):
			S.doAExplosion(self)
			self.instance_destroy()


func draw():
	var l_color = null
	if (G.eq(drawnImageIndex, (-1.0))):
		drawnImageIndex = 0.0
		drawnImageSpeed = image_speed
		drawnImageNumber = (image_number - 1.0)
		if (G.eq(drawnImageNumber, (-1.0))):
			drawnImageNumber = 0.0
	l_color = G.c_white
	if ((float(damage_imgtime) > 0.0)):
		G.d3d_set_fog(true, G.c_white)
	G.draw_sprite_ext(sprite_index, drawnImageIndex, x, y, image_xscale, image_yscale, image_angle, l_color, image_alpha)
	if ((float(drawnImageSpeed) > 0.0)):
		drawnImageIndex = fmod(((drawnImageIndex + drawnImageSpeed)), drawnImageNumber)
	if ((float(damage_imgtime) > 0.0)):
		G.d3d_set_fog(false, 0.0)
