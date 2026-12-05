class_name GMInst
extends RefCounted
## Equivalente a una instancia de objeto de GameMaker.
## Cada objeto GML es una subclase que sobreescribe los eventos.

var obj := ""
var id := 0
var x := 0.0
var y := 0.0
var xstart := 0.0
var ystart := 0.0
var sprite_index = ""
var image_index := 0.0
var image_speed := 1.0
var image_xscale := 1.0
var image_yscale := 1.0
var image_angle := 0.0
var image_alpha := 1.0
var image_blend = Color.WHITE
var depth := 0.0
var visible = true
var speed := 0.0
var direction := 0.0
var destroyed := false
var gm_active := true


# Flags de eventos / render
var has_outside := false     # evento Other "Outside View 0"
var has_boundary := false    # evento Other "Intersect Boundary View 0"
var has_gui := false         # evento Draw GUI
var fog := false             # d3d_set_fog(true, c_white...) durante el draw
var blend_add := false       # draw_set_blend_mode(bm_max)
var _outside_state := false
var _boundary_state := false
var xprevious := 0.0
var yprevious := 0.0
var rid := RID()          # contenedor de dibujo (mundo)
var gui_rid := RID()      # contenedor de dibujo (GUI)
var slots: Array = []
var gui_slots: Array = []
var _rs_vis := true       # último estado enviado al RenderingServer (evita llamadas repetidas)
var _rs_idx := -1
var _rs_gidx := -1
var vars: Dictionary = {} # variables creadas desde fuera (inst.var = ...) que el objeto no declara


func _get(p: StringName):
	if vars.has(p):
		return vars[p]
	return null


func _set(p: StringName, v) -> bool:
	if p == &"script":
		return false
	vars[p] = v
	return true


var hspeed: float:
	get:
		return speed * cos(deg_to_rad(direction))
	set(v):
		_set_hv(v, vspeed)

var vspeed: float:
	get:
		return -speed * sin(deg_to_rad(direction))
	set(v):
		_set_hv(hspeed, v)


func _set_hv(h: float, v: float) -> void:
	speed = Vector2(h, v).length()
	if speed > 0.0:
		direction = G.point_direction(0, 0, h, v)

# ----------------------------------------------------------------- eventos

func create():
	pass


func begin_step():
	pass


func step():
	pass


func destroy_event():
	pass


func user_event(_n: int):
	pass


func outside_view():
	pass


func boundary_view():
	pass


func animation_end():
	pass


func draw():
	draw_self()


func draw_gui():
	pass

# ----------------------------------------------------------------- built-ins

var image_number: int:
	get:
		return G.sprite_get_number(sprite_index)

var sprite_width: float:
	get:
		return G.sprite_get_width(sprite_index) * image_xscale

var sprite_height: float:
	get:
		return G.sprite_get_height(sprite_index) * image_yscale


func draw_self() -> void:
	if sprite_index != "" and sprite_index != null:
		G.draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha)


func instance_destroy() -> void:
	if destroyed:
		return
	destroyed = true
	destroy_event()
	G.runner.on_destroyed(self)


func move_towards_point(tx, ty, sp) -> void:
	direction = G.point_direction(x, y, tx, ty)
	speed = float(sp)


# ----------------------------------------------------------------- colisiones (máscara = bbox del sprite)

func has_mask() -> bool:
	if _sd_name == sprite_index and _sd_name != null:
		return _sd_ok
	return sprite_index != "" and sprite_index != null and G.sprites.has(sprite_index)


func _is_axis_aligned() -> bool:
	return is_zero_approx(fposmod(image_angle, 90.0))


var _sd_name = null
var _sd: Dictionary = {}
var _sd_ok := false
var _bl := 0.0      # caja de la máscara relativa al origen, sin escala: izquierda, derecha, arriba, abajo
var _br := 0.0
var _bt := 0.0
var _bb := 0.0


## Metadatos del sprite actual (cacheados: el lookup por nombre en G.sprites es caro en los loops de colisión)
func _sprite_data() -> Dictionary:
	if _sd_name != sprite_index:
		_sd_name = sprite_index
		_sd_ok = sprite_index != "" and sprite_index != null and G.sprites.has(sprite_index)
		_sd = G.sprites[sprite_index] if _sd_ok else {}
		if _sd_ok:
			_bl = float(_sd["bl"]) - float(_sd["xo"])
			_br = float(_sd["br"]) + 1.0 - float(_sd["xo"])
			_bt = float(_sd["bt"]) - float(_sd["yo"])
			_bb = float(_sd["bb"]) + 1.0 - float(_sd["yo"])
	return _sd


func corners(px: float, py: float) -> PackedVector2Array:
	_sprite_data()
	var l := _bl
	var r := _br
	var t := _bt
	var b := _bb
	var pts := PackedVector2Array([Vector2(l, t), Vector2(r, t), Vector2(r, b), Vector2(l, b)])
	var a := -deg_to_rad(image_angle)
	var ca := cos(a)
	var sa := sin(a)
	for i in 4:
		var p := Vector2(pts[i].x * image_xscale, pts[i].y * image_yscale)
		pts[i] = Vector2(p.x * ca - p.y * sa + px, p.x * sa + p.y * ca + py)
	return pts


