extends GMInst
## Objeto GML: explosion

var DELAY = null
var expansive = null
var playerhurt = null


func _init() -> void:
	obj = "explosion"
	sprite_index = ""
	depth = 0.0
	visible = true


func create():
	var l_scale = null
	expansive = false
	playerhurt = false
	DELAY = 0.0
	image_speed = 0.0
	image_index = (-1.0)
	l_scale = G.choose([1.0, 1.0, 1.0, 1.5, 2.0])
	image_xscale = l_scale
	image_yscale = l_scale


func step():
	var l_inst = null
	if ((float(DELAY) > 0.0)):
		DELAY -= (10.0 / float(G.room_speed))
	if (((float(DELAY) <= 0.0) and G.eq(image_speed, 0.0))):
		if (expansive):
			sprite_index = "explosion_chain_spr"
		else:
			sprite_index = "explosion_spr"
		if (playerhurt):
			sprite_index = "explosion_chain_nuke_spr"
		image_speed = G.choose([0.5, 1.0, 0.3])
	if (playerhurt):
		l_inst = self.instance_place(x, y, "player")
		if ((l_inst != null)):
			if (G.eq(l_inst.shielded, 0.0)):
				for _w32 in G.with_iter((l_inst)):
					if _w32.destroyed or not _w32.gm_active:
						continue
					_w32.user_event(int(0.0))
	if (expansive):
		l_inst = self.instance_place(x, y, "enemy_obj")
		if ((l_inst != null)):
			if (((l_inst.style != "shield") and G.eq(l_inst.boss, false))):
				l_inst.damage += 9999.0
				l_inst.expansive = true
				l_inst.playerhurt = playerhurt
	if (G.eq(image_index, 8.0)):
		self.instance_destroy()
