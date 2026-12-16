"""Positive test by eager evaluation of interned closures. See note 38."""

from functools import cache

from algebra import free


class Limit(Exception):
    pass


def search(t, limit=20000):
    if free(t) - {0}:
        return
    nodes = [None]
    values = {0: 0}
    active = set()
    done = {0}

    @cache
    def intern(e):
        if len(nodes) >= limit:
            raise Limit
        nodes.append(e)
        return len(nodes) - 1

    @cache
    def need(u):
        if type(u) == int:
            return u + 1
        return max(0, max(map(need, u)) - (len(u) == 1))

    def close(u, env):
        if type(u) == int:
            return env[u]
        if len(u) == 1:
            return intern((u, env[: need(u)]))
        f, a = (close(v, env) for v in u)
        return intern((values.get(f, f), values.get(a, a)))

    def eager(i):
        if i in values:
            return values[i]
        if i in active:
            raise Limit
        active.add(i)
        a, b = nodes[i]
        if type(a) != int:
            h = i
        else:
            f, x = eager(a), eager(b)
            if f == 0:
                # Collapse a neutral application only once its argument normalizes.
                quote(x)
                h = 0
            else:
                (body,), env = nodes[f]
                h = eager(close(body, (x,) + env))
        active.remove(i)
        values[i] = h
        return h

    def quote(i):
        i = eager(i)
        if i in done:
            return
        if -i in active:
            raise Limit
        active.add(-i)
        (body,), env = nodes[i]
        quote(close(body, (0,) + env))
        active.remove(-i)
        done.add(i)

    try:
        quote(close(t, (0,)))
        return {
            "rule": "eager_nf",
            "nodes": len(nodes),
            "values": len(values),
            "quoted": len(done),
        }
    except (RecursionError, Limit):
        return
    finally:
        intern.cache_clear()
        need.cache_clear()
