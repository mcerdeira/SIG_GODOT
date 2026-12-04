extends GMInst
## Objeto GML: boss_life

var life = null
var parent = null
var total = null
var yajus = null


func _init() -> void:
	obj = "boss_life"
	sprite_index = "boss_empty_bar"
	depth = -99999.0
	visible = true


func create():
	parent = null
	total = (-1.0)
	life = (-1.0)
	yajus = true


func step():
	if (((not G.pause) and (not G.gameover))):
		if (((float(G.instance_number("dialog_cin")) > 0.0) and G.eq(visible, true))):
			visible = false
		if ((G.eq(G.instance_number("dialog_cin"), 0.0) and G.eq(visible, false))):
			visible = true
		if (G.eq(visible, true)):
			life = parent.life
			if (yajus):
				if ((float(y) < float(G.sprite_get_height("boss_bar")))):
					y += (100.0 / float(G.room_speed))
				else:
					yajus = false
					y = G.sprite_get_height("boss_bar")


func draw():
	G.draw_sprite_ext("boss_bar", 0.0, (x - ((sprite_width / float(2.0)))), y, (life / float(total)), 1.0, 0.0, G.c_white, 1.0)
	self.draw_self()
