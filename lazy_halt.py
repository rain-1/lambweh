"""Full normalization by lazy closure sharing, optionally cutting simple leaves."""

from functools import cache

from compressed_rank import free
from intersections import Arena, Budget


def search(t, *, cut=True, limit=50000):
    """0 stands for any rigid head with normalizable arguments."""
    nodes = [None]
    values = {0: 0}
    quoted = {0}
    active = set()
    cuts = 0

    @cache
    def intern(u, env):
        if len(nodes) >= limit:
            raise Budget
        nodes.append((u, env))
        return len(nodes) - 1

    def close(u, env):
        if type(u) is int:
            return env[u]
        fv = free(u)
        if not fv:
            return intern(u, ())
        return intern(
            u,
            tuple(
                values.get(env[i], env[i]) if i in fv else None
                for i in range(max(fv) + 1)
            ),
        )

    def force(i):
        if i in values:
            return values[i]
        if i in active:
            raise Budget
        active.add(i)
        u, env = nodes[i]
        if len(u) == 1:
            v = i
        else:
            f = force(close(u[0], env))
            a = close(u[1], env)
            if f:
                (body,), cap = nodes[f]
                v = force(close(body, (a,) + cap))
            else:
                quote(a)
                v = 0
        active.remove(i)
        values[i] = v
        return v

    @cache
    def simple(u):
        try:
            return Arena().simple(u) is not None
        except (Budget, RecursionError):
            return False

    def quote(i):
        nonlocal cuts
        if i in quoted:
            return
        if -i in active:
            raise Budget
        active.add(-i)
        u, env = nodes[i]
        if cut and not any(env) and simple(u):
            # Free occurrences can demand independent simple types only
            # because their actual replacements are already certified rigid.
            cuts += 1
        else:
            h = force(i)
            if h and h not in quoted:
                (body,), cap = nodes[h]
                quote(close(body, (0,) + cap))
                quoted.add(h)
        active.remove(-i)
        quoted.add(i)

    try:
        if free(t):
            return
        quote(close(t, ()))
        return {"closures": len(nodes), "cuts": cuts, "readbacks": len(quoted)}
    except (RecursionError, Budget):
        return
    finally:
        simple.cache_clear()
        intern.cache_clear()
