"""Reproduce the two-probe difficulty measurements of notes 79 and 80."""

import argparse
import csv
import json
from collections import Counter
from pathlib import Path

import blc
import probe_order as order
import single_probe
from chain import Chain
from cross_bench import populations

ROOT = Path(__file__).parent / "results/probes"


def missed(ts):
    # Models from note 77. Exclude one-probe successes on the caller's side.
    models = [Chain(h) for h in range(2, 5)] + [Chain(4, penalty=[0, 0, 1, 1, 2, 5])]
    return {
        b
        for b, t in ts.items()
        if any(m.value(t, budget=2_000_000) == 0 for m in models)
    }


def pick_masks(batches, t):
    result = 0
    for batch in reversed(batches):
        result = (result << len(batch.tables)) | batch.mask(t)
    return result


def greedy(rows, count):
    # Resolve ties by the enumeration order. Fit only to the ledger.
    todo = list(rows)
    for _ in range(count):
        votes = Counter()
        for m in todo:
            while m:
                bit = m & -m
                votes[bit.bit_length() - 1] += 1
                m -= bit
        i = min(votes, key=lambda x: (-votes[x], x))
        yield i
        todo = [m for m in todo if not (m >> i) & 1]


def measure(batches, name, xs, ys, policy, audit):
    print(name, len(xs), flush=True)
    terms = {b: blc.parse(b) for b in xs}
    controls = set(ys)
    if name == "mixed":
        controls = {
            b for b, t in terms.items() if blc.run(t, 100, 3000).status == "halt"
        }
    models = [a for batch in batches for a in batch.tables]
    single = {b: single_probe.minimum_labels(t) for b, t in terms.items()}
    todo = {b: t for b, t in terms.items() if single[b] is None}
    old = missed(todo) if name == "ledger" else set()
    if name == "ledger":
        assert len(old) == 68
    # Sizes 3, 4 and 5 are searched in parallel inside each size class.
    masks = {
        b: pick_masks(batches, t)
        for b, t in terms.items()
        if not single[b] or single[b] > 3
    }
    if policy is None:
        policy = list(greedy((masks[b] for b in todo), 6))
    schedule = Counter()
    wins = {}
    minima = {}
    for b, t in terms.items():
        one = single[b]
        m = masks.get(b, 0)
        if one is None:
            for i in policy:
                if (m >> i) & 1:
                    schedule[i] += 1
                    break
        if m:
            p = order.certificate(models[(m & -m).bit_length() - 1])
        elif one and one <= 6:
            # One probe is allowed. No two-probe table smaller than six remains.
            p = None
        else:
            p = order.minimum(t, 2, start=6)
        size = len(p["columns"][0]) if p else None
        if one is not None and (size is None or one <= size):
            minima[b] = one
            continue
        if p:
            assert order.validate(t, p)
            assert len(p["probes"]) == 2 and size >= 3
            minima[b] = size
            wins[b] = p
        if audit and m:
            assert order.synthesize(t, 2, size) is not None
            assert order.synthesize(t, 2, size - 1) is None
    if controls & minima.keys():
        raise AssertionError("contradicted halt")
    for b in ys:
        t = blc.parse(b)
        assert not single_probe.spectrum(t) and not pick_masks(batches, t)
        assert order.synthesize(t, 2) is None
    if old:
        assert len(old - wins.keys()) == 1
        (last,) = old - wins.keys()
        t = terms[last]
        p3 = order.minimum(t, 3)
        assert len(p3["columns"][0]) == 5 and len(p3["probes"]) == 3
        # Independently exclude a smaller chain with any number of probes.
        for b in old:
            v = wins.get(b, p3)
            assert order.synthesize(terms[b], 4, len(v["columns"][0]) - 1) is None
        with (ROOT / "holdouts.csv").open("w") as out:
            w = csv.writer(out, lineterminator="\n")
            w.writerow(["bits", "min_probes", "min_labels", "probes", "columns"])
            for b in sorted(old, key=lambda b: (len(b), b)):
                v = wins.get(b, p3)
                w.writerow(
                    [
                        b,
                        len(v["probes"]),
                        len(v["columns"][0]),
                        json.dumps(v["probes"]),
                        json.dumps(v["columns"]),
                    ]
                )
    # Deduplicate the positive certificates. Store every label count.
    entries = {}
    rows = []
    for b in xs:
        index = ""
        if b in wins:
            key = json.dumps(wins[b], separators=(",", ":"))
            index = entries.setdefault(key, len(entries))
        rows.append([b, single[b], minima.get(b), index])
    (ROOT / f"{name}.json").write_text("[\n" + ",\n".join(entries) + "\n]\n")
    with (ROOT / f"{name}.csv").open("w") as out:
        w = csv.writer(out, lineterminator="\n")
        w.writerow(["bits", "one", "at_most_two", "certificate"])
        w.writerows(rows)
    stats = {
        "terms": len(terms),
        "controls": len(controls),
        "one": len(terms) - len(todo),
        "two": len(minima),
        "additional": len(todo.keys() & wins.keys()),
        "smaller": len(wins.keys() - todo.keys()),
        "new_sizes": dict(
            sorted(Counter(minima[b] for b in wins.keys() & todo.keys()).items())
        ),
        "sizes": dict(sorted(Counter(minima.values()).items())),
        "schedule": [schedule[i] for i in policy],
        "holdouts": len(old),
    }
    print(stats, flush=True)
    return policy, stats


