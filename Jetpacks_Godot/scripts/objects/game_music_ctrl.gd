extends GMInst
## Objeto GML: game_music_ctrl

var delayplay = null
var lockGain = null
var songdelay = null


func _init() -> void:
	obj = "game_music_ctrl"
	sprite_index = ""
	depth = 0.0
	visible = true


func create():
	G.masterGain = 1.0
	songdelay = ""
	delayplay = 0.0
	lockGain = false
	Snd.audio_stop_all()
	S.ChooseMusic(self)


func step():
	if (((not G.gameover) and (not G.pause))):
		if ((float(delayplay) > 0.0)):
			delayplay -= (1.0 / float(G.room_speed))
			if ((float(delayplay) <= 0.0)):
				if ((songdelay == "main")):
					S.ChooseMusic(self)
				else:
					S.ChooseMusicBoss(self)
				Snd.audio_sound_gain(G.Main_Theme_ID, 1.0, 0.0)
				lockGain = false
				songdelay = ""
				delayplay = 0.0


func _ev_user6():
	if ((not lockGain)):
		G.masterGain = 0.0
		Snd.audio_sound_gain(G.Main_Theme_ID, 0.0, 0.0)


func _ev_user5():
	Snd.audio_stop_all()
	songdelay = "main"
	delayplay = 0.7


func _ev_user4():
	Snd.audio_stop_all()
	songdelay = "boss"
	delayplay = 1.0


func _ev_user3():
	if ((not lockGain)):
		G.masterGain = 1.0
		Snd.audio_sound_gain(G.Main_Theme_ID, 1.0, 0.0)


func _ev_user2():
	if ((not lockGain)):
		G.masterGain = 0.3
		Snd.audio_sound_gain(G.Main_Theme_ID, 0.3, 0.0)


func _ev_user1():
	G.masterGain = 1.0
	G.Main_Theme_ID = Snd.play(G.choose(["Main_Theme", "Main_Theme2", "Main_Theme3"]), true)
	Snd.audio_sound_gain(G.Main_Theme_ID, 1.0, 2000.0)
	lockGain = true


func _ev_user0():
	G.masterGain = 0.0
	Snd.audio_sound_gain(G.Main_Theme_ID, 0.0, 2000.0)
	lockGain = true


func user_event(n: int):
	match n:
		0:
			_ev_user0()
		1:
			_ev_user1()
		2:
			_ev_user2()
		3:
			_ev_user3()
		4:
			_ev_user4()
		5:
			_ev_user5()
		6:
			_ev_user6()
