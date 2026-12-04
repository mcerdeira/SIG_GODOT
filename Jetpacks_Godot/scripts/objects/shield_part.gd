extends GMInst
## Objeto GML: shield_part

var count = null
var moveflag = null
var t_x = null
var t_y = null
var target = null


func _init() -> void:
	obj = "shield_part"
	sprite_index = ""
	depth = 0.0
	visible = true


func create():
	t_x = 0.0
	target = null
	count = 0.8
	t_y = 0.0
	moveflag = false
	image_speed = 0.5


func step():
	var l_inst = null
	if ((float(count) <= 0.0)):
		if ((not moveflag)):
			Snd.play("shoo4", false)
			moveflag = true
			self.move_towards_point(t_x, t_y, 25.0)
		l_inst = self.instance_place(x, y, target)
		if ((l_inst != null)):
			Snd.play("engage_snd", false)
			self.instance_destroy()
	else:
		count -= (1.0 / float(G.room_speed))
