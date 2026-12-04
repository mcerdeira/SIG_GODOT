extends GMInst
## Objeto GML: fake_bear

var attack = null
var attacked = null
var count = null
var dir = null
var i = null
var init_speed = null
var parent = null


func _init() -> void:
	obj = "fake_bear"
	sprite_index = "boss3front_spr"
	depth = 0.0
	visible = true


func create():
	var l_a = null
	parent = null
	init_speed = 2.0
	image_speed = 0.1
	count = 1.2
	depth = (-999999.0)
	dir = (-1.0)
	attack = false
	attacked = false
	l_a = Snd.play("boss3_special", false)
	Snd.audio_sound_pitch(l_a, 0.3)
	Snd.audio_sound_gain(l_a, 0.0, 1000.0)


func step():
	var l_b = null
	var l_sc = null
	if (((not G.pause) and (not G.gameover))):
		if ((not attack)):
			if (G.eq(dir, (-1.0))):
				image_xscale -= (init_speed / float(G.room_speed))
				image_yscale -= (init_speed / float(G.room_speed))
				if ((float(image_xscale) <= 0.1)):
					dir = 1.0
					Snd.audio_stop_sound("boss3_special")
					l_b = Snd.play("boss3_special", false)
					Snd.audio_sound_pitch(l_b, 0.7)
				image_alpha -= (2.0 / float(G.room_speed))
			else:
				if ((float(image_alpha) < 1.0)):
					image_alpha += (1.0 / float(G.room_speed))
				image_xscale += (init_speed / float(G.room_speed))
				image_yscale += (init_speed / float(G.room_speed))
				if (((float(image_xscale) >= 1.0) and (not G.eq(image_alpha, 1.0)))):
					image_alpha = 1.0
				if ((float(init_speed) < 5.0)):
					init_speed += (10.0 / float(G.room_speed))
				x -= (100.0 / float(G.room_speed))
				y -= (100.0 / float(G.room_speed))
				if ((float(image_xscale) >= 11.0)):
					attack = true
					visible = false
		elif ((not attacked)):
			i = 0.0
			while (float(i) < float(G.choose([20.0, 15.0, 13.0, 10.0, 30.0]))):
				l_b = G.instance_create(G.irandom((G.disp_W - G.sprite_get_width("boss3_spr"))), 0.0, "enemybullet")
				l_sc = G.irandom(3.0)
				l_b.style = "bulletminiboss32"
				l_b.go_str = true
				l_b.sprite_index = "enemybullet32_spr"
				l_b.image_speed = 0.4
				l_b.image_xscale = (2.0 + l_sc)
				l_b.image_yscale = (2.0 + l_sc)
				l_b.image_angle = 90.0
				i += 1.0
			Snd.audio_stop_sound("boss3_special")
			Snd.play("boss3_shoot3", false)
			attacked = true
		else:
			count -= (1.0 / float(G.room_speed))
			if (G.eq(count, 0.0)):
				G.instance_activate_object(parent)
				parent.bombcount = 0.0
				self.instance_destroy()
