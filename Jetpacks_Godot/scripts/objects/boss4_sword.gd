extends GMInst
## Objeto GML: boss4_sword

var ang = null
var arrow_fall = null
var att_t = null
var att_x = null
var attack = null
var cannon = null
var damage = null
var expansive = null
var link = null
var playerhurt = null
var style = null


func _init() -> void:
	obj = "boss4_sword"
	sprite_index = "boss4sword_spr"
	depth = 0.0
	visible = true


func create():
	arrow_fall = false
	link = null
	attack = false
	att_x = 1.0
	ang = 0.0
	att_t = 0.0
	cannon = false
	damage = 0.0
	style = ""
	expansive = false
	playerhurt = false


func step():
	var l_inst = null
	if (((not G.pause) and (not G.gameover))):
		x = link.x
		y = link.y
		if (attack):
			if ((float(att_t) <= 0.0)):
				att_t = 0.1
				var _sw2 = (ang)
				if G.eq(_sw2, 0.0):
					image_angle = 20.0
				elif G.eq(_sw2, 1.0):
					image_angle = (-20.0)
				elif G.eq(_sw2, 2.0):
					image_angle = 0.0
				ang += 1.0
				if ((float(ang) > 2.0)):
					ang = 0.0
			else:
				att_t -= (1.0 / float(G.room_speed))
			x -= ((G.sprite_get_width("boss4_spr") / float(2.0)))
		elif (cannon):
			image_angle = (-10.0)
		elif ((not G.eq(image_angle, 0.0))):
			image_angle = 0.0
		l_inst = self.instance_place(x, y, "player")
		if ((l_inst != null)):
			if ((float(l_inst.shielded) > 0.0)):
				pass
			else:
				for _w3 in G.with_iter((l_inst)):
					if _w3.destroyed or not _w3.gm_active:
						continue
					_w3.user_event(int(0.0))


func _ev_user0():
	S.doAExplosion(self)
	self.instance_destroy()


func user_event(n: int):
	match n:
		0:
			_ev_user0()
