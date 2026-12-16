"""Cost transducers for G(x) y = x^p (y (x^k I)). See note 8."""

from blc import encode

I = (0, 0)


def family(p, k):
    if min(p, k) < 0:
        raise ValueError
    body = (0,)
    for _ in range(k):
        body = (1, body)
    body = (0, body)
    for _ in range(p):
        body = (1, body)
    return (((0, 0),), ((0, (body,)),))


def wait(v, d):
    return v[0], v[1] + d


def app(u, v):
    a, r = u
    b, s = v
    if a == 0:
        return wait(v, r + 1)
    return 0, r + s - b


def iterate(f, n):
    # Each branch is affine. Square a pair of branches at a time.
    def compose(g, h):
        return lambda v: g(h(v))

    def freeze(g):
        rows = []
        for a in (0, 1):
            b, s = g((a, 0))
            c, t = g((a, 1))
            assert b == c
            rows.append((b, t - s, s))

        def action(v):
            b, m, d = rows[v[0]]
            return b, m * v[1] + d

        return action

    power = freeze(f)
    out = lambda v: v
    while n:
        if n % 2:
            out = freeze(compose(power, out))
        n //= 2
        if n:
            power = freeze(compose(power, power))
    return out


def cost(p, k):
    if min(p, k) < 0:
        raise ValueError
    q = p + k

    def f(v):
        a, r = v
        return 1 - a, (q + 1) * r + (2 if a else q + 4)

    fp = iterate(f, p)
    x = iterate(f, k)(I)

    def b(v):
        return wait(fp(app(v, x)), 1)

    y = iterate(b, k)(I)
    z = wait(iterate(b, p)(app(x, y)), 1)
    a, r = fp(z)
    if a:
        assert p > 0
        tag, d = iterate(f, p - 1)(z)
        assert tag == 0
        r = d + 2
    return 4 + r


if __name__ == "__main__":
    for p in range(4):
        k = 3 - p
        print(encode(family(p, k)), cost(p, k))
