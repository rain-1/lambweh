"""Inductive bounds on all finite application results. See notes 121–123."""

import argparse
import csv
import json
from collections import deque
from pathlib import Path

import blc
from nonerasing import nonerasing
from stack_induction import apply, lift, put, small, spine, support
from tower_induction import entries


def hoist(t):
    """Factor every lambda over maximal operand trees independent of its binder."""
    ids = {}

    def emit(u, env):
        if type(u) == int:
            return env[u]
        if len(u) == 2:
            return emit(u[0], env), emit(u[1], env)
        n = len(env)
        caps = []

        def separate(x):
            if n not in support(x):
                if type(x) == int and x < 0:
                    return x
                if x not in caps:
                    caps.append(x)
                return caps.index(x)
            if type(x) == int:
                return None
            return separate(x[0]), separate(x[1])

        body = separate(emit(u[0], [n, *env]))

        def bind(x):
            if x is None:
                return len(caps)
            if type(x) == int:
                return x
            return bind(x[0]), bind(x[1])

        rule = len(caps) + 1, bind(body)
        return apply(ids.setdefault(rule, -len(ids) - 1), *caps)

    return emit(t, []), {v: k for k, v in ids.items()}


class Cut(Exception):
    pass


def exact(program, limit=12000):
    """Intern exact partial calls. 0 is a normalizable rigid spine."""
    root, rules = program
    values = [None]
    ids = {}
    calls = {}

    def add(v):
        if v not in ids:
            ids[v] = len(values)
            values.append(v)
        return ids[v]

    def invoke(x, y):
        if x == 0 and y == 0:
            return 0
        if (x, y) in calls:
            if calls[x, y] is None:
                raise Cut
            return calls[x, y]
        if len(calls) >= limit:
            raise Cut
        calls[x, y] = None
        if x == 0:
            v = invoke(0, invoke(y, 0))
        else:
            f, *args = values[x]
            n, b = rules[f]
            if len(args) + 1 < n:
                v = add((f, *args, y))
            else:
                v = ev(b, args + [y])
        calls[x, y] = v
        return v

    def ev(t, env):
        if type(t) == int:
            return add((t,)) if t < 0 else env[t]
        return invoke(ev(t[0], env), ev(t[1], env))

    try:
        invoke(0, ev(root, []))
        return {
            "values": len(values),
            "calls": len(calls),
            "verdict": "halt",
            "rule": "exact",
        }
    except (RecursionError, Cut):
        return


N = ()


def tag(v, d):
    """Retain the constructor and supplied arity even at the last level."""
    if not v:
        return N
    f, *xs = v
    return (f, *(tag(x, d - 1) if d else 0 for x in xs))


def discover(program, depth, cap, strict=False):
    # A constructor address holds possible decompositions, and a call
    # address holds possible return tags. Propagate each addition to
    # existing subscribers, and replay old facts for new subscribers.
    root, rules = program
    tasks = deque()
    calls = {}
    addresses = {}

    class Slot:
        def __init__(self):
            self.values = set()
            self.users = []

        def add(self, v):
            if v not in self.values:
                self.values.add(v)
                tasks.extend((u, v) for u in self.users)

        def watch(self, u):
            self.users.append(u)
            tasks.extend((u, v) for v in self.values)

    def build(v):
        z = tag(v, depth)
        if z not in addresses:
            addresses[z] = Slot()
        addresses[z].add(v)
        return z

    def run(t, env, send):
        if type(t) == int:
            send(build((t,)) if t < 0 else env[t])
            return

        def left(a):
            run(t[1], env, lambda b: call(a, b).watch(send))

        run(t[0], env, left)

    def call(a, b):
        if (a, b) in calls:
            return calls[a, b]
        out = calls[a, b] = Slot()
        if not a:
            if not b or strict:
                out.add(N)
            else:
                call(b, N).watch(lambda v: call(N, v).watch(out.add))
            return out

        def fire(v):
            f, *xs = v
            n, body = rules[f]
            if len(xs) + 1 < n:
                r = build((*v, b))
                if strict:
                    run(body, xs + [b] + [N] * (n - len(xs) - 1), lambda _: out.add(r))
                else:
                    out.add(r)
            else:
                run(body, xs + [b], out.add)

        addresses[a].watch(fire)
        return out

    result = Slot()
    run(root, (), lambda x: call(N, x).watch(result.add))
    work = 0
    while tasks:
        if result.values or work >= cap:
            return
        work += 1
        u, v = tasks.popleft()
        u(v)
    if not result.values:
        return (
            {k: s.values for k, s in addresses.items()},
            {k: s.values for k, s in calls.items()},
        )


def verify(program, depth, addresses, calls, strict=False):
    """Check post-fixed bounds directly, without the worklist or its scheduling."""
    root, rules = program

    def build(v):
        a = tag(v, depth)
        if v not in addresses[a]:
            raise ValueError("unaccounted constructor")
        return a

    def ev(t, env):
        if type(t) == int:
            return {build((t,)) if t < 0 else env[t]}
        out = set()
        for a in ev(t[0], env):
            for b in ev(t[1], env):
                out.update(calls[a, b])
        return out

    for (a, b), out in calls.items():
        required = set()
        if not a:
            if not b or strict:
                required.add(N)
            else:
                for v in calls[b, N]:
                    required.update(calls[N, v])
        else:
            for v in addresses[a]:
                f, *xs = v
                n, body = rules[f]
                if len(xs) + 1 < n:
                    r = build((*v, b))
                    if not strict or ev(body, xs + [b] + [N] * (n - len(xs) - 1)):
                        required.add(r)
                else:
                    required.update(ev(body, xs + [b]))
        if not required <= out:
            raise ValueError("missing return")
    for v in ev(root, []):
        if calls[N, v]:
            raise ValueError("root may normalize")


