extends Node
## Globales del juego (los "globalvar" del proyecto GML) + emulación de la API de
## GameMaker:Studio que usa el código transpilado (scripts/s.gd y scripts/objects/*.gd).

const room_speed := 60.0
const delta_time := 16666.0

# ---------------------------------------------------------------- colores GM
const c_white := Color(1, 1, 1)
const c_black := Color(0, 0, 0)
const c_red := Color(1, 0, 0)
const c_yellow := Color(1, 1, 0)
const c_orange := Color(1.0, 160.0 / 255.0, 64.0 / 255.0)
const c_lime := Color(0, 1, 0)
const c_aqua := Color(0, 1, 1)
const c_blue := Color(0, 0, 1)
const c_green := Color(0, 128.0 / 255.0, 0)
const c_purple := Color(128.0 / 255.0, 0, 128.0 / 255.0)
const c_fuchsia := Color(1, 0, 1)
const c_olive := Color(128.0 / 255.0, 128.0 / 255.0, 0)
const c_maroon := Color(128.0 / 255.0, 0, 0)
const c_gray := Color(128.0 / 255.0, 128.0 / 255.0, 128.0 / 255.0)
const c_ltgray := Color(192.0 / 255.0, 192.0 / 255.0, 192.0 / 255.0)

# ---------------------------------------------------------------- globalvars
var BOSSCHALLENGEMODE = false
var BOSSCHALLENGE = false
var FUSION_TIME = false
var SOMESHIELD = false
var delayEnemy = 0.0
var delayEnemyTOTAL = 2.8
var ARGENTRON = false
var DAMAGE_MULT = 1.0
var GAMEEND = false
var time = 500.0
var timeT = 500.0
var gameover = false
var pause = false
var fakepause = false
var players = 1.0
var level = 0.0
var level_show = ""
var levelDuration = 0.0
var joy0exists = false
var joy1exists = false
var joy0xbox = false
var joy1xbox = false
var timedistort = 1.0
var life = 3.0
var selectableplayers = 25.0
var audio_disabled = "ON"
var showtutorial = "NO"
var p1control = "KEYBOARD"
var p2control = "NONE"
var p1style = ""
var p2style = ""
var p3style = ""
var p4style = ""
var minibossTime = false
var bossTime = false
var maxLifes = 3.0
var TOTAL_maxLifes = 10.0
var backgroundspeed = 0.0
var backgroundspeed2 = 0.0
var GAMENAME = "Super Intergalactic Gang"
var shakecount = 0.0
var shaking = false
var minishakecount = 0.0
var minishaking = false
var BIGshakecount = 0.0
var BIGshaking = false
var MEGAshakecount = 0.0
var MEGAshaking = false
var minibossDead = false
var bossDead = false
var uniqueCount = 0.0
var uniqueTurtle = 0.0
var uniqueWall = 0.0
var uniqueMeta = 0.0
var uniqueLaser = 0.0
var showEnemyAnim = false
var displayStage = 0.0
var masterGain = 1.0
var map = []
var kills = 0.0
var hits = 0.0
var totalkills = 0.0
var totalhits = 0.0
var timeplayed = 0.0
var timestoped = 0.0
var Ttimestoped = 0.0
var shielded_TIME = 15.0
var BASE_GUN = "basic"
var lastWeapon = -1.0
var BOSS5FORCE = false
var BOSS5FORCE_X = 0.0
var BOSS5FORCE_Y = 0.0
var weapon_sign = ""
var weapon_sign_time = 0.0
var SLOW_SPEED = 1.0
var POWERUP_PAUSE = false
var TIME_DISTORT_MAX = 5.0
var PU_TIME = false
var PU_DAMAGE = false
var PU_REF_SPEED = false
var PU_SHI_LAST = false
var PU_AUTOHEAL = false
var PU_DESPERATE = false
var PU_FOCUS = false
var PU_CLOVER = false
var PU_BERSERK = false
var PU_REVENGE = false
var player1RND = false
var player2RND = false
var disp_W = 1366.0
var disp_H = 768.0
var font_size = 1.0
## En el proyecto original la room Init forzaba GODMODE = true (build de desarrollo).
## Aquí sólo se activa con el parámetro original "-god_mode_jupitronic".
var GODMODE = false
var Rdisp_W = 1366.0
var Rdisp_H = 768.0
var disp_GUI_W = 1366.0
var disp_GUI_H = 768.0
var KIDMODE = false
var ABACABB = false
var p1realstyle = null
var p2realstyle = null
var LEVELUP = 1.0
var NEXT_LEVELUP = 1700.0
var SCORE = 0.0
var LEVELUPTIME = 0.0
var ENEMYSPAWN = 0.0
var ENEMYPOS = 1.0
var Main_Theme_ID = null
var bodylength = 35.0
var RND_MACHINE = {}

