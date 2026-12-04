extends GMInst
## Objeto GML: credit_obj

var ctrlswitch = null
var text = null
var ypos = null


func _init() -> void:
	obj = "credit_obj"
	sprite_index = ""
	depth = 0.0
	visible = true
	has_gui = true


func create():
	S.ScreenInit(self)
	G.fakepause = false
	ypos = G.disp_H
	ctrlswitch = false
	text = (("== " + G.GAMENAME) + " ==\n\n\nA game by\n\n\n@martin_cerdeira \n\nand\n\nLisandro 'Noid.EXE' Lorea\n\n\n\n\n\nA very special thanks to, Jupitron!#\nhttps://twitter.com/jupitron#\n\n\n\n\nA super special mention to:\n\n\n\n'El cerebro de la bestia' (@LaBestiaPod)\n\n\n\nThe best nintendo podcast in the galaxy!\n\n\n\n\n\n\n\n\n-*   Published by    *-\n\n\n\nMartin Cerdeira.\n\n\n\n\n-*   Music    *-\n\n\nMain Theme 1: 'Chaos'#by http://pitfall.newgrounds.com/\n\nMain Theme 2: 'World 10 (Azureflux Remix)'#by http://freemusicarchive.org/music/Rushjet1\n\nMain Theme 3: 'Duty Cycle GB'#by http://freemusicarchive.org/music/Azureflux\n\nTitle Theme: 'Swedish Fish'#by http://sinclairstrange.newgrounds.com/\n\nIntro Theme: 'Something, Something, Knight'#by http://freemusicarchive.org/music/RoccoW\n\nBosses Theme: 'Pixelated Insanity'#by http://error104.newgrounds.com/\n\nEnding Theme: 'Space Egg'#by http://sinclairstrange.newgrounds.com/\n\nThanks for playing!!\n")


func step():
	if (S.someCtrl(self, "enter", false)):
		if (ctrlswitch):
			G.room_goto("Splash")
	else:
		ctrlswitch = true
	ypos -= (80.0 / float(G.room_speed))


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
