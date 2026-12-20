"""Bounds on finite returns that tolerate erasure. See notes 127 and 128."""

import argparse
import csv
import json
from collections import deque
from pathlib import Path

import blc
from composition_proofs import shape
from return_bounds import N, tag, hoist, lift

ROOT = Path(__file__).parent / "results"
DATA = ROOT / "optional"
SKIP = (1,)  # all real constructor names are negative


def discover(program, depth, head, cap):
    root, rules = program
    tasks = deque()
    pending = []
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
        a = tag(v, depth)
        if a not in addresses:
            addresses[a] = Slot()
        addresses[a].add(v)
        return a

    def run(t, env, send):
        if type(t) == int:
            if t < 0:
                send(build((t,)))
            elif env[t] != SKIP:
                send(env[t])
            return

        def left(a):
            operand = Slot()
            pending.append(operand)
            operand.watch(lambda b: call(a, b).watch(send))
            run(t[1], env, operand.add)

        run(t[0], env, left)

    def call(a, b):
        if (a, b) in calls:
            return calls[a, b]
        out = calls[a, b] = Slot()
        if a == SKIP:
            return out
        if not a:
            if not b:
                out.add(N)
            else:
                call(b, N).watch(lambda v: call(N, v).watch(out.add))
            return out

        def fire(v):
            f, *xs = v
            n, body = rules[f]
            if len(xs) + 1 < n:
                out.add(build((*v, b)))
            else:
                run(body, xs + [b], out.add)

        addresses[a].watch(fire)
        return out

    result = Slot()
    run(root, (), result.add if head else lambda x: call(N, x).watch(result.add))
    for _ in range(cap):
        if result.values:
            return
        if not tasks:
            # Add the option of discarding unproductive arguments. Existing
            # rows and subscriptions stay live if new results appear later.
            for slot in pending:
                if not slot.values:
                    slot.add(SKIP)
            pending.clear()
            if not tasks:
                return (
                    {k: s.values for k, s in addresses.items()},
                    {k: s.values for k, s in calls.items()},
                )
        f, v = tasks.popleft()
        f(v)


def verify(program, depth, head, addresses, calls):
    """Check all implications, ignoring the order of discovery."""
    root, rules = program

    def build(v):
        a = tag(v, depth)
        if v not in addresses[a]:
            raise ValueError("unaccounted constructor")
        return a

    def ev(t, env):
        if type(t) == int:
            if t < 0:
                return {build((t,))}
            return set() if env[t] == SKIP else {env[t]}
        out = set()
        for a in ev(t[0], env):
            for b in ev(t[1], env) or {SKIP}:
                out.update(calls[a, b])
        return out

    for (a, b), out in calls.items():
        required = set()
        if SKIP in out:
            raise ValueError("skipped return")
        if a == SKIP:
            continue
        if a == N:
            if b == N:
                required.add(N)
            else:
                for v in calls[b, N]:
                    required.update(calls[N, v])
        else:
            for v in addresses[a]:
                f, *xs = v
                n, body = rules[f]
                if len(xs) + 1 < n:
                    required.add(build((*v, b)))
                else:
                    required.update(ev(body, xs + [b]))
        if not required <= out:
            raise ValueError("missing return")
    for v in ev(root, ()):
        if head or calls[N, v]:
            raise ValueError("possible completion")


def analyze(program, depth, head, cap):
    facts = discover(program, depth, head, cap)
    if facts is None:
        return
    addresses, calls = facts
    verify(program, depth, head, addresses, calls)
    return dict(
        rule="optional",
        mode="head" if head else "full",
        verdict="diverge",
        depth=depth,
        tags=len(addresses),
        calls=len(calls),
        skipped=sum(b == SKIP for a, b in calls),
        empty=sum(not x for x in calls.values()),
    )


