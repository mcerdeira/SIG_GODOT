extends GMInst
## Objeto GML: intro_enemy

var arrow_fall = null
var dir = null
var drawnImageIndex = null
var drawnImageNumber = null
var drawnImageSpeed = null
var expansive = null
var playerhurt = null
var stop = null
var xspeed = null


func _init() -> void:
	obj = "intro_enemy"
	sprite_index = "lolo"
	depth = 0.0
	visible = true


func create():
	stop = false
	xspeed = 0.0
	dir = 1.0
	drawnImageIndex = (-1.0)
	drawnImageSpeed = (-1.0)
	drawnImageNumber = (-1.0)
	playerhurt = false
	expansive = false
	arrow_fall = false
	image_speed = 0.0


func step():
	if ((not stop)):
		x -= (50.0 / float(G.room_speed))


func _ev_user1():
	image_alpha = G.bg_alpha[int(1.0)]


func _ev_user0():
	stop = true


func draw():
	var l_color = null
	if (G.eq(drawnImageIndex, (-1.0))):
		drawnImageIndex = 0.0
		drawnImageSpeed = image_speed
		drawnImageNumber = (image_number - 1.0)
		if (G.eq(drawnImageNumber, (-1.0))):
			drawnImageNumber = 0.0
	l_color = G.c_white
	G.draw_sprite_ext(sprite_index, drawnImageIndex, x, y, image_xscale, image_yscale, image_angle, l_color, image_alpha)
	drawnImageIndex = fmod(((drawnImageIndex + drawnImageSpeed)), drawnImageNumber)


func user_event(n: int):
	match n:
		0:
			_ev_user0()
		1:
			_ev_user1()
