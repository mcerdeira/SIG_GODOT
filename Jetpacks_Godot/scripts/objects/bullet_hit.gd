extends GMInst
## Objeto GML: bullet_hit



func _init() -> void:
	obj = "bullet_hit"
	sprite_index = ""
	depth = 0.0
	visible = true


func create():
	image_speed = 1.0


func animation_end():
	self.instance_destroy()
