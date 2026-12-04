extends GMInst
## Objeto GML: shield_manager

var count = null
var part_flag = null
var target = null
var white_count = null


func _init() -> void:
	obj = "shield_manager"
	sprite_index = ""
	depth = -999999999.0
	visible = true


func create():
	target = null
	count = 80.0
	white_count = 0.0
	part_flag = false
	G.fakepause = true
	G.pause = true
	G.backgroundspeed = G.bg_hspeed[int(1.0)]
	G.backgroundspeed2 = G.bg_hspeed[int(2.0)]
	G.bg_hspeed[int(1.0)] = 0.0
	G.bg_hspeed[int(2.0)] = 0.0
	for _w75 in G.with_iter(("game_music_ctrl")):
		if _w75.destroyed or not _w75.gm_active:
			continue
		_w75.user_event(int(6.0))


func step():
	var l_sep = null
	var l_p = null
	if ((not part_flag)):
		l_sep = 700.0
		part_flag = true
		l_p = G.instance_create((target.x - l_sep), (target.y - l_sep), "shield_part")
		l_p.sprite_index = "roboto1_spr"
		l_p.t_x = target.x
		l_p.t_y = target.y
		l_p.target = target
		l_p.image_xscale = 2.0
		l_p.image_yscale = 2.0
		l_sep += 100.0
		l_p = G.instance_create((target.x + l_sep), (target.y - l_sep), "shield_part")
		l_p.sprite_index = "roboto2_spr"
		l_p.t_x = target.x
		l_p.t_y = target.y
		l_p.target = target
		l_p.image_xscale = 2.0
		l_p.image_yscale = 2.0
		l_sep += 50.0
		l_p = G.instance_create((target.x - l_sep), (target.y + l_sep), "shield_part")
		l_p.sprite_index = "roboto3_spr"
		l_p.t_x = target.x
		l_p.t_y = target.y
		l_p.target = target
		l_p.image_xscale = 2.0
		l_p.image_yscale = 2.0
		l_sep += 200.0
		l_p = G.instance_create((target.x + l_sep), (target.y + l_sep), "shield_part")
		l_p.sprite_index = "roboto4_spr"
		l_p.t_x = target.x
		l_p.t_y = target.y
		l_p.target = target
		l_p.image_xscale = 2.0
		l_p.image_yscale = 2.0
	if ((float(white_count) <= 0.0)):
		if (G.eq(G.instance_number("shield_part"), 0.0)):
			Snd.play("maxpower_snd", false)
			white_count = 2.0


func draw():
	if ((float(white_count) > 0.0)):
		G.draw_set_color(G.c_white)
		G.draw_rectangle(0.0, 0.0, G.disp_W, G.disp_H, 0.0)
		white_count -= 1.0
		if ((float(white_count) <= 0.0)):
			target.shielded = G.shielded_TIME
			target.transforming = false
			G.bg_hspeed[int(1.0)] = G.backgroundspeed
			G.bg_hspeed[int(2.0)] = G.backgroundspeed2
			G.pause = false
			G.fakepause = false
			for _w76 in G.with_iter(("game_music_ctrl")):
				if _w76.destroyed or not _w76.gm_active:
					continue
				_w76.user_event(int(3.0))
			self.instance_destroy()
