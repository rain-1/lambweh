"""Exact weak-head costs for D F_k where F_k x = x (λy. y^k (x I))."""

from blc import encode
from closures import count_steps
from retry import krivine


def family(k):
    if k < 0:
        raise ValueError("negative iterate")
    body = (1, (0,))
    for _ in range(k):
        body = (0, body)
    return (((0, 0),), ((0, (body,)),))


def series(k, n):
    return n if k == 1 else (pow(k, n) - 1) // (k - 1)


def cost(k):
    if k < 0:
        raise ValueError("negative iterate")
    if k == 0:
        return 6
    # B applied to a term that reaches B in k+3 steps.
    first = 1 + k**k + (2 * k + 5) * series(k, k)
    # E on B-like arguments and on I-like arguments, respectively.
    m = series(k, k)
    b = 1 + k ** (k - 1) * first + (k + 2) * series(k, k - 1)
    a = 2 * k + 4
    # Starting from F I, each pair of E applications preserves shape.
    r = k * m
    pairs = k // 2
    t = 2 * r**pairs + (k * b + a) * series(r, pairs)
    return 4 + (m * t + b if k % 2 else t)


if __name__ == "__main__":
    import csv
    import sys

    writer = csv.writer(sys.stdout)
    writer.writerow(["k", "bits", "steps", "cached_closures"])
    for k in range(33):
        t = family(k)
        n = cost(k)
        result = count_steps(t, 2000000)
        assert result and result[0] == n, (k, result, n)
        if k <= 3:
            assert krivine(t, limit=n, transitions=1000000) == n
        writer.writerow([k, encode(t), n, result[1]])
