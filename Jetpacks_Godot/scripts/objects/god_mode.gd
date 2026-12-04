extends GMInst
## Objeto GML: god_mode



func _init() -> void:
	obj = "god_mode"
	sprite_index = "god_mode_spr"
	depth = 0.0
	visible = true


func create():
	if ((not G.GODMODE)):
		self.instance_destroy()
