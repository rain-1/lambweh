"""Find a simply typed beta reduct, without eta contraction. See note 32."""

from algebra import free
from refine import bounded, simplify


class Clash(Exception):
    pass


def typable(t):
    # Terms are closed, types are variables or arrows. No let-polymorphism.
    subst = {}

    def walk(a):
        while type(a) == int and a in subst:
            a = subst[a]
        return a

    def occurs(v, u, seen):
        u = walk(u)
        if type(u) == int:
            return v == u
        if id(u) in seen:
            return False
        seen.add(id(u))
        return any(occurs(v, x, seen) for x in u)

    def unify(a, b):
        a, b = walk(a), walk(b)
        if a is b or type(a) == int and a == b:
            return
        if type(a) == int:
            if occurs(a, b, set()):
                raise Clash
            subst[a] = b
        elif type(b) == int:
            unify(b, a)
        else:
            unify(a[0], b[0])
            unify(a[1], b[1])

    def infer(u, env):
        if type(u) == int:
            return env[u]
        v = next(fresh)
        if len(u) == 1:
            return v, infer(u[0], (v,) + env)
        op = infer(u[0], env)
        arg = infer(u[1], env)
        unify(op, (arg, v))
        return v

    if free(t) or not bounded(t):
        return False
    fresh = iter(range(1000))
    try:
        infer(t, ())
    except Clash:
        return False
    return True


def search(t):
    for i in range(7):
        if not bounded(t):
            return
        if typable(t):
            return {"rule": "beta_types", "passes": i}
        v = simplify(t)
        if v == t:
            return
        t = v
