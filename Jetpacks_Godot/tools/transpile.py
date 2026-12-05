"""Transpilador GML (GM:Studio 1.4) -> GDScript 4 para el port de Jetpacks."""
import xml.etree.ElementTree as ET, glob, os, sys, json, re
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from gmlparse import parse

DST = sys.argv[1] if len(sys.argv) > 1 else os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC = os.path.join(os.path.dirname(DST), "Jetpacks.gmx")

SKIP_OBJECTS = {"PlayerSelectMP", "playercursorMP", "playerselMP", "obj_controller", "brush", "object28",
                "object30", "init_obj", "signature"}
# Scripts implementados a mano en g.gd (sin self)
HAND_G = set()
# Scripts a mano en g.gd que reciben self como primer argumento
HAND_G_SELF = set()
# Scripts a mano como métodos de GMInst
HAND_SELF = set()

# ------------------------------------------------------------------ recursos
sprites = json.load(open(DST + "/data/sprites.json"))["order"]
sounds = list(json.load(open(DST + "/data/sounds.json")))
bgs = list(json.load(open(DST + "/data/backgrounds.json")))
fonts = list(json.load(open(DST + "/data/fonts.json")))
objects = sorted(os.path.basename(f).split(".")[0] for f in glob.glob(SRC + "/objects/*.object.gmx"))
rooms = ["Init", "Splash", "ControllerSC", "Credits", "Stats", "Options", "PlayerSelect", "PlayerSelectMP",
         "LevelSelect", "Intro", "Finale", "Main"]
scripts = sorted(os.path.basename(f)[:-4] for f in glob.glob(SRC + "/scripts/*.gml"))
# Ajustes puntuales sobre el código generado (comportamiento del original que GDScript no admite tal cual)
PATCHES = {
    # En GML "player_spr / 2" divide el índice del recurso (su posición en el proyecto)
    "player_sign": [('("player_spr" / float(2.0))', '(%d.0 / float(2.0))' % sprites.index("player_spr"))],
    # --- Multijugador online (extensión del port, scripts/net): hasta 4 jugadores.
    # Con 1 o 2 jugadores el comportamiento es idéntico al original; con 3 o 4 se trata como con 2.
    "game_obj": [("if ((G.eq(G.players, 2.0) and G.eq(G.maxLifes, 3.0))):",
                  "if (((float(G.players) >= 2.0) and G.eq(G.maxLifes, 3.0))):")],
    "enemy_obj": [("\t\t\tif (G.eq(G.players, 2.0)):\n", "\t\t\tif ((float(G.players) >= 2.0)):\n")],
    # El rayo de p3/p4 también debe liberar a su jugador al terminar (en el original sólo existen p1 y p2)
    "deathray": [("\t\t\t_w5.user_event(int(14.0))\n",
                  "\t\t\t_w5.user_event(int(14.0))\n"
                  "\tif ((parent == \"p3\") or (parent == \"p4\")):\n"
                  "\t\tfor _wn in G.with_iter((\"player\")):\n"
                  "\t\t\tif _wn.destroyed or not _wn.gm_active or _wn.v_name != parent:\n"
                  "\t\t\t\tcontinue\n"
                  "\t\t\t_wn.shootblock = false\n"
                  "\t\t\t_wn.movementlock = false\n"
                  "\t\t\t_wn.shooted = false\n")],
}
# Ajustes sobre scripts/s.gd (mismo criterio que PATCHES). Cada texto debe aparecer exactamente "n" veces.
S_PATCHES = [
    # Multijugador online: el input de cada jugador viene de la red (scripts/net/net.gd)
    ("\tif (me.movementlock):\n\t\treturn false\n\tif (G.ARGENTRON):\n",
     "\tif (me.movementlock):\n\t\treturn false\n\tif Net.in_game:\n\t\treturn Net.ctrl(argument0, argument1)\n"
     "\tif (G.ARGENTRON):\n", 1),
    # La fusión es entre p1 y p2: con 3 o 4 jugadores, p3 y p4 no participan
    ("\t\tif ((l_p.v_name == \"p1\")):\n\t\t\tl_p1 = l_p\n\t\telse:\n\t\t\tl_p2 = l_p\n",
     "\t\tif ((l_p.v_name == \"p1\")):\n\t\t\tl_p1 = l_p\n\t\telif ((l_p.v_name == \"p2\")):\n\t\t\tl_p2 = l_p\n", 1),
    ("\t\t\tif ((l_p.v_name == \"p1\")):\n\t\t\t\tl_p1 = l_p\n\t\t\telse:\n\t\t\t\tl_p2 = l_p\n"
     "\t\t\tif ((float(l_p.shielded) > 0.0)):\n",
     "\t\t\tif ((l_p.v_name == \"p1\")):\n\t\t\t\tl_p1 = l_p\n\t\t\telif ((l_p.v_name == \"p2\")):\n\t\t\t\tl_p2 = l_p\n"
     "\t\t\tif (((l_p.v_name == \"p1\") or (l_p.v_name == \"p2\")) and (float(l_p.shielded) > 0.0)):\n", 1),
    ("\tif (G.eq(G.players, 2.0)):\n\t\tl_c = 0.0\n", "\tif ((float(G.players) >= 2.0)):\n\t\tl_c = 0.0\n", 1),
]
# El GML trae ARGENTRON = true (build de gabinete, sin menú). En False se desactiva esa línea para tener
# el menú hogareño (con la opción Multiplayer).
ARGENTRON_BUILD = False
RESOURCES = set(sprites) | set(sounds) | set(bgs) | set(fonts) | set(objects) | set(rooms)

