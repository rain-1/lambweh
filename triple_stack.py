"""Arithmetic of open and closed projections on the 44-bit holdout. Note 111."""

from dataclasses import dataclass
import argparse
import blc
import head_normal
from stack_induction import X, Y, Z, apply, lift, reach

BITS = "01000110100001100110000111000000111100111010"


@dataclass(frozen=True)
class Summary:
    binders: int
    arity: int
    fixed: bool = False  # external rigid head, otherwise the first binder

    def __post_init__(self):
        if self.binders < 2 or self.arity < 0:
            raise ValueError(self)

    def triple(self):
        k, m = self.binders, self.arity
        if self.fixed:
            return Summary(k + 1, m, True)
        if k < m + 2:
            raise ValueError("the second copy may already be oversaturated")
        return Summary(3 * k - 2 * m, m + 1)

    def wrap(self, operator):
        # W_S U x -> S (B U x). The latter input has a fixed head.
        delayed = Summary(self.binders, self.arity + int(not self.fixed), True)
        body = operator(delayed)
        return Summary(body.binders + 1, body.arity, self.fixed)

    def left(self):
        return self.wrap(Summary.triple).triple().triple()

    def right(self):
        return self.wrap(Summary.left).left().left()


def base():
    # T x = R (B x), where B x z w = x (z w).
    body = Summary(2, 1, True).right()
    return Summary(body.binders + 1, body.arity)


def verify(bits=BITS, compare=False):
    term = blc.parse(bits)
    root, rules = lift(term)
    d, b, h, f = rules
    if root != (d, f) or rules != {
        d: (1, (0, 0)),
        b: (3, (0, (1, 2))),
        h: (2, (0, (b, 1))),
        f: (1, (0, (0, (h, 0)))),
    }:
        raise ValueError("wrong source")
    g = h, f
    a = h, g
    l = g, a
    r = f, g
    t = h, r

    def w(op):
        return apply(b, op, (b, X))

    # No induction hypotheses. All variables below are opaque.
    for src, dst in [
        (root, (r, (r, t))),
        ((r, X), (l, (l, w(l)))),
        ((l, X), (a, (a, w(a)))),
        (apply(a, X, Y, Z), (X, (X, apply(b, X, apply(b, Y, Z))))),
    ]:
        if reach(rules, src, dst) is None:
            raise ValueError((src, dst))
    rows = [base()]
    for _ in range(2):
        u = rows[-1]
        rows.append(u.wrap(Summary.left))
        for _ in range(2):
            rows.append(rows[-1].wrap(Summary.triple))
            rows.append(rows[-1].triple())
            rows.append(rows[-1].triple())
        if rows[-1] != u.right():
            raise ValueError("inconsistent product")
    if compare:
        sig = head_normal.signature(term)
        if (
            sig is None
            or sig.variable != 1
            or rows[-1] != Summary(sig.binders, sig.arguments)
        ):
            raise ValueError(sig)
        print(sig)
    return rows


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--compare", action="store_true", help="also run the ordinary head evaluator"
    )
    for j, row in enumerate(verify(compare=parser.parse_args().compare)):
        print(j, row)
