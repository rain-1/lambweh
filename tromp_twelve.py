"""Specialize the twelve parameter tests to beta = S<alpha>. Note 93."""

from collections import Counter

from tromp_binary import Binary


def specialize(m, t, u):
    # Q still abbreviates beta inside the operands. By note 93 the
    # condition for this one outer call is N(J(alpha)<t<u<X>>>).
    assert not m.calls and not m.pending
    m.need(m.act(m.J(m.alpha), m.act(t, m.act(u))))
    side, calls = m.pending[:], m.calls.copy()
    m.pending.clear()
    m.calls.clear()
    for z in side:
        calls.update(m.leaves(z))
    return calls


def replay():
    if not __debug__:
        raise RuntimeError("run without -O")
    m = Binary()
    original = m.leaves(m.test)
    chosen = m.minimize(original)
    common = m.describe(chosen)
    counts = Counter(t for t, u in chosen)
    short = {t for t, n in counts.items() if n == 1}
    shared = set()
    additional = set()
    for t, n in sorted(counts.items()):
        left = set()
        for op, u in sorted(chosen):
            if op != t:
                continue
            # A normalizing call forces both its operands. Hold their
            # entire lists apart from the new obligations.
            operands = m.consequences((op, u))
            new = specialize(m, t, u) - operands
            if n == 1:
                assert len(new) == 76 and u == common
            else:
                m.parameter(u)
                (pair,) = new
                assert pair[0] in short
                assert m.volume(pair[1]) == (39804 if u == common else 37779)
                left.add(pair)
            additional.update(new)
        if n == 3:
            assert len(left) == 2 and len({op for op, _ in left}) == 1
            shared.update(left)
    assert {op for op, _ in shared} == short
    assert len(shared) == 6 and len(additional) == 234
    # Keep the separate operand conditions when combining the twelve lists.
    operands = set().union(*(m.consequences(k) for k in chosen))
    print("Chosen pairs", len(chosen), "operand calls", len(operands))
    print("Additional calls before merging with operand lists", len(additional))
    print("New calls outside all operand lists", len(additional - operands))
    reduced = m.minimize(operands | additional)
    assert len(reduced) == 33
    print("Combined frontier after one expansion", len(reduced))
    return len(operands), len(additional - operands)


if __name__ == "__main__":
    replay()