INST_BUILTIN = {"x", "y", "xstart", "ystart", "xprevious", "yprevious", "hspeed", "vspeed", "speed", "direction",
                "sprite_index", "image_index", "image_speed", "image_xscale", "image_yscale", "image_angle",
                "image_alpha", "image_blend", "image_number", "depth", "visible", "sprite_width",
                "sprite_height"}

GLOBAL_MAP = {
    "room_speed": "G.room_speed", "room_width": "G.disp_W", "room_height": "G.disp_H",
    "delta_time": "G.delta_time", "current_time": "G.current_time()", "pi": "PI",
    "view_xview": "G.view_xview", "view_yview": "G.view_yview", "view_wview": "G.disp_W", "view_hview": "G.disp_H",
    "view_wport": "G.disp_W", "view_hport": "G.disp_H",
    "background_hspeed": "G.bg_hspeed", "background_vspeed": "G.bg_vspeed", "background_index": "G.bg_index",
    "background_visible": "G.bg_visible", "background_alpha": "G.bg_alpha", "background_x": "G.bg_x",
    "background_y": "G.bg_y", "background_foreground": "G.bg_foreground", "background_color": "G.background_color",
    "working_directory": "\"user://\"", "bm_max": "1", "bm_normal": "0", "bm_add": "1",
    "timezone_utc": "0", "true": "true", "false": "false", "noone": "null", "all": "\"all\"",
    "fa_left": "0", "fa_center": "1", "fa_right": "2", "fa_top": "0", "fa_middle": "1", "fa_bottom": "2",
    "vk_backspace": "KEY_BACKSPACE", "vk_down": "KEY_DOWN", "vk_enter": "KEY_ENTER", "vk_escape": "KEY_ESCAPE",
    "vk_left": "KEY_LEFT", "vk_right": "KEY_RIGHT", "vk_up": "KEY_UP", "vk_space": "KEY_SPACE",
    "vk_numpad1": "KEY_KP_1", "vk_numpad2": "KEY_KP_2", "vk_numpad3": "KEY_KP_3", "vk_numpad4": "KEY_KP_4",
    "vk_numpad6": "KEY_KP_6", "vk_numpad7": "KEY_KP_7", "vk_numpad8": "KEY_KP_8", "vk_numpad9": "KEY_KP_9",
    "Rdisp_W": "G.disp_W", "Rdisp_H": "G.disp_H",
    "gp_face1": "JOY_BUTTON_A", "gp_face2": "JOY_BUTTON_B", "gp_padd": "JOY_BUTTON_DPAD_DOWN",
    "gp_padl": "JOY_BUTTON_DPAD_LEFT", "gp_padr": "JOY_BUTTON_DPAD_RIGHT", "gp_padu": "JOY_BUTTON_DPAD_UP",
}
for c in ["c_aqua", "c_black", "c_blue", "c_fuchsia", "c_gray", "c_green", "c_lime", "c_ltgray", "c_maroon",
          "c_olive", "c_orange", "c_purple", "c_red", "c_white", "c_yellow"]:
    GLOBAL_MAP[c] = "G." + c
BG_ARRAYS = {"G.bg_hspeed", "G.bg_vspeed", "G.bg_index", "G.bg_visible", "G.bg_alpha", "G.bg_x", "G.bg_y",
             "G.bg_foreground"}
VIEW_ARR = {"G.view_xview", "G.view_yview", "G.disp_W", "G.disp_H", "G.background_color"}

# Variables globales (globalvar) = todas las declaradas en g.gd
GLOBALS = set()
for line in open(DST + "/scripts/g.gd"):
    m = re.match(r"var (\w+)", line)
    if m:
        GLOBALS.add(m.group(1))
# Cada globalvar del GML tiene que estar declarada en g.gd; si falta, avisar (si no, se trataría como variable de instancia)
for _root, _d, _fs in os.walk(SRC):
    for _f in _fs:
        if _f.endswith((".gml", ".gmx")):
            for _m in re.finditer(r"globalvar([^;]*);", open(os.path.join(_root, _f), encoding="utf-8", errors="replace").read()):
                for _v in _m.group(1).split(","):
                    _v = _v.strip()
                    if _v and _v not in GLOBALS:
                        print("FALTA en g.gd globalvar", _v, "de", _f)

RESERVED = {"get", "set", "call", "free", "connect", "notification", "is_class", "get_class", "callv",
            "to_string", "create", "step", "draw", "draw_gui", "destroy_event", "user_event", "outside_view",
            "boundary_view", "animation_end", "begin_step", "instance_destroy", "instance_place",
            "place_meeting", "move_towards_point", "distance_to_object", "collision_rectangle", "draw_self",
            "has_mask", "corners", "bbox", "bbox_at", "collides_at", "if", "elif", "else", "for", "while",
            "match", "break", "continue", "pass", "return", "class", "class_name", "extends", "is", "in",
            "as", "self", "signal", "func", "static", "const", "enum", "var", "breakpoint", "preload", "await",
            "yield", "assert", "void", "PI", "TAU", "INF", "NAN", "super", "trait", "when", "namespace", "len",
            "str", "range", "print", "load", "min", "max", "abs", "floor", "round", "obj", "id", "rid",
            "gui_rid", "destroyed", "gm_active", "fog", "blend_add", "vars", "turn_towards_direction",
            "Color", "Vector2", "name", "_init", "sign", "type", "hash", "clamp", "cos", "sin", "char"}


