extends CanvasLayer
## Pantalla "Multiplayer": elegir nombre y personaje, hostear o unirse, y el lobby con la lista de jugadores.
## Se dibuja encima del menú principal (la room Splash sigue corriendo de fondo).

const YELLOW := Color(1, 1, 0)
const FUCHSIA := Color(1, 0, 1)

var _root: Control
var _setup: VBoxContainer
var _lobby: VBoxContainer
var _name: LineEdit
var _char_setup: OptionButton
var _char_lobby: OptionButton
var _preview_setup: TextureRect
var _preview_lobby: TextureRect
var _host_port: LineEdit
var _join_ip: LineEdit
var _join_port: LineEdit
var _host_btn: Button
var _join_btn: Button
var _back_btn: Button
var _status: Label
var _lobby_title: Label
var _addr: Label
var _upnp: Label
var _rows: Array = []      # [{panel, slot, tex, name, char, ping}]
var _lobby_status: Label
var _start_btn: Button
var _leave_btn: Button


func _ready() -> void:
	layer = 20
	_build()
	Net.lobby_changed.connect(_refresh)
	Net.status_changed.connect(_on_status)
	Net.upnp_changed.connect(_on_upnp)
	Net.connected_ok.connect(_on_connected_ok)
	Net.session_closed.connect(_on_session_closed)


func show_ui() -> void:
	visible = true
	if Net.in_session():
		_show_page(true)
	else:
		_show_page(false)
	_refresh()


func hide_ui() -> void:
	visible = false


func _show_page(lobby: bool) -> void:
	_setup.visible = not lobby
	_lobby.visible = lobby
	await get_tree().process_frame
	if lobby:
		(_start_btn if Net.is_host else _leave_btn).grab_focus()
	else:
		_host_btn.grab_focus()

# ================================================================== construcción

func _build() -> void:
	# misma fuente que el menú principal (time_timer) y que el título del juego (title_font)
	var theme := Theme.new()
	theme.default_font = G.gui_font("time_timer")
	theme.default_font_size = 26
	var panel_sb := StyleBoxFlat.new()
	panel_sb.bg_color = Color(0.04, 0.02, 0.1, 0.92)
	panel_sb.border_color = FUCHSIA
	panel_sb.set_border_width_all(3)
	panel_sb.set_corner_radius_all(6)
	panel_sb.set_content_margin_all(24)
	theme.set_stylebox("panel", "PanelContainer", panel_sb)
	var btn := StyleBoxFlat.new()
	btn.bg_color = Color(0.15, 0.1, 0.3)
	btn.set_corner_radius_all(4)
	btn.set_content_margin_all(8)
	var btn_h := btn.duplicate()
	btn_h.bg_color = Color(0.3, 0.2, 0.55)
	var btn_f := btn.duplicate()
	btn_f.bg_color = Color(0.3, 0.2, 0.55)
	btn_f.border_color = YELLOW
	btn_f.set_border_width_all(2)
	var btn_d := btn.duplicate()
	btn_d.bg_color = Color(0.1, 0.1, 0.12)
	for t in ["Button", "OptionButton"]:
		theme.set_stylebox("normal", t, btn)
		theme.set_stylebox("hover", t, btn_h)
		theme.set_stylebox("pressed", t, btn_f)
		theme.set_stylebox("focus", t, btn_f)
		theme.set_stylebox("disabled", t, btn_d)
		theme.set_color("font_focus_color", t, YELLOW)
		theme.set_color("font_hover_color", t, YELLOW)
	var le := StyleBoxFlat.new()
	le.bg_color = Color(0, 0, 0, 0.6)
	le.border_color = Color(0.5, 0.4, 0.8)
	le.set_border_width_all(1)
	le.set_content_margin_all(6)
	var le_f := le.duplicate()
	le_f.border_color = YELLOW
	theme.set_stylebox("normal", "LineEdit", le)
	theme.set_stylebox("focus", "LineEdit", le_f)

	_root = Control.new()
	_root.theme = theme
	_root.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(_root)
	var dim := ColorRect.new()
	dim.color = Color(0, 0, 0, 0.5)
	dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	_root.add_child(dim)
	var center := CenterContainer.new()
	center.set_anchors_preset(Control.PRESET_FULL_RECT)
	_root.add_child(center)
	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(820, 0)
	center.add_child(panel)
	var pages := VBoxContainer.new()
	panel.add_child(pages)
	_setup = _build_setup()
	pages.add_child(_setup)
	_lobby = _build_lobby()
	pages.add_child(_lobby)


