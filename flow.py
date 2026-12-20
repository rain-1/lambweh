"""Context-sensitive control-flow analysis for weak-head evaluation."""

from collections import defaultdict

from blc import parse
from check_flow import validate


def analyze(t, k=0, budget=10000, mode=0, *, diagnostic=None):
    """An optional mapping distinguishes possible abstract returns from exhaustion."""
    return _saturate(t, k, budget, mode, diagnostic)


def _saturate(t, k, budget, mode, diagnostic, partition=None, record=None, pump=None):
    """The partition affects allocation only. All edges still pass check_flow."""
    if diagnostic is not None:
        diagnostic.update(status="budget", work=budget)
    syntax = []
    code = []

    def compile_term(x):
        i = len(code)
        code.append(None)
        if partition is not None:
            syntax.append(x)
        code[i] = x if isinstance(x, int) else tuple(map(compile_term, x))
        return i

    compile_term(t)
    root = (0, (), ())
    todo = [root]
    edges = defaultdict(set)
    calls = defaultdict(set)
    values = defaultdict(set)
    active = set()
    transfers = {}
    pending = []

    def edge(src, dst):
        if dst in edges[src]:
            return
        edges[src].add(dst)
        pending.extend((dst, v) for v in values[src])
        if len(src) == 3 and src not in active:
            todo.append(src)

    def call(site, value):
        i, env, ctx = site
        f, captured = value
        suffix = ((i,) + ctx)[:k]
        address = (f, suffix)
        operand = code[code[i][1]]
        if mode:
            if isinstance(operand, int):
                address = env[operand]
            else:
                origin = captured if mode == 2 else env
                path = origin[0][1] if origin else ()
                if mode >= 3:
                    path = tuple(a[1][0] if a[1] else -1 for a in captured + env) + ctx
                if mode != 1:
                    address = (f, ((i,) + path)[:k])
        if partition is not None and not (mode and isinstance(operand, int)):
            # An address must be a pair, distinct from a three-field evaluation site.
            label = partition(syntax[code[i][1]], env)
            address = (f, (suffix, label))
            if record is not None:
                record(address, syntax[code[i][1]], env)
        transfers[site, value] = address
        edge((code[i][1], env, ctx), address)
        edge((code[f][0], (address,) + captured, suffix), site)

    for cost in range(budget):
        if values[root]:
            if diagnostic is not None:
                diagnostic.update(status="possible", work=cost)
            return None
        if todo:
            site = todo.pop()
            if site in active:
                continue
            active.add(site)
            i, env, ctx = site
            if pump and i in pump:
                edge((pump[i], env, ctx), site)
            term = code[i]
            if isinstance(term, int):
                edge(env[term], site)
            elif len(term) == 1:
                pending.append((site, (i, env)))
            else:
                fn = (term[0], env, ctx)
                calls[fn].add(site)
                todo.append(fn)
                for v in values[fn]:
                    call(site, v)
        elif pending:
            site, v = pending.pop()
            if v in values[site]:
                continue
            values[site].add(v)
            pending.extend((dst, v) for dst in edges[site])
            for caller in calls[site]:
                call(caller, v)
        else:
            validate(code, k, active, values, transfers, pump)
            if diagnostic is not None:
                diagnostic.update(status="proved", work=cost)
            return {"rule": "flow", "k": k, "states": len(active), "work": cost}


def check(bits):
    t = parse(bits)
    for k in range(15):
        p = analyze(t, k, 10000 if k < 4 else 60000)
        if p:
            return p


if __name__ == "__main__":
    import json
    import sys
    from multiprocessing import Pool

    with Pool(6) as pool:
        for name in sys.argv[1:]:
            with open(name) as source:
                for line in source:
                    row = json.loads(line)
                    keys = row["unknown"]
                    row["flow"] = {
                        s: r
                        for s, r in zip(
                            keys, pool.imap(check, keys, chunksize=8), strict=True
                        )
                        if r
                    }
                    row["unknown"] = [s for s in keys if s not in row["flow"]]
                    print(json.dumps(row), flush=True)
