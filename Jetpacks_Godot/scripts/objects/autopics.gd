extends GMInst
## Objeto GML: autopics

var style = null
var timer = null


func _init() -> void:
	obj = "autopics"
	sprite_index = ""
	depth = 0.0
	visible = true


func create():
	timer = 0.0
	style = 0.0


func step():
	var l_fname = null
	timer -= (1.0 / float(G.room_speed))
	if ((float(timer) <= 0.0)):
		l_fname = (G.gm_string(style) + ".png")
		G.screen_save_part((("user://" + "\\Screens\\Screen_") + l_fname), 0.0, 0.0, G.disp_W, (G.disp_H - 52.0))
		timer = G.choose([1.0, 0.1, 5.0, 10.0, 2.0])
		style += 1.0
