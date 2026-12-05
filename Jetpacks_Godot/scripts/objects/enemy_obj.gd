extends GMInst
## Objeto GML: enemy_obj

var Tcount = null
var activedelay = null
var acumulator = null
var acumulatortotal = null
var alive = null
var angle = null
var arraydir = null
var arrow_fall = null
var arrowed = null
var attackcount = null
var attacktime = null
var attacktype = null
var audio1 = null
var audio2 = null
var bigexplode = null
var bombcount = null
var boss = null
var boss5_timer = null
var bossOK = null
var bulleto = null
var changecount = null
var child = null
var count = null
var damage = null
var damage_imgtime = null
var delaymove = null
var delaysound = null
var dir = null
var dir_new = null
var dir_now = null
var dirx = null
var diry = null
var displayexp = null
var drawnImageIndex = null
var drawnImageNumber = null
var drawnImageSpeed = null
var expansive = null
var fakebullet = null
var flag = null
var follow = null
var forcedamage = null
var i = null
var index = null
var init_speed = null
var jump = null
var laugh = null
var life = null
var link = null
var linkX = null
var linkY = null
var lock_y = null
var nextdgr = null
var nodamage = null
var oldspeed = null
var playerhurt = null
var point = null
var posx = null
var posy = null
var punch_y = null
var punched = null
var rad_x1 = null
var rad_x2 = null
var radius = null
var rebouncing = null
var rebouncing_speed = null
var returnX = null
var rico = null
var rotate = null
var rotspeed = null
var shoot_kind = null
var shoot_snd_ID = null
var shootdelay = null
var shootdestroyer = null
var shootspark = null
var shootspark_C = null
var special2 = null
var special_attack = null
var spriteheight = null
var standby = null
var style = null
var sw = null
var sword = null
var target = null
var tentacle_L = null
var tentacle_R = null
var tentaclemove = null
var tentacleshoot = null
var tentaclex = null
var tentacley = null
var tentstyle = null
var timer = null
var timetotal = null
var total = null
var totaldgr = null
var tspeed = null
var weapontime = null
var xmove = null
var ych = null
var ymove = null
var yseek = null


func _init() -> void:
	obj = "enemy_obj"
	sprite_index = "lolo"
	depth = 0.0
	visible = true
	has_outside = true
	has_boundary = true


func create():
	init_speed = 1.0
	bulleto = null
	child = null
	weapontime = 0.0
	delaysound = 0.0
	rotate = false
	expansive = false
	playerhurt = false
	audio1 = false
	audio2 = false
	rad_x1 = 0.0
	rad_x2 = 0.0
	point = 0.0
	special2 = false
	boss5_timer = 0.0
	arrow_fall = false
	standby = false
	shootspark_C = 0.0
	shootspark = false
	special_attack = false
	Tcount = 0.0
	lock_y = false
	sword = null
	attacktype = 0.0
	rebouncing = false
	rebouncing_speed = 100.0
	bombcount = 0.0
	shootdelay = 0.0
	shoot_kind = (-1.0)
	forcedamage = 0.0
	rotspeed = 0.0
	punched = false
	punch_y = 0.0
	arrowed = false
	jump = false
	xmove = 0.0
	drawnImageIndex = (-1.0)
	drawnImageSpeed = (-1.0)
	drawnImageNumber = (-1.0)
	spriteheight = (-1.0)
	activedelay = 0.5
	ymove = 0.0
	dirx = (-1.0)
	diry = (-1.0)
	style = ""
	life = 0.0
	angle = 0.0
	damage = 0.0
	timer = 0.0
	timetotal = 0.2
	count = 0.0
	flag = false
	yseek = 0.0
	sw = 0.0
	nodamage = false
	shootdestroyer = false
	link = null
	linkX = 0.0
	linkY = 0.0
	bossOK = false
	damage_imgtime = 0.0
	bigexplode = false
	acumulator = 0.0
	acumulatortotal = 0.0
	follow = null
	alive = true
	boss = false
	rico = false
	image_speed = 0.0
	tentacle_L = 0.0
	tentacle_R = 0.0
	delaymove = 0.0
	tentaclex = 0.0
	tentacley = 0.0
	tentacleshoot = false
	tentaclemove = false
	tspeed = 0.0
	radius = 0.0
	tentstyle = ""
	posx = G.aset(posx, 0.0, 0.0)
	posy = G.aset(posy, 0.0, 0.0)
	angle = G.aset(angle, 0.0, 0.0)
	changecount = 0.0
	index = 0.0
	total = 0.0
	arraydir = (-1.0)
	angle = 0.0
	dir = (-1.0)
	nextdgr = 0.0
	totaldgr = 0.0
	attacktime = 0.0
	returnX = 0.0
	attackcount = 0.0
	laugh = 1.0
	fakebullet = false
	style = ""
	target = false
	oldspeed = 0.0


func destroy_event():
	if ((style == "armor")):
		G.uniqueCount = 0.0
	if ((style == "turtle")):
		G.uniqueTurtle = 0.0
	if ((style == "wall")):
		G.uniqueWall = 0.0
	if ((style == "metaenemy")):
		G.uniqueMeta = 0.0
	if ((style == "lasers")):
		G.uniqueLaser = 0.0
	for _w7 in G.with_iter((bulleto)):
		if _w7.destroyed or not _w7.gm_active:
			continue
		_w7.instance_destroy()