# ---------------------------------------------------------------- fondos (background_* de la room)
var bg_visible: Array = []
var bg_index: Array = []
var bg_x: Array = []
var bg_y: Array = []
var bg_hspeed: Array = []
var bg_vspeed: Array = []
var bg_alpha: Array = []
var bg_htiled: Array = []
var bg_vtiled: Array = []
var bg_foreground: Array = []
var background_color := Color(0, 0, 0)
var background_showcolor := true
var view_xview := 0.0
var view_yview := 0.0

# ---------------------------------------------------------------- recursos
var sprites: Dictionary = {}
var sprite_order: Array = []
var backgrounds: Dictionary = {}
var fonts: Dictionary = {}
var _tex_cache: Dictionary = {}
var _font_tex: Dictionary = {}
var _bg_tex: Dictionary = {}
var _dyn_count := 0

var rng := RandomNumberGenerator.new()
var runner = null   # Nodo principal (scripts/runner.gd)

# ---------------------------------------------------------------- estado de dibujo GM
var cur := RID()          # canvas item donde se dibuja ahora
var draw_color := Color.WHITE
var draw_alpha := 1.0
var cur_font := ""
var halign := 0
var valign := 0
var _fog := false
var _blend := 0
var _dslots: Array = []
var _dparent := RID()
var _dslot := -1
var _slot_mat: Dictionary = {}   # canvas item -> material aplicado
var _fog_mat: ShaderMaterial
var _add_mat: ShaderMaterial
var _fogadd_mat: ShaderMaterial

# ---------------------------------------------------------------- input
var _keys_prev: Dictionary = {}
var _keys_now: Dictionary = {}
var _pads_prev: Dictionary = {}


func _ready() -> void:
	rng.randomize()
	var d = JSON.parse_string(FileAccess.get_file_as_string("res://data/sprites.json"))
	sprites = d["sprites"]
	sprite_order = d["order"]
	backgrounds = JSON.parse_string(FileAccess.get_file_as_string("res://data/backgrounds.json"))
	fonts = JSON.parse_string(FileAccess.get_file_as_string("res://data/fonts.json"))
	for i in 11:
		map.append(0)
	reset_backgrounds()
	var sh := Shader.new()
	sh.code = "shader_type canvas_item;\nuniform vec4 fog_color : source_color = vec4(1.0);\nvoid fragment() { COLOR = vec4(fog_color.rgb, COLOR.a); }\n"
	_fog_mat = ShaderMaterial.new()
	_fog_mat.shader = sh
	# bm_max de GM = blend(bm_src_alpha, bm_inv_src_color): dst' = src*srcA + dst*(1 - src).
	# Se emula con blend premultiplicado (dst' = rgb + dst*(1 - a)) usando como "a" el máximo canal del color fuente.
	var bm_max := "shader_type canvas_item;\nrender_mode blend_premul_alpha;\n%s\nvoid fragment() {\n\tvec4 c = COLOR;\n%s\tfloat m = max(c.r, max(c.g, c.b)) * step(0.004, c.a);\n\tCOLOR = vec4(c.rgb * c.a, m);\n}\n"
	var sh_max := Shader.new()
	sh_max.code = bm_max % ["", ""]
	_add_mat = ShaderMaterial.new()
	_add_mat.shader = sh_max
	var sh2 := Shader.new()
	sh2.code = bm_max % ["uniform vec4 fog_color : source_color = vec4(1.0);", "\tc.rgb = fog_color.rgb;\n"]
	_fogadd_mat = ShaderMaterial.new()
	_fogadd_mat.shader = sh2
	load_display.call_deferred()


