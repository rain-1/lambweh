"""Simultaneous evaluation of every n-colour table, for n <= 3."""

from functools import cache

import learn_flow
from algebra import free


class Space:
    def __init__(self, n):
        if n not in (1, 2, 3):
            raise ValueError(n)
        self.n = n
        self.size = n ** (n * n + n)
        self.all = (1 << self.size) - 1
        self.cells = []
        for i in range(n * n + n):
            step = n**i
            mask = self.all // ((1 << (step * n)) - 1) * ((1 << step) - 1)
            self.cells.append([mask << (step * x) for x in range(n)])

    def decode(self, i):
        n = self.n
        v = [i // (n**j) % n for j in range(len(self.cells))]
        return [v[j : j + n] for j in range(0, n * n, n)], v[n * n :]

    def masks(self, d):
        """Bit i of row u, column c means node u evaluates to c under table i."""
        n = self.n
        vals = [[self.all] + [0] * (n - 1)]
        for xs in d.nodes[1:]:
            left = vals[xs[0]]
            row = [0] * n
            for x, b in enumerate(left):
                if not b:
                    continue
                if len(xs) == 1:
                    args = [(n * n + x, b)]
                else:
                    args = [(n * x + y, b & r) for y, r in enumerate(vals[xs[1]]) if r]
                for i, mask in args:
                    for c, f in enumerate(self.cells[i]):
                        row[c] |= mask & f
            vals.append(row)
        return vals

    def covered(self, d, i, status):
        if len(d.nodes) > 450:
            return 1 << i
        vals = self.masks(d)
        overlap = self.all
        if status == "possible":
            for u, v in d.pairs:
                same = 0
                for a, b in zip(vals[u], vals[v]):
                    same |= a & b
                overlap &= same
        else:
            # Work exhaustion only. Same labels give exactly the same run.
            for row in vals:
                overlap &= next(mask for mask in row if (mask >> i) & 1)
        if not (overlap >> i) & 1:
            raise AssertionError("representative excluded")
        return overlap


@cache
def space(n):
    return Space(n)


def classify(t, full, k, m, n, limit=None):
    s = space(n)
    left = s.all
    capped = rounds = 0
    while left and (limit is None or rounds < limit):
        i = (left & -left).bit_length() - 1
        rounds += 1
        p, status, d = learn_flow.run(t, full, s.decode(i), k, m, 60000, True)
        if p:
            if not learn_flow.validate(t, p):
                raise ValueError(p)
            return rounds, capped, left.bit_count(), p
        excluded = left & s.covered(d, i, status)
        if status == "budget":
            capped += excluded.bit_count()
        left ^= excluded
    return rounds, capped, left.bit_count(), None


def search(t, full=False, attempts=None):
    if free(t) - ({0} if full else set()):
        raise ValueError("unbound variables")
    for k, m in ((0, 0), (0, 1), (1, 1), (1, 0)):
        rounds, capped, left, p = classify(t, full, k, m, 3, 36 if not k else 12)
        if attempts is not None:
            attempts.append([3, k, m, rounds, capped, left])
        if p:
            return p
