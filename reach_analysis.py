"""Recompute coverage from a reach matrix. No calls to the underlying provers."""

import csv
import json
import sys
from collections import Counter
from functools import cache
from itertools import permutations
from pathlib import Path


def minimal_patterns(patterns):
    """Every nonempty winner set contains at least one of these sets."""
    constraints = []
    for p in sorted(set(patterns), key=lambda p: (len(p), sorted(p))):
        if p and not any(q <= p for q in constraints):
            constraints.append(p)
    return constraints


def cover(patterns):
    """Minimum hitting set of non-empty winner patterns, breaking ties lexically."""
    constraints = minimal_patterns(patterns)

    @cache
    def solve(todo):
        if not todo:
            return ()
        return min(
            (
                tuple(sorted((k, *solve(tuple(q for q in todo if k not in q)))))
                for k in todo[0]
            ),
            key=lambda xs: (len(xs), xs),
        )

    return list(solve(tuple(constraints)))


def family(k):
    k = k.removeprefix("shrink_")
    if k.startswith("flow") or k == "alias":
        return "flow"
    if k in ("pump", "cycle"):
        return "execution"
    if k.startswith("table"):
        return "two_probe_shortlist"
    if k in ("productive", "pair", "single"):
        return "one_probe"
    if k == "weight":
        return "weight"
    if k in ("identity", "chain2", "chain3"):
        return "fixed_chains"
    raise KeyError(k)


def union(sets):
    return set().union(*sets)


def report(rows, names, grouped=False):
    hits = {k: set() for k in names}
    gaps = {k: set() for k in names}
    missing = Counter()
    for b, r in rows.items():
        for k in names:
            v = r[k]
            if v == "1":
                hits[k].add(b)
            elif v in ("?", "!", "-"):
                gaps[k].add(b)
                missing[k, v] += 1
            elif v != "0":
                raise ValueError((b, k, v))
    if grouped:
        hits = {
            f: union(s for k, s in hits.items() if family(k) == f)
            for f in sorted(set(map(family, names)))
        }
        gaps = {k: set() for k in hits}
    smallest = {}
    patterns = Counter()
    for b in sorted(rows, key=lambda x: (len(x), x)):
        p = frozenset(k for k, s in hits.items() if b in s)
        patterns[p] += 1
        smallest.setdefault(p, b)
    best = cover(patterns)
    solved = union(hits.values())
    assert union(hits[k] for k in best) == solved
    stats = {}
    for k, s in hits.items():
        stats[k] = {
            "hits": len(s),
            "unique": patterns[frozenset([k])],
            "credit": round(sum(n / len(p) for p, n in patterns.items() if k in p), 2),
            "timeouts": missing[k, "?"],
            "resource": missing[k, "!"],
            "inapplicable": missing[k, "-"],
            "equal": sorted(j for j, t in hits.items() if s and j != k and t == s),
            "proper_subset_of": sorted(j for j, t in hits.items() if s and s < t),
        }
    pairs = []
    for k, j in permutations(hits, 2):
        a, b = hits[k], hits[j]
        diff = a - b
        clear = diff - gaps[j]
        witness = min(clear, key=lambda b: (len(b), b), default="")
        pairs.append(
            (k, j, len(a & b), len(diff), len(b - a), len(diff - clear), witness)
        )
    return (
        {
            "rows": len(rows),
            "truth": dict(Counter(r["truth"] for r in rows.values())),
            "solved": len(solved),
            "minimum": best,
            "constraints": [
                {"winners": sorted(p), "bits": smallest[p]}
                for p in minimal_patterns(patterns)
            ],
            "multiplicity": dict(sorted(multiplicity(patterns).items())),
            "methods": stats,
        },
        pairs,
        hits,
    )


def multiplicity(patterns):
    counts = Counter()
    for p, n in patterns.items():
        counts[len(p)] += n
    return counts


def analyze(path):
    with path.open() as f:
        reader = csv.DictReader(f)
        names = reader.fieldnames[4:]
        panels = {}
        pooled = {}
        for r in reader:
            s, b = r["panel"], r["bits"]
            panel = panels.setdefault(s, {})
            if b in panel:
                raise ValueError((s, b))
            panel[b] = r
            # Keep the first observation. Repeated timed trials can straddle the cap.
            fields = ["truth"] if path.stem.startswith("deep_") else ["truth", *names]
            if b in pooled and any(r[k] != pooled[b][k] for k in fields):
                raise ValueError(("inconsistent duplicate", s, b))
            pooled.setdefault(b, r)
    panels["pooled"] = pooled
    if path.stem != "head":
        for s, rs in list(panels.items()):
            for t in sorted({r["truth"] for r in rs.values()}):
                panels[f"{s}_{t}"] = {b: r for b, r in rs.items() if r["truth"] == t}
    else:
        for label in ("members", "excluded"):
            panels[label] = {
                b: r
                for b, r in panels["ledger"].items()
                if r["truth"] == "diverge"
                and r["tag"].isdigit() == (label == "members")
            }
        for s, rs in list(panels.items())[:5]:
            panels[s + "_families"] = rs
    out = {}
    base = next(iter(panels))
    with path.with_name(path.stem + "_pairs.csv").open("w") as f:
        w = csv.writer(f, lineterminator="\n")
        w.writerow(
            [
                "panel",
                "A",
                "B",
                "both",
                "A_only",
                "B_only",
                "A_only_B_inconclusive",
                "shortest_A_vs_B_zero",
            ]
        )
        for s, rs in panels.items():
            grouped = s.endswith("_families")
            stats, pairs, sets = report(rs, names, grouped)
            if s != base and not grouped:
                fresh = union(sets.values()) - panels[base].keys()
                lost = fresh - union(sets[k] for k in out[base]["minimum"])
                stats["transfer"] = {
                    "from": base,
                    "fresh_solved": len(fresh),
                    "lost": len(lost),
                    "examples": sorted(lost, key=lambda b: (len(b), b))[:3],
                }
            out[s] = stats
            w.writerows((s, *p) for p in pairs)
            print(
                s,
                len(rs),
                stats["solved"],
                len(stats["minimum"]),
                stats["minimum"],
                stats.get("transfer", {}).get("lost", ""),
            )
    path.with_suffix(".json").write_text(json.dumps(out, indent=2) + "\n")


if __name__ == "__main__":
    for arg in sys.argv[1:]:
        analyze(Path(arg))
