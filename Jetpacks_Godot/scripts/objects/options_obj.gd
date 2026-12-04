extends GMInst
## Objeto GML: options_obj

var aldown = null
var ctrlswitch = null
var pos = null
var value = null


func _init() -> void:
	obj = "options_obj"
	sprite_index = ""
	depth = 0.0
	visible = true
	has_gui = true


func create():
	S.ScreenInit(self)
	G.fakepause = false
	pos = 0.0
	aldown = false
	ctrlswitch = false
	value = G.aset(value, 0.0, G.audio_disabled)
	value = G.aset(value, 1.0, G.p1control)
	value = G.aset(value, 2.0, G.p2control)
	S.getJoyCount(self)


func step():
	if (S.someCtrl(self, "enter", aldown)):
		if (ctrlswitch):
			Snd.play("enter_snd", false)
			S.doAction(self, pos, "options")
	else:
		ctrlswitch = true
	if (S.someCtrl(self, "up", aldown)):
		pos -= 1.0
		Snd.play("blip_snd", false)
	if (S.someCtrl(self, "down", aldown)):
		pos += 1.0
		Snd.play("blip_snd", false)
	if ((float(pos) > 3.0)):
		pos = 0.0
	if ((float(pos) < 0.0)):
		pos = 3.0
	aldown = ((S.someCtrl(self, "up", false) or S.someCtrl(self, "down", false)))


func draw_gui():
	var l_disp_W = null
	var l_disp_H = null
	l_disp_W = G.disp_GUI_W
	l_disp_H = G.disp_GUI_H
	G.draw_set_halign(1)
	G.draw_set_valign(2)
	G.draw_set_font("time_timer")
	G.draw_set_color(G.c_white)
	G.draw_text_transformed((l_disp_W / float(2.0)), G.string_height("Q"), G.filename_dir("options.dat"), (G.font_size - ((G.font_size / float(3.0)))), (G.font_size - ((G.font_size / float(3.0)))), 0.0)
	if (G.eq(pos, 0.0)):
		G.draw_set_color(G.c_yellow)
	else:
		G.draw_set_color(G.c_white)
	G.draw_text_transformed((l_disp_W / float(2.0)), (l_disp_H - ((G.string_height("Q") * 6.0))), ("Music & SoundFX: " + G.aget(value, 0.0)), G.font_size, G.font_size, 0.0)
	if (G.eq(pos, 1.0)):
		G.draw_set_color(G.c_yellow)
	else:
		G.draw_set_color(G.c_white)
	G.draw_text_transformed((l_disp_W / float(2.0)), (l_disp_H - ((G.string_height("Q") * 5.0))), ("Controller Player 1: " + G.aget(value, 1.0)), G.font_size, G.font_size, 0.0)
	if (G.eq(pos, 2.0)):
		G.draw_set_color(G.c_yellow)
	else:
		G.draw_set_color(G.c_white)
	if (((not G.joy0exists) and (not G.joy1exists))):
		G.draw_text_transformed((l_disp_W / float(2.0)), (l_disp_H - ((G.string_height("Q") * 4.0))), "Controller Player 2: Please plug-in a gamepad", G.font_size, G.font_size, 0.0)
	else:
		G.draw_text_transformed((l_disp_W / float(2.0)), (l_disp_H - ((G.string_height("Q") * 4.0))), ("Controller Player 2: " + G.aget(value, 2.0)), G.font_size, G.font_size, 0.0)
	if (G.eq(pos, 3.0)):
		G.draw_set_color(G.c_yellow)
	else:
		G.draw_set_color(G.c_white)
	G.draw_text_transformed((l_disp_W / float(2.0)), (l_disp_H - ((G.string_height("Q") * 3.0))), "Back", G.font_size, G.font_size, 0.0)
	G.draw_set_color(G.c_white)
	G.draw_text_transformed((l_disp_W / float(2.0)), (l_disp_H - G.string_height("Q")), ((((((("gamepad1:" + G.gm_string(G.joy0exists)) + " xbox:") + G.gm_string(G.joy0xbox)) + " gamepad2:") + G.gm_string(G.joy1exists)) + " xbox:") + G.gm_string(G.joy1xbox)), (G.font_size / float(2.0)), (G.font_size / float(2.0)), 0.0)
