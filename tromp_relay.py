"""Extract four tests per operator and compare them. Notes 83–84.

Words use the C alphabet of tromp_words.py. Here a letter can also be
the four-place relay of note 71 with zero to three saved arguments.
A proof node is a word ID or an application pair of word IDs.
"""

import argparse
from functools import cache

from tromp_words import Limit

X, C = 1, 2


class Machine:
    def __init__(self, limit=230000):
        self.limit = limit
        self.words = [()]
        self.ids = {}
        self.args = {}
        self.tags = {}
        self.edges = {}
        self.pending = []
        self.calls = set()
        self.x = self.word((X,))
        self.b = self.word(((0, 1),))
        self.c = self.word((C,))
        self.s = self.chain(self.c, self.c, self.box(self.c), self.b)
        self.p = self.chain(self.s, self.box(self.x))
        m = self.L(self.x)
        self.d = self.chain(m, m, self.box(self.chain(m, m, m)))
        self.d2 = self.chain(self.box(self.d), self.b, self.b)
        self.t = self.relay(())
        # J(P) applied to the four-input test T.
        v = self.chain(self.p, self.L(self.p))
        self.m = self.chain(v, self.L(v))
        self.j = self.chain(self.p, self.L(self.m), self.b)
        self.root = self.act(self.j, self.t)
        self.w = self.chain(self.m, self.box(self.t))
        self.square = self.chain(self.w, self.w)
        self.short = self.chain(self.w, v, self.c)
        assert not self.pending and not self.calls
        assert self.w == self.chain(v, self.L(self.chain(v, self.t)))
        assert self.root == self.act(
            self.s, self.chain(self.x, self.act(self.c, self.w))
        )
        assert not self.pending and not self.calls

    def word(self, row):
        if not row:
            return 0
        if row not in self.ids:
            if len(row) > 300 or len(self.words) > self.limit:
                raise Limit
            self.ids[row] = len(self.words)
            self.words.append(row)
        return self.ids[row]

    def relay(self, args):
        if args not in self.tags:
            tag = len(self.tags) + 3
            self.tags[args] = tag
            self.args[tag] = args
        return self.word((self.tags[args],))

    def box(self, u):
        return self.word(((u, 0),))

    def L(self, u):
        return self.chain(self.c, self.box(u))

    def need(self, u):
        if u:
            self.pending.append(u)

    def wrap(self, u, k):
        if k > 3000:
            raise Limit
        if u:
            for _ in range(k):
                u = self.box(u)
        return u

    def join(self, left, right):
        # No caching here. Each use retains the cuts as local edges.
        if not left or not right:
            return left or right
        a = self.words[left]
        d = self.words[right]
        if isinstance(a[-1], tuple) and isinstance(d[0], tuple):
            p, k = a[-1]
            q, j = d[0]
            row = a[:-1] + ((self.join(p, self.wrap(q, k)), k + j),) + d[1:]
        else:
            row = a + d
        if X in row:
            i = row.index(X)
            if row.count(X) > 1:
                j = row.index(X, i + 1)
                self.need(self.word(row[i + 1 : j]))
                row = row[:i] + row[j:]
            while i + 1 < len(row) and isinstance(row[i + 1], tuple):
                p, _ = row[i + 1]
                if p and self.words[p][-1] != X:
                    break
                self.need(p)
                row = row[: i + 1] + row[i + 2 :]
        return self.word(row)

    def chain(self, *terms):
        z = 0
        for u in reversed(terms):
            z = self.join(u, z)
        return z

    def inert(self, y):
        # X [u [v X e]] BB, with e empty or already safe by this rule.
        row = self.words[y]
        if len(row) != 2 or row[0] != X or not isinstance(row[1], tuple):
            return False
        p, k = row[1]
        if not p or k != 2:
            return False
        end = self.words[p][-1]
        if not isinstance(end, tuple) or end[1]:
            return False
        mid = self.words[end[0]]
        if X not in mid:
            return False
        i = mid.index(X)
        if mid[i + 1 :] and not self.inert(self.word(mid[i:])):
            return False
        self.need(
            self.chain(self.word(self.words[p][:-1]), self.box(self.word(mid[: i + 1])))
        )
        return True

    def feed(self, args, y):
        # A saturated T p q r s has a rigid head and one normalization
        # condition p (q (r (s X) X) X). Partial cuts use note 83.
        n = len(args)
        if n == 3:
            p, q, r = args
            self.calls.add(
                (p, self.act(self.act(q, self.act(self.act(r, self.act(y))))))
            )
            return self.x
        if n == 1 and self.inert(y):
            self.calls.add((args[0], self.x))
            return self.chain(self.box(self.x), self.b)
        if self.words[y][-1] != X:
            return self.relay(args + (y,))
        if n == 0:
            self.need(y)
            return self.relay((self.x,))
        if n == 1:
            self.calls.add((args[0], self.act(self.act(y))))
            return self.chain(self.box(self.x), self.b)
        p, q = args
        self.calls.add((p, self.act(self.act(q, self.act(self.act(y))))))
        return self.x

    def act(self, z, y=None):
        if y is None:
            y = self.x
        for letter in reversed(self.words[z]):
            if letter == X:
                self.need(y)
                y = self.x
            elif letter == C:
                v = self.box(y)
                y = self.chain(v, v, self.box(v), self.b)
            elif isinstance(letter, int):
                y = self.feed(self.args[letter], y)
            else:
                p, k = letter
                y = self.join(p, self.wrap(y, k))
        return y

    def expand(self, node):
        if node not in self.edges:
            assert not self.pending and not self.calls
            if isinstance(node, tuple):
                self.need(self.act(*node))
            elif X in self.words[node]:
                row = self.words[node]
                i = row.index(X)
                self.need(self.word(row[:i]))
                self.need(self.word(row[i + 1 :]))
            else:
                self.need(self.act(node))
            self.edges[node] = tuple(dict.fromkeys(self.pending)) + tuple(
                sorted(self.calls)
            )
            self.pending.clear()
            self.calls.clear()
        return self.edges[node]

    def fringe(self, start):
        """Expand word goals fully, stopping at application pairs."""
        done = set()
        active = set()
        calls = set()

        def visit(node):
            if isinstance(node, tuple):
                calls.add(node)
                return
            if node in done:
                return
            if node in active:
                raise Limit
            active.add(node)
            for child in self.expand(node):
                visit(child)
            active.remove(node)
            done.add(node)

        visit(start)
        return done, calls

    def consequences(self, pair):
        result = {pair}
        for node in self.expand(pair):
            words, calls = self.fringe(node)
            result.update(words)
            result.update(calls)
        return result

    def prove(self, targets, known=(), budget=80000):
        """Check a finite derivation. No hypothesis survives another call."""
        done = set(known)
        active = set()
        n = 0

        def visit(k):
            nonlocal n
            if k in done:
                return
            if k in active or n >= budget:
                raise Limit
            n += 1
            active.add(k)
            for u in self.expand(k):
                visit(u)
            active.remove(k)
            done.add(k)

        for t in targets:
            visit(t)
        return n

    def fourth(self, p):
        # Generate the last argument in note 84. This formula must
        # build the exact row without introducing any extra cuts.
        A = self.chain(self.p, self.relay((p,)))
        f = self.chain(self.box(self.chain(A, A, self.box(A))), self.b)
        r = self.chain(self.x, f, self.L(self.chain(self.x, f)), self.L(self.x))
        h = self.chain(self.x, self.relay((p, r)))
        u = self.chain(h, self.L(h), self.L(h), self.L(self.x))
        ans = self.chain(self.box(self.chain(self.L(h), self.L(u))), self.b, self.b)
        assert not self.pending and not self.calls
        return ans

    def groups(self, calls):
        groups = [
            [(p, u) for u in (self.x, self.d, self.d2, self.fourth(p))]
            for p in sorted({p for p, u in calls})
        ]
        assert {pair for row in groups for pair in row} == calls
        return groups

    def volume(self, node):
        """Count C, X, B, boxes and suspended relay letters before sharing."""

        @cache
        def count(z):
            return sum(
                1 if isinstance(a, int) else bool(a[0]) + count(a[0]) + a[1]
                for a in self.words[z]
            )

        return count(node)


