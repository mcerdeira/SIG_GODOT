extends GMInst
## Objeto GML: life_itm



func _init() -> void:
	obj = "life_itm"
	sprite_index = "life_item_spr"
	depth = 0.0
	visible = true
	has_outside = true


func create():
	image_speed = 0.2


func step():
	var l_inst = null
	if (((not G.pause) and (not G.gameover))):
		x -= (((G.time / float(2.0))) / float(G.room_speed))
		l_inst = self.instance_place(x, y, "player")
		if ((l_inst != null)):
			if (G.PU_AUTOHEAL):
				for _o40 in G.all("game_obj"):
					_o40.heal_count = 0.0
			G.life += 1.0
			if ((float(G.life) > float(G.maxLifes))):
				G.life = G.maxLifes
			Snd.play("life_snd", false)
			self.instance_destroy()


func outside_view():
	if ((float(x) < float((-15.0)))):
		self.instance_destroy()
