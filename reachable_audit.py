"""Audit the finite basis of note 190 using a separate named-variable reducer.

No import from the symbolic search. Each check starts at the encoded source.
We allow an erasing shell only while the first walk stays in demanded contexts.
"""
from functools import cache
from itertools import count
from pathlib import Path
import json

from blc import encode, parse
from weighted_size import weighted

F = parse("0001100000011110000101110101110")
PANEL = Path(__file__).parent / "results" / "reachable" / "trees.json"


def check(ok, message):
    if not ok:
        raise ValueError(message)


class Node:
    """Nodes compare by identity after interning."""
    def __init__(self, kind, x, y):
        self.kind, self.x, self.y = kind, x, y
        if kind == "v":
            self.names = frozenset([x])
            self.used = True
        elif kind == "l":
            self.names = y.names - {x}
            self.used = y.used and x in y.names
        else:
            self.names = x.names | y.names
            self.used = x.used and y.used


def audit(bits, proof):
    node = cache(Node)
    binders = count(1)
    names = count(-1, -1)

    def fresh():
        return node("v", next(names), None)

    def named(t, env):
        if type(t) is int:
            return node("v", env[t], None)
        if len(t) == 1:
            w = next(binders)
            return node("l", w, named(t[0], (w,) + env))
        return node("a", named(t[0], env), named(t[1], env))

    @cache
    def replace(t, x, value):
        if x not in t.names:
            return t
        if t.kind == "v":
            return value
        if t.kind == "l":
            check(t.x not in value.names, "capture")
            return node("l", t.x, replace(t.y, x, value))
        return node("a", replace(t.x, x, value), replace(t.y, x, value))

    def apply(f, args):
        for arg in args:
            f = node("a", f, arg)
        return f

    def walk(t, moves):
        check(type(moves) is int and 0 <= moves <= 10000, "invalid length")
        beta = 0
        for i in range(moves + 1):
            operands = []
            op = t
            while op.kind == "a":
                operands.append(op.y)
                op = op.x
            if i == moves:
                check(t.used, "erasing context at endpoint")
                return op, operands[::-1], beta
            if op.kind == "l":
                if operands:
                    beta += 1
                    arg = operands.pop()
                else:
                    arg = fresh()
                t = apply(replace(op.y, op.x, arg), reversed(operands))
            else:
                check(operands and op.x < 0, "no further move")
                t = operands[0]

    state = named(parse(bits), ())
    params, counts = [], []
    check(proof.get("rule") == "reachable", "wrong rule")
    capture = proof.get("capture", False)
    check(type(capture) is bool, "capture flag")
    steps = proof["steps"]
    check(1 <= len(steps) <= 32, "stage count")
    for pos, (main, probe) in enumerate(steps):
        args = params[:1] if capture else params
        h, operands, cost = walk(apply(state, args), main)
        check(operands and operands[0].kind == "l", "no witness")
        if pos + 1 == len(steps):
            check(h in params and len(operands) >= 2 and operands[1] in params,
                  "missing terminal parameters")
            tail = [operands[1]]
        else:
            check(h.kind == "l", "expected a lambda")
            if not capture:
                check(not h.names, "unexpected free name")
            tail = [] if capture else params
        check(operands[1:1+len(tail)] == tail, "wrong parameter order")
        a, b = fresh(), fresh()
        op, ys, spent = walk(apply(operands[0], [a, b]), probe)
        check(spent and op is h and ys and ys[1:1+len(tail)] == tail,
              "callback failed")
        s = ys[0]
        check(s.kind == "l" and s.y is apply(b, [node("v", s.x, None), a]),
              "wrong append")
        counts.append([cost, spent])
        state = h
        params = [fresh()] + params
    return counts


def wrapped(tree):
    return encode(((tree,), F))


def basis():
    # The complete multiplication table of the three possible normalizers.
    left = (0, 0)
    values = (0, left, (left, 0))
    return {(i, j): wrapped((x, y))
            for i, x in enumerate(values, 1)
            for j, y in enumerate(values, 1) if i+j >= 4 or j == 2}


def main():
    panel = json.loads(PANEL.read_text())
    cases = basis()
    check(len(cases) == 7 and set(cases.values()) == panel.keys(), "incomplete basis")
    for key, bits in cases.items():
        print(key, bits, audit(bits, panel[bits]))
    for term in (F, (F, F), ((F, F), F)):
        print("normal", weighted(term))
    # This additional 50-bit source wraps the third normalizer in a lambda.
    print("neighbor", weighted(parse("01000001011101101100001100000011110000101110101110")))


if __name__ == "__main__":
    main()
