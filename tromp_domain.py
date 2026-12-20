"""Unary normalization domains, nested box tests and a finite discharge. Notes 96–98."""

from collections import Counter
from functools import cache

from tromp_binary import INPUT, Binary
from tromp_relay import C, X
from tromp_rows import open_word, rows

PROBE = -20


class Unary(Binary):
    """Stop at a single application. Q and the independent probe are distinct."""

    def __init__(self):
        super().__init__()
        f = self.chain
        self.u = self.relay((PROBE,))
        self.o = self.O(self.p, f(self.j, self.x))
        self.ja = self.J(self.alpha)
        self.z = f(self.o, self.beta)
        self.m = f(self.o, self.b)
        self.h0 = f(self.x, self.z, self.m)
        self.w = f(self.box(self.x), self.b)
        d = f(self.p, self.L(self.p))
        e = f(d, self.x)
        r = f(self.x, self.box(f(d, self.L(e), d, self.L(f(e, d, self.L(e))))), self.b)
        self.fixed = self.K(r, self.x)
        assert not self.pending and not self.calls

    def g(self, v):
        return self.chain(self.ja, self.m, self.b, self.box(v), self.b)

    def clean(self, z):
        if z in self.checked:
            return
        for atom in self.words[z]:
            if isinstance(atom, tuple):
                self.clean(atom[0])
            elif atom > C and self.args[atom] not in ((INPUT,), (PROBE,)):
                raise ValueError("opaque result in an operand")
        self.checked.add(z)

    def feed(self, args, y):
        if args not in ((INPUT,), (PROBE,)):
            raise ValueError("cannot apply an opaque result")
        self.clean(y)
        self.calls.add((self.relay(args), y))
        return self.result

    def consequences(self, key):
        return self.leaves(key[1])

    def domain(self, op):
        assert not self.pending and not self.calls
        pairs = open_word(self, self.act(op, self.q))
        assert all(t == self.q for t, _ in pairs)
        return pairs

    def slot(self, t):
        """Recognize a K or Z with rigid parameter by exact reconstruction."""
        row = self.words[t]
        boxed = len(row) == 1 and isinstance(row[0], tuple) and row[0][1] == 2
        k = row[0][0] if boxed else t
        shape = self.words[k]
        if len(shape) != 4 or shape[0] != C or not isinstance(shape[1], tuple):
            return None
        r = shape[1][0]
        if not r or self.words[r][0] != X:
            return None
        if k != self.K(r, self.x):
            raise ValueError("unexpected K")
        assert not self.pending and not self.calls
        return "Z" if boxed else "K"

    def inert(self, term, known):
        """Given known calls, prove a rigid word takes any normalizing input."""
        if self.words[term][0] != X:
            raise ValueError("a rigid head is required")
        needed = open_word(self, self.act(term, self.u))
        if not needed <= known | {(self.u, self.x)}:
            raise ValueError("unproved call in rigid test")

    def contract(self, pairs):
        """Reduce templates to fixed probes. Guards use only original members."""
        keep = {(self.q, t) for t in (self.x, self.w, self.fixed)} & pairs
        assert (self.q, self.x) in keep
        projected = set(keep)
        for _, t in pairs - keep:
            row = self.words[t]
            if row[0] == X:
                self.inert(t, keep)
            elif len(row) == 1 and isinstance(row[0], tuple) and row[0][1] == 1:
                projected.add((self.q, self.w))
                self.inert(row[0][0], keep)
            else:
                raise ValueError("unrecognized probe")
        if len(projected) > 1:
            projected.remove((self.q, self.x))
        return {arg for _, arg in projected}

    def discharge(self, roots, probes):
        """Interpret Q as a function whose domain is the fixed list of probes."""
        for probe in probes:
            self.constant(probe)
        active, done = set(), set()
        stack = [(key, False) for key in sorted(roots)]
        while stack:
            key, closing = stack.pop()
            if key in done:
                continue
            if closing:
                active.remove(key)
                done.add(key)
                continue
            if key in active:
                raise ValueError("circular proof")
            op, t = key
            assert op == self.q
            active.add(key)
            needed = set(self.leaves(t))
            for probe in sorted(probes):
                needed.update(open_word(self, self.act(t, probe)))
            stack.append((key, True))
            stack.extend((j, False) for j in sorted(needed))
        assert not active and roots <= done
        return done


