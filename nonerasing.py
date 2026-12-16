"""Three full-normalization obstructions for lambda-I. See note 34.

Certificates point to ordinary beta contractions and one subterm of the
result. The verifier doesn't run the search or assume its reduction order.
"""

from algebra import free
from induction import apply, split
from refine import beta, lift

TURN = ((((0, ((2, 0), 1)),),),)  # λa b c. c (a c b)
COMP = ((((2, (1, 0)),),),)  # λa b c. a (b c)


def app(t):
    return isinstance(t, tuple) and len(t) == 2


def lam(t):
    return isinstance(t, tuple) and len(t) == 1


def nonerasing(t):
    if isinstance(t, int):
        return True
    return (not lam(t) or 0 in free(t[0])) and all(map(nonerasing, t))


def small(t, budget=12000):
    """Bound traversal of a tree even if substitution shares large subtrees."""
    pending = [t]
    for _ in range(budget):
        if not pending:
            return True
        x = pending.pop()
        if isinstance(x, tuple):
            pending.extend(x)
    return False


def turns(t):
    # T_(n+1) = H T_n H. Match T_n T_(n+1), n >= 1.
    if not app(t) or t[1] != ((TURN, t[0]), TURN):
        return
    u, n = t[0], 0
    while app(u) and app(u[0]) and u[0][0] == TURN and u[1] == TURN:
        u, n = u[0][1], n + 1
    if not n or not lam(u):
        return
    h, xs = split(u[0])
    m = len(xs) - 1
    if h == 0 and m > 0 and m % 2 and xs[-1] == 0 and xs[:-1] == [TURN] * m:
        return {"family": "turns", "layers": n, "width": m}


def spine_contains(t, pattern):
    # Only descend through applications, so the two probes keep their indices.
    return t == pattern or (app(t) and any(spine_contains(x, pattern) for x in t))


def action(s):
    # S y z reduces to a context containing z (y z), for arbitrary y,z.
    t = ((lift(s, 2), 1), 0)
    for _ in range(10):
        h, args = split(t)
        if not lam(h) or not args:
            break
        t = apply(beta(h[0], args[0]), args[1:])
        if not small(t):
            return False
        if spine_contains(t, (0, (1, 0))):
            return True
    return False


def wrappers(t):
    # Y (D Y), where Y = S_1 (... (S_n D)). Each S_i and D is an action.
    if not app(t) or not app(t[1]) or t[1][1] != t[0]:
        return
    y, d = t[0], t[1][0]
    actions = {d}
    n = 0
    while y != d and app(y):
        actions.add(y[0])
        y = y[1]
        n += 1
    if n and y == d and all(map(action, actions)):
        return {"family": "wrappers", "layers": n, "actions": len(actions)}


def classes(t, f):
    # A derivation in the mutually inductive grammar of note 34.
    labels = set()
    if t == f:
        labels.add("P")
    if t == ((COMP, COMP), COMP):
        labels.add("U")
    if app(t) and t[0] == COMP:
        child = classes(t[1], f)
        if "V" in child:
            labels.add("U")
        if "U" in child:
            labels.add("V")
    if app(t) and app(t[0]) and t[0][0] == COMP:
        a, b = classes(t[0][1], f), classes(t[1], f)
        if "U" in a:
            labels.update(b & {"U", "P"})
        if "V" in a and "V" in b:
            labels.add("V")
    return labels


def payloads(t):
    # x (x K x), with x the surrounding parameter. No intervening binder.
    if app(t):
        a, b = t
        if a == 0 and app(b) and b[1] == 0 and app(b[0]) and b[0][0] == 0:
            yield b[0][1]
        yield from payloads(a)
        yield from payloads(b)


def composition(t):
    if not app(t) or not lam(t[0]):
        return
    f, p = t
    for j, k in enumerate(payloads(f[0])):
        if not free(k) and "V" in classes(beta(f[0], k), f) and "P" in classes(p, f):
            return {"family": "composition", "payload": j}


def witness(t):
    return turns(t) or wrappers(t) or composition(t)


def child(t, direction):
    if direction == "0" and (lam(t) or app(t)):
        return 0
    if direction == "1" and app(t):
        return 1
    raise ValueError("bad path")


def contract(t, path):
    if not path:
        if not app(t) or not lam(t[0]):
            raise ValueError("expected a beta redex")
        return beta(t[0][0], t[1])
    i = child(t, path[0])
    return t[:i] + (contract(t[i], path[1:]),) + t[i + 1 :]


def validate(t, proof):
    if (
        proof.get("rule") != "nonerasing"
        or not isinstance(proof.get("beta"), list)
        or not isinstance(proof.get("site"), str)
        or not nonerasing(t)
    ):
        return False
    try:
        for path in proof["beta"]:
            if not isinstance(path, str):
                return False
            t = contract(t, path)
        for direction in proof["site"]:
            t = t[child(t, direction)]
        info = witness(t)
        return bool(info) and proof == dict(
            info, rule="nonerasing", beta=proof["beta"], site=proof["site"]
        )
    except (ValueError, KeyError, TypeError, RecursionError):
        return False
