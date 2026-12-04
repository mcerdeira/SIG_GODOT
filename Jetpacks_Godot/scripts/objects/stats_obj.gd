extends GMInst
## Objeto GML: stats_obj

var aldown = null
var ctrlswitch = null
var pos = null
var timeString = null
var value = null


func _init() -> void:
	obj = "stats_obj"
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


func step():
	if (S.someCtrl(self, "enter", aldown)):
		if (ctrlswitch):
			Snd.play("enter_snd", false)
			G.room_goto("Splash")
	else:
		ctrlswitch = true
	aldown = ((S.someCtrl(self, "up", false) or S.someCtrl(self, "down", false)))


func draw_gui():
	var l_disp_W = null
	var l_disp_H = null
	var l_init = null
	var l_Totaltring = null
	var l_days = null
	var l_hours = null
	var l_minutes = null
	var l_seconds = null
	l_disp_W = G.disp_GUI_W
	l_disp_H = G.disp_GUI_H
	G.draw_set_halign(1)
	G.draw_set_valign(0)
	G.draw_set_font("time_timer")
	G.draw_set_color(G.c_white)
	l_init = 0.0
	l_days = (G.timeplayed / float(86400.0))
	l_hours = floorf(fmod(((G.timeplayed / float(3600.0))), 24.0))
	l_minutes = floorf(fmod(((G.timeplayed / float(60.0))), 60.0))
	l_seconds = fmod(G.timeplayed, 60.0)
	timeString = (((((((G.gm_string(floorf(l_days)) + " days#") + G.gm_string(l_hours)) + " hours#") + G.gm_string(l_minutes)) + " minutes#") + G.gm_string(l_seconds)) + " seconds#")
	l_Totaltring = (("Time Played: " + timeString) + "#")
	l_Totaltring += (("Total Kills: " + G.gm_string(G.totalkills)) + "#")
	l_Totaltring += (("Total Deaths: " + G.gm_string(G.totalhits)) + "#")
	l_Totaltring += ("Total Time Distorts: " + G.gm_string(G.Ttimestoped))
	G.draw_text(((l_disp_W / float(2.0))), l_init, l_Totaltring)
	G.draw_set_color(G.c_yellow)
	G.draw_text((l_disp_W / float(2.0)), (l_disp_H - ((G.string_height("Q") * 2.0))), "Back")
