"""Find two inductive obstructions to full normalization. See note 159."""

from blc import encode, parse
from compressed_rank import free
from intersections import lam
from rank_induction import spine
from refine import beta, bounded


def prefixes(t, limit=12):
    """Head contractions also on open terms. No step under an unknown operator."""
    for _ in range(limit + 1):
        yield t
        h, args = spine(t)
        if not args or not lam(h):
            return
        t = beta(h[0], args[0])
        for arg in args[1:]:
            t = t, arg
        if not bounded(t):
            return


def relay(f):
    """Discover the stack S in L(x)L(y) -> x y S, F y S -> x L(y)."""
    if not lam(f) or not lam(f[0]):
        return None
    h, args = spine(f[0][0])
    if h != 0 or len(args) != 2 or args[0] != 0:
        return None
    q = args[-1]
    if not lam(q) and type(q) is tuple and q[0] == 1 and free(q[1]) == {1}:
        # In q, 1 denotes the outer parameter, 0 the fresh neutral.
        # Removing the neutral yields L(x) with x at index 0.
        template = beta(q[1], 0)
        x, y = 0, 1
        a, b = beta(template, x), beta(template, y)
        for i, t in enumerate(prefixes((a, b))):
            head, tail = spine(t)
            if head != x or tail[:1] != [y]:
                continue
            u = f, y
            for arg in tail[1:]:
                u = u, arg
            for j, result in enumerate(prefixes(u)):
                if result == (x, b):
                    return {
                        "template": encode((template,)),
                        "stack": [encode(v) for v in tail[1:]],
                        "steps": [i, j],
                    }


def synchronized(f):
    """F x y = y y P(x,y). Test P by head reduction on free x and y."""
    if not lam(f) or not lam(f[0]):
        return False
    h, args = spine(f[0][0])
    if h != 0 or len(args) != 2 or args[0] != 0:
        return False
    x, y = 1, 0
    return (((x, y), ((0, 1),)), x) in prefixes(args[1])


def detect(b):
    t = parse(b)
    while lam(t) and not free(t[0]):
        t = t[0]
    for i, term in enumerate(prefixes(t)):
        if type(term) is int or lam(term):
            continue
        f, arg = term
        if f == arg and (proof := relay(f)):
            return {"method": "relay", "prefix": i, "function": encode(f), **proof}
        if arg == (f,) and synchronized(f):
            return {"method": "synchronized", "prefix": i, "function": encode(f)}
    return None
