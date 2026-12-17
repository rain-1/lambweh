"""Find and check an interaction that disappears on every single cut. Note 65."""

import argparse
from collections import Counter
from functools import cache
import tempfile

from blc import encode, parse
from nonerasing import COMP
import word_cover as wc

X, F, K, Y = range(4)
A = ("H", ("H", F))
# Contracting F composed with B twice under its lambdas gives this term.
A_BODY = ((((2, (2, ((3, (2, (1, 0))),))),),),)


def box(x):
    return "B", x


def call(x, y):
    return "@", x, y


def compose(x, y):
    return call(box(x), y)


def v(x):
    return call(A, compose(A, box(x)))


def tree(part, root):
    if root < 4:
        return root
    tag, *indices = part["code"][root-4]
    u = (tag, *(tree(part, i) for i in indices))
    match u:
        case ("@", 1, ("B", ("B", value))):
            return call(A, value)
    return u


def family(outer, inner, left=X, last=X):
    return v(compose(box(left), call(A, compose(outer, call(v(inner), last)))))


def source(part, mark_y=False):
    """Check syntax with distinct rigid names, folding F [[t]] into A t."""
    u = compose(call(F, box(A)), box(box(K)))
    if part["root"] < 27 or tree(part, 27) != family(u, u, K, Y):
        raise ValueError("unexpected subterm")
    # Cut the first u. Rewrite F [A] in the second by the P law of note
    # 41, then cut the inner box of [[X]]. Keep each occurrence separate.
    p = compose(A, compose(A, compose(("H", box(A)), box(X))))
    return family(X, p, last=Y if mark_y else X)


def graph(t):
    """No shared definitions, so a cut affects just its chosen occurrence."""
    code = []

    def visit(u):
        if type(u) is int:
            return u
        code.append((u[0], *(visit(z) for z in u[1:])))
        return len(code) + 3

    root = visit(t)
    return dict(root=root, code=code)


def cuts(t, path=()):
    if t in (X, K, Y):
        return
    yield path, t, X
    if t != F:
        for i, child in enumerate(t[1:], 1):
            for p, removed, replacement in cuts(child, path + (i,)):
                yield p, removed, t[:i] + (replacement,) + t[i+1:]


def program(t):
    """Use two closed let definitions for A and B, under one rigid binder."""
    def expand(u):
        if u == X:
            return 2
        if u == A:
            return 1
        if u[0] == "@":
            return expand(u[1]), expand(u[2])
        if u[0] == "B":
            return 0, expand(u[1])
        if u[0] == "H":
            return (0, expand(u[1])), 0
        raise ValueError("unexpected letter")

    body = expand(t)
    let_b = ((body,), COMP)
    return (((let_b,), A_BODY),)


def audit(t):
    """Search every one-hole weakening and independently check the two factors."""
    with tempfile.TemporaryDirectory() as tmp:
        exe = wc.build(tmp)

        @cache
        def prove(u):
            stats = wc.run(exe, "prove", [graph(u)])
            return None if stats is None else stats[0]

        return dict(full=prove(t), factors=[prove(z) for z in t[1:]],
                    projections=[(p, u == F, prove(cut)) for p, u, cut in cuts(t) if p])


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("bits")
    cli.add_argument("--blc", action="store_true")
    args = cli.parse_args()
    parts = wc.rs.split(parse(args.bits), [5])
    if not parts:
        print("unknown")
    else:
        goal = source(parts[5])
        if args.blc:
            print(encode(program(goal)))
        else:
            report = audit(goal)
            print("Intact", report["full"], "factors", report["factors"])
            print("Single cuts by proof size", Counter(n for _, _, n in report["projections"]))
