"""Optional Z3 search for a finite table, followed by exhaustive checking."""

from itertools import product

import z3 as z

from algebra import free, lambdas, validate
from blc import parse
from induction import trace


def synthesize(bits, n, steps=1, timeout=8000, flat=False):
    states = list(trace(parse(bits), steps + 1))
    if len(states) <= steps:
        return
    t = states[-1]
    terms = list(dict.fromkeys(lambdas(t)))
    if sum(n ** len(free(l)) for l in terms) > 500:
        return
    solver = z.Solver()
    solver.set(timeout=timeout)
    R = range(n)
    T = z.IntSort()
    app = z.Function("app", T, T, T)
    le = z.Function("le", T, T, z.BoolSort())
    sym = {
        lam: z.Function(f"l{i}", *([T] * (len(free(lam)) + 1)))
        for i, lam in enumerate(terms)
    }

    def value(u, env):
        if isinstance(u, int):
            return env[u]
        if len(u) == 1:
            return sym[u](*(env[i] for i in sorted(free(u))))
        return app(value(u[0], env), value(u[1], env))

    for x in R:
        solver.add(le(x, x), le(0, x), app(0, x) == 0)
        if x:
            solver.add(z.Not(le(x, 0)))
        for y in R:
            solver.add(app(x, y) >= 0, app(x, y) < n)
            for w in R:
                solver.add(
                    z.Implies(le(x, y), le(app(x, w), app(y, w))),
                    z.Implies(z.And(le(x, y), le(y, w)), le(x, w)),
                )
    if flat:
        for x in R:
            solver.add(app(n - 1, x) == n - 1)
            for y in R:
                solver.add(le(x, y) == (x == 0 or x == y or y == n - 1))
        for i, t0 in enumerate(l for l in terms if not free(l)):
            solver.add(sym[t0]() == i + 1)
    rows = []
    for lam in terms:
        row = []
        for args in product(R, repeat=len(free(lam))):
            v = sym[lam](*args)
            row.append(v)
            solver.add(v > 0, v < n)
            env = {i + 1: x for i, x in zip(sorted(free(lam)), args, strict=True)}
            for a in R:
                solver.add(le(value(lam[0], {**env, 0: a}), app(v, a)))
        rows.append(row)
    solver.add(value(t, {}) == 0)
    if solver.check() != z.sat:
        return
    model = solver.model()
    proof = {
        "rule": "algebra",
        "steps": steps,
        "app": [[model.eval(app(x, y)).as_long() for y in R] for x in R],
        "le": [[z.is_true(model.eval(le(x, y))) for y in R] for x in R],
        "labels": [[model.eval(v).as_long() for v in row] for row in rows],
    }
    if not validate(bits, proof):
        raise ValueError("invalid solver certificate")
    return proof
