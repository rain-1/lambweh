"""Forward chaining for unrestricted finite-chain exclusion."""

from dataclasses import dataclass

from algebra import free
from blc import subst


class Conflict(Exception):
    pass


class Order:
    def __init__(self):
        self.le = []
        self.lt = []
        self.version = 0

    def fresh(self):
        i = len(self.le)
        self.le.append(1 << i)
        self.lt.append(0)
        return i

    def add(self, i, j, strict=False):
        """Close the new edge under predecessors of i and successors of j."""
        if (self.lt if strict else self.le)[i] >> j & 1:
            return
        if (self.le if strict else self.lt)[j] >> i & 1:
            raise Conflict
        self.version += 1
        le, lt = self.le, self.lt
        bit = 1 << i
        for a, row in enumerate(le):
            if row & bit:
                lt[a] |= le[j] if strict or lt[a] & bit else lt[j]
                le[a] |= le[j]


@dataclass(frozen=True)
class Plan:
    thresholds: tuple = (0, 1)
    closures: bool = False
    zero: bool = False
    cross: bool = False
    diagonal: bool = False
    self_test: bool = False
    budget: int = 220
    depth: int = 14


PLANS = {
    "boundary": Plan(),
    "bare": Plan(()),
    "closures": Plan(closures=True, budget=370),
    "zero": Plan(zero=True, budget=330),
    "light": Plan((), zero=True, budget=300, depth=20),
    "cross": Plan((), zero=True, cross=True, budget=330),
    "dense": Plan(zero=True, cross=True, budget=640, depth=20),
    "diagonal": Plan((0, 1, 6), zero=True, cross=True, diagonal=True, budget=640),
    "self": Plan((0, 1, 6), zero=True, self_test=True, diagonal=True, budget=460),
    "top_self": Plan((1,), zero=True, self_test=True, budget=450, depth=13),
    "bare_self": Plan(
        (), zero=True, diagonal=True, self_test=True, budget=450, depth=13
    ),
}


