"""Paired, deterministic comparison on two archived sets of hard goals."""

import csv
import json

import normal_size
from blc import parse
from graph_families import search, verify
from growth_graph import Cycle, Graph, Limit


def corpus():
    with open("results/bb42_complete.csv") as f:
        for r in csv.DictReader(f):
            yield (
                "42",
                r["id"],
                r["blc"].split(":")[1],
                r["result"] == "normal",
                r["normal_order_steps"],
            )
    with open("results/late44.csv") as f:
        for r in csv.DictReader(f):
            if r["mode"] == "full" and r["verdict"] in {"halt", "diverge"}:
                bits = r["goal"]
                try:
                    parse(bits)
                except ValueError:
                    bits = "00" + bits
                    parse(bits)
                yield "44", r["goal"], bits, r["verdict"] == "halt", ""


def decide(bits, limit):
    m = Graph(limit)
    try:
        size, depth, cost = m.run(m.root(bits))
        direct = "normal"
    except Limit:
        direct = "unknown"
    except Cycle:
        direct = "cycle"
    try:
        tree = normal_size.trees(parse(bits), limit)
    except (normal_size.Limit, RecursionError):
        tree = None
    try:
        stack = normal_size.stack(parse(bits), limit)
    except (normal_size.Limit, RecursionError):
        stack = None
    if stack and direct == "normal" and stack.steps != cost:
        raise ValueError(bits)
    proof = search(bits, attempts=400)
    if proof and verify(bits, proof[1]) != proof[0]:
        raise ValueError(bits)
    if tree and direct == "normal" and tree.steps != cost:
        raise ValueError(bits)
    row = {
        "graph": direct,
        "tree": tree is not None,
        "stack": stack is not None,
        "family": proof,
    }
    if direct == "normal":
        row.update(
            steps=cost, size=size, depth=depth, beta=m.stats["beta"], nodes=len(m.nodes)
        )
    return row


def bench(limit=15000):
    results = []
    for group, name, bits, is_normal, steps in corpus():
        row = decide(bits, limit)
        if (
            (row["tree"] or row["stack"] or row["graph"] == "normal")
            and not is_normal
            or (row["graph"] == "cycle" or row["family"])
            and is_normal
            or steps
            and "steps" in row
            and int(steps) != row["steps"]
        ):
            raise ValueError((name, row))
        results.append(dict(group=group, name=name, **row))
    return results


if __name__ == "__main__":
    print(json.dumps(bench(), indent=1))
