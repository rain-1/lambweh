"""Standalone minimum check for the 25-bit obstructions (note 81).

Only Python's standard library. The impossibility argument and the induction
for D B are in the paper. Neither solver output nor the ledger is an input.
"""

from functools import cache
from itertools import product

D = ((0, 0),)
A = ((0, (1,)),)
B = ((0, (0, (1,))),)
C = (((0, (1,)), 0),)
E = (((0, 0), 0),)
FIVE = {(D, B), (D, C), (A, E), (B, D), (C, D)}

# Explicit full application matrices, from smallest operator to largest.
PAIR = ((0, 0, 0), (0, 0, 2), (2, 2, 2))
DROP = ((0, 0, 0, 0), (0, 0, 3, 3), (1, 1, 3, 3), (3, 3, 3, 3))
LOW = ((0, 0, 0, 0), (0, 0, 3, 3), (0, 1, 3, 3), (3, 3, 3, 3))
JUMP = ((0, 0, 0, 0), (0, 0, 2, 3), (1, 1, 2, 3), (3, 3, 3, 3))
TABLES = (PAIR, DROP, LOW, JUMP)


@cache
def trees(n, k=0):
    if n < 2:
        return ()
    out = [n - 2] if n - 2 < k else []
    out.extend((u,) for u in trees(n - 2, k + 1))
    for j in range(2, n - 3):
        out.extend(product(trees(j, k), trees(n - 2 - j, k)))
    return tuple(out)


def bits(u):
    if type(u) == int:
        return "1" * (u + 1) + "0"
    return ("00" if len(u) == 1 else "01") + "".join(map(bits, u))


def step(t):
    if len(t) == 1:
        return None
    f, x = t
    if len(f) == 2:
        return step(f), x

    # Every redex contracted on the closed head spine has a closed operand.
    def replace(u, k):
        if type(u) == int:
            return x if u == k else u - (u > k)
        return tuple(replace(v, k + (len(u) == 1)) for v in u)

    return replace(f[0], 0)


def value(t, table, env=()):
    if type(t) == int:
        return env[t]
    if len(t) == 2:
        return table[value(t[0], table, env)][value(t[1], table, env)]
    body = [value(t[0], table, (q,) + env) for q in range(len(table))]
    return next(
        f for f, row in enumerate(table) if f and all(x <= y for x, y in zip(body, row))
    )


def check():
    if not __debug__:
        raise RuntimeError("run the exhaustive check with assertions enabled")
    for table in TABLES:
        top = len(table) - 1
        assert table[0] == (0,) * len(table) and table[-1] == (top,) * len(table)
        for row in (*table, *zip(*table)):
            assert tuple(sorted(row)) == row and len(row) == top + 1
    seen = set()
    counts = []
    for n in range(4, 26):
        halts = proofs = 0
        for t in trees(n):
            word = bits(t)
            assert len(word) == n and word not in seen
            seen.add(word)
            u = t
            for _ in range(32):
                u = step(u)
                if u is None:
                    halts += 1
                    break
            else:
                if any(value(t, a) == 0 for a in TABLES):
                    proofs += 1
                else:
                    assert t in FIVE
        residual = len(trees(n)) - halts - proofs
        counts.append([n, len(trees(n)), halts, proofs, residual])
    assert sum(r[4] for r in counts) == len(FIVE)
    assert sum(r[1] for r in counts) == 33382
    # Four syntactic cycles. The growing fifth example has a separate induction.
    for t, start, period in [
        ((D, C), 2, 2),
        ((A, E), 1, 2),
        ((B, D), 1, 3),
        ((C, D), 3, 1),
    ]:
        u = t
        for _ in range(start):
            u = step(u)
        v = u
        for _ in range(period):
            v = step(v)
        assert v == u and u is not None
    # After one head contraction these three have finite-chain proofs.
    after = ((0, 0, 0, 0), (0, 0, 1, 3), (1, 1, 1, 3), (3, 3, 3, 3))
    flat = ((0, 0, 0, 0), (0, 0, 0, 3), (1, 1, 1, 3), (3, 3, 3, 3))
    assert value(step((A, E)), flat) == 0
    assert value(step((B, D)), after) == value(step((C, D)), after) == 0
    return counts


if __name__ == "__main__":
    for row in check():
        print(*row)
    print("exceptions", *sorted(map(bits, FIVE)), sep="\n")
