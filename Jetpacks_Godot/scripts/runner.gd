extends Node2D
## Motor mínimo que reproduce el ciclo de GameMaker:Studio 1.4:
## rooms, instancias, orden de eventos, fondos, vista (con temblor) y dibujo ordenado por depth.


var room_order: Array = []
var rooms: Dictionary = {}
var room_name := ""
var _pending_room := ""

var instances: Array = []          # en orden de creación
var by_obj: Dictionary = {}        # nombre -> Array de instancias activas y vivas
var _inactive_count := 0
var _next_id := 100001
var _scripts: Dictionary = {}

var world: Node2D                  # se desplaza con view_xview / view_yview
var gui_layer: CanvasLayer
var gui_root: Node2D
var _bg_back := RID()
var _bg_front := RID()
var _inst_root := RID()
var _gui_inst_root := RID()


func _ready() -> void:
	G.runner = self
	# Global Game Settings del original: option_showcursor = False
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	autotest = OS.get_cmdline_user_args().has("--autotest")
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--shots="):
			shots_dir = a.substr(8)
		if a.begins_with("--goto="):
			goto_room = a.substr(7)
	if autotest:
		for f in DirAccess.get_files_at("res://scripts/objects"):
			if f.ends_with(".gd"):
				var sc = load("res://scripts/objects/" + f)
				if sc == null or not sc.can_instantiate():
					print("[autotest] SCRIPT CON ERRORES: " + f)
	var d = JSON.parse_string(FileAccess.get_file_as_string("res://data/rooms.json"))
	room_order = d["order"]
	rooms = d["rooms"]
	world = Node2D.new()
	add_child(world)
	gui_layer = CanvasLayer.new()
	gui_layer.layer = 1
	add_child(gui_layer)
	gui_root = Node2D.new()
	gui_layer.add_child(gui_root)
	var wc := world.get_canvas_item()
	_bg_back = RenderingServer.canvas_item_create()
	RenderingServer.canvas_item_set_parent(_bg_back, wc)
	RenderingServer.canvas_item_set_draw_index(_bg_back, 0)
	RenderingServer.canvas_item_set_default_texture_repeat(_bg_back, RenderingServer.CANVAS_ITEM_TEXTURE_REPEAT_ENABLED)
	RenderingServer.canvas_item_set_default_texture_filter(_bg_back, RenderingServer.CANVAS_ITEM_TEXTURE_FILTER_LINEAR)
	_inst_root = RenderingServer.canvas_item_create()
	RenderingServer.canvas_item_set_parent(_inst_root, wc)
	RenderingServer.canvas_item_set_draw_index(_inst_root, 1)
	_bg_front = RenderingServer.canvas_item_create()
	RenderingServer.canvas_item_set_parent(_bg_front, wc)
	RenderingServer.canvas_item_set_draw_index(_bg_front, 2)
	RenderingServer.canvas_item_set_default_texture_repeat(_bg_front, RenderingServer.CANVAS_ITEM_TEXTURE_REPEAT_ENABLED)
	RenderingServer.canvas_item_set_default_texture_filter(_bg_front, RenderingServer.CANVAS_ITEM_TEXTURE_FILTER_LINEAR)
	_gui_inst_root = RenderingServer.canvas_item_create()
	RenderingServer.canvas_item_set_parent(_gui_inst_root, gui_root.get_canvas_item())
	_start_room(room_order[0])


# ================================================================ instancias

func _script_for(obj: String) -> GDScript:
	if not _scripts.has(obj):
		# scripts/ext/<obj>.gd: extensiones del port escritas a mano (heredan del objeto generado)
		var ext := "res://scripts/ext/%s.gd" % obj
		_scripts[obj] = load(ext if ResourceLoader.exists(ext) else "res://scripts/objects/%s.gd" % obj)
	return _scripts[obj]


func instance_create(x: float, y: float, obj: String, setup := {}) -> GMInst:
	var sc := _script_for(obj)
	if sc == null:
		push_error("Objeto no portado: " + obj)
		return null
	var inst: GMInst = sc.new()
	inst.id = _next_id
	_next_id += 1
	inst.x = x
	inst.y = y
	inst.xstart = x
	inst.ystart = y
	inst.xprevious = x
	inst.yprevious = y
	for k in setup:
		inst.set(k, setup[k])
	instances.append(inst)
	if not by_obj.has(obj):
		by_obj[obj] = []
	by_obj[obj].append(inst)
	inst.create()
	return inst


