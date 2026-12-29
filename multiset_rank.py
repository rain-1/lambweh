"""Synthesize a multiset order on beta contractions. See note 173."""

import argparse
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path

import blc
import suspensions

OUT = Path("results/rankings")


def indices(mask):
    while mask:
        bit = mask & -mask
        yield bit.bit_length() - 1
        mask ^= bit


def constraints(t):
    """Bit i denotes the ith lambda occurrence in preorder, never a shared tree.

    Abstract head flow supplies possible call edges. A second analysis includes
    *every* lambda in each copied thunk, even ones that never reach the head.
    """
    uses, body, apps, flow, inside, free = [], [], [], [], [], []

    def visit(u, scope):
        if type(u) is int:
            i = scope[u]
            uses[i] += 1
            return body[i][0]  # dedicated flow node for this binder's actuals
        a = len(flow)
        flow.append(0)
        inside.append(0)
        free.append(0)
        if len(u) == 1:
            i = len(uses)
            uses.append(0)
            body.append((a + 1, None))
            flow.append(0)
            inside.append(0)
            free.append(1 << i)
            b = visit(u[0], (i,) + scope)
            body[i] = a + 1, b
            flow[a] = 1 << i
            inside[a] = inside[b] | 1 << i
            free[a] = free[b] & ~(1 << i)
        else:
            f, x = (visit(v, scope) for v in u)
            apps.append((a, f, x))
            inside[a] = inside[f] | inside[x]
            free[a] = free[f] | free[x]
        return a

    visit(t, ())
    changed = True
    while changed:
        changed = False
        for a, f, x in apps:
            for i in indices(flow[f]):
                param, result = body[i]
                if flow[x] & ~flow[param]:
                    flow[param] |= flow[x]
                    changed = True
                if flow[result] & ~flow[a]:
                    flow[a] |= flow[result]
                    changed = True

    # A thunk contains syntactic lambdas plus the contents of its environment.
    copied = [0] * len(uses)
    refs = [0] * len(uses)
    for _, f, x in apps:
        for i in indices(flow[f]):
            copied[i] |= inside[x]
            refs[i] |= free[x]
    for j in range(len(uses)):
        for i in range(len(uses)):
            if refs[i] & (1 << j):
                refs[i] |= refs[j]
                copied[i] |= copied[j]
    return tuple(mask if n >= 2 else 0 for n, mask in zip(uses, copied))


def least(edges):
    """Least nonnegative solution of rank[i] > rank[j] for each edge i -> j."""
    ranks = [-1] * len(edges)
    done = 0
    for level in range(len(edges)):
        layer = 0
        for i, mask in enumerate(edges):
            if ranks[i] < 0 and not mask & ~done:
                ranks[i] = level
                layer |= 1 << i
        if not layer:
            break
        done |= layer
    if -1 not in ranks:
        return tuple(ranks)


def validate(bits, path, ranks):
    """Check a proposed ranking by inequalities, without running the solver."""
    for p in path:
        if not p.startswith("r") or set(p[1:]) - {"0", "1"}:
            raise ValueError("invalid path")
        bits = suspensions.contract(bits, p[1:])
    edges = constraints(blc.parse(bits))
    if len(ranks) != len(edges) or any(type(r) is not int or r < 0 for r in ranks):
        raise ValueError("invalid ranks")
    for i, mask in enumerate(edges):
        for j in indices(mask):
            if ranks[i] <= ranks[j]:
                raise ValueError("rank does not decrease")
    return "halt"


def search(bits, depth=5, cap=64):
    from extended import reducts

    for path, b in reducts(bits, depth=depth, cap=cap):
        ranks = least(constraints(blc.parse(b)))
        if ranks is not None:
            validate(bits, path, ranks)
            return path, ranks


def guided(bits, depth=16, size=240):
    """Try three deterministic reduction orders beyond the breadth-first budget."""
    root = blc.parse(bits)
    tried = set()
    for policy in ("outer", "inner", "small"):
        t, path, seen = root, (), set()
        while len(path) <= depth and t not in seen:
            seen.add(t)
            if t not in tried:
                tried.add(t)
                ranks = least(constraints(t))
                if ranks is not None:
                    validate(bits, path, ranks)
                    return path, ranks
            if len(path) == depth:
                break
            steps = [
                (at, u[0][0], u[1])
                for at, _, u in suspensions.nodes(t)
                if len(u) == 2 and type(u[0]) is tuple and len(u[0]) == 1
            ]
            if not steps:
                break
            if policy == "outer":
                at, body, arg = steps[0]
            elif policy == "inner":
                at, body, arg = steps[-1]
            else:
                at, body, arg = min(steps, key=lambda x: len(blc.encode(x[2])))
            t = suspensions.replace(t, at, suspensions.beta(body, arg))
            if sum(1 + (len(u) == 2) for _, _, u in suspensions.nodes(t)) + 1 > size:
                break
            path += ("r" + "".join(map(str, at)),)


def remaining():
    import discovery

    for n in range(45, 51):
        for r in discovery.read(Path(f"results/extended/combined/remaining{n}.csv")):
            if r["full"] == "unknown":
                yield r["input"]


def deep(bits):
    return guided(bits, depth=56, size=320)


def panel(jobs, guide=False, longer=False):
    import discovery
    from extended import sources

    def rows():
        with ProcessPoolExecutor(jobs) as pool:
            terms = list(remaining() if guide or longer else sources())
            solve = deep if longer else guided if guide else search
            for b, p in zip(terms, pool.map(solve, terms, chunksize=16), strict=True):
                if p is not None:
                    path, ranks = p
                    yield {
                        "input": b,
                        "path": ",".join(path) or "-",
                        "ranks": ",".join(map(str, ranks)),
                    }

    OUT.mkdir(exist_ok=True)
    target = "deep.csv" if longer else "guided.csv" if guide else "proofs.csv"
    discovery.write(OUT / target, ["input", "path", "ranks"], rows())


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("-j", type=int, default=1)
    group = parser.add_mutually_exclusive_group()
    group.add_argument("--guided", action="store_true")
    group.add_argument("--deep", action="store_true")
    args = parser.parse_args()
    panel(args.j, args.guided, args.deep)