def saturate(t, plan, audit=None):
    """Raise Conflict only for contradictory necessary conditions. See note 84."""
    if free(t):
        raise ValueError("closed input required")
    o = Order()
    le, lt, add = o.le, o.lt, o.add
    # Symbolic name IDs, not numerical labels.
    # 0 bottom, 1 top after truncation, 2 h, 3 d, 4 r, 5 rr, 6 t.
    for _ in range(7):
        o.fresh()
    apps = {(0, 1): 0, (2, 0): 0, (3, 3): 0, (4, 4): 5, (1, 0): 1}
    lams = {}
    facts = {}
    cuts = {}
    facts[6, 6] = 6
    add(0, 6, True)
    add(3, 6, True)
    add(5, 1, True)
    add(4, 1, True)
    add(3, 4)
    add(2, 1, True)
    add(3, 2)

    def app(f, x):
        if (f, x) not in apps:
            apps[f, x] = o.fresh()
        return apps[f, x]

    def label(u):
        if type(u) == int:
            assert u < 0
            return -1 - u
        if len(u) == 2:
            return app(label(u[0]), label(u[1]))
        if u not in lams:
            g = lams[u] = o.fresh()
            add(0, g, True)
        return lams[u]

    def collect(u):
        if type(u) != int:
            if not free(u):
                label(u)
            for x in u:
                collect(x)

    # Negative integers stand for opaque labels. Substitution does not
    # change them, even as the bodies of nested abstractions are opened.
    def test(u, q):
        g = lams[u]
        if (g, q) not in facts:
            facts[g, q] = label(subst(u[0], -1 - q))
        return facts[g, q]

    collect(t)
    add(label(t), 0)
    initial = list(lams)
    for u in initial:
        g = lams[u]
        for k in plan.thresholds:
            c = o.fresh()
            cuts[g, k] = c, app(g, c)
        app(g, g)
    probes = [2, 3, 4, 6, *lams.values()]
    n = 0
    diags = []
    pairs = set()
    for step in range(plan.depth):
        if audit is not None:
            audit[:] = [le, label(t), lams, apps, facts, cuts, diags, pairs]
        while n < len(lams):
            batch = list(lams)[n:]
            n += len(batch)
            for u in batch:
                test(u, 0)
                if (
                    plan.diagonal
                    and type(u[0]) == tuple
                    and len(u[0]) == 2
                    and u[0][0] == 0
                ):
                    g = lams[u]
                    x = label(subst(u[0][1], -1))
                    diags.append((app(x, x), app(g, g)))
                    add(app(x, x), app(g, g))
                    if type(u[0][1]) == tuple and len(u[0][1]) == 1:
                        test(u, g)
                if plan.self_test:
                    test(u, lams[u])
                if plan.cross and (u in initial or lt[lams[u]] & 2):
                    for z in probes:
                        test(u, z)
        if plan.closures:
            for g in lams.values():
                for k in range(2):
                    if (g, k) not in cuts:
                        c = o.fresh()
                        cuts[g, k] = c, app(g, c)
        if plan.cross:
            for u, g in list(lams.items()):
                if lt[g] & 2:
                    for z in probes:
                        test(u, z)
        if len(le) > plan.budget:
            return
        for i in range(len(le)):
            add(0, i)
            add(i, 1)
        # Applications provide both bounds. Sampled bodies only give lower bounds.
        seen = [*apps.items(), *facts.items()]
        while True:
            version = o.version
            for (g, q), b in seen:
                if le[q] & 1:
                    if lt[0] >> b & 1:
                        add(2, g, True)
                    if le[6] >> b & 1:
                        add(6, g)
                    if lt[g] & 2 and lt[0] >> g & 1:
                        add(b, g, True)
                    if le[g] >> b & 1 and lt[0] >> g & 1:
                        add(1, g)
                if (
                    le[g] >> q & 1
                    and le[g] >> b & 1
                    and lt[0] >> g & 1
                    and le[q] >> g & 1
                ):
                    add(6, g)
            for (f, x), y in apps.items():
                if le[f] >> x & 1 and le[x] >> f & 1 and lt[y] >> 6 & 1:
                    add(f, 6, True)

                if lt[f] >> 6 & 1 and lt[0] >> f & 1 and le[x] >> f & 1:
                    add(y, f, True)
                if lt[x] >> 6 & 1 and lt[0] >> x & 1 and le[f] >> x & 1:
                    add(y, x, True)
                if le[f] >> x & 1 and lt[0] >> x & 1 and le[x] >> y & 1:
                    add(6, x)
                if le[x] >> f & 1 and lt[0] >> f & 1 and le[f] >> y & 1:
                    add(6, f)
                if lt[y] >> 6 & 1:
                    if le[6] >> f & 1:
                        add(x, 6, True)
                    if le[6] >> x & 1:
                        add(f, 6, True)
                if le[y] & 1:
                    add(f, 2)
                    if le[f] >> x & 1:
                        add(f, 3)
                    if le[x] >> f & 1:
                        add(x, 3)
                    if lt[3] >> f & 1:
                        add(x, 3)
                    if lt[3] >> x & 1:
                        add(f, 3)
                if lt[y] & 2:
                    add(f, 1, True)
                    if le[f] >> x & 1:
                        add(f, 4)
                    if le[x] >> f & 1:
                        add(x, 4)
                    if lt[4] >> f & 1:
                        add(x, 4)
                    if lt[4] >> x & 1:
                        add(f, 4)
                if lt[3] >> f & 1 and lt[3] >> x & 1:
                    add(0, y, True)
                if lt[4] >> f & 1 and lt[4] >> x & 1:
                    add(1, y)
                for (g, k), (c, v) in cuts.items():
                    if (lt[0] >> v & 1 if k == 0 else le[k] >> v & 1) and (
                        le[y] & 1 if k == 0 else lt[y] >> k & 1
                    ):
                        add(f, g, True)
                    if (le[y] & 1 if k == 0 else lt[y] >> k & 1) and lt[c] >> x & 1:
                        add(f, g, True)
                    if le[g] >> f & 1 and (le[y] & 1 if k == 0 else lt[y] >> k & 1):
                        add(x, c)
                        add(v, k, k != 0)
                # g <= f and q <= x imply b <= y. Use contraposition too.
                for (g, q), b in seen:
                    if le[g] >> f & 1:
                        if le[q] >> x & 1:
                            if audit is not None and not le[b] >> y & 1:
                                pairs.add((f, x, g, q, b))
                            add(b, y)
                        elif lt[y] >> b & 1:
                            if audit is not None and not lt[x] >> q & 1:
                                pairs.add((f, x, g, q, b))
                            add(x, q, True)
                    elif le[q] >> x & 1 and lt[y] >> b & 1:
                        if audit is not None and not lt[f] >> g & 1:
                            pairs.add((f, x, g, q, b))
                        add(f, g, True)
            if version == o.version:
                break
        # Test all forced crossings except those covered by a stronger sample.
        before = len(facts)
        for (f, x), y in list(apps.items()):
            if lt[y] & 2:
                for u, g in list(lams.items()):
                    if (
                        not (le[g] >> f & 1)
                        and plan.zero
                        and u in initial
                        and le[y] & 1
                        and not (lt[f] >> g & 1)
                    ):
                        test(u, x)
                    if le[g] >> f & 1:
                        if any(
                            h == g and le[x] >> q & 1 and le[b] >> y & 1
                            for (h, q), b in facts.items()
                        ):
                            continue
                        b = test(u, x)
                        if audit is not None:
                            pairs.add((f, x, g, x, b))
                        add(b, y)
        if len(facts) == before:
            return


def excludes(t, plan, audit=False):
    data = [] if audit else None
    try:
        saturate(t, plan, data)
    except Conflict:
        if audit:
            from order_check import refutes

            if not refutes(data):
                raise AssertionError("independent order check failed")
        return True
    return False


def classify(t):
    for name, plan in PLANS.items():
        if excludes(t, plan):
            return name
    return "open"