func on_destroyed(inst: GMInst) -> void:
	_any_destroyed = true
	var a: Array = by_obj.get(inst.obj, [])
	a.erase(inst)
	if not inst.gm_active:
		_inactive_count -= 1
	_free_draw(inst)


func _free_draw(inst: GMInst) -> void:
	for r in inst.slots:
		G._slot_mat.erase(r)
		RenderingServer.free_rid(r)
	for r in inst.gui_slots:
		G._slot_mat.erase(r)
		RenderingServer.free_rid(r)
	inst.slots.clear()
	inst.gui_slots.clear()
	if inst.rid.is_valid():
		RenderingServer.free_rid(inst.rid)
		inst.rid = RID()
	if inst.gui_rid.is_valid():
		RenderingServer.free_rid(inst.gui_rid)
		inst.gui_rid = RID()


const _EMPTY: Array = []   # sólo lectura: lo que devuelve insts_of no se modifica (with_iter lo copia)


func insts_of(obj: String) -> Array:
	var a: Array
	if obj == "all":
		a = []
		for i in instances:
			if not i.destroyed:
				a.append(i)
	else:
		a = by_obj.get(obj, _EMPTY)
	if _inactive_count == 0:
		return a
	var r: Array = []
	for i in a:
		if i.gm_active:
			r.append(i)
	return r


func set_active(obj, on: bool) -> void:
	var lst: Array
	if obj is GMInst:
		lst = [obj]
	elif str(obj) == "all":
		lst = instances
	else:
		lst = by_obj.get(str(obj), [])
	for i in lst:
		if i.destroyed or i.gm_active == on:
			continue
		i.gm_active = on
		_inactive_count += -1 if on else 1


var _any_destroyed := false

func _alive(i: GMInst) -> bool:
	return not i.destroyed and i.gm_active

# ================================================================ rooms

func room_goto(r: String) -> void:
	_pending_room = r


func room_goto_next() -> void:
	var i := room_order.find(room_name)
	if i >= 0 and i + 1 < room_order.size():
		_pending_room = room_order[i + 1]


func _start_room(r: String) -> void:
	# Partida online: volver al menú principal termina la partida y reabre el lobby
	if Net.in_game and r == "Splash":
		Net.end_game()
	# fin de la room anterior: las instancias desaparecen sin evento Destroy
	for i in instances:
		_free_draw(i)
		i.destroyed = true
	instances.clear()
	by_obj.clear()
	_inactive_count = 0
	room_name = r
	var rd: Dictionary = rooms[r]
	var c := int(rd["colour"])
	G.background_color = Color8(c & 255, (c >> 8) & 255, (c >> 16) & 255)
	G.background_showcolor = rd["showcolour"]
	G.reset_backgrounds()
	var bgs: Array = rd["bgs"]
	for k in bgs.size():
		var b: Dictionary = bgs[k]
		G.bg_visible[k] = b["visible"]
		G.bg_index[k] = b["name"]
		G.bg_x[k] = b["x"]
		G.bg_y[k] = b["y"]
		G.bg_htiled[k] = b["htiled"]
		G.bg_vtiled[k] = b["vtiled"]
		G.bg_hspeed[k] = b["hspeed"]
		G.bg_vspeed[k] = b["vspeed"]
		G.bg_foreground[k] = b["foreground"]
	G.view_xview = 0.0
	G.view_yview = 0.0
	# instancias de la room: Create, luego código de creación de la room
	for it in rd["inst"]:
		var col := int(it["colour"])
		var setup := {"image_xscale": it["sx"], "image_yscale": it["sy"], "image_angle": it["rot"],
			"image_blend": Color8(col & 255, (col >> 8) & 255, (col >> 16) & 255),
			"image_alpha": float((col >> 24) & 255) / 255.0}
		instance_create(it["x"], it["y"], it["obj"], setup)
	# el código de creación de la room se ejecuta sobre una instancia "dummy" (como en GM)
	S.call("room_code_" + r, GMInst.new())
	Net.room_started(r)

# ================================================================ ciclo principal

var autotest := false
var _frame := 0
var _last_room := ""
var _last_level = -1
var _room_frame := 0


var shots_dir := ""
var goto_room := ""   # sólo pruebas: ir directo a una room tras Init


