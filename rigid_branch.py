"""An infinite branch below rigid heads. See note 51."""

from indexed import X, Y, Z, reaches, trace
from induction import split


def law(f):
    # F x -> x (H x) (A x), where A x has a rigid head.
    for outer, u in trace((f, X)):
        h, args = split(u)
        if h != X or len(args) != 2:
            continue
        for rigid, a in trace(args[1]):
            r, _ = split(a)
            if type(r) == int and r >= 0:
                break
        else:
            continue
        # H x y -> x P (x y ...), with P z -> y.
        for inner, v in trace((args[0], Y)):
            head, vs = split(v)
            if head != X or len(vs) != 2:
                continue
            op, tail = split(vs[1])
            if op == X and tail[:1] == [Y] and (pop := reaches((vs[0], Z), Y)):
                return dict(laws=[outer, rigid, inner, pop], padding=len(tail) - 1)


def search(t):
    for cut, u in trace(t, 8):
        f, args = split(u)
        if args and args[0] == f and (p := law(f)):
            return dict(p, rule="rigid_branch", cut=cut)
