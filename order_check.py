"""Recheck a ground sample by order constraints, without order propagation."""


def constraints(data, limit=None):
    le, root, lams, apps, facts, cuts, diags, pairs = data
    n = len(le)
    if limit:
        n = min(n, limit)
    if root >= n:
        raise ValueError
    for i in range(n):
        yield f"(declare-const x{i} Int)"
    for i in range(n):
        yield f"(assert (and (>= x{i} 0) (<= x{i} x1)))"
    yield f"(assert (and (= x0 0) (= x{root} 0) (< x2 x1) (<= x3 x2) (<= x3 x4) (< x4 x1) (< x5 x1) (< x3 x6)))"
    for g in lams.values():
        if g < n:
            yield f"(assert (> x{g} 0))"
    for a, b in diags:
        if max(a, b) < n:
            yield f"(assert (<= x{a} x{b}))"

    def small(i, k):
        return f"(< x{i} x{k})" if k else f"(= x{i} 0)"

    seen = [
        (g, q, b) for (g, q), b in (*apps.items(), *facts.items()) if max(g, q, b) < n
    ]
    for g, q, b in seen:
        yield f"(assert (=> (= x{q} 0) (and (or (> x{g} x2) (= x{b} 0)) (or (= x{g} 0) (= x{g} x1) (< x{b} x{g})))))"
        yield f"(assert (=> (and (= x{g} x{q}) (> x{g} 0) (< x{g} x6)) (< x{b} x{g})))"
    for (f, x), y in apps.items():
        if max(f, x, y) >= n:
            continue
        yield f"(assert (=> (and (>= x{f} x6) (>= x{x} x6)) (>= x{y} x6)))"
        yield f"(assert (=> (= x{y} 0) (and (<= x{f} x2) (or (<= x{f} x3) (<= x{x} x3)))))"
        yield f"(assert (=> (< x{y} x1) (and (< x{f} x1) (or (<= x{f} x4) (<= x{x} x4)))))"
        for a, b in ((f, x), (x, f)):
            yield f"(assert (=> (and (<= x{a} x{b}) (> x{b} 0) (< x{b} x6)) (< x{y} x{b})))"
        for (g, k), (c, v) in cuts.items():
            if max(g, k, c, v) < n:
                yield f"(assert (=> (and (<= x{g} x{f}) {small(y, k)}) (and (<= x{x} x{c}) {small(v, k)})))"
        for g, q, b in seen:
            if (f, x, g, q, b) in pairs:
                yield f"(assert (or (< x{f} x{g}) (< x{x} x{q}) (>= x{y} x{b})))"


def refutes(data, limit=None):
    import z3

    engine = z3.SolverFor("QF_IDL")
    engine.from_string("\n".join(constraints(data, limit)))
    r = engine.check()
    if r == z3.unknown:
        raise TimeoutError(engine.reason_unknown())
    return r == z3.unsat
