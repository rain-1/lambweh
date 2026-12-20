"""Discover an application-closed grammar by solving a symbolic iteration law."""

from algebra import free
from indexed import X, Y, trace
from refine import beta, bounded, simplify


def application(t):
    return type(t) == tuple and len(t) == 2


def generator(t):
    """Recognize S ::= F | S S, returning the common leaf and leaf count."""
    if type(t) == int:
        return
    if len(t) == 1:
        return t, 1
    a, b = map(generator, t)
    if a and b and a[0] == b[0]:
        return a[0], a[1] + b[1]


def guarded(t):
    """X sends normalizable arguments to neutral normal forms. Y is normalizable."""
    if type(t) == int:
        return {X: "guard", Y: "normal"}.get(t, "neutral")
    if len(t) == 1:
        return "normal" if guarded(t[0]) else None
    if guarded(t[0]) in ("guard", "neutral") and guarded(t[1]):
        return "neutral"


def fixed(f, u):
    """A positive iterate of left application by F fixes every such operand."""
    v = f, u
    for i in range(1, 9):
        v = simplify(v)
        if v == u:
            return i


def symbolic(f, t):
    # X is the unknown iterate. A run of X's on Y is the target expression.
    fixes = []

    def visit(v):
        if not application(v):
            return v
        a, b = map(visit, v)
        if a == X and (steps := fixed(f, b)):
            fixes.append(steps)
            return b
        if type(a) == tuple and len(a) == 1:
            return beta(a[0], b)
        return a, b

    for j in range(10):
        if not bounded(t):
            return
        v = t
        q = 0
        while application(v) and v[0] == X:
            v = v[1]
            q += 1
        if v == Y and q:
            return q, j, fixes
        w = visit(t)
        if w == t:
            return
        t = w


def infer(f):
    if free(f) or type(f) != tuple or len(f) != 1:
        return
    # F X must expose a lambda with a genuinely fresh parameter Y.
    for outer, g in trace((f, X)):
        if type(g) != tuple or len(g) != 1:
            continue
        t = beta(g[0], Y)
        for passes in range(5):
            if guarded(t) == "neutral" and (law := symbolic(f, t)):
                q, rounds, fixes = law
                return {
                    "outer": outer,
                    "passes": passes,
                    "multiplier": q,
                    "rounds": rounds,
                    "fixes": fixes,
                }
            u = simplify(t)
            if u == t:
                break
            t = u


def at(t, cut):
    if not (tree := generator(t)) or tree[1] < 2:
        return
    f, n = tree
    if law := infer(f):
        return dict(rule="app_grammar", cut=cut, leaves=n, **law)


def search(t):
    for cut, u in trace(t):
        try:
            if p := at(u, cut):
                return p
        except RecursionError:
            continue


def validate(t, p):
    cut = p.get("cut")
    if type(cut) != int or not 0 <= cut <= 12:
        return False
    try:
        return any(i == cut and at(u, i) == p for i, u in trace(t, cut))
    except RecursionError:
        return False
