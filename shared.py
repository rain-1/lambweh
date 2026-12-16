"""Demanded evaluation on a DAG, with speculative internal beta contraction. Note 22."""

from functools import cache

from algebra import free


class Limit(Exception):
    pass


class Cycle(Exception):
    pass


def run(t, full=False, policy=0, limit=50000):
    if free(t) - ({0} if full else set()):
        return
    ns = []
    need = []
    size = []
    work = 0
    active = {}
    solved = {}
    height = 0

    @cache
    def intern(x):
        if len(ns) >= limit:
            raise Limit
        ns.append(x)
        if type(x) == int:
            need.append(x + 1)
            size.append(1)
        else:
            need.append(max(0, max(need[a] for a in x) - (len(x) == 1)))
            size.append(min(1 << 30, 1 + sum(size[a] for a in x)))
        return len(ns) - 1

    rigid = intern(-1)

    def build(t, d=0):
        if type(t) == int:
            return intern(t) if t < d else rigid
        return intern(tuple(build(u, d + (len(t) == 1)) for u in t))

    def app(i):
        return type(ns[i]) == tuple and len(ns[i]) == 2

    @cache
    def shift(i, n, d=0):
        if not n or need[i] <= d:
            return i
        x = ns[i]
        if type(x) == int:
            return intern(x + n)
        return intern(tuple(shift(a, n, d + (len(x) == 1)) for a in x))

    @cache
    def sub(i, b, d=0):
        nonlocal work
        work += 1
        if work >= 8 * limit:
            raise Limit
        if need[i] <= d:
            return i
        x = ns[i]
        if type(x) == int:
            return shift(b, d) if x == d else intern(x - 1)
        return intern(tuple(sub(a, b, d + (len(x) == 1)) for a in x))

    @cache
    def improve(i, d):
        if not d or type(ns[i]) == int:
            return i
        x = ns[i]
        if len(x) == 1:
            if policy < 100:
                return i
            return intern((improve(x[0], d - 1),))
        f, b = x
        f = improve(f, d - 1)
        if policy >= 0:
            b = improve(b, d - 1)
        if type(ns[f]) == int or app(f):
            return intern((f, b))
        v = sub(ns[f][0], b)
        if policy < 0:
            return improve(v, d - 1)
        if policy >= 200 and size[v] > 1 + size[f] + size[b]:
            return intern((f, b))
        return v

    def eval(i, quote=False):
        nonlocal height
        key = (i, quote)
        if key in solved:
            return solved[key]
        if key in active:
            raise Cycle(len(active) - active[key])
        active[key] = len(active)
        height = max(height, len(active))
        if len(active) > 5000:
            raise Limit
        if quote:
            a = eval(i)
            if a != rigid:
                eval(sub(ns[a][0], rigid), True)
            result = rigid
        elif not app(i):
            result = i
        else:
            x, y = ns[i]
            a = eval(x)
            if a == rigid:
                eval(y, True)
                result = rigid
            else:
                if policy < 100:
                    y = improve(y, abs(policy))
                u = sub(ns[a][0], y)
                if policy >= 100:
                    u = improve(u, policy % 100)
                result = eval(u)
        del active[key]
        solved[key] = result
        return result

    try:
        eval(build(t), full)
        cycle = 0
    except Cycle as e:
        cycle = e.args[0]
    except (RecursionError, Limit):
        return
    finally:
        for fn in (intern, shift, sub, improve):
            fn.cache_clear()
    return {
        "rule": "shared",
        "policy": policy,
        "limit": limit,
        "cycle": cycle,
        "solved": len(solved),
        "height": height,
        "nodes": len(ns),
    }


POLICIES = (0, 208, 105, 108, 220, 125)


def search(t, full=False, policy=None):
    import sys

    if policy is not None and policy not in POLICIES:
        return
    old = sys.getrecursionlimit()
    try:
        sys.setrecursionlimit(max(9000, old))
        for i in POLICIES if policy is None else (policy,):
            if p := run(t, full, i, 24000):
                return dict(p, full=full)
    finally:
        sys.setrecursionlimit(old)