# ---------------------------------------------------------------- modo de pantalla (extensión del port)
## Ventana / pantalla completa. No está en el GML: se guarda aparte, en user://display.cfg,
## para no mezclarlo con options.dat. Lo cambia el menú Options (scripts/ext/options_obj.gd).
const DISPLAY_CFG := "user://display.cfg"
var fullscreen := true


func load_display() -> void:
	var cf := ConfigFile.new()
	if cf.load(DISPLAY_CFG) == OK:
		fullscreen = bool(cf.get_value("Display", "fullscreen", true))
	apply_display()


func save_display() -> void:
	var cf := ConfigFile.new()
	cf.set_value("Display", "fullscreen", fullscreen)
	cf.save(DISPLAY_CFG)


func set_fullscreen(on: bool) -> void:
	fullscreen = on
	apply_display()
	save_display()


func apply_display() -> void:
	if DisplayServer.get_name() == "headless":
		return
	if fullscreen:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN)
		return
	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
	# tamaño de ventana: el del proyecto (1366x768), achicado si no entra en la pantalla, y centrado
	var scr := DisplayServer.window_get_current_screen()
	var area := DisplayServer.screen_get_usable_rect(scr)
	var size := Vector2i(1366, 768)
	if size.x > area.size.x or size.y > area.size.y:
		var k := minf(area.size.x * 0.9 / size.x, area.size.y * 0.9 / size.y)
		size = Vector2i(int(size.x * k), int(size.y * k))
	DisplayServer.window_set_size(size)
	DisplayServer.window_set_position(area.position + (area.size - size) / 2)


func reset_backgrounds() -> void:
	for a in [bg_visible, bg_index, bg_x, bg_y, bg_hspeed, bg_vspeed, bg_alpha, bg_htiled, bg_vtiled, bg_foreground]:
		a.clear()
	for i in 8:
		bg_visible.append(false); bg_index.append(""); bg_x.append(0.0); bg_y.append(0.0)
		bg_hspeed.append(0.0); bg_vspeed.append(0.0); bg_alpha.append(1.0)
		bg_htiled.append(true); bg_vtiled.append(true); bg_foreground.append(false)

# =============================================================== utilidades de lenguaje GML

## En GM una instancia usada como número vale su id (>= 100001).
func inst_num(v):
	return float(v.id) if v is GMInst else v


## La GUI del port ya se dibuja en el espacio de 1366x768 del viewport (= tamaño por defecto, -1,-1).
func display_set_gui_size(w, h) -> void:
	pass


func noop() -> void:
	pass


static func _is_num(t: int) -> bool:
	return t == TYPE_FLOAT or t == TYPE_INT or t == TYPE_BOOL


## '==' de GML: los reales se comparan con epsilon 0.00001
func eq(a, b) -> bool:
	var ta := typeof(a)
	var tb := typeof(b)
	if _is_num(ta) and _is_num(tb):
		return absf(float(a) - float(b)) < 0.00001
	if ta == tb:
		return a == b
	if (ta == TYPE_STRING or ta == TYPE_STRING_NAME) and (tb == TYPE_STRING or tb == TYPE_STRING_NAME):
		return str(a) == str(b)
	return false


func div(a, b) -> float:
	var r := float(a) / float(b)
	return floorf(r) if r >= 0.0 else ceilf(r)


func aget(arr, i):
	if typeof(arr) != TYPE_ARRAY:
		return null
	var k := int(i)
	if k < 0 or k >= arr.size():
		return null
	return arr[k]


func aset(arr, i, v) -> Array:
	if typeof(arr) != TYPE_ARRAY:
		arr = []
	var k := int(i)
	while arr.size() <= k:
		arr.append(0.0)
	arr[k] = v
	return arr


func aget2(arr, i, j):
	var row = aget(arr, i)
	return aget(row, j)


func aset2(arr, i, j, v) -> Array:
	if typeof(arr) != TYPE_ARRAY:
		arr = []
	var k := int(i)
	while arr.size() <= k:
		arr.append([])
	arr[k] = aset(arr[k], j, v)
	return arr


func ord(s) -> int:
	return str(s).unicode_at(0)


func shuffle(arr: Array) -> void:
	for i in range(arr.size() - 1, 0, -1):
		var j := rng.randi_range(0, i)
		var t = arr[i]
		arr[i] = arr[j]
		arr[j] = t


func current_time() -> float:
	return float(Time.get_ticks_msec())


