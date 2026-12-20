"""Two rows suffice for F X Q. Replay the 76-call families at beta. Notes 94–95."""

from collections import Counter
from functools import cache

from tromp_binary import INPUT, Binary
from tromp_relay import C, X
from tromp_twelve import specialize


def open_word(m, word):
    """Include side conditions incurred while building the word."""
    m.need(word)
    side, calls = m.pending[:], m.calls.copy()
    m.pending.clear()
    m.calls.clear()
    for z in side:
        calls.update(m.leaves(z))
    return calls


def replace(m, row, target, replacement):
    """Replace whole occurrences, also inside saved applications."""

    @cache
    def cut(z):
        if z == target:
            return replacement
        return m.word(tuple(letter(a) for a in m.words[z]))

    def letter(a):
        if isinstance(a, tuple):
            return cut(a[0]), a[1]
        if a <= C:
            return a
        tag, *args = m.args[a]
        assert tag == INPUT
        return m.words[m.relay((tag, *map(cut, args)))][0]

    return {(cut(t), cut(u)) for t, u in row}


def fields(m, z, k):
    """Guess from the boxes, then verify the complete defining expression."""
    w, f, box, b = m.words, m.chain, m.box, m.b
    p = w[k][-1][0]
    inner = w[p][0][0]
    h = w[inner][1][0]
    v = w[w[inner][-1][0]][-1][0]
    assert w[h][0] == w[v][0] == X
    assert p == f(box(m.K(h, v)), b, b)
    assert k == f(z, box(p), b, b)
    assert not m.calls and not m.pending
    return h, v, p


def rows(m):
    twelve = m.minimize(m.leaves(m.test))
    common = m.describe(twelve)
    z = m.chain(m.O(m.p, m.chain(m.j, m.x)), m.q)
    counts = Counter(t for t, u in twelve)
    out = []
    for k in sorted((t for t in counts if counts[t] == 1), key=m.volume):
        h, v, p = fields(m, z, k)
        raw = open_word(m, m.act(z, m.act(z, k)))
        row = m.minimize(raw)
        assert len(raw) == 77 and len(row) == 4 and (k, common) in row
        if not out:
            assert v == m.x
            small = row
            shared = h
        assert h == shared
        assert replace(m, row, v, m.x) == small
        out.append((k, v, p, row))
    assert set.union(*(set(row) for _, _, _, row in out)) == twelve

    def surround(e):
        return m.chain(m.x, z, z, m.box(e))

    e = m.chain(z, m.s, m.box(surround(z)), m.b, m.x)
    assert shared == surround(e)
    assert not m.calls and not m.pending
    # Both larger parameters force the shared premise before the
    # transfer rule is used. Descend only through literal boxes.
    embedded = m.chain(m.box(m.K(shared, m.J(shared))), m.b, m.b)
    assert not m.calls and not m.pending

    @cache
    def contains(v):
        return v == embedded or any(
            contains(a[0]) for a in m.words[v] if isinstance(a, tuple)
        )

    assert [contains(v) for _, v, _, _ in out] == [False, True, True]
    return shared, common, out


def family(m, roots):
    """Prove all second operands in dependency order, relative to their calls."""
    (operator,) = {t for t, u in roots}
    active, done = set(), set()
    histogram = Counter()
    stack = [(pair, False) for pair in sorted(roots)]
    while stack:
        pair, closing = stack.pop()
        if pair in done:
            continue
        if closing:
            active.remove(pair)
            extra = specialize(m, *pair) - m.consequences(pair)
            histogram[len(extra)] += 1
            done.add(pair)
            continue
        if pair in active:
            raise ValueError("circular argument proof")
        if pair[0] != operator:
            raise ValueError("different first operand")
        active.add(pair)
        stack.append((pair, True))
        stack.extend((j, False) for j in sorted(m.leaves(pair[1])))
    assert not active and roots <= done
    return histogram


def replay():
    if not __debug__:
        raise RuntimeError("run without -O")
    m = Binary()
    h, common, data = rows(m)
    print("Two rows suffice. Shared h volume", m.volume(h))
    stats = []
    for k, v, p, row in data:
        roots = specialize(m, k, common) - m.consequences((k, common))
        assert len(roots) == 76 and len(m.minimize(roots)) == 3
        (t,) = {op for op, u in roots}
        if v == m.x:
            template = replace(m, roots, t, m.x)
        assert replace(m, roots, t, m.x) == template
        w = m.chain(v, m.box(m.act(common)))
        assert t == m.chain(m.box(m.K(h, w)), m.b, m.b)
        assert not open_word(m, 0)
        histogram = family(m, roots)
        assert sum(histogram.values()) == 564
        if v == m.x:
            # At the smallest row, the first operand itself has the same proof.
            assert histogram == {0: 564}
            assert m.leaves(t) == m.leaves(p)
            base = m.leaves(k)
            assert len(base) == 76 and (p, common) in base
            assert family(m, base) == {0: 564}
        print(
            "v volume",
            m.volume(v),
            "extra calls per pair",
            dict(sorted(histogram.items())),
        )
        stats.append(dict(histogram))
    return stats


if __name__ == "__main__":
    replay()
