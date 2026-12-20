"""Separate a fixed seven-test problem from the eight parameters. Note 90."""

from tromp_absorb import Absorption
from tromp_eight import Transfer
from tromp_nine import NINE
from tromp_shield import check


def six(m, p):
    calls = m.leaves(m.recipe(p)[0])
    A = m.chain(m.p, m.relay((NINE, p)))
    first = (p, 0, m.chain(A, m.x))
    assert first in calls
    assert m.reset_test(p, first) == {(p, 0, m.x)}
    (last,) = (c for c in calls if c != first and len(c) == 3)
    assert m.reset_test(p, last) <= calls - {last}
    terms = calls - {first, last}
    assert len(terms) == 6 and all(
        c[:2] == (p, m.beta) and c[3:] == (m.x,) * 6 for c in terms
    )
    return {c[2] for c in terms}


def patterns():
    m = Absorption()
    hard = six(m, m.param)
    base = six(m, m.x)

    def substitute(z):
        atoms = []
        for atom in m.words[z]:
            if isinstance(atom, tuple):
                atoms.append((substitute(atom[0]), atom[1]))
            elif atom > 2:
                assert m.args[atom] == (NINE, m.param, m.beta)
                atoms.extend(m.words[m.relay((NINE, m.x, m.beta))])
            else:
                atoms.append(atom)
        return m.word(tuple(atoms))

    assert {substitute(z) for z in hard} == base
    assert m.x in base
    return sorted(map(m.volume, base))


def fixed():
    # Keep every rigid cut made during the initial application.
    m = Transfer()
    value = m.act(m.O(m.p, m.chain(m.j, m.x)), m.beta)
    assert not m.calls
    side = m.pending[:]
    m.pending.clear()
    for word in [*side, value]:
        check(m, word)
    return len(m.edges)


def replay():
    if not __debug__:
        raise RuntimeError("run without -O")
    print("Fixed application proved in", fixed(), "word states")
    print("Third operand volumes", patterns())
    m = Transfer()
    for key in m.three():
        m.reduce_key(key)
    assert len(m.completed) == 8
    k = m.K(m.alpha, m.x)
    d = m.act(m.c, m.chain(m.alpha, m.box(m.x), m.b))
    assert not m.drain() and not m.fringe(k)[1] and not m.fringe(d)[1]
    needed = {}
    for p in m.completed:
        j = m.J(m.parameter(p))
        facts = m.fringe(p)[1].copy()
        sizes = []
        for arg in (d, k):
            m.need(m.act(j, arg))
            new = m.drain() - facts
            facts.update(new)
            sizes.append(len(new))
        print(m.volume(p), "extra calls at d and k", sizes)
        if any(sizes):
            needed[m.volume(p)] = sizes
    assert needed == {12147: [55, 55]}
    return needed


if __name__ == "__main__":
    replay()
