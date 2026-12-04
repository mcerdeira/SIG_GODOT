extends GMInst
## Objeto GML: explosion_obj

var expansive = null
var perpetual = null
var playerhurt = null


func _init() -> void:
	obj = "explosion_obj"
	sprite_index = ""
	depth = 0.0
	visible = true


func create():
	perpetual = false
	expansive = false
	playerhurt = false


func step():
	if (((not G.pause) and (not G.gameover))):
		if (G.eq(G.time, G.timeT)):
			image_speed = 0.5
		else:
			image_speed = 0.2
	else:
		image_speed = 0.0


func animation_end():
	if ((not perpetual)):
		self.instance_destroy()
