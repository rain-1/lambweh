"""Intersection types indexed by one natural number, for WHNF divergence."""

from functools import cache

from algebra import free
from indexed import trace

# A type (q,v,n) denotes label q with index x_v+n. x_0 is constant zero.
# Rule schemata share a single universally quantified x_1.
BOTTOM = (1, 0, 0)


def shift(t, var, replacement):
    if t is None or not var or t[1] != var:
        return t
    return t[0], replacement[0], t[2] + replacement[1]


def unify(pattern, target, fresh):
    # Describe ALL instances of pattern matching some instance of target.
    _, v, p = pattern
    _, w, t = target
    if v and p <= t:
        return (w, t - p), 0, None
    if w and t <= p:
        return (fresh, 0), w, (fresh if v else 0, p - t)
    if p == t:
        return (fresh, 0), 0, None


def candidates(pattern, target, env):
    # Witnesses for a single application rule, uniform in every outer variable.
    if pattern[1]:
        if pattern[2] <= target[2]:
            yield target[1], target[2] - pattern[2]
    elif pattern == target:
        yield 0, 0
        for x in env:
            if x and x[1:] != (0, 0):
                yield x[1:]
        for n in (1, 2, 3):
            yield 0, n
        for x in env:
            if x and x[1]:
                yield x[1], x[2] + 1


def derives(t, rules, split_limit=1):
    by_source = {}
    by_result = {}
    for f, a, b in rules:
        by_source.setdefault(f[0], []).append((f, a, b))
        by_result.setdefault(b[0], []).append((f, a, b))

    @cache
    def check(u, env, m, splits):
        if type(u) == int:
            return env[u] in (m, BOTTOM)
        if len(u) == 1:
            if m[0] == 1:
                return False
            fresh = 1 + max([m[1]] + [x[1] for x in env if x])
            for f, a, b in by_source.get(m[0], ()):
                match = unify(f, m, fresh)
                if match is None:
                    continue
                inst, v, replace = match
                ctx = tuple(shift(x, v, replace) for x in env) if v else env
                if not check(
                    u[0], (shift(a, 1, inst),) + ctx, shift(b, 1, inst), splits
                ):
                    return False
            return True
        x, y = u
        if m != BOTTOM and check(u, env, BOTTOM, splits):
            return True
        if check(x, env, BOTTOM, splits):
            return True
        for f, a, b in by_result.get(m[0], ()):
            if f[0] == 1:
                continue
            for r in candidates(b, m, env):
                if check(x, env, shift(f, 1, r), splits) and (
                    a is None or check(y, env, shift(a, 1, r), splits)
                ):
                    return True
                if b[1] or (not f[1] and not (a and a[1])):
                    break
        if splits:
            for v in {x[1] for x in (m, *env) if x and x[1]}:
                if all(
                    check(
                        u,
                        tuple(shift(x, v, z) for x in env),
                        shift(m, v, z),
                        splits - 1,
                    )
                    for z in ((0, 0), (v, 1))
                ):
                    return True
        return False

    try:
        return check(t, (), BOTTOM, split_limit)
    finally:
        check.cache_clear()


def parse_rules(text):
    def mark(q, k):
        if k[0] not in "csx":
            raise ValueError("index syntax")
        n = int(k[1:])
        if n < 0 or (int(q) == 1 and k != "c0"):
            raise ValueError("index")
        return int(q), int(k[0] != "c"), n

    rows = []
    for r in text.split(";"):
        f, k, a, b, l = r.split(",")
        rows.append((mark(f, k), None if a == "-" else mark(*a.split(":")), mark(b, l)))
    return rows


def search_table(t, s, limit=4):
    rules = parse_rules(s)
    for j, v in trace(t, limit):
        if derives(v, rules):
            return {"rule": "arrows", "cut": j, "table": s}


def validate(t, p):
    try:
        return not free(t) and search_table(t, p["table"], 4) == p
    except (TypeError, ValueError, IndexError, KeyError):
        return False


def search(t):
    """Try schemas by size. The library has no term index."""
    from pathlib import Path

    if free(t):
        return
    for s in (
        (Path(__file__).parent / "results" / "arrows.txt").read_text().splitlines()
    ):
        if proof := search_table(t, s):
            return proof