func gm_string(v) -> String:
	match typeof(v):
		TYPE_FLOAT:
			if absf(v - roundf(v)) < 0.000001:
				return str(int(roundf(v)))
			return "%.2f" % v
		TYPE_BOOL:
			return "1" if v else "0"
		TYPE_NIL:
			return "undefined"
	return str(v)


## string_format(val, total, dec)
func string_format(v, tot, dec) -> String:
	var s: String
	if int(dec) == 0:
		s = str(int(roundf(float(v))))
	else:
		s = ("%." + str(int(dec)) + "f") % float(v)
	var intlen := s.find(".") if s.find(".") >= 0 else s.length()
	while intlen < int(tot):
		s = " " + s
		intlen += 1
	return s

# =============================================================== matemática / random GM

func irandom(n) -> int:
	n = int(n)
	if n <= 0:
		return 0
	return rng.randi_range(0, n)


func irandom_range(a, b) -> int:
	var lo := int(min(a, b))
	var hi := int(max(a, b))
	return rng.randi_range(lo, hi)


func random(n) -> float:
	return rng.randf() * float(n)


func random_range(a, b) -> float:
	return float(a) + rng.randf() * (float(b) - float(a))


func choose(arr: Array):
	return arr[rng.randi_range(0, arr.size() - 1)]


func lengthdir_x(l, d) -> float:
	return float(l) * cos(deg_to_rad(float(d)))


func lengthdir_y(l, d) -> float:
	return -float(l) * sin(deg_to_rad(float(d)))


func point_direction(x1, y1, x2, y2) -> float:
	var a := rad_to_deg(atan2(-(float(y2) - float(y1)), float(x2) - float(x1)))
	if a < 0.0:
		a += 360.0
	return a


func point_distance(x1, y1, x2, y2) -> float:
	return Vector2(float(x1), float(y1)).distance_to(Vector2(float(x2), float(y2)))


func make_color_rgb(r, g, b) -> Color:
	return Color8(int(r), int(g), int(b))

# =============================================================== sprites / texturas

func sprite_get_width(name) -> float:
	if not sprites.has(name):
		return 0.0
	return float(sprites[name]["w"])


func sprite_get_height(name) -> float:
	if not sprites.has(name):
		return 0.0
	return float(sprites[name]["h"])


func sprite_get_number(name) -> int:
	if not sprites.has(name):
		return 0
	return int(sprites[name]["n"])


func get_tex(name: String, frame: int) -> Texture2D:
	# caché por sprite: nombre -> Array de frames (sin armar un String por cada sprite dibujado)
	var frames = _tex_cache.get(name)
	if frames == null:
		frames = []
		_tex_cache[name] = frames
	if frame < frames.size() and frames[frame] != null:
		return frames[frame]
	var t: Texture2D = load("res://assets/sprites/%s/%d.png" % [name, frame])
	while frames.size() <= frame:
		frames.append(null)
	frames[frame] = t
	return t


func get_bg_tex(name: String) -> Texture2D:
	if _bg_tex.has(name):
		return _bg_tex[name]
	var t: Texture2D = load("res://assets/backgrounds/%s.png" % name)
	_bg_tex[name] = t
	return t


func get_font_tex(name: String) -> Texture2D:
	if _font_tex.has(name):
		return _font_tex[name]
	var t: Texture2D = load("res://assets/fonts/%s.png" % name)
	_font_tex[name] = t
	return t


var _gui_fonts: Dictionary = {}


## Fuente de GM como FontFile de Godot (para la interfaz con Controls, por ejemplo el lobby online).
## Usa los mismos glifos y la misma textura que draw_text. Se escala desde su tamaño original.
## Los caracteres que la fuente no tiene (acentos, ñ...) salen con la fuente por defecto de Godot.
func gui_font(name: String) -> Font:
	if _gui_fonts.has(name):
		return _gui_fonts[name]
	var fd: Dictionary = fonts[name]
	var lh := int(fd["lh"])
	var size := Vector2i(lh, 0)
	var f := FontFile.new()
	f.fixed_size = lh
	f.fixed_size_scale_mode = TextServer.FIXED_SIZE_SCALE_ENABLED
	f.set_texture_image(0, size, 0, get_font_tex(name).get_image())
	f.set_cache_ascent(0, lh, lh)
	f.set_cache_descent(0, lh, 0)
	var g: Dictionary = fd["g"]
	for k in g:
		var gl: Array = g[k]
		var c := int(k)
		f.set_glyph_advance(0, lh, c, Vector2(gl[4], 0))
		f.set_glyph_offset(0, size, c, Vector2(gl[5], -lh))
		f.set_glyph_size(0, size, c, Vector2(gl[2], gl[3]))
		f.set_glyph_uv_rect(0, size, c, Rect2(gl[0], gl[1], gl[2], gl[3]))
		f.set_glyph_texture_idx(0, size, c, 0)
	f.fallbacks = [ThemeDB.fallback_font]
	_gui_fonts[name] = f
	return f


