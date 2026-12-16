"""Finite non-normalization certificates. Independent of the solver (note 11)."""

from itertools import product

from algebra import free, lambdas
from induction import apply, split
from refine import beta


def advance(t, steps, descend=False):
    """Contract on the spine. Optionally select a necessary subproblem."""
    if type(steps) != int or not 0 <= steps <= 64:
        raise ValueError("steps")
    for _ in range(steps):
        f, args = split(t)
        if type(f) != int and args:
            t = apply(beta(f[0], args[0]), args[1:])
        elif not descend:
            raise ValueError("expected head redex")
        elif type(f) == int:
            from blc import encode

            t = max(args, key=lambda x: len(encode(x)))
        else:
            t = beta(f[0], 0)
    return t


def validate(t, p):
    # Check a closed term, including any wrapper used for open subproblems.
    if free(t) or p.get("rule") != "nf_table":
        return False
    app, le, good, labels = (p[k] for k in ("app", "le", "good", "labels"))
    n = len(app)
    R = range(n)
    if not 2 <= n <= 16 or len(le) != n or len(good) != n:
        return False
    if any(len(r) != n for r in le + app):
        return False
    if any(type(b) != bool for r in le + [good] for b in r):
        return False
    if any(type(x) != int or x not in R for r in app + labels for x in r):
        return False
    if not good[1]:
        return False
    for i in R:
        if not le[i][i] or (good[i] and app[1][i] != 1):
            return False
        for j in R:
            if le[i][j]:
                if good[i] and not good[j]:
                    return False
                for a in R:
                    if le[j][a] and not le[i][a]:
                        return False
                    if not le[app[i][a]][app[j][a]]:
                        return False

    terms = list(dict.fromkeys(lambdas(t)))
    if len(terms) != len(labels):
        return False
    indices = {lam: sorted(free(lam)) for lam in terms}
    table = dict(zip(terms, labels))

    def val(u, env):
        if type(u) == int:
            return env[u]
        if len(u) == 2:
            return app[val(u[0], env)][val(u[1], env)]
        i = 0
        for key in indices[u]:
            i = i * n + env[key]
        return table[u][i]

    if any(len(table[u]) != n ** len(indices[u]) for u in terms):
        return False
    if good[val(t, {})]:
        return False
    for lam in terms:
        for xs in product(R, repeat=len(indices[lam])):
            env = dict(zip(indices[lam], xs))
            v = val(lam, env)
            inner = {i + 1: x for i, x in env.items()}
            for a in R:
                inner[0] = a
                w = val(lam[0], inner)
                if not le[w][app[v][a]]:
                    return False
                if a == 1 and good[w] and not good[v]:
                    return False
    return True
