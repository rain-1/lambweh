"""The nine-input calculus for Y X and three tests for Y Y. Note 87."""

from head_normal import expose
from tromp_order import X as RIGID
from tromp_order import Y
from tromp_relay import Machine, X

NINE = -1
SIZES = (12147, 12552, 13065)


class Nine(Machine):
    def __init__(self, early=True):
        self.early = early
        super().__init__()
        self.nine = self.relay((NINE,))
        self.yy = self.act(self.j, self.nine)
        self.reset = self.act(self.c, self.chain(self.p, self.b))
        self.alpha = self.chain(self.x, self.reset)
        self.beta = self.act(self.s, self.alpha)
        assert not self.pending and not self.calls

    def feed(self, args, y):
        if args[:1] != (NINE,):
            return super().feed(args, y)
        if self.early and len(args) == 2 and self.words[y][-1] == X:
            # (p,0,y) denotes N(Y X p y). Keep this exact obligation.
            self.calls.add((args[1], 0, y))
            return self.reset
        if len(args) == 9:
            self.calls.add((*args[1:], y))
            return self.x
        return self.relay((*args, y))

    def expand(self, node):
        if isinstance(node, tuple):
            raise TypeError("nine-input calls are leaves, never ordinary pairs")
        return super().expand(node)

    def recipe(self, p):
        f, lift = self.chain, self.L
        A = f(self.p, self.act(self.nine, p))
        b = f(self.box(f(A, A, self.box(A))), self.b)
        h = f(self.x, b)
        r = f(h, lift(h), lift(self.x))
        s = f(h, lift(h), lift(r))
        y = f(A, self.box(s), self.b, self.x)
        assert not self.pending and not self.calls
        # The key contains r literally. No simplification at a boundary.
        assert self.words[y] == self.words[A] + ((s, 1), X)
        assert self.words[s][-1] == (r, 0)
        return r, (p, 0, y)

    def third(self, p):
        """The argument R of Y X p R after the key is opened."""
        r, key = self.recipe(p)
        v = self.word(self.words[key[2]][:-1])
        out = self.act(v)
        expected = self.act(self.s, self.chain(self.x, self.relay((NINE, p, r))))
        assert out == expected
        # This computation only checks the formula. Its side conditions
        # must follow from the literal subterm r and p.
        obligations = self.drain()
        assert obligations <= self.fringe(r)[1] | self.fringe(p)[1]
        return r

    def drain(self):
        side = self.pending[:]
        obligations = self.calls.copy()
        self.pending.clear()
        self.calls.clear()
        for word in side:
            obligations.update(self.fringe(word)[1])
        return obligations

    def reset_test(self, p, call):
        """Given p and r, compare the probed prefix to the base case."""
        op, marker, y = call
        assert (op, marker) == (p, 0)
        row = self.words[y]
        assert row[-1] == X and len(row) > 1
        value = self.act(self.word(row[:-1]))
        if value != self.beta:
            # S⟨X (Y X p u)⟩ with inert u. Locate u only as a candidate.
            words = self.words
            z = words[words[words[value][0][0]][0][0]][1][0]
            args = self.args[words[z][1]]
            assert args[:2] == (NINE, p) and len(args) == 3
            assert self.inert(args[2])
            # Verify the full spelling before using the substitution.
            assert value == self.act(self.s, self.chain(self.x, self.relay(args)))
        return self.drain()

    def group_proof(self, p, group):
        r, key = self.recipe(p)
        assert key in group
        known = self.fringe(r)[1]
        assert len(known) == 8 and known < group
        A = self.chain(self.p, self.act(self.nine, p))
        base = (p, 0, self.chain(A, self.x))
        assert base in known
        assert self.act(A) == self.beta
        assert self.drain() == {(p, 0, self.x)}
        # N(Y X p X) follows from N(p). Both p and r are subterms
        # of the assumed key. Neither remaining test is assumed.
        left = group - known - {key}
        assert len(left) == 2
        for call in left:
            assert self.reset_test(p, call) <= known | {(p, 0, self.x)}
        assert self.third(p) == r
        return key

    def frontier(self):
        words, calls = self.fringe(self.yy)
        groups = {}
        for call in calls:
            assert len(call) in (3, 9)
            if len(call) == 9:
                assert call[1] == self.beta and call[3:] == (self.x,) * 6
            groups.setdefault(call[0], set()).add(call)
        assert len(words) == 1749 and len(groups) == 20
        assert all(len(group) == 11 for group in groups.values())
        return groups

    def three(self):
        groups = self.frontier()
        chosen = []
        covered = set()
        for size in SIZES:
            (p,) = (p for p in groups if self.volume(p) == size)
            chosen.append(self.group_proof(p, groups[p]))
            covered.update(groups[p])
            # N(p) follows from the key. Its necessary consequences
            # include applications from other groups.
            covered.update(self.fringe(p)[1])
        assert set.union(*groups.values()) <= covered
        return chosen


def replay():
    if not __debug__:
        raise RuntimeError("run without -O")
    head, _ = expose(((Y, 0), (RIGID,)), 10000)
    assert tuple(head) == (16, 96, 9, RIGID, 1)
    raw = Nine(early=False)
    words, calls = raw.fringe(raw.yy)
    assert (len(words), len(calls)) == (5589, 600)
    assert all(len(c) == 9 and c[3:] == (raw.x,) * 6 for c in calls)
    print("Before early exits", len(words), "words,", len(calls), "calls")
    m = Nine()
    chosen = m.three()
    print("After early exits: 20 groups of 11. Three sufficient keys:")
    for p, _, y in chosen:
        print("operator", m.volume(p), "operand", m.volume(y))
    return m, chosen


if __name__ == "__main__":
    replay()
