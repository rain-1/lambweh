"""Necessary inequalities for a root zero on any finite chain. See note 81."""

from algebra import free


def constraints(t, induction=True, deepen=False):
    """Emit a finite selection of valid inequalities. SAT has no implication."""
    if free(t):
        raise ValueError("closed input required")
    # Use syntax with negative integers standing for abstract constants.
    # X0 = 0, X1 = least positive post-fixed label, X2 = last f with f 0 = 0.
    next_id = 3
    apps = {}
    lams = {}
    facts = []
    cuts = {}

    def fresh():
        nonlocal next_id
        next_id += 1
        return next_id - 1

    def label(u):
        if type(u) == int:
            assert u < 0
            return -u - 1
        if len(u) == 2:
            key = label(u[0]), label(u[1])
            if key not in apps:
                apps[key] = fresh()
            return apps[key]
        if u not in lams:
            lams[u] = fresh()
        return lams[u]

    def collect(u):
        if type(u) != int:
            if not free(u):
                label(u)
            for x in u:
                collect(x)

    collect(t)
    root = label(t)
    original = list(lams.items())
    tests = [0, *lams.values(), *apps.values()]
    if induction:
        for u, f in original:
            cuts[f] = fresh()
            if (f, f) not in apps:
                apps[f, f] = fresh()
    from blc import subst

    for u, f in original:
        for x in tests + ([cuts[f]] if induction else []):
            facts.append((f, x, label(subst(u[0], -x - 1))))
    # Follow concrete operator/operand pairs for two further rounds.
    if deepen:
        for _ in range(2):
            bodies = {g: u[0] for u, g in lams.items()}
            for f, x in list(apps):
                if f in bodies:
                    facts.append((f, x, label(subst(bodies[f], -x - 1))))
        # Every observed application also provides a lower bound at
        # coordinatewise larger inputs.
        facts.extend((f, x, y) for (f, x), y in apps.items())
    # Also instantiate every new abstraction at bottom, recursively.
    i = len(original)
    while i < len(lams):
        batch = list(lams.items())[i:]
        i += len(batch)
        for u, f in batch:
            facts.append((f, 0, label(subst(u[0], -1))))
    for i in range(next_id):
        yield f"(declare-const x{i} Int)"
        yield f"(assert (>= x{i} 0))"
    yield "(assert (= x0 0))"
    yield "(assert (< x2 x1))"
    yield f"(assert (= x{root} 0))"
    for f in lams.values():
        yield f"(assert (> x{f} 0))"
    for g, x, b in facts:
        if x == 0 and g in lams.values():
            yield f"(assert (or (= x{b} 0) (> x{g} x2)))"
            yield f"(assert (or (>= x{g} x1) (> x{g} x{b})))"
    for f, c in cuts.items():
        ff = apps[f, f]
        yield f"(assert (or (>= x{ff} x1) (>= x{c} x{f})))"
        for g, x, b in facts:
            if g == f and x == c:
                yield f"(assert (or (>= x{ff} x1) (< x{b} x1)))"
    for (f, x), y in apps.items():
        yield f"(assert (or (<= x{f} x2) (> x{y} 0)))"
        yield f"(assert (or (< x{f} x1) (>= x{y} x1)))"
        for g, q, b in facts:
            yield f"(assert (or (< x{f} x{g}) (< x{x} x{q}) (>= x{y} x{b})))"
        for g, c in cuts.items():
            gg = apps[g, g]
            yield f"(assert (or (< x{f} x{g}) (< x{x} x{g}) (>= x{y} x1) (and (< x{gg} x1) (<= x{x} x{c}))))"


def excludes(t, induction=True, timeout_ms=0, deepen=False):
    import z3

    engine = z3.SolverFor("QF_IDL")
    engine.set(timeout=timeout_ms)
    engine.from_string("\n".join(constraints(t, induction, deepen)))
    status = engine.check()
    if status == z3.unknown:
        raise TimeoutError(engine.reason_unknown())
    return status == z3.unsat


if __name__ == "__main__":
    import argparse

    from blc import parse

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("bits")
    args = parser.parse_args()
    t = parse(args.bits)
    for name, induction, extra in (
        ("ground", False, False),
        ("boundary", True, False),
        ("extra", True, True),
    ):
        if excludes(t, induction, deepen=extra):
            print(f"No finite monotone chain proves zero at this root ({name}).")
            break
    else:
        print("Inconclusive.")
