extends Node2D
## Capa de avisos del multijugador: nombre de cada jugador sobre su nave, "esperando a..." cuando la
## partida está frenada por la red, y mensajes cortos (desconexiones, desync).
## Sólo dibuja: no toca el estado del juego.

const COLS := [Color(1, 1, 1), Color(1.0, 0.63, 0.25), Color(0.3, 1, 1), Color(0.4, 1, 0.4)]


func _process(_delta: float) -> void:
	queue_redraw()


func _draw() -> void:
	var font := G.gui_font("time_timer")   # la misma fuente que los textos del juego
	if Net.in_game and G.runner != null:
		var ps: Array = G.runner.insts_of("player")
		for p in ps:
			var i := int(p.playernum) - 1
			if not p.visible or i < 0 or i >= Net.names.size():
				continue
			var txt: String = Net.names[i]
			if i == Net.my_slot:
				txt = "> " + txt + " <"
			var top: float = p.bbox().position.y if p.has_mask() else p.y - 40.0
			var pos := Vector2(p.x - G.view_xview, top - G.view_yview - 26.0)
			_text(font, txt, pos, COLS[i % 4], HORIZONTAL_ALIGNMENT_CENTER, 20)
		if Net.stalled():
			_banner(font, "Waiting for %s..." % Net.waiting_for(), 384.0, Color(1, 1, 0))
		if Net.desync:
			_text(font, "OUT OF SYNC", Vector2(1356, 30), Color(1, 0.3, 0.3), HORIZONTAL_ALIGNMENT_RIGHT, 24)
	if Net._toast_time > 0.0:
		_banner(font, Net._toast, 120.0, Color(1, 1, 1, clampf(Net._toast_time, 0.0, 1.0)))


func _banner(font: Font, txt: String, y: float, col: Color) -> void:
	var w := font.get_string_size(txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 32).x
	draw_rect(Rect2(683 - w / 2.0 - 20, y - 38, w + 40, 50), Color(0, 0, 0, 0.6 * col.a))
	draw_string(font, Vector2(683 - w / 2.0, y), txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 32, col)


## Texto con sombra (las fuentes bitmap de GM no admiten contorno)
func _text(font: Font, txt: String, pos: Vector2, col: Color, align: int, fs: int) -> void:
	var w := font.get_string_size(txt, HORIZONTAL_ALIGNMENT_LEFT, -1, fs).x
	var x := pos.x
	if align == HORIZONTAL_ALIGNMENT_RIGHT:
		x -= w
	elif align == HORIZONTAL_ALIGNMENT_CENTER:
		x -= w / 2.0
	for o in [Vector2(2, 2), Vector2(-1, -1), Vector2(2, -1), Vector2(-1, 2)]:
		draw_string(font, Vector2(x, pos.y) + o, txt, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, Color(0, 0, 0, 0.85 * col.a))
	draw_string(font, Vector2(x, pos.y), txt, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, col)
