"""Check full normal form sizes by evaluating on numeric basis inputs.

No symbolic coefficient manipulations. Each slot has a size and a count of
free occurrences. Use modulus for very large results. See note 10.
"""

from functools import cache


def check(term, modulus=None):
    # Each value is a tree of closures. A neutral leaf has shape None.
    def reduce(x):
        return x % modulus if modulus else x

    @cache
    def uses(t):
        if type(t) == int:
            return {t}
        if len(t) == 1:
            return {i - 1 for i in uses(t[0]) if i}
        return uses(t[0]) | uses(t[1])

    def unpack(v):
        if v[0] is None:
            return None, v[1]
        parts = []
        fields = ()
        for i, x in v[1]:
            shape, params = unpack(x)
            parts.append((i, shape))
            fields += params
        return (v[0], tuple(parts)), fields

    def pack(s, it):
        if s is None:
            return None, (next(it), next(it))
        return s[0], tuple((i, pack(child, it)) for i, child in s[1])

    def act(op, *values):
        parts = [unpack(v) for v in values]
        args = sum((p for _, p in parts), ())
        shape, base, columns = sample(op, tuple(s for s, _ in parts), len(args))
        ans = list(base)
        for a, col in zip(args, columns, strict=True):
            if a:
                for i, x in enumerate(col):
                    ans[i] = reduce(ans[i] + x * a)
        return pack(shape, iter(ans))

    def evaluate(t, env):
        if type(t) == int:
            return env[t]
        if len(t) == 1:
            return t[0], tuple((i, env[i]) for i in sorted(uses(t)))
        return act(apply, evaluate(t[0], env), evaluate(t[1], env))

    def body(f, x):
        return evaluate(f[0], {0: x, **{j + 1: v for j, v in f[1]}})

    def apply(f, x):
        if f[0] is not None:
            return body(f, x)
        b, r = f[1]
        a, q = act(quote, x)[1]
        return None, (reduce(b + 2 + a), reduce(r + q))

    def lift(v):
        if v[0] is None:
            b, r = v[1]
            return None, (reduce(b + r), r)
        return v[0], tuple((i, lift(x)) for i, x in v[1])

    def quote(v):
        if v[0] is None:
            return v
        f = lift(v)
        # Read the body twice. How often does this binder get used?
        b, r = act(quote, body(f, (None, (2, 1))))[1]
        c, _ = act(quote, body(f, (None, (3, 1))))[1]
        return None, (reduce(2 + b), reduce(r - (c - b)))

    @cache
    def sample(op, shapes, n):
        def run(k):
            it = iter(int(j == k) for j in range(n))
            return unpack(op(*(pack(s, it) for s in shapes)))

        target, base = run(-1)
        cols = []
        for i in range(n):
            out, values = run(i)
            if out != target:
                raise ValueError("shape depends on input")
            cols.append(tuple(reduce(v - b) for v, b in zip(values, base, strict=True)))
        return target, base, cols

    try:
        return act(quote, evaluate(term, {}))[1][0]
    finally:
        sample.cache_clear()
        uses.cache_clear()