func step():
	var l_m_speed = null
	var l_p = null
	var l_snd = null
	var l_mult = null
	var l_t = null
	var l_r = null
	var l_m = null
	var l_xx = null
	var l_yy = null
	var l_delta = null
	var l_spd = null
	var l_ch = null
	var l_e = null
	var l_inst = null
	if ((((not G.pause) and (not G.gameover)) and alive)):
		if ((float(shootdelay) > 0.0)):
			shootdelay -= (1.0 / float(G.room_speed))
		var _sw8 = (style)
		var _ci9 = -1
		if (typeof(_sw8) == TYPE_STRING and _sw8 == "metaenemy"):
			_ci9 = 0
		elif (typeof(_sw8) == TYPE_STRING and _sw8 == "bigfat"):
			_ci9 = 1
		elif (typeof(_sw8) == TYPE_STRING and _sw8 == "wall"):
			_ci9 = 2
		elif (typeof(_sw8) == TYPE_STRING and _sw8 == "lasers"):
			_ci9 = 3
		elif (typeof(_sw8) == TYPE_STRING and _sw8 == "meteor"):
			_ci9 = 4
		elif (typeof(_sw8) == TYPE_STRING and _sw8 == "fly"):
			_ci9 = 5
		elif (typeof(_sw8) == TYPE_STRING and _sw8 == "fly2"):
			_ci9 = 6
		elif (typeof(_sw8) == TYPE_STRING and _sw8 == "snaky"):
			_ci9 = 7
		elif (typeof(_sw8) == TYPE_STRING and _sw8 == "train2"):
			_ci9 = 8
		elif (typeof(_sw8) == TYPE_STRING and _sw8 == "train"):
			_ci9 = 9
		elif (typeof(_sw8) == TYPE_STRING and _sw8 == "megashield"):
			_ci9 = 10
		elif (typeof(_sw8) == TYPE_STRING and _sw8 == "littleshield"):
			_ci9 = 11
		elif (typeof(_sw8) == TYPE_STRING and _sw8 == "shield"):
			_ci9 = 12
		elif (typeof(_sw8) == TYPE_STRING and _sw8 == "tentacle"):
			_ci9 = 13
		elif (typeof(_sw8) == TYPE_STRING and _sw8 == "bulletminiboss1"):
			_ci9 = 14
		elif (typeof(_sw8) == TYPE_STRING and _sw8 == "metabulet1"):
			_ci9 = 15
		elif (typeof(_sw8) == TYPE_STRING and _sw8 == "bulletboss5"):
			_ci9 = 16
		elif (typeof(_sw8) == TYPE_STRING and _sw8 == "bulletminiboss3"):
			_ci9 = 17
		elif (typeof(_sw8) == TYPE_STRING and _sw8 == "boss1"):
			_ci9 = 18
		elif (typeof(_sw8) == TYPE_STRING and _sw8 == "boss2"):
			_ci9 = 19
		elif (typeof(_sw8) == TYPE_STRING and _sw8 == "boss3"):
			_ci9 = 20
		elif (typeof(_sw8) == TYPE_STRING and _sw8 == "boss4"):
			_ci9 = 21
		elif (typeof(_sw8) == TYPE_STRING and _sw8 == "bosshit4"):
			_ci9 = 22
		elif (typeof(_sw8) == TYPE_STRING and _sw8 == "boss5"):
			_ci9 = 23
		elif (typeof(_sw8) == TYPE_STRING and _sw8 == "miniboss1"):
			_ci9 = 24
		elif (typeof(_sw8) == TYPE_STRING and _sw8 == "miniboss2"):
			_ci9 = 25
		elif (typeof(_sw8) == TYPE_STRING and _sw8 == "miniboss3"):
			_ci9 = 26
		elif (typeof(_sw8) == TYPE_STRING and _sw8 == "miniboss4"):
			_ci9 = 27
		elif (typeof(_sw8) == TYPE_STRING and _sw8 == "miniboss5"):
			_ci9 = 28
		elif (typeof(_sw8) == TYPE_STRING and _sw8 == "armor"):
			_ci9 = 29
		elif (typeof(_sw8) == TYPE_STRING and _sw8 == "mover"):
			_ci9 = 30
		elif (typeof(_sw8) == TYPE_STRING and _sw8 == "seeker"):
			_ci9 = 31
		elif (typeof(_sw8) == TYPE_STRING and _sw8 == "flying_nuke"):
			_ci9 = 32
		elif (typeof(_sw8) == TYPE_STRING and _sw8 == "turtle_cannon"):
			_ci9 = 33
		elif (typeof(_sw8) == TYPE_STRING and _sw8 == "turtle"):
			_ci9 = 34
		elif (typeof(_sw8) == TYPE_STRING and _sw8 == "dumb"):
			_ci9 = 35
		while _ci9 >= 0:
			if _ci9 <= 0:
				if ((float(y) > float(ymove))):
					y -= (((G.time / float(5.0))) / float(G.room_speed))
					if ((not G.eq(depth, 1.0))):
						depth = 1.0
					if ((not G.eq(sprite_index, "meta_spr"))):
						sprite_index = "meta_spr"
					activedelay = 4.0
				else:
					if (nodamage):
						nodamage = false
					ymove = 90000.0
					if ((float(activedelay) > 0.0)):
						if ((not G.eq(sprite_index, "metab_spr"))):
							sprite_index = "metab_spr"
						activedelay -= (1.0 / float(G.room_speed))
						if (G.eq(shoot_kind, (-1.0))):
							shoot_kind = G.choose([0.0, 1.0])
						S.enemyShoot(self)
					else:
						y += (((G.time / float(5.0))) / float(G.room_speed))
						if ((not G.eq(sprite_index, "meta_spr"))):
							sprite_index = "meta_spr"
				break
			if _ci9 <= 1:
				if (arrowed):
					l_m_speed = 1.5
				else:
					l_m_speed = 3.0
				if ((float(timer) <= 0.0)):
					timer = 5.0
					l_p = G.instance_nearest(x, y, "player")
					self.move_towards_point(l_p.x, l_p.y, l_m_speed)
				else:
					timer -= (1.0 / float(G.room_speed))
				break
			if _ci9 <= 2:
				x -= (((G.time / float(2.0))) / float(G.room_speed))
				if ((not Snd.audio_is_playing("hum_snd"))):
					l_snd = Snd.play("hum_snd", false)
					if ((not G.eq(G.time, G.timeT))):
						Snd.audio_sound_pitch(l_snd, 0.5)
				break
			if _ci9 <= 3:
				x -= (((G.time / float(6.0))) / float(G.room_speed))
				if (((child != null) and G.instance_exists(child))):
					if ((float(timer) > 0.0)):
						if (G.eq(G.time, G.timeT)):
							timer -= (((0.8 * 2.0)) / float(G.room_speed))
						else:
							timer -= (((0.4 * 2.0)) / float(G.room_speed))
						if ((float(timer) <= 0.0)):
							attacktime = 1.0
						if ((float(timer) <= 0.1)):
							if (G.eq(image_speed, 0.0)):
								image_speed = 0.5
								drawnImageSpeed = 0.5
								child.image_speed = 0.5
								child.drawnImageSpeed = 0.5
					else:
						if ((bulleto == null)):
							l_snd = Snd.play("dual_laser_snd", false)
							if ((not G.eq(G.time, G.timeT))):
								Snd.audio_sound_pitch(l_snd, 0.3)
							bulleto = G.instance_create(x, y, "enemybullet")
							bulleto.sprite_index = "laser_bullet_spr"
							bulleto.image_yscale = (get("scale") * 2.0)
							bulleto.image_speed = 0.2
							bulleto.style = "laserbullet"
						if (G.instance_exists(bulleto)):
							bulleto.x = x
						attacktime -= (1.0 / float(G.room_speed))
						if ((float(attacktime) <= 0.0)):
							for _w10 in G.with_iter((bulleto)):
								if _w10.destroyed or not _w10.gm_active:
									continue
								_w10.instance_destroy()
							bulleto = null
							timer = 1.5
							image_speed = 0.0
							image_index = 0.0
							drawnImageSpeed = 0.0
							child.drawnImageSpeed = 0.0
							child.image_speed = 0.0
							child.image_index = 0.0
				break
			if _ci9 <= 4:
				x -= ((G.time) / float(G.room_speed))
				if ((float(image_angle) > 360.0)):
					image_angle = (image_angle - 360.0)
				if (G.eq(G.time, G.timeT)):
					image_angle += (rotspeed / float(G.room_speed))
				else:
					image_angle += (((rotspeed / float(4.0))) / float(G.room_speed))
				break
			if _ci9 <= 5:
				if ((float(x) <= float(G.disp_W))):
					if (G.eq(G.time, G.timeT)):
						angle += 0.1
						l_mult = 10.0
						if (arrowed):
							l_mult = 2.0
					else:
						angle += (0.1 / float(2.0))
						l_mult = 5.0
						if (arrowed):
							l_mult = 1.0
					x += (cos(angle) * l_mult)
					y += (sin(angle) * l_mult)
				if (arrowed):
					x -= (((G.time / float(5.0))) / float(G.room_speed))
				else:
					x -= ((G.time) / float(G.room_speed))
				break
			if _ci9 <= 6:
				if (G.eq(G.time, G.timeT)):
					l_mult = 5.0
				else:
					l_mult = 2.5
				if (arrowed):
					l_mult = (l_mult / float(4.0))
				angle += 0.1
				x += ((cos(angle) * l_mult) * dir)
				y += ((sin(angle) * l_mult) * dir)
				if (arrowed):
					x -= (((G.time / float(6.0))) / float(G.room_speed))
				else:
					x -= ((G.time) / float(G.room_speed))
				break
			if _ci9 <= 7:
				if ((float(count) <= 0.0)):
					l_t = G.instance_create(x, y, "trail_obj")
					l_t.parent = self
					l_t.sprite_index = "snaky_tail_spr"
					l_t.image_speed = 0.1
					count = 1.0
				else:
					count -= (G.time / float(G.room_speed))
				if ((float(y) < float(G.disp_H))):
					if ((float(activedelay) > 0.0)):
						activedelay -= (1.0 / float(G.room_speed))
						y -= (((G.time / float(2.0))) / float(G.room_speed))
					elif ((float(xmove) > 0.0)):
						xmove -= (5.0 / float(G.room_speed))
						x -= (((((G.time / float(2.0))) / float(G.room_speed))) * dirx)
						if (G.eq(diry, (-1.0))):
							ymove = (2.0 * 2.0)
							l_r = 0.0
							if ((float(G.level) > 4.0)):
								l_r = 50.0
							else:
								l_r = 100.0
							if (G.eq(G.irandom(l_r), 0.0)):
								S.enemyShoot(self)
						else:
							ymove = (1.0 * 2.0)
					else:
						xmove = 0.0
						ymove -= (5.0 / float(G.room_speed))
						y += (((((G.time / float(2.0))) / float(G.room_speed))) * diry)
						if ((float(ymove) <= 0.0)):
							dirx *= (-1.0)
							diry *= (-1.0)
							ymove = 0.0
							xmove = (3.0 * 2.0)
				else:
					diry = 1.0
					dirx = 1.0
					y -= (((G.time / float(2.0))) / float(G.room_speed))
				break
			if _ci9 <= 8:
				if ((float(count) <= 0.0)):
					l_t = G.instance_create(x, y, "trail_obj")
					l_t.parent = self
					l_t.sprite_index = "train_tail_spr"
					l_t.image_speed = 0.1
					count = 1.0
				else:
					count -= (G.time / float(G.room_speed))
				if ((float(x) < float(G.disp_W))):
					if ((float(activedelay) > 0.0)):
						activedelay -= (1.0 / float(G.room_speed))
						x -= (((500.0 / float(2.0))) / float(G.room_speed))
					elif ((float(xmove) > 0.0)):
						if (G.eq(G.time, G.timeT)):
							xmove -= (5.0 / float(G.room_speed))
						else:
							xmove -= (((5.0 / float(3.0))) / float(G.room_speed))
						x -= (((((G.time / float(2.0))) / float(G.room_speed))) * dirx)
						ymove = 1.0
					else:
						xmove = 0.0
						if (G.eq(G.time, G.timeT)):
							ymove -= (5.0 / float(G.room_speed))
						else:
							ymove -= (((5.0 / float(3.0))) / float(G.room_speed))
						y += (((((G.time / float(2.0))) / float(G.room_speed))) * diry)
						if ((float(ymove) <= 0.0)):
							if (G.eq(count, 1.0)):
								dirx *= (-1.0)
								count = 0.0
							else:
								count += 1.0
							diry *= (-1.0)
							ymove = 0.0
							if (G.eq(dirx, (-1.0))):
								xmove = (1.0 * 3.0)
							else:
								xmove = (3.0 * 3.0)
				else:
					diry = 1.0
					dirx = 1.0
					count = 0.0
					xmove = (3.0 * 3.0)
					x -= (((500.0 / float(2.0))) / float(G.room_speed))
				break
			if _ci9 <= 9:
				if ((float(count) <= 0.0)):
					l_t = G.instance_create(x, y, "trail_obj")
					l_t.sprite_index = "train_tail_spr"
					l_t.image_speed = 0.1
					l_t.parent = self
					count = 1.0
				else:
					count -= (G.time / float(G.room_speed))
				if ((float(x) < float(G.disp_W))):
					if ((float(activedelay) > 0.0)):
						activedelay -= (1.0 / float(G.room_speed))
						x -= (((((500.0 / float(2.0))) / float(G.room_speed))) / float(2.0))
					elif ((float(xmove) > 0.0)):
						if (G.eq(G.time, G.timeT)):
							xmove -= (5.0 / float(G.room_speed))
						else:
							xmove -= (((5.0 / float(3.0))) / float(G.room_speed))
						x -= (((((G.time / float(2.0))) / float(G.room_speed))) * dirx)
						ymove = (1.0 * 3.0)
					else:
						xmove = 0.0
						if (G.eq(G.time, G.timeT)):
							ymove -= (5.0 / float(G.room_speed))
						else:
							ymove -= (((5.0 / float(3.0))) / float(G.room_speed))
						y += (((((G.time / float(2.0))) / float(G.room_speed))) * diry)
						if ((float(ymove) <= 0.0)):
							dirx *= (-1.0)
							diry *= (-1.0)
							ymove = 0.0
							if (G.eq(dirx, (-1.0))):
								xmove = (1.0 * 3.0)
							else:
								xmove = (3.0 * 3.0)
				else:
					diry = (1.0 * 3.0)
					dirx = (1.0 * 3.0)
					x -= (((500.0 / float(2.0))) / float(G.room_speed))
				break
			if _ci9 <= 10:
				if ((float(tentacley) > 0.0)):
					l_m = ((G.time) / float(G.room_speed))
					y += l_m
					tentacley -= l_m
				else:
					l_xx = linkX
					l_yy = linkY
					image_angle = G.point_direction(x, y, l_xx, l_yy)
					dir_now = G.point_direction(l_xx, l_yy, x, y)
					if (G.eq(G.time, G.timeT)):
						dir_new = ((dir_now + (tspeed)))
					else:
						dir_new = ((dir_now + ((tspeed / float(2.0)))))
					x = ((G.lengthdir_x(radius, dir_new) + l_xx))
					y = ((G.lengthdir_y(radius, dir_new) + l_yy))
				break
			if _ci9 <= 11:
				angle += 0.1
				l_xx = linkX
				l_yy = linkY
				x += (cos(angle) * 5.0)
				y += (sin(angle) * 5.0)
				image_angle = G.point_direction(x, y, l_xx, l_yy)
				if (G.eq(G.irandom(500.0), 0.0)):
					S.enemyShoot(self)
				break
			if _ci9 <= 12:
				if ((not visible)):
					visible = true
				if ((not (G.instance_exists(follow)))):
					S.doAExplosion(self)
					self.instance_destroy()
				else:
					l_xx = follow.x
					l_yy = follow.y
					l_delta = ((60.0 / float(1000000.0)) * G.delta_time)
					if (G.eq(G.time, G.timeT)):
						l_spd = ((7.0 * l_delta) * dir)
					else:
						l_spd = ((1.0 * l_delta) * dir)
					dir_now = G.point_direction(l_xx, l_yy, x, y)
					dir_new = ((dir_now + l_spd))
					totaldgr += absf((dir_now - dir_new))
					x = (G.lengthdir_x(radius, dir_new) + l_xx)
					y = (G.lengthdir_y(radius, dir_new) + l_yy)
					image_angle = G.point_direction(x, y, l_xx, l_yy)
					total += 1.0
					if ((float(totaldgr) >= 360.0)):
						totaldgr = 0.0
						S.enemyShoot(self)
					else:
						l_r = 0.0
						if ((float(G.level) > 3.0)):
							l_r = 200.0
						else:
							l_r = 400.0
						if (G.eq(G.irandom(l_r), 0.0)):
							S.enemyShoot(self)
				break
			if _ci9 <= 13:
				if ((not visible)):
					visible = true
				l_xx = linkX
				l_yy = linkY
				l_delta = ((60.0 / float(1000000.0)) * G.delta_time)
				if (G.eq(G.time, G.timeT)):
					l_spd = ((0.5 * l_delta) * dir)
				else:
					l_spd = ((0.1 * l_delta) * dir)
				dir_now = G.point_direction(l_xx, l_yy, x, y)
				dir_new = ((dir_now + l_spd))
				totaldgr += absf((dir_now - dir_new))
				x = (G.lengthdir_x(radius, dir_new) + l_xx)
				y = (G.lengthdir_y(radius, dir_new) + l_yy)
				image_angle = G.point_direction(x, y, l_xx, l_yy)
				total += 1.0
				if ((float(totaldgr) >= 90.0)):
					totaldgr = 0.0
					dir = (dir * (-1.0))
					if (tentacleshoot):
						S.enemyShoot(self)
				elif (tentacleshoot):
					if (G.eq(G.irandom(100.0), 0.0)):
						S.enemyShoot(self)
				break
			if _ci9 <= 14:
				if (G.eq(G.time, G.timeT)):
					speed = 5.0
				else:
					speed = 1.5
				if ((not target)):
					target = true
					if (G.eq(G.irandom(1.0), 0.0)):
						l_t = G.instance_furthest(x, y, "player")
					else:
						l_t = G.instance_nearest(x, y, "player")
					self.move_towards_point(l_t.x, l_t.y, 5.0)
				if (rotate):
					if ((float(image_angle) > 360.0)):
						image_angle = (image_angle - 360.0)
					if (G.eq(G.time, G.timeT)):
						image_angle += (600.0 / float(G.room_speed))
					else:
						image_angle += (150.0 / float(G.room_speed))
				break
			if _ci9 <= 15:
				if (G.eq(G.time, G.timeT)):
					speed = 5.0
				else:
					speed = 1.5
				if ((not target)):
					target = true
					if (G.eq(G.irandom(1.0), 0.0)):
						l_t = G.instance_furthest(x, y, "player")
					else:
						l_t = G.instance_nearest(x, y, "player")
					self.move_towards_point(l_t.x, l_t.y, 5.0)
				if ((float(image_angle) > 360.0)):
					image_angle = (image_angle - 360.0)
				if (G.eq(G.time, G.timeT)):
					image_angle += (50.0 / float(G.room_speed))
				else:
					image_angle += (5.0 / float(G.room_speed))
				break
			if _ci9 <= 16:
				if (G.eq(G.time, G.timeT)):
					speed = 3.0
				else:
					speed = 1.0
				if ((not target)):
					target = true
					if (G.eq(G.irandom(1.0), 0.0)):
						l_t = G.instance_furthest(x, y, "player")
					else:
						l_t = G.instance_nearest(x, y, "player")
					self.move_towards_point(l_t.x, l_t.y, 5.0)
			if _ci9 <= 17:
				if ((not rebouncing)):
					if (G.eq(G.time, G.timeT)):
						speed = 3.0
					else:
						speed = 1.0
					if ((not target)):
						target = true
						if (G.eq(G.irandom(1.0), 0.0)):
							l_t = G.instance_furthest(x, y, "player")
						else:
							l_t = G.instance_nearest(x, y, "player")
						self.move_towards_point(l_t.x, l_t.y, 5.0)
				elif (G.eq(G.time, G.timeT)):
					x += (rebouncing_speed / float(G.room_speed))
				else:
					x += (((rebouncing_speed / float(2.0))) / float(G.room_speed))
				break
			if _ci9 <= 18:
				if ((float((x + 128.0)) > float(G.disp_W))):
					x -= (((G.time / float(10.0))) / float(G.room_speed))
				else:
					if (bossOK):
						if (nodamage):
							nodamage = false
							S.timeLock(self, false)
							drawnImageIndex = 1.0
					if ((float(timer) > 0.0)):
						timer -= (1.0 / float(G.room_speed))
					else:
						timer = 0.1
						S.tentacleCtrl(self, x, y)
						if (bossOK):
							if (G.eq(G.time, G.timeT)):
								l_ch = 4.0
							else:
								l_ch = 18.0
							if (G.eq(G.irandom(l_ch), 0.0)):
								S.enemyShoot(self)
				break
			if _ci9 <= 19:
				break
			if _ci9 <= 20:
				if ((float(((x + ((sprite_width / float(2.0)))) + 10.0)) > float(G.disp_W))):
					sprite_index = "boss3_spr"
					x -= (((G.time / float(10.0))) / float(G.room_speed))
					returnX = x
				else:
					if (nodamage):
						bossOK = true
						S.timeLock(self, false)
						nodamage = false
					if ((float(delaysound) > 0.0)):
						delaysound -= (1.0 / float(G.room_speed))
					if ((float(bombcount) < 4.0)):
						if ((float(attacktime) < 5.0)):
							if ((float(attacktime) >= 4.0)):
								sprite_index = "boss3b_spr"
							else:
								sprite_index = "boss3_spr"
							if ((float(attacktime) < 2.0)):
								l_r = G.choose([5.0, 5.0, 3.0])
								if (G.eq(G.irandom(l_r), 0.0)):
									S.enemyShoot(self)
							if ((float(x) < float(returnX))):
								x += (((G.time * 5.0)) / float(G.room_speed))
								l_r = G.choose([5.0, 5.0, 3.0])
								if (G.eq(G.irandom(l_r), 0.0)):
									S.enemyShoot(self)
							elif ((not G.eq(attackcount, 0.0))):
								attacktime = 5.0
								attackcount -= 1.0
								bombcount += 1.0
							if (G.eq(sw, (-1.0))):
								y += (((G.time / float(4.0))) / float(G.room_speed))
							else:
								y -= (((G.time / float(4.0))) / float(G.room_speed))
							if ((float(timer) > 0.0)):
								if (G.eq(G.time, G.timeT)):
									timer -= (0.8 / float(G.room_speed))
								else:
									timer -= (0.4 / float(G.room_speed))
							else:
								timer = 0.4
							attacktime += (1.0 / float(G.room_speed))
						else:
							x -= (((G.time * 5.0)) / float(G.room_speed))
							if ((float(x) < 10.0)):
								attacktime = 0.0
								if (G.eq(attackcount, 0.0)):
									attackcount = G.choose([0.0, 0.0, 1.0, 2.0, 4.0])
					else:
						l_e = G.instance_create(x, y, "fake_bear")
						l_e.parent = self
						attacktime = 0.0
						attackcount = 0.0
						nodamage = true
						x = G.disp_W
						y = (G.disp_H / float(2.0))
						G.instance_deactivate_object(self)
				break
			if _ci9 <= 21:
				if ((not bossOK)):
					if ((float(((x + ((sprite_width / float(2.0)))) + 50.0)) > float(G.disp_W))):
						x -= (((G.time / float(10.0))) / float(G.room_speed))
					else:
						link.nodamage = false
						bossOK = true
						S.timeLock(self, false)
				elif (((float(bombcount) < 3.0) or (not (((float(y) > float((sprite_height / float(2.0)))) and (float(y) < float((G.disp_H - ((sprite_height / float(2.0))))))))))):
					if (link.nodamage):
						link.nodamage = false
						link.drawnImageIndex = 0.0
					if ((float(x) < float(((G.disp_W - ((((sprite_width / float(2.0))) + 50.0))))))):
						x += (((G.time * 2.0)) / float(G.room_speed))
					else:
						sword.attack = false
					if (G.eq(sw, (-1.0))):
						y += (((G.time / float(2.0))) / float(G.room_speed))
					else:
						y -= (((G.time / float(2.0))) / float(G.room_speed))
					if ((float(bombcount) < 3.0)):
						if ((float(timer) > 0.0)):
							if (G.eq(G.time, G.timeT)):
								timer -= (0.8 / float(G.room_speed))
							else:
								timer -= (0.4 / float(G.room_speed))
						else:
							attacktype = ((2.0 - attackcount))
							timer = 1.0
							flag = false
							S.enemyShoot(self)
				elif (G.eq(attacktype, 0.0)):
					if ((not Snd.audio_is_playing("bird_cry_snd"))):
						l_snd = Snd.play("bird_cry_snd", false)
						if ((not G.eq(G.time, G.timeT))):
							Snd.audio_sound_pitch(l_snd, 0.4)
					attackcount = 0.0
					link.nodamage = true
					link.drawnImageIndex = 1.0
					sword.attack = true
					x -= (((G.time * 3.0)) / float(G.room_speed))
					if ((float(x) > float(((G.disp_W / float(2.0)))))):
						if (G.eq(G.time, G.timeT)):
							timer -= (0.8 / float(G.room_speed))
						else:
							timer -= (0.4 / float(G.room_speed))
					else:
						bombcount = 0.0
				else:
					if ((not flag)):
						attackcount += 1.0
					flag = true
					sword.cannon = true
					if ((float(timer) > 0.0)):
						if (G.eq(G.time, G.timeT)):
							timer -= (0.8 / float(G.room_speed))
						else:
							timer -= (0.4 / float(G.room_speed))
					else:
						timer = 0.3
						S.enemyShoot(self)
						count += 1.0
						if (G.eq(count, 5.0)):
							S.enemyShoot(self)
							count = 0.0
							bombcount = 0.0
							sword.cannon = false
				break
			if _ci9 <= 22:
				x = (link.x - 60.0)
				y = (link.y - 30.0)
				break
			if _ci9 <= 23:
				if ((not bossOK)):
					if ((float(((x + ((sprite_width / float(2.0)))) + 10.0)) > float(G.disp_W))):
						x -= (((G.time / float(10.0))) / float(G.room_speed))
					else:
						nodamage = false
						bossOK = true
						S.timeLock(self, false)
				else:
					if (standby):
						damage = 0.0
						return 0.0
					if ((float(bombcount) < 3.0)):
						if (G.eq(sw, (-1.0))):
							y += (((G.time / float(4.0))) / float(G.room_speed))
						else:
							y -= (((G.time / float(4.0))) / float(G.room_speed))
						if ((float(bombcount) < 3.0)):
							if ((float(timer) > 0.0)):
								if (G.eq(G.time, G.timeT)):
									timer -= (0.8 / float(G.room_speed))
								else:
									timer -= (0.4 / float(G.room_speed))
							else:
								timer = 1.0
								bombcount += 1.0
								if (G.eq(bombcount, 3.0)):
									point = G.choose([1.0, 2.0, 3.0])
									special_attack = (G.eq(G.irandom(1.0), 0.0))
									if (special_attack):
										special2 = (G.eq(G.irandom(3.0), 0.0))
										if ((not special2)):
											boss5_timer = 0.5
											timer = G.choose([3.0, 4.0, 5.0])
											G.BOSS5FORCE = true
											G.BOSS5FORCE_X = (x - 134.0)
											G.BOSS5FORCE_Y = (y - ((-83.0)))
											S.createStars(self, 100.0, 10.0)
											sprite_index = "boss5b_spr"
											l_snd = Snd.play("boss5_wind_snd", false)
											if ((not G.eq(G.time, G.timeT))):
												Snd.audio_sound_pitch(l_snd, 0.4)
										else:
											audio1 = false
											audio2 = false
											l_snd = Snd.play("boss5_shoot_snd", false)
											if ((not G.eq(G.time, G.timeT))):
												Snd.audio_sound_pitch(l_snd, 0.4)
											timer = 6.0
											rad_x1 = G.irandom((G.disp_W / float(2.0)))
											rad_x2 = G.random_range((G.disp_W / float(2.0)), (x - sprite_width))
								else:
									S.enemyShoot(self)
					elif (special_attack):
						S.enemyShoot(self)
						if ((float(boss5_timer) > 0.0)):
							if (G.eq(G.time, G.timeT)):
								boss5_timer -= (0.8 / float(G.room_speed))
							else:
								boss5_timer -= (0.4 / float(G.room_speed))
						else:
							boss5_timer = 0.5
						if ((float(timer) > 0.0)):
							if (G.eq(G.time, G.timeT)):
								timer -= (0.8 / float(G.room_speed))
							else:
								timer -= (0.4 / float(G.room_speed))
						else:
							G.BOSS5FORCE = false
							sprite_index = "boss5_spr"
							bombcount = 0.0
							special_attack = false
							special2 = false
							timer = 1.0
					else:
						if ((not Snd.audio_is_playing("cannon_snd"))):
							l_snd = Snd.play("cannon_snd", false)
							if ((not G.eq(G.time, G.timeT))):
								Snd.audio_sound_pitch(l_snd, 0.3)
						S.enemyShoot(self)
						if ((float(timer) > 0.0)):
							if (G.eq(G.time, G.timeT)):
								timer -= (0.8 / float(G.room_speed))
							else:
								timer -= (0.4 / float(G.room_speed))
						else:
							bombcount = 0.0
				break
			if _ci9 <= 24:
				if ((float(((x + ((sprite_width / float(2.0)))) + 10.0)) > float(G.disp_W))):
					x -= (((G.time / float(10.0))) / float(G.room_speed))
				else:
					if (nodamage):
						bossOK = true
						S.timeLock(self, false)
						nodamage = false
					if (G.eq(sw, (-1.0))):
						y += (((G.time / float(4.0))) / float(G.room_speed))
					else:
						y -= (((G.time / float(4.0))) / float(G.room_speed))
					if ((float(timer) > 0.0)):
						if (G.eq(G.time, G.timeT)):
							timer -= (0.8 / float(G.room_speed))
						else:
							timer -= (0.4 / float(G.room_speed))
					else:
						timer = 0.4
						S.enemyShoot(self)
				break
			if _ci9 <= 25:
				if ((float((((x + 162.0) + 100.0))) > float(G.disp_W))):
					x -= (((G.time / float(10.0))) / float(G.room_speed))
					drawnImageIndex = 0.0
				else:
					if (bossOK):
						if (nodamage):
							nodamage = false
							drawnImageIndex = 1.0
					if (bossOK):
						if ((float(attacktime) < 5.0)):
							attacktime += (1.0 / float(G.room_speed))
							flag = false
						else:
							if ((not flag)):
								shoot_snd_ID = Snd.play("boss_attack_snd", false)
								if ((not G.eq(G.time, G.timeT))):
									Snd.audio_sound_pitch(shoot_snd_ID, 0.5)
								flag = true
							attacktime += (1.0 / float(G.room_speed))
							if ((G.eq(G.irandom(10.0), 0.0) and (float(G.instance_number("enemybullet")) < 13.0))):
								S.enemyShoot(self)
							drawnImageIndex = 2.0
							if ((float(attacktime) > 8.0)):
								attacktime = 0.0
								drawnImageIndex = 1.0
					if ((float(timer) > 0.0)):
						timer -= (1.0 / float(G.room_speed))
					else:
						timer = 0.2
						S.megashieldCtrl(self, x, y)
						if (bossOK):
							if (G.eq(G.time, G.timeT)):
								l_ch = 1.0
							else:
								l_ch = 3.0
				break
			if _ci9 <= 26:
				if ((not bossOK)):
					if ((float(x) > float(((G.disp_W - 50.0))))):
						x -= (((G.time / float(10.0))) / float(G.room_speed))
					else:
						bossOK = true
						S.timeLock(self, false)
				elif (((float(bombcount) < 6.0) or (not (((float(y) > float((sprite_height / float(2.0)))) and (float(y) < float((G.disp_H - ((sprite_height / float(2.0))))))))))):
					if (G.eq(sw, (-1.0))):
						y += (((G.time / float(4.0))) / float(G.room_speed))
					else:
						y -= (((G.time / float(4.0))) / float(G.room_speed))
					if ((float(bombcount) < 6.0)):
						if ((float(timer) > 0.0)):
							if (G.eq(G.time, G.timeT)):
								timer -= (((0.8 * 2.0)) / float(G.room_speed))
							else:
								timer -= (((0.4 * 2.0)) / float(G.room_speed))
						else:
							timer = 1.0
							S.enemyShoot(self)
				else:
					if ((not Snd.audio_is_playing("cannon_snd"))):
						l_snd = Snd.play("cannon_snd", false)
						if (G.eq(G.time, G.timeT)):
							Snd.audio_sound_pitch(l_snd, 0.3)
						else:
							Snd.audio_sound_pitch(l_snd, 0.1)
					S.enemyShoot(self)
					if ((float(timer) > 0.0)):
						if (G.eq(G.time, G.timeT)):
							timer -= (0.8 / float(G.room_speed))
						else:
							timer -= (0.4 / float(G.room_speed))
					else:
						bombcount = 0.0
				break
			if _ci9 <= 27:
				if (nodamage):
					bossOK = true
					S.timeLock(self, false)
					nodamage = false
				if (G.eq(dirx, (-1.0))):
					if ((float(x) > float((G.disp_W / float(2.0))))):
						x -= (((G.time / float(2.0))) / float(G.room_speed))
					else:
						dirx = 1.0
				elif ((float(x) < float((G.disp_W - ((((sprite_width / float(2.0))) + 10.0)))))):
					x += (((G.time / float(2.0))) / float(G.room_speed))
				else:
					dirx = (-1.0)
				if (G.eq(sw, (-1.0))):
					y += (((G.time * 2.0)) / float(G.room_speed))
				else:
					y -= (((G.time * 2.0)) / float(G.room_speed))
				if ((float(timer) > 0.0)):
					if (G.eq(G.time, G.timeT)):
						timer -= (0.8 / float(G.room_speed))
					else:
						timer -= (0.4 / float(G.room_speed))
				else:
					timer = 0.4
					S.enemyShoot(self)
				break
			if _ci9 <= 28:
				if (special_attack):
					if (((float(y) > float(sprite_height)) and (not lock_y))):
						image_angle = 0.0
						y -= (G.time / float(G.room_speed))
					else:
						if ((not lock_y)):
							lock_y = true
						if ((not flag)):
							image_angle = 90.0
							image_xscale = 1.0
							x -= (G.time / float(G.room_speed))
						else:
							image_angle = 270.0
							image_xscale = (-1.0)
							x += (G.time / float(G.room_speed))
						if ((float(timer) > 0.0)):
							if (G.eq(G.time, G.timeT)):
								timer -= (0.8 / float(G.room_speed))
							else:
								timer -= (0.4 / float(G.room_speed))
						else:
							timer = 0.2
							S.enemyShoot(self)
						if (G.eq(count, Tcount)):
							special_attack = false
				else:
					count = 0.0
					if (((not bossOK) and (float(((x + ((sprite_width / float(2.0)))) + 10.0)) > float(G.disp_W)))):
						x -= (((G.time / float(10.0))) / float(G.room_speed))
					else:
						if (standby):
							damage = 0.0
							return 0.0
						if (nodamage):
							bossOK = true
							S.timeLock(self, false)
							nodamage = false
						image_angle = 0.0
						if ((not flag)):
							image_angle = 10.0
							x -= (((G.time / float(3.0))) / float(G.room_speed))
						else:
							image_angle = (-10.0)
							x += (((G.time / float(3.0))) / float(G.room_speed))
						if ((float(x) >= float((G.disp_W - (sprite_width))))):
							if (flag):
								if (G.eq(G.irandom(1.0), 0.0)):
									special_attack = true
									lock_y = false
									Tcount = G.choose([2.0, 4.0, 6.0, 8.0])
									count = 0.0
							flag = false
						if ((float(((x + ((sprite_width * 5.0))))) < float((G.disp_W / float(2.0))))):
							flag = true
						if (G.eq(sw, (-1.0))):
							y += (((G.time / float(2.0))) / float(G.room_speed))
						else:
							y -= (((G.time / float(2.0))) / float(G.room_speed))
						if ((float(timer) > 0.0)):
							if (G.eq(G.time, G.timeT)):
								timer -= (0.8 / float(G.room_speed))
							else:
								timer -= (0.4 / float(G.room_speed))
						else:
							timer = G.choose([0.4, 0.1, 0.2, 0.3, 0.5, 1.5, 1.0])
							S.enemyShoot(self)
				break
			if _ci9 <= 29:
				if (G.eq(sw, 0.0)):
					sw = 1.0
				if ((float(x) > float((G.disp_W / float(1.5))))):
					x -= ((G.time) / float(G.room_speed))
				if (G.eq(sw, (-1.0))):
					y += (((G.time / float(30.0))) / float(G.room_speed))
				else:
					y -= (((G.time / float(30.0))) / float(G.room_speed))
				if ((float(timer) > 0.0)):
					if (G.eq(G.time, G.timeT)):
						timer -= (0.8 / float(G.room_speed))
					else:
						timer -= (0.4 / float(G.room_speed))
				else:
					timer = 0.3
					sw *= (-1.0)
				break
			if _ci9 <= 30:
				x -= ((G.time) / float(G.room_speed))
				if ((float(image_angle) > 360.0)):
					image_angle = (image_angle - 360.0)
				if (G.eq(G.time, G.timeT)):
					image_angle += (100.0 / float(G.room_speed))
				else:
					image_angle += (10.0 / float(G.room_speed))
				if (G.eq(sw, (-1.0))):
					y += (((G.time / float(3.0))) / float(G.room_speed))
				else:
					y -= (((G.time / float(3.0))) / float(G.room_speed))
				if ((float(timer) > 0.0)):
					timer -= (1.0 / float(G.room_speed))
				else:
					timer = 0.2
					sw = (sw * (-1.0))
				break
			if _ci9 <= 31:
				if (arrowed):
					l_m_speed = 1.0
					x -= (((G.time / float(3.0))) / float(G.room_speed))
				else:
					l_m_speed = 5.0
					x -= (((G.time / float(2.0))) / float(G.room_speed))
				if ((float(timer) > 0.0)):
					timer -= (1.0 / float(G.room_speed))
				elif ((float(G.level) > 1.0)):
					l_r = 10.0
					if ((float(G.level) > 2.0)):
						l_r = 5.0
					if (G.eq(G.irandom(l_r), 0.0)):
						S.enemyShoot(self)
					if ((float(G.level) > 2.0)):
						timer = 1.0
					else:
						timer = 1.3
				if (flag):
					if ((not G.eq(G.time, G.timeT))):
						l_m_speed = roundf((l_m_speed / float(2.0)))
					speed = l_m_speed
				if (((float(x) < float((G.disp_W / float(2.0)))) and (not flag))):
					timer = 5.0
					flag = true
					l_p = G.instance_nearest(x, y, "player")
					self.move_towards_point(l_p.x, l_p.y, l_m_speed)
				break
			if _ci9 <= 32:
				x -= (((G.time / float(5.0))) / float(G.room_speed))
				if (((float(image_angle) <= float((-40.0))) and G.eq(dir, (-1.0)))):
					dir = 1.0
				if (((float(image_angle) >= 40.0) and G.eq(dir, 1.0))):
					dir = (-1.0)
				image_angle += (((((G.time / float(100.0))) / float(G.room_speed))) * dir)
				break
			if _ci9 <= 33:
				if (((get("parent") != null) and G.instance_exists(get("parent")))):
					x = (get("parent").x + 70.0)
					y = (get("parent").y - 40.0)
					if (special_attack):
						if (((float(image_angle) <= float((-80.0))) and G.eq(dir, (-1.0)))):
							dir = 1.0
						if (((float(image_angle) >= 30.0) and G.eq(dir, 1.0))):
							dir = (-1.0)
						image_angle += (((((G.time / float(20.0))) / float(G.room_speed))) * dir)
						if ((float(timer) > 0.0)):
							if (G.eq(G.time, G.timeT)):
								timer -= (1.0 / float(G.room_speed))
							else:
								timer -= (0.4 / float(G.room_speed))
						else:
							timer = 0.2
							S.enemyShoot(self)
				else:
					life = 0.0
				break
			if _ci9 <= 34:
				if (G.eq(dir, 1.0)):
					x -= (((G.time / float(3.0))) / float(G.room_speed))
					if ((float(x) < float((G.disp_W / float(1.2))))):
						dir = 2.0
						timer = 7.0
						child.special_attack = true
				elif (G.eq(dir, 2.0)):
					if ((float(timer) > 0.0)):
						timer -= (1.0 / float(G.room_speed))
						if ((float(timer) <= 0.0)):
							dir = 3.0
				elif (G.eq(dir, 3.0)):
					x -= (((G.time / float(3.0))) / float(G.room_speed))
				break
			if _ci9 <= 35:
				if (arrowed):
					x -= (((G.time / float(15.0))) / float(G.room_speed))
				else:
					x -= (((G.time / float(4.0))) / float(G.room_speed))
				if ((float(timer) > 0.0)):
					timer -= (1.0 / float(G.room_speed))
				else:
					if ((float(x) > float((G.disp_W / float(2.0))))):
						l_r = 0.0
						if ((float(G.level) > 2.0)):
							l_r = 1.0
						else:
							l_r = 2.0
						if (G.eq(G.irandom(l_r), 0.0)):
							S.enemyShoot(self)
					if ((float(G.level) > 2.0)):
						timer = 1.0
					else:
						timer = 1.3
				break
			break
		if ((style == "bulletminiboss3")):
			l_inst = self.instance_place(x, y, "enemy_obj")
			if ((l_inst != null)):
				l_inst.damage += G.choose([3.0, 5.0])
				if ((l_inst.style == "miniboss3")):
					l_inst.forcedamage = l_inst.damage
				if ((l_inst.style == "bulletminiboss3")):
					l_inst.life = (-1.0)
				life = (-1.0)
				damage -= 1.0
				if ((float(damage) < 0.0)):
					damage = 0.0
				if ((l_inst.style == "shield")):
					ych = 6.0
					if ((not rico)):
						rico = true
						Snd.play("ricochet_snd", false)
				else:
					displayexp = true
					self.user_event(int(0.0))
		l_inst = self.instance_place(x, y, "ship_obj")
		if ((l_inst != null)):
			if ((not boss)):
				damage = 10.0
			else:
				damage = 3.0
			for _w11 in G.with_iter((l_inst)):
				if _w11.destroyed or not _w11.gm_active:
					continue
				_w11.user_event(int(0.0))
		l_inst = self.instance_place(x, y, "player")
		if ((l_inst != null)):
			if ((float(l_inst.shielded) > 0.0)):
				damage = 3.0
			else:
				for _w12 in G.with_iter((l_inst)):
					if _w12.destroyed or not _w12.gm_active:
						continue
					_w12.user_event(int(0.0))
		if (nodamage):
			if ((float(damage) > 0.0)):
				if ((style == "bulletminiboss3")):
					Snd.play("pin_snd", false)
					if (rebouncing):
						rebouncing_speed += 10.0
					rebouncing = true
					speed = 0.0
			damage = 0.0
		if ((float(damage_imgtime) > 0.0)):
			damage_imgtime -= (5.0 / float(G.room_speed))
		if (((float(damage) > 0.0) or (float(forcedamage) > 0.0))):
			if ((style == "flying_nuke")):
				Snd.play("pin_snd", false)
			S.startminiShake(self, 0.1)
			if ((not fakebullet)):
				damage_imgtime = 0.1
			life -= max(float(damage), float(forcedamage))
			if ((style == "wall")):
				x += (((G.time * damage)) / float(G.room_speed))
			damage = 0.0
			forcedamage = 0.0
		if ((float(life) <= 0.0)):
			self.user_event(int(0.0))
	elif (alive):
		speed = 0.0
	else:
		if (G.fakepause):
			return 0.0
		damage_imgtime = 0.0
		if ((punched and (not boss))):
			if ((not G.eq(speed, 0.0))):
				speed = 0.0
			x += (((G.time * 4.0)) / float(G.room_speed))
			y += ((((G.time * (G.choose([4.0, 5.0, 6.0]))) * punch_y)) / float(G.room_speed))
		else:
			y += (G.time / float(G.room_speed))
		if ((style == "mover")):
			image_xscale += (150.0 / float(G.room_speed))
			image_yscale += (150.0 / float(G.room_speed))
			depth = (-9990.0)
		if (boss):
			if ((style == "boss5")):
				image_xscale += (0.2 / float(G.room_speed))
				image_yscale += (0.2 / float(G.room_speed))
			else:
				image_xscale += (1.0 / float(G.room_speed))
				image_yscale += (1.0 / float(G.room_speed))
			depth = (-9990.0)
		if ((style == "armor")):
			drawnImageIndex = 0.0
		if ((float(image_angle) > 360.0)):
			image_angle = (image_angle - 360.0)
		if (G.eq(G.time, G.timeT)):
			image_angle += (500.0 / float(G.room_speed))
		else:
			image_angle += (50.0 / float(G.room_speed))
		if (((not boss) and (not ((style == "mover"))))):
			life -= damage
			damage = 0.0
			if ((float(life) <= 0.0)):
				count = 0.0
		if ((style == "boss5")):
			if (G.eq(G.irandom(5.0), 0.0)):
				S.doMExplosion(self)
		if ((float(count) <= 0.0)):
			if (boss):
				count = 0.5
			else:
				self.instance_destroy()
			S.doAExplosion(self)
			if ((style == "boss5")):
				S.doMExplosion(self)
		elif ((style == "mover")):
			count -= (5.0 / float(G.room_speed))
		else:
			count -= (1.0 / float(G.room_speed))