def analyze(program, depth, cap=18000, strict=False):
    # Caller must check that every binder is used for the negative rule.
    facts = discover(program, depth, cap, strict)
    if facts is None:
        return
    addresses, calls = facts
    verify(program, depth, addresses, calls, strict)
    return {
        "rule": "bounds",
        "verdict": "diverge",
        "depth": depth,
        "strict": strict,
        "tags": len(addresses),
        "calls": len(calls),
        "empty": sum(not r for r in calls.values()),
    }


ROOT = Path(__file__).resolve().parent / "results"
DATA = ROOT / "returns"


def contexts(rules, t, budget=60):
    # All occurrences, including under residual binders. Only the
    # saturated or partially applied head need be contracted.
    q = deque([(t, 0)])
    seen = set()
    while q and len(seen) < budget:
        v, d = q.popleft()
        if type(v) == int or not small(v, 120) or v in seen:
            continue
        seen.add(v)
        if d:
            yield v, d
        q.extend((x, d) for x in v)
        f, xs = spine(v)
        if f in rules and len(xs) <= rules[f][0] and d < 8:
            n, body = rules[f]
            q.append((put(body, xs + [0] * (n - len(xs))), d + 1))


def chain(rules, anchor, seed):
    # Discover wrappers from the first two symbolic calls and close the list.
    # X and Y range over the grammar, 0 always means arbitrary.
    X, Y = 1, 2
    wrappers = []
    proofs = []
    pending = [((anchor, X), X), ((seed, Y), anchor)]
    while pending:
        t, dst = pending.pop(0)
        for v, cost in contexts(rules, t):
            if v[0] != dst:
                continue
            u = v[1]
            if u not in (X, Y, seed):

                def holes(x):
                    if type(x) == int:
                        return int(x in (X, Y))
                    return sum(map(holes, x))

                if holes(u) != 1:
                    continue

                def general(a):
                    if type(a) == int:
                        return X if a in (X, Y) else a
                    return tuple(map(general, a))

                w = general(u)
                if w not in wrappers:
                    if len(wrappers) >= 8:
                        return
                    wrappers.append(w)
                    pending.append(((w, Y), X))
            proofs.append(cost)
            break
        else:
            return
    return {
        "rule": "wrappers",
        "verdict": "diverge",
        "mode": "full",
        "anchor": anchor,
        "seed": seed,
        "productions": wrappers,
        "steps": proofs,
    }


def grammar(program):
    root, rules = program
    seen = set()
    for path, index, f, args, opened in entries(root, rules):
        if not args or path or index > 12:
            continue
        for n in range(min(len(args), 4)):
            key = apply(f, *args[:n]), args[n]
            if key in seen or support(key) or not small(key, 40):
                continue
            seen.add(key)
            if p := chain(rules, *key):
                return dict(p, entry=index)


def prove(t, cap=18000, depth=6):
    lifted = lift(t)
    factored = hoist(t)
    p = exact(factored)
    if p:
        return dict(p, mode="full", compiler="hoist")
    if not nonerasing(t):
        return
    for name, program in [("lift", lifted), ("hoist", factored)]:
        if p := grammar(program):
            return dict(p, compiler=name)
    for d in range(depth + 1):
        for name, program in [("lift", lifted), ("hoist", factored)]:
            for strict in (False, True):
                if p := analyze(program, d, cap, strict):
                    return dict(p, mode="full", compiler=name)
    return None


def panel():
    proofs = []
    for n in (45, 46):
        with (ROOT / f"arguments/remaining{n}.csv").open() as f:
            rows = list(csv.DictReader(f))
        rest = []
        for j, r in enumerate(rows, 1):
            t = blc.parse(r["input"])
            p = prove(t)
            if not p:
                rest.append(r)
                continue
            if r["full"] != "unknown" or r["head"] == "diverge":
                raise ValueError(r)
            proofs.append(dict(input=r["input"], row=j, **p))
            print(n, j, p, flush=True)
        print(n, len(rest), "open for full normalization")
        yield f"remaining{n}.csv", rest
        head = [r.copy() for r in rows if r["head"] == "unknown"]
        if head:
            for r in head:
                for p in proofs:
                    if p["input"] == r["input"]:
                        r.update(full=p["verdict"], full_goal="")
            yield f"head{n}.csv", head
    yield "proofs.json", proofs


def replay(write=False):
    if write:
        DATA.mkdir(exist_ok=True)
    for name, rows in panel():
        path = DATA / name
        if name.endswith(".json"):
            if write:
                path.write_text(json.dumps(rows, indent=2) + "\n")
            saved = json.loads(path.read_text())
        else:
            if write:
                with path.open("w", newline="") as file:
                    writer = csv.DictWriter(
                        file,
                        fieldnames=("input", "head", "full", "head_goal", "full_goal"),
                        lineterminator="\n",
                    )
                    writer.writeheader()
                    writer.writerows(rows)
            with path.open() as file:
                saved = list(csv.DictReader(file))
        if json.loads(json.dumps(rows)) != saved:
            raise ValueError(name)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--write", action="store_true", help="replace the saved panel results"
    )
    replay(parser.parse_args().write)