func bbox_at(px: float, py: float) -> Rect2:
	if not has_mask():
		return Rect2(px, py, 0, 0)
	if image_angle == 0.0:
		# sin rotación: mismo resultado que con corners(), sin trigonometría
		_sprite_data()
		var x1: float = _bl * image_xscale + px
		var x2: float = _br * image_xscale + px
		var y1: float = _bt * image_yscale + py
		var y2: float = _bb * image_yscale + py
		return Rect2(minf(x1, x2), minf(y1, y2), absf(x2 - x1), absf(y2 - y1))
	var c := corners(px, py)
	var mn := c[0]
	var mx := c[0]
	for i in range(1, 4):
		mn = mn.min(c[i])
		mx = mx.max(c[i])
	return Rect2(mn, mx - mn)


var _bbc_key := []
var _bbc := Rect2()


## Caja actual, cacheada mientras no cambien posición, ángulo, escala ni sprite
## (en un frame se consulta una vez por cada bala que la prueba)
func bbox() -> Rect2:
	if _bbc_key.size() == 6 and _bbc_key[0] == x and _bbc_key[1] == y and _bbc_key[2] == image_angle \
			and _bbc_key[3] == image_xscale and _bbc_key[4] == image_yscale and _bbc_key[5] == sprite_index:
		return _bbc
	_bbc = bbox_at(x, y)
	_bbc_key = [x, y, image_angle, image_xscale, image_yscale, sprite_index]
	return _bbc


static func _sat_overlap(a: PackedVector2Array, b: PackedVector2Array) -> bool:
	for poly in [a, b]:
		for i in 2:
			var e: Vector2 = poly[i + 1] - poly[i]
			var axis := Vector2(-e.y, e.x)
			if axis.length_squared() < 0.000001:
				continue
			var amin := INF
			var amax := -INF
			for p in a:
				var d := axis.dot(p)
				amin = min(amin, d); amax = max(amax, d)
			var bmin := INF
			var bmax := -INF
			for p in b:
				var d := axis.dot(p)
				bmin = min(bmin, d); bmax = max(bmax, d)
			if amax <= bmin or bmax <= amin:
				return false
	return true


static func _rect_overlap(a: Rect2, b: Rect2) -> bool:
	return a.position.x < b.end.x and b.position.x < a.end.x and a.position.y < b.end.y and b.position.y < a.end.y


func collides_at(o, px: float, py: float) -> bool:
	if not has_mask() or not o.has_mask():
		return false
	var ra := bbox_at(px, py)
	var rb: Rect2 = o.bbox()
	if not _rect_overlap(ra, rb):
		return false
	if _is_axis_aligned() and o._is_axis_aligned():
		return true
	return _sat_overlap(corners(px, py), o.corners(o.x, o.y))


## instance_place(x, y, obj): devuelve la instancia de obj que colisionaría, o null.
## obj puede ser un nombre de objeto o una instancia concreta.
func instance_place(px, py, what):
	if not has_mask():
		return null
	# mismo resultado que recorrer with_iter(what) con collides_at, pero la caja propia se calcula
	# una sola vez y no se copia la lista de candidatos (es el loop más caliente del juego)
	var lst: Array = G.runner.insts_of(what) if what is String else G.with_iter(what)
	if lst.is_empty():
		return null
	var fx := float(px)
	var fy := float(py)
	var ra := bbox_at(fx, fy)
	var aligned := _is_axis_aligned()
	var mine := PackedVector2Array()
	for o in lst:
		if o == self or not o.has_mask():
			continue
		if not _rect_overlap(ra, o.bbox()):
			continue
		if aligned and o._is_axis_aligned():
			return o
		if mine.is_empty():
			mine = corners(fx, fy)
		if _sat_overlap(mine, o.corners(o.x, o.y)):
			return o
	return null


func place_meeting(px, py, what) -> bool:
	return instance_place(px, py, what) != null


func distance_to_object(what) -> float:
	var me := bbox()
	var best := 1000000.0
	for o in G.with_iter(what):
		var r: Rect2 = o.bbox()
		var dx: float = max(0.0, max(r.position.x - me.end.x, me.position.x - r.end.x))
		var dy: float = max(0.0, max(r.position.y - me.end.y, me.position.y - r.end.y))
		best = min(best, sqrt(dx * dx + dy * dy))
	return best


## collision_rectangle(x1, y1, x2, y2, obj, prec, notme)
func collision_rectangle(x1, y1, x2, y2, what, notme):
	var ax := minf(float(x1), float(x2))
	var ay := minf(float(y1), float(y2))
	var r := Rect2(ax, ay, absf(float(x2) - float(x1)) + 1.0, absf(float(y2) - float(y1)) + 1.0)
	for o in G.with_iter(what):
		if notme and o == self:
			continue
		if o.has_mask() and _rect_overlap(r, o.bbox()):
			return o
	return null

