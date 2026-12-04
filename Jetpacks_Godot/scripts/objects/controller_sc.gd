extends GMInst
## Objeto GML: controller_sc

var aldown = null
var text = null
var time = null
var x1 = null
var x2 = null
var y1 = null
var y2 = null


func _init() -> void:
	obj = "controller_sc"
	sprite_index = ""
	depth = 0.0
	visible = true
	has_gui = true


func create():
	var l_disp_W = null
	var l_disp_H = null
	var l_c1 = null
	var l_c2 = null
	aldown = false
	l_disp_W = G.disp_W
	l_disp_H = G.disp_H
	if (G.BOSSCHALLENGE):
		Snd.audio_stop_all()
		Snd.play("Intro_snd", true)
	text = G.choose(["YOU ONLY NEED 2 BUTTONS!", "2 BUTTONS TO RULE THEM ALL..."])
	time = 7.0
	y1 = ((l_disp_H / float(2.0)))
	y2 = y1
	x1 = 0.0
	x2 = l_disp_W
	l_c1 = G.instance_create(x1, y1, "ctrl_obj")
	l_c1.sprite_index = "gamepad_spr"
	l_c1.image_speed = 0.06
	l_c2 = G.instance_create(x2, y1, "ctrl_obj")
	l_c2.sprite_index = "gamepad2_spr"
	l_c2.image_speed = 0.04


func step():
	if (S.quitForce(self)):
		G.game_end()
	if (S.someCtrl(self, "enter", aldown)):
		time -= 1.0
	aldown = S.someCtrl(self, "enter", false)
	time -= (1.0 / float(G.room_speed))
	if ((float(time) <= 0.0)):
		G.room_goto("PlayerSelect")


func draw_gui():
	var l_disp_W = null
	var l_disp_H = null
	var l_adj = null
	l_disp_W = G.disp_GUI_W
	l_disp_H = G.disp_GUI_H
	G.draw_set_halign(1)
	G.draw_set_valign(0)
	G.draw_set_font("powerup_fnt")
	G.draw_set_color(G.c_white)
	G.draw_text((l_disp_W / float(2.0)), 0.0, (G.gm_string(roundf(time)) + " s"))
	l_adj = G.string_height("M")
	G.draw_set_alpha(0.5)
	G.draw_set_font("time_timer")
	G.draw_text(((l_disp_W / float(2.0))), (l_adj + ((l_adj / float(2.0)))), text)
	G.draw_set_alpha(1.0)
