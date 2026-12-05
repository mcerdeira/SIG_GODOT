extends Node
## Multijugador online (extensión del port: no existe en el GML original).
##
## Lobby: ENet (cliente-servidor, hasta 4 jugadores). El host abre el puerto con UPnP (upnp_helper.gd).
##
## Partida: lockstep determinista. Cada equipo simula el juego completo y sólo viajan los inputs:
##  - cada jugador muestrea su input (un byte por frame) con "delay" frames de anticipación;
##  - los clientes mandan sus inputs al host; el host arma cada frame con los inputs de todos
##    ("frame confirmado") y lo reenvía a los clientes;
##  - todos simulan sólo frames confirmados, en el mismo orden, con la misma semilla y los mismos
##    globales, así que el resultado es idéntico en todos los equipos.
## Los paquetes de input son no confiables pero redundantes: se reenvía todo lo que el otro extremo
## todavía no confirmó, así una pérdida no frena la partida.
## Cada 120 frames los clientes mandan un checksum del estado para detectar desincronizaciones.

signal lobby_changed                              # cambió la lista de jugadores o el estado del lobby
signal status_changed(text: String, is_error: bool)
signal upnp_changed(text: String, ok: bool)
signal connected_ok                               # el cliente entró al lobby
signal session_closed(reason: String)             # se cerró la conexión (vuelve a la pantalla inicial)

const PROTOCOL := "sig-net-1"
const DEFAULT_PORT := 7777
const MAX_PLAYERS := 4
const CHAR_RANDOM := -1
const CHECK_EVERY := 120
const MAX_SEND := 60          # frames por paquete de input

# bits del input de cada jugador
const B_UP := 1
const B_DOWN := 2
const B_LEFT := 4
const B_RIGHT := 8
const B_FIRE := 16
const B_TIME := 32
const B_ENTER := 64
const B_PAUSE := 128

const UpnpHelper := preload("res://scripts/net/upnp_helper.gd")
const LobbyUI := preload("res://scripts/net/lobby.gd")

# ------------------------------------------------------------------ lobby
var peer: ENetMultiplayerPeer = null
var is_host := false
var connecting := false
var players: Array = []          # [{id, name, char, ping}] en orden de slot (el host es el slot 0)
var my_name := "Player"
var my_char := CHAR_RANDOM
var host_port := DEFAULT_PORT
var join_addr := ""
var join_port := DEFAULT_PORT
var lobby_open := false
var upnp := UpnpHelper.new()
var upnp_text := ""
var upnp_ok := false
var external_ip := ""
var _ui: CanvasLayer = null
var _ping_timer := 0.0
var _connect_timeout := 0.0

# ------------------------------------------------------------------ partida (lockstep)
var in_game := false
var game_id := 0
var n := 0                       # jugadores en la partida
var my_slot := 0
var delay := 4
var sim_frame := 0               # último frame simulado
var sampled := 0                 # último frame con input local muestreado
var confirmed: Dictionary = {}   # frame -> PackedByteArray(n)
var confirmed_last := 0
var cur_in := PackedByteArray()
var prev_in := PackedByteArray()
var names: Array = []            # nombre por slot
var styles: Array = []           # sprite del personaje por slot
var dropped: Array = []          # slot desconectado durante la partida
# cliente
var _my_inputs: Dictionary = {}  # frame -> int (pendientes de confirmación del host)
var _host_ack := 0               # último frame mío que el host ya tiene
# host
var _slot_peer: Array = []       # peer id por slot
var _slot_inputs: Array = []     # por slot: frame -> int
var _recv_last: Dictionary = {}  # peer -> último frame contiguo recibido de ese peer
var _client_ack: Dictionary = {} # peer -> último frame confirmado que ese peer ya tiene
var _hashes: Dictionary = {}     # frame -> checksum (host: propio; también los de clientes pendientes)
var _client_hashes: Dictionary = {}
var _erased := 0                 # host: frames confirmados ya descartados
var desync := false
var _stall := 0
var _local_backup: Dictionary = {}
var _overlay: Node2D = null
var _toast := ""
var _toast_time := 0.0


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	multiplayer.peer_connected.connect(_on_peer_connected)
	multiplayer.peer_disconnected.connect(_on_peer_disconnected)
	multiplayer.connected_to_server.connect(_on_connected)
	multiplayer.connection_failed.connect(_on_connection_failed)
	multiplayer.server_disconnected.connect(_on_server_disconnected)
	upnp.finished.connect(_on_upnp_finished)
	_load_cfg()
	var layer := CanvasLayer.new()
	layer.layer = 5
	add_child(layer)
	_overlay = Node2D.new()
	_overlay.set_script(preload("res://scripts/net/overlay.gd"))
	layer.add_child(_overlay)
	_test_setup()


