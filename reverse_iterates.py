"""Normal forms for the reversed iterator family from the sweep. Note 131."""

from functools import cache

import blc
import digits

I = (0,)
G = (((0, 0), ((0, I), 0)),)


def power(y, p, x):
    for _ in range(p):
        x = y, x
    return x


def family(p):
    if p < 1:
        raise ValueError(p)
    return G, ((power(0, p, 1),),)


def layers(p):
    """Return the index operation on layers, with an explicit decreasing measure."""
    if p < 1:
        raise ValueError(p)

    @cache
    def act(i, j):
        if not i:
            return j
        x = i - 1
        for _ in range(p):
            if (max(j, x), x) >= (max(i, j), j):
                raise ArithmeticError("nondecreasing subcall")
            x = act(j, x)
        if x >= max(i, j):
            raise ArithmeticError("layer bound")
        return x

    return act


def output_index(p):
    if p < 1:
        raise ValueError(p)
    if p <= 2:
        return p
    return p - 1 if p % 2 else 0


def search(t):
    if type(t) != tuple or len(t) != 2 or t[0] != G:
        return
    a = t[1]
    if type(a) != tuple or len(a) != 1 or type(a[0]) != tuple or len(a[0]) != 1:
        return
    x = a[0][0]
    p = 0
    while type(x) == tuple and len(x) == 2 and x[0] == 0:
        p += 1
        x = x[1]
    if x == 1 and p:
        i = output_index(p)
        return {
            "rule": "reverse_iterates",
            "power": p,
            "index": i,
            "bits": 4 + i * (2 + 4 * p),
        }


if __name__ == "__main__":
    for p in range(1, 11):
        t = family(p)
        proof = search(t)
        x = 2 * p - 1
        act = layers(p)
        for _ in range(p - 1):
            x = act(p, x)
        if x != proof["index"]:
            raise ArithmeticError(p)
        cost = digits.certify(t)
        print(p, len(blc.encode(t)), x, proof["bits"], cost["digits"], cost["maps"])
