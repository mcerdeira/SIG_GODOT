extends GMInst
## Objeto GML: snake_body

var arrow_fall = null
var damage = null
var expansive = null
var playerhurt = null
var style = null


func _init() -> void:
	obj = "snake_body"
	sprite_index = "snake_body_spr"
	depth = 0.0
	visible = true


func create():
	style = ""
	damage = 0.0
	expansive = false
	arrow_fall = false
	playerhurt = false


func step():
	var l_inst = null
	if (((not G.pause) and (not G.gameover))):
		if ((not G.instance_exists("obj_rtype_outslay_head1"))):
			S.doAExplosion(self)
			self.instance_destroy()
		l_inst = self.instance_place(x, y, "player")
		if ((l_inst != null)):
			if ((float(l_inst.shielded) > 0.0)):
				pass
			else:
				for _w91 in G.with_iter((l_inst)):
					if _w91.destroyed or not _w91.gm_active:
						continue
					_w91.user_event(int(0.0))