static func _gm_path(p) -> String:
	var s := str(p).replace("\\", "/")
	while s.contains("user:///"):
		s = s.replace("user:///", "user://")
	return s


## sprite_add(fname, imgnumb, removeback, smooth, xorig, yorig): crea un sprite desde un archivo
func sprite_add(fname, _n, _rb, _sm, xo, yo):
	if fname == null or not FileAccess.file_exists(_gm_path(fname)):
		return ""
	var img := Image.load_from_file(_gm_path(fname))
	if img == null or img.is_empty():
		return ""
	_dyn_count += 1
	var nm := "__dyn%d" % _dyn_count
	var tex := ImageTexture.create_from_image(img)
	_tex_cache[nm] = [tex]
	sprites[nm] = {"w": img.get_width(), "h": img.get_height(), "xo": float(xo), "yo": float(yo),
		"bl": 0, "br": img.get_width() - 1, "bt": 0, "bb": img.get_height() - 1, "n": 1, "ck": 1}
	return nm


func sprite_delete(nm) -> void:
	if typeof(nm) == TYPE_STRING and str(nm).begins_with("__dyn"):
		sprites.erase(nm)
		_tex_cache.erase(str(nm))

# =============================================================== archivos / parámetros / ini

var _ff_list: PackedStringArray = []
var _ff_pos := 0


func file_find_first(mask, _attr) -> String:
	var m := _gm_path(mask)
	var dir := m.get_base_dir()
	var pat := m.get_file()
	_ff_list = []
	_ff_pos = 0
	var da := DirAccess.open(dir)
	if da != null:
		for f in da.get_files():
			if f.matchn(pat):
				_ff_list.append(f)
	return file_find_next()


func file_find_next() -> String:
	if _ff_pos >= _ff_list.size():
		return ""
	_ff_pos += 1
	return _ff_list[_ff_pos - 1]


func file_find_close() -> void:
	_ff_list = []


func filename_dir(p) -> String:
	return _gm_path(p).get_base_dir()


func parameter_count() -> int:
	return OS.get_cmdline_user_args().size() + OS.get_cmdline_args().size()


func parameter_string(n) -> String:
	var a := OS.get_cmdline_user_args() + OS.get_cmdline_args()
	var k := int(n) - 1
	if k < 0 or k >= a.size():
		return ""
	return a[k]


var _ini: ConfigFile = null
var _ini_path := ""


func ini_open(fname) -> void:
	_ini = ConfigFile.new()
	_ini_path = "user://" + _gm_path(fname).trim_prefix("user://")
	# El modo de prueba automática usa su propio archivo para no pisar las opciones y estadísticas del jugador
	if OS.get_cmdline_user_args().has("--autotest"):
		_ini_path = _ini_path.get_basename() + "_autotest." + _ini_path.get_extension()
	_ini.load(_ini_path)


func ini_close() -> void:
	# En una partida online los globales vienen del host: no se guardan en las opciones de este equipo
	if _ini != null and not Net.in_game:
		_ini.save(_ini_path)
	_ini = null


func ini_read_string(sec, key, def) -> String:
	if _ini == null or not _ini.has_section_key(sec, key):
		return str(def)
	return str(_ini.get_value(sec, key))


func ini_read_real(sec, key, def) -> float:
	if _ini == null or not _ini.has_section_key(sec, key):
		return float(def)
	return float(_ini.get_value(sec, key))


func ini_write_string(sec, key, v) -> void:
	if _ini != null:
		_ini.set_value(sec, key, str(v))


func ini_write_real(sec, key, v) -> void:
	if _ini != null:
		_ini.set_value(sec, key, float(v))