func _physics_process(_delta: float) -> void:
	# Partida online: Net decide cuántos steps correr según los inputs confirmados (lockstep)
	if Net.in_game:
		Net.net_tick()
		return
	if autotest:
		_autotest_input()
	game_step()
	if autotest and _frame % 120 == 0:
		print("[t] frame %d ms %d inst %d" % [_frame, Time.get_ticks_msec(), instances.size()])
		if _frame % 1800 == 0:
			var cnt := {}
			for i in instances:
				cnt[i.obj] = cnt.get(i.obj, 0) + 1
			var ks := cnt.keys()
			ks.sort_custom(func(a, b): return cnt[a] > cnt[b])
			print("[cnt] ", ks.slice(0, 8).map(func(k): return "%s=%d" % [k, cnt[k]]))
	if shots_dir != "" and _frame % 240 == 120:
		var img := get_viewport().get_texture().get_image()
		if img != null:
			img.save_png(shots_dir + "/f%06d_%s.png" % [_frame, room_name])


## Modo de prueba: simula entradas para recorrer menús y jugar (godot --headless -- --autotest)
func _autotest_input() -> void:
	_frame += 1
	if goto_room != "":
		if room_name == "Splash":
			_pending_room = goto_room
			goto_room = ""
		return
	if OS.get_cmdline_user_args().has("--idle"):
		return
	var sk: Dictionary = G.sim_keys
	sk.clear()
	if room_name != _last_room or G.level != _last_level:
		print("[autotest] frame %d room %s level %s" % [_frame, room_name, str(G.level)])
		_last_room = room_name
		_last_level = G.level
		_room_frame = 0
	_room_frame += 1
	if room_name == "PlayerSelect":
		if _room_frame > 30 and _room_frame < 40:
			sk[KEY_ENTER] = true
	elif (_frame / 10) % 2 == 0 and (room_name != "Main" or (_frame / 300) % 3 == 0):
		sk[KEY_ENTER] = true
	if room_name == "Main":
		sk[KEY_Z] = (_frame / 50) % 4 != 3
		if (_frame / 400) % 5 == 0:
			sk[KEY_X] = true
		var phase := (_frame / 37) % 8
		match phase:
			0: sk[KEY_UP] = true
			1: sk[KEY_RIGHT] = true
			2: sk[KEY_DOWN] = true
			3: sk[KEY_LEFT] = true
			4:
				sk[KEY_UP] = true
				sk[KEY_LEFT] = true
			6:
				sk[KEY_DOWN] = true
				sk[KEY_RIGHT] = true
	# Con ARGENTRON (build de arcade) el jugador 1 usa WASD, F (disparo/confirmar) y G (time distort)
	if G.ARGENTRON:
		var remap := {KEY_ENTER: KEY_1, KEY_Z: KEY_F, KEY_X: KEY_G, KEY_LEFT: KEY_A, KEY_RIGHT: KEY_D,
				KEY_UP: KEY_W, KEY_DOWN: KEY_S}
		for k in remap:
			if sk.get(k, false):
				sk[remap[k]] = true


func game_step() -> void:
	G.update_input()
	var snap := instances.duplicate()
	for i in snap:
		if _alive(i):
			i.begin_step()
	if _pending_room == "":
		for i in snap:
			if _alive(i):
				i.step()
	# movimiento automático (speed / direction)
	for i in snap:
		if _alive(i):
			i.xprevious = i.x
			i.yprevious = i.y
			if i.speed != 0.0:
				var rad := deg_to_rad(i.direction)
				i.x += i.speed * cos(rad)
				i.y -= i.speed * sin(rad)
	# eventos "Outside View 0" / "Intersect Boundary View 0" (se disparan en cada step mientras se cumplan)
	var view := Rect2(G.view_xview, G.view_yview, G.disp_W, G.disp_H)
	for i in snap:
		if not _alive(i) or not (i.has_outside or i.has_boundary):
			continue
		var bb: Rect2 = i.bbox() if i.has_mask() else Rect2(i.x, i.y, 0, 0)
		var outside := bb.end.x < view.position.x or bb.position.x > view.end.x \
			or bb.end.y < view.position.y or bb.position.y > view.end.y
		if i.has_outside and outside:
			i.outside_view()
		if i.has_boundary and _alive(i) and not outside:
			var inside := bb.position.x >= view.position.x and bb.end.x <= view.end.x \
				and bb.position.y >= view.position.y and bb.end.y <= view.end.y
			if not inside:
				i.boundary_view()
	# animación
	for i in snap:
		if not _alive(i):
			continue
		var n: int = i.image_number
		i.image_index += i.image_speed
		if n > 0:
			if i.image_index >= n:
				i.image_index -= n
				i.animation_end()
			elif i.image_index < 0.0 and i.image_speed < 0.0:
				i.image_index += n
				i.animation_end()
	# fondos
	for k in 8:
		G.bg_x[k] += G.bg_hspeed[k]
		G.bg_y[k] += G.bg_vspeed[k]
	# las instancias destruidas salen de la lista general (ya no se iteran ni se dibujan)
	if _any_destroyed:
		_any_destroyed = false
		instances = instances.filter(func(i): return not i.destroyed)
	if _pending_room != "":
		var r := _pending_room
		_pending_room = ""
		_start_room(r)
	_render()

