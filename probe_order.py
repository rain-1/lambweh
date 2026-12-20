"""Finite order synthesis for a fixed number of binder probes. See note 79.

A probe i is a constant input p[i]. Column i maps operator labels to
results for the whole interval ending at p[i]. Only synthesis needs Z3.
"""

from contextlib import contextmanager
from functools import cache
from itertools import combinations, combinations_with_replacement, pairwise

from algebra import free


def expand(probes, columns):
    """Build the full application table and independently check its hypotheses."""
    if not probes or len(columns) != len(probes):
        raise ValueError("missing column")
    top = len(columns[0]) - 1
    if top < 1 or any(type(q) is not int or not 0 <= q <= top for q in probes):
        raise ValueError("bad probe")
    if any(a >= b for a, b in pairwise(probes)):
        raise ValueError("unordered probes")
    prev = [0] * (top + 1)
    cols = []
    for q, col in zip(probes, columns):
        if (
            len(col) != top + 1
            or col[0] != 0
            or col[-1] != top
            or any(type(x) is not int or not 0 <= x <= top for x in col)
            or any(a > b for a, b in pairwise(col))
            or any(a > b for a, b in zip(prev, col))
        ):
            raise ValueError("invalid monotone column")
        cols.extend([col] * (q + 1 - len(cols)))
        prev = col
    cols.extend([[0] + [top] * top] * (top + 1 - len(cols)))
    return tuple(zip(*cols))


def endpoints(table):
    top = len(table) - 1
    return tuple(
        q
        for q in range(top + 1)
        if any(row[q] < top and (q == top or row[q] < row[q + 1]) for row in table[1:])
    )


def certificate(table):
    ps = endpoints(table)
    return {
        "rule": "probe_order",
        "probes": list(ps),
        "columns": [[row[p] for row in table] for p in ps],
    }


def value(t, table, full=False):
    """Exact interpreter for a checked table. full=True tries every column."""
    with interpreter(table, full) as visit:
        return visit(t, ())


@contextmanager
def interpreter(table, full=False, limit=None):
    """Share a bounded cache across queries on open subterms and label environments."""
    top = len(table) - 1
    qs = range(top + 1) if full else endpoints(table)

    @cache
    def slots(u):
        return max(free(u), default=-1) + 1

    def visit(u, env):
        if type(u) is int:
            return env[u]
        return evaluate(u, env[: slots(u)])

    @cache
    def evaluate(u, env):
        nonlocal limit
        if limit is not None:
            if limit <= 0:
                raise OverflowError("model work limit")
            limit -= 1
        if len(u) == 2:
            f = visit(u[0], env)
            return f if f in (0, top) else table[f][visit(u[1], env)]
        f = 1
        for q in qs:
            v = visit(u[0], (q,) + env)
            while table[f][q] < v:
                f += 1
            if f == top:
                break
        return f

    try:
        yield visit
    finally:
        slots.cache_clear()
        evaluate.cache_clear()


def validate(t, proof):
    if free(t):
        return False
    try:
        a = expand(proof["probes"], proof["columns"])
        return certificate(a) == proof and value(t, a) == 0
    except (ValueError, KeyError, TypeError, IndexError):
        return False


def graph(t, k):
    """Names 0..k-1 are probes. Hash-cons the unrolled interpreter calls."""
    names = {}

    @cache
    def slots(u):
        return max(free(u), default=-1) + 1

    def walk(u, env):
        if type(u) is int:
            return env[u]
        # A closed subtree is unrolled once, even below unused binders.
        return intern(u, env[: slots(u)])

    @cache
    def intern(u, env):
        if len(u) == 2:
            key = ("app", walk(u[0], env), walk(u[1], env))
        else:
            key = ("lam", *(walk(u[0], (i,) + env) for i in range(k)))
        return names.setdefault(key, k + len(names))

    try:
        root = walk(t, ())
        return list(names), root
    finally:
        slots.cache_clear()
        intern.cache_clear()