def replay():
    """Positive certificates only. Negative and minimality claims need discovery."""
    data = json.loads((ROOT / "bench.json").read_text())
    extra = ROOT / "unrestricted.json"
    unrestricted = json.loads(extra.read_text()) if extra.exists() else None
    assert data["policy"] == [order.certificate(a) for a in order.SHORTLIST]
    for name, xs, ys in populations():
        entries = json.loads((ROOT / f"{name}.json").read_text())
        with (ROOT / f"{name}.csv").open() as f:
            rows = list(csv.DictReader(f))
        assert [r["bits"] for r in rows] == xs
        schedule = [0] * len(order.SHORTLIST)
        sizes = Counter()
        for r in rows:
            t = blc.parse(r["bits"])
            one = single_probe.minimum_labels(t)
            assert (str(one) if one else "") == r["one"]
            if r["at_most_two"]:
                sizes[r["at_most_two"]] += 1
            if not one and (fast := order.quick(t)):
                assert order.validate(t, fast) and r["certificate"]
                schedule[data["policy"].index(fast)] += 1
            if r["certificate"]:
                p = entries[int(r["certificate"])]
                assert order.validate(t, p)
                assert len(p["probes"]) <= 2
                assert len(p["columns"][0]) == int(r["at_most_two"])
            else:
                assert r["one"] == r["at_most_two"]
        assert schedule == data[name]["schedule"]
        assert sizes == data[name]["sizes"]
        assert not any(order.quick(blc.parse(b)) for b in ys)
        if unrestricted is not None:
            smaller = unrestricted[name]["improvements"]
            original = {r["bits"]: r["at_most_two"] for r in rows}
            for b, p in smaller.items():
                assert order.validate(blc.parse(b), p)
                assert len(p["probes"]) > 2
                n = len(p["columns"][0])
                assert n < int(original[b])
                sizes[original[b]] -= 1
                sizes[str(n)] += 1
            assert sizes == unrestricted[name]["sizes"]
        print(name, "positive replay passed")
    with (ROOT / "holdouts.csv").open() as f:
        rows = list(csv.DictReader(f))
    assert len(rows) == len({r["bits"] for r in rows}) == 68
    for r in rows:
        t = blc.parse(r["bits"])
        a = order.expand(json.loads(r["probes"]), json.loads(r["columns"]))
        assert len(order.endpoints(a)) == int(r["min_probes"])
        assert len(a) == int(r["min_labels"])
        assert not single_probe.spectrum(t) and order.value(t, a, full=True) == 0
    print("68 full-column replays passed")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--discover", action="store_true")
    parser.add_argument(
        "--audit", action="store_true", help="also cross-check small winners with Z3"
    )
    args = parser.parse_args()
    if args.discover or args.audit:
        ROOT.mkdir(exist_ok=True)
        batches = [order.PairBatch(n) for n in (3, 4, 5)]
        stats = {}
        policy = None
        for name, xs, ys in populations():
            policy, stats[name] = measure(batches, name, xs, ys, policy, args.audit)
        pool = [a for batch in batches for a in batch.tables]
        stats["policy"] = [order.certificate(pool[i]) for i in policy]
        (ROOT / "bench.json").write_text(json.dumps(stats, indent=2) + "\n")
    replay()


if __name__ == "__main__":
    main()
