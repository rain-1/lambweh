"""Translate two lambda-I families to a calculus of finite trees. Note 52."""

import argparse

from blc import parse
from indexed import X, Y, reaches, trace
from induction import split
from nonerasing import nonerasing


def family(t):
    if not nonerasing(t):
        return
    for cut, u in trace(t, 8):
        if type(u) != tuple or len(u) != 2 or u[0] != u[1]:
            continue
        for outer, v in trace((u[0], X)):
            h, args = split(v)
            if h != X or not args:
                continue
            if len(args) == 2 and args[1] == X:
                kind, delay = "left", args[0]
            elif len(args) == 1 and split(args[0])[0] == X and len(split(args[0])[1]) == 1:
                kind, delay = "right", args[0][1]
            else:
                continue
            inner = reaches((delay, Y), (X, (((Y, (0, 1)),),)))
            if inner:
                return kind, [cut, outer, inner]


class Machine:
    """A tree is interned by its constructor and children. No size estimates."""

    def __init__(self, kind):
        if kind not in ("left", "right"):
            raise ValueError(kind)
        self.kind = kind
        self.table = {}
        self.nodes = []
        self.leaves = []
        self.clean = []
        self.a = self.node("A")
        self.f = self.node("F")
        self.hf = self.node("H", self.f)
        self.x = self.y = self.f
        self.pending = []
        self.steps = 0
        self.copies = 0

    def node(self, tag, i=None, j=None):
        key = tag, i, j
        if key not in self.table:
            kids = [v for v in (i, j) if v is not None]
            self.table[key] = len(self.nodes)
            self.nodes.append(key)
            self.leaves.append((tag == "A") + sum(self.leaves[v] for v in kids))
            self.clean.append(tag not in ("F", "H") and all(self.clean[v] for v in kids))
        return self.table[key]

    def h(self, x):
        if x == self.hf:
            return self.a
        if self.nodes[x][0] == "D":
            return self.node("E", self.nodes[x][1])
        return self.node("H", x)

    def step(self):
        node, y = self.node, self.y
        tag, u, v = self.nodes[self.x]
        self.steps += 1
        if tag == "S":
            self.pending.append(u)
            self.x, self.y = y, v
            return
        if tag == "F":
            # Negative indices encode right operands only in the finite prefix.
            self.pending.append(~y if self.kind == "left" else y)
            self.x, self.y = y, self.h(y)
            return
        if tag == "H":
            self.x, self.y = u, node("D", y)
            return
        if tag == "A":
            self.copies += 1
            d = node("D", y)
            first = y if self.kind == "left" else d
            result = node("S", first, node("S", d, node("E", d)))
        elif tag == "D":
            result = node("S", u, y)
        elif tag == "E":
            result = node("S", u, node("D", y))
        else:
            raise ValueError(tag)
        if not self.pending:
            self.x, self.y = result, None
            return
        z = self.pending.pop()
        self.x, self.y = (z, result) if z >= 0 else (result, ~z)

    def enter(self):
        for _ in range(100):
            if self.y is None:
                break
            if self.clean[self.x] and self.clean[self.y] and all(
                z >= 0 and self.clean[z] for z in self.pending
            ):
                return self.steps
            self.step()
        raise ValueError("no pure tree state")

    def mass(self):
        return (self.leaves[self.x] + (0 if self.y is None else self.leaves[self.y])
                + sum(self.leaves[z] for z in self.pending))

    def trial(self, budget):
        prefix = self.enter()
        initial = self.mass()
        before = self.copies
        for _ in range(budget):
            if self.y is None:
                break
            self.step()
        return dict(prefix=prefix, initial=initial, steps=self.steps - prefix,
                    duplications=self.copies - before, pending=len(self.pending),
                    trees=len(self.nodes), floor_log2_leaves=self.mass().bit_length() - 1,
                    full="halt" if self.y is None else "unknown")


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("bits", nargs="+")
    cli.add_argument("--steps", type=int, default=100000)
    args = cli.parse_args()
    for bits in args.bits:
        proof = family(parse(bits))
        if proof:
            kind, prefix = proof
            print(kind, prefix, Machine(kind).trial(args.steps))
        else:
            print("outside family", bits)
