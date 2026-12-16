"""Find forced infinite products of composition words. Note 25."""

from algebra import free
from indexed import X, Y, Z, reaches, trace
from induction import split
from refine import beta
from reserve import strip

H = "h"
F = "f"
G = "g"
P = "p"
I = (0,)


def profile(w):
    need = gain = 0
    for c in w:
        if type(c) == str:
            r, s = 0, 2 if c == F else 1
        else:
            r, s = profile(c)
            r += 1
        need = max(need, r - gain)
        gain += s
    return need, gain


def invariant(w, m):
    pos = [i for i, c in enumerate(w) if type(c) == str]
    if len(pos) < 2:
        return
    a, b = pos[-2:]
    if w[a] != H or w[b] != H:
        return
    p, q, r = w[:a], w[a + 1 : b], w[b + 1 :]
    if any(type(c) == str for c in q + r):
        return
    u = strip(q)
    s = strip(r)
    if any(type(c) == str for c in s):
        return
    d = strip(s)
    if profile(u + d)[1] < 2:
        return
    for i in range(3):
        rp, sp = profile(p)
        if rp > m:
            return
        if m + sp >= max(profile(v)[0] for v in (p, u, d, w)):
            return [i, m, rp, sp, len(u), len(d)]
        m += sp
        y = s + (w,)
        p = u + d + p
        r = r + (y,)
        d = d + d + w
        w = p + (H,) + q + (H,) + r
        s = s + y
    return


def act(w, y, gas):
    for c in reversed(w):
        gas[0] -= 1
        if gas[0] < 0 or len(y) > 120:
            raise ValueError
        if c == H:
            y = act(y, (y,), gas)
        elif c == P:
            y = act(y, (H,), gas)
        elif c == F:
            y = act(act(y, (H,), gas), y, gas)
        elif c == G:
            y = act(y, act(y, (H,), gas), gas)
        else:
            y = c + y
    return y


def solve(w, a, tail=()):
    from collections import deque

    todo = deque([(w, a, tail, 0, [])])
    for _ in range(200):
        if not todo:
            return
        w, a, tail, m, path = todo.popleft()
        if len(path) > 25 or len(w) > 70:
            continue
        if profile(w)[1] + profile(a)[1] > 260:
            continue
        n = m + len(tail)
        if w == (H,):
            p = invariant(a, n)
            if p:
                return [path, p]
            todo.append((a, (a,), tail, m, path + ["H"]))
        elif w == (P,):
            todo.append((a, (H,), tail, m, path + ["P"]))
        elif w == (F,):
            todo.append((a, (H,), (a,) + tail, m, path + ["F"]))
        elif w == (G,):
            r, s = profile(a)
            if r <= n:
                todo.append((a, (H,), (), n + s, path + ["strict"]))
            try:
                todo.append((a, act(a, (H,), [80]), tail, m, path + ["G"]))
            except ValueError:
                pass
        elif len(w) <= 1:
            if tail:
                todo.append(
                    ((w[0] if w else ()) + a, tail[0], tail[1:], m, path + ["box"])
                )
        else:
            for i, c in enumerate(w):
                if i and type(c) != str:
                    continue
                r, s = profile(w[:i])
                if r > n:
                    continue
                try:
                    b = act(w[i + 1 :], a, [100])
                except ValueError:
                    continue
                todo.append(((c,), b, () if i else tail, n + s if i else m, path + [i]))


def law(h):
    for outer, v in trace((h, X)):
        if type(v) != tuple or len(v) != 2 or v[0] != X:
            continue
        if inner := reaches(((v[1], Y), Z), (X, (Y, Z))):
            return [outer, inner]


def search(t, full=False):
    if not free(t) <= {0}:
        return
    t = beta(t, -10)
    for cut, u in trace(t, 5):
        f, args = split(u)
        if not args or type(f) == int or free(f):
            continue
        for outer, v in trace((f, X)):
            h, a = split(v)
            if h != X or not a:
                continue
            c = a[0]
            if (
                len(a) == 2
                and args[0] == f
                and reaches(((c, Y), Z), (X, (Y, Z)))
                and a[1] == (X, I)
            ):
                return {
                    "rule": "composition",
                    "lemma": "cascade",
                    "outer": outer,
                    "cut": cut,
                }
            if len(a) == 1 and law(f):
                kind = H
            elif a[1:] == [X] and not free(c) and law(c):
                kind = F
            elif (
                len(a) == 1
                and type(c) == tuple
                and len(c) == 2
                and c[0] == X
                and not free(c[1])
                and law(c[1])
            ):
                kind = G
            else:
                continue

            def convert(z, f=f, kind=kind):
                if z == f:
                    return (kind,)
                if kind == H and not free(z):
                    if reaches((z, Y), ((Y, f), Y)):
                        return (F,)
                    if reaches((z, Y), (Y, f)):
                        return (P,)
                if z == I:
                    return ()
                if type(z) != tuple or len(z) != 2:
                    raise ValueError
                return act(convert(z[0]), convert(z[1]), [120])

            for n in range(1, len(args) + 1):
                try:
                    first, *tail = map(convert, args[:n])
                    p = solve((kind,), first, tuple(tail))
                    if p:
                        return {
                            "rule": "composition",
                            "lemma": kind,
                            "outer": outer,
                            "cut": cut,
                            "arity": n,
                            "reserve": p,
                        }
                except ValueError:
                    pass
