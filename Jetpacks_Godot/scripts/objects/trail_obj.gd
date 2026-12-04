extends GMInst
## Objeto GML: trail_obj

var arrow_fall = null
var damage = null
var expansive = null
var life = null
var parent = null
var playerhurt = null
var style = null


func _init() -> void:
	obj = "trail_obj"
	sprite_index = "tentacle_spr"
	depth = 0.0
	visible = true


func create():
	arrow_fall = false
	parent = null
	life = 1.5
	style = ""
	expansive = false
	playerhurt = false
	damage = 0.0


func step():
	var l_turn = null
	var l_inst = null
	if (((not G.pause) and (not G.gameover))):
		if (G.instance_exists(parent)):
			l_turn = G.point_direction(x, y, parent.x, parent.y)
			image_angle = l_turn
		life -= (1.0 / float(G.room_speed))
		if ((float(life) <= 0.0)):
			self.instance_destroy()
		l_inst = self.instance_place(x, y, "player")
		if ((l_inst != null)):
			if ((float(l_inst.shielded) > 0.0)):
				pass
			else:
				for _w102 in G.with_iter((l_inst)):
					if _w102.destroyed or not _w102.gm_active:
						continue
					_w102.user_event(int(0.0))


func _ev_user0():
	if (G.eq(G.irandom(3.0), 0.0)):
		S.doAExplosion(self)
	self.instance_destroy()


func user_event(n: int):
	match n:
		0:
			_ev_user0()
