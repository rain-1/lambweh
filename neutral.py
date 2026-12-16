"""Size of full BLC beta-normal forms via neutral holes. See note 10.

Each slot carries a linear expression c + sum(m_i * size_i + h_i * free_i).
Application uses composition, readback inserts a fresh slot under each lambda.
An exception or cutoff is inconclusive.
"""

from functools import cache

from algebra import free


def calculate(term, limit=4000, scalar=int):
    shapes = []

    @cache
    def shape(t, args):
        if len(shapes) >= limit:
            raise OverflowError
        shapes.append((t, args))
        return len(shapes) - 1

    neutral = shape(None, ())
    peak = 0

    @cache
    def width(s):
        if s == neutral:
            return 1
        return sum(width(x) for i, x in shapes[s][1])

    # Value = (shape, tuple of linear forms, one per neutral).
    # A form has 1 constant, then pairs (multiplicity, shifts).
    def plus(a, b):
        return tuple(x + y for x, y in zip(a, b))

    def shift(v):
        u = list(v)
        for i in range(1, len(v), 2):
            u[i + 1] += v[i]
        return tuple(u)

    def compose(row, inputs, one):
        if any(type(x) == int and x.bit_length() > 50000 for x in row):
            raise OverflowError
        out = [row[0] * x for x in one]
        for i, v in enumerate(inputs):
            a, b = row[1 + 2 * i : 3 + 2 * i]
            if a:
                for j, c in enumerate(v):
                    out[j] += a * c
            if b:
                for j in range(1, len(v), 2):
                    out[j + 1] += b * v[j]
        return tuple(out)

    def inst(v, inputs, one):
        s, rows = v
        return s, tuple(compose(row, inputs, one) for row in rows)

    def env_of(s, rows):
        env = {}
        k = 0
        for i, c in shapes[s][1]:
            n = width(c)
            env[i + 1] = c, rows[k : k + n]
            k += n
        return env

    def visit(t, env, one):
        if type(t) == int:
            return env[t]
        if len(t) == 1:
            args = tuple((i, env[i][0]) for i in sorted(free(t)))
            return shape(t[0], args), tuple(r for i, c in args for r in env[i][1])
        f, u = visit(t[0], env, one)
        a, v = visit(t[1], env, one)
        return inst(rule(f, a), u + v, one)

    @cache
    def rule(s, a=None):
        nonlocal peak
        n = width(s) + (0 if a is None else width(a))
        if n > 120:
            raise OverflowError
        peak = max(n, peak)
        if a is None and s != neutral:
            n += 1
        one = (scalar(1),) + (0,) * (2 * n)
        rows = tuple(
            (0,) * (2 * i + 1) + (1,) + (0,) * (2 * (n - i) - 1) for i in range(n)
        )
        if a is None:
            if s == neutral:
                return s, rows
            env = env_of(s, rows)
            env[0] = neutral, (rows[-1],)
            o, v = visit(shapes[s][0], env, one)
            b = inst(rule(o), v, one)[1][0]
            return neutral, (shift((2 + b[0] + 2 * b[-2] + b[-1],) + b[1:-2]),)
        if s == neutral:
            b = inst(rule(a), rows[1:], one)[1][0]
            return neutral, (plus(plus(rows[0], b), plus(one, one)),)
        env = env_of(s, rows)
        env[0] = a, rows[width(s) :]
        return visit(shapes[s][0], env, one)

    try:
        s, v = visit(term, {}, (scalar(1),))
        result = inst(rule(s), v, (scalar(1),))[1][0][0]
        return result, len(shapes), rule.cache_info().currsize, peak
    finally:
        for fn in (shape, width, rule):
            fn.cache_clear()
