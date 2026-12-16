"""Automatic head divergence by iteration of a discovered one-hole context.
No program names or example terms are used. See note 17.
"""

from algebra import free
from blc import encode
from demand import contract
from induction import apply, split
from refine import bounded

X, Y, Z = -1, -2, -3


def fill(t, x):
    return x if t == X else t if type(t) == int else tuple(fill(v, x) for v in t)


def atoms(t):
    if type(t) == int:
        return {t} if t < 0 else set()
    return set().union(*(atoms(v) for v in t))


def trace(t, limit=12):
    for j in range(limit + 1):
        if not bounded(t):
            return
        yield j, t
        if j == limit:
            return
        try:
            t = contract(t)
        except ValueError:
            return


def reaches(t, u):
    return next((i for i, v in trace(t) if v == u), None)


def towers(f):
    # Infer the transition context B by tracing F on an arbitrary atom.
    for outer, u in trace((f, X)):
        if type(u) != tuple or len(u) != 2 or u[0] != X:
            continue
        b = u[1]
        if atoms(b) != {X}:
            continue
        for inner, w in trace((b, Y)):
            if type(w) != tuple or len(w) != 2:
                continue
            # T(x) y = x (x (C y)) or x (x (C y) y)
            if w[0] == X:
                h, vs = split(w[1])
                if h != X or len(vs) not in (1, 2) or vs[1:] not in ([], [Y]):
                    continue
                c = vs[0]
                kind = "double" if len(vs) == 2 else "unit"
            # T(x) y = x (C y) (x y)
            elif (
                w[1] == (X, Y)
                and type(w[0]) == tuple
                and len(w[0]) == 2
                and w[0][0] == X
            ):
                c = w[0][1]
                kind = "relay"
            else:
                continue
            if atoms(c) != {Y}:
                continue
            pop = reaches((c, Z), Y)
            if pop:
                return {"lemma": kind, "outer": outer, "inner": inner, "pop": pop}


def contexts(t):
    if type(t) == int:
        return
    if len(t) == 1:
        if atoms(t) == {X} and not free(fill(t, (0,))):
            yield t
        yield from contexts(t[0])
    else:
        yield from contexts(t[0])
        yield from contexts(t[1])


def swaps(f, a, b):
    # Discover a constructor that cancels when both operands carry it.
    possible = set()
    for _, u in trace(((f, X), X), 6):
        possible.update(contexts(u))
    for c in sorted(possible, key=encode):
        cy = fill(c, Y)
        cancel = reaches((c, cy), (X, Y))
        if not cancel:
            continue
        yield from round_trip(f, c, X, Y, a, b, cancel)


def round_trip(f, c, left, right, a, b, cancel):
    for da, db in ((0, 0), (1, 0), (0, 1)):

        def unwrap(t, d):
            if not d:
                return t

            # Infer the old operand of an already present constructor.
            def underlying(p, v):
                if p == X:
                    return v
                if type(p) == tuple and type(v) == tuple:
                    for sub, arg in zip(p, v, strict=False):
                        z = underlying(sub, arg)
                        if z is not None:
                            return z

            r = underlying(c, t)
            if r is not None and not free(r) and fill(c, r) == t:
                return r

        x, y = unwrap(a, da), unwrap(b, db)
        if x is None or y is None:
            continue
        seed = [fill(c, left) if da else left, fill(c, right) if db else right]
        target = apply(f, [fill(c, z) for z in seed])
        t = apply(f, seed)
        table = {X: x, Y: y}
        count = 0
        for j in range(1, 41):
            if not bounded(t):
                break
            h, args = split(t)
            if not args:
                break
            if h in table and args[0] in table:
                t = apply(table[h], [table[args[0]], *args[1:]])
                count += 1
            elif type(h) != int:
                t = contract(t)
            else:
                break
            if t == target and count and count < j:
                yield {
                    "lemma": "sync",
                    "cancel": cancel,
                    "offset": [da, db],
                    "round": j,
                    "pairs": count,
                }


def search(t, full=False):
    # The only initial free index stands for a rigid variable.
    from refine import beta

    if not free(t) <= {0}:
        return
    t = beta(t, -10)
    for initial in range(16):
        if not bounded(t):
            return
        f, args = split(t)
        if type(f) == int:
            if not full or len(args) != 1:
                return
            t = args[0]
            continue
        if not args:
            if not full:
                return
            t = beta(f[0], -10)
            continue
        if not free(f):
            p = None
            if args[0] == f:
                p = towers(f)
            if not p and len(args) >= 2 and not free(args[0]) and not free(args[1]):
                p = next(swaps(f, *args[:2]), None)
            if p:
                return dict(p, rule="indexed", initial=initial)
        t = contract(t)