func _exit_tree() -> void:
	close_session()
	upnp.close_port()

# ================================================================== configuración local

func _load_cfg() -> void:
	var c := ConfigFile.new()
	if c.load("user://net.cfg") == OK:
		my_name = str(c.get_value("net", "name", my_name))
		my_char = int(c.get_value("net", "char", my_char))
		host_port = int(c.get_value("net", "host_port", host_port))
		join_addr = str(c.get_value("net", "join_addr", join_addr))
		join_port = int(c.get_value("net", "join_port", join_port))


func save_cfg() -> void:
	if _test_mode:   # las pruebas automáticas no pisan la configuración del jugador
		return
	var c := ConfigFile.new()
	c.set_value("net", "name", my_name)
	c.set_value("net", "char", my_char)
	c.set_value("net", "host_port", host_port)
	c.set_value("net", "join_addr", join_addr)
	c.set_value("net", "join_port", join_port)
	c.save("user://net.cfg")


static func clean_name(s: String) -> String:
	var r := ""
	for ch in s.strip_edges():
		if ch.unicode_at(0) >= 32:
			r += ch
	r = r.substr(0, 16).strip_edges()
	return r if r != "" else "Player"

# ================================================================== lobby (UI)

## Abre el lobby desde el menú principal
func open_lobby() -> void:
	if lobby_open:
		return
	lobby_open = true
	if _ui == null:
		_ui = LobbyUI.new()
		add_child(_ui)
	_ui.show_ui()
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


## Cierra el lobby (vuelve al menú principal). Si hay una sesión abierta se cierra.
func close_lobby() -> void:
	close_session()
	lobby_open = false
	if _ui != null:
		_ui.hide_ui()
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN


func in_session() -> bool:
	return peer != null and not connecting


func _status(t: String, err := false) -> void:
	status_changed.emit(t, err)

# ================================================================== host / unirse

func host(port: int) -> bool:
	close_session()
	if port < 1 or port > 65535:
		_status("Invalid port (1-65535).", true)
		return false
	var p := ENetMultiplayerPeer.new()
	var err := p.create_server(port, MAX_PLAYERS - 1)
	if err != OK:
		_status("Could not open port %d (%s). Is it already in use by another program?" % [port, error_string(err)], true)
		return false
	peer = p
	multiplayer.multiplayer_peer = peer
	multiplayer.refuse_new_connections = false
	is_host = true
	host_port = port
	players = [{"id": 1, "name": my_name, "char": my_char, "ping": 0}]
	external_ip = ""
	upnp_ok = false
	upnp_text = "UPnP: looking for router..."
	upnp_changed.emit(upnp_text, false)
	upnp.open_port(port)
	save_cfg()
	lobby_changed.emit()
	return true


func join(addr: String, port: int) -> bool:
	close_session()
	addr = addr.strip_edges()
	if addr == "":
		_status("Enter the host's IP address.", true)
		return false
	if port < 1 or port > 65535:
		_status("Invalid port (1-65535).", true)
		return false
	var p := ENetMultiplayerPeer.new()
	var err := p.create_client(addr, port)
	if err != OK:
		_status("Could not connect to %s:%d (%s)." % [addr, port, error_string(err)], true)
		return false
	peer = p
	multiplayer.multiplayer_peer = peer
	is_host = false
	connecting = true
	_connect_timeout = 10.0
	join_addr = addr
	join_port = port
	players = []
	save_cfg()
	_status("Connecting to %s:%d..." % [addr, port])
	return true


## Cierra la conexión (sin avisar a la UI). El mapeo UPnP queda abierto para reutilizarlo.
func close_session() -> void:
	if in_game:
		end_game()
	if peer != null:
		peer.close()
	peer = null
	multiplayer.multiplayer_peer = null
	is_host = false
	connecting = false
	players = []


