"""Prove full divergence by cutting composition words. See note 53."""

from box_words import A, B, Words
from indexed import X, Y, reaches, trace
from nonerasing import nonerasing

HOLE = -3


def family(t):
    """Recognize F F with F x = x (x (H x)), H x y = x (B y)."""
    if not nonerasing(t):
        return
    for cut, u in trace(t, 8):
        if type(u) != tuple or len(u) != 2 or u[0] != u[1]:
            continue
        for outer, v in trace((u[0], X)):
            if (type(v) != tuple or len(v) != 2 or v[0] != X
                    or type(v[1]) != tuple or len(v[1]) != 2 or v[1][0] != X):
                continue
            for kind, body in (("reverse", (1, (Y, 0))), ("forward", (Y, (1, 0)))):
                inner = reaches((v[1][1], Y), (X, ((body,),)))
                if inner:
                    return kind, [cut, outer, inner]


class Projection(Words):
    def __init__(self, kind):
        super().__init__()
        if kind not in ("forward", "reverse"):
            raise ValueError(kind)
        self.reverse = kind == "reverse"
        self.mass = {A: 1, B: 0, HOLE: 0}
        self.cuts = {}

    def weight(self, w):
        return sum(self.mass[a] for a in w)

    def box(self, w):
        i = super().box(w)
        if i not in self.mass:
            self.mass[i] = self.weight(w)
        return i

    def double(self, w):
        tail = (self.box(w), B)
        return tail + w + w if self.reverse else w + w + tail

    def act(self, w, x):
        """Act on the entire word before doing any projection."""
        for a in reversed(w):
            if a == A:
                j = self.box(x)
                k = self.box((j,))
                x = (k, B, j, j) if self.reverse else (j, j, k, B)
            elif a == B:
                x = (self.box(x),)
            elif a >= 0:
                x = x + self.words[a] if self.reverse else self.words[a] + x
            else:
                raise ValueError("unprojected hole")
        return x

    def cut(self, a, depth):
        if a < 0:
            return a
        if not depth:
            return HOLE
        if (a, depth) not in self.cuts:
            w = tuple(self.cut(b, depth - 1) for b in self.words[a])
            if w.count(HOLE) > 1:
                # The composition from the first through the last hole
                # can itself be replaced by one fresh variable.
                w = w[:w.index(HOLE) + 1] + w[len(w) - w[::-1].index(HOLE):]
            self.cuts[a, depth] = self.box(w)
        return self.cuts[a, depth]

    def pieces(self, w):
        """Choose a subcomposition, possibly inside a single box."""
        start = 0
        for i, a in enumerate(w + (HOLE,)):
            if a == HOLE:
                v = w[start:i]
                if len(v) > 1:
                    yield v
                elif v and v[0] >= 0:
                    yield from self.pieces(self.words[v[0]])
                start = i + 1
            elif start == i and a == B:
                start += 1

    def successors(self, w, depth):
        raw = self.act(w, (HOLE,))
        return [tuple(self.cut(a, depth) for a in part) for part in self.pieces(raw)]


def find(kind, depth, budget):
    m = Projection(kind)
    todo = [(m.example(), 0, None)]
    active, visited, stack, path = {}, set(), [], []
    while todo:
        w, d, edge = todo.pop()
        while len(stack) > d:
            del active[stack.pop()]
            path.pop()
        if w in active:
            start = active[w]
            if any(A in v for v in stack[start:]):
                return dict(depth=depth, path=path[1:] + [edge], start=start)
        if w in visited:
            continue
        if len(visited) >= budget:
            return
        visited.add(w)
        active[w] = d
        stack.append(w)
        path.append(edge)
        choices = enumerate(m.successors(w, depth))
        for j, v in sorted(choices, key=lambda pair: m.weight(pair[1])):
            if m.weight(v) >= 2:
                todo.append((v, d + 1, j))


def search(t, depths=range(4, 10), budget=2000):
    match = family(t)
    if match:
        kind, laws = match
        for depth in depths:
            if proof := find(kind, depth, budget):
                return dict(proof, rule="box_cycle", kind=kind, laws=laws)


def validate(t, p):
    """Use only the given edges. A repeat without a marked step is insufficient."""
    if (set(p) != {"rule", "kind", "laws", "depth", "path", "start"}
            or p["rule"] != "box_cycle" or family(t) != (p["kind"], p["laws"])):
        return False
    depth, path, start = p["depth"], p["path"], p["start"]
    if (type(depth) != int or not 1 <= depth <= 64 or type(path) != list
            or type(start) != int or not 0 <= start < len(path)):
        return False
    m = Projection(p["kind"])
    w = m.example()
    marks = 0
    for i, choice in enumerate(path):
        if i == start:
            target = w
        if i >= start:
            marks += w.count(A)
        choices = m.successors(w, depth)
        if type(choice) != int or not 0 <= choice < len(choices):
            return False
        w = choices[choice]
    return marks > 0 and w == target