def mname(n):
    return "v_" + n if n in RESERVED else n


def is_obj_ref(n):
    return n in objects


class Ctx:
    def __init__(s, selfx, other, typed, members, locals_, kind):
        s.selfx = selfx
        s.other = other
        s.typed = typed
        s.members = members
        s.locals = locals_
        s.kind = kind  # "obj" | "script"
        s.loops = []   # pila: "loop" | ("for", stepcode) | "switchwrap" | "with"

    def sub(s, selfx, other):
        c = Ctx(selfx, other, False, s.members, s.locals, s.kind)
        c.loops = s.loops
        return c


class Emitter:
    def __init__(s):
        s.n = 0
        s.errors = []

    def tmp(s, p):
        s.n += 1
        return f"_{p}{s.n}"

    # ---------------------------------------------------------- expresiones
    def num(s, v):
        if v.startswith("$"):
            return str(int(v[1:], 16))
        if "." in v:
            if v.endswith("."):
                v += "0"
            if v.startswith("."):
                v = "0" + v
            return v
        return v + ".0"

    def sx(s, ctx, name):
        """acceso a variable de instancia 'name' sobre self"""
        if name == "id":
            return ctx.selfx
        if name in INST_BUILTIN:
            return name if ctx.selfx == "self" else f"{ctx.selfx}.{name}"
        if ctx.selfx == "self" and ctx.typed:
            if name in ctx.members:
                return mname(name)
            return f'get("{name}")'
        return f"{ctx.selfx}.{mname(name)}"

    def ident(s, ctx, n):
        if n in ctx.locals:
            return n if n.startswith("argument") else "l_" + n
        if n == "self" or n == "id":
            return ctx.selfx
        if n == "other":
            return ctx.other
        if n == "object_index":
            return "obj" if ctx.selfx == "self" else f"{ctx.selfx}.obj"
        if n in GLOBAL_MAP:
            return GLOBAL_MAP[n]
        if n in GLOBALS:
            return "G." + n
        if n in RESOURCES:
            return f'"{n}"'
        return s.sx(ctx, n)

    def is_strlit(s, e):
        return e[0] == "str"

    def expr(s, ctx, e):
        k = e[0]
        if k == "num":
            return s.num(e[1])
        if k == "str":
            return '"' + e[1].replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n").replace("\r", "").replace("\t", "\\t") + '"'
        if k == "paren":
            return "(" + s.expr(ctx, e[1]) + ")"
        if k == "id":
            return s.ident(ctx, e[1])
        if k == "dot":
            return s.dot_read(ctx, e)
        if k == "index":
            base = s.expr(ctx, e[1])
            if base in BG_ARRAYS:
                return f"{base}[int({s.expr(ctx, e[2][0])})]"
            if base in VIEW_ARR:
                return base
            if len(e[2]) == 2:
                return f"G.aget2({base}, {s.expr(ctx, e[2][0])}, {s.expr(ctx, e[2][1])})"
            return f"G.aget({base}, {s.expr(ctx, e[2][0])})"
        if k == "un":
            op = e[1]
            a = s.expr(ctx, e[2])
            if op == "not":
                return f"(not {a})"
            if op == "~":
                return f"float(~int({a}))"
            return f"(-{a})"
        if k == "bin":
            op, l, r = e[1], e[2], e[3]
            a = s.expr(ctx, l)
            b = s.expr(ctx, r)
            if op in ("==", "!="):
                if s.is_strlit(l) or s.is_strlit(r) or a == "null" or b == "null":
                    return f"({a} {op} {b})"
                if op == "==":
                    return f"G.eq({a}, {b})"
                return f"(not G.eq({a}, {b}))"
            if op == "xor":
                return f"(bool({a}) != bool({b}))"
            if op == "div":
                return f"G.div({a}, {b})"
            if op in ("mod", "%"):
                return f"fmod({a}, {b})"
            if op in ("|", "&", "^", "<<", ">>"):
                return f"float(int({a}) {op} int({b}))"
            if op in ("and", "or"):
                return f"({a} {op} {b})"
            if op == "/":
                return f"({a} / float({b}))"
            if op in ("<", ">", "<=", ">="):
                # en GML los booleanos son números: se comparan como reales
                if l[0] != "num" and not s.is_strlit(l):
                    a = f"float({a})"
                if r[0] != "num" and not s.is_strlit(r):
                    b = f"float({b})"
            return f"({a} {op} {b})"
        if k == "call":
            return s.call(ctx, e[1], e[2])
        raise Exception("expr? %r" % (e,))

    def dot_read(s, ctx, e):
        base, name = e[1], e[2]
        if base[0] == "id":
            b = base[1]
            if b == "global":
                return GLOBAL_MAP.get(name, "G." + name)
            if b == "self" or b == "id":
                return s.sx(ctx, name)
            if is_obj_ref(b) and b not in ctx.locals:
                return f'G.first("{b}").{mname(name)}'
        bx = s.expr(ctx, base)
        if name == "id":
            return bx
        if name == "object_index":
            return f"{bx}.obj"
        return f"{bx}.{name if name in INST_BUILTIN else mname(name)}"

    def args(s, ctx, a):
        return [s.expr(ctx, x) for x in a]

    def call(s, ctx, f, a):
        A = s.args(ctx, a)
        S = ctx.selfx
        j = ", ".join
        simple = {
            "abs": "absf", "cos": "cos", "sin": "sin", "degtorad": "deg_to_rad", "floor": "floorf",
            "round": "roundf", "clamp": "clampf", "irandom": "G.irandom", "irandom_range": "G.irandom_range",
            "random": "G.random", "random_range": "G.random_range", "lengthdir_x": "G.lengthdir_x",
            "lengthdir_y": "G.lengthdir_y", "point_direction": "G.point_direction",
            "point_distance": "G.point_distance", "make_color_rgb": "G.make_color_rgb",
            "make_colour_rgb": "G.make_color_rgb", "string": "G.gm_string", "string_format": "G.string_format",
            "string_width": "G.string_width", "string_height": "G.string_height", "ord": "G.ord",
            "instance_create": "G.instance_create", "instance_exists": "G.instance_exists",
            "instance_find": "G.instance_find", "instance_number": "G.instance_number",
            "instance_nearest": "G.instance_nearest", "instance_furthest": "G.instance_furthest",
            "instance_activate_object": "G.instance_activate_object",
            "instance_deactivate_object": "G.instance_deactivate_object",
            "draw_circle": "G.draw_circle", "draw_line": "G.draw_line", "draw_line_width": "G.draw_line_width",
            "draw_rectangle": "G.draw_rectangle", "draw_set_alpha": "G.draw_set_alpha",
            "draw_set_color": "G.draw_set_color", "draw_set_colour": "G.draw_set_color",
            "draw_set_font": "G.draw_set_font", "draw_set_halign": "G.draw_set_halign",
            "draw_set_valign": "G.draw_set_valign", "draw_sprite": "G.draw_sprite",
            "draw_sprite_ext": "G.draw_sprite_ext", "draw_text": "G.draw_text",
            "draw_text_transformed": "G.draw_text_transformed", "draw_set_blend_mode": "G.draw_set_blend_mode",
            "audio_is_playing": "Snd.audio_is_playing", "audio_master_gain": "Snd.audio_master_gain",
            "audio_pause_sound": "Snd.audio_pause_sound", "audio_resume_sound": "Snd.audio_resume_sound",
            "audio_sound_gain": "Snd.audio_sound_gain", "audio_sound_get_gain": "Snd.audio_sound_get_gain",
            "audio_sound_pitch": "Snd.audio_sound_pitch", "audio_stop_all": "Snd.audio_stop_all",
            "audio_stop_sound": "Snd.audio_stop_sound", "game_end": "G.game_end", "room_goto": "G.room_goto",
            "room_goto_next": "G.room_goto_next", "room_restart": "G.room_restart",
            "keyboard_check": "G.keyboard_check", "keyboard_check_pressed": "G.keyboard_check_pressed",
            "sprite_get_width": "G.sprite_get_width", "sprite_get_height": "G.sprite_get_height",
        }
        if f in simple:
            return f"{simple[f]}({j(A)})"
        if f in ("max", "min"):
            if len(A) == 1:
                return A[0]
            return f"{f}({j('float(%s)' % x for x in A)})"
        if f == "choose":
            return f"G.choose([{j(A)}])"
        if f == "randomize":
            return "G.rng.randomize()"
        if f in ("display_get_width", "display_get_gui_width"):
            return "G.disp_W"
        if f in ("display_get_height", "display_get_gui_height"):
            return "G.disp_H"
        if f == "draw_get_color":
            return "G.draw_color"
        if f == "d3d_set_fog":
            return f"G.d3d_set_fog({A[0]}, {A[1]})"
        if f == "audio_play_sound":
            return f"Snd.play({A[0]}, {A[2]})"
        if f == "instance_destroy":
            return f"{S}.instance_destroy()"
        if f in ("instance_place", "place_meeting", "move_towards_point", "distance_to_object", "draw_self"):
            return f"{S}.{f}({j(A)})"
        if f == "collision_rectangle":
            return f"{S}.collision_rectangle({A[0]}, {A[1]}, {A[2]}, {A[3]}, {A[4]}, {A[6]})"
        if f == "event_user":
            return f"{S}.user_event(int({A[0]}))"
        if f == "ds_list_create" or f == "ds_queue_create":
            return "[]"
        if f in ("ds_list_add", "ds_queue_enqueue"):
            return f"{A[0]}.append({A[1]})"
        if f in ("ds_list_size", "ds_queue_size"):
            return f"float({A[0]}.size())"
        if f == "ds_list_find_value":
            return f"{A[0]}[int({A[1]})]"
        if f == "ds_list_shuffle":
            return f"G.shuffle({A[0]})"
        if f in ("ds_list_destroy", "date_set_timezone", "application_surface_enable", "shader_reset",
                 "surface_resize"):
            return "G.noop()"
        if f == "ds_queue_dequeue":
            return f"{A[0]}.pop_front()"
        if f == "ds_queue_head":
            return f"{A[0]}[0]"
        if f in HAND_G:
            return f"G.{f}({j(A)})"
        if f in HAND_G_SELF:
            return f"G.{f}({j([S] + A)})"
        if f in HAND_SELF:
            return f"{S}.{f}({j(A)})"
        if f in scripts:
            return f"S.{f}({j([S] + A)})"
        s.errors.append("builtin en G: " + f)
        return f"G.{f}({j(A)})"

    # ---------------------------------------------------------- asignación
    def assign(s, ctx, tgt, op, val, ind):
        v = s.expr(ctx, val)
        pad = "\t" * ind
        k = tgt[0]
        # escritura a todas las instancias de un objeto: obj.var = ...
        if k == "dot" and tgt[1][0] == "id" and is_obj_ref(tgt[1][1]) and tgt[1][1] not in ctx.locals:
            t = s.tmp("o")
            name = tgt[2]
            nm = name if name in INST_BUILTIN else mname(name)
            return [f'{pad}for {t} in G.all("{tgt[1][1]}"):', f"{pad}\t{s.opassign(f'{t}.{nm}', op, v)}"]
        if k == "index":
            base = s.expr(ctx, tgt[1])
            if base in BG_ARRAYS:
                return [pad + s.opassign(f"{base}[int({s.expr(ctx, tgt[2][0])})]", op, v)]
            if base in VIEW_ARR:
                return [pad + s.opassign(base, op, v)]
            if len(tgt[2]) == 2:
                i, j2 = s.expr(ctx, tgt[2][0]), s.expr(ctx, tgt[2][1])
                if op != "=":
                    v = s.binop(op, f"G.aget2({base}, {i}, {j2})", v)
                return [f"{pad}{s.lval(base)} = G.aset2({base}, {i}, {j2}, {v})"]
            i = s.expr(ctx, tgt[2][0])
            if op != "=":
                v = s.binop(op, f"G.aget({base}, {i})", v)
            return [f"{pad}{s.lval(base)} = G.aset({base}, {i}, {v})"]
        lv = s.expr(ctx, tgt)
        if lv.startswith('get("'):
            name = lv[5:-2]
            if op != "=":
                v = s.binop(op, lv, v)
            return [f'{pad}set("{name}", {v})']
        if lv.startswith('G.first("'):
            # escritura sobre obj.var ya manejada; aquí sería anidada (a.b.c)
            pass
        return [pad + s.opassign(lv, op, v)]

    def lval(s, base):
        if base.startswith('get("'):
            raise Exception("array sobre var dinamica " + base)
        return base

    def binop(s, op, a, b):
        o = op[0]
        if o in "|&^":
            return f"float(int({a}) {o} int({b}))"
        if o == "/":
            return f"({a} / float({b}))"
        return f"({a} {o} {b})"

    def opassign(s, lv, op, v):
        if op == "=":
            return f"{lv} = {v}"
        if op in ("+=", "-=", "*="):
            return f"{lv} {op} {v}"
        return f"{lv} = {s.binop(op, lv, v)}"

    # ---------------------------------------------------------- sentencias
    def block(s, ctx, b, ind):
        out = []
        for st in b[1]:
            out += s.stmt(ctx, st, ind)
        if not out:
            out = ["\t" * ind + "pass"]
        return out

    def body(s, ctx, st, ind):
        if st is None:
            return ["\t" * ind + "pass"]
        if st[0] != "block":
            st = ("block", [st])
        return s.block(ctx, st, ind)

    def cond(s, ctx, e):
        return s.expr(ctx, e)

    def stmt(s, ctx, st, ind):
        pad = "\t" * ind
        k = st[0]
        if k == "block":
            return s.block(ctx, st, ind)
        if k == "var":
            out = []
            for name, val in st[1]:
                ctx.locals.add(name)
                if val is not None:
                    out.append(f"{pad}l_{name} = {s.expr(ctx, val)}")
            return out
        if k == "globalvar":
            return []
        if k == "assign":
            return s.assign(ctx, st[1], st[2], st[3], ind)
        if k == "expr":
            return [pad + s.expr(ctx, st[1])]
        if k == "if":
            out = [f"{pad}if {s.cond(ctx, st[1])}:"] + s.body(ctx, st[2], ind + 1)
            el = st[3]
            while el is not None:
                if el[0] == "block" and len(el[1]) == 1 and el[1][0][0] == "if":
                    el = el[1][0]
                if el[0] == "if":
                    out += [f"{pad}elif {s.cond(ctx, el[1])}:"] + s.body(ctx, el[2], ind + 1)
                    el = el[3]
                else:
                    out += [f"{pad}else:"] + s.body(ctx, el, ind + 1)
                    el = None
            return out
        if k == "while":
            ctx.loops.append("loop")
            out = [f"{pad}while {s.cond(ctx, st[1])}:"] + s.body(ctx, st[2], ind + 1)
            ctx.loops.pop()
            return out
        if k == "do":
            ctx.loops.append("loop")
            out = [f"{pad}while true:"] + s.body(ctx, st[1], ind + 1)
            out += [f"{pad}\tif {s.cond(ctx, st[2])}:", f"{pad}\t\tbreak"]
            ctx.loops.pop()
            return out
        if k == "repeat":
            t = s.tmp("r")
            ctx.loops.append("loop")
            out = [f"{pad}for {t} in range(int({s.expr(ctx, st[1])})):"] + s.body(ctx, st[2], ind + 1)
            ctx.loops.pop()
            return out
        if k == "for":
            out = []
            if st[1] is not None:
                out += s.stmt(ctx, st[1], ind)
            stepc = s.stmt(ctx, st[3], 0) if st[3] is not None else []
            ctx.loops.append(("for", stepc))
            out += [f"{pad}while {s.cond(ctx, st[2])}:"] + s.body(ctx, st[4], ind + 1)
            out += ["\t" * (ind + 1) + l for l in stepc]
            ctx.loops.pop()
            return out
        if k == "with":
            t = s.tmp("w")
            tgt = st[1]
            if tgt[0] == "id" and tgt[1] == "other":
                tx = ctx.other
            else:
                tx = s.expr(ctx, tgt)
            sub = ctx.sub(t, ctx.selfx)
            ctx.loops.append("with")
            out = [f"{pad}for {t} in G.with_iter({tx}):", f"{pad}\tif {t}.destroyed or not {t}.gm_active:",
                   f"{pad}\t\tcontinue"] + s.body(sub, st[2], ind + 1)
            ctx.loops.pop()
            return out
        if k == "break":
            top = ctx.loops[-1] if ctx.loops else None
            if top == "switch":
                return [f"{pad}pass # break"]
            return [pad + "break"]
        if k == "continue":
            i = len(ctx.loops) - 1
            while i >= 0 and ctx.loops[i] in ("switch",):
                i -= 1
            top = ctx.loops[i] if i >= 0 else None
            if any(l == "switchwrap" for l in ctx.loops[i + 1:]):
                s.errors.append("continue dentro de switch envuelto")
            if isinstance(top, tuple):
                return ["\t" * ind + l for l in top[1]] + [pad + "continue"]
            return [pad + "continue"]
        if k == "exit":
            return [pad + "return"]
        if k == "return":
            if st[1] is None:
                return [pad + "return"]
            return [pad + "return " + s.expr(ctx, st[1])]
        if k == "switch":
            return s.switch(ctx, st, ind)
        raise Exception("stmt? %r" % (st,))

    def _has_inner_break(s, stmts):
        """break que no está como última sentencia (fuera de loops anidados)"""
        def walk(n, top):
            if isinstance(n, tuple):
                if n and n[0] == "break":
                    return not top
                if n and n[0] in ("while", "do", "repeat", "for", "with", "switch"):
                    return False
                if n and n[0] == "block":
                    return any(walk(c, False) for c in n[1])
                if n and n[0] == "if":
                    return walk(n[2], False) or walk(n[3], False)
                return False
            return False
        for i, st in enumerate(stmts):
            if st[0] == "break" and i == len(stmts) - 1:
                continue
            if walk(st, False):
                return True
        return False

    def switch(s, ctx, st, ind):
        pad = "\t" * ind
        sv = s.tmp("sw")
        out = [f"{pad}var {sv} = {s.expr(ctx, st[1])}"]
        cases = st[2]
        # agrupar etiquetas vacías consecutivas
        groups = []
        labels = []
        for ce, body in cases:
            labels.append(ce)
            if body:
                groups.append((labels, body))
                labels = []
        if labels:
            groups.append((labels, []))

        def term(b):
            return b and b[-1][0] in ("break", "exit", "return")
        clean = all(term(b) or gi == len(groups) - 1 for gi, (l, b) in enumerate(groups)) and \
            not any(s._has_inner_break(b) for l, b in groups)

        def test(lbls):
            parts = []
            for l in lbls:
                if l == "default":
                    continue
                e = s.expr(ctx, l)
                if l[0] == "str":
                    parts.append(f"(typeof({sv}) == TYPE_STRING and {sv} == {e})")
                else:
                    parts.append(f"G.eq({sv}, {e})")
            return " or ".join(parts) if parts else "false"

        if clean:
            first = True
            default = None
            ctx.loops.append("switch")
            for lbls, body in groups:
                if "default" in lbls:
                    default = (lbls, body)
                    if len(lbls) == 1:
                        continue
                b = body[:-1] if body and body[-1][0] == "break" else body
                kw = "if" if first else "elif"
                out += [f"{pad}{kw} {test(lbls)}:"] + (s.block(ctx, ("block", b), ind + 1))
                first = False
            if default is not None:
                b = default[1][:-1] if default[1] and default[1][-1][0] == "break" else default[1]
                if first:
                    out += [f"{pad}if true:"]
                else:
                    out += [f"{pad}else:"]
                out += s.block(ctx, ("block", b), ind + 1)
            ctx.loops.pop()
            return out
        # versión general con fallthrough
        ci = s.tmp("ci")
        out.append(f"{pad}var {ci} = -1")
        first = True
        defidx = -1
        for gi, (lbls, body) in enumerate(groups):
            if "default" in lbls:
                defidx = gi
            t = test(lbls)
            if t != "false":
                out += [f"{pad}{'if' if first else 'elif'} {t}:", f"{pad}\t{ci} = {gi}"]
                first = False
        if defidx >= 0:
            if first:
                out.append(f"{pad}{ci} = {defidx}")
            else:
                out += [f"{pad}else:", f"{pad}\t{ci} = {defidx}"]
        out.append(f"{pad}while {ci} >= 0:")
        ctx.loops.append("switchwrap")
        for gi, (lbls, body) in enumerate(groups):
            out += [f"{pad}\tif {ci} <= {gi}:"] + s.block(ctx, ("block", body), ind + 2)
        ctx.loops.pop()
        out.append(f"{pad}\tbreak")
        return out


