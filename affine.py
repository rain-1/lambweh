"""Calculate full call-by-name costs by affine maps on closure trees."""

from algebra import free


def shape(v):
    body, env, _ = v
    return body, tuple((i, shape(x)) for i, x in env)


def flatten(v):
    yield v[2]
    for _, x in v[1]:
        yield from flatten(x)


def decorate(s, rows):
    body, env = s
    row = next(rows)
    return body, tuple((i, decorate(child, rows)) for i, child in env), row


def width(s):
    return 1 + sum(width(x) for i, x in s[1])


def evaluate(t, budget=500, *, charges=None, scalar=int):
    cache = {}
    active = set()
    peak = 0

    def interpret(expr, env):
        if type(expr) == int:
            return env[expr]
        if len(expr) == 1:
            return expr[0], tuple((i, env[i]) for i in sorted(free(expr))), zero
        f, x = (interpret(a, env) for a in expr)
        out, rows = compile_pair(shape(f), shape(x))
        vectors = [unit, *flatten(f), *flatten(x)]

        def compose(row):
            acc = [0] * len(zero)
            for a, v in zip(row, vectors, strict=True):
                if a:
                    for j, b in enumerate(v):
                        if (
                            type(a) == int
                            and type(b) == int
                            and a.bit_length() + b.bit_length() > 2000000
                        ):
                            raise OverflowError
                        acc[j] += a * b
            return tuple(acc)

        return decorate(out, map(compose, rows))

    def compile_pair(f, x):
        nonlocal zero, unit, peak
        key = f, x
        if key in cache:
            return cache[key]
        if key in active or len(cache) + len(active) >= budget:
            raise OverflowError
        active.add(key)
        n = 1 + width(f) + width(x)
        if n > 40:
            raise OverflowError
        peak = max(peak, n)
        old = zero, unit
        zero = (scalar(0),) * n
        basis = iter(tuple(scalar(int(j == i)) for j in range(n)) for i in range(n))
        unit = next(basis)
        body, captured, charge = decorate(f, basis)
        env = {i + 1: v for i, v in captured}
        env[0] = decorate(x, basis)
        result = interpret(body, env)
        rows = list(flatten(result))
        rate = 1 if charges is None else charges.get((body,), 0)
        rows[0] = tuple(
            a + b * rate + c for a, b, c in zip(rows[0], unit, charge, strict=True)
        )
        cache[key] = shape(result), rows
        active.remove(key)
        zero, unit = old
        return cache[key]

    zero, unit = (scalar(0),), (scalar(1),)
    try:
        result = interpret(t, {})
        return {
            "rule": "affine",
            "steps": result[2][0],
            "maps": len(cache),
            "width": peak,
        }
    except (RecursionError, OverflowError):
        return None