def pump(k):
    """Check the growing suffix for pi = u^k v. Q is a letter, K a word.
    'prefix' and 'tail' denote arbitrary words, 'boxes' any run of boxes.
    """
    if k < 2:
        return
    if k > 4:
        return dict(rule="box theorem", mode="full", verdict="diverge", exponent=k)

    def b(x):
        return (("b", x),)

    def c(x):
        return (("c", x),)

    def K(x):
        return b(x) * k + c(b(x))

    q = ("Q",)
    tail = ("tail",)

    def act(w, v):
        for op in reversed(w):
            if op == "Q":
                v = K(v)
            elif op == "boxes":
                v = ("prefix",) + v
            else:
                kind, u = op
                v = u * k + (b(v) if kind == "c" else v)
        return v

    def check(test):
        if not test:
            raise ValueError("missing symbolic factor")

    def contains(w, f):
        return any(w[i : i + len(f)] == f for i in range(len(w) - len(f) + 1))

    # Entry via the final QQc(Q) factor of Q^k c(Q).
    check(act(q * 2 + c(q), tail) == K(K(q * k + b(tail))))
    x = ("prefix", "Q", "Q", "boxes")
    w = act(K(K(x)), tail)
    check(w[: k * k * (k + 1)] == K(x) * (k * k))
    w = act(w, tail)
    # Follow the successive b(x) b(T) boundaries, ignoring all suffixes.
    for _ in range(k * k):
        i = len(x) * k * k + k - 1
        check(w[i : i + 1] == b(x) and w[i + 1][0] == "b")
        t = w[i + 1][1]
        z = act(w[i : i + 2], tail)
        check(contains(z, x + t))
        w = t
    check(w[: k * k * (k + 1)] == K(x) * (k * k))
    # Now the factor x K(x)^(k*k) contains QQ boxes K(x)^(k*k).
    y = act(("boxes",) + K(x) * (k * k), tail)
    check(y[-(len(x) + k + 1) : -1] == x + b(x) * k and y[-1][0] == "b")
    check(act(q * 2, y) == K(K(y)))
    return dict(
        rule="box pump",
        mode="full",
        verdict="diverge",
        exponent=k,
        peels=k * k,
        gain=k + 1,
    )


def prove(t, weak=False, cap=12000):
    info = shape(t)
    if info:
        order, power = info
        k = len(order) - 1
        if power == 1 and order == (0,) * k + (1,) and k >= 2:
            return pump(k)
    for head in ([True, False] if weak else [False]):
        for comp in [lift, hoist]:
            program = comp(t)
            for d in range(1, 5):
                budget = max(cap, 100000) if head and comp == lift and d == 2 else cap
                p = analyze(program, d, head, budget)
                if p:
                    return dict(p, compiler=comp.__name__, budget=budget)


def read(path):
    with path.open() as f:
        return list(csv.DictReader(f))


def panel():
    ids = {
        r["input"]: i for i, r in enumerate(read(ROOT / "arguments/remaining46.csv"), 1)
    }
    proofs = []
    before = read(ROOT / "returns/remaining46.csv")
    heads = read(ROOT / "returns/head46.csv")
    for bits in dict.fromkeys(r["input"] for r in before + heads):
        p = prove(blc.parse(bits), any(r["input"] == bits for r in heads))
        if p and (p["mode"] == "head" or any(r["input"] == bits for r in before)):
            record = dict(input=bits, row=ids[bits], **p)
            proofs.append(record)
            print(record, flush=True)
    by = {p["input"]: p for p in proofs}
    rest = [r for r in before if r["input"] not in by]
    keep = []
    for r in heads:
        if p := by.get(r["input"]):
            if p["mode"] == "head":
                continue
            r.update(full=p["verdict"], full_goal="")
        keep.append(r)
    print(
        len(rest),
        "full questions and",
        len(keep),
        "head questions open in the 46-bit panel",
    )
    return {"proofs.json": proofs, "remaining46.csv": rest, "head46.csv": keep}


def replay(write=False):
    for name, rows in panel().items():
        path = DATA / name
        if write:
            DATA.mkdir(exist_ok=True)
        if name.endswith(".json"):
            if write:
                path.write_text(json.dumps(rows, indent=2) + "\n")
            saved = json.loads(path.read_text())
        else:
            if write:
                with path.open("w", newline="") as f:
                    writer = csv.DictWriter(
                        f,
                        fieldnames=("input", "head", "full", "head_goal", "full_goal"),
                        lineterminator="\n",
                    )
                    writer.writeheader()
                    writer.writerows(rows)
            saved = read(path)
        if rows != saved:
            raise ValueError(name)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true")
    replay(parser.parse_args().write)
