"""Nested-call projection and formal return experiments. Notes 44 and 45."""

import argparse
from collections import Counter

import blc

BITS = "01000110100001011000011100000011110011101010"
F, B = "F", "B"


def prefix(bits=BITS):
    """Find a nested F call of the form Z [[Z]], where Z ends in F."""
    dup = ((0, 0),)
    f = (((0, ((1, (((2, (1, 0)),),)),)), 0),)
    if blc.parse(bits) != (dup, f):
        raise ValueError("expected the lambda-I example in note 44")
    return entry()


def entry():
    """Find the restart seed in the abstract computation F F."""
    actions = 0

    class Found(Exception):
        pass

    def apply(w, x):
        nonlocal actions
        for c in reversed(w):
            actions += 1
            if actions > 100:
                raise ValueError("entry not found")
            if c == F:
                z = x[:-1]
                if z and z[-1] == F and x[-1] == (z,):
                    raise Found(actions, x)
                x = apply(apply(x, x + (B,)), x)
            elif c == B:
                x = (x,)
            else:
                x = c + x
        return x

    try:
        apply((F,), (F,))
    except Found as hit:
        return hit.args
    raise ValueError("no entry")


def strip(w):
    if not w or any(type(c) != tuple for c in w):
        raise ValueError("cannot strip this word")
    return tuple(a for c in w for a in c)


def direct(w):
    """Perform one projected step while retaining the actual words."""
    if F in w:
        v, x = w, w + (B,)
    else:
        v = strip(w)
        x = v + (w,)
    for c in reversed(v):
        if c == F:
            return x
        x = (x,) if c == B else c + x
    raise ValueError("no exposed call")


class Machine:
    """Intern compositions of B and left multiplications by projected words."""

    def __init__(self):
        self.ids = {}
        self.terms = []
        self.identity = self.intern(())

    def intern(self, f):
        if f not in self.ids:
            self.ids[f] = len(self.terms)
            self.terms.append(f)
        return self.ids[f]

    def append(self, h, tag):
        f = self.terms[h]
        if not f or f[-1] == B:
            return self.intern(f + (tag,))
        if tag != B:
            return self.intern(f[:-1] + (self.product(f[-1], tag),))
        n, g = f[-1]
        if not n:
            return self.intern(f + (B,))
        left = self.append(self.intern(f[:-1]), B)
        return self.intern(self.terms[left] + ((n - 1, g),))

    def product(self, x, y):
        n, f = x
        m, g = y
        if m <= n:
            return y
        return n, self.append(f, (m - n - 1, g))

    def action(self, h, x):
        for c in reversed(self.terms[h]):
            x = (x[0] + 1, x[1]) if c == B else self.product(c, x)
        return x

    def project(self, w):
        depth = 0
        while F not in w:
            w = strip(w)
            depth += 1
        h = self.identity
        for c in w[len(w) - w[::-1].index(F) :]:
            h = self.append(h, B if c == B else self.project(c))
        return depth, h

    def step(self, x):
        n, f = x
        if n not in (0, 1):
            raise ValueError("projection inconclusive at depth " + str(n))
        return self.action(f, (0, self.append(f, B if not n else (1, f))))

    def shape(self, x):
        return "".join(B if c == B else str(c[0]) for c in self.terms[x[1]])

    def layers(self, f):
        k = 0
        while True:
            op = self.terms[f]
            if len(op) != 1 or type(op[0]) != tuple or op[0][0]:
                return k, f
            k += 1
            f = op[0][1]


class Parametric(Machine):
    """Keep Q uninterpreted. Stop before its action would be required."""

    def __init__(self):
        super().__init__()
        self.q = self.intern(("Q",))

    def append(self, h, tag):
        if h == self.q:
            return self.intern(("Q", tag))
        return super().append(h, tag)

    def first_use(self, layers, limit):
        h = self.q
        for _ in range(layers):
            h = self.intern(((0, h),))
        x = (0, h)
        for i in range(limit + 1):
            f = self.terms[x[1]]
            if f[:1] == ("Q",):
                if x[0] or len(f) != 2 or type(f[1]) != tuple or f[1][0]:
                    raise ValueError("unexpected return shape")
                return i
            if i < limit:
                x = self.step(x)
                if x[0]:
                    raise ValueError("unexpected positive depth")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("steps", nargs="?", type=int, default=100000)
    parser.add_argument("--layers", type=int, help="trace a symbolic suffix Q instead")
    args = parser.parse_args()
    if args.steps < 0:
        parser.error("negative step count")
    if args.layers is not None:
        if args.layers < 1:
            parser.error("at least one layer required")
        j = Parametric().first_use(args.layers, args.steps)
        if j is None:
            print("no use through", args.steps)
        else:
            print("first use at", j, "with Q followed by one rank-zero multiplier")
        return
    actions, w = prefix()
    m = Machine()
    x = m.project(w)
    print("prefix actions", actions, "initial", x[0], m.shape(x))
    hist = Counter()
    depths = Counter()
    for i in range(args.steps):
        hist[x[0], m.shape(x)] += 1
        depths[x[0]] += 1
        if x[0]:
            print("depth", x[0], "at", i, "layers", m.layers(x[1])[0])
        x = m.step(x)
    print("transitions", args.steps, "distinct outer shapes", len(hist))
    print("depths", dict(depths))
    print("full normalization unknown")


if __name__ == "__main__":
    main()
