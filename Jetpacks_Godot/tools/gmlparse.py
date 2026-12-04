"""Tokenizer + parser de GML (GameMaker Studio 1.x) -> AST de tuplas."""
import re

KEYWORDS = {"if", "else", "while", "do", "until", "for", "repeat", "switch", "case", "default",
            "break", "continue", "exit", "return", "with", "var", "globalvar", "and", "or", "not",
            "xor", "div", "mod", "begin", "end", "then"}

TOK_RE = re.compile(r"""
 (?P<ws>[ \t\r\n]+)
|(?P<lc>//[^\n]*)
|(?P<bc>/\*.*?\*/)
|(?P<num>\$[0-9A-Fa-f]+|\d+\.\d*|\.\d+|\d+)
|(?P<str>"[^"]*"|'[^']*')
|(?P<id>[A-Za-z_][A-Za-z0-9_]*)
|(?P<op>\+\+|--|\+=|-=|\*=|/=|\|=|&=|\^=|==|!=|<>|<=|>=|&&|\|\||\^\^|<<|>>|:=|[-+*/%<>=!&|^~(){}\[\],;.:?])
""", re.S | re.X)


class Tok:
    __slots__ = ("k", "v", "line")

    def __init__(s, k, v, line):
        s.k, s.v, s.line = k, v, line

    def __repr__(s):
        return f"{s.k}:{s.v}"


def tokenize(src):
    toks = []
    pos = 0
    line = 1
    while pos < len(src):
        m = TOK_RE.match(src, pos)
        if not m:
            raise SyntaxError(f"char inesperado {src[pos]!r} linea {line}")
        k = m.lastgroup
        v = m.group(k)
        if k in ("ws", "lc", "bc"):
            pass
        elif k == "id" and v in KEYWORDS:
            toks.append(Tok("kw", v, line))
        else:
            toks.append(Tok(k, v, line))
        line += v.count("\n")
        pos = m.end()
    toks.append(Tok("eof", "", line))
    return toks


