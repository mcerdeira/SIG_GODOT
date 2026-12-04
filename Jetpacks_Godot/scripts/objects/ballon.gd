extends GMInst
## Objeto GML: ballon

var K = null
var adjust = null
var found = null
var hit = null
var life = null
var parent = null
var parent_obj = null
var togg = null


func _init() -> void:
	obj = "ballon"
	sprite_index = "dialog_spr"
	depth = 0.0
	visible = true


func create():
	hit = false
	life = 3.0
	togg = 1.0
	parent_obj = null
	parent = ""
	found = false
	K = 0.0
	image_index = G.irandom(4.0)
	image_speed = 0.0
	adjust = (G.sprite_get_width("player_spr") / float(4.0))


func step():
	var l_i = null
	var l_p = null
	life -= (1.0 / float(G.room_speed))
	image_angle += (((50.0 / float(G.room_speed))) * togg)
	K += 1.0
	if (G.eq(K, 5.0)):
		K = 0.0
		togg *= (-1.0)
	if (G.eq(found, false)):
		found = true
		l_i = 0.0
		while (float(l_i) < float(G.instance_number("player"))):
			l_p = G.instance_find("player", l_i)
			if (G.eq(parent, l_p.v_name)):
				parent_obj = l_p
			l_i += 1.0
	x = (parent_obj.x + adjust)
	y = (parent_obj.y - ((adjust / float(2.0))))
	if ((float(life) <= 0.0)):
		self.instance_destroy()