## screen_save_part(fname, x, y, w, h): guarda una parte de la pantalla (coordenadas de juego)
func screen_save_part(fname, x, y, w, h) -> void:
	if DisplayServer.get_name() == "headless":
		return
	var path := _gm_path(fname)
	DirAccess.make_dir_recursive_absolute(path.get_base_dir())
	var vp := get_viewport()
	var img := vp.get_texture().get_image()
	if img == null or img.is_empty():
		return
	var xf := vp.get_final_transform()
	var p0: Vector2 = xf * Vector2(float(x), float(y))
	var p1: Vector2 = xf * Vector2(float(x) + float(w), float(y) + float(h))
	var r := Rect2i(Vector2i(p0.floor()), Vector2i((p1 - p0).ceil()))
	var full := Rect2i(0, 0, img.get_width(), img.get_height())
	var ri := r.intersection(full)
	if ri.size.x <= 0 or ri.size.y <= 0:
		return
	var part := Image.create(r.size.x, r.size.y, false, img.get_format())
	part.blit_rect(img, ri, ri.position - r.position)
	part.resize(int(w), int(h))
	part.save_png(path)

# =============================================================== dibujo (API draw_* de GM)

## Prepara el dibujo de una instancia: slots = canvas items hijos de 'parent'
func begin_draw(slots: Array, parent: RID) -> void:
	_dslots = slots
	_dparent = parent
	_dslot = -1
	for r in slots:
		RenderingServer.canvas_item_clear(r)
	_next_slot()


func _next_slot() -> void:
	_dslot += 1
	if _dslot >= _dslots.size():
		var r := RenderingServer.canvas_item_create()
		RenderingServer.canvas_item_set_parent(r, _dparent)
		RenderingServer.canvas_item_set_draw_index(r, _dslot)
		RenderingServer.canvas_item_set_default_texture_filter(r, RenderingServer.CANVAS_ITEM_TEXTURE_FILTER_LINEAR)
		_dslots.append(r)
	cur = _dslots[_dslot]
	var mat := RID()
	if _fog and _blend != 0:
		mat = _fogadd_mat.get_rid()
	elif _fog:
		mat = _fog_mat.get_rid()
	elif _blend != 0:
		mat = _add_mat.get_rid()
	# el material de cada slot sólo se envía al RenderingServer cuando cambia
	if _slot_mat.get(cur, RID()) != mat:
		_slot_mat[cur] = mat
		RenderingServer.canvas_item_set_material(cur, mat)


func end_draw() -> void:
	cur = RID()


func d3d_set_fog(on, _col) -> void:
	if bool(on) == _fog:
		return
	_fog = bool(on)
	if cur.is_valid():
		_next_slot()


func draw_set_blend_mode(m) -> void:
	if int(m) == _blend:
		return
	_blend = int(m)
	if cur.is_valid():
		_next_slot()


func draw_set_color(c) -> void:
	draw_color = c


func draw_set_alpha(a) -> void:
	draw_alpha = float(a)


func draw_set_font(f) -> void:
	cur_font = str(f)


func draw_set_halign(h) -> void:
	halign = int(h)


func draw_set_valign(v) -> void:
	valign = int(v)


func draw_sprite_ext(sname, idx, x, y, xs, ys, rot, col, alpha) -> void:
	if not cur.is_valid() or typeof(sname) != TYPE_STRING or not sprites.has(sname):
		return
	var sd: Dictionary = sprites[sname]
	var n: int = int(sd["n"])
	if n <= 0:
		return
	var fr: int = posmod(int(floor(float(idx))), n)
	var tex := get_tex(sname, fr)
	if tex == null:
		return
	var xf := Transform2D(-deg_to_rad(float(rot)), Vector2(float(xs), float(ys)), 0.0, Vector2(float(x), float(y)))
	var c: Color = col if col is Color else Color.WHITE
	RenderingServer.canvas_item_add_set_transform(cur, xf)
	RenderingServer.canvas_item_add_texture_rect(cur, Rect2(-float(sd["xo"]), -float(sd["yo"]), float(sd["w"]), float(sd["h"])),
		tex.get_rid(), false, Color(c.r, c.g, c.b, float(alpha)))
	RenderingServer.canvas_item_add_set_transform(cur, Transform2D.IDENTITY)


