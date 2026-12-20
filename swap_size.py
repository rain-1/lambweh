"""An independent symbolic normalizer for the swap/square words of note 122."""

from functools import cache
from typing import NamedTuple

import blc


class Weight(NamedTuple):
    # For slots A,B, multiplicities l,r and total lifts p,q.
    # bits = constant + l*bits(A) + p*free(A) + r*bits(B) + q*free(B).
    nodes: int = 0
    bits: int = 0
    l: int = 0
    r: int = 0
    p: int = 0
    q: int = 0

    def fill(self, x, y=None):
        if y is None:
            y = Weight()
        c, d, a, b, m, n = self
        return Weight(
            c + a * x.nodes + b * y.nodes,
            d + a * x.bits + b * y.bits,
            a * x.l + b * y.l,
            a * x.r + b * y.r,
            a * x.p + b * y.p + m * x.l + n * y.l,
            a * x.q + b * y.q + m * x.r + n * y.r,
        )


A = Weight(l=1)
B = Weight(r=1)
G = ((((0, (2, (2, 1))),),),)
F = (((0, G), 0),)
SOURCE = (((0, 0),), F)


def act(left, right):
    x, a = left
    y, b = right
    word, weight = execute(x, y)
    return word, weight.fill(a, b)


@cache
def execute(x, y):
    # The empty word ends in G. A final N instead denotes a neutral.
    if x == "N":
        return "N", Weight(1, 2, 1, 1).fill(A, quote(y).fill(B))
    if not x:
        return "U" + y, B
    u = x[1:], A
    if x[0] == "C":
        return act((y, B), u)
    word, weight = act(u, act(u, (y, B)))
    return "C" + word, weight


@cache
def quote(word):
    if word == "N":
        return A
    if not word:
        return Weight(10, len(blc.encode(G)))
    if word[0] == "C":
        # λz.z t. Shift old free indices under z.
        return Weight(3, 6, 1, 0, 1).fill(quote(word[1:]))
    # U(t) = λy.C(t(t y)). B denotes y temporarily.
    z, c = execute(word, "N")
    w = quote(z).fill(c)
    return Weight(w.nodes + 1 + w.r, w.bits + 2 + 2 * w.r + w.q, w.l, 0, w.p + w.l)


def size(n):
    if n < 0:
        raise ValueError(n)
    v = quote("C" + "CUU" * n)
    assert not any(v[2:])
    return v.nodes, v.bits


if __name__ == "__main__":
    print(blc.encode(SOURCE))
    for n in range(5):
        print(n, *size(n))
    print(execute.cache_info(), quote.cache_info())
