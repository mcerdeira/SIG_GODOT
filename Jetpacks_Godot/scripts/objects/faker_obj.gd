extends GMInst
## Objeto GML: faker_obj

var anim_speed = null
var arrow_fall = null
var damage = null
var expansive = null
var nodamage = null
var oktodie = null
var playerhurt = null
var replace = null
var style = null


func _init() -> void:
	obj = "faker_obj"
	sprite_index = ""
	depth = 0.0
	visible = true


func create():
	replace = ""
	anim_speed = 0.0
	nodamage = true
	damage = 0.0
	style = ""
	expansive = false
	playerhurt = false
	oktodie = false
	arrow_fall = false


func step():
	var l_tmp = null
	if (((not G.pause) and (not G.gameover))):
		if ((not oktodie)):
			if ((float(((x + ((sprite_width / float(2.0)))) + 10.0)) > float(G.disp_W))):
				x -= (((G.time / float(10.0))) / float(G.room_speed))
			elif (nodamage):
				image_speed = anim_speed
				nodamage = false
		else:
			var _sw33 = (replace)
			if (typeof(_sw33) == TYPE_STRING and _sw33 == "heart"):
				l_tmp = G.instance_create(x, y, "enemy_obj")
				l_tmp.life = (((350.0 * 2.0)) * G.LEVELUP)
				l_tmp.sw = (-1.0)
				l_tmp.style = "miniboss4"
				l_tmp.image_speed = 0.2
				l_tmp.sprite_index = "miniboss4b_spr"
				l_tmp.bigexplode = true
				l_tmp.nodamage = true
				l_tmp.boss = true
				S.BossLife(self, l_tmp, l_tmp.life)
			self.instance_destroy()


func animation_end():
	if ((not oktodie)):
		oktodie = true
		visible = false