func draw_sprite(sname, idx, x, y) -> void:
	draw_sprite_ext(sname, idx, x, y, 1, 1, 0, Color.WHITE, draw_alpha)


func _dcol() -> Color:
	return Color(draw_color.r, draw_color.g, draw_color.b, draw_alpha)


func draw_rectangle(x1, y1, x2, y2, outline) -> void:
	if not cur.is_valid():
		return
	var ax := minf(float(x1), float(x2))
	var ay := minf(float(y1), float(y2))
	var r := Rect2(ax, ay, absf(float(x2) - float(x1)) + 1.0, absf(float(y2) - float(y1)) + 1.0)
	if outline:
		var p := PackedVector2Array([r.position, Vector2(r.end.x, r.position.y), r.end, Vector2(r.position.x, r.end.y), r.position])
		RenderingServer.canvas_item_add_polyline(cur, p, PackedColorArray([_dcol()]), 1.0)
	else:
		RenderingServer.canvas_item_add_rect(cur, r, _dcol())


func draw_circle(x, y, r, outline) -> void:
	if not cur.is_valid():
		return
	if outline:
		var pts := PackedVector2Array()
		for i in 33:
			var a := TAU * i / 32.0
			pts.append(Vector2(float(x) + cos(a) * float(r), float(y) + sin(a) * float(r)))
		RenderingServer.canvas_item_add_polyline(cur, pts, PackedColorArray([_dcol()]), 1.0)
	else:
		RenderingServer.canvas_item_add_circle(cur, Vector2(float(x), float(y)), float(r), _dcol())


func draw_line(x1, y1, x2, y2) -> void:
	if not cur.is_valid():
		return
	RenderingServer.canvas_item_add_line(cur, Vector2(float(x1), float(y1)), Vector2(float(x2), float(y2)), _dcol(), 1.0)


func draw_line_width(x1, y1, x2, y2, w) -> void:
	if not cur.is_valid():
		return
	RenderingServer.canvas_item_add_line(cur, Vector2(float(x1), float(y1)), Vector2(float(x2), float(y2)), _dcol(), float(w))


func _lines(s) -> PackedStringArray:
	var t := gm_string(s).replace("\r", "").replace("#", "\n")
	return t.split("\n")


func _line_w(fd: Dictionary, line: String) -> float:
	var w := 0.0
	var g: Dictionary = fd["g"]
	for i in line.length():
		var k := str(line.unicode_at(i))
		if g.has(k):
			w += float(g[k][4])
	return w


func string_width(s) -> float:
	var fd: Dictionary = fonts.get(cur_font, {})
	if fd.is_empty():
		return 0.0
	var m := 0.0
	for l in _lines(s):
		m = maxf(m, _line_w(fd, l))
	return m


func string_height(s) -> float:
	var fd: Dictionary = fonts.get(cur_font, {})
	if fd.is_empty():
		return 0.0
	return float(fd["lh"]) * _lines(s).size()


func draw_text(x, y, s) -> void:
	draw_text_transformed(x, y, s, 1.0, 1.0, 0.0)


func draw_text_transformed(x, y, s, xs, ys, ang) -> void:
	if not cur.is_valid():
		return
	var fd: Dictionary = fonts.get(cur_font, {})
	if fd.is_empty():
		return
	var tex := get_font_tex(cur_font)
	var lines := _lines(s)
	var lh := float(fd["lh"])
	var oy := 0.0
	if valign == 1:
		oy = -lh * lines.size() / 2.0
	elif valign == 2:
		oy = -lh * lines.size()
	var col := _dcol()
	var g: Dictionary = fd["g"]
	RenderingServer.canvas_item_add_set_transform(cur, Transform2D(-deg_to_rad(float(ang)), Vector2(float(xs), float(ys)), 0.0, Vector2(float(x), float(y))))
	var ly := oy
	for line in lines:
		var w := _line_w(fd, line)
		var cx := 0.0
		if halign == 1:
			cx = -roundf(w / 2.0)
		elif halign == 2:
			cx = -w
		for i in line.length():
			var k := str(line.unicode_at(i))
			if not g.has(k):
				continue
			var gl: Array = g[k]
			if gl[2] > 0 and gl[3] > 0:
				RenderingServer.canvas_item_add_texture_rect_region(cur, Rect2(cx + gl[5], ly, gl[2], gl[3]), tex.get_rid(),
					Rect2(gl[0], gl[1], gl[2], gl[3]), col)
			cx += float(gl[4])
		ly += lh
	RenderingServer.canvas_item_add_set_transform(cur, Transform2D.IDENTITY)