func leave(reason := "") -> void:
	close_session()
	session_closed.emit(reason)


func _on_upnp_finished(r: Dictionary) -> void:
	if not is_host:
		return
	upnp_ok = r["ok"]
	upnp_text = r["msg"]
	external_ip = r.get("external_ip", "")
	upnp_changed.emit(upnp_text, upnp_ok)
	lobby_changed.emit()


func _on_connected() -> void:
	_srv_hello.rpc_id(1, PROTOCOL, my_name, my_char)


func _on_connection_failed() -> void:
	close_session()
	_status("Could not connect to the host (no answer). Check the IP, the port and the host's router/firewall.", true)


func _on_server_disconnected() -> void:
	var was_game := in_game
	close_session()
	if was_game:
		G.room_goto("Splash")
	leave("The host closed the connection.")


func _on_peer_connected(id: int) -> void:
	# el host espera el "hello" del cliente; si no llega en 5 s, lo desconecta
	if is_host:
		get_tree().create_timer(5.0).timeout.connect(func():
			if is_host and peer != null and _slot_of(id) < 0 and id in multiplayer.get_peers():
				peer.disconnect_peer(id))


func _on_peer_disconnected(id: int) -> void:
	if not is_host:
		return
	var s := _slot_of(id)
	if s < 0:
		return
	var nm: String = players[s]["name"]
	players.remove_at(s)
	if in_game:
		var gs: int = _slot_peer.find(id)
		if gs >= 0:
			_slot_peer[gs] = 0
			dropped[gs] = true
		_client_ack.erase(id)
		_recv_last.erase(id)
		_cli_toast.rpc("%s disconnected" % nm)
		show_toast("%s disconnected" % nm)
	_broadcast_lobby()


func _slot_of(id: int) -> int:
	for i in players.size():
		if players[i]["id"] == id:
			return i
	return -1


func _process(delta: float) -> void:
	if connecting:
		_connect_timeout -= delta
		if _connect_timeout <= 0.0:
			close_session()
			_status("Connection timed out. Check the IP, the port and the host's router/firewall.", true)
	if is_host and peer != null and not in_game:
		_ping_timer -= delta
		if _ping_timer <= 0.0:
			_ping_timer = 1.0
			for p in players:
				if p["id"] != 1:
					var pp := peer.get_peer(p["id"])
					if pp != null:
						p["ping"] = int(pp.get_statistic(ENetPacketPeer.PEER_ROUND_TRIP_TIME))
			_broadcast_lobby()
	if _toast_time > 0.0:
		_toast_time -= delta

# ------------------------------------------------------------------ RPC del lobby

@rpc("any_peer", "call_remote", "reliable")
func _srv_hello(proto: String, pname: String, pchar: int) -> void:
	if not is_host:
		return
	var id := multiplayer.get_remote_sender_id()
	if _slot_of(id) >= 0:
		return
	var reason := ""
	if proto != PROTOCOL:
		reason = "Different game version (host: %s, you: %s)." % [PROTOCOL, proto]
	elif in_game:
		reason = "A game is already in progress."
	elif players.size() >= MAX_PLAYERS:
		reason = "The lobby is full (%d players)." % MAX_PLAYERS
	if reason != "":
		_cli_rejected.rpc_id(id, reason)
		get_tree().create_timer(0.5).timeout.connect(func():
			if peer != null and id in multiplayer.get_peers():
				peer.disconnect_peer(id))
		return
	players.append({"id": id, "name": clean_name(pname), "char": _valid_char(pchar), "ping": 0})
	_broadcast_lobby()


@rpc("authority", "call_remote", "reliable")
func _cli_rejected(reason: String) -> void:
	leave("The host rejected the connection: " + reason)


@rpc("any_peer", "call_remote", "reliable")
func _srv_set_char(c: int) -> void:
	if not is_host:
		return
	var s := _slot_of(multiplayer.get_remote_sender_id())
	if s >= 0 and not in_game:
		players[s]["char"] = _valid_char(c)
		_broadcast_lobby()


@rpc("authority", "call_remote", "reliable")
func _cli_lobby(lst: Array) -> void:
	players = lst
	if connecting:
		connecting = false
		connected_ok.emit()
	lobby_changed.emit()


@rpc("authority", "call_remote", "reliable")
func _cli_toast(t: String) -> void:
	show_toast(t)


