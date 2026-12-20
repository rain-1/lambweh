"""Compile the models with the lab and independently replay their labels."""

import csv
import json
import os
import random
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))
import blc
import single_probe
from chain import Chain, pair


def analyze(terms, size, union=None):
    from collections import Counter
    from statistics import median
    from time import process_time_ns

    def bench(f):
        times = []
        for _ in range(5):
            start = process_time_ns()
            values = list(map(f, terms))
            times.append((process_time_ns() - start) // 1000)
        return values, median(times)

    labels, pair_us = bench(pair)
    masks, search_us = bench(single_probe.spectrum)
    hits = {i for i, v in enumerate(masks) if v}
    old = {i for i, v in enumerate(labels) if not v}
    assert old <= hits
    assert all(i < size for i in hits)
    minima = Counter(single_probe.minimum_labels(terms[i]) for i in hits)
    assert None not in minima
    for i in hits:
        m = masks[i]
        for j in range(m.bit_length()):
            assert single_probe.validate(terms[i], {"d": j + 1}) == bool(m & (1 << j))
    result = {
        "size": size,
        "minimum_labels": dict(sorted(minima.items())),
        "pair": len(old),
        "proved": len(hits),
        "pair_us": pair_us,
        "search_us": search_us,
        "least_d": dict(
            sorted(Counter((m & -m).bit_length() for m in masks if m).items())
        ),
        "examples_beyond_pair": sorted(
            (blc.encode(terms[i]) for i in hits - old), key=lambda b: (len(b), b)
        )[:3],
    }
    if union is not None:
        result.update(beyond_seven=len(hits - union), missed=len(union - hits))
    return result


def sexp(t, vector=False):
    if type(t) is int:
        return str(t)
    return ("#(" if vector else "(") + " ".join(sexp(x, vector) for x in t) + ")"


def interval(lo, hi):
    """The height window [lo, hi] of note 77."""
    d = ((0, 0),)
    arg = d
    for _ in range(lo - 1):
        arg = (arg,)
    for _ in range(lo - 1):
        arg = arg, d
    head = 0
    for _ in range(hi):
        head = head, d
    return ((head, (0,)),), arg


def ledger():
    pos, neg = [], []
    with (ROOT / "results/ledger.csv").open() as fp:
        for r in csv.DictReader(fp):
            (pos if r["status"] in ("dag", "church", "late_halt") else neg).append(
                r["bits"]
            )
    return random.Random(741).sample(neg, 12000), pos


def run(lab, work):
    models = {f"h{h}": Chain(h) for h in range(1, 5)}
    models.update(
        flat=Chain(4, penalty=[0, 0, 0, 0, 5, 5]),
        stairs=Chain(4, penalty=[0, 0, 1, 1, 2, 5]),
        zero=Chain(2, penalty=[0, 3, 3, 3]),
    )
    cases, controls = ledger()
    panel = [blc.parse(b) for b in cases + controls]
    small = [t for n in range(4, 21) for t in blc.generate("bits", n)]
    windows = {(a, b): interval(a, b) for b in range(1, 6) for a in range(1, b + 1)}
    terms = panel + small + list(windows.values())
    (work / "models").write_text(
        "(" + "\n".join(f"({k} {sexp(m.app, True)})" for k, m in models.items()) + ")"
    )
    (work / "panel").write_text(str(len(panel)))
    (work / "terms").write_text("(" + "\n".join(map(sexp, terms)) + ")")
    masks = list(map(single_probe.spectrum, terms))
    (work / "masks").write_text(sexp(masks))
    (work / "minimum").write_text(
        sexp([single_probe.minimum_labels(t) or 0 for t in terms])
    )
    data = {
        "divergers": len(cases),
        "controls": len(controls),
        "exhaustive_through_20": len(small),
        "intervals": len(windows),
        "small_tables": [],
        "sweep": [],
        "models": {},
    }
    process = subprocess.run(
        [os.getenv("SCHEME", "scheme"), "--script", "specialize/run.ss", lab, work],
        cwd=ROOT,
        stdout=subprocess.PIPE,
        text=True,
        check=True,
    )
    print(process.stdout, flush=True)
    hits = {}
    for line in process.stdout.splitlines():
        tag, *fields = line.split()
        if tag == "setup":
            data["setup_us"] = int(fields[0])
            continue
        if tag == "sweep":
            data["sweep"].append(
                dict(
                    zip(
                        ("labels", "tables", "zero_checks", "panel_union"),
                        map(int, fields),
                    )
                )
            )
            continue
        if tag == "checked":
            data["small_tables"].append(
                dict(
                    zip(
                        ("labels", "tables", "body_checks", "necessary_columns"),
                        map(int, fields),
                    )
                )
            )
            continue
        assert tag == "model"
        name, erased, raw, final, probes, *costs = fields
        model = models[name]
        labels = list(map(int, (work / f"{name}.labels").read_text().splitlines()))
        assert len(labels) == len(terms)
        for t, v in zip(terms, labels):
            if model.value(t, budget=2_000_000) != v or (name == "h1" and pair(t) != v):
                raise ValueError((name, blc.encode(t), v))
        if name.startswith("h"):
            h = int(name[1:])
            assert probes == "".join(map(str, range(h, 0, -1)))
            for (a, b), v in zip(windows, labels[-len(windows) :]):
                assert (v == 0) == (a <= h <= b), (a, b, h, v)
        assert (erased == "1") == (len(probes) == 1)
        hits[name] = {i for i, v in enumerate(labels[: len(panel)]) if v == 0}
        assert all(i < len(cases) for i in hits[name])
        data["models"][name] = {
            "probes": list(map(int, probes)),
            "erased": bool(int(erased)),
            "raw_pairs": int(raw),
            "final_pairs": int(final),
            "cpu_us": dict(
                zip(("build", "interpreter", "mix", "cut", "final"), map(int, costs))
            ),
            "proved": len(hits[name]),
        }
    assert set(hits) == set(models)
    union = set()
    for name in models:
        row = data["models"][name]
        row["additional_in_order"] = len(hits[name] - union)
        row["exclusive"] = len(
            hits[name] - set.union(*(s for k, s in hits.items() if k != name))
        )
        union.update(hits[name])
    data["union"] = len(union)
    data["single_probe"] = analyze(panel, len(cases), union)
    from cross_bench import populations

    for key, xs, ys in populations():
        if key == "ledger":
            continue
        ts = [blc.parse(b) for b in xs + ys]
        if key == "mixed":
            assert all(
                not single_probe.spectrum(t)
                for t in ts
                if blc.run(t, 100, 3000).status == "halt"
            )
        data["single_probe_" + key] = analyze(ts, len(xs))
    print(json.dumps(data, indent=2))
    out = ROOT / "results" / "mix"
    out.mkdir(exist_ok=True)
    for name in models:
        shutil.copy(work / f"{name}.scm", out)
    shutil.copy(work / "h1.raw", out / "h1-all.scm")
    (out / "bench.json").write_text(json.dumps(data, indent=2) + "\n")


if __name__ == "__main__":
    with tempfile.TemporaryDirectory() as tmp:
        run(Path(sys.argv[1]).resolve(), Path(tmp))
