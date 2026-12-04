extends GMInst
## Objeto GML: time_itm



func _init() -> void:
	obj = "time_itm"
	sprite_index = "time_item_spr"
	depth = 0.0
	visible = true


func create():
	image_speed = 0.2


func step():
	var l_inst = null
	if (((not G.pause) and (not G.gameover))):
		x -= (((G.time / float(2.0))) / float(G.room_speed))
		l_inst = self.instance_place(x, y, "player")
		if ((l_inst != null)):
			G.timedistort += 1.0
			Snd.play("time_snd", false)
			self.instance_destroy()
