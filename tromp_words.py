"""Normalization of composition words with TTA as a primitive (notes 77–82)."""

from functools import cache


class Limit(Exception):
    """No conclusion."""


def prove(parts=(), limit=180000, *, mode="plain"):
    """No unfinished proof is reused. Return distinct nonempty state count."""
    if not __debug__:
        raise RuntimeError("run without -O")
    X, C = 1, 2
    arena = [()]

    @cache
    def w(t):
        if not t:
            return 0
        if len(t) > 300 or len(arena) > limit:
            raise Limit
        arena.append(t)
        return len(arena) - 1

    def box(t):
        return w(((t, 0),))

    b = w(((0, 1),))
    x = w((X,))
    c = w((C,))

    def wrap(t, k):
        if k > 3000:
            raise Limit
        if not t:
            return t
        for _ in range(k):
            t = box(t)
        return t

    def join(l, r):
        # A context (p,k) stands for [p] followed by k composition letters.
        # Joining X U X emits a separate proof obligation for the middle.

        a = arena[l]
        d = arena[r]
        if not l or not r:
            return l or r
        if type(a[-1]) == tuple and type(d[0]) == tuple:
            p, k = a[-1]
            q, j = d[0]
            t = a[:-1] + ((join(p, wrap(q, k)), k + j),) + d[1:]
        else:
            t = a + d
        if t.count(X) > 1:
            i = t.index(X)
            j = t.index(X, i + 1)
            need(w(t[i + 1 : j]))
            t = t[:i] + t[j:]
        if mode != "plain" and X in t:
            # Note 68. X [u X] B^k is inert provided N(u).
            i = t.index(X)
            while i + 1 < len(t) and t[i + 1] != C:
                p, _ = t[i + 1]
                if p and arena[p][-1] != X:
                    break
                need(p)
                t = t[: i + 1] + t[i + 2 :]
        return w(t)

    def act(z, y=x):
        # C<y> = [y][y][[y]]B. X absorbs y only if we prove N(y).
        for a in reversed(arena[z]):
            if a == X:
                need(y)
                y = x
                continue
            if a == C:
                v = box(y)
                y = join(v, join(v, join(box(v), b)))
            else:
                p, k = a
                y = join(p, wrap(y, k))
        return y

    def need(k):
        if k:
            todo.append(k)

    def comp(*L):
        r = 0
        for k in L[::-1]:
            r = join(k, r)
        return r

    done = set()
    active = set()
    stack = []
    todo = []

    def expand(k):
        if X in arena[k]:
            i = arena[k].index(X)
            need(w(arena[k][:i]))
            need(w(arena[k][i + 1 :]))
        else:
            need(act(k))

    def run(z):
        todo.append(z)
        while todo:
            k = todo.pop()
            if k < 0:
                assert -k == stack.pop()
                active.remove(-k)
                done.add(-k)
                continue
            if k in done:
                continue
            if k in active:
                raise Limit
            stack.append(k)
            active.add(k)
            todo.append(-k)
            expand(k)

    def compile_part(a):
        # F<[u]> = u u [u] B. The only other F is inside H(H(F)) = C.
        rows = [x, None, x, x]
        for tag, i, *rest in a:
            if tag == "H":
                if i == 1:
                    z = None
                else:
                    assert a[i - 4] == ["H", 1]
                    z = c
            elif tag == "B":
                z = box(rows[i])
            elif i == 1:
                j = rest[0]
                assert a[j - 4][0] == "B"
                u = rows[a[j - 4][1]]
                z = comp(u, u, box(u), b)
            else:
                assert tag == "@"
                z = act(rows[i], rows[rest[0]])
            rows.append(z)
        need(rows[-1])
        return set(todo)

    def bridge():
        # Note 81. Multiplication in the formulae is composition.
        def L(a):
            return comp(c, box(a))

        def J(a):
            m = comp(a, L(a), L(comp(a, L(a))))
            return comp(a, L(m), b)

        def O(a, t):
            return comp(a, L(a), L(a), L(t))

        def W(a):
            k = comp(L(a), L(O(a, J(a))))
            return comp(box(comp(box(k), b, b)), b)

        s = comp(c, c, box(c), b)
        p = comp(s, box(x))
        y = W(p)
        r = comp(s, s, box(s), b)
        tail = O(y, comp(J(y), x))
        core = comp(J(p), tail)
        assert not todo
        assert act(s, p) == y and act(s, y) == W(y) and not todo
        # Note 82. The test Y<Y> is necessary by factoring the
        # unfused core as J(P) Y followed by the remaining letters.
        if mode in ("self", "left", "right", "both", "p"):
            pair = comp(J(p), y)
            K = comp(L(p), L(O(p, pair)))
            assert act(y, y) == comp(box(K), b, b) and not todo
            if mode == "self":
                run(pair)
            elif mode == "p":
                run(act(p, p))
            else:
                z = act(s, x)
                run(act(y if mode == "right" else z, y if mode == "left" else z))
        elif mode == "bases":
            run(comp(L(p), L(x)))
            run(O(p, x))
        elif mode == "core":
            run(core)
        elif mode == "necessity":
            frontier = {r}
            for depth in range(10):
                if core in frontier:
                    return depth
                for a in sorted(frontier):
                    expand(a)
                frontier = set(todo)
                todo.clear()
            raise ValueError("core not reached")
        elif mode == "sufficiency":
            # Assuming N(core) gives N(tail) by nonerasure before
            # context fusion. Never reused by an unconditional run.
            done.update((core, tail))
            run(r)
            return len(done) - 2
        else:
            raise ValueError("unknown mode")
        return len(done)

    try:
        if mode != "plain":
            if parts:
                raise ValueError("unexpected graphs")
            return bridge()
        if not parts:
            S = comp(c, c, box(c), b)
            run(comp(S, box(S), b))
        for part in parts:
            goals = compile_part(part)
            todo.clear()
            for z in sorted(goals):
                run(z)
        return len(done)
    finally:
        w.cache_clear()


def verify(parts):
    counts = prove(), prove(parts[4:7])
    assert counts == (17902, 15494)
    return counts


def search():
    for mode in ("right", "self", "core"):
        try:
            print(mode, "proved", prove(mode=mode))
        except Limit:
            print(mode, "open at this limit")
