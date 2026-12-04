extends GMInst
## Objeto GML: ship_obj

var count = null
var damage_imgtime = null
var die = null
var drawnImageIndex = null
var drawnImageNumber = null
var drawnImageSpeed = null
var expansive = null
var explodetime = null
var flag = null
var hitted = null
var hittedtime = null
var life = null
var out_f_count = null
var parent = null
var playerhurt = null
var shootspark = null
var shootspark_C = null
var style = null
var turn_into_gun = null
var x_acum = null


func _init() -> void:
	obj = "ship_obj"
	sprite_index = "ship_spr"
	depth = 0.0
	visible = true
	has_outside = true
	has_boundary = true


func create():
	explodetime = 0.0
	drawnImageIndex = (-1.0)
	drawnImageSpeed = (-1.0)
	drawnImageNumber = (-1.0)
	damage_imgtime = 0.0
	shootspark = false
	shootspark_C = 0.0
	parent = null
	style = "ship"
	expansive = false
	playerhurt = false
	life = 3.0
	die = false
	count = 0.0
	hittedtime = 0.0
	hitted = false
	turn_into_gun = false
	flag = false
	x_acum = 0.0
	out_f_count = 10.0
	image_speed = 0.1
	depth = 0.0


func step():
	if (((not G.pause) and (not G.gameover))):
		if (turn_into_gun):
			if ((not flag)):
				flag = true
				image_angle = (-25.0)
				parent.supership = 0.0
				die = true
				parent.gun = ""
				for _w81 in G.with_iter((parent)):
					if _w81.destroyed or not _w81.gm_active:
						continue
					_w81.user_event(int(12.0))
				parent.gun = parent.prev_gun
				parent.prev_gun = ""
				for _o82 in G.all("game_obj"):
					_o82.white_count = 2.0
				if ((parent.gun == "jedi")):
					parent.shootspark = false
					parent.shootspark_C = 0.0
					for _w83 in G.with_iter((parent)):
						if _w83.destroyed or not _w83.gm_active:
							continue
						_w83.user_event(int(12.0))
				parent.permashoot = 0.0
				parent.jedishoot = false
				parent.jedirelease = false
				parent.shootdelay = 0.0
				parent.ship_object = null
			x += ((((G.time * 2.0)) / float(G.room_speed)))
			x_acum += ((((G.time * 2.0)) / float(G.room_speed)))
			if ((float(x_acum) >= 1000.0)):
				self.user_event(int(15.0))
			if ((float(image_angle) > 360.0)):
				image_angle = (image_angle - 360.0)
			if (G.eq(G.time, G.timeT)):
				image_angle += (600.0 / float(G.room_speed))
			else:
				image_angle += (150.0 / float(G.room_speed))
		elif ((not die)):
			shootspark = parent.shootspark
			x = parent.x
			y = (parent.y + 64.0)
			if (G.eq(depth, 0.0)):
				depth = (parent.depth - 100.0)
			if ((float(hittedtime) > 0.0)):
				hittedtime -= (1.0 / float(G.room_speed))
				if ((float(hittedtime) <= 0.0)):
					hitted = false
			if ((float(life) < 3.0)):
				if ((float(explodetime) <= 0.0)):
					var _sw84 = (life)
					if G.eq(_sw84, 2.0):
						S.doAExplosionN(self, G.choose([1.0, 2.0]))
						explodetime = 1.0
					elif G.eq(_sw84, 1.0):
						S.doAExplosionN(self, G.choose([3.0, 4.0]))
						explodetime = 0.5
				else:
					explodetime -= (1.0 / float(G.room_speed))
		else:
			y += (250.0 / float(G.room_speed))
			x += (30.0 / float(G.room_speed))
			if ((float(count) <= 0.0)):
				count = 0.5
				style = "die_ship"
				S.doAExplosion(self)
			else:
				count -= (1.0 / float(G.room_speed))
		if ((float(damage_imgtime) > 0.0)):
			damage_imgtime -= (5.0 / float(G.room_speed))


func boundary_view():
	if (turn_into_gun):
		out_f_count -= 1.0
		if ((float(out_f_count) <= 0.0)):
			self.user_event(int(15.0))


func outside_view():
	self.instance_destroy()


func _ev_user15():
	G.instance_create(x, y, "big_explode_obj")
	self.instance_destroy()


func _ev_user10():
	life += 1.0
	if ((float(life) > 3.0)):
		life = 3.0
	var _sw85 = (life)
	if G.eq(_sw85, 3.0):
		sprite_index = "ship_spr"
	elif G.eq(_sw85, 2.0):
		sprite_index = "ship2_spr"
	elif G.eq(_sw85, 1.0):
		sprite_index = "ship3_spr"


func _ev_user0():
	var l_t = null
	if ((not hitted)):
		if ((not turn_into_gun)):
			S.StartShake(self, 0.7)
			hitted = true
			hittedtime = 1.5
			damage_imgtime = 1.5
			life -= 1.0
			for _o86 in G.all("game_obj"):
				_o86.player_hit = 1.0
			l_t = Snd.play("missile_snd", false)
			Snd.audio_sound_pitch(l_t, 0.2)
			var _sw87 = (life)
			if G.eq(_sw87, 2.0):
				sprite_index = "ship2_spr"
			elif G.eq(_sw87, 1.0):
				sprite_index = "ship3_spr"
			if ((float(life) <= 0.0)):
				image_angle = (-25.0)
				parent.supership = 0.0
				die = true
				parent.gun = ""
				for _w88 in G.with_iter((parent)):
					if _w88.destroyed or not _w88.gm_active:
						continue
					_w88.user_event(int(12.0))
				parent.gun = parent.prev_gun
				parent.prev_gun = ""
				for _o89 in G.all("game_obj"):
					_o89.white_count = 2.0
				if ((parent.gun == "jedi")):
					parent.shootspark = false
					parent.shootspark_C = 0.0
					for _w90 in G.with_iter((parent)):
						if _w90.destroyed or not _w90.gm_active:
							continue
						_w90.user_event(int(12.0))
				parent.permashoot = 0.0
				parent.jedishoot = false
				parent.jedirelease = false
				parent.shootdelay = 0.0
				parent.ship_object = null


func draw():
	if (G.eq(drawnImageIndex, (-1.0))):
		drawnImageIndex = 0.0
		drawnImageSpeed = image_speed
		drawnImageNumber = (image_number - 1.0)
		if (G.eq(drawnImageNumber, (-1.0))):
			drawnImageNumber = 0.0
	if (turn_into_gun):
		G.draw_sprite_ext(sprite_index, G.choose([0.0, 4.0]), x, y, image_xscale, image_yscale, image_angle, G.c_white, image_alpha)
	elif ((float(damage_imgtime) > 0.0)):
		G.draw_sprite_ext(sprite_index, drawnImageNumber, x, y, image_xscale, image_yscale, image_angle, G.c_white, image_alpha)
	else:
		G.draw_sprite_ext(sprite_index, drawnImageIndex, x, y, image_xscale, image_yscale, image_angle, G.c_white, image_alpha)
	if ((float(drawnImageSpeed) > 0.0)):
		drawnImageIndex = fmod(((drawnImageIndex + drawnImageSpeed)), drawnImageNumber)


func user_event(n: int):
	match n:
		0:
			_ev_user0()
		10:
			_ev_user10()
		15:
			_ev_user15()
