"""Check the absorption theorem of note 89 for an opaque parameter."""

import argparse

from tromp_eight import Transfer
from tromp_nine import NINE
from tromp_relay import X

PARAMETER = -2
PROBE = -3


class Absorption(Transfer):
    def __init__(self):
        super().__init__()
        self.param = self.relay((PARAMETER,))
        self.probe = self.relay((PROBE,))
        self.r, _ = self.recipe(self.param)
        self.memo = {}
        self.open_words = set()
        self.independent = set()

    def check_parameter(self, z):
        if z in self.independent:
            return
        assert z != self.probe
        for atom in self.words[z]:
            if isinstance(atom, tuple):
                self.check_parameter(atom[0])
            elif atom > 2:
                tag, *args = self.args[atom]
                assert tag in (NINE, PARAMETER)
                for arg in args:
                    self.check_parameter(arg)
        self.independent.add(z)

    def feed(self, args, y):
        if args == (PARAMETER,):
            raise AssertionError("no computation allowed on the parameter")
        if args == (PROBE,):
            raise AssertionError("no computation allowed on the probe")
        return super().feed(args, y)

    def leaves(self, node):
        if isinstance(node, tuple):
            return frozenset((node,))
        if node == self.probe:
            return frozenset()
        if node == self.param:
            raise AssertionError("unexpected bare parameter")
        if node in self.open_words:
            raise ValueError("circular word proof")
        if node not in self.memo:
            self.open_words.add(node)
            self.memo[node] = frozenset().union(
                *(self.leaves(k) for k in self.expand(node))
            )
            self.open_words.remove(node)
        return self.memo[node]

    def drain(self):
        side = self.pending[:]
        obligations = self.calls.copy()
        self.pending.clear()
        self.calls.clear()
        for word in side:
            obligations.update(self.leaves(word))
        return obligations

    def inert_proof(self, u):
        # X [a [b X e]] BB. The tail e must accept arbitrary t X.
        if u == self.x:
            return
        head, (inner, k) = self.words[u]
        assert head == X and k == 2
        row = self.words[inner]
        middle, n = row[-1]
        assert n == 0
        mid = self.words[middle]
        split = mid.index(X) + 1
        self.need(self.chain(self.word(row[:-1]), self.box(self.word(mid[:split]))))
        if mid[split:]:
            e = self.word(mid[split:])
            self.need(self.act(e, self.chain(self.probe, self.x)))

    def required(self, call):
        assert not self.pending and not self.calls
        if call[:2] == (self.x, self.r):
            assert call[3:] == (self.x,) * 6
            value = self.act(self.act(self.s, self.p))
            for arg in call[:3]:
                value = self.act(value, arg)
            self.need(value)
        else:
            p, marker, y = call
            assert p == self.param and marker == 0
            A = self.chain(self.p, self.relay((NINE, p)))
            row = self.words[y]
            assert row[:-2] == self.words[A] and row[-1] == X
            s, k = row[-2]
            assert s and k == 1
            u = self.chain(s, self.box(self.x))
            self.inert_proof(u)
            # Replace u by X only after all the above obligations.
            self.calls.add((p, 0, self.chain(A, self.x)))
        children = self.drain()
        for child in children:
            for z in child:
                self.check_parameter(z)
        return children

    def prove_core(self):
        known = set(self.leaves(self.r))
        assert len(known) == 8
        _, targets = self.core(self.param)
        stack = [(c, False) for c in targets]
        active = set()
        opened = {3: 0, 9: 0}
        while stack:
            call, closing = stack.pop()
            if closing:
                active.remove(call)
                known.add(call)
                continue
            if call in known:
                continue
            if call in active:
                raise ValueError("cycle in absorption proof")
            active.add(call)
            opened[len(call)] += 1
            stack.append((call, True))
            stack.extend((child, False) for child in self.required(call))
        assert not active and targets <= known
        return opened, len(self.memo)


def replay(boundary=False):
    if not __debug__:
        raise RuntimeError("run without -O")
    m = Absorption()
    counts, words = m.prove_core()
    print("From eight hypotheses", counts, "new calls,", words, "word states")
    if boundary:
        _, calls = m.core(m.param)
        m.completed[m.param] = calls, frozenset()
        n, fringe = m.first_layer(m.param)
        assert (n, len(fringe)) == (188, 392)
        print(n, "expanded calls,", len(fringe), "boundary calls")
    return counts, words


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--boundary", action="store_true")
    replay(cli.parse_args().boundary)
