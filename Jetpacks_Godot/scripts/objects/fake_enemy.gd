extends GMInst
## Objeto GML: fake_enemy

var arrow_fall = null
var background = null
var c_color = null
var dark = null
var dir = null
var drawnImageIndex = null
var drawnImageNumber = null
var drawnImageSpeed = null
var expansive = null
var playerhurt = null
var xspeed = null


func _init() -> void:
	obj = "fake_enemy"
	sprite_index = "lolo"
	depth = 0.0
	visible = true
	has_outside = true


func create():
	xspeed = 0.0
	dir = 1.0
	drawnImageIndex = (-1.0)
	drawnImageSpeed = (-1.0)
	drawnImageNumber = (-1.0)
	playerhurt = false
	expansive = false
	background = false
	c_color = G.c_white
	dark = false
	arrow_fall = false
	image_speed = 0.0


func step():
	if (((not G.pause) and (not G.gameover))):
		x += (((((G.time + xspeed)) / float(G.room_speed))) * dir)


func outside_view():
	if (((float(x) < 0.0) and G.eq(dir, (-1.0)))):
		self.instance_destroy()
	if (((float(x) > float(G.disp_W)) and G.eq(dir, 1.0))):
		self.instance_destroy()


func draw():
	var l_color = null
	if (G.eq(drawnImageIndex, (-1.0))):
		drawnImageIndex = 0.0
		drawnImageSpeed = image_speed
		drawnImageNumber = (image_number - 1.0)
		if (G.eq(drawnImageNumber, (-1.0))):
			drawnImageNumber = 0.0
	if ((not background)):
		if (dark):
			l_color = G.c_black
			G.draw_sprite_ext(sprite_index, drawnImageIndex, x, y, image_xscale, image_yscale, image_angle, l_color, 1.0)
			l_color = G.c_white
			G.draw_sprite_ext(sprite_index, drawnImageIndex, x, y, image_xscale, image_yscale, image_angle, l_color, 0.7)
		else:
			l_color = G.c_white
			G.draw_sprite_ext(sprite_index, drawnImageIndex, x, y, image_xscale, image_yscale, image_angle, l_color, image_alpha)
	else:
		image_blend = G.background_color
		l_color = c_color
		G.draw_sprite_ext(sprite_index, drawnImageIndex, x, y, image_xscale, image_yscale, image_angle, l_color, image_alpha)
	drawnImageIndex = fmod(((drawnImageIndex + drawnImageSpeed)), drawnImageNumber)
