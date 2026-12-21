"""Exact two-argument tests on an opaque Q in F X Q. Notes 91 and 92."""

from collections import Counter
from functools import cache

from algebra import free
from blc import encode
from nonerasing import nonerasing
from refine import beta
from tromp_absorb import Absorption
from tromp_common import six
from tromp_eight import Transfer
from tromp_nine import NINE
from tromp_order import DELTA, SECOND
from tromp_relay import C
from tromp_shield import check

INPUT = -10
RESULT = -11


class Binary(Transfer):
    def __init__(self):
        super().__init__()
        self.limit = 650000
        self.q = self.relay((INPUT,))
        self.result = self.relay((RESULT,))
        y = self.act(self.s, self.p)
        self.test = self.act(self.act(self.act(y), self.x), self.q)
        assert not self.pending and not self.calls
        self.memo = {}
        self.active_words = set()
        self.checked = set()

    def clean(self, z):
        """No result may escape into another test, even via saved operands."""
        if z in self.checked:
            return
        for atom in self.words[z]:
            if isinstance(atom, tuple):
                self.clean(atom[0])
            elif atom > C:
                tag, *args = self.args[atom]
                if tag != INPUT:
                    raise ValueError("opaque result in an operand")
                for arg in args:
                    self.clean(arg)
        self.checked.add(z)

    def feed(self, args, y):
        if args == (INPUT,):
            return self.relay((INPUT, y))
        if len(args) == 2 and args[0] == INPUT:
            self.clean(args[1])
            self.clean(y)
            self.calls.add((args[1], y))
            return self.result
        raise ValueError("cannot apply an opaque result")

    def expand(self, node):
        if node == self.result:
            return ()
        return super().expand(node)

    def leaves(self, z):
        if isinstance(z, tuple):
            return frozenset((z,))
        if z in self.active_words:
            raise ValueError("cycle in word expansion")
        if z not in self.memo:
            self.active_words.add(z)
            self.memo[z] = frozenset().union(*(self.leaves(j) for j in self.expand(z)))
            self.active_words.remove(z)
        return self.memo[z]

    def six_lists(self):
        # Reconstruct the six contexts from note 90, using the literal
        # F X Q in place of each suspended F X beta. Retain every cut.
        old = Absorption()

        @cache
        def convert(z):
            parts = []
            for atom in old.words[z]:
                if isinstance(atom, tuple):
                    parts.append(self.word(((convert(atom[0]), atom[1]),)))
                elif atom > C:
                    assert old.args[atom] == (NINE, old.x, old.beta)
                    parts.append(self.test)
                else:
                    parts.append(self.word((atom,)))
            return self.chain(*parts)

        lists = {}
        for context in sorted(six(old, old.x), key=old.volume):
            # Do not let memoized conversions hide a rigid cut.
            convert.cache_clear()
            self.need(self.act(self.test, convert(context)))
            words, calls = self.pending[:], self.calls.copy()
            self.pending.clear()
            self.calls.clear()
            for word in words:
                calls.update(self.leaves(word))
            lists[old.volume(context)] = calls
        assert lists[1] == self.leaves(self.test)
        return lists

    def consequences(self, pair):
        # Nonerasure alone supplies these two hypotheses.
        t, u = pair
        return self.leaves(t) | self.leaves(u)

    def closure(self, known, allowed):
        known = set(known)
        todo = list(known)
        while todo:
            key = todo.pop()
            if key in allowed:
                new = self.consequences(key) - known
                known.update(new)
                todo.extend(new)
        return known

    def minimize(self, calls):
        implied = set().union(*(self.consequences(k) for k in calls))
        roots = calls - implied
        # The subtraction alone would be unsound in a cycle.
        if not calls <= self.closure(roots, calls):
            raise ValueError("incomplete generating set")
        return roots

    def constant(self, z):
        for atom in self.words[z]:
            if isinstance(atom, tuple):
                self.constant(atom[0])
            else:
                assert atom <= C

    def describe(self, roots):
        """Validate three rows of four and identify their common operand."""
        counts = Counter(t for t, u in roots)
        usage = Counter(u for t, u in roots)
        assert sorted(counts.values()) == [1, 1, 1, 3, 3, 3]
        (common,) = [u for u in usage if usage[u] == 6]
        assert all((t, common) in roots for t in counts)
        assert self.volume(common) == 996
        self.constant(common)
        assert not self.leaves(common)
        self.parameter(common)  # checks the exact S<r> syntax
        for t, n in counts.items():
            if n == 3:
                self.parameter(t)
                assert self.volume(t) == 4803
                assert sorted(self.volume(u) for op, u in roots if op == t) == [
                    996,
                    58029,
                    96099,
                ]
        return common


def witness():
    # Q = λt u.u δ (λs v.v v s) t. Check the growing redex with s free.
    probe = (((((0, DELTA), SECOND), 1),),)
    assert not free(probe) and nonerasing(probe)
    assert beta(beta(probe[0], 0)[0], 1) == (((1, DELTA), SECOND), 0)
    loop = beta(SECOND[0], 0)
    assert beta(DELTA[0], loop) == (loop, loop)
    assert beta(loop[0], loop) == ((loop, loop), 0)
    return encode(probe)


def binary_domain():
    """If Q preserves N on pairs, recursively prove both inputs of every call."""
    m = Binary()
    start = m.leaves(m.test)
    active = set()
    proven = set()
    stack = [(k, False) for k in start]
    while stack:
        key, closing = stack.pop()
        if closing:
            active.remove(key)
            proven.add(key)
            continue
        if key in proven:
            continue
        if key in active:
            raise ValueError("circular argument proof")
        active.add(key)
        stack.append((key, True))
        stack.extend((j, False) for j in m.consequences(key))
    assert not active and start <= proven
    return len(proven), len(m.memo)


def inside():
    """Independent literal beta. Check two nested terms with no opaque cuts."""
    m = Transfer()
    z = m.chain(m.O(m.p, m.chain(m.j, m.x)), m.beta)
    v = m.act(m.c, z)
    assert not m.pending and not m.calls
    assert m.act(m.act(m.act(m.act(m.s, m.p)), m.x), m.beta) == m.act(
        m.c, m.chain(m.p, v)
    )
    # The identity just checked can generate rigid cuts. Prove them too.
    assert not m.calls
    cuts = m.pending[:]
    m.pending.clear()
    for cut in cuts:
        check(m, cut)
    return check(m, z), check(m, v)


def replay():
    if not __debug__:
        raise RuntimeError("run without -O")
    print("Unary witness", witness())
    print("Literal inner terms", inside())
    print("Pair preservation, calls and words", binary_domain())
    m = Binary()
    groups = m.six_lists()
    assert all(len(s) == 693 for s in groups.values())
    assert groups[1] == groups[5]
    first = m.minimize(groups[1])
    common = m.describe(first)
    all_calls = set.union(*groups.values())
    assert len(all_calls) == 3465
    kept = m.minimize(all_calls)
    assert len(kept) == 36
    for i, calls in groups.items():
        covered = m.closure(calls, all_calls)
        print(i, "implies", [j for j, s in groups.items() if s <= covered])
    for i in (3, 19, 27):
        assert m.describe(kept & groups[i]) == common
    assert kept <= groups[3] | groups[19] | groups[27]
    assert groups[13] <= m.closure(groups[19], all_calls)
    print("Smallest test, operand volumes")
    for a, b in sorted((m.volume(t), m.volume(u)) for t, u in first):
        print(a, b)
    return len(first), len(kept)


if __name__ == "__main__":
    replay()
