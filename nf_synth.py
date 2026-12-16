"""Optional SMT search for full normalization countermodels. Check with nf_table."""

import json
from itertools import product

import z3 as z

from algebra import free, lambdas
from blc import parse


def solve(t, n, tm=2000, flat=True):
    terms = list(dict.fromkeys(lambdas(t)))
    if sum(n ** len(free(l)) for l in terms) > 700:
        return
    solver = z.Solver()
    solver.set(timeout=tm)
    R = range(n)
    T = z.IntSort()
    A = z.Function("A", T, T, T)
    L = z.Function("L", T, T, z.BoolSort())
    G = z.Function("G", T, z.BoolSort())
    sym = {
        l: z.Function(f"l{i}", *([T] * (len(free(l)) + 1))) for i, l in enumerate(terms)
    }

    def val(u, e):
        if type(u) == int:
            return e[u]
        if len(u) == 1:
            return sym[u](*(e[i] for i in sorted(free(u))))
        return A(val(u[0], e), val(u[1], e))

    def le(x, y):
        return z.Or(x == 0, x == y, y == n - 1) if flat else L(x, y)

    solver.add(z.Not(G(0)), G(1), G(n - 1), z.Not(G(val(t, {}))))
    for i in R:
        solver.add(A(0, i) == 0, A(n - 1, i) == n - 1, A(1, i) == z.If(G(i), 1, 0))
        if not flat:
            solver.add(L(0, i), L(i, i), L(i, n - 1))
        for j in R:
            solver.add(A(i, j) >= 0, A(i, j) < n)
            if not flat:
                solver.add(z.Implies(z.And(G(i), L(i, j)), G(j)))
                for k in R:
                    solver.add(
                        z.Implies(L(i, j), L(A(i, k), A(j, k))),
                        z.Implies(z.And(L(i, j), L(j, k)), L(i, k)),
                    )
    rows = []
    for lam in terms:
        row = []
        for args in product(R, repeat=len(free(lam))):
            v = sym[lam](*args)
            row.append(v)
            solver.add(v >= 0, v < n)
            e = {i + 1: x for i, x in zip(sorted(free(lam)), args)}
            for a in R:
                w = val(lam[0], {**e, 0: a})
                solver.add(le(w, A(v, a)))
                if a == 1:
                    solver.add(z.Implies(G(w), G(v)))
        rows.append(row)
    if solver.check() != z.sat:
        return
    m = solver.model()
    return {
        "rule": "nf_table",
        "app": [[m.eval(A(i, j)).as_long() for j in R] for i in R],
        "le": [[z.is_true(m.eval(le(i, j))) for j in R] for i in R],
        "good": [z.is_true(m.eval(G(i))) for i in R],
        "labels": [[m.eval(v).as_long() for v in row] for row in rows],
    }


if __name__ == "__main__":
    import argparse

    from nf_table import advance, validate

    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("bits")
    cli.add_argument("labels", type=int)
    cli.add_argument("--cut", type=int, default=1)
    cli.add_argument("--preorder", action="store_true")
    args = cli.parse_args()
    t = advance(parse(args.bits), args.cut)
    p = solve(t, args.labels, 10000, not args.preorder)
    if p:
        if not validate(t, p):
            raise ValueError("invalid witness")
        p["cut"] = args.cut
    print(json.dumps(p))
