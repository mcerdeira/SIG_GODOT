extends GMInst
## Objeto GML: obj_rtype_outslay_head1

var arrow_fall = null
var bigexplode = null
var damage = null
var damage_imgtime = null
var delaytarget = null
var drawnImageIndex = null
var drawnImageNumber = null
var drawnImageSpeed = null
var expansive = null
var i = null
var j = null
var l = null
var life = null
var mybody = null
var myhead = null
var mytail1 = null
var mytail2 = null
var nodamage = null
var playerhurt = null
var prev_x = null
var prev_y = null
var prevsegment = null
var segment = null
var stepdelay = null
var stepstaken = null
var style = null
var t_x = null
var t_y = null
var target = null
var targettype = null
var timeunlock = null


func _init() -> void:
	obj = "obj_rtype_outslay_head1"
	sprite_index = "snake_head_spr"
	depth = 0.0
	visible = true


func create():
	playerhurt = false
	expansive = false
	stepdelay = 2.0
	G.bodylength = 35.0
	stepstaken = 0.0
	arrow_fall = false
	life = (((850.0 * 2.0)) * G.LEVELUP)
	delaytarget = 5.0
	timeunlock = false
	targettype = "player"
	target = null
	t_y = 0.0
	t_x = 0.0
	nodamage = false
	damage = 0.0
	damage_imgtime = 0.0
	bigexplode = true
	style = "snakeboss"
	speed = 10.0
	image_speed = 0.1
	drawnImageIndex = (-1.0)
	drawnImageSpeed = (-1.0)
	drawnImageNumber = (-1.0)
	S.BossLife(self, self, life)
	i = 1.0
	while (float(i) < float((G.bodylength - 4.0))):
		mybody = G.aset(mybody, i, G.instance_create(x, y, "snake_body"))
		if (G.eq(fmod(i, 2.0), 0.0)):
			G.aget(mybody, i).sprite_index = "snake_body_spr"
		else:
			G.aget(mybody, i).sprite_index = "snake_body2_spr"
		i += 1.0
	mytail1 = G.instance_create(x, y, "snake_tail1")
	mytail1.sprite_index = "snake_tail2_spr"
	mytail1.image_speed = 0.1
	mytail2 = G.instance_create(x, y, "snake_tail2")
	mytail2.sprite_index = "snake_tail_spr"
	mytail2.image_speed = 0.1
	myhead = G.instance_create(x, y, "snake_head2")
	l = 0.0
	while (float(l) <= float(G.bodylength)):
		prev_x = G.aset(prev_x, l, [])
		prev_y = G.aset(prev_y, l, [])
		l += 1.0


func begin_step():
	if (((not G.pause) and (not G.gameover))):
		j = 0.0
		while (float(j) < float(G.bodylength)):
			if G.eq(j, 0.0):
				prevsegment = self
				segment = myhead
			if G.eq(j, 1.0):
				prevsegment = myhead
				segment = G.aget(mybody, (G.bodylength - 5.0))
			if ((float(j) > 1.0) and (float(j) < float((G.bodylength - 4.0)))):
				prevsegment = G.aget(mybody, j)
				segment = G.aget(mybody, (j - 1.0))
			if G.eq(j, (G.bodylength - 3.0)):
				prevsegment = G.aget(mybody, 1.0)
				segment = mytail1
			if G.eq(j, (G.bodylength - 2.0)):
				prevsegment = mytail1
				segment = mytail2
			G.aget(prev_x, j).append(prevsegment.x)
			G.aget(prev_y, j).append(prevsegment.y)
			if ((float(float(G.aget(prev_x, j).size())) > float(stepdelay))):
				segment.x = G.aget(prev_x, j)[0]
				segment.y = G.aget(prev_y, j)[0]
				G.aget(prev_x, j).pop_front()
				G.aget(prev_y, j).pop_front()
			j += 1.0