func _title(t: String) -> Label:
	var l := Label.new()
	l.text = t
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.add_theme_font_override("font", G.gui_font("title_font"))
	l.add_theme_font_size_override("font_size", 56)
	l.add_theme_color_override("font_color", YELLOW)
	return l


func _label(t: String, w := 0.0) -> Label:
	var l := Label.new()
	l.text = t
	if w > 0.0:
		l.custom_minimum_size.x = w
	return l


func _section(t: String) -> Label:
	var l := _label(t)
	l.add_theme_color_override("font_color", FUCHSIA)
	return l


func _char_option() -> OptionButton:
	var o := OptionButton.new()
	o.add_item("Random", 0)
	for c in range(0, int(G.selectableplayers) + 1):
		o.add_item(Net.char_name(c), c + 1)
	o.custom_minimum_size.x = 300
	o.item_selected.connect(func(idx):
		Net.set_char(o.get_item_id(idx) - 1)
		_sync_char())
	return o


func _preview() -> TextureRect:
	var t := TextureRect.new()
	t.custom_minimum_size = Vector2(72, 72)
	t.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	t.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	return t


func _port_edit(v: int) -> LineEdit:
	var e := LineEdit.new()
	e.text = str(v)
	e.max_length = 5
	e.custom_minimum_size.x = 90
	e.placeholder_text = str(Net.DEFAULT_PORT)
	return e


func _build_setup() -> VBoxContainer:
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 12)
	v.add_child(_title("MULTIPLAYER"))
	var sub := _label("Online co-op for up to %d players" % Net.MAX_PLAYERS)
	sub.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	v.add_child(sub)

	var h := HBoxContainer.new()
	h.add_child(_label("Name", 120))
	_name = LineEdit.new()
	_name.text = Net.my_name
	_name.max_length = 16
	_name.placeholder_text = "Your name"
	_name.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_name.text_changed.connect(func(t): Net.set_my_name(t))
	h.add_child(_name)
	v.add_child(h)

	h = HBoxContainer.new()
	h.add_child(_label("Character", 120))
	_char_setup = _char_option()
	h.add_child(_char_setup)
	_preview_setup = _preview()
	h.add_child(_preview_setup)
	v.add_child(h)
	v.add_child(HSeparator.new())

	var cols := HBoxContainer.new()
	cols.add_theme_constant_override("separation", 30)
	var hc := VBoxContainer.new()
	hc.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	hc.add_child(_section("HOST A GAME"))
	h = HBoxContainer.new()
	h.add_child(_label("Port", 60))
	_host_port = _port_edit(Net.host_port)
	h.add_child(_host_port)
	hc.add_child(h)
	_host_btn = Button.new()
	_host_btn.text = "Host"
	_host_btn.pressed.connect(_on_host)
	hc.add_child(_host_btn)
	cols.add_child(hc)

	var jc := VBoxContainer.new()
	jc.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	jc.add_child(_section("JOIN A GAME"))
	h = HBoxContainer.new()
	h.add_child(_label("IP", 60))
	_join_ip = LineEdit.new()
	_join_ip.text = Net.join_addr
	_join_ip.placeholder_text = "IP or host name"
	_join_ip.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_join_ip.text_submitted.connect(func(_t): _on_join())
	h.add_child(_join_ip)
	jc.add_child(h)
	h = HBoxContainer.new()
	h.add_child(_label("Port", 60))
	_join_port = _port_edit(Net.join_port)
	_join_port.text_submitted.connect(func(_t): _on_join())
	h.add_child(_join_port)
	jc.add_child(h)
	_join_btn = Button.new()
	_join_btn.text = "Join"
	_join_btn.pressed.connect(_on_join)
	jc.add_child(_join_btn)
	cols.add_child(jc)
	v.add_child(cols)

	_status = _label("")
	_status.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_status.custom_minimum_size.y = 52
	v.add_child(_status)
	_back_btn = Button.new()
	_back_btn.text = "Back"
	_back_btn.pressed.connect(_on_back)
	v.add_child(_back_btn)
	return v


