extends GMInst
## Objeto GML: comet



func _init() -> void:
	obj = "comet"
	sprite_index = "comet_spr"
	depth = 99999.0
	visible = true
	has_outside = true


func create():
	var l_sc = null
	image_speed = 0.4
	l_sc = G.choose([1.0, 1.0, 1.0, 1.5, 2.0])
	image_xscale = l_sc
	image_yscale = l_sc


func outside_view():
	if ((float(y) > float((G.disp_H + 30.0)))):
		self.instance_destroy()
