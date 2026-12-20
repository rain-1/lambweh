"""Recover the induction diagram from a prefix of note 105's finite experiment."""

import json
import sys
import return_fan as rf
from fan_induction import Graph, F, H, B, X, ARGS, PLAN, check, derive, run, prove


def graph_order(g, root):
    rows = {}

    def rec(t):
        if t <= 0 or t in rows:
            return
        f, x = g.split(t)
        rec(f)
        rec(x)
        rows[t] = (f, x)

    rec(root)
    return rows


def candidate(g, plan):
    # Look for the largest skip of F instructions, then contract the
    # initial B instructions so that growing left spines line up.
    t = rf.source()
    i, pat, _ = rf.infer(t)
    t, _ = rf.advance(t, pat, i, set(), True)
    rules = []
    record = 10**9
    for row in plan:
        start = t
        read = set()
        for j in row:
            if j == -1:
                # Count actual F instructions below, including calls on a stack.
                f = t
                s = []
                calls = 0
                while f != rf.X:
                    if type(f) == rf.App:
                        s.append(f.x)
                        f = f.f
                    elif f == rf.F:
                        calls += 1
                        f = s[-1]
                        s.append(rf.App(rf.H, f))
                    else:
                        op = f
                        f, y, z = s.pop(), s.pop(), s.pop()
                        s.append(rf.app(rf.B, y, z) if op == rf.H else rf.App(y, z))
                if calls < record:
                    record = calls
                    best = t
                t, _ = rf.advance(t, pat, i, read)
            else:
                t = rules[j].apply(t, read)
                check(t is not None, "failed sample")
        rules.append(rf.Rule(start, t, read, 1, 1))
    f = best
    stack = []
    while True:
        while type(f) == rf.App:
            stack.append(f.x)
            f = f.f
        if f != rf.B:
            break
        f, y, z = stack.pop(), stack.pop(), stack.pop()
        stack.append(rf.App(y, z))
    check(f == rf.H, "no landmark")
    memo = {}

    def intern(t):
        if type(t) == int:
            return X if t == rf.X else t
        if t not in memo:
            memo[t] = g.app(intern(t.f), intern(t.x))
        return memo[t]

    print("Minimum F calls", record)
    return intern(stack[-1])


def arity(g, t):
    # Try the smallest number of arguments supplying a head.
    for k in range(1, len(ARGS) + 1):
        try:
            run(g, {}, t, ARGS[:k], stop=X)
        except ValueError as e:
            if str(e) != "unjustified binder":
                raise
        else:
            return k
    raise ValueError("no arity")


def frontier(first, second):
    return {u for t in second.keys() - first.keys() for u in second[t] if u in first}


def discover():
    g = Graph()
    sample = json.loads((rf.DATA / "returns45.json").read_text())["plan"][:350]
    root = candidate(g, sample)
    graphs = []
    ks = {}
    rules = {}
    order = []
    active = False
    for _ in range(3):
        rows = graph_order(g, root)
        graphs.append(rows)
        for t, (f, x) in rows.items():
            if t in ks:
                continue
            # Start at the first composition applied to the rigid variable spine.
            if x > 0 and g.split(x)[0] == X:
                active = True
            ks[t] = arity(g, t) if active else 0
            order.append(t)
            if active:
                rules[t] = derive(g, rules, t, ks[t])
        # Feed H root to the effect of root. The second returned argument
        # contains a fresh occurrence of the old outer operator.
        h = g.app(H, root)
        v = g.instantiate(rules[root].outputs[1], {ARGS[0]: h})
        op = g.split(root)[0]
        (root,) = [
            t for t, (f, x) in graph_order(g, v).items() if f == op and t not in rows
        ]
        print("Stage", len(rows), "applications")
    graphs.append(graph_order(g, root))
    x, y, z, w = graphs
    old = {
        t
        for t in frontier(y, z) - set(x)
        if not all(u <= 0 or u in x for u in g.split(t))
    }
    new = frontier(z, w) - set(y)

    def params(boundary):
        seq = [t for t in order if t in boundary]
        (prefix,) = [t for t in seq if g.split(t)[0] == B]
        seq.remove(prefix)
        return seq + [g.split(prefix)[1]], prefix

    left, pref = params(old)
    right, _ = params(new)
    ids = {t: i for i, t in enumerate(order, 1)}

    def key(t):
        return t if t <= 0 else ids[t]

    return dict(
        old=list(map(key, left)),
        next=list(map(key, right)),
        prefix=key(pref),
        entry=key(next(reversed(x))),
        nodes=[[key(t), *map(key, g.split(t)), ks[t]] for t in order],
    )


if __name__ == "__main__":
    sys.setrecursionlimit(20000)
    plan = discover()
    prove(plan)
    print(plan["old"], plan["next"])
    if "--write" in sys.argv:
        rows = plan.pop("nodes")
        PLAN.write_text(
            json.dumps(plan)[:-1]
            + ', "nodes": [\n'
            + ",\n".join(map(json.dumps, rows))
            + "\n]}\n"
        )
    else:
        check(plan == json.loads(PLAN.read_text()), "different graph")