# ================================================================ dibujo

func _draw_bgs(item: RID, fore: bool) -> void:
	RenderingServer.canvas_item_clear(item)
	if not fore and G.background_showcolor:
		RenderingServer.canvas_item_add_rect(item, Rect2(G.view_xview - 200, G.view_yview - 200, G.disp_W + 400, G.disp_H + 400), G.background_color)
	for k in 8:
		if not G.bg_visible[k] or G.bg_foreground[k] != fore:
			continue
		var nm = G.bg_index[k]
		if typeof(nm) != TYPE_STRING or nm == "" or not G.backgrounds.has(nm):
			continue
		var tex := G.get_bg_tex(nm)
		var w: float = float(G.backgrounds[nm]["w"])
		var h: float = float(G.backgrounds[nm]["h"])
		var x0: float = G.bg_x[k]
		var y0: float = G.bg_y[k]
		var rw := w
		var rh := h
		if G.bg_htiled[k]:
			x0 = G.view_xview + fposmod(G.bg_x[k] - G.view_xview, w) - w
			rw = ceilf((G.disp_W + 2.0 * w) / w) * w
		if G.bg_vtiled[k]:
			y0 = G.view_yview + fposmod(G.bg_y[k] - G.view_yview, h) - h
			rh = ceilf((G.disp_H + 2.0 * h) / h) * h
		RenderingServer.canvas_item_add_texture_rect(item, Rect2(x0, y0, rw, rh), tex.get_rid(),
			G.bg_htiled[k] or G.bg_vtiled[k], Color(1, 1, 1, float(G.bg_alpha[k])))


func _render() -> void:
	world.position = Vector2(-G.view_xview, -G.view_yview)
	_draw_bgs(_bg_back, false)
	_draw_bgs(_bg_front, true)
	var lst: Array = []
	for i in instances:
		if _alive(i):
			lst.append(i)
	lst.sort_custom(func(a, b):
		if a.depth != b.depth:
			return a.depth > b.depth
		return a.id < b.id)
	var idx := 0
	var gidx := 0
	for i in lst:
		if not i.visible:
			if i._rs_vis:
				i._rs_vis = false
				if i.rid.is_valid():
					RenderingServer.canvas_item_set_visible(i.rid, false)
				if i.gui_rid.is_valid():
					RenderingServer.canvas_item_set_visible(i.gui_rid, false)
			continue
		if not i.rid.is_valid():
			i.rid = RenderingServer.canvas_item_create()
			RenderingServer.canvas_item_set_parent(i.rid, _inst_root)
			i._rs_idx = -1
		# visibilidad y orden sólo se envían cuando cambian
		if not i._rs_vis:
			i._rs_vis = true
			RenderingServer.canvas_item_set_visible(i.rid, true)
			if i.gui_rid.is_valid():
				RenderingServer.canvas_item_set_visible(i.gui_rid, true)
		if i._rs_idx != idx:
			i._rs_idx = idx
			RenderingServer.canvas_item_set_draw_index(i.rid, idx)
		idx += 1
		G.begin_draw(i.slots, i.rid)
		i.draw()
		G.end_draw()
		if i.has_gui and _alive(i):
			if not i.gui_rid.is_valid():
				i.gui_rid = RenderingServer.canvas_item_create()
				RenderingServer.canvas_item_set_parent(i.gui_rid, _gui_inst_root)
				i._rs_gidx = -1
			if i._rs_gidx != gidx:
				i._rs_gidx = gidx
				RenderingServer.canvas_item_set_draw_index(i.gui_rid, gidx)
			gidx += 1
			G.begin_draw(i.gui_slots, i.gui_rid)
			i.draw_gui()
			G.end_draw()
