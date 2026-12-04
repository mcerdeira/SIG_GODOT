extends GMInst
## Objeto GML: prePowerUP

var delay = null


func _init() -> void:
	obj = "prePowerUP"
	sprite_index = ""
	depth = 0.0
	visible = false


func create():
	delay = 2.5


func step():
	delay -= (1.0 / float(G.room_speed))
	if ((float(delay) <= 0.0)):
		G.instance_create(0.0, 0.0, "powerup_selector")
		G.pause = true
		G.fakepause = true
		G.POWERUP_PAUSE = true
		self.instance_destroy()