func step():
	var l_xx = null
	var l_yy = null
	var l_inst = null
	if (((not G.pause) and (not G.gameover))):
		if (G.eq(G.time, G.timeT)):
			speed = 10.0
		else:
			speed = 2.0
			stepdelay = 10.0
		if ((not timeunlock)):
			timeunlock = true
			S.timeLock(self, false)
		for _o41 in G.all("snake_head2"):
			_o41.speed = speed
		if ((float(delaytarget) <= 0.0)):
			if ((targettype == "player")):
				delaytarget = 13.0
				targettype = "point"
				if ((float(G.life) <= 150.0)):
					if (G.eq(G.irandom(3.0), 0.0)):
						S.enemyShoot(self)
				elif (G.eq(G.irandom(5.0), 0.0)):
					S.enemyShoot(self)
			else:
				Snd.play("snake_snd", false)
				delaytarget = 8.0
				targettype = "player"
				if (G.eq(G.irandom(1.0), 0.0)):
					target = G.instance_nearest(x, y, "player")
				else:
					target = G.instance_furthest(x, y, "player")
		else:
			delaytarget -= (1.0 / float(G.room_speed))
		if (((targettype == "player") and (target != null))):
			S.turn_towards_direction(self, G.point_direction(x, y, target.x, target.y), 2.0)
		else:
			l_xx = G.irandom(G.disp_W)
			l_yy = G.irandom(G.disp_H)
			S.turn_towards_direction(self, G.point_direction(x, y, l_xx, l_yy), 2.0)
		image_angle = direction
		mytail1.image_angle = G.point_direction(mytail1.x, mytail1.y, G.aget(mybody, 1.0).x, G.aget(mybody, 1.0).y)
		l_inst = self.instance_place(x, y, "player")
		if ((l_inst != null)):
			if ((float(l_inst.shielded) > 0.0)):
				damage = 3.0
			else:
				for _w42 in G.with_iter((l_inst)):
					if _w42.destroyed or not _w42.gm_active:
						continue
					_w42.user_event(int(0.0))
		if (nodamage):
			damage = 0.0
		if ((float(damage_imgtime) > 0.0)):
			damage_imgtime -= (1.0 / float(G.room_speed))
			if ((float(damage_imgtime) <= 0.0)):
				image_speed = 0.0
				image_index = 0.0
		if ((float(damage) > 0.0)):
			if (bigexplode):
				damage_imgtime = 0.7
				image_speed = 0.5
			life -= damage
			damage = 0.0
		if ((float(life) <= 0.0)):
			self.user_event(int(1.0))
	else:
		speed = 0.0


func _ev_user1():
	var l_be = null
	S.StartBIGShake(self, 2.5)
	S.doAExplosion(self)
	S.screenShoot(self)
	G.bossDead = true
	G.minibossDead = false
	G.level += 1.0
	G.level_show = G.level
	for _o43 in G.all("game_obj"):
		_o43.currentDuration = 0.0
	G.levelDuration = S.getLevelDuration(self)
	G.showEnemyAnim = true
	for _w44 in G.with_iter(("game_music_ctrl")):
		if _w44.destroyed or not _w44.gm_active:
			continue
		_w44.user_event(int(5.0))
	Snd.play("explodebig_snd", false)
	Snd.play("explodebig2_snd", false)
	for _w45 in G.with_iter(("boss_life")):
		if _w45.destroyed or not _w45.gm_active:
			continue
		_w45.instance_destroy()
	S.powerUPSelector(self)
	l_be = G.instance_create(x, y, "big_explode_obj")
	l_be.isboss = true
	if (G.eq(G.irandom(1.0), 0.0)):
		G.instance_create(x, y, "life_itm")
	self.instance_destroy()


func _ev_user0():
	l = 0.0
	while (float(l) <= float(G.bodylength)):
		prev_x = G.aset(prev_x, l, [])
		prev_y = G.aset(prev_y, l, [])
		l += 1.0
	stepdelay = 2.0


func draw():
	var l_color = null
	if (G.eq(drawnImageIndex, (-1.0))):
		drawnImageIndex = 0.0
		drawnImageSpeed = image_speed
		drawnImageNumber = (image_number - 1.0)
		if (G.eq(drawnImageNumber, (-1.0))):
			drawnImageNumber = 0.0
	if ((float(damage_imgtime) > 0.0)):
		G.d3d_set_fog(true, G.c_white)
	l_color = G.c_white
	G.draw_sprite_ext(sprite_index, drawnImageIndex, x, y, image_xscale, image_yscale, image_angle, l_color, image_alpha)
	if ((float(drawnImageSpeed) > 0.0)):
		drawnImageIndex = fmod(((drawnImageIndex + drawnImageSpeed)), drawnImageNumber)
	if ((float(damage_imgtime) > 0.0)):
		G.d3d_set_fog(false, 0.0)


func user_event(n: int):
	match n:
		0:
			_ev_user0()
		1:
			_ev_user1()
