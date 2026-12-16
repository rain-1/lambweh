"""Check local symbolic hypotheses for the stack inductions in note 6."""

from balance import X, Y, Z, reaches, reductions
from blc import parse
from induction import split
from layers import atoms


def parts(u):
    if type(u) == tuple and len(u) == 2:
        return u
    return None, None


def check(f):
    for outer, u in reductions((f, X)):
        op, args = split(u)
        if not outer or op != X or len(args) not in (1, 2):
            continue
        g = args[0]
        if len(args) == 2:
            pop = reaches((args[1], Y), X)
            swap = reaches(((g, Y), Z), ((X, Z), Y))
            if pop and swap:
                return {"rule": "swap", "outer": outer, "pop": pop, "swap": swap}
            continue
        for inner, v in reductions((g, Y)):
            if inner == 0:
                continue
            # G(x) y -> x (K x) y (K y)
            op, vs = split(v)
            if (
                op == X
                and len(vs) == 3
                and vs[1] == Y
                and atoms(vs[0]) == {X}
                and atoms(vs[2]) == {Y}
            ):
                from induction import fill

                # fill replaces the opaque X, without capturing bound indices.
                if fill(vs[0], Y) == vs[2] and (pop := reaches((vs[0], Y), X)):
                    return {
                        "rule": "self_layers",
                        "outer": outer,
                        "inner": inner,
                        "pop": pop,
                    }
            # G(x) y -> x^r (P y)
            r = 0
            p = v
            while parts(p)[0] == X:
                r += 1
                p = p[1]
            if r < 2 or atoms(p) != {Y}:
                continue
            for push, w in reductions((p, Z)):
                head, c = parts(w)
                if head == Y and atoms(c) == {Z} and (pop := reaches((c, X), Z)):
                    return {
                        "rule": "words",
                        "outer": outer,
                        "inner": inner,
                        "push": push,
                        "pop": pop,
                        "r": r,
                    }


def prove(bits):
    for i, t in reductions(parse(bits), 5):
        if len(t) == 2 and t[0] == t[1]:
            result = check(t[0])
            if result:
                return dict(result, steps=i)
