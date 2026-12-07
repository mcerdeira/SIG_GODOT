extends "res://scripts/objects/options_obj.gd"
## Extensión del port (no está en el GML): el menú Options agrega "Display" (ventana / pantalla completa).
##   0 Music & SoundFX · 1 Controller P1 · 2 Controller P2 · 3 Display · 4 Back
## Los ítems originales llaman a doAction con su índice original (Back = 3).

const DISPLAY := 3
const LAST := 4


func step():
	if (S.someCtrl(self, "enter", aldown)):
		if (ctrlswitch):
			Snd.play("enter_snd", false)
			if G.eq(pos, DISPLAY):
				ctrlswitch = false
				G.set_fullscreen(not G.fullscreen)
			else:
				S.doAction(self, pos if pos < DISPLAY else pos - 1, "options")
	else:
		ctrlswitch = true
	if (S.someCtrl(self, "up", aldown)):
		pos -= 1.0
		Snd.play("blip_snd", false)
	if (S.someCtrl(self, "down", aldown)):
		pos += 1.0
		Snd.play("blip_snd", false)
	if ((float(pos) > LAST)):
		pos = 0.0
	if ((float(pos) < 0.0)):
		pos = float(LAST)
	aldown = ((S.someCtrl(self, "up", false) or S.someCtrl(self, "down", false)))


func _item_color(i) -> void:
	G.draw_set_color(G.c_yellow if G.eq(pos, i) else G.c_white)


func draw_gui():
	var l_disp_W = G.disp_GUI_W
	var l_disp_H = G.disp_GUI_H
	var q = G.string_height("Q")
	G.draw_set_halign(1)
	G.draw_set_valign(2)
	G.draw_set_font("time_timer")
	G.draw_set_color(G.c_white)
	var small = (G.font_size - ((G.font_size / float(3.0))))
	G.draw_text_transformed((l_disp_W / float(2.0)), q, G.filename_dir("options.dat"), small, small, 0.0)
	var x = l_disp_W / float(2.0)
	_item_color(0)
	G.draw_text_transformed(x, l_disp_H - q * 7.0, ("Music & SoundFX: " + G.aget(value, 0.0)), G.font_size, G.font_size, 0.0)
	_item_color(1)
	G.draw_text_transformed(x, l_disp_H - q * 6.0, ("Controller Player 1: " + G.aget(value, 1.0)), G.font_size, G.font_size, 0.0)
	_item_color(2)
	if (((not G.joy0exists) and (not G.joy1exists))):
		G.draw_text_transformed(x, l_disp_H - q * 5.0, "Controller Player 2: Please plug-in a gamepad", G.font_size, G.font_size, 0.0)
	else:
		G.draw_text_transformed(x, l_disp_H - q * 5.0, ("Controller Player 2: " + G.aget(value, 2.0)), G.font_size, G.font_size, 0.0)
	_item_color(DISPLAY)
	G.draw_text_transformed(x, l_disp_H - q * 4.0, ("Display: " + ("FULLSCREEN" if G.fullscreen else "WINDOWED")), G.font_size, G.font_size, 0.0)
	_item_color(LAST)
	G.draw_text_transformed(x, l_disp_H - q * 3.0, "Back", G.font_size, G.font_size, 0.0)
	G.draw_set_color(G.c_white)
	G.draw_text_transformed(x, (l_disp_H - q), ((((((("gamepad1:" + G.gm_string(G.joy0exists)) + " xbox:") + G.gm_string(G.joy0xbox)) + " gamepad2:") + G.gm_string(G.joy1exists)) + " xbox:") + G.gm_string(G.joy1xbox)), (G.font_size / float(2.0)), (G.font_size / float(2.0)), 0.0)
