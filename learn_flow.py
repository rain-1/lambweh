"""Synthesize finite argument classifiers from flow collisions. See note 91."""

from collections import Counter
from functools import cache
from itertools import product
from random import Random

import flow
import nf_flow
from algebra import free


def evaluator(app, lam):
    @cache
    def visit(t, e):
        if type(t) == int:
            return e[t]
        if len(t) == 1:
            return lam(visit(t[0], (0,) + e))
        return app(visit(t[0], e), visit(t[1], e))

    return visit


class Diagram:
    """A ground equation diagram. Index zero is the binder and rigid marker."""

    def __init__(self):
        self.nodes = [()]
        self.ids = {}
        self.rep = {nf_flow.FRESH: 0}
        self.pairs = set()
        self.visit = evaluator(self.intern, self.intern)

    def intern(self, *xs):
        if xs not in self.ids:
            self.ids[xs] = len(self.nodes)
            self.nodes.append(xs)
        return self.ids[xs]

    def record(self, address, t, env):
        v = self.visit(t, tuple(self.rep[a] for a in env))
        u = self.rep.setdefault(address, v)
        if u != v:
            self.pairs.add((min(u, v), max(u, v)))

    def finish(self):
        self.visit.cache_clear()
        del self.visit
        self.rep.clear()
        self.ids.clear()
        # Prefer contradictions that can be tested after just a few lookups.
        self.pairs = sorted(self.pairs, key=lambda p: p[1])
        return self

    def preserves(self, table):
        a, l = table
        values = [0]
        for u, v in self.pairs:
            while len(values) <= v:
                xs = self.nodes[len(values)]
                x = values[xs[0]]
                values.append(l[x] if len(xs) == 1 else a[x][values[xs[1]]])
            if values[u] != values[v]:
                return False
        return True

    def split(self, table, rank=0):
        """Refine the most frequent conflicting transition, chasing through equal inputs."""
        a, l = table
        labels = [0]
        inputs = [()]
        for xs in self.nodes[1:]:
            args = tuple(labels[i] for i in xs)
            labels.append(l[args[0]] if len(xs) == 1 else a[args[0]][args[1]])
            inputs.append(args)
        counts = Counter()
        todo = list(self.pairs)
        visited = set()
        while todo:
            u, v = todo.pop()
            if labels[u] != labels[v] or u == v or (u, v) in visited:
                continue
            visited.add((u, v))
            if inputs[u] == inputs[v]:
                todo.extend(zip(self.nodes[u], self.nodes[v], strict=True))
            else:
                for i in (u, v):
                    if i:
                        counts[inputs[i]] += 1
        if not counts:
            return
        choices = sorted(counts, key=lambda x: (-counts[x], x))
        split = choices[rank % len(choices)]
        n = len(l)
        # One new colour, projecting to the old output of this cell.
        old = l[split[0]] if len(split) == 1 else a[split[0]][split[1]]
        project = [*range(n), old]
        aa = [[n if (x, y) == split else a[x][y] for y in project] for x in project]
        ll = [n if (x,) == split else l[x] for x in project]
        return aa, ll


def refine(t, full, k=0, m=1, budget=7000, limit=16, rank=0, history=None):
    """Synthesize a finite table directly, starting with the indiscrete quotient."""
    table = [[0]], [0]
    while True:
        p, status, d = run(t, full, table, k, m, budget, True)
        if history is not None:
            history.append([len(table[1]), status, len(d.pairs)])
        if p or status != "possible" or not d.pairs:
            return p
        while d.preserves(table):
            if len(table[1]) >= limit:
                return
            table = d.split(table, rank)
            if table is None:
                raise AssertionError("unsplit collision")


def run(t, full, table, k, m, budget, learn=False, *, pump=None):
    if pump and full:
        raise ValueError("power generalization is weak-head only")
    a, l = table
    visit = evaluator(lambda x, y: a[x][y], l.__getitem__)

    def partition(u, env):
        return visit(u, tuple(0 if x == nf_flow.FRESH else x[1][1] for x in env))

    diagram = Diagram() if learn else None
    record = diagram.record if learn else None
    info = {}
    try:
        if full:
            p = nf_flow._saturate((t,), k, budget, m, partition, info, record)
        else:
            p = flow._saturate(t, k, budget, m, info, partition, record, pump)
    finally:
        visit.cache_clear()
        if diagram is not None:
            diagram.finish()
    if p:
        p = dict(
            p, rule="nf_learn_flow" if full else "learn_flow", mode=m, app=a, lam=l
        )
    return p, info["status"], diagram