class Parser:
    def __init__(s, src):
        s.t = tokenize(src)
        s.i = 0

    def peek(s, o=0):
        return s.t[s.i + o]

    def nxt(s):
        t = s.t[s.i]
        s.i += 1
        return t

    def at(s, v, k=None):
        t = s.peek()
        return t.v == v and (k is None or t.k == k) and t.k != "str"

    def eat(s, v):
        if s.at(v):
            s.i += 1
            return True
        return False

    def expect(s, v):
        t = s.nxt()
        if t.v != v or t.k == "str":
            raise SyntaxError(f"esperaba {v!r} y vino {t.v!r} linea {t.line}")
        return t

    def program(s):
        out = []
        while s.peek().k != "eof":
            st = s.statement()
            if st is not None:
                out.append(st)
        return ("block", out)

    def block_or_stmt(s):
        st = s.statement()
        if st is None:
            return ("block", [])
        if st[0] != "block":
            return ("block", [st])
        return st

    def statement(s):
        t = s.peek()
        if t.v == ";" and t.k == "op":
            s.i += 1
            return None
        if t.v in ("{", "begin") and t.k in ("op", "kw"):
            s.i += 1
            body = []
            while not (s.at("}") or s.at("end", "kw")):
                st = s.statement()
                if st is not None:
                    body.append(st)
            s.i += 1
            return ("block", body)
        if t.k == "kw":
            v = t.v
            if v == "var" or v == "globalvar":
                s.i += 1
                decls = []
                while True:
                    name = s.nxt().v
                    val = None
                    if s.at("=") or s.at(":="):
                        s.i += 1
                        val = s.expr()
                    decls.append((name, val))
                    if not s.eat(","):
                        break
                s.eat(";")
                return ("var", decls) if v == "var" else ("globalvar", decls)
            if v == "if":
                s.i += 1
                c = s.expr()
                s.eat("then")
                th = s.block_or_stmt()
                el = None
                while s.at(";"):
                    s.i += 1
                if s.at("else", "kw"):
                    s.i += 1
                    el = s.block_or_stmt()
                return ("if", c, th, el)
            if v == "while":
                s.i += 1
                c = s.expr()
                s.eat("do")
                return ("while", c, s.block_or_stmt())
            if v == "do":
                s.i += 1
                body = s.block_or_stmt()
                s.expect("until")
                c = s.expr()
                s.eat(";")
                return ("do", body, c)
            if v == "repeat":
                s.i += 1
                c = s.expr()
                return ("repeat", c, s.block_or_stmt())
            if v == "for":
                s.i += 1
                s.expect("(")
                init = s.statement() if not s.at(";") else None
                if init is None or s.t[s.i - 1].v != ";":
                    s.eat(";")
                cond = s.expr() if not s.at(";") else ("num", "1")
                s.expect(";")
                step = s.simple_stmt() if not s.at(")") else None
                s.expect(")")
                return ("for", init, cond, step, s.block_or_stmt())
            if v == "with":
                s.i += 1
                tgt = s.expr()
                return ("with", tgt, s.block_or_stmt())
            if v == "switch":
                s.i += 1
                e = s.expr()
                s.expect("{")
                cases = []
                while not s.at("}"):
                    if s.at("case", "kw"):
                        s.i += 1
                        ce = s.expr()
                        s.expect(":")
                        cases.append([ce, []])
                    elif s.at("default", "kw"):
                        s.i += 1
                        s.expect(":")
                        cases.append(["default", []])
                    else:
                        st = s.statement()
                        if st is not None:
                            cases[-1][1].append(st)
                s.expect("}")
                return ("switch", e, cases)
            if v == "break":
                s.i += 1; s.eat(";"); return ("break",)
            if v == "continue":
                s.i += 1; s.eat(";"); return ("continue",)
            if v == "exit":
                s.i += 1; s.eat(";"); return ("exit",)
            if v == "return":
                s.i += 1
                if s.at(";") or s.at("}"):
                    s.eat(";")
                    return ("return", None)
                e = s.expr()
                s.eat(";")
                return ("return", e)
        st = s.simple_stmt()
        s.eat(";")
        return st

    def simple_stmt(s):
        if s.at("++") or s.at("--"):
            op = s.nxt().v
            tgt = s.postfix()
            return ("assign", tgt, "+=" if op == "++" else "-=", ("num", "1"))
        e = s.postfix()
        t = s.peek()
        if t.k == "op" and t.v in ("=", ":=", "+=", "-=", "*=", "/=", "|=", "&=", "^="):
            s.i += 1
            val = s.expr()
            op = "=" if t.v == ":=" else t.v
            return ("assign", e, op, val)
        if t.k == "op" and t.v in ("++", "--"):
            s.i += 1
            return ("assign", e, "+=" if t.v == "++" else "-=", ("num", "1"))
        if e[0] != "call":
            raise SyntaxError(f"sentencia rara {e} linea {t.line}")
        return ("expr", e)

    # ---------------- expresiones
    BIN = [
        {"||", "or"}, {"&&", "and"}, {"^^", "xor"},
        {"==", "!=", "<>", "=", "<", "<=", ">", ">="},
        {"|"}, {"&"}, {"^"}, {"<<", ">>"},
        {"+", "-"}, {"*", "/", "div", "mod", "%"},
    ]

    def expr(s, lvl=0):
        if lvl == len(s.BIN):
            return s.unary()
        l = s.expr(lvl + 1)
        while True:
            t = s.peek()
            if t.k in ("op", "kw") and t.v in s.BIN[lvl]:
                s.i += 1
                r = s.expr(lvl + 1)
                op = t.v
                op = {"||": "or", "&&": "and", "^^": "xor", "=": "==", "<>": "!="}.get(op, op)
                l = ("bin", op, l, r)
            else:
                return l

    def unary(s):
        t = s.peek()
        if t.k in ("op", "kw") and t.v in ("!", "not", "-", "+", "~"):
            s.i += 1
            e = s.unary()
            op = {"!": "not"}.get(t.v, t.v)
            if op == "+":
                return e
            return ("un", op, e)
        if t.k == "op" and t.v in ("++", "--"):
            raise SyntaxError("++ prefijo en expresion linea %d" % t.line)
        return s.postfix()

    def postfix(s):
        e = s.primary()
        while True:
            if s.at("."):
                s.i += 1
                name = s.nxt().v
                e = ("dot", e, name)
            elif s.at("["):
                s.i += 1
                s.eat("@")
                idx = [s.expr()]
                while s.eat(","):
                    idx.append(s.expr())
                s.expect("]")
                e = ("index", e, idx)
            else:
                return e

    def primary(s):
        t = s.nxt()
        if t.k == "num":
            return ("num", t.v)
        if t.k == "str":
            return ("str", t.v[1:-1])
        if t.k == "op" and t.v == "(":
            e = s.expr()
            s.expect(")")
            return ("paren", e)
        if t.k == "id":
            if s.at("("):
                s.i += 1
                args = []
                if not s.at(")"):
                    args.append(s.expr())
                    while s.eat(","):
                        args.append(s.expr())
                s.expect(")")
                return ("call", t.v, args)
            return ("id", t.v)
        raise SyntaxError(f"token inesperado {t.v!r} linea {t.line}")


def parse(src):
    return Parser(src).program()
