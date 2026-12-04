extends GMInst
## Objeto GML: dialog_cin

var MAX = null
var count = null
var curr_text = null
var drawnImageIndex = null
var drawnImageNumber = null
var drawnImageSpeed = null
var i = null
var interval = null
var link = null
var link_name = null
var text = null


func _init() -> void:
	obj = "dialog_cin"
	sprite_index = ""
	depth = 0.0
	visible = true


func create():
	link = null
	link_name = ""
	text = G.aset(text, 10.0, "")
	MAX = 10.0
	curr_text = 0.0
	count = 0.0
	interval = 0.0
	drawnImageIndex = (-1.0)
	drawnImageSpeed = (-1.0)
	drawnImageNumber = (-1.0)
	i = 0.0
	while (float(i) <= float(MAX)):
		text = G.aset(text, i, "")
		i += 1.0


func destroy_event():
	var _sw6 = (link_name)
	if (typeof(_sw6) == TYPE_STRING and _sw6 == "miniboss5") or (typeof(_sw6) == TYPE_STRING and _sw6 == "boss5"):
		link.standby = false


func step():
	if (((not G.pause) and (not G.gameover))):
		if ((float(count) <= float(interval))):
			count += (1.0 / float(G.room_speed))
		else:
			count = 0.0
			if (((float(((curr_text + 1.0))) > float(MAX)) or (G.aget(text, ((curr_text + 1.0))) == ""))):
				self.instance_destroy()
			else:
				curr_text += 1.0


func draw():
	if (G.eq(drawnImageIndex, (-1.0))):
		drawnImageIndex = 0.0
		drawnImageSpeed = image_speed
		drawnImageNumber = image_number
		if (G.eq(drawnImageNumber, (-1.0))):
			drawnImageNumber = 0.0
	G.draw_set_alpha(0.30)
	G.draw_set_color(G.c_gray)
	G.draw_rectangle(0.0, 0.0, (G.disp_W - 50.0), (sprite_width + 50.0), false)
	G.draw_set_alpha(1.0)
	G.draw_set_color(G.c_white)
	G.draw_rectangle(0.0, 0.0, (G.disp_W - 50.0), (sprite_width + 50.0), true)
	G.draw_set_halign(0)
	G.draw_set_valign(0)
	G.draw_set_font("score_font")
	G.draw_set_color(G.c_white)
	G.draw_text(20.0, 20.0, G.aget(text, curr_text))
	G.draw_sprite(sprite_index, drawnImageIndex, (((((G.disp_W - 50.0)) - ((sprite_width / float(2.0))))) - 20.0), (((sprite_height / float(2.0))) + 20.0))
	if ((float(drawnImageSpeed) > 0.0)):
		drawnImageIndex = fmod(((drawnImageIndex + drawnImageSpeed)), drawnImageNumber)