func _broadcast_lobby() -> void:
	if is_host and peer != null:
		_cli_lobby.rpc(players)
		lobby_changed.emit()


func _valid_char(c: int) -> int:
	return clampi(c, CHAR_RANDOM, int(G.selectableplayers))


func set_char(c: int) -> void:
	my_char = _valid_char(c)
	save_cfg()
	if is_host:
		var s := _slot_of(1)
		if s >= 0:
			players[s]["char"] = my_char
			_broadcast_lobby()
	elif in_session():
		_srv_set_char.rpc_id(1, my_char)


func set_my_name(s: String) -> void:
	my_name = clean_name(s)
	save_cfg()

# ================================================================== personajes

## Nombre del personaje "c" (CHAR_RANDOM = al azar), con el script original characterName
func char_name(c: int) -> String:
	if c == CHAR_RANDOM:
		return "Random"
	var d := GMInst.new()
	d.set("cur", float(c))
	S.characterName(d)
	return str(d.get("v_name"))


## Sprites del personaje: [selección, juego], con el script original setPlayerSprite
func char_sprites(c: int) -> Array:
	if c == CHAR_RANDOM:
		return ["sel_random_spr", ""]
	var d := GMInst.new()
	d.set("cur", float(c))
	S.setPlayerSprite(d)
	return [str(d.sprite_index), str(d.get("real_sprite_index"))]

# ================================================================== inicio y fin de la partida

func can_start() -> bool:
	return is_host and not in_game and players.size() >= 2


func start_game() -> void:
	if not can_start():
		return
	var rng := RandomNumberGenerator.new()
	rng.randomize()
	var chars: Array = []
	var maxrtt := 0
	for p in players:
		var c: int = p["char"]
		if c == CHAR_RANDOM:
			c = rng.randi_range(0, int(G.selectableplayers))
		chars.append(c)
		if p["id"] != 1:
			var pp := peer.get_peer(p["id"])
			if pp != null:
				maxrtt = maxi(maxrtt, int(pp.get_statistic(ENetPacketPeer.PEER_ROUND_TRIP_TIME)))
	var cfg := {
		"gid": game_id + 1,
		"seed": rng.randi(),
		"ids": players.map(func(p): return p["id"]),
		"names": players.map(func(p): return p["name"]),
		"chars": chars,
		# el input de un cliente tiene que llegar al host antes de que el host lo necesite: ~1 RTT
		"delay": clampi(ceili(maxrtt / (1000.0 / 60.0)) + 2, 3, 15),
		"globals": _snapshot_globals(),
	}
	multiplayer.refuse_new_connections = true
	_cli_start.rpc(cfg)
	_begin(cfg)


@rpc("authority", "call_remote", "reliable")
func _cli_start(cfg: Dictionary) -> void:
	_begin(cfg)


func _begin(cfg: Dictionary) -> void:
	if in_game:
		end_game()
	game_id = cfg["gid"]
	var ids: Array = cfg["ids"]
	n = ids.size()
	my_slot = ids.find(multiplayer.get_unique_id())
	delay = cfg["delay"]
	names = cfg["names"]
	styles = []
	for c in cfg["chars"]:
		styles.append(char_sprites(c)[1])
	dropped = []
	dropped.resize(n)
	dropped.fill(false)
	sim_frame = 0
	sampled = delay
	confirmed = {}
	confirmed_last = 0
	_erased = 0
	_my_inputs = {}
	_host_ack = delay
	_hashes = {}
	_client_hashes = {}
	desync = false
	_stall = 0
	cur_in = PackedByteArray()
	cur_in.resize(n)
	prev_in = cur_in.duplicate()
	if is_host:
		_slot_peer = ids.duplicate()
		_slot_inputs = []
		for s in n:
			var d := {}
			for f in range(1, delay + 1):   # los primeros frames no tienen input de nadie
				d[f] = 0
			_slot_inputs.append(d)
		_recv_last = {}
		_client_ack = {}
		for id in ids:
			if id != 1:
				_recv_last[id] = delay
				_client_ack[id] = 0
	# estado inicial idéntico en todos los equipos
	_local_backup = _snapshot_globals()
	_apply_globals(cfg["globals"])
	G.rng.seed = cfg["seed"]
	G.ARGENTRON = false
	G.BOSSCHALLENGE = false
	G.players = float(n)
	G.player1RND = false
	G.player2RND = false
	G.p1realstyle = styles[0]
	G.p2realstyle = styles[1] if n > 1 else null
	G.p1style = G.p1realstyle
	G.p2style = G.p2realstyle
	G.p3style = styles[2] if n > 2 else ""
	G.p4style = styles[3] if n > 3 else ""
	G.pause = false
	G.fakepause = false
	G.sim_keys.clear()
	Snd.audio_stop_all()
	Snd.set_deterministic(true)
	G.runner._next_id = 100001
	in_game = true
	lobby_open = false
	if _ui != null:
		_ui.hide_ui()
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	# LevelSelect (como en el flujo original tras elegir personajes) fija el nivel 1 y pasa a Main
	G.runner._start_room("LevelSelect")


