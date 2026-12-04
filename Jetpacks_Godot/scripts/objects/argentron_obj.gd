extends GMInst
## Objeto GML: argentron_obj



func _init() -> void:
	obj = "argentron_obj"
	sprite_index = "argentron_spr"
	depth = 0.0
	visible = true


func create():
	image_speed = 0.1
	if ((not G.ARGENTRON)):
		self.instance_destroy()