def discover(m, rows):
    # For each possible assumption expose one full layer of applications.
    # Preserve the last test in each row if earlier tests can be removed.
    goals = [k for row in rows for k in row]
    facts = {k: m.consequences(k) for k in goals}
    keep = set(goals)
    for k in sorted(goals, key=lambda t: (len(facts[t]), t)):
        known = set().union(*(facts[j] for j in keep - {k}))
        try:
            m.prove([k], known, 1800)
        except Limit:
            continue
        keep.remove(k)
    return keep


def replay(search=False):
    if not __debug__:
        raise RuntimeError("run without -O")
    m = Machine()
    words, outer = m.fringe(m.root)
    groups = m.groups(outer)
    assert (len(words), len(groups), len(outer)) == (1289, 20, 80)
    print("Outer test", len(groups), "groups,", len(outer), "calls")
    sw, sc = m.fringe(m.square)
    states = m.prove([m.root], sw | sc)
    assert (len(sw), len(sc), states) == (1030, 60, 19708)
    print("Square to original", states)
    ww, wc = m.fringe(m.short)
    states = m.prove([m.square], ww | wc)
    assert (len(ww), len(wc), states) == (985, 56, 58)
    print("Short word to square", states)
    rows = m.groups(wc)
    print("Short word", len(rows), "groups,", len(wc), "calls")
    # Rediscover the subset, then verify sufficiency from scratch.
    selected = discover(m, rows)
    assert sorted(m.volume(k) for k, v in selected) == [28295, 52235]
    check = Machine()
    _, calls = check.fringe(check.short)
    last = [
        row[-1]
        for row in check.groups(calls)
        if check.volume(row[0][0]) in (28295, 52235)
    ]
    assert len(last) == 2
    hypotheses = set().union(*(check.consequences(t) for t in last))
    extra = check.prove([check.short], hypotheses)
    assert extra == 141
    print("Pair to short word", extra)
    if search:
        for i in range(2):
            fresh = Machine()
            _, calls = fresh.fringe(fresh.short)
            pair = next(
                r[-1]
                for r in fresh.groups(calls)
                if fresh.volume(r[0][0]) == (28295, 52235)[i]
            )
            try:
                print(i + 1, "proved", fresh.prove([pair]))
            except (Limit, RecursionError):
                print(i + 1, "open at this limit")
    return m, rows


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--search", action="store_true")
    replay(cli.parse_args().search)
