"""Rigorous decimal enclosures and residues for long call-by-name evaluations."""

from affine import evaluate
from blc import encode
from stripes import family


class Window:
    precision = 60
    modulus = 10**20

    def __init__(self, lo, hi=None, exp=0, tail=None):
        if hi is None:
            hi = lo
        shift = max(0, len(str(hi)) - self.precision)
        scale = 10**shift
        self.lo = lo // scale
        self.hi = (hi + scale - 1) // scale
        self.exp = exp + shift
        self.tail = (lo if tail is None else tail) % self.modulus

    def __bool__(self):
        return bool(self.hi)

    def __add__(self, other):
        if type(other) == int:
            if not other:
                return self
            other = Window(other)
        if self.exp < other.exp:
            return other + self
        if not other:
            return self
        # When the gap is huge the smaller operand lies in [0,1] in
        # units of the larger operand. No power with a huge exponent is built.
        d = 10 ** min(self.exp - other.exp, self.precision + 2)
        return Window(
            self.lo + other.lo // d,
            self.hi + (other.hi + d - 1) // d,
            self.exp,
            self.tail + other.tail,
        )

    __radd__ = __add__

    def __mul__(self, other):
        if type(other) == int:
            if other == 1:
                return self
            other = Window(other)
        if not self or not other:
            return Window(0)
        return Window(
            self.lo * other.lo,
            self.hi * other.hi,
            self.exp + other.exp,
            self.tail * other.tail,
        )

    __rmul__ = __mul__


def certify(t):
    result = evaluate(t, scalar=Window)
    if not result:
        return None
    w = result["steps"]
    a, b = str(w.lo), str(w.hi)
    if len(a) != len(b) or a[:20] != b[:20]:
        raise ArithmeticError("increase precision")
    return {
        "bits": encode(t),
        "digits": len(a) + w.exp,
        "lower": w.lo,
        "upper": w.hi,
        "exp": w.exp,
        "last20": str(w.tail).zfill(20),
        "maps": result["maps"],
    }


if __name__ == "__main__":
    import sys

    sys.setrecursionlimit(12000)
    import json

    for p, k in [
        (1, 2),
        (3, 2),
        (3, 3),
        (5, 3),
        (5, 12),
        (29, 3),
        (51, 6),
        (117, 6),
        (243, 6),
    ]:
        r = certify(family(p, k))
        if not r:
            raise ValueError((p, k))
        print(json.dumps(dict(p=p, k=k, **r)), flush=True)
