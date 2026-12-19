"""Run dsp/cmlkrusher.genexpr outside Max, for tests.

Translates the small subset of GenExpr the file uses into Python: function
definitions, Param and History declarations, if / else if / else blocks,
multiple assignment and the gen operators listed in OPERATORS. It is not a
general GenExpr implementation; it exists so the codebox can be checked
against the C++ reference without opening Max.
"""

import math
import re

OPERATORS = """
def abs_(x): return abs(x)
def sign(x): return (x > 0) - (x < 0)
def clamp(x, lo, hi): return min(max(x, lo), hi)
def fixdenorm(x): return 0.0 if x != 0.0 and abs(x) < 2.2250738585072014e-308 else x
log10 = math.log10
floor = math.floor
pow_ = math.pow
cos = math.cos
sin = math.sin
twopi = 2.0 * math.pi
pi = math.pi
"""


def _translate_line(line):
    line = line.split("//", 1)[0].rstrip()
    if not line.strip():
        return None
    line = line.replace("&&", " and ").replace("||", " or ")
    line = re.sub(r"!(?!=)", " not ", line)
    line = re.sub(r"\babs\(", "abs_(", line)
    line = re.sub(r"\bpow\(", "pow_(", line)
    line = line.rstrip(";")
    return line


def translate(source):
    """Return (python_source, params, histories)."""
    params, histories = {}, {}
    out = ["import math", OPERATORS]
    body = []
    indent = 0
    in_function = False

    def emit(target, text):
        target.append("    " * indent + text)

    for raw in source.splitlines():
        line = _translate_line(raw)
        if line is None:
            continue
        stripped = line.strip()

        declaration = re.match(r"(Param|History)\s+(\w+)\(([^,)]*)", stripped)
        if declaration:
            kind, name, default = declaration.groups()
            (params if kind == "Param" else histories)[name] = float(default)
            continue

        function = re.match(r"(\w+)\(([^)]*)\)\s*\{$", stripped)
        if function and indent == 0 and function.group(1) not in ("if",):
            out.append(f"def {function.group(1)}({function.group(2)}):")
            in_function = True
            indent = 1
            continue

        target = out if in_function else body
        if stripped == "}":
            indent -= 1
            if in_function and indent == 0:
                in_function = False
            continue
        closing_else = re.match(r"\}\s*else\s*if\s*\((.*)\)\s*\{$", stripped)
        if closing_else:
            indent -= 1
            emit(target, f"elif {closing_else.group(1)}:")
            indent += 1
            continue
        if re.match(r"\}\s*else\s*\{$", stripped):
            indent -= 1
            emit(target, "else:")
            indent += 1
            continue
        opening_if = re.match(r"if\s*\((.*)\)\s*\{$", stripped)
        if opening_if:
            emit(target, f"if {opening_if.group(1)}:")
            indent += 1
            continue
        emit(target, stripped)

    names = list(params) + list(histories)
    out.append("def tick(in1, in2, samplerate, state):")
    out.append("    " + "; ".join(f"{n} = state['{n}']" for n in names))
    out.extend("    " + line for line in body)
    out.append("    " + "; ".join(f"state['{n}'] = {n}" for n in histories))
    out.append("    return out1, out2")
    return "\n".join(out), params, histories


class GenExprProcessor:
    def __init__(self, path, samplerate):
        source, params, histories = translate(open(path).read())
        namespace = {"math": math}
        exec(compile(source, path + " (translated)", "exec"), namespace)
        self._tick = namespace["tick"]
        self.samplerate = samplerate
        self.state = dict(params)
        self.state.update(histories)

    def set(self, name, value):
        self.state[name] = float(value)

    def process(self, left, right):
        out_left, out_right = [], []
        for a, b in zip(left, right):
            l, r = self._tick(a, b, self.samplerate, self.state)
            out_left.append(l)
            out_right.append(r)
        return out_left, out_right
