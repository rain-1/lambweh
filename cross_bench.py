"""Paired decider benchmark on the same closed terms. See note 75."""

import csv
import json
import random
from collections import Counter
from pathlib import Path
from time import process_time_ns

import blc
import flow
import head42
import nf_reduce
import refine
import weight
from chain import Chain, pair

ROOT = Path(__file__).parent / "results"


def methods():
    policies = {
        "pair_reference": Chain(1),
        "chain2": Chain(2),
        "chain3": Chain(3),
        "identity": Chain(3, identity=True),
    }

    def chain(t):
        return (
            pair(t) == 0
            or policies["chain2"].value(t) == 0
            or policies["chain3"].value(t) == 0
        )

    def guarded(t):
        return len(t) == 2 and all(map(refine.productive, t))

    def common(t):
        return pair(t) == 0 or weight.weight(t) == 0 or policies["chain2"].value(t) == 0

    return {
        "pump": lambda t: blc.run(t, 32, 1000).status in ("loop", "pump"),
        "productive": guarded,
        "pair": lambda t: pair(t) == 0,
        "reduced": lambda t: common(nf_reduce.shrink(t)),
        "flow2": lambda t: bool(flow.analyze(t, 2, 2000)),
        "alias": lambda t: bool(flow.analyze(t, 1, 2000, 1)),
        "weight": lambda t: weight.weight(t) == 0,
        **{k: lambda t, m=v: m.value(t) == 0 for k, v in policies.items()},
        "chain": chain,
        "flow0": lambda t: bool(flow.analyze(t, 0, 2000)),
        "flow1": lambda t: bool(flow.analyze(t, 1, 2000)),
        "union": common,
    }


def populations():
    rng = random.Random(741)
    rows = list(csv.DictReader((ROOT / "ledger.csv").open()))
    pos = [r["bits"] for r in rows if r["status"] in ("dag", "church", "late_halt")]
    neg = [r["bits"] for r in rows if r["status"] not in ("dag", "church", "late_halt")]
    yield "ledger", rng.sample(neg, 12000), pos
    from lookup import Index

    with Index(church=None) as db:
        examples = head42.residual()
        yield (
            "42",
            [b for b in examples if db.lookup(b)["head"] == "diverge"],
            [b for b in examples if db.lookup(b)["head"] == "halt"],
        )
    # Fresh mixed spines: no old verdict is used to label these.
    seeds = rng.sample(neg, 3000)

    def fresh(b):
        t = blc.parse(b)
        while len(t) == 2:
            t = t[0]
        u = blc.parse(rng.choice(seeds))
        while len(u) == 2:
            u = u[0]
        return blc.encode(rng.choice([((t, u), t), (u, (t, t)), ((u, t), (t, u))]))

    yield "mixed", sorted({v for b in seeds if len(v := fresh(b)) > 46}), []


def evaluate(name, terms, halts):
    fun = methods()
    hits = {k: set() for k in fun}
    cost = Counter()
    for b in terms + halts:
        t = blc.parse(b)
        for k, f in fun.items():
            start = process_time_ns()
            v = f(t)
            cost[k] += process_time_ns() - start
            if v:
                hits[k].add(b)
    controls = set(halts)
    if name == "mixed":
        controls = {
            b for b in terms if blc.run(blc.parse(b), 100, 3000).status == "halt"
        }
    for k, s in hits.items():
        if s & controls:
            raise ValueError((k, next(iter(s & controls))))
    if hits["pair"] != hits["pair_reference"] or not hits["productive"] <= hits["pair"]:
        raise ValueError("compilation mismatch")
    bases = [
        "pump",
        "productive",
        "weight",
        "flow0",
        "flow1",
        "flow2",
        "alias",
        "chain",
        "reduced",
    ]
    original = set.union(*(hits[k] for k in bases[:-2]))
    report = {
        "terms": len(terms),
        "controls": len(controls),
        "new": len((hits["chain"] | hits["reduced"]) - original),
        "example": sorted(
            (hits["chain"] | hits["reduced"]) - original, key=lambda b: (len(b), b)
        )[:3],
        "methods": {},
    }
    for k, s in hits.items():
        report["methods"][k] = {
            "proved": len(s),
            "cpu_ms": round(cost[k] / 1e6, 1),
            "exclusive": len(s - set.union(*(hits[j] for j in bases if j != k)))
            if k in bases
            else None,
            "missed_by_chain": len(s - hits["chain"]),
            "covered_by": [j for j, z in hits.items() if s and k != j and s <= z],
        }

    def cascade(order):
        todo = set(terms + halts)
        cpu = 0
        stages = []
        for k in order:
            work = [blc.parse(b) for b in sorted(todo)]
            start = process_time_ns()
            v = sum(bool(fun[k](t)) for t in work)
            cpu += process_time_ns() - start
            if v != len(todo & hits[k]):
                raise ValueError((k, v))
            todo -= hits[k]
            stages.append([k, v])
        return {"stages": stages, "cpu_ms": round(cpu / 1e6, 1)}

    report["schedule"] = [
        cascade(order)
        for order in [
            [
                "flow1",
                "flow0",
                "pump",
                "weight",
                "pair",
                "reduced",
                "chain",
                "flow2",
                "alias",
            ],
            [
                "pair",
                "weight",
                "flow0",
                "flow1",
                "flow2",
                "alias",
                "pump",
                "reduced",
                "chain",
            ],
            ["pair", "flow1", "weight", "pump", "reduced", "chain", "flow2", "alias"],
        ]
    ]
    print(name, report, flush=True)
    return report


if __name__ == "__main__":
    result = {
        name: evaluate(name, terms, halts) for name, terms, halts in populations()
    }
    (ROOT / "cross-bench.json").write_text(json.dumps(result, indent=2) + "\n")
