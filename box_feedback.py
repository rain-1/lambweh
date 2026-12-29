"""Recognize the composition family from note 193, proving no head normal form.

A witness (prefix moves, k) locates F_k with a qualifying first argument.
A move opens a leading lambda or contracts a head redex. The induction is
on paper. Replay checks the syntactic hypotheses, including exact closures.
"""
from blc import encode, parse, run, subst


def power(k):
    u = 0
    for _ in range(k):
        u = 1, u
    return u


def box(x, k):
    return (((x, power(k)),),)


def erase(t):
    return (t,)


def letter(k):
    # x occurs at indices 0, 1, 3 respectively.
    return ((0, erase((1, box(3, k)))),)


def k_of(t):
    try:
        p = t[0][1][0][1][0][0][1]
    except (IndexError, TypeError):
        return None
    k = 0
    while type(p) is tuple and len(p) == 2 and p[0] == 1:
        k += 1
        p = p[1]
    return k if k and t == letter(k) else None


def depth(t, f, k):
    """Minimum enclosing box depth of an F, or None for a nonword."""
    if t == f:
        return 0
    if type(t) is tuple and len(t) == 1:
        body = t[0]
        if type(body) is tuple and len(body) == 1:
            if type(body[0]) is tuple and len(body[0]) == 2:
                x = body[0][0]
                if t == box(x, k):
                    n = depth(x, f, k)
                    return None if n is None else n + 1
        elif type(body) is tuple and len(body) == 2:
            x, arg = body
            if type(arg) is tuple and len(arg) == 2 and arg[1] == 0:
                a, b = depth(x, f, k), depth(arg[0], f, k)
                if a is not None and b is not None:
                    return min(a, b)
    return None


def discover(t, limit=12):
    """Closed BLC syntax. None is inconclusive, including a resource cutoff."""
    try:
        for i in range(limit + 1):
            stack = []
            while type(t) is tuple and len(t) == 2:
                t, a = t
                stack.append(a)
            if type(t) is int:
                return None
            if stack:
                k = k_of(t)
                if k and depth(stack[-1], t, k) in (0, 1):
                    return i, k
            if i == limit:
                return None
            # Open binders use negative labels. No argument has a free
            # nonnegative index, so blc.subst needs no lifting here.
            t = subst(t[0], stack.pop() if stack else -1-i)
            while stack:
                t = t, stack.pop()
    except RecursionError:
        return None


def verify(ok):
    if not ok:
        raise ValueError("box check failed")


def test():
    source = "0100011010000110000111000000111110011100111010"
    x, y, t = -1, -2, -3
    for k in (1, 2, 3, 5, 20):
        f = letter(k)
        compose = ((x, (y, 0)),)
        verify(subst(compose[0], t) == (x, (y, t)))
        verify(subst(f[0], x) == (x, erase((x, box(x, k)))))
        kt = erase(t)
        h = subst(f[0], kt)
        verify(subst(h[0][0], h[1]) == t)
        # D(X) Y = λu.X(Y^k u). At K(t), one inner contraction suffices.
        b = subst(box(x, k)[0], y)
        rhs = 0
        for _ in range(k):
            rhs = y, rhs
        verify(b == ((x, rhs),))
        a, c = subst(box(x, k)[0], kt)[0][1]
        verify(((x, subst(a[0], c)),) == erase((x, t)))
        w = box(f, k)
        verify(discover((f, ((w, (w, 0)),))) == (0, k))
        verify(discover((f, box(w, k)), limit=0) is None)
        verify(discover((f, box(f, k+1)), limit=0) is None)
        verify(discover((f, (0,))) is None)
        verify(discover((((0,),), (f, f))) is None)
        m = (((0, 0),), f)
        verify(discover(m) == (1, k))
        verify(run(m).steps == 6 and run(m).status == "halt")
        if k == 2:
            verify(encode(m) == source and parse(source) == m)
    print("box feedback checked", source, discover(parse(source)))


if __name__ == "__main__":
    test()
