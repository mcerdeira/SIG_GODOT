extends GMInst
## Objeto GML: player_sign

var life = null
var parent = null


func _init() -> void:
	obj = "player_sign"
	sprite_index = ""
	depth = 0.0
	visible = true


func create():
	life = 4.0
	parent = null


func step():
	if (((not G.pause) and (not G.gameover))):
		x = parent.x
		y = ((parent.y - sprite_height) - ((153.0 / float(2.0))))
		if ((not visible)):
			visible = true
		life -= (1.0 / float(G.room_speed))
		if ((float(life) <= 0.0)):
			self.instance_destroy()
