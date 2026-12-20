"""Symbolic proof for a recurring 548-letter operator. Note 86."""

from tromp_shield import Shield, last


def row(m, p):
    return tuple((p, v) for v in (m.x, m.d, m.d2, m.fourth(p)))


def wrapper(m, p):
    """F(p), built without side conditions."""
    x, b = m.x, m.b
    cat, box, lift = m.chain, m.box, m.L

    def g(t):
        return cat(x, box(cat(t, t, box(t))), b)

    def j(t):
        return cat(t, lift(cat(t, lift(t), lift(cat(t, lift(t))))), b)

    def o(t, v):
        return cat(t, lift(t), lift(t), lift(v))

    a = g(cat(m.p, b))
    u = g(cat(m.p, m.relay((p,))))
    t = cat(a, lift(u), lift(o(u, j(u))))
    v = cat(a, lift(t), b, b)
    w = cat(a, lift(cat(a, lift(a), lift(v))), b, b)
    out = cat(box(cat(lift(a), lift(o(a, w)))), b, b)
    assert not m.calls and not m.pending
    return out


class Symbolic(Shield):
    """Q has unknown behavior. Never use a relay equation for its tag."""

    def __init__(self):
        super().__init__()
        self.q = self.relay((-1,))

    def feed(self, args, y):
        if args == (-1,):
            raise AssertionError("cannot compute Q applied to an argument")
        return super().feed(args, y)

    def expand(self, node):
        if node == self.q:
            # N(Q) is the first of the four assumptions, N(Q X).
            return ()
        return super().expand(node)


def theorem():
    if not __debug__:
        raise RuntimeError("run without -O")
    m = Symbolic()
    q = m.q
    f = wrapper(m, q)
    assert m.volume(f) == 548
    vt = m.chain(m.p, m.L(m.p), m.t)
    base = set(row(m, q))
    tests = row(m, f)
    sizes = []
    for i, pair in enumerate(((vt, q), *tests)):
        needed = m.consequences(pair)
        # consequences() includes the root. Reject even a direct recursive
        # edge by inspecting the children separately.
        calls = set()
        for child in m.expand(pair):
            calls.update(m.fringe(child)[1])
        assert calls == (base | set(tests[:3]) if i == 4 else base)
        assert not m.pending and not m.calls
        sizes.append(len(needed))
    return sizes


def census(size):
    m = Shield("off")
    pair = last(m, size)
    calls = {k for k in m.consequences(pair) if isinstance(k, tuple)}
    groups = {p for p, _ in calls} - {pair[0]}
    assert calls == set(row(m, pair[0])).union(*(row(m, p) for p in groups))
    # Enumerate candidates from the existing one-argument relays.
    candidates = {wrapper(m, a[0]) for a in list(m.args.values()) if len(a) == 1}
    return len(groups & candidates), len(groups)


class Compressed(Shield):
    """Use the theorem on exact matches only. No expansion of Q here."""

    def __init__(self):
        self.parents = {}
        self.scanned = 0
        self.hits = 0
        super().__init__()

    def expand(self, node):
        if isinstance(node, tuple) and node not in self.edges:
            while self.scanned < len(self.args):
                args = self.args[self.scanned + 3]
                self.scanned += 1
                if len(args) == 1:
                    self.parents[wrapper(self, args[0])] = args[0]
            p, _ = node
            if p in self.parents and node in row(self, p):
                self.edges[node] = row(self, self.parents[p])
                self.hits += 1
        return super().expand(node)


if __name__ == "__main__":
    from tromp_shield import check

    print("Symbolic sizes", theorem())
    for size in (28295, 52235):
        print(size, "matches / groups", census(size))
    m = Compressed()
    print("Direct proof (states, height)", check(m, m.root), "hits", m.hits)