## Termina la partida en este equipo (se llama al volver al menú principal, o al perder la conexión)
func end_game() -> void:
	if not in_game:
		return
	in_game = false
	Snd.set_deterministic(false)
	_apply_globals(_local_backup)
	G.players = 1.0
	confirmed = {}
	_slot_inputs = []
	if is_host and peer != null:
		multiplayer.refuse_new_connections = false
	if peer != null:
		# sigue conectado: vuelve al lobby
		lobby_open = true
		if _ui == null:
			_ui = LobbyUI.new()
			add_child(_ui)
		_ui.show_ui()
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		lobby_changed.emit()
		if desync:
			_status("Last game went out of sync (different results on each computer).", true)


## Globales del juego ("globalvar" del GML, declarados en g.gd entre BOSSCHALLENGEMODE y los fondos)
func _snapshot_globals() -> Dictionary:
	var d := {}
	var on := false
	for p in G.get_property_list():
		var nm: String = p["name"]
		if nm == "BOSSCHALLENGEMODE":
			on = true
		elif nm == "bg_visible":
			break
		if not on or not (p["usage"] & PROPERTY_USAGE_SCRIPT_VARIABLE):
			continue
		if nm in ["audio_disabled", "masterGain"]:   # preferencias de audio de cada equipo
			continue
		var v = G.get(nm)
		if typeof(v) in [TYPE_NIL, TYPE_BOOL, TYPE_INT, TYPE_FLOAT, TYPE_STRING, TYPE_ARRAY, TYPE_DICTIONARY]:
			d[nm] = v.duplicate(true) if typeof(v) in [TYPE_ARRAY, TYPE_DICTIONARY] else v
	return d


func _apply_globals(d: Dictionary) -> void:
	for k in d:
		var v = d[k]
		G.set(k, v.duplicate(true) if typeof(v) in [TYPE_ARRAY, TYPE_DICTIONARY] else v)


## Ajustes al crear la room Main: el código original sólo distingue p1 y p2
func room_started(r: String) -> void:
	if not in_game or r != "Main":
		return
	var ps: Array = G.runner.insts_of("player")
	var extra_cols := [G.c_aqua, G.c_lime]
	for i in ps.size():
		var p = ps[i]
		p.playernum = float(i + 1)
		p.v_name = "p%d" % (i + 1)
		if i >= 2 and i < styles.size():
			p.sprite_index = styles[i]
			p.c_color = G.c_white
			for j in i:
				if styles[j] == styles[i]:
					p.c_color = extra_cols[i - 2]
			p.o_color = p.c_color
			# no hay carteles "P3"/"P4" en el original: se usan las etiquetas con el nombre
			for s in G.runner.insts_of("player_sign"):
				if s.parent == p:
					s.instance_destroy()

# ================================================================== input

