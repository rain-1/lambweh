"""Check finite weak-head interpretation certificates without an SMT dependency."""

from itertools import product

from blc import parse
from induction import trace


def free(t):
    if isinstance(t, int):
        return {t}
    if len(t) == 1:
        return {i - 1 for i in free(t[0]) if i}
    return free(t[0]) | free(t[1])


def lambdas(t):
    if isinstance(t, int):
        return []
    return ([t] if len(t) == 1 else []) + [a for u in t for a in lambdas(u)]


def validate(bits, proof):
    if proof.get("rule") != "algebra":
        return False
    steps = proof["steps"]
    if type(steps) != int or not 0 <= steps <= 64:
        return False
    states = list(trace(parse(bits), steps + 1))
    if len(states) != steps + 1:
        return False
    t = states[-1]
    app, le, labels = proof["app"], proof["le"], proof["labels"]
    n = len(app)
    if not 2 <= n <= 16:
        return False
    R = range(n)
    if len(le) != n or any(len(row) != n for row in app + le):
        return False
    if any(type(x) != int or x not in R for row in app for x in row):
        return False
    if any(type(x) != bool for row in le for x in row):
        return False
    for x, y, z in product(R, repeat=3):
        if not le[x][x] or (x and le[x][0]):
            return False
        if le[x][y] and (not le[app[x][z]][app[y][z]] or (le[y][z] and not le[x][z])):
            return False
    terms = list(dict.fromkeys(lambdas(t)))
    if len(terms) != len(labels):
        return False
    table = {}
    for lam, row in zip(terms, labels, strict=True):
        indices = sorted(free(lam))
        if len(row) != n ** len(indices) or any(
            type(v) != int or not 0 < v < n for v in row
        ):
            return False
        for env, v in zip(product(R, repeat=len(indices)), row, strict=True):
            table[lam, env] = v

    def value(u, env):
        if isinstance(u, int):
            return env[u]
        if len(u) == 1:
            return table[u, tuple(env[i] for i in sorted(free(u)))]
        return app[value(u[0], env)][value(u[1], env)]

    for (lam, values), v in table.items():
        env = {i + 1: x for i, x in zip(sorted(free(lam)), values, strict=True)}
        for a in R:
            if not le[value(lam[0], {**env, 0: a})][app[v][a]]:
                return False
    return value(t, {}) == 0
