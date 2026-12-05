extends Node
## Emulación del sistema de audio de GameMaker:Studio (audio_play_sound & cía).
## Los sonidos se identifican por nombre (String) y cada reproducción devuelve un id (int).

const MAX_VOICES := 48

var sounds: Dictionary = {}      # nombre -> {file, vol}
var _streams: Dictionary = {}
var _voices: Dictionary = {}     # id -> voice dict
var _next_id := 1
var _pool: Array = []

## Modo determinista (partida online en lockstep): lo que el juego consulta del audio
## (audio_is_playing, audio_sound_get_gain) se calcula con el contador de frames de la simulación
## y no con la reproducción real, que depende del reloj de cada equipo.
var det := false
var det_frame := 0
var _det: Dictionary = {}        # id -> {name, end, loop, paused, gain, target, rate}


func set_deterministic(on: bool) -> void:
	det = on
	det_frame = 0
	_det.clear()
	if on:
		_next_id = 1


## Un step de la simulación (1/60 s) en modo determinista
func det_tick() -> void:
	det_frame += 1
	for id in _det.keys():
		var d: Dictionary = _det[id]
		if not d["loop"] and d["end"] <= det_frame:
			_det.erase(id)
		elif d["rate"] > 0.0 and d["gain"] != d["target"]:
			d["gain"] = move_toward(d["gain"], d["target"], d["rate"] / 60.0)


func _det_ids(snd) -> Array:
	if snd == null:
		return []
	if typeof(snd) == TYPE_STRING:
		var r: Array = []
		for id in _det.keys():
			if _det[id]["name"] == snd:
				r.append(id)
		return r
	if _det.has(int(snd)):
		return [int(snd)]
	return []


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
	if det:
		_det[_next_id] = {"name": name, "end": det_frame + maxi(1, ceili(st.get_length() * 60.0)), "loop": loop,
			"paused": false, "gain": 1.0, "target": 1.0, "rate": 0.0}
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
			if det:
				_next_id += 1
				return _next_id - 1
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
	if det:
		for id in _det_ids(snd):
			if not _det[id]["paused"]:
				return true
		return false
	for id in _ids_for(snd):
		if not _voices[id]["paused"]:
			return true
	return false


func audio_stop_sound(snd) -> void:
	for id in _det_ids(snd):
		_det.erase(id)
	for id in _ids_for(snd):
		var v: Dictionary = _voices[id]
		_voices.erase(id)
		v["p"].stop()


func audio_stop_all() -> void:
	_det.clear()
	for id in _voices.keys():
		_voices[id]["p"].stop()
	_voices.clear()


func audio_pause_sound(snd) -> void:
	for id in _det_ids(snd):
		_det[id]["paused"] = true
	for id in _ids_for(snd):
		_voices[id]["paused"] = true
		_voices[id]["p"].stream_paused = true


func audio_resume_sound(snd) -> void:
	for id in _det_ids(snd):
		_det[id]["paused"] = false
	for id in _ids_for(snd):
		_voices[id]["paused"] = false
		_voices[id]["p"].stream_paused = false


func audio_sound_pitch(snd, pitch) -> void:
	for id in _ids_for(snd):
		_voices[id]["p"].pitch_scale = max(0.01, float(pitch))


## audio_sound_gain(id, gain, ms)
func audio_sound_gain(snd, gain, ms) -> void:
	for id in _det_ids(snd):
		var d: Dictionary = _det[id]
		d["target"] = float(gain)
		if float(ms) <= 0.0:
			d["gain"] = float(gain)
			d["rate"] = 0.0
		else:
			d["rate"] = absf(float(gain) - d["gain"]) / (float(ms) / 1000.0)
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
	if det:
		var dids := _det_ids(snd)
		return 0.0 if dids.is_empty() else _det[dids[0]]["gain"]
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