func boundary_view():
	if (((not fakebullet) and (not special_attack))):
		if ((((((((style == "miniboss1") or (style == "miniboss3")) or (style == "boss3")) or (style == "boss4")) or (style == "boss5")) or (style == "miniboss4")) or (style == "miniboss5"))):
			if ((float(y) > float((G.disp_H / float(2.0))))):
				sw = 1.0
			else:
				sw = (-1.0)


func outside_view():
	if (((style == "miniboss5") and alive)):
		if ((float(x) < 0.0)):
			count += 1.0
			flag = true
		if ((float(x) > float(G.disp_W))):
			count += 1.0
			flag = false
	elif (fakebullet):
		self.instance_destroy()
	else:
		if ((not alive)):
			self.instance_destroy()
		if (((float(x) < 0.0) or ((punched and (not boss))))):
			for _w13 in G.with_iter((child)):
				if _w13.destroyed or not _w13.gm_active:
					continue
				_w13.instance_destroy()
			for _w14 in G.with_iter((bulleto)):
				if _w14.destroyed or not _w14.gm_active:
					continue
				_w14.instance_destroy()
			self.instance_destroy()
		if (((style == "snaky") or (style == "metaenemy"))):
			if (G.eq(ymove, 90000.0)):
				self.instance_destroy()