func _build_lobby() -> VBoxContainer:
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 10)
	_lobby_title = _title("LOBBY")
	v.add_child(_lobby_title)
	_addr = _label("")
	_addr.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_addr.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	v.add_child(_addr)
	_upnp = _label("")
	_upnp.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_upnp.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_upnp.add_theme_font_size_override("font_size", 21)
	v.add_child(_upnp)
	v.add_child(HSeparator.new())
	v.add_child(_section("PLAYERS"))
	for i in Net.MAX_PLAYERS:
		var sb := StyleBoxFlat.new()
		sb.bg_color = Color(1, 1, 1, 0.05)
		sb.set_content_margin_all(4)
		var row := PanelContainer.new()
		row.add_theme_stylebox_override("panel", sb)
		var h := HBoxContainer.new()
		h.add_theme_constant_override("separation", 14)
		row.add_child(h)
		var slot := _label("P%d" % (i + 1), 40)
		slot.add_theme_color_override("font_color", YELLOW)
		h.add_child(slot)
		var tex := _preview()
		tex.custom_minimum_size = Vector2(48, 48)
		h.add_child(tex)
		var nm := _label("", 240)
		h.add_child(nm)
		var ch := _label("", 230)
		ch.add_theme_color_override("font_color", Color(0.75, 0.75, 0.9))
		h.add_child(ch)
		var ping := _label("", 110)
		ping.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		h.add_child(ping)
		v.add_child(row)
		_rows.append({"slot": slot, "tex": tex, "name": nm, "char": ch, "ping": ping})
	v.add_child(HSeparator.new())
	var h2 := HBoxContainer.new()
	h2.add_child(_label("Your character", 170))
	_char_lobby = _char_option()
	h2.add_child(_char_lobby)
	_preview_lobby = _preview()
	h2.add_child(_preview_lobby)
	v.add_child(h2)
	_lobby_status = _label("")
	_lobby_status.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_lobby_status.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	v.add_child(_lobby_status)
	var hb := HBoxContainer.new()
	hb.add_theme_constant_override("separation", 20)
	hb.alignment = BoxContainer.ALIGNMENT_CENTER
	_start_btn = Button.new()
	_start_btn.text = "Start game"
	_start_btn.custom_minimum_size.x = 220
	_start_btn.pressed.connect(func(): Net.start_game())
	hb.add_child(_start_btn)
	_leave_btn = Button.new()
	_leave_btn.text = "Leave"
	_leave_btn.custom_minimum_size.x = 220
	_leave_btn.pressed.connect(func(): Net.leave(""))
	hb.add_child(_leave_btn)
	v.add_child(hb)
	return v

# ================================================================== acciones

func _port_of(e: LineEdit) -> int:
	var t := e.text.strip_edges()
	if t == "":
		return Net.DEFAULT_PORT
	return int(t) if t.is_valid_int() else -1


func _on_host() -> void:
	Net.set_my_name(_name.text)
	if Net.host(_port_of(_host_port)):
		_status.text = ""
		_show_page(true)


func _on_join() -> void:
	if Net.connecting:
		return
	Net.set_my_name(_name.text)
	if Net.join(_join_ip.text, _port_of(_join_port)):
		_set_connecting(true)


func _on_back() -> void:
	if Net.connecting:
		Net.close_session()
		_set_connecting(false)
		_on_status("Connection cancelled.", false)
		return
	Net.close_lobby()


func _set_connecting(on: bool) -> void:
	_host_btn.disabled = on
	_join_btn.disabled = on
	_back_btn.text = "Cancel" if on else "Back"


func _on_status(t: String, err: bool) -> void:
	if not Net.connecting:
		_set_connecting(false)
	_status.text = t
	_status.add_theme_color_override("font_color", Color(1, 0.4, 0.4) if err else Color(0.8, 0.8, 1))
	_lobby_status.text = t if _lobby.visible else _lobby_status.text


