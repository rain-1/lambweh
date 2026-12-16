"""An independent recurrence on integer-coded normal forms, with directed rounding."""

from decimal import ROUND_CEILING, ROUND_FLOOR, Decimal, localcontext
from functools import cache

from blc import encode
from stripes import family


def calculation(p, k, rounding=None):
    # For closure code n, n//2 counts suspended G parameters.
    scalar = Decimal if rounding else int
    modulus = 10**20

    def crunch(x):
        return x if rounding else x % modulus

    @cache
    def matrix(f, y):
        nf, ny = f // 2 + 1, y // 2 + 1
        n = 1 + nf + ny
        eye = [tuple(scalar(int(i == j)) for j in range(n)) for i in range(n)]
        unit = eye[0]
        xs = eye[1 : nf + 1]
        ys = eye[nf + 1 :]

        def compose(a, b):
            ta, va = a
            tb, vb = b
            out, coefs = matrix(ta, tb)
            basis = [unit] + va + vb
            projected = []
            for r in coefs:
                projected.append(
                    tuple(
                        crunch(sum(c * d for c, d in zip(r, col, strict=True)))
                        for col in zip(*basis, strict=True)
                    )
                )
            return out, projected

        argument = (y, ys)
        if f == 0:
            out, res = argument
        elif f == 1:
            out, res = compose(argument, (y + 2, [(scalar(0),) * n] + ys))
        else:
            v = (0, [(scalar(0),) * n])
            for _ in range(k):
                v = compose(argument, v)
            v = compose(v, (f - 2, xs[1:]))
            for _ in range(p):
                v = compose(argument, v)
            out, res = v
        charge = tuple(
            crunch(x + y + z) for x, y, z in zip(unit, xs[0], res[0], strict=True)
        )
        return out, [charge] + res[1:]

    with localcontext() as ctx:
        ctx.prec = 90
        ctx.Emax = 10**16
        if rounding:
            ctx.rounding = rounding
        # D F contracts once to F F with both F costs zero.
        return crunch(matrix(1, 1)[1][0][0] + scalar(1))


def verify(record):
    p, k = record["p"], record["k"]
    assert record["bits"] == encode(family(p, k))
    lo = calculation(p, k, ROUND_FLOOR)
    hi = calculation(p, k, ROUND_CEILING)
    assert lo.adjusted() + 1 == hi.adjusted() + 1 == record["digits"]
    with localcontext() as ctx:
        ctx.prec = 100
        ctx.Emax = 10**16
        assert (
            Decimal(record["lower"]).scaleb(record["exp"])
            <= lo
            <= hi
            <= Decimal(record["upper"]).scaleb(record["exp"])
        )
    assert calculation(p, k) == int(record["last20"])


if __name__ == "__main__":
    import json

    with open("results/digits.jsonl") as rows:
        for line in rows:
            record = json.loads(line)
            verify(record)
            print(len(record["bits"]), record["digits"])
