extends GMInst
## Objeto GML: snake_head2

var arrow_fall = null
var bigexplode = null
var damage = null
var damage_imgtime = null
var expansive = null
var lookdir = null
var nodamage = null
var playerhurt = null
var style = null


func _init() -> void:
	obj = "snake_head2"
	sprite_index = "snake_head2_spr"
	depth = 0.0
	visible = true


func create():
	nodamage = false
	damage = 0.0
	damage_imgtime = 0.0
	bigexplode = true
	expansive = false
	playerhurt = false
	style = ""
	arrow_fall = false
	speed = 10.0
	lookdir = 0.0
	image_speed = 0.0


func step():
	var l_inst = null
	if (((not G.pause) and (not G.gameover))):
		if (G.instance_exists("obj_rtype_outslay_head1")):
			lookdir = G.point_direction(x, y, G.first("obj_rtype_outslay_head1").x, G.first("obj_rtype_outslay_head1").y)
			image_angle = lookdir
			l_inst = self.instance_place(x, y, "player")
			if ((l_inst != null)):
				if ((float(l_inst.shielded) > 0.0)):
					damage = 3.0
				else:
					for _w92 in G.with_iter((l_inst)):
						if _w92.destroyed or not _w92.gm_active:
							continue
						_w92.user_event(int(0.0))
			if ((float(damage_imgtime) > 0.0)):
				damage_imgtime -= (1.0 / float(G.room_speed))
				if ((float(damage_imgtime) <= 0.0)):
					image_speed = 0.0
					image_index = 0.0
			if ((float(damage) > 0.0)):
				if (bigexplode):
					damage_imgtime = 0.7
					image_speed = 0.5
				for _o93 in G.all("obj_rtype_outslay_head1"):
					_o93.life -= damage
				damage = 0.0
		if ((not G.instance_exists("obj_rtype_outslay_head1"))):
			S.doAExplosion(self)
			self.instance_destroy()
	else:
		speed = 0.0