# ------------------------------------------------------------------ análisis de variables
def collect_locals(ast):
    names = []

    def walk(n):
        if isinstance(n, tuple):
            if n and n[0] == "var":
                for nm, _ in n[1]:
                    if nm not in names:
                        names.append(nm)
            for c in n:
                walk(c)
        elif isinstance(n, list):
            for c in n:
                walk(c)
    walk(ast)
    return names


def collect_writes(ast, locals_, target_writes, my_obj):
    """devuelve set de vars de instancia escritas sobre self; registra escrituras sobre otros objetos"""
    mine = set()

    def tgt_name(t, in_with):
        if t[0] == "index":
            t = t[1]
        if t[0] == "id":
            n = t[1]
            if n in locals_ or n in GLOBALS or n in GLOBAL_MAP or n in INST_BUILTIN or n in RESOURCES:
                return None
            if n.startswith("argument"):
                return None
            return ("self", n)
        if t[0] == "dot" and t[1][0] == "id":
            b = t[1][1]
            if b == "self":
                return ("self", t[2])
            if b in objects:
                return (b, t[2])
        return None

    def walk(n, with_obj):
        if isinstance(n, tuple):
            if n and n[0] == "assign":
                r = tgt_name(n[1], with_obj)
                if r:
                    o, nm = r
                    if nm not in INST_BUILTIN:
                        if o == "self":
                            if with_obj is None:
                                mine.add(nm)
                            elif with_obj != "?":
                                target_writes.setdefault(with_obj, set()).add(nm)
                        else:
                            target_writes.setdefault(o, set()).add(nm)
            if n and n[0] == "with":
                t = n[1]
                wo = t[1] if t[0] == "id" and t[1] in objects else "?"
                walk(n[2], wo)
                return
            for c in n:
                walk(c, with_obj)
        elif isinstance(n, list):
            for c in n:
                walk(c, with_obj)
    walk(ast, None)
    return mine