## Input local de este equipo: teclado (flechas/WASD, Z/F, X/G, Enter/Espacio, Esc) y el primer mando
func _sample_local() -> int:
	var v := 0
	var pad := -1
	var pads := Input.get_connected_joypads()
	if not pads.is_empty():
		pad = pads[0]
	var ax := Input.get_joy_axis(pad, JOY_AXIS_LEFT_X) if pad >= 0 else 0.0
	var ay := Input.get_joy_axis(pad, JOY_AXIS_LEFT_Y) if pad >= 0 else 0.0
	if _k(KEY_UP) or _k(KEY_W) or _b(pad, JOY_BUTTON_DPAD_UP) or ay < -0.5:
		v |= B_UP
	if _k(KEY_DOWN) or _k(KEY_S) or _b(pad, JOY_BUTTON_DPAD_DOWN) or ay > 0.5:
		v |= B_DOWN
	if _k(KEY_LEFT) or _k(KEY_A) or _b(pad, JOY_BUTTON_DPAD_LEFT) or ax < -0.5:
		v |= B_LEFT
	if _k(KEY_RIGHT) or _k(KEY_D) or _b(pad, JOY_BUTTON_DPAD_RIGHT) or ax > 0.5:
		v |= B_RIGHT
	if _k(KEY_Z) or _k(KEY_F) or _b(pad, JOY_BUTTON_A):
		v |= B_FIRE
	if _k(KEY_X) or _k(KEY_G) or _b(pad, JOY_BUTTON_B):
		v |= B_TIME
	if _k(KEY_ENTER) or _k(KEY_KP_ENTER) or _k(KEY_SPACE) or _b(pad, JOY_BUTTON_A) or _b(pad, JOY_BUTTON_B):
		v |= B_ENTER
	if _k(KEY_ESCAPE) or _k(KEY_BACKSPACE) or _b(pad, JOY_BUTTON_START):
		v |= B_PAUSE
	if _bot:
		return _bot_input()
	if not get_window().has_focus():
		v = 0
	return v


func _k(k: Key) -> bool:
	return Input.is_physical_key_pressed(k)


func _b(pad: int, b: JoyButton) -> bool:
	return pad >= 0 and Input.is_joy_button_pressed(pad, b)


## getCtrl(playernum, acción) del juego en una partida online
func ctrl(playernum, action) -> bool:
	var s := int(playernum) - 1
	if s < 0 or s >= cur_in.size():
		return false
	var v: int = cur_in[s]
	match str(action):
		"up": return v & B_UP != 0
		"down": return v & B_DOWN != 0
		"left": return v & B_LEFT != 0
		"right": return v & B_RIGHT != 0
		"fire": return v & B_FIRE != 0
		"time": return v & B_TIME != 0
		"enter": return v & (B_ENTER | B_FIRE | B_TIME) != 0
	return false


func _key_bits(k: int) -> int:
	match k:
		KEY_UP: return B_UP
		KEY_DOWN: return B_DOWN
		KEY_LEFT: return B_LEFT
		KEY_RIGHT: return B_RIGHT
		KEY_ENTER, KEY_SPACE: return B_ENTER
		KEY_ESCAPE, KEY_BACKSPACE: return B_PAUSE
	return 0


func _any(arr: PackedByteArray, bits: int) -> bool:
	for v in arr:
		if v & bits:
			return true
	return false


## keyboard_check del juego (menús de pausa, game over, etc.): cualquier jugador
func key_down(k: int) -> bool:
	var b := _key_bits(k)
	return b != 0 and _any(cur_in, b)


func key_pressed(k: int) -> bool:
	var b := _key_bits(k)
	return b != 0 and _any(cur_in, b) and not _any(prev_in, b)

# ================================================================== lockstep

func net_tick() -> void:
	if peer == null:
		return
	# 1) input local para "delay" frames más adelante
	while sampled < sim_frame + delay:
		sampled += 1
		var v := _sample_local()
		if is_host:
			_slot_inputs[my_slot][sampled] = v
		else:
			_my_inputs[sampled] = v
	# 2) intercambio
	if is_host:
		_confirm()
		_send_frames()
	else:
		_send_inputs()
	# 3) simular los frames confirmados (con recuperación si quedamos atrás)
	var behind := confirmed_last - sim_frame
	var max_steps := 1 if behind <= 2 else (2 if behind < 10 else 4)
	var steps := 0
	while in_game and sim_frame < confirmed_last and steps < max_steps:
		_step()
		steps += 1
	_stall = 0 if steps > 0 else _stall + 1