func _on_upnp(t: String, ok: bool) -> void:
	_upnp.text = t
	_upnp.add_theme_color_override("font_color", Color(0.5, 1, 0.5) if ok else Color(1, 0.75, 0.4))
	_refresh()


func _on_connected_ok() -> void:
	_set_connecting(false)
	_status.text = ""
	_show_page(true)


func _on_session_closed(reason: String) -> void:
	_set_connecting(false)
	if Net.lobby_open:
		_show_page(false)
		_on_status(reason, reason != "")


func _unhandled_input(ev: InputEvent) -> void:
	if not visible or not ev.is_action_pressed("ui_cancel"):
		return
	get_viewport().set_input_as_handled()
	if _lobby.visible:
		Net.leave("")
	else:
		_on_back()

# ================================================================== refresco

func _sync_char() -> void:
	for o in [_char_setup, _char_lobby]:
		var idx: int = o.get_item_index(Net.my_char + 1)
		if o.selected != idx:
			o.select(idx)
	var tex := _char_tex(Net.my_char)
	_preview_setup.texture = tex
	_preview_lobby.texture = tex


func _char_tex(c: int) -> Texture2D:
	var spr: String = Net.char_sprites(c)[0]
	return G.get_tex(spr, 0) if G.sprites.has(spr) else null


func _refresh() -> void:
	if not is_node_ready():
		return
	_sync_char()
	if Net.in_session() and not _lobby.visible:
		_show_page(true)   # cambia de página antes del await, así que se completa abajo
	if not _lobby.visible:
		return
	if Net.is_host:
		_lobby_title.text = "LOBBY (HOST)"
		var lines: Array = []
		if Net.external_ip != "":
			lines.append("Internet: %s : %d" % [Net.external_ip, Net.host_port])
		var lan: String = Net.upnp.local_ip
		if lan == "":
			for a in IP.get_local_addresses():
				if a.begins_with("192.168.") or a.begins_with("10.") or a.begins_with("172."):
					lan = a
					break
		if lan != "":
			lines.append("LAN: %s : %d" % [lan, Net.host_port])
		_addr.text = "Share with your friends:  " + "   |   ".join(lines) if not lines.is_empty() \
			else "Listening on port %d" % Net.host_port
		_upnp.text = Net.upnp_text
		_upnp.visible = true
	else:
		_lobby_title.text = "LOBBY"
		_addr.text = "Connected to %s : %d" % [Net.join_addr, Net.join_port]
		_upnp.visible = false
	for i in _rows.size():
		var r: Dictionary = _rows[i]
		if i < Net.players.size():
			var p: Dictionary = Net.players[i]
			var me: bool = p["id"] == multiplayer.get_unique_id()
			r["name"].text = str(p["name"]) + (" (host)" if p["id"] == 1 else "") + (" - you" if me else "")
			r["name"].add_theme_color_override("font_color", YELLOW if me else Color.WHITE)
			r["char"].text = Net.char_name(int(p["char"]))
			r["tex"].texture = _char_tex(int(p["char"]))
			r["ping"].text = "" if p["id"] == 1 else "%d ms" % int(p.get("ping", 0))
		else:
			r["name"].text = "- free -"
			r["name"].add_theme_color_override("font_color", Color(0.5, 0.5, 0.5))
			r["char"].text = ""
			r["tex"].texture = null
			r["ping"].text = ""
	var cnt := Net.players.size()
	_start_btn.visible = Net.is_host
	_start_btn.disabled = not Net.can_start()
	if Net.is_host:
		_lobby_status.text = "Waiting for players (%d/%d). At least 2 are needed to start." % [cnt, Net.MAX_PLAYERS] \
			if cnt < 2 else "%d/%d players. Ready to start!" % [cnt, Net.MAX_PLAYERS]
	else:
		_lobby_status.text = "%d/%d players. Waiting for the host to start the game..." % [cnt, Net.MAX_PLAYERS]
	_lobby_status.add_theme_color_override("font_color", Color(0.8, 0.8, 1))
