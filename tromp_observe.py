"""Certify a probe-only dependence, and the constant case of the box rule. Note 95."""

from tromp_eight import Transfer
from tromp_relay import C
from tromp_shield import check

HOLE, IMAGE = -20, -21


class Observer(Transfer):
    """Only observe a hole applied to X. Keep all conditions on its image."""

    def __init__(self):
        super().__init__()
        self.hole = self.relay((HOLE,))
        self.image = self.relay((IMAGE,))
        self.probes = 0
        self.front = set()

    def occurs(self, z):
        for atom in self.words[z]:
            if isinstance(atom, tuple):
                if self.occurs(atom[0]):
                    return True
            elif atom > C:
                if self.args[atom] == (HOLE,):
                    return True
                assert self.args[atom][0] == IMAGE
        return False

    def feed(self, args, y):
        if args == (HOLE,) and y == self.x:
            self.probes += 1
            return self.image
        if args[0] == IMAGE and not self.occurs(y):
            # A saved application is a literal term, never a proof of N.
            return self.relay((*args, y))
        raise ValueError((args, y))

    def expand(self, node):
        if not self.occurs(node):
            # Freeze the entire judgment, without claiming it normalizes.
            self.front.add(node)
            return ()
        return super().expand(node)

    def verify(self, z):
        self.need(self.act(z, self.hole))
        side = self.pending[:]
        self.pending.clear()
        assert not self.calls
        for v in side:
            assert not self.fringe(v)[1]
        return len(self.edges), len(self.front), self.probes


def constant():
    m = Transfer()
    f, x = m.chain, m.x
    o = m.O(m.p, f(m.j, x))
    start = m.act(m.J(m.alpha), m.act(o, m.box(m.box(x))))
    assert not m.calls
    roots = [*m.pending, start]
    m.pending.clear()
    for root in roots:
        check(m, root)
    return len(roots), len(m.edges)


def replay():
    if not __debug__:
        raise RuntimeError("run without -O")
    m = Observer()
    probe = m.verify(m.J(m.alpha))
    print("Probe expansion, frozen judgments, uses", probe)
    fixed = constant()
    print("Constant roots and word states", fixed)
    return probe, fixed


if __name__ == "__main__":
    replay()
