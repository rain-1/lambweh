"""Refute root zero with least prefixed points of captured terms. Note 85."""

from algebra import free, lambdas
from blc import subst

I = (0,)
D = ((0, 0),)


class Sample:
    """Names denote actual labels in a hypothetical truncated chain.

    Names 0 and 1 denote bottom and top. All other names can coincide with
    any label. A finite list of names imposes no bound on the table.
    """

    def __init__(self, t):
        if free(t):
            raise ValueError("closed input required")
        self.n = 2
        self.rules = ["(= x0 0)", "(> x1 0)"]
        self.apps = {}
        self.lams = {}
        self.tests = {}
        for u in lambdas(t):
            if not free(u):
                self.label(u)
        self.rules.append(f"(= x{self.label(t)} 0)")
        self.initial = list(self.lams)

    def fresh(self):
        self.n += 1
        return self.n - 1

    def app(self, f, x):
        if (f, x) not in self.apps:
            self.apps[f, x] = self.fresh()
        return self.apps[f, x]

    def label(self, t):
        if type(t) == int:
            # Negative indices stand for opaque labels, never syntax to reduce.
            if t >= 0:
                raise ValueError("unbound variable")
            return -1 - t
        if len(t) == 2:
            return self.app(self.label(t[0]), self.label(t[1]))
        if t not in self.lams:
            g = self.lams[t] = self.fresh()
            self.rules.append(f"(> x{g} 0)")
        return self.lams[t]

    def test(self, u, x):
        g = self.lams[u]
        if (g, x) not in self.tests:
            self.tests[g, x] = self.label(subst(u[0], -1 - x))
        return self.tests[g, x]

    def instantiate(self, base):
        # Opening a lambda exposes only strictly smaller abstractions.
        n = 0
        while n < len(self.lams):
            batch = list(self.lams)[n:]
            n += len(batch)
            for u in batch:
                for x in base:
                    self.test(u, x)
        for u in self.initial:
            for q in base:
                self.app(self.lams[u], q)

    def cut(self, g):
        c = self.fresh()
        return c, self.app(g, c)

    def maximal(self, g, cut, threshold=0):
        """Last argument taking g below threshold (zero denotes equality to zero).

        No assumption that the set is nonempty. Every implication below
        provides its own existence witness.
        """
        c, v = cut

        def small(y):
            return f"(< x{y} x{threshold})" if threshold else f"(= x{y} 0)"

        for (f, x), y in self.apps.items():
            self.rules.append(
                f"(=> (and (>= x{f} x{g}) {small(y)}) (and (<= x{x} x{c}) {small(v)}))"
            )

    def prefixed(self, ctx, lower, points):
        """Least p >= lower with ctx(p) <= p, sampled at the given points."""
        if free(ctx) != {0}:
            raise ValueError("expected one capture")
        p = self.fresh()

        def value(x):
            return self.label(subst(ctx, -1 - x))

        self.rules.append(f"(and (>= x{p} x{lower}) (<= x{value(p)} x{p}))")
        for c in points:
            self.rules.append(
                f"(or (< x{c} x{lower}) (>= x{c} x{p}) (> x{value(c)} x{c}))"
            )
        return p

    def above_identity(self, ctx):
        i = self.label(I)
        c, u = self.cut(i)
        p = self.prefixed(ctx, i, [c])
        self.app(i, i)
        base = [0, p, c, *[self.lams[g] for g in self.initial]]
        cuts = {}
        extra = []
        for a in self.initial:
            g = self.lams[a]
            if a not in (I, D):
                v, b = self.cut(g)
                cuts[g] = v, b
                base.append(v)
                extra.append(self.app(i, self.label(subst(ctx, -1 - v))))
        self.instantiate(base)
        # Sample inner closures and duplication at compound operands.
        for q in extra + [
            self.label(subst(ctx, -1 - self.lams[u])) for u in self.initial
        ]:
            for g in list(self.lams):
                if g not in self.initial or g == D:
                    self.test(g, q)
        self.maximal(i, (c, u), p)
        for g, cut in cuts.items():
            self.maximal(g, cut)

    def wrapped(self, ctx):
        cuts = {self.lams[u]: self.cut(self.lams[u]) for u in self.initial}
        points = [c for c, _ in cuts.values()]
        p = self.prefixed(ctx, 0, points)
        # The body at zero is bounded by p 0, hence by p after truncation.
        a = self.test(subst(ctx, -1 - p), 0)
        self.rules.append(f"(<= x{a} x{p})")
        self.instantiate([0, p, a, *self.lams.values(), *points])
        for g, cut in cuts.items():
            self.maximal(g, cut, a)

    def smt(self):
        for j in range(self.n):
            yield f"(declare-const x{j} Int)"
        for j in range(self.n):
            yield f"(assert (and (>= x{j} 0) (<= x{j} x1)))"
        for r in self.rules:
            yield f"(assert {r})"
        for (g, q), b in self.tests.items():
            if q == 0:
                yield f"(assert (or (= x{g} x1) (< x{b} x{g})))"
        for (f, x), y in self.apps.items():
            yield f"(assert (and (or (> x{f} 0) (= x{y} 0)) (or (< x{f} x1) (= x{y} x1))))"
            if I in self.lams:
                i = self.lams[I]
                yield f"(assert (or (< x{f} x{i}) (>= x{y} x{x})))"
            for (g, q), b in (*self.apps.items(), *self.tests.items()):
                yield f"(assert (or (< x{f} x{g}) (< x{x} x{q}) (>= x{y} x{b})))"

    def solve(self):
        import z3

        solver = z3.SolverFor("QF_IDL")
        solver.from_string("\n".join(self.smt()))
        r = solver.check()
        if r == z3.unknown:
            raise TimeoutError
        return r == z3.unsat


def refutation(t):
    """Return a successful sample strategy and context, or None if inconclusive."""
    if free(t):
        raise ValueError("closed input required")
    contexts = dict.fromkeys(u for u in lambdas(t) if free(u) == {0})
    for ctx in contexts:
        mode = "above_identity" if 0 in free(ctx[0]) else "wrapped"
        sample = Sample(t)
        getattr(sample, mode)(ctx)
        if sample.solve():
            return mode, ctx
    return None


if __name__ == "__main__":
    import argparse

    from blc import parse

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("bits")
    result = refutation(parse(parser.parse_args().bits))
    print(("No finite chain gives zero", result) if result else "Inconclusive.")
