extends GMInst
## Objeto GML: big_explode_obj

var f_color = null
var flag = null
var fusion = null
var grow_con = null
var grow_speed = null
var isboss = null
var unpause = null


func _init() -> void:
	obj = "big_explode_obj"
	sprite_index = ""
	depth = 0.0
	visible = true


func create():
	unpause = false
	f_color = G.c_white
	grow_con = 0.0
	grow_speed = 500.0
	isboss = false
	flag = false
	fusion = false
	depth = (-10000.0)


func step():
	var l_t = null
	var l_i = null
	var l_p = null
	if (((not G.pause) and (not G.gameover))):
		if ((not isboss)):
			if (((not flag) and (not fusion))):
				flag = true
				l_t = Snd.play("super_explode", false)
				if ((not G.eq(G.time, G.timeT))):
					Snd.audio_sound_pitch(l_t, 0.5)
				l_t = Snd.play("super_explode2", false)
				if ((not G.eq(G.time, G.timeT))):
					Snd.audio_sound_pitch(l_t, 0.5)
			for _w1 in G.with_iter(("enemy_obj")):
				if _w1.destroyed or not _w1.gm_active:
					continue
				_w1.user_event(int(13.0))
			grow_con += (grow_speed / float(G.room_speed))
			if ((float(grow_con) > 1500.0)):
				if ((fusion and unpause)):
					l_i = 0.0
					while (float(l_i) < float(G.instance_number("player"))):
						l_p = G.instance_find("player", l_i)
						if ((l_p.v_name == "p1")):
							l_p.visible = true
						l_i += 1.0
					G.fakepause = false
					G.weapon_sign = "FUSION!!!!"
					G.weapon_sign_time = 1.2
					Snd.play("fusion_voice_snd", false)
					Snd.audio_resume_sound(G.Main_Theme_ID)
				self.instance_destroy()
		else:
			grow_con += (((500.0 * 2.0)) / float(G.room_speed))
			if ((float(grow_con) > 1500.0)):
				self.instance_destroy()


func draw():
	if ((not fusion)):
		G.draw_set_alpha(G.choose([0.3, 0.5, 0.2, 1.0]))
	if (((not isboss) and (not fusion))):
		G.draw_set_color(G.choose([G.c_white, G.c_yellow, G.c_black]))
	else:
		G.draw_set_color(f_color)
	G.draw_circle(x, y, grow_con, false)
	G.draw_set_alpha(1.0)