# =============================================================== instancias (delegan en el runner)

func instance_create(x, y, obj):
	return runner.instance_create(float(x), float(y), str(obj))


func all(obj) -> Array:
	return runner.insts_of(str(obj))


func with_iter(t) -> Array:
	if t == null:
		return []
	if t is String:
		return runner.insts_of(t).duplicate()
	if t is GMInst:
		return [t] if instance_exists(t) else []
	return []


func instance_number(obj) -> int:
	return runner.insts_of(str(obj)).size()


func instance_find(obj, i):
	var a: Array = runner.insts_of(str(obj))
	var k := int(i)
	if k < 0 or k >= a.size():
		return null
	return a[k]


func first(obj):
	var a: Array = runner.insts_of(str(obj))
	if a.is_empty():
		return null
	return a[0]


func instance_exists(o) -> bool:
	if o == null:
		return false
	if o is String:
		return not runner.insts_of(o).is_empty()
	if o is GMInst:
		return not o.destroyed and o.gm_active
	return false


func instance_nearest(x, y, obj):
	var best = null
	var bd := INF
	for o in runner.insts_of(str(obj)):
		var d: float = Vector2(o.x - float(x), o.y - float(y)).length_squared()
		if d < bd:
			bd = d
			best = o
	return best


func instance_furthest(x, y, obj):
	var best = null
	var bd := -1.0
	for o in runner.insts_of(str(obj)):
		var d: float = Vector2(o.x - float(x), o.y - float(y)).length_squared()
		if d > bd:
			bd = d
			best = o
	return best


func instance_activate_object(obj) -> void:
	runner.set_active(obj, true)


func instance_deactivate_object(obj) -> void:
	runner.set_active(obj, false)


func room_goto(r) -> void:
	runner.room_goto(str(r))


func room_goto_next() -> void:
	runner.room_goto_next()


func room_restart() -> void:
	runner.room_goto(runner.room_name)


func game_end() -> void:
	get_tree().quit()

# =============================================================== input

func update_input() -> void:
	for k in _keys_now.keys():
		_keys_prev[k] = _keys_now[k]
		_keys_now[k] = _key_down(k)


var sim_keys: Dictionary = {}   # usado sólo por el modo --autotest


func _key_down(k: int) -> bool:
	# Partida online: el teclado del juego es el input combinado de todos los jugadores (scripts/net/net.gd)
	if Net.in_game:
		return Net.key_down(k)
	if Net.lobby_open:
		return false
	if sim_keys.get(k, false):
		return true
	if k == KEY_ENTER:
		return Input.is_physical_key_pressed(KEY_ENTER) or Input.is_physical_key_pressed(KEY_KP_ENTER)
	return Input.is_physical_key_pressed(k)


func keyboard_check(k) -> bool:
	return _key_down(int(k))


func keyboard_check_pressed(k) -> bool:
	var kk := int(k)
	if Net.in_game:
		return Net.key_pressed(kk)
	if not _keys_now.has(kk):
		_keys_now[kk] = _key_down(kk)
		_keys_prev[kk] = _keys_now[kk]
		return false
	return _keys_now[kk] and not _keys_prev[kk]


func _pad(dev) -> int:
	var pads := Input.get_connected_joypads()
	var k := int(dev)
	if k < 0 or k >= pads.size():
		return -1
	return pads[k]


func gamepad_is_connected(dev) -> bool:
	if Net.in_game:
		return false
	return _pad(dev) >= 0


func gamepad_button_check(dev, btn) -> bool:
	if Net.in_game or Net.lobby_open:
		return false
	var d := _pad(dev)
	return d >= 0 and Input.is_joy_button_pressed(d, int(btn))


## Los joysticks DirectInput de GM no existen aquí: todos los mandos se tratan como gamepads (XInput)
func joystick_exists(_n) -> bool:
	return false


func joystick_direction(_n) -> int:
	return KEY_KP_5


func joystick_check_button(_n, _b) -> bool:
	return false
