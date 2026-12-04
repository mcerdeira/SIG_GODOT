extends GMInst
## Objeto GML: logo_obj

var delay = null
var pos = null


func _init() -> void:
	obj = "logo_obj"
	sprite_index = "logo_spr"
	depth = 0.0
	visible = true


func create():
	pos = false
	image_speed = 0.0
	delay = 2.0


func step():
	if (G.eq(pos, false)):
		x = (G.disp_W / float(2.0))
		y = (G.disp_H / float(2.0))
		pos = true
	if ((float(delay) <= 0.0)):
		delay = (G.irandom(4.0) + 5.0)
		image_speed = 0.3
	else:
		delay -= (1.0 / float(G.room_speed))


func animation_end():
	image_speed = 0.0
	image_index = 0.0