func _ev_user15():
	if ((not boss)):
		if (G.eq(G.irandom(3.0), 0.0)):
			damage += 10.0


func _ev_user14():
	if ((style == "megashield")):
		nodamage = false


func _ev_user13():
	damage += (10.0 / float(G.room_speed))


func _ev_user10():
	if ((not boss)):
		damage += 5000.0


func _ev_user0():
	var l_sco = null
	var l_item_rnd = null
	var l_l = null
	var l_itm = null
	var l_esp = null
	var l_be = null
	var l_explo = null
	l_sco = 0.0
	if ((not fakebullet)):
		if (boss):
			S.StartBIGShake(self, 2.5)
			S.screenShoot(self)
		elif (bigexplode):
			S.StartShake(self, 3.5)
		else:
			S.StartShake(self, 0.5)
		G.totalkills += 1.0
		G.kills += 1.0
		var _sw15 = (style)
		if (typeof(_sw15) == TYPE_STRING and _sw15 == "mover"):
			l_item_rnd = 15.0
		elif (typeof(_sw15) == TYPE_STRING and _sw15 == "seeker"):
			l_item_rnd = 40.0
		elif (typeof(_sw15) == TYPE_STRING and _sw15 == "dumb"):
			l_item_rnd = 5.0
		elif (typeof(_sw15) == TYPE_STRING and _sw15 == "column"):
			l_item_rnd = 10.0
		elif (typeof(_sw15) == TYPE_STRING and _sw15 == "armor"):
			l_item_rnd = 4.0
		elif (typeof(_sw15) == TYPE_STRING and _sw15 == "metaenemy"):
			l_item_rnd = 1.0
		elif (typeof(_sw15) == TYPE_STRING and _sw15 == "bigfat"):
			l_item_rnd = 10.0
		elif (typeof(_sw15) == TYPE_STRING and _sw15 == "wall"):
			l_item_rnd = 10.0
		elif (typeof(_sw15) == TYPE_STRING and _sw15 == "fly"):
			l_item_rnd = 5.0
		elif (typeof(_sw15) == TYPE_STRING and _sw15 == "fly2"):
			l_item_rnd = 15.0
		elif (typeof(_sw15) == TYPE_STRING and _sw15 == "snaky"):
			l_item_rnd = 40.0
		elif (typeof(_sw15) == TYPE_STRING and _sw15 == "train2"):
			l_item_rnd = 30.0
		elif (typeof(_sw15) == TYPE_STRING and _sw15 == "train"):
			l_item_rnd = 20.0
		else:
			l_item_rnd = 100.0
		if ((float(G.life) < 2.0)):
			l_item_rnd = roundf((l_item_rnd / float(2.0)))
		if (G.PU_CLOVER):
			l_item_rnd = roundf((l_item_rnd - ((l_item_rnd * 0.25))))
			if ((float(l_item_rnd) < 0.0)):
				l_item_rnd = G.irandom(3.0)
		if ((style == "bulletboss5")):
			l_item_rnd = 999999.0
			l_l = 15.0
			if ((float(G.life) < float(G.maxLifes))):
				l_l = 7.0
			if ((float(G.life) < 1.0)):
				l_l = 5.0
			if (G.eq(G.irandom(l_l), 0.0)):
				G.instance_create(x, y, "life_itm")
		if ((float(l_item_rnd) < 0.0)):
			l_item_rnd = 0.0
		if (S.tooManyDrops(self)):
			l_item_rnd = 999999.0
		weapontime += 1.0
		if ((style != "armor")):
			if ((float(weapontime) >= 20.0)):
				l_item_rnd = 999999.0
				G.instance_create(x, y, "weapon_itm")
				weapontime = 0.0
		if ((style == "armor")):
			if (G.eq(G.irandom(2.0), 0.0)):
				l_item_rnd = 999999.0
				G.instance_create(x, y, "cthulu_itm")
		if (G.SOMESHIELD):
			if ((float(G.players) >= 2.0)):
				if (G.eq(G.irandom(30.0), 0.0)):
					l_item_rnd = 999999.0
					G.instance_create(x, y, "shield_itm")
		if (G.eq(G.irandom(l_item_rnd), 0.0)):
			if ((float(G.life) >= float(G.maxLifes))):
				l_itm = G.choose([0.0, 0.0, 0.0, 0.0, 0.0, 0.0, G.choose([0.0, 3.0])])
			elif ((float(G.life) < 1.0)):
				l_itm = G.choose([0.0, 0.0, 0.0, 0.0, 1.0, 1.0, 1.0, 1.0, G.choose([0.0, 3.0])])
			else:
				l_itm = G.choose([0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 1.0, G.choose([0.0, 0.0, 0.0, 3.0, 3.0])])
			if (G.eq(l_itm, 0.0)):
				G.instance_create(x, y, "weapon_itm")
				weapontime = 0.0
			elif (G.eq(l_itm, 1.0)):
				G.instance_create(x, y, "life_itm")
			else:
				l_esp = G.irandom(2.0)
				if (G.eq(l_esp, 0.0)):
					G.instance_create(x, y, "ship_itm")
				else:
					G.instance_create(x, y, "shield_itm")
		if ((style == "turtle")):
			G.uniqueTurtle = 0.0
		if ((style == "armor")):
			G.uniqueCount = 0.0
		if ((style == "wall")):
			G.uniqueWall = 0.0
		if ((style == "metaenemy")):
			G.uniqueMeta = 0.0
		if ((style == "lasers")):
			G.uniqueLaser = 0.0
		l_sco = 5.0
		if ((((((style == "miniboss1") or (style == "miniboss2")) or (style == "miniboss3")) or (style == "miniboss4")) or (style == "miniboss5"))):
			var _sw16 = (G.level)
			if G.eq(_sw16, 1.0):
				G.map = G.aset(G.map, 1.0, 2.0)
			elif G.eq(_sw16, 2.0):
				G.map = G.aset(G.map, 3.0, 2.0)
			elif G.eq(_sw16, 3.0):
				G.map = G.aset(G.map, 5.0, 2.0)
			elif G.eq(_sw16, 4.0):
				G.map = G.aset(G.map, 7.0, 2.0)
			elif G.eq(_sw16, 5.0):
				G.map = G.aset(G.map, 9.0, 2.0)
			for _w17 in G.with_iter(("boss_life")):
				if _w17.destroyed or not _w17.gm_active:
					continue
				_w17.instance_destroy()
			if ((style == "miniboss4")):
				G.instance_create(x, (y + 100.0), "life_itm")
				G.instance_create(x, y, "life_itm")
				G.instance_create(x, (y - 100.0), "life_itm")
			G.level_show = (G.gm_string(G.level) + " - 2")
			G.minibossDead = true
			G.bossDead = false
			G.showEnemyAnim = true
			if ((style == "miniboss2")):
				for _o18 in G.all("game_obj"):
					_o18.killobj = "megashield"
			for _w19 in G.with_iter(("game_music_ctrl")):
				if _w19.destroyed or not _w19.gm_active:
					continue
				_w19.user_event(int(5.0))
			Snd.play("explodebig_snd", false)
			l_sco = 50.0
			S.powerUPSelector(self)
			l_be = G.instance_create(x, y, "big_explode_obj")
			l_be.isboss = true
		if ((style == "bosshit4")):
			for _w20 in G.with_iter((link)):
				if _w20.destroyed or not _w20.gm_active:
					continue
				_w20.user_event(int(0.0))
		if ((((((style == "boss1") or (style == "boss2")) or (style == "boss3")) or (style == "boss4")) or (style == "boss5"))):
			G.bossDead = true
			G.minibossDead = false
			G.level += 1.0
			G.level_show = (G.gm_string(G.level) + " - 1")
			for _o21 in G.all("game_obj"):
				_o21.currentDuration = 0.0
			G.levelDuration = S.getLevelDuration(self)
			G.showEnemyAnim = true
			if ((style == "boss3")):
				if ((not G.eq(G.instance_number("fake_bear"), 0.0))):
					for _w22 in G.with_iter(("fake_bear")):
						if _w22.destroyed or not _w22.gm_active:
							continue
						_w22.instance_destroy()
			for _w23 in G.with_iter(("boss_life")):
				if _w23.destroyed or not _w23.gm_active:
					continue
				_w23.instance_destroy()
			if ((style == "boss1")):
				for _o24 in G.all("game_obj"):
					_o24.killobj = "tentacle"
			if ((style == "boss5")):
				for _w25 in G.with_iter(("game_music_ctrl")):
					if _w25.destroyed or not _w25.gm_active:
						continue
					_w25.user_event(int(6.0))
			else:
				for _w26 in G.with_iter(("game_music_ctrl")):
					if _w26.destroyed or not _w26.gm_active:
						continue
					_w26.user_event(int(5.0))
			Snd.play("explodebig_snd", false)
			Snd.play("explodebig2_snd", false)
			if ((style == "boss4")):
				for _w27 in G.with_iter((sword)):
					if _w27.destroyed or not _w27.gm_active:
						continue
					_w27.user_event(int(0.0))
			l_sco = 50.0
			if ((style == "boss5")):
				G.time = 100.0
				G.displayStage = 0.0
				G.GAMEEND = true
			else:
				S.powerUPSelector(self)
				l_be = G.instance_create(x, y, "big_explode_obj")
				l_be.isboss = true
				if (G.eq(G.irandom(1.0), 0.0)):
					G.instance_create(x, y, "life_itm")
	S.ScoreUP(self, l_sco)
	if ((style == "mover")):
		l_explo = 1.0
	else:
		l_explo = 2.0
	if ((style == "mover")):
		if (jump):
			S.fall(self)
		else:
			S.explodeAndDie(self)
	elif (((((((((style == "metaenemy") or (((G.eq(G.irandom(l_explo), 0.0) and (not boss)) and (style != "armor")))) or (style == "wall")) or (style == "bulletminiboss1")) or (style == "bulletminiboss3")) or (style == "megashield")) or (style == "flying_nuke")) or ((arrowed and (not boss))))):
		S.explodeAndDie(self)
	else:
		arrow_fall = arrowed
		S.fall(self)