# ------------------------------------------------------------------ objetos
EVMAP = {("0", "0"): "create", ("1", "0"): "destroy_event", ("3", "0"): "step", ("3", "1"): "begin_step",
         ("7", "7"): "animation_end", ("7", "40"): "outside_view", ("7", "50"): "boundary_view",
         ("8", "0"): "draw", ("8", "64"): "draw_gui"}


def load_object(name):
    t = ET.parse(f"{SRC}/objects/{name}.object.gmx").getroot()
    evs = []
    for ev in t.find("events"):
        et, en = ev.get("eventtype"), ev.get("enumb")
        code = ""
        for a in ev.findall("action"):
            if a.findtext("id") == "603":
                for arg in a.iter("string"):
                    code += (arg.text or "") + "\n"
        evs.append(((et, en), code))
    return {
        "sprite": t.findtext("spriteName"), "depth": t.findtext("depth"), "visible": t.findtext("visible"),
        "events": evs,
    }


def emit_function(em, fname, ast, members, typed=True, kind="obj", params=None):
    locs = collect_locals(ast)
    # En GM:S 1.4 "var" vale para todo el script o evento: un nombre declarado con var en cualquier
    # parte es local también antes de la declaración. Por ejemplo, en doMExplosion_MEGA el "e" del for
    # externo es el mismo local que después recibe el id de la instancia, así que ese for da una sola vuelta.
    lset = set(locs)
    if params:
        lset |= set(params)
    ctx = Ctx("self" if kind == "obj" else "me", "null", typed, members, lset, kind)
    if kind == "script":
        ctx.other = "null"
    body = em.block(ctx, ast, 1)
    hdr = [f"func {fname}({', '.join(params or [])}):"]
    decl = [f"\tvar l_{n} = null" for n in locs]
    return hdr + decl + body


