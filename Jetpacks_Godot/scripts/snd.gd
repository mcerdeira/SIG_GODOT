extends Node
## Emulación del sistema de audio de GameMaker:Studio (audio_play_sound & cía).
## Los sonidos se identifican por nombre (String) y cada reproducción devuelve un id (int).

const MAX_VOICES := 48

var sounds: Dictionary = {}      # nombre -> {file, vol}
var _streams: Dictionary = {}
var _voices: Dictionary = {}     # id -> voice dict
var _next_id := 1
var _pool: Array = []


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	sounds = JSON.parse_string(FileAccess.get_file_as_string("res://data/sounds.json"))
	for i in MAX_VOICES:
		var p := AudioStreamPlayer.new()
		add_child(p)
		p.finished.connect(_on_finished.bind(p))
		_pool.append(p)


func _stream(name: String) -> AudioStream:
	if _streams.has(name):
		return _streams[name]
	if not sounds.has(name):
		push_warning("Sonido desconocido: " + name)
		return null
	var s: AudioStream = load("res://assets/sounds/" + sounds[name]["file"])
	_streams[name] = s
	return s


func _gain_db(v: Dictionary) -> float:
	var g: float = v["base"] * v["gain"]
	if g <= 0.0001:
		return -80.0
	return linear_to_db(g)


func play(name: String, loop := false) -> int:
	var st := _stream(name)
	if st == null:
		return -1
	var p: AudioStreamPlayer = null
	for c in _pool:
		if not c.playing and not _player_in_use(c):
			p = c
			break
	if p == null:
		# Roba la voz más antigua que no esté en loop
		var oldest := -1
		for id in _voices.keys():
			if not _voices[id]["loop"] and (oldest == -1 or id < oldest):
				oldest = id
		if oldest == -1:
			return -1
		p = _voices[oldest]["p"]
		_voices.erase(oldest)
		p.stop()
	var id := _next_id
	_next_id += 1
	p.stream = st
	p.pitch_scale = 1.0
	p.stream_paused = false
	var v := {"p": p, "name": name, "loop": loop, "base": float(sounds[name]["vol"]), "gain": 1.0,
		"target": 1.0, "rate": 0.0, "paused": false}
	_voices[id] = v
	p.volume_db = _gain_db(v)
	p.play()
	return id


func _player_in_use(p) -> bool:
	for v in _voices.values():
		if v["p"] == p:
			return true
	return false


func _on_finished(p: AudioStreamPlayer) -> void:
	for id in _voices.keys():
		var v: Dictionary = _voices[id]
		if v["p"] == p:
			if v["loop"]:
				p.play()
			else:
				_voices.erase(id)
			return


func _ids_for(snd) -> Array:
	if snd == null:
		return []
	if typeof(snd) == TYPE_STRING:
		var r: Array = []
		for id in _voices.keys():
			if _voices[id]["name"] == snd:
				r.append(id)
		return r
	if _voices.has(int(snd)):
		return [int(snd)]
	return []


func audio_is_playing(snd) -> bool:
	for id in _ids_for(snd):
		if not _voices[id]["paused"]:
			return true
	return false


func audio_stop_sound(snd) -> void:
	for id in _ids_for(snd):
		var v: Dictionary = _voices[id]
		_voices.erase(id)
		v["p"].stop()


func audio_stop_all() -> void:
	for id in _voices.keys():
		_voices[id]["p"].stop()
	_voices.clear()


func audio_pause_sound(snd) -> void:
	for id in _ids_for(snd):
		_voices[id]["paused"] = true
		_voices[id]["p"].stream_paused = true


func audio_resume_sound(snd) -> void:
	for id in _ids_for(snd):
		_voices[id]["paused"] = false
		_voices[id]["p"].stream_paused = false


func audio_sound_pitch(snd, pitch) -> void:
	for id in _ids_for(snd):
		_voices[id]["p"].pitch_scale = max(0.01, float(pitch))


## audio_sound_gain(id, gain, ms)
func audio_sound_gain(snd, gain, ms) -> void:
	for id in _ids_for(snd):
		var v: Dictionary = _voices[id]
		v["target"] = float(gain)
		if float(ms) <= 0.0:
			v["gain"] = float(gain)
			v["rate"] = 0.0
			v["p"].volume_db = _gain_db(v)
		else:
			v["rate"] = absf(float(gain) - v["gain"]) / (float(ms) / 1000.0)


func audio_sound_get_gain(snd) -> float:
	var ids := _ids_for(snd)
	if ids.is_empty():
		return 0.0
	return _voices[ids[0]]["gain"]


func audio_master_gain(g) -> void:
	var bus := AudioServer.get_bus_index("Master")
	AudioServer.set_bus_volume_db(bus, -80.0 if float(g) <= 0.0001 else linear_to_db(float(g)))


func _process(delta: float) -> void:
	for v in _voices.values():
		if v["rate"] > 0.0 and v["gain"] != v["target"]:
			v["gain"] = move_toward(v["gain"], v["target"], v["rate"] * delta)
			v["p"].volume_db = _gain_db(v)
