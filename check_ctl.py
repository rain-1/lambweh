"""Check a finite invariant for bounded-stack evaluation without running search."""

from collections import defaultdict
from functools import cache

from algebra import free
from blc import encode
from ctl import MAX_FACTS, RIGID, compile_term


def require(condition):
    if not condition:
        raise ValueError("invalid CTL invariant")


def validate(t, full, p):
    try:
        verify(t, full, p)
    except (ValueError, TypeError, KeyError, IndexError, RecursionError):
        return False
    return True


def verify(t, full, p):
    require(
        set(p)
        == {"rule", "term", "full", "depth", "stack", "forward", "envs", "states"}
    )
    require(type(p["forward"]) is bool)
    require(p["rule"] == "ctl" and p["term"] == encode(t) and p["full"] is full)
    require(not free(t) - ({0} if full else set()))
    code = compile_term((t,) if free(t) else t)
    k, d = p["stack"], p["depth"]
    require(all(type(n) is int and 1 <= n <= 8 for n in (k, d)))
    require(0 < len(p["states"]) <= MAX_FACTS and 0 < len(p["envs"]) <= MAX_FACTS)

    # Interned environments are a topologically ordered DAG. The cut marker
    # -1 may appear inside a binding but never as the environment of a frame.
    envs, ids = [], {}
    for j, row in enumerate(p["envs"]):
        require(len(row) <= len(code))
        for x, a in row:
            require(type(x) is int and type(a) is int)
            require((x, a) == RIGID or (0 <= x < len(code) and -1 <= a < j))
        key = tuple(map(tuple, row))
        require(key not in ids)
        envs.append(key)
        ids[key] = j
    require(envs[0] == ())

    @cache
    def truncate(i, n):
        if i <= 0:
            return i
        if n == 0:
            return -1
        return ids[tuple((x, truncate(a, n - 1)) for x, a in envs[i])]

    def frame(x, e, q):
        require(type(x) is int and 0 <= x < len(code))
        require(type(e) is int and 0 <= e < len(envs) and type(q) is bool)
        return x, e, q

    states = set()
    for x, e, q, tail in p["states"]:
        require(len(tail) <= k)
        states.add((*frame(x, e, q), tuple(frame(*a) for a in tail)))
    require(len(states) == len(p["states"]) and (0, 0, full, ()) in states)
    pops, returns, reads = defaultdict(set), defaultdict(set), defaultdict(set)
    lifts = defaultdict(set)
    try:
        # All stack predecessor links are compulsory consequences of applications.
        for x, e, q, s in states:
            u = code[x]
            if type(u) == int:
                b = envs[e][u]
                if b == RIGID:
                    require(full and s)
                    returns[s].add(None)
                else:
                    reads[b].add((q, s))
            elif len(u) == 1:
                if q:
                    require(full and (u[0], ids[(RIGID,) + envs[e]], True, s) in states)
                else:
                    require(s)
                    returns[s].add((u[0], e))
            else:
                new = (((u[1], e, q),) + s)[:k]
                require((u[0], e, False, new) in states)
                pops[new].add(s)

        # A return must work with every predecessor, including ones added late.
        work = 0
        for s, values in returns.items():
            require(pops[s])
            a, c, q = s[0]
            work += len(pops[s]) * len(values)
            require(work <= 40 * MAX_FACTS)
            for value in values:
                if value is None:
                    dest = a, c, True
                else:
                    body, e = value
                    if p["forward"] and type(code[a]) is int:
                        b = envs[c][code[a]]
                    else:
                        b = a, truncate(c, d - 1)
                        lifts[b].add(c)
                    dest = body, ids[(b,) + envs[e]], q
                for tail in pops[s]:
                    require((*dest, tail) in states)

        # Every possible original environment for a projected binding is needed.
        for b, uses in reads.items():
            require(lifts[b])
            work += len(uses) * len(lifts[b])
            require(work <= 40 * MAX_FACTS)
            for q, s in uses:
                for e in lifts[b]:
                    require((b[0], e, q, s) in states)
    finally:
        truncate.cache_clear()
