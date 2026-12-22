"""Revisit normalization proofs with empty domains. See note 150."""

import argparse
import csv
import json
from collections import deque
from pathlib import Path

from algebra import free
from blc import parse
from intersection_check import check, require
from intersections import Arena, Budget, lam
from refine import beta, bounded, simplify

OUT = Path("results/intersections")


class Postpone(Arena):
    def reduce_pair(self, policy, f, a):
        if policy == "delay":
            return 0 in self.free(f[0]) or not self.free(a)
        return super().reduce_pair(policy, f, a)

    def discard(self, arg):
        if self.free(arg):
            return None
        return self.spine(arg, True)


def upgrade(t):
    for policy in ("delay", "split", "parallel"):
        arena = Postpone()
        try:
            root = arena.parallel(t, policy)
            p = arena.export(root)
            if all(d for d, _ in p[0]):
                return {"method": policy, "proof": p}
        except (Budget, RecursionError):
            continue


def erase_pass(t):
    """Contract outermost erasing redexes, including below lambdas (note 153)."""
    if type(t) is int:
        return t
    if lam(t):
        return (erase_pass(t[0]),)
    f, a = t
    if lam(f) and 0 not in free(f[0]):
        return beta(f[0], a)
    return erase_pass(f), erase_pass(a)


def move(t, op):
    if op in ("0", "1"):
        return t[int(op)]
    if op == "pass":
        return simplify(t)
    if op == "erase":
        return erase_pass(t)
    require(op == "head")
    args = []
    while type(t) is tuple and len(t) == 2:
        args.append(t[1])
        t = t[0]
    if not lam(t) or not args:
        return None
    t = beta(t[0], args.pop())
    for arg in reversed(args):
        t = t, arg
    return t


def focused_loop(t, limit=5000, depth=65):
    """Search down operand and erasure edges. Return a replayable context loop."""
    queue = deque([(t, (), {})])
    seen = set()
    while queue and len(seen) < limit:
        u, path, ancestors = queue.popleft()
        if u in ancestors:
            return {"method": "context", "start": ancestors[u], "path": path}
        if type(u) is int or len(path) >= depth or u in seen:
            continue
        seen.add(u)
        if not free(u):
            ancestors = {**ancestors, u: len(path)}
        choices = [("head",)]
        if len(u) == 2:
            choices.append(("1",))
        choices.append(("erase",))
        h = u
        n = 0
        while type(h) is tuple and len(h) == 2:
            h = h[0]
            n += 1
        if n and lam(h):
            if 0 not in free(h[0]):
                choices.append(("0",) * (n - 1) + ("1",))
        else:
            choices.append(("0",))
        for ops in choices:
            v = u
            for op in ops:
                v = move(v, op)
            if v is not None and v != u and bounded(v):
                queue.append((v, path + ops, ancestors))


def loop(t):
    # A branch may focus on a subterm between nontrivial beta paths.
    queue = deque([(t, (), {})])
    seen = set()
    while queue and len(seen) < 1500:
        u, path, ancestors = queue.popleft()
        if u in ancestors:
            return {"method": "context", "start": ancestors[u], "path": path}
        if type(u) is int or len(path) >= 18 or u in seen:
            continue
        seen.add(u)
        if not free(u):
            ancestors = {**ancestors, u: len(path)}
        for op in [*(str(i) for i in range(len(u))), "head", "pass"]:
            try:
                v = move(u, op)
                if v is not None and v != u and bounded(v):
                    queue.append((v, (*path, op), ancestors))
            except RecursionError:
                continue


def verify(b, cert):
    if "proof" in cert:
        require(check(b, cert["proof"]) == "strong")
        return "yes"
    require(cert["method"] == "context")
    terms = [parse(b)]
    reduced = False
    start = cert["start"]
    require(0 <= start < len(cert["path"]))
    for i, op in enumerate(cert["path"]):
        v = move(terms[-1], op)
        require(v is not None)
        if i >= start and op in ("head", "pass") and v != terms[-1]:
            reduced = True
        terms.append(v)
    require(reduced and not free(terms[-1]) and terms[-1] == terms[start])
    return "no"


def main(out, write):
    path = out / "paths.json"
    with (out / "decisions.csv").open() as f:
        inputs = [
            r["input"] for r in csv.DictReader(f) if r["method"].endswith("-full")
        ]
    if write:
        data = {b: p for b in inputs if (p := upgrade(parse(b)) or loop(parse(b)))}
    else:
        data = json.loads(path.read_text())
    require(set(data) <= set(inputs))
    for b in inputs:
        print(
            b,
            verify(b, data[b]) if b in data else "unknown",
            data.get(b, {}).get("method", ""),
        )
    if write:
        path.write_text(json.dumps(data, separators=(",", ":")) + "\n")


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--out", type=Path, default=OUT)
    cli.add_argument("--write", action="store_true")
    args = cli.parse_args()
    main(args.out, args.write)
