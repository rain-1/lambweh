"""Remove the first argument of the three calls and check the five extra cases.

Note 88. This is a reduction to eight open problems, not a proof of Y Y.
"""

from tromp_nine import NINE, Nine
from tromp_relay import X


class Transfer(Nine):
    def __init__(self):
        super().__init__()
        self.limit = 450000
        self.completed = {}
        self.active = set()

    def O(self, t, v):
        return self.chain(t, self.L(t), self.L(t), self.L(v))

    def J(self, t):
        m = self.chain(t, self.L(t), self.L(self.chain(t, self.L(t))))
        return self.chain(t, self.L(m), self.b)

    def K(self, t, v):
        return self.chain(self.L(t), self.L(self.O(t, v)))

    def parameter(self, p):
        # Extraction is only a guess. Check p = S<r> in full.
        w = self.words
        r = w[w[w[p][0][0]][0][0]][1][0]
        assert w[r][0] == X
        assert self.act(self.s, r) == p
        assert not self.pending and not self.calls
        return r

    def core(self, p):
        u, _ = self.recipe(p)
        h = self.chain(self.x, self.relay((NINE, self.x, u)))
        k = self.K(h, self.x)
        b = self.act(self.s, h)
        assert not self.pending and not self.calls
        # The core assumes N(p) through its literal copy inside u.
        # All calls in the residual test start with Y X X u.
        o = self.O(self.p, self.chain(self.j, self.x))
        self.need(self.act(o, b))
        calls = self.drain()
        assert len(calls) == 117
        assert all(
            len(c) == 9 and c[:2] == (self.x, u) and c[3:] == (self.x,) * 6
            for c in calls
        )
        return k, calls

    def reduce_key(self, key):
        p = key[0]
        assert key == self.recipe(p)[1]
        if p in self.completed:
            return
        if p in self.active:
            raise ValueError("cycle in transfer dependencies")
        self.active.add(p)
        r = self.parameter(p)
        k, calls = self.core(p)
        self.need(self.act(self.J(r), k))
        side = self.drain()
        # The two sets below are necessary consequences of this core.
        from_p = self.fringe(p)[1]
        shared = (side - from_p) & calls
        assert len(shared) == 3
        extra = side - from_p - calls
        groups = {}
        for call in extra:
            groups.setdefault(call[0], set()).add(call)
        for arg, group in sorted(groups.items()):
            # These group keys are necessary since they are in extra.
            # Conversely, each key suffices for its whole group.
            self.reduce_key(self.group_proof(arg, group))
        self.active.remove(p)
        self.completed[p] = (calls, frozenset(groups))

    def first_layer(self, p):
        """Open Y X X u on each third operand. All emitted calls are retained."""
        u, _ = self.recipe(p)
        todo = []
        active = set()
        done = set()
        boundary = set()
        start = self.act(self.act(self.s, self.p))
        assert not self.calls and not self.pending
        for call in self.completed[p][0]:
            todo.append((call, False))
        while todo:
            call, closing = todo.pop()
            if closing:
                active.remove(call)
                done.add(call)
                continue
            if call in done:
                continue
            if call[:2] != (self.x, u):
                boundary.add(call)
                continue
            assert call[3:] == (self.x,) * 6
            if call in active:
                raise ValueError("cycle while expanding third operands")
            active.add(call)
            todo.append((call, True))
            word = start
            # The last six rigid probes can be dropped for N.
            for arg in call[:3]:
                word = self.act(word, arg)
            self.need(word)
            todo.extend((c, False) for c in self.drain())
        assert not active and all(c[0] == p for c in boundary)
        return len(done), boundary


def replay():
    if not __debug__:
        raise RuntimeError("run without -O")
    m = Transfer()
    keys = m.three()
    for key in keys:
        m.reduce_key(key)
    assert not m.active and len(m.completed) == 8
    for p, (_, children) in m.completed.items():
        print("Core", m.volume(p), "extra groups", sorted(map(m.volume, children)))
    return m, keys


if __name__ == "__main__":
    replay()
