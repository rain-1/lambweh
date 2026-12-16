"""Symbolic head identities for a family of growing stacks. See note 4."""

from balance import X, Y, Z, reaches, reductions
from blc import parse
from induction import split


def atoms(t):
    if isinstance(t, int):
        return {t} if t < 0 else set()
    return set().union(*(atoms(x) for x in t))


def prove(bits):
    for initial, t in reductions(parse(bits), 6):
        if len(t) != 2 or t[0] != t[1]:
            continue
        f = t[0]
        for outer, u in reductions((f, X)):
            # F X -> X (X G(X))
            if not outer or not isinstance(u, tuple) or len(u) != 2 or u[0] != X:
                continue
            v = u[1]
            if not isinstance(v, tuple) or len(v) != 2 or v[0] != X:
                continue
            g = v[1]
            for discard, h in reductions((g, Y)):
                if not discard or Y in atoms(h):
                    continue
                for push, w in reductions((h, Z)):
                    op, args = split(w)
                    if op != X or len(args) < 2 or args[0] != Z:
                        continue
                    c = args[1]
                    if atoms(c) != {Z} or any(a != c for a in args[2:]):
                        continue
                    pop = reaches((c, Y), Z)
                    remove = reaches((f, c), Z)
                    if pop and remove:
                        return {
                            "rule": "layers",
                            "steps": initial,
                            "outer": outer,
                            "discard": discard,
                            "push": push,
                            "pop": pop,
                            "remove": remove,
                            "width": len(args) - 1,
                        }


def round_cost(proof, n):
    # Head cost of T_n G(T_n) -> T_(n+1).
    m = n + 1
    r = proof["width"]
    tail = 0
    for j in range(m * r, 0, -1):
        tail = (
            m * proof["push"]
            + proof["remove"]
            + (j - 1) * proof["pop"]
            + proof["discard"]
            + (m * r - j) * tail
        )
    return n * proof["push"] + proof["outer"] + proof["discard"] + n * r * tail
