extends GMInst
## Objeto GML: ship_manager

var count = null
var part_flag = null
var target = null
var white_count = null


func _init() -> void:
	obj = "ship_manager"
	sprite_index = ""
	depth = -999999999.0
	visible = true


func create():
	target = null
	count = 0.0
	white_count = 0.0
	part_flag = false
	G.fakepause = true
	G.pause = true
	G.backgroundspeed = G.bg_hspeed[int(1.0)]
	G.backgroundspeed2 = G.bg_hspeed[int(2.0)]
	G.bg_hspeed[int(1.0)] = 0.0
	G.bg_hspeed[int(2.0)] = 0.0
	for _w79 in G.with_iter(("game_music_ctrl")):
		if _w79.destroyed or not _w79.gm_active:
			continue
		_w79.user_event(int(6.0))


func step():
	if ((float(count) < 1.0)):
		count += (1.0 / float(G.room_speed))
	elif ((float(white_count) <= 0.0)):
		Snd.play("engage_snd", false)
		white_count = 2.0


func draw():
	var l_sm = null
	if ((float(white_count) > 0.0)):
		G.draw_set_color(G.c_white)
		G.draw_rectangle(0.0, 0.0, G.disp_W, G.disp_H, 0.0)
		white_count -= 1.0
		if ((float(white_count) <= 0.0)):
			l_sm = G.instance_create(target.x, (target.y + 64.0), "ship_obj")
			l_sm.parent = target
			target.ship_object = l_sm
			target.transforming = false
			target.supership = 1.0
			G.bg_hspeed[int(1.0)] = G.backgroundspeed
			G.bg_hspeed[int(2.0)] = G.backgroundspeed2
			G.pause = false
			G.fakepause = false
			for _w80 in G.with_iter(("game_music_ctrl")):
				if _w80.destroyed or not _w80.gm_active:
					continue
				_w80.user_event(int(3.0))
			self.instance_destroy()
	else:
		G.draw_sprite_ext("ship_spr", G.choose([0.0, 4.0]), target.x, (target.y + 64.0), 1.0, 1.0, 0.0, G.c_white, 1.0)
