extends GMInst
## Objeto GML: star

var mspeed = null


func _init() -> void:
	obj = "star"
	sprite_index = "star_spr"
	depth = 0.0
	visible = true


func create():
	var l_sc = null
	mspeed = (-1.0)
	l_sc = G.choose([1.0, 1.0, 2.0, 1.5])
	image_xscale = l_sc
	image_yscale = l_sc


func step():
	var l_inst = null
	if (((not G.pause) and (not G.gameover))):
		if (G.eq(speed, 0.0)):
			self.move_towards_point(G.BOSS5FORCE_X, G.BOSS5FORCE_Y, mspeed)
		elif (G.eq(G.time, G.timeT)):
			speed = mspeed
		else:
			speed = (mspeed / float(4.0))
		l_inst = self.instance_place(x, y, "enemy_obj")
		if ((l_inst != null)):
			if (l_inst.boss):
				self.instance_destroy()
		if ((not G.BOSS5FORCE)):
			self.instance_destroy()
	else:
		speed = 0.0
