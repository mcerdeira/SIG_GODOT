extends GMInst
## Objeto GML: scoreup_obj

var active = null
var revalue = null
var revaluetimer = null
var timer = null
var value = null


func _init() -> void:
	obj = "scoreup_obj"
	sprite_index = ""
	depth = -99999.0
	visible = true
	has_outside = true


func create():
	revalue = 0.0
	revaluetimer = 0.0
	active = true
	timer = 2.0
	value = 0.0
	image_speed = 0.1
	image_xscale = G.choose([1.0, 1.5])
	image_yscale = image_xscale


func destroy_event():
	if ((not active)):
		for _o70 in G.all("game_obj"):
			_o70.tiltbar = 0.0
		for _o71 in G.all("game_obj"):
			_o71.tilttext = ""


func step():
	if ((float(revaluetimer) <= 0.0)):
		if ((not G.eq(revalue, 0.0))):
			value += 1.0
			revalue -= 1.0
			active = true
			timer = 2.0
		revaluetimer = 0.09
	revaluetimer -= (1.0 / float(G.room_speed))
	if (active):
		if ((float(timer) <= 0.0)):
			active = false
		timer -= (1.0 / float(G.room_speed))
		for _o72 in G.all("game_obj"):
			_o72.tiltbar = 2.0
		for _o73 in G.all("game_obj"):
			_o73.tilttext = ("+" + G.gm_string(value))
	else:
		self.instance_destroy()
	if (G.gameover):
		self.instance_destroy()


func outside_view():
	if ((float(y) < float((-15.0)))):
		self.instance_destroy()
