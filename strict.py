"""Eager application cycles in the fragment with mandatory arguments."""

from algebra import free
from blc import parse
from induction import split, trace


def head_strict(t):
    if isinstance(t, int):
        return True
    if len(t) == 1 and split(t[0])[0] != 0:
        return False
    return all(map(head_strict, t))


class Repeat(Exception):
    pass


def cycle(t, limit=1000):
    if not head_strict(t):
        return
    active = {}
    known = {}
    values = []
    ids = {}

    def force(u, env):
        if isinstance(u, int):
            return env[u]
        if len(u) == 1:
            key = u[0], tuple((i, env[i]) for i in sorted(free(u)))
            if key not in ids:
                ids[key] = len(values)
                values.append(key)
            return ids[key]
        f = force(u[0], env)
        x = force(u[1], env)
        pair = f, x
        if pair in active:
            raise Repeat(list(active)[active[pair] :])
        if pair in known:
            return known[pair]
        if len(known) + len(active) >= limit:
            raise OverflowError
        active[pair] = len(active)
        body, captured = values[f]
        nested = {i + 1: v for i, v in captured}
        nested[0] = x
        v = force(body, nested)
        del active[pair]
        known[pair] = v
        return v

    try:
        force(t, {})
    except Repeat as e:
        return {"rule": "strict_cycle", "cycle": [list(key) for key in e.args[0]]}
    except (OverflowError, RecursionError):
        return None


def prove(bits):
    for steps, t in enumerate(trace(parse(bits), 7)):
        proof = cycle(t)
        if proof:
            return dict(proof, steps=steps)
