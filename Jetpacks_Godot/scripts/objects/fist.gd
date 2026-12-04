extends GMInst
## Objeto GML: fist

var damage = null
var v_draw = null
var draw_count = null
var drawnImageIndex = null
var drawnImageNumber = null
var drawnImageSpeed = null
var hit = null
var i = null
var life = null
var maxlife = null
var rico = null
var v_super = null
var wi = null


func _init() -> void:
	obj = "fist"
	sprite_index = "fist_spr"
	depth = 0.0
	visible = true
	has_outside = true


func create():
	drawnImageIndex = (-1.0)
	drawnImageSpeed = (-1.0)
	drawnImageNumber = (-1.0)
	v_super = false
	hit = false
	v_draw = true
	draw_count = 0.0
	image_speed = 0.3
	damage = ((2.0 * G.DAMAGE_MULT) * G.LEVELUP)
	if ((G.PU_DESPERATE and G.eq(G.life, 0.0))):
		damage *= 1.4
	life = 0.0
	maxlife = 2.0
	wi = 0.0
	rico = false


func step():
	var l_hit_now = null
	var l_inst = null
	var l_b = null
	if (((not G.pause) and (not G.gameover))):
		if (((not hit) or v_super)):
			if (G.eq(wi, 0.0)):
				wi = G.sprite_get_width(sprite_index)
			l_hit_now = false
			if (v_super):
				if (G.eq(G.time, G.timeT)):
					x += (600.0 / float(G.room_speed))
					life += (2.0 / float(G.room_speed))
				else:
					x += (((600.0 / float(2.0))) / float(G.room_speed))
					life += (1.0 / float(G.room_speed))
			elif (G.eq(G.time, G.timeT)):
				x += (400.0 / float(G.room_speed))
				life += (2.0 / float(G.room_speed))
			else:
				x += (((400.0 / float(2.0))) / float(G.room_speed))
				life += (1.0 / float(G.room_speed))
			l_inst = self.instance_place(x, y, "faker_obj")
			if ((l_inst != null)):
				hit = true
				l_hit_now = true
			l_inst = self.instance_place(x, y, "boss4_sword")
			if ((l_inst != null)):
				hit = true
				l_hit_now = true
			l_inst = self.instance_place(x, y, "obj_rtype_outslay_head1")
			if ((l_inst != null)):
				hit = true
				l_hit_now = true
				l_inst.damage += damage
				damage -= 1.0
				if ((float(damage) < 0.0)):
					damage = 0.0
			l_inst = self.instance_place(x, y, "snake_head2")
			if ((l_inst != null)):
				hit = true
				l_hit_now = true
				l_inst.damage += damage
				damage -= 1.0
				if ((float(damage) < 0.0)):
					damage = 0.0
			l_inst = self.instance_place(x, y, "snake_body")
			if ((l_inst != null)):
				hit = true
				l_hit_now = true
			l_inst = self.instance_place(x, y, "trail_obj")
			if ((l_inst != null)):
				hit = true
				l_hit_now = true
			l_inst = self.instance_place(x, y, "snake_tail1")
			if ((l_inst != null)):
				hit = true
				l_hit_now = true
				l_inst.damage += damage
				damage -= 1.0
				if ((float(damage) < 0.0)):
					damage = 0.0
			l_inst = self.instance_place(x, y, "snake_tail2")
			if ((l_inst != null)):
				hit = true
				l_hit_now = true
				l_inst.damage += damage
				damage -= 1.0
				if ((float(damage) < 0.0)):
					damage = 0.0
			l_inst = self.instance_place(x, y, "enemy_obj")
			if ((l_inst != null)):
				hit = true
				l_hit_now = true
				if ((not Snd.audio_is_playing("punched_snd"))):
					Snd.play("punched_snd", false)
				if (((((((((((((((l_inst.boss or l_inst.arrowed) or (l_inst.style == "wall")) or (l_inst.style == "mover")) or (l_inst.style == "megashield")) or (l_inst.style == "littleshield")) or (l_inst.style == "shield")) or (l_inst.style == "tentacle")) or (l_inst.style == "armor")) or (l_inst.style == "lasers")) or (l_inst.style == "turtle_cannon")) or (l_inst.style == "turtle")) or (l_inst.style == "flying_nuke")) or (l_inst.style == "bulletminiboss3")) or (((l_inst.style == "metaenemy") and l_inst.nodamage)))):
					l_inst.damage += damage
				else:
					l_inst.alive = false
					l_inst.punched = true
					l_inst.life = 2.0
					l_inst.count = 1.5
					if ((not Snd.audio_is_playing("fall_snd"))):
						Snd.play("fall_snd", false)
					if ((float(absf((y - l_inst.y))) > 10.0)):
						if ((float(y) > float(l_inst.y))):
							l_inst.punch_y = 1.0
						else:
							l_inst.punch_y = (-1.0)
					else:
						l_inst.punch_y = G.choose([0.0, 0.0, 1.0, (-1.0)])
				if (((not v_super) or l_inst.boss)):
					damage -= 1.0
					if ((float(damage) < 0.0)):
						damage = 0.0
				if ((l_inst.style == "shield")):
					if ((not rico)):
						rico = true
						Snd.play("ricochet_snd", false)
			if (l_hit_now):
				if (v_super):
					l_b = G.instance_create(((x + wi) + ((wi / float(2.0)))), (y + 15.0), "bullet_hit")
					l_b.sprite_index = "fist_hit_spr"
					l_b.image_xscale = 3.0
					l_b.image_yscale = 3.0
				else:
					l_b = G.instance_create((x + wi), (y + 15.0), "bullet_hit")
					l_b.sprite_index = "fist_hit_spr"
				S.StartShake(self, 0.5)
		if (hit):
			if (G.eq(G.time, G.timeT)):
				life += (4.0 / float(G.room_speed))
			else:
				life += (2.0 / float(G.room_speed))
		if ((float(life) >= float(maxlife))):
			self.instance_destroy()


func outside_view():
	self.instance_destroy()


func draw():
	var l_e = null
	if (G.eq(drawnImageIndex, (-1.0))):
		drawnImageIndex = 0.0
		drawnImageSpeed = image_speed
		drawnImageNumber = image_number
		if (G.eq(drawnImageNumber, (-1.0))):
			drawnImageNumber = 0.0
	l_e = 10.0
	i = 0.0
	while (float(i) < float(((6.0 * life)))):
		G.draw_sprite_ext(sprite_index, 0.0, (x - l_e), y, 1.0, 1.0, 0.0, G.c_white, 0.1)
		l_e += 15.0
		i += 1.0
	if ((float(life) >= 1.5)):
		if (G.eq(draw_count, 0.0)):
			draw_count = 0.2
			v_draw = (not v_draw)
		draw_count -= (1.0 / float(G.room_speed))
	if (v_draw):
		G.draw_sprite_ext(sprite_index, drawnImageIndex, x, y, 1.0, 1.0, 0.0, G.c_white, 1.0)
	if ((float(drawnImageSpeed) > 0.0)):
		drawnImageIndex = fmod(((drawnImageIndex + drawnImageSpeed)), drawnImageNumber)