def constraints(nodes, root, k, n):
    """Integer order only. An application must cover every applicable body."""
    top = n - 1
    for i in range(k + len(nodes)):
        yield f"(declare-const x{i} Int)"
        yield f"(assert (and (<= 0 x{i}) (<= x{i} {top})))"
    yield f"(assert (= x{root} 0))"
    for i in range(1, k):
        yield f"(assert (< x{i - 1} x{i}))"
    binders = []
    for i, node in enumerate(nodes, k):
        if node[0] == "lam":
            yield f"(assert (> x{i} 0))"
            binders.append((i, node[1:]))
    for y, node in enumerate(nodes, k):
        if node[0] == "app":
            _, f, x = node
            yield f"(assert (or (< x{f} {top}) (= x{y} {top})))"
            yield f"(assert (or (= x{f} 0) (<= x{x} x{k - 1}) (= x{y} {top})))"
            for g, bodies in binders:
                for j, b in enumerate(bodies):
                    guard = f"(<= x{x} x{j - 1})" if j else ""
                    yield f"(assert (or (< x{f} x{g}) {guard} (>= x{y} x{b})))"


def synthesize(t, probes=2, labels=None, timeout_ms=0):
    """Return a checked witness or None for UNSAT. Inconclusive raises TimeoutError."""
    import z3

    if (
        free(t)
        or type(probes) is not int
        or probes < 1
        or (labels is not None and (type(labels) is not int or labels < 2))
    ):
        raise ValueError("expected closed term and positive bounds")
    k = probes if labels is None else min(probes, labels)
    nodes, root = graph(t, k)
    n = labels if labels is not None else len(nodes) + k + 2
    solver = z3.SolverFor("QF_IDL")
    solver.set(timeout=timeout_ms)
    solver.from_string("\n".join(constraints(nodes, root, k, n)))
    status = solver.check()
    if status == z3.unknown:
        raise TimeoutError(solver.reason_unknown())
    if status == z3.unsat:
        return None
    model = solver.model()
    vals = [model.eval(z3.Int(f"x{i}")).as_long() for i in range(k + len(nodes))]
    # Compress gaps in the witness without changing comparisons.
    order = sorted({0, n - 1, *vals})
    v = [order.index(a) for a in vals]
    top = len(order) - 1
    cols = [[0] * top + [top] for _ in range(k)]
    for i, node in enumerate(nodes, k):
        if node[0] == "lam":
            for j, b in enumerate(node[1:]):
                cols[j][v[i]] = max(cols[j][v[i]], v[b])
    for j in range(k):
        for f in range(1, top):
            cols[j][f] = max(cols[j][f], cols[j][f - 1], cols[j - 1][f] if j else 0)
    proof = certificate(expand(v[:k], cols))
    if not validate(t, proof):
        raise AssertionError((t, proof))
    return proof


def minimum(t, probes, start=3, timeout_ms=0):
    """Minimum witness from start up, using the order bound for termination.

    Callers raising start must separately exclude smaller tables.
    """
    proof = synthesize(t, probes, timeout_ms=timeout_ms)
    if proof is None:
        return None
    lo = start
    hi = len(proof["columns"][0])
    while lo < hi:
        mid = (lo + hi) // 2
        smaller = synthesize(t, probes, mid, timeout_ms)
        if smaller is None:
            lo = mid + 1
        else:
            proof = smaller
            hi = len(proof["columns"][0])
    return proof


def tables(n, k):
    """Enumerate actual k-endpoint tables. Only A(1,0)=0 can prove a closed goal."""
    top = n - 1
    cols = [(0,) + c + (top,) for c in combinations_with_replacement(range(n), n - 2)]

    def extend(prefix):
        if len(prefix) == k:
            if prefix[-1][1] == top:
                return
            for ps in combinations(range(n), k):
                yield expand(ps, prefix)
            return
        for c in cols:
            if prefix:
                prev = prefix[-1]
                if prev == c or any(a > b for a, b in zip(prev, c)):
                    continue
            elif c[1] != 0:
                continue
            yield from extend(prefix + [c])

    yield from extend([])


