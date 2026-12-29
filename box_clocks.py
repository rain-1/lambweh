"""Automatic recognition and direct finite checks of the word loop of note 194."""
from blc import encode, parse, run
from reachable import Syntax


def leaf(k):
    t = 1, 0
    for _ in range(k):
        t = 3, t
    h = ((((2, t),),),)
    return (((0, h), 0),)


def family(f):
    try:
        v = f[0][0][1][0][0][0][1]
    except (TypeError, IndexError):
        return None
    k = 0
    while type(v) is tuple and len(v) == 2 and v[0] == 3:
        k += 1
        v = v[1]
    if k and leaf(k) == f:
        return k


def discover(t, limit=8):
    """Spot F F at the head, or under a nonerasing context."""
    from reachable import Miss

    g = Syntax(40000)

    def visit(a, seen):
        if a in seen:
            return
        seen.add(a)
        node = g.nodes[a]
        if type(node) is int:
            return
        if len(node) == 2 and node[0] == node[1] and node[0] in seeds:
            return seeds[node[0]]
        for x in node:
            k = visit(x, seen)
            if k:
                return k

    def sources(s):
        if type(s) is tuple:
            k = family(s)
            if k:
                yield k
            for x in s:
                yield from sources(x)

    try:
        root = g.pack(t)
        seeds = {g.pack(leaf(k)): k for k in sources(t)}
        if not seeds:
            return None
        for n, op, args in g.walk(root, limit):
            s = g.apply(op, *args)
            if g.nonerasing[s]:
                k = visit(s, set())
                if k:
                    return n, k
    except (Miss, RecursionError):
        return None


def verify(ok):
    if not ok:
        raise ValueError("word check")


class Words:
    """Track actual de Bruijn syntax and a description for each composed word."""

    def __init__(self, k):
        self.k = k
        self.g = Syntax(500000)
        self.f = self.g.pack(leaf(k))
        self.info = {self.f: ("F", ())}
        self.x, self.y, self.z = map(self.g.intern, (0, 1, 2))

    def beta(self, a, b):
        body, = self.g.nodes[a]
        return self.g.plug(body, b)

    def bind(self, t, n):
        for _ in range(n):
            t = self.g.intern((t,))
        return t

    def chain(self, parts, v):
        for x in reversed(parts):
            v = self.g.apply(x, v)
        return v

    def make(self, mode, parts):
        g = self.g
        if mode == "H":
            p, = parts
            a = self.chain([p]*self.k, g.apply(self.y, self.x))
            t = self.bind(g.apply(self.z, a), 3)
        elif mode == "B":
            t = self.bind(self.chain(parts, g.apply(self.y, self.x)), 2)
        else:
            t = self.bind(self.chain(parts, self.x), 1)
        self.info[t] = mode, parts
        return t

    def letters(self, w):
        mode, parts = self.info[w]
        if mode == "W":
            for p in parts:
                yield from self.letters(p)
        else:
            yield w

    def h(self, w):
        h = self.make("H", (w,))
        verify(self.beta(self.f, w) == self.g.apply(w, h, w))
        return h

    def action(self, w, v):
        kind, parts = self.info[w]
        r = self.beta(w, v)
        if kind == "W":
            verify(r == self.chain(parts, v))
            for p in reversed(parts):
                v = self.action(p, v)
            return v
        if kind == "B":
            y = self.make("W", parts + (v,))
        elif kind == "H":
            y = self.make("B", (v,) + parts*self.k)
        else:
            raise ValueError("unexpected F")
        verify(r == y)
        return y

    def pair(self, w, v):
        # Descend a composition one operand at a time until at least
        # two consecutive F's remain, then take that nested subterm.
        stack = [w]
        while stack[-1] != self.f:
            a = stack.pop()
            kind, parts = self.info[a]
            if kind == "W":
                verify(self.beta(a, v) == self.chain(parts, v))
                stack.extend(parts)
            else:
                v = self.action(a, v)
        stack.pop()
        fv = self.g.apply(self.f, v)
        while stack[-1] != self.f:
            a = stack.pop()
            kind, parts = self.info[a]
            verify(kind == "W" and self.beta(a, fv) == self.chain(parts, fv))
            stack.extend(parts)
        return v

    def evaluate_f(self, v):
        return self.action(self.action(v, self.h(v)), v)

    def check(self, rounds):
        a = self.h(self.f)
        j = self.h(a)
        # A J A F -> J (F^k (A F)). Select F (A F).
        x = self.action(self.action(a, j), a)
        af = self.g.apply(a, self.f)
        verify(self.beta(x, self.f) == self.g.apply(j, self.chain([self.f]*self.k, af)))
        c = self.action(a, self.f)
        e = self.pair(self.action(c, self.h(c)), c)
        r = self.evaluate_f(e)
        for n in range(1, rounds+1):
            y = self.pair(r, self.h(r))
            z = self.evaluate_f(y)
            q = self.pair(z, self.h(z))
            yp = self.pair(self.action(q, self.h(q)), q)
            verify(sum(1 for _ in self.letters(q)) == (self.k**2+3*self.k+3)**n)
            verify(sum(1 for _ in self.letters(yp)) == (self.k+2)**n)
            r = self.evaluate_f(yp)
        return len(self.g.nodes)


def test():
    source = "0100011010000101100000000111100111110011101010"
    for k, n in [(1, 3), (2, 2), (3, 2)]:
        f = leaf(k)
        t = (((0, 0),), f)
        verify(discover(t) == (1, k))
        verify(discover((f, f)) == (0, k))
        verify(discover((((0,),), t)) is None)
        verify(discover((f, leaf(k+1)), 0) is None)
        verify(discover((f,)) is None)
        if k == 1:
            verify(parse(source) == t and encode(t) == source)
            verify(run(t).steps == 7 and run(t).status == "halt")
        print(k, n, Words(k).check(n))


if __name__ == "__main__":
    test()