def valid_table(a, l):
    if type(l) != list or not 1 <= len(l) <= 32 or type(a) != list or len(a) != len(l):
        return False
    return all(
        type(row) == list
        and len(row) == len(l)
        and all(type(x) == int and 0 <= x < len(l) for x in row)
        for row in [l, *a]
    )


def validate(t, p):
    if not isinstance(p, dict) or p.get("rule") not in ("learn_flow", "nf_learn_flow"):
        return False
    full = p["rule"] == "nf_learn_flow"
    k, m = p.get("k"), p.get("mode")
    if (
        type(k) != int
        or not 0 <= k <= 8
        or type(m) != int
        or m not in (0, 1)
        or free(t) - ({0} if full else set())
    ):
        return False
    if not valid_table(p.get("app"), p.get("lam")):
        return False
    return run(t, full, (p["app"], p["lam"]), k, m, 60000)[0] == p


def binary():
    for x in product(range(2), repeat=6):
        yield [list(x[:2]), list(x[2:4])], list(x[4:])


def candidates(seed, count):
    rng = Random(seed)
    for i in range(count):
        n = 3 + i % 6
        yield (
            [[rng.randrange(n) for _ in range(n)] for _ in range(n)],
            [rng.randrange(n) for _ in range(n)],
        )


class Learner:
    def __init__(self, t, full, k, m):
        self.t, self.full, self.k, self.m = t, full, k, m
        self.blocks = []
        self.tried = self.skipped = self.caps = 0

    def attempt(self, table, budget):
        if any(d.preserves(table) for d in reversed(self.blocks)):
            self.skipped += 1
            return
        self.tried += 1
        p, status, d = run(self.t, self.full, table, self.k, self.m, budget, True)
        if status == "possible":
            if not d.preserves(table):
                raise AssertionError("diagram mismatch")
            self.blocks.append(d)
        elif status == "budget":
            self.caps += 1
        return p

    def stats(self):
        return [self.tried, self.skipped, self.caps]


def schedule(seed, count):
    for table in binary():
        for m in (0, 1):
            yield table, m
    for i, table in enumerate(candidates(seed, count)):
        yield table, (i // 6) % 2


def search(t, full=False, seed=874, count=90, budget=7000, k=0, stats=None):
    if free(t) - ({0} if full else set()):
        raise ValueError("unbound variables")
    solvers = [Learner(t, full, k, m) for m in (0, 1)]
    try:
        for table, m in schedule(seed, count):
            if p := solvers[m].attempt(table, budget):
                return p
    finally:
        if stats is not None:
            stats.extend(s.stats() for s in solvers)


def extended(t, full=False, stats=None):
    """Mix history with small arbitrary tables, try a fresh seed."""
    if free(t) - ({0} if full else set()):
        raise ValueError("unbound variables")
    solvers = {(k, m): Learner(t, full, k, m) for k in (0, 1) for m in (0, 1)}
    try:
        for table in binary():
            for m in (1, 0):
                if p := solvers[1, m].attempt(table, 16000):
                    return p
        for i, table in enumerate(candidates(101, 144)):
            k, m = ((0, 1), (0, 0), (1, 1), (1, 0))[(i // 6) % 4]
            if p := solvers[k, m].attempt(table, 16000):
                return p
    finally:
        if stats is not None:
            stats.extend(s.stats() for s in solvers.values())


def split_search(t, full=False, attempts=None):
    if free(t) - ({0} if full else set()):
        raise ValueError("unbound variables")
    for k in (0, 1):
        for rank in (0, 1):
            for m in (1, 0):
                history = []
                p = refine(t, full, k, m, 16000, 20, rank, history)
                if attempts is not None:
                    attempts.append(history)
                if p:
                    return p


if __name__ == "__main__":
    import argparse
    import json

    from blc import parse

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("bits")
    parser.add_argument("--full", action="store_true")
    parser.add_argument("--deep", action="store_true")
    args = parser.parse_args()
    t = parse("00" + args.bits)[0] if args.full else parse(args.bits)
    p = split_search(t, args.full) or search(t, args.full)
    if not p and args.deep:
        p = extended(t, args.full)
        if not p:
            import learn_exact

            p = learn_exact.search(t, args.full)
    if p and not validate(t, p):
        raise ValueError("failed replay")
    print(json.dumps(p))