func _step() -> void:
	sim_frame += 1
	prev_in = cur_in
	cur_in = confirmed[sim_frame]
	G.runner.game_step()
	Snd.det_tick()
	if _exit_at > 0 and sim_frame == _exit_at:
		G.room_goto("Splash")   # prueba: todos salen al menú en el mismo frame
	if _desync_test and my_slot == 1 and sim_frame == 600:
		G.rng.randi()   # prueba: fuerza una diferencia para verificar la detección
	if not in_game:
		return
	if not is_host:
		confirmed.erase(sim_frame)
	if sim_frame % CHECK_EVERY == 0:
		var h := _checksum()
		if is_host:
			_hashes[sim_frame] = h
			_compare_hashes()
		else:
			_srv_hash.rpc_id(1, game_id, sim_frame, h)


func _confirm() -> void:
	while _confirm_one():
		pass
	# lo que ya simulamos y todos los clientes recibieron no se necesita más
	var keep := sim_frame
	for id in _client_ack:
		keep = mini(keep, _client_ack[id])
	while _erased < keep - 1:
		_erased += 1
		confirmed.erase(_erased)


func _confirm_one() -> bool:
	var f := confirmed_last + 1
	var row := PackedByteArray()
	row.resize(n)
	for s in n:
		if _slot_peer[s] == 0:
			continue
		var d: Dictionary = _slot_inputs[s]
		if not d.has(f):
			return false
		row[s] = d[f]
	for s in n:
		_slot_inputs[s].erase(f)
	confirmed[f] = row
	confirmed_last = f
	return true


func _send_frames() -> void:
	for id in _client_ack:
		var first: int = _client_ack[id] + 1
		var last := mini(confirmed_last, first + MAX_SEND - 1)
		var flat := PackedByteArray()
		for f in range(first, last + 1):
			if not confirmed.has(f):
				break
			flat.append_array(confirmed[f])
		_cli_frames.rpc_id(id, game_id, first, flat, _recv_last.get(id, 0))


func _send_inputs() -> void:
	var first := _host_ack + 1
	var last := mini(sampled, first + MAX_SEND - 1)
	var data := PackedByteArray()
	for f in range(first, last + 1):
		data.append(_my_inputs.get(f, 0))
	_srv_inputs.rpc_id(1, game_id, first, data, confirmed_last)


@rpc("any_peer", "call_remote", "unreliable_ordered", 1)
func _srv_inputs(gid: int, first: int, data: PackedByteArray, ack: int) -> void:
	if not is_host or not in_game or gid != game_id:
		return
	var id := multiplayer.get_remote_sender_id()
	var s := _slot_peer.find(id)
	if s < 0:
		return
	var d: Dictionary = _slot_inputs[s]
	for i in data.size():
		var f := first + i
		if f > confirmed_last and not d.has(f):
			d[f] = data[i]
	# todo frame confirmado ya incluye el input de este cliente
	var r: int = maxi(_recv_last.get(id, 0), confirmed_last)
	while d.has(r + 1):
		r += 1
	_recv_last[id] = r
	if ack > _client_ack.get(id, 0):
		_client_ack[id] = mini(ack, confirmed_last)


@rpc("authority", "call_remote", "unreliable_ordered", 1)
func _cli_frames(gid: int, first: int, flat: PackedByteArray, ack: int) -> void:
	if is_host or not in_game or gid != game_id or n == 0:
		return
	var cnt := flat.size() / n
	for i in cnt:
		var f := first + i
		if f == confirmed_last + 1:
			confirmed[f] = flat.slice(i * n, (i + 1) * n)
			confirmed_last = f
	if ack > _host_ack:
		for f in range(_host_ack + 1, ack + 1):
			_my_inputs.erase(f)
		_host_ack = ack

# ------------------------------------------------------------------ desincronización

func _checksum() -> int:
	var a := PackedFloat64Array()
	for i in G.runner.instances:
		if not i.destroyed:
			a.append(i.id)
			a.append(i.x)
			a.append(i.y)
	a.append(G.SCORE)
	a.append(G.life)
	a.append(G.time)
	return hash(a) ^ hash(G.rng.state)


@rpc("any_peer", "call_remote", "reliable")
func _srv_hash(gid: int, frame: int, h: int) -> void:
	if not is_host or not in_game or gid != game_id:
		return
	_client_hashes[[multiplayer.get_remote_sender_id(), frame]] = h
	_compare_hashes()


func _compare_hashes() -> void:
	for k in _client_hashes.keys():
		var f: int = k[1]
		if _hashes.has(f):
			if _hashes[f] != _client_hashes[k] and not desync:
				_cli_desync.rpc(f)
			_client_hashes.erase(k)
	for f in _hashes.keys():
		if f < sim_frame - CHECK_EVERY * 20:
			_hashes.erase(f)