def main():
    em = Emitter()
    os.makedirs(DST + "/scripts/objects", exist_ok=True)
    asts = {}
    target_writes = {}
    objdata = {}
    for o in objects:
        if o in SKIP_OBJECTS:
            continue
        d = load_object(o)
        objdata[o] = d
        for key, code in d["events"]:
            try:
                ast = parse(code)
            except SyntaxError as e:
                print("PARSE", o, key, e)
                raise
            asts[(o, key)] = ast
    members = {o: set() for o in objdata}
    for (o, key), ast in asts.items():
        locs = set(collect_locals(ast))
        members[o] |= collect_writes(ast, locs, target_writes, o)
    # scripts: escrituras a objetos concretos (with obj / obj.var)
    sasts = {}
    for sc in scripts:
        if sc in HAND_G or sc in HAND_G_SELF or sc in HAND_SELF:
            continue
        try:
            sasts[sc] = parse(open(f"{SRC}/scripts/{sc}.gml").read())
        except SyntaxError as e:
            print("SKIP script", sc, e)
            continue
        collect_writes(sasts[sc], set(collect_locals(sasts[sc])), target_writes, None)
    for o, names in target_writes.items():
        if o in members:
            members[o] |= names
    # --- emitir objetos
    for o, d in objdata.items():
        lines = ["extends GMInst", f"## Objeto GML: {o}", ""]
        mem = sorted(members[o])
        for n in mem:
            lines.append(f"var {mname(n)} = null")
        lines += ["", "", "func _init() -> void:", f'\tobj = "{o}"']
        spr = d["sprite"]
        lines.append(f'\tsprite_index = "{spr}"' if spr and spr != "<undefined>" else '\tsprite_index = ""')
        lines.append(f"\tdepth = {float(d['depth'])}")
        lines.append(f"\tvisible = {'true' if d['visible'] == '-1' else 'false'}")
        keys = [k for k, _ in d["events"]]
        if ("7", "40") in keys:
            lines.append("\thas_outside = true")
        if ("7", "50") in keys:
            lines.append("\thas_boundary = true")
        if ("8", "64") in keys:
            lines.append("\thas_gui = true")
        users = []
        for key, code in d["events"]:
            ast = asts[(o, key)]
            if key in EVMAP:
                fname = EVMAP[key]
            elif key[0] == "7" and 10 <= int(key[1]) <= 25:
                fname = f"_ev_user{int(key[1]) - 10}"
                users.append(int(key[1]) - 10)
            else:
                print("EVENTO NO SOPORTADO", o, key)
                continue
            lines += ["", ""] + emit_function(em, fname, ast, members[o])
        if users:
            lines += ["", "", "func user_event(n: int):", "\tmatch n:"]
            for u in sorted(users):
                lines += [f"\t\t{u}:", f"\t\t\t_ev_user{u}()"]
        txt = "\n".join(lines) + "\n"
        for old, new in PATCHES.get(o, []):
            assert old in txt, (o, old)
            txt = txt.replace(old, new)
        open(f"{DST}/scripts/objects/{o}.gd", "w").write(txt)
    # --- emitir scripts
    out = ["extends Node", "## Scripts GML transpilados. 'me' es la instancia que llama (self en GML).", ""]
    for sc, ast in sasts.items():
        nargs = -1

        def walk(n):
            nonlocal nargs
            if isinstance(n, tuple):
                if n and n[0] == "id" and re.fullmatch(r"argument\d+", n[1]):
                    nargs = max(nargs, int(n[1][8:]))
                for c in n:
                    walk(c)
            elif isinstance(n, list):
                for c in n:
                    walk(c)
        walk(ast)
        params = ["me"] + [f"argument{i} = null" for i in range(max(nargs + 1, 10))]
        pl = ["me"] + [f"argument{i}" for i in range(nargs + 1)]
        f = emit_function(em, sc, ast, set(), typed=False, kind="script", params=pl)
        f[0] = f"func {sc}({', '.join(params)}):"
        out += ["", ""] + f
    # --- código de rooms
    roomdata = {}
    for r in rooms:
        t = ET.parse(f"{SRC}/rooms/{r}.room.gmx").getroot()
        code = t.findtext("code") or ""
        if r == "Init":
            # El original fuerza GODMODE = true (resto de una build de desarrollo). Se respeta sólo el
            # parámetro -god_mode_jupitronic, como el propio código original preveía.
            # (Versiones posteriores del proyecto ya lo traen comentado.)
            code = code.replace("}\n\nGODMODE = true;", "}\n\n// GODMODE = true; (desactivado en el port)")
            if not ARGENTRON_BUILD:
                assert "\nARGENTRON = true;" in code
                code = code.replace("\nARGENTRON = true;", "\n// ARGENTRON = true; (ver ARGENTRON_BUILD)")
        ast = parse(code)
        rd = {"colour": int(t.findtext("colour")), "showcolour": t.findtext("showcolour") == "-1", "bgs": [], "inst": []}
        for b in t.find("backgrounds"):
            rd["bgs"].append({"visible": b.get("visible") == "-1", "name": b.get("name") or "",
                              "x": float(b.get("x")), "y": float(b.get("y")), "htiled": b.get("htiled") == "-1",
                              "vtiled": b.get("vtiled") == "-1", "hspeed": float(b.get("hspeed")),
                              "vspeed": float(b.get("vspeed")), "foreground": b.get("foreground") == "-1"})
        for i in t.find("instances"):
            rd["inst"].append({"obj": i.get("objName"), "x": float(i.get("x")), "y": float(i.get("y")),
                               "sx": float(i.get("scaleX")), "sy": float(i.get("scaleY")),
                               "rot": float(i.get("rotation")), "colour": int(i.get("colour"))})
        roomdata[r] = rd
        f = emit_function(em, "room_code_" + r, ast, set(), typed=False, kind="script", params=["me"])
        out += ["", ""] + f
    json.dump({"order": rooms, "rooms": roomdata}, open(DST + "/data/rooms.json", "w"), indent=0)
    txt = "\n".join(out) + "\n"
    # doMExplosion y doMExplosion_MEGA: el "e" del for externo termina valiendo una instancia (en GM, su id
    # numérico >= 100001), así que "e += 1" usa el id y el for externo termina tras la primera vuelta.
    assert txt.count("\t\tl_e += 1.0\n") == 2
    txt = txt.replace("\t\tl_e += 1.0\n", "\t\tl_e = G.inst_num(l_e) + 1.0\n")
    for old, new, n in S_PATCHES:
        assert txt.count(old) == n, (old, txt.count(old))
        txt = txt.replace(old, new)
    open(f"{DST}/scripts/s.gd", "w").write(txt)
    for e in sorted(set(em.errors)):
        print("ERROR", e)
    json.dump({o: {"sprite": d["sprite"]} for o, d in objdata.items()}, open(DST + "/data/objects.json", "w"))
    print("objetos:", len(objdata), "scripts:", len(sasts))


main()