def templates(m):
    """Return full lists, plus the two sets of generators for the joint test."""
    f = m.chain
    outer = m.domain(m.h0)
    inner = m.domain(f(m.ja, m.m, m.b))
    assert inner == m.domain(f(m.m, m.b))
    left, right = m.minimize(outer), m.minimize(inner)
    assert (len(outer), len(left), len(inner), len(right)) == (101, 6, 25, 4)
    assert all(m.slot(t) == "Z" for _, t in left)
    assert all(m.slot(t) == "K" for _, t in right)
    return outer, left, right


def shared(m):
    """The four generators of the separate N(h) question, with R = X Q."""
    a, f = m.act, m.chain
    assert not open_word(m, m.h0)
    assert not open_word(m, a(m.ja, a(m.z)))
    p = a(m.s, f(m.x, m.q))
    assert not m.calls and not m.pending
    first = open_word(m, a(m.ja, a(m.z, p)))
    assert first == open_word(m, a(m.z, p))
    kept = m.minimize(first)
    assert len(first) == 50 and len(kept) == 4
    return kept


def parameters():
    """Reconstruct both parameters in the original binary calculus. Note 98."""
    m = Binary()
    h, _, data = rows(m)
    f, box, b, x, l = m.chain, m.box, m.b, m.x, m.L
    z = f(m.O(m.p, f(m.j, x)), m.q)
    t = f(z, m.act(m.s, h))
    r = f(x, z, z, box(t))

    def step(v):
        return f(r, box(f(r, box(f(x, box(v))), b)), b)

    second = f(r, l(r), l(f(r, l(r), l(x))))
    third = step(step(f(r, box(x), b)))
    assert not m.calls and not m.pending
    assert (second, third) == (data[1][1], data[2][1])
    return m.volume(second), m.volume(third)


def substitute(m, pattern, value):
    """Instantiate a unary template. Callers must retain every pending cut."""

    @cache
    def visit(z):
        parts = []
        for atom in m.words[z]:
            if isinstance(atom, tuple):
                parts.append(m.word(((visit(atom[0]), atom[1]),)))
            elif atom <= C:
                parts.append(m.word((atom,)))
            else:
                assert m.word((atom,)) == m.q
                parts.append(value)
        return m.chain(*parts)

    return visit(pattern)


def nested(m, index):
    """Generate note 98 after separating N(h). Return v, arguments and required cuts."""
    if index not in (2, 3):
        raise ValueError("expected row 2 or 3")
    _, left, right = templates(m)
    f, box, b, x, l = m.chain, m.box, m.b, m.x, m.L
    r = m.h0
    if index == 2:
        t = f(m.z, m.act(m.s, r))
        y = f(x, m.z, m.z, box(t))
        v = f(y, l(y), l(f(y, l(y), l(x))))
    else:

        def step(u):
            return f(r, box(f(r, box(f(x, box(u))), b)), b)

        v = step(step(f(r, box(x), b)))
    args = []
    for _, ti in sorted(left, key=lambda k: m.volume(k[1])):
        z = substitute(m, ti, m.g(v))
        for _, uj in sorted(right, key=lambda k: m.volume(k[1])):
            u = substitute(m, uj, f(v, box(z)))
            args.append(f(z, u))
    assert not m.calls and len(set(args)) == 24
    cuts = tuple(dict.fromkeys(m.pending))
    m.pending.clear()
    return v, tuple(args), cuts


def replay():
    if not __debug__:
        raise RuntimeError("run without -O")
    print("Reconstructed parameters", parameters())
    m = Unary()
    outer, left, right = templates(m)
    spine = m.discharge(outer, set())
    counts = Counter(m.slot(t) for _, t in spine)
    assert counts == {"Z": 29, "K": 97, None: 3}
    print("Outer", len(outer), "calls,", len(spine), "with dependencies", counts)
    print("Nested tests", len(left), "by", len(right))
    print("Shared generators by volume", sorted(m.volume(t) for _, t in shared(m)))
    probes = m.contract(m.domain(m.g(m.x)))
    assert probes == {m.w, m.fixed}
    for op in [m.h0, m.m]:
        for n, expected in [(2, probes), (3, {m.w}), (4, {m.x})]:
            assert m.contract(m.domain(m.chain(op, *([m.b] * n)))) == expected
    print("Fixed probes for g(X)", sorted(m.volume(t) for t in probes))
    done = m.discharge(outer, probes)
    print("Proof of the constant case", len(done), "distinct calls")
    for index in (2, 3):
        v, args, cuts = nested(m, index)
        print(
            "Open row",
            index,
            "v volume",
            m.volume(v),
            "argument volumes",
            min(map(m.volume, args)),
            max(map(m.volume, args)),
            "required cuts",
            list(map(m.volume, cuts)),
        )
    return len(done)


if __name__ == "__main__":
    replay()
