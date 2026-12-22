"""Check the frozen intersection proofs, join the two panels and update the frontier."""

import argparse
import csv
import gzip
import json
from collections import Counter
from pathlib import Path

from intersection_check import check, require

OUT = Path("results/intersections")
SWARM = Path("results/swarm")


def rows(path):
    with open(path) as f:
        return list(csv.DictReader(f))


def emit(path, data, write):
    if write:
        with path.open("w") as f:
            w = csv.DictWriter(f, fieldnames=list(data[0]), lineterminator="\n")
            w.writeheader()
            w.writerows(data)
    else:
        require(rows(path) == data)


def replay(out, write):
    with gzip.open(out / "proofs.json.gz") as f:
        archive = json.load(f)
    answers = {b: check(b, p) for b, p in archive.items()}
    seen = set()

    def join(panel, keys, original):
        found = rows(out / f"{panel}.csv")
        require(len(found) == len(original))
        for r, q in zip(found, original):
            require(all(r[k] == q[k] for k in keys))
            b = r["input"]
            seen.add(b)
            require(r["verdict"] == answers.get(b, ""))
            if not r["verdict"]:
                continue
            require(r[r["method"]] == r["verdict"])
            arrows, nodes, _ = archive[b]
            require(int(r["width"]) == max((len(d) for d, _ in arrows), default=0))
            require(
                int(r["nodes"]) == len(nodes) and int(r["types"]) == len(arrows) + 1
            )
            require("diverge" not in (q.get("reference"), q.get("head")))
        return found

    matrix = join(
        "matrix",
        ("id", "input", "mode", "reference", "wins"),
        rows("results/discovery/matrix.csv"),
    )
    wins = [r for r in matrix if r["verdict"]]
    print(
        "matrix",
        len(matrix),
        len(wins),
        Counter((r["reference"], r["mode"], r["wins"] == "0") for r in wins),
    )
    print(
        "matrix strategies",
        Counter(
            k
            for r in wins
            for k in ("beta_types", "strong", "spine", "parallel", "islands", "split")
            if r[k]
        ),
    )
    print("matrix verdicts", Counter((r["verdict"], r["reference"]) for r in wins))
    print(
        "matrix inputs",
        len({r["input"] for r in matrix}),
        len({r["input"] for r in wins}),
    )
    decisions = []
    total = []
    for n in range(45, 51):
        source = rows(SWARM / f"remaining{n}.csv")
        panel = join(
            n, ("input", "head"), [r for r in source if r["full"] == "unknown"]
        )
        hits = [r for r in panel if r["verdict"]]
        total.extend(hits)
        closed = {r["input"] for r in hits}
        remaining = [r for r in source if r["input"] not in closed]
        emit(out / f"remaining{n}.csv", remaining, write)
        for r in hits:
            decisions.append(
                {
                    "input": r["input"],
                    "mode": "full",
                    "verdict": "halt",
                    "method": r["method"] + "-" + r["verdict"],
                }
            )
        print(
            n,
            len(panel),
            sum(bool(r["beta_types"]) for r in panel),
            len(hits),
            sum(r["verdict"] == "strong" for r in hits),
            sum(r["head"] == "unknown" for r in hits),
            len(remaining),
        )
        if n < 47:
            print(
                "specialist",
                n,
                closed.intersection(
                    r["input"] for r in rows(SWARM / f"specialist{n}.csv")
                ),
            )
    emit(out / "decisions.csv", decisions, write)
    require(set(answers) <= seen)
    print("archive", len(answers), Counter(answers.values()))
    print("frontier", len(total), Counter((r["verdict"], r["head"]) for r in total))
    print(
        "strategies",
        Counter(
            k
            for r in total
            for k in ("beta_types", "strong", "spine", "parallel", "islands", "split")
            if r[k]
        ),
    )
    print(
        "width",
        min(int(r["width"]) for r in total),
        max(int(r["width"]) for r in total),
    )
    print("outside parallel", [r["input"] for r in total if not r["parallel"]])


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--out", type=Path, default=OUT)
    cli.add_argument("--write", action="store_true", help="generate the derived CSVs")
    args = cli.parse_args()
    replay(args.out, args.write)