@rpc("authority", "call_local", "reliable")
func _cli_desync(frame: int) -> void:
	if not desync:
		desync = true
		push_warning("Net: desync en el frame %d" % frame)
		show_toast("Out of sync! (frame %d)" % frame, 6.0)

# ------------------------------------------------------------------ avisos en pantalla

func show_toast(t: String, secs := 3.0) -> void:
	_toast = t
	_toast_time = secs


func stalled() -> bool:
	return in_game and _stall > 20


## Quién falta (para el aviso "Waiting for ...")
func waiting_for() -> String:
	if not in_game:
		return ""
	if not is_host:
		return names[0] if names.size() > 0 else "host"
	var f := confirmed_last + 1
	var r: Array = []
	for s in n:
		if _slot_peer[s] != 0 and not _slot_inputs[s].has(f):
			r.append(names[s])
	return ", ".join(r)

# ================================================================== prueba automática
## godot --headless --path . -- --net-host=7777 --net-start=2 --net-bot
## godot --headless --path . -- --net-join=127.0.0.1:7777 --net-bot
## El bot juega con input aleatorio (sin pausa); el host compara checksums e imprime "[net]".

var _bot := false
var _test_mode := Array(OS.get_cmdline_user_args()).any(func(a): return a.begins_with("--net-host=") or a.begins_with("--net-join="))
var _desync_test := OS.get_cmdline_user_args().has("--net-desync-test")
var _bot_rng := RandomNumberGenerator.new()
var _bot_v := 0
var _start_at := 0
var _exit_at := 0
var _shots := ""
var _shot_n := 0


func _test_setup() -> void:
	var host_port_arg := -1
	var join_arg := ""
	for a in OS.get_cmdline_user_args():
		if a == "--net-bot":
			_bot = true
		elif a.begins_with("--net-host="):
			host_port_arg = int(a.get_slice("=", 1))
		elif a.begins_with("--net-join="):
			join_arg = a.get_slice("=", 1)
		elif a.begins_with("--net-start="):
			_start_at = int(a.get_slice("=", 1))
		elif a.begins_with("--net-exit-at="):
			_exit_at = int(a.get_slice("=", 1))
		elif a.begins_with("--net-shots="):
			_shots = a.get_slice("=", 1)
	if host_port_arg < 0 and join_arg == "":
		return
	_bot_rng.randomize()
	my_name = "Bot%d" % (_bot_rng.randi() % 1000)
	my_char = CHAR_RANDOM
	await get_tree().create_timer(1.0).timeout
	open_lobby()
	if host_port_arg > 0:
		host(host_port_arg)
		status_changed.connect(func(t, _e): print("[net] ", t))
		upnp_changed.connect(func(t, _ok): print("[net] ", t))
	else:
		status_changed.connect(func(t, _e): print("[net] ", t))
		session_closed.connect(func(r): print("[net] closed: ", r))
		join(join_arg.get_slice(":", 0), int(join_arg.get_slice(":", 1)))
	var t := Timer.new()
	t.wait_time = 1.0
	t.autostart = true
	add_child(t)
	t.timeout.connect(_test_tick)


func _test_tick() -> void:
	if _shots != "":
		_shot_n += 1
		var img := get_viewport().get_texture().get_image()
		if img != null:
			img.save_png("%s/net_%03d_%s.png" % [_shots, _shot_n, "game" if in_game else "lobby"])
	if in_game:
		print("[net] slot %d frame %d confirmed %d delay %d room %s inst %d desync %s" % [my_slot, sim_frame,
			confirmed_last, delay, G.runner.room_name, G.runner.instances.size(), str(desync)])
	elif is_host and _start_at > 0 and players.size() >= _start_at and not upnp.busy() and game_id < 2:
		print("[net] starting with %d players" % players.size())
		start_game()


func _bot_input() -> int:
	if _bot_rng.randf() < 0.1:
		_bot_v = _bot_rng.randi() & (B_UP | B_DOWN | B_LEFT | B_RIGHT | B_TIME | B_ENTER)
		if _bot_rng.randf() < 0.8:
			_bot_v |= B_FIRE
	return _bot_v
