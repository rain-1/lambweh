"""Independent WHNF divergence searches on four labelled panels (note 87)."""

import argparse
import csv
import gzip
import json
from collections import Counter
from multiprocessing import Pool
from time import process_time_ns

import blc
import chain_ledger
import cross_bench
import nf_reduce
import probe_order
import single_probe
import survey

ROOT = cross_bench.ROOT
OUT = ROOT / "reach"


def panels():
    archive = chain_ledger.stages()
    for r in json.loads(chain_ledger.SUMMARY.read_text())["final"]:
        assert archive[r["bits"]] is None
        archive[r["bits"]] = r["method"]
    for panel, neg, pos in cross_bench.populations():
        if panel == "mixed":
            break
        if panel == "ledger":
            assert set(neg) == set(archive) and all(archive.values())
        for group, truth in [(neg, "diverge"), (pos, "halt")]:
            for b in group:
                yield panel, b, truth, archive.get(b, "")
    for n in ("43", "44"):
        with gzip.open(ROOT / f"head{n}.json.gz") as f:
            for b, p in json.load(f).items():
                if p:
                    yield n, b, survey.verdict(p), p["rule"]


def methods():
    fs = {
        k: v
        for k, v in cross_bench.methods().items()
        if k not in ("union", "reduced", "chain", "pair_reference")
    }
    fs["cycle"] = lambda t: blc.run(t, 32, 1000, allow_growth=False).status == "loop"
    fs["single"] = single_probe.prove
    for i, run in enumerate(probe_order._RUNNERS):
        fs[f"table{i}"] = lambda t, run=run: run(t) == 0
    for k in ("pair", "weight", "single", "chain2", "flow1", "alias"):
        fs["shrink_" + k] = lambda t, f=fs[k]: f(nf_reduce.shrink(t))
    return fs


def batch(rows):
    fs = methods()
    cost = Counter()
    result = []
    for panel, b, truth, tag in rows:
        t = blc.parse(b)
        wins = {}
        for k, f in fs.items():
            start = process_time_ns()
            win = int(bool(f(t)))
            cost[panel, k] += process_time_ns() - start
            if win and truth != "diverge":
                raise ValueError((b, k))
            wins[k] = win
        if (
            not wins["productive"] <= wins["pair"] <= wins["single"]
            or wins["cycle"] > wins["pump"]
        ):
            raise ValueError((b, wins))
        if (
            panel == "ledger"
            and truth == "diverge"
            and (
                wins["single"] != (tag == 1)
                or (
                    type(tag) != int
                    and any(wins[k] for k in wins if k.startswith("table"))
                )
            )
        ):
            raise ValueError((b, tag, wins))
        result.append([panel, b, truth, tag, *wins.values()])
    return result, cost


def run(workers):
    rows = list(panels())
    print(Counter((s, t) for s, b, t, _ in rows), flush=True)
    OUT.mkdir(exist_ok=True)
    cost = Counter()
    with Pool(workers) as pool, (OUT / "head.csv").open("w") as f:
        writer = csv.writer(f, lineterminator="\n")
        writer.writerow(["panel", "bits", "truth", "tag", *methods()])
        for result, ns in pool.imap(
            batch, [rows[i : i + 100] for i in range(0, len(rows), 100)]
        ):
            writer.writerows(result)
            cost.update(ns)
    with (OUT / "head_cpu.csv").open("w") as f:
        writer = csv.writer(f, lineterminator="\n")
        writer.writerow(["panel", "method", "cpu_ns"])
        writer.writerows((s, k, v) for (s, k), v in sorted(cost.items()))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("-j", type=int, default=2)
    run(parser.parse_args().j)
