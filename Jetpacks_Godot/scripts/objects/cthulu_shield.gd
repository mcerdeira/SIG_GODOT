extends GMInst
## Objeto GML: cthulu_shield

var dir_new = null
var dir_now = null
var expansive = null
var playerhurt = null
var totaldgr = null


func _init() -> void:
	obj = "cthulu_shield"
	sprite_index = "shield_spr"
	depth = 0.0
	visible = true


func create():
	expansive = false
	playerhurt = false
	totaldgr = 0.0
	image_speed = 0.1


func step():
	var l_xx = null
	var l_yy = null
	var l_delta = null
	var l_spd = null
	if (((not G.pause) and (not G.gameover))):
		if ((not (G.instance_exists(get("follow"))))):
			S.doAExplosion(self)
			self.instance_destroy()
		else:
			l_xx = get("follow").x
			l_yy = get("follow").y
			l_delta = ((60.0 / float(1000000.0)) * G.delta_time)
			if (G.eq(G.time, G.timeT)):
				l_spd = ((7.0 * l_delta) * get("dir"))
			else:
				l_spd = ((1.0 * l_delta) * get("dir"))
			dir_now = G.point_direction(l_xx, l_yy, x, y)
			dir_new = ((dir_now + l_spd))
			totaldgr += absf((dir_now - dir_new))
			x = (G.lengthdir_x(get("radius"), dir_new) + l_xx)
			y = (G.lengthdir_y(get("radius"), dir_new) + l_yy)
			image_angle = G.point_direction(x, y, l_xx, l_yy)
			if ((float(totaldgr) >= 360.0)):
				totaldgr = 0.0


func _ev_user0():
	S.doAExplosion(self)
	self.instance_destroy()


func user_event(n: int):
	match n:
		0:
			_ev_user0()
