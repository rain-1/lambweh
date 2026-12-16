"""Two inductions for self-application with an inserted identity. See note 28."""

from algebra import free
from indexed import X, Y, Z, fill, reaches, trace
from induction import split
from refine import simplify

I = (0,)


def search(t):
    if free(t):
        return
    for cut, u in trace(t, 8):
        f, args = split(u)
        if type(f) == int or not args or args[0] != f:
            continue
        for outer, v in trace((f, X)):
            if type(v) != tuple or len(v) != 2 or v[0] != X:
                continue
            h, xs = split(v[1])
            if h != X or not xs:
                continue
            if xs[:-1] == [I]:
                lemma, rhs = "swap", (X, (Z, Y))
            elif len(xs) == 1:
                lemma, rhs = "square", ((Y, I), (X, Z))
            else:
                continue
            if inner := reaches(((xs[-1], Y), Z), rhs):
                if lemma == "swap":
                    entry = swap_entry()
                else:
                    # Check F (D I) reduces to I, including under a binder.
                    q = (f, fill(xs[-1], I))
                    for entry in range(13):
                        if q == I:
                            break
                        q = simplify(q)
                    else:
                        continue
                return {
                    "entry": entry,
                    "rule": "doubling",
                    "lemma": lemma,
                    "cut": cut,
                    "outer": outer,
                    "inner": inner,
                }


def swap_entry():
    """Check the finite word calculations needed to reach the growing suffix."""
    f = ("F",)
    steps = 0

    def box(w):
        return (("B", w),)

    def section(w):
        return (("Q", w),)

    def act(w, y):
        nonlocal steps
        for letter in reversed(w):
            steps += 1
            if letter == "F":
                y = act(y, act(act(y, ()), box(y)))
            elif letter[0] == "B":
                y = letter[1] + section(y)
            else:
                y = act(y, letter[1])
        return y

    def strict(w):
        return all(c == "F" or c[0] == "Q" for c in w)

    def operand(w):
        return act(act(w, ()), box(w))

    p = box(f)
    r = section(p)
    h = f + section(())
    l = f + section(box(r))
    m = r + section(h)
    n = r + section(m)
    u = f + section(h)
    # F F -> F R -> R L -> F L. The forced operand of L leads to F N.
    # The forced call N I leads to F U. U applied to its operand reaches F (Q H).
    checks = [
        operand(f) == r,
        operand(r) == l,
        act(p, box(r)) == l,
        strict(l),
        act(l, ()) == n,
        act(p, m) == f + section(m),
        act(box(r), m) == n,
        strict(n),
        act(p, h) == u,
        operand(u) == box(()),
        act(box(()), h) == section(h),
    ]
    if not all(checks):
        raise ValueError("invalid entry to the swap induction")
    return steps
