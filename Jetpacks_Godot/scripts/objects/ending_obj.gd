extends GMInst
## Objeto GML: ending_obj

var alpha = null
var file_count = null
var file_cursor = null
var files = null
var sec_count = null
var text = null
var ypos = null


func _init() -> void:
	obj = "ending_obj"
	sprite_index = ""
	depth = 0.0
	visible = true
	has_gui = true


func create():
	var l_file_name = null
	var l_limit = null
	S.ScreenInit(self)
	alpha = 1.0
	ypos = G.disp_H
	text = "GREAT!!\n\n\nYou destroyed the monkey traitor and\nfulfilled the mission, restoring\nthe peace in the universe\nfor the years to come...\n\nThank you, brave warriors!\n\nAnd thanks for playing!!!!!\n\n== THE END ==\n"
	Snd.audio_stop_all()
	G.Main_Theme_ID = Snd.play("Ending_Theme", true)
	l_limit = 100.0
	file_count = 0.0
	file_cursor = (-1.0)
	sec_count = 0.0
	l_file_name = G.file_find_first(("user://" + "\\Screens\\*.png"), 0.0)
	while ((l_file_name != "")):
		files = G.aset(files, file_count, (("user://" + "\\Screens\\") + l_file_name))
		file_count += 1.0
		l_file_name = G.file_find_next()
		if (G.eq(file_count, l_limit)):
			break
	G.file_find_close()


func step():
	var l_spr = null
	if (G.eq(sec_count, 0.0)):
		if ((not G.eq(file_cursor, (-1.0)))):
			G.sprite_delete(sprite_index)
		else:
			file_cursor = 0.0
		l_spr = G.sprite_add(G.aget(files, file_cursor), 0.0, false, false, 0.0, 0.0)
		sprite_index = l_spr
		sec_count = 3.0
		file_cursor += 1.0
		if (G.eq(file_cursor, file_count)):
			file_cursor = 0.0
	sec_count -= (1.0 / float(G.room_speed))
	ypos -= (50.0 / float(G.room_speed))
	if ((float(ypos) < float((-1250.0)))):
		if (G.eq(alpha, 1.0)):
			Snd.audio_sound_gain(G.Main_Theme_ID, 0.0, 2000.0)
		alpha -= (0.5 / float(G.room_speed))
	if ((float(Snd.audio_sound_get_gain(G.Main_Theme_ID)) <= 0.0)):
		G.room_goto("Splash")


func draw_gui():
	var l_disp_W = null
	var l_disp_H = null
	l_disp_W = G.disp_GUI_W
	l_disp_H = G.disp_GUI_H
	G.draw_set_halign(1)
	G.draw_set_valign(0)
	G.draw_set_font("time_timer")
	G.draw_set_color(G.c_white)
	G.draw_text_transformed((l_disp_W / float(2.0)), ypos, text, G.font_size, G.font_size, 0.0)


func draw():
	G.draw_sprite_ext(sprite_index, 0.0, 0.0, 0.0, 1.0, 1.0, 0.0, G.c_yellow, alpha)
