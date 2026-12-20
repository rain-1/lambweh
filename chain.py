"""Finite ordered application models for weak head and Church inputs (note 75)."""

from functools import lru_cache


class Outside(Exception):
    pass


class Chain:
    def __init__(self, height=2, penalty=None, identity=False):
        # 0 = impossible return. Top = no information.
        if not 1 <= height <= 8:
            raise ValueError(height)
        top = self.top = height + 1
        self.labels = range(top + 1)
        if penalty is None:
            penalty = [max(0, q - 1) for q in range(top)] + [top]
        if len(penalty) != top + 1 or any(
            type(x) != int or x not in self.labels for x in penalty
        ):
            raise ValueError(penalty)
        self.app = tuple(
            tuple(
                0
                if f == 0
                else top
                if f == top
                else max(f - 1, q if identity and f == height else p)
                for q, p in enumerate(penalty)
            )
            for f in self.labels
        )
        # Least positive label above every possible body result.
        if any(a > b for lo, hi in zip(self.app, self.app[1:]) for a, b in zip(lo, hi)):
            raise ValueError("application must be monotone in its function")
        self.need = tuple(
            tuple(
                next(f for f in range(1, top + 1) if self.app[f][q] >= v)
                for v in self.labels
            )
            for q in self.labels
        )

    def abstract(self, values):
        return max(self.need[q][v] for q, v in enumerate(values))

    def numeral_orbit(self):
        # rows[f][x] = label of f^n x. Exact finite state recurrence.
        rows = tuple(tuple(self.labels) for _ in self.labels)
        seen = {}
        out = []
        while rows not in seen:
            seen[rows] = len(out)
            out.append(self.abstract(self.abstract(row) for row in rows))
            rows = tuple(
                tuple(self.app[f][v] for v in row) for f, row in enumerate(rows)
            )
        return out, seen[rows]

    def value(self, t, budget=2500):
        @lru_cache(maxsize=budget)
        def walk(u, env):
            nonlocal budget
            budget -= 1
            if budget < 0:
                raise Outside
            if type(u) == int:
                return env[u]
            if len(u) == 2:
                f = walk(u[0], env)
                return f if f in (0, self.top) else self.app[f][walk(u[1], env)]
            ans = 1
            for q in self.labels:
                ans = max(ans, self.need[q][walk(u[0], (q,) + env)])
                if ans == self.top:
                    break
            return ans

        try:
            return walk(t, ())
        except (Outside, RecursionError):
            return self.top
        finally:
            walk.cache_clear()

    def church(self, t):
        """One sufficient divergence flag per input, followed by cycle start."""
        f = self.value(t)
        orbit, j = self.numeral_orbit()
        return [self.app[f][x] == 0 for x in orbit], j


def pair(t):
    """Compile the height-one table. Evaluate every binder only at 1."""
    if type(t) == int:
        return 1
    if len(t) == 1:
        return 1 if pair(t[0]) == 0 else 2
    v = pair(t[0])
    if v != 1:
        return v
    return 0 if pair(t[1]) <= 1 else 2


def prove(t):
    from algebra import free

    if free(t):
        return
    if pair(t) == 0:
        return {"rule": "chain", "height": 1}
    for height in (2, 3):
        if Chain(height).value(t) == 0:
            return {"rule": "chain", "height": height}


def reduced(t):
    """The measured post-simplification rule. Never interpret an open variable as closed."""
    from algebra import free
    from nf_reduce import shrink
    from weight import weight

    if free(t):
        return
    u = shrink(t)
    if pair(u) == 0:
        rule = "pair"
    elif weight(u) == 0:
        rule = "weight"
    elif Chain(2).value(u) == 0:
        rule = "chain2"
    else:
        return
    return {"rule": "reduced_chain", "method": rule}


def church_tail(f, height=1):
    """Prove WHNF divergence for individual inputs plus a complete tail.

    The final flag covers every n >= height+1. A false flag is unknown.
    """
    from algebra import free
    from induction import trace
    from refine import bounded

    if free(f):
        raise ValueError("closed function required")
    model = Chain(height)
    out = [False] * (model.top + 1)

    def specialize(t):
        nonlocal fuel
        fuel -= 1
        if fuel < 0:
            raise Outside
        if t == -1:
            return numeral
        if type(t) == int:
            return t
        if len(t) == 2 and type(t[0]) == tuple and len(t[0]) == 2 and t[0][0] == -1:
            a = specialize(t[0][1])
            x = specialize(t[1])
            for _ in range(n):
                x = a, x
            return x
        return tuple(map(specialize, t))

    body = 0
    prefixes = list(trace((f, -1), 5))
    for n in range(model.top + 1):
        numeral = ((body,),)
        body = 1, body
        for p in prefixes:
            try:
                fuel = 500
                t = specialize(p)
                if bounded(t) and (pair(t) if height == 1 else model.value(t)) == 0:
                    out[n] = True
                    break
            except (Outside, RecursionError):
                continue
    return out
