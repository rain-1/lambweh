"""Force a delayed operand via a finite chain of continuations. Note 48."""

from algebra import free
from indexed import X, Y, Z, reaches, trace
from induction import split


def law(f):
    # F x -> x (H x), H x y z -> x (z (y (lambda _. z))).
    for outer, u in trace((f, X)):
        if type(u) != tuple or len(u) != 2 or u[0] != X:
            continue
        inner = reaches(((u[1], Y), Z), (X, (Z, (Y, (Z,)))))
        if inner:
            return [outer, inner]


def search(t):
    if free(t):
        return
    for cut, u in trace(t, 8):
        f, args = split(u)
        if args[:2] == [f, f]:
            shape = "left"
        elif args and args[0] == (f, f):
            shape = "right"
        else:
            continue
        if laws := law(f):
            return dict(rule="forcing_chain", cut=cut, shape=shape, laws=laws)
