"""Check the rank experiment and reproduce the new ledgers. See notes 151–153."""

import argparse
import gzip
import json
from collections import Counter
from statistics import correlation, median

from blc import parse
from intersection_check import check, require
from intersection_paths import focused_loop, verify
from rank_bench import BEFORE, OUT, init, panels, prior, read, worker, write
from rank_types import rank


def midranks(xs):
    counts = Counter(xs)
    seen = 0
    ranks = {}
    for x, n in sorted(counts.items()):
        ranks[x] = seen + (n + 1) / 2
        seen += n
    return [ranks[x] for x in xs]


def difficulty(rows):
    by_rank = [int(r["upper"]) for r in rows]
    print("rank count median-nodes max-nodes median-width max-width")
    for k in sorted(set(by_rank)):
        group = [r for r in rows if int(r["upper"]) == k]
        nodes = [int(r["nodes"]) for r in group]
        widths = [int(r["width"]) for r in group]
        print(k, len(group), median(nodes), max(nodes), median(widths), max(widths))
    for label in ("nodes", "width"):
        print(
            label,
            "Spearman",
            round(
                correlation(midranks(by_rank), midranks([int(r[label]) for r in rows])),
                4,
            ),
        )


def replay(out, generate, limit):
    init()

    def emit(name, rows):
        if generate:
            write(out / name, rows)
        else:
            require(read(out / name) == rows)

    rows = read(out / "matrix.csv")
    old = prior()
    new = json.loads(gzip.decompress((out / "proofs.json.gz").read_bytes()))
    require(
        [(r["panel"], r["input"]) for r in rows]
        == [(n, b) for n, bs in panels() for b in bs]
    )
    require(set(new) == {r["input"] for r in rows if r["result"] == "yes"})
    types = {}
    for r in rows:
        b, k, s = r["input"], int(r["test_rank"]), r["result"]
        require(s in ("yes", "no", "unknown"))
        require(int(r["lower"]) == (k if s != "no" else max(2, k + 1)))
        if not r["upper"]:
            continue
        hi = int(r["upper"])
        p = new.get(b) or old[b]
        require(check(b, p) == "strong" and rank(p) == hi and int(r["lower"]) <= hi)
        require(
            len(p[1]) == int(r["nodes"])
            and max(len(d) for d, _ in p[0]) == int(r["width"])
        )
        if b in old:
            require(int(r["old_rank"]) == rank(old[b]))
        # Recompute the negative ranks as well as replaying the positive proof.
        _, test, status, work, _ = worker((b, k, limit))
        require((test, status) == (k, s) and r["visits"] == "/".join(map(str, work)))
        if hi == int(r["lower"]):
            types[b] = str(hi)
    emit("types.csv", [{"input": b, "rank": v} for b, v in sorted(types.items())])
    archive = [r for r in rows if r["panel"] == "archive"]
    require(all(r["upper"] == r["lower"] for r in archive))
    print(
        "archive", len(archive), "generated", sum(r["result"] == "yes" for r in archive)
    )
    difficulty(archive)
    fresh = {
        r["input"] for r in rows if r["panel"] == "discovery" and r["result"] == "yes"
    }
    print(
        "discovery",
        len(fresh),
        Counter(
            (r["reference"], r["mode"], r["wins"])
            for r in read(BEFORE / "matrix.csv")
            if r["input"] in fresh
        ),
    )
    decisions = []
    for n in range(45, 51):
        source = read(BEFORE / f"remaining{n}.csv")
        hits = {
            r["input"] for r in rows if r["panel"] == str(n) and r["result"] == "yes"
        }
        remaining = [r for r in source if r["input"] not in hits]
        emit(f"remaining{n}.csv", remaining)
        print(
            n,
            len(hits),
            sum(r["input"] in hits and r["head"] == "unknown" for r in source),
            len(remaining),
        )
        for b in sorted(hits):
            decisions.append(
                {
                    "input": b,
                    "mode": "full",
                    "verdict": "halt",
                    "method": "rank-" + types[b],
                }
            )
    emit("decisions.csv", decisions)
    print("frontier", len(decisions), "distinct inferred proofs", len(new))
    # Two remaining strong-normalization questions after note 150.
    prior_paths = json.loads((BEFORE / "paths.json").read_text())
    missing = [
        r["input"]
        for r in read(BEFORE / "decisions.csv")
        if r["method"].endswith("-full") and r["input"] not in prior_paths
    ]
    path = out / "paths.json"
    if generate:
        paths = {b: focused_loop(parse(b)) for b in missing}
        path.write_text(json.dumps(paths, indent=2) + "\n")
    else:
        paths = json.loads(path.read_text())
    require(set(paths) == set(missing))
    for b, item in paths.items():
        require(verify(b, item) == "no" and b not in types)
        print("infinite path", b, len(item["path"]), item["start"])


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--out", type=type(OUT), default=OUT)
    cli.add_argument("--write", action="store_true")
    cli.add_argument("--limit", type=int, default=60000)
    args = cli.parse_args()
    replay(args.out, args.write, args.limit)