func draw():
	var l_color = null
	var l_limit = null
	if (G.eq(drawnImageIndex, (-1.0))):
		drawnImageIndex = 0.0
		drawnImageSpeed = image_speed
		drawnImageNumber = (image_number - 1.0)
		if ((float(drawnImageNumber) <= float((-1.0)))):
			drawnImageNumber = 0.0
	if ((float(damage_imgtime) > 0.0)):
		G.d3d_set_fog(true, G.c_white)
	if ((style == "wall")):
		l_color = G.c_white
		if (G.eq(spriteheight, (-1.0))):
			spriteheight = (G.sprite_get_height("wall_body_spr") / float(2.0))
		G.draw_sprite_ext("wall_head_spr", drawnImageIndex, x, y, 1.0, 1.0, image_angle, l_color, image_alpha)
		i = 0.0
		while (float(i) < float((((G.disp_H / float(spriteheight))) - 5.0))):
			G.draw_sprite_ext("wall_body_spr", drawnImageIndex, x, (y + ((spriteheight * ((i + 2.0))))), 1.0, 1.0, image_angle, l_color, image_alpha)
			i += 1.0
		G.draw_sprite_ext("wall_tail_spr", drawnImageIndex, x, (G.disp_H - spriteheight), 1.0, 1.0, image_angle, G.c_white, image_alpha)
		if ((float(drawnImageSpeed) > 0.0)):
			drawnImageIndex = fmod(((drawnImageIndex + drawnImageSpeed)), drawnImageNumber)
	else:
		if ((style == "seeker")):
			l_color = G.make_color_rgb(G.irandom(255.0), G.irandom(255.0), G.irandom(255.0))
		else:
			l_color = G.c_white
		G.draw_sprite_ext(sprite_index, drawnImageIndex, x, y, image_xscale, image_yscale, image_angle, l_color, image_alpha)
		if ((float(drawnImageSpeed) > 0.0)):
			drawnImageIndex = fmod(((drawnImageIndex + drawnImageSpeed)), drawnImageNumber)
		if (shootspark):
			l_limit = 2.0
			if ((style == "miniboss5")):
				if (special_attack):
					G.draw_sprite_ext("miniboss5_shootball_spr", 0.0, (x + 8.0), ((y + 32.0) + 16.0), 0.5, 0.5, 0.0, G.c_white, 0.9)
				else:
					G.draw_sprite_ext("miniboss5_shootball_spr", 0.0, ((x - 32.0) - 16.0), (y + 8.0), 0.5, 0.5, 0.0, G.c_white, 0.9)
			shootspark_C += 1.0
			if ((float(shootspark_C) >= float(l_limit))):
				shootspark_C = 0.0
				shootspark = false
	if ((float(damage_imgtime) > 0.0)):
		G.d3d_set_fog(false, 0.0)


func user_event(n: int):
	match n:
		0:
			_ev_user0()
		10:
			_ev_user10()
		13:
			_ev_user13()
		14:
			_ev_user14()
		15:
			_ev_user15()