def binder_matrix(table, p, q):
    labels = range(len(table))
    return tuple(
        tuple(
            next(
                z for z in range(1, len(table)) if table[z][p] >= x and table[z][q] >= y
            )
            for y in labels
        )
        for x in labels
    )


class PairBatch:
    """Evaluate every exact two-endpoint table of one size in parallel.

    Each intermediate result is a partition of table bits by output label.
    """

    def __init__(self, n):
        self.n = n
        self.tables = list(tables(n, 2))
        inputs = [[0] * n for _ in range(2)]

        def cubes():
            return [[[0] * n for _ in range(n)] for _ in range(n)]

        ops = {"lam": cubes(), "app": cubes()}
        for i, a in enumerate(self.tables):
            bit = 1 << i
            p, q = endpoints(a)
            inputs[0][p] |= bit
            inputs[1][q] |= bit
            binder = binder_matrix(a, p, q)
            for x in range(n):
                for y in range(n):
                    f = binder[x][y]
                    ops["lam"][x][y][f] |= bit
                    ops["app"][x][y][a[x][y]] |= bit
        self.inputs = inputs
        self.ops = {
            name: [
                [[(z, v) for z, v in enumerate(part) if v] for part in row]
                for row in cube
            ]
            for name, cube in ops.items()
        }

    def mask(self, t):
        nodes, root = graph(t, 2)
        vals = self.inputs.copy()
        for op, l, r in nodes:
            out = [0] * self.n
            for left, row in zip(vals[l], self.ops[op]):
                if left:
                    for right, targets in zip(vals[r], row):
                        joint = left & right
                        if joint:
                            for z, bits in targets:
                                out[z] |= joint & bits
            vals.append(out)
        return vals[root][0]


# Frozen by probe_bench.greedy on the ledger only. All other panels use
# these same six tables, and proof replay is independent of the schedule.
SHORTLIST = tuple(
    expand(ps, (lo, hi))
    for ps, lo, hi in (
        ((0, 1), (0, 0, 0, 0, 4), (0, 0, 1, 4, 4)),
        ((2, 4), (0, 0, 0, 2, 4), (0, 0, 4, 4, 4)),
        ((1, 2), (0, 0, 1, 2, 4), (0, 2, 2, 2, 4)),
        ((2, 3), (0, 0, 0, 2, 4), (0, 0, 2, 2, 4)),
        ((2, 3), (0, 0, 0, 2, 4), (0, 0, 4, 4, 4)),
        ((0, 1), (0, 0, 0, 1, 4), (0, 0, 1, 1, 4)),
    )
)


def _compile_pair(table):
    p, q = endpoints(table)
    top = len(table) - 1
    binder = binder_matrix(table, p, q)

    def run(u, env=()):
        if type(u) is int:
            return env[u]
        if len(u) == 2:
            f = run(u[0], env)
            return f if f == 0 or f == top else table[f][run(u[1], env)]
        row = binder[run(u[0], (p,) + env)]
        return row[0] if row[0] == top else row[run(u[0], (q,) + env)]

    return run


_RUNNERS = tuple(map(_compile_pair, SHORTLIST))


def quick(t):
    if not free(t):
        for run, table in zip(_RUNNERS, SHORTLIST):
            if run(t) == 0:
                return certificate(table)


if __name__ == "__main__":
    import argparse
    import json

    from blc import parse

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("bits")
    parser.add_argument("--probes", type=int, default=2)
    parser.add_argument("--timeout-ms", type=int, default=0, help="per solver query")
    args = parser.parse_args()
    try:
        witness = minimum(parse(args.bits), args.probes, timeout_ms=args.timeout_ms)
        print(json.dumps(witness) if witness else "No proof within this probe budget.")
    except TimeoutError:
        print("Unknown (solver limit).")
