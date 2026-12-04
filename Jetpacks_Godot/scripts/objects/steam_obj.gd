extends GMInst
## Objeto GML: steam_obj



func _init() -> void:
	obj = "steam_obj"
	sprite_index = "steam_spr"
	depth = 0.0
	visible = true


func create():
	if ((not G.ARGENTRON)):
		self.instance_destroy()
	else:
		self.instance_destroy()
