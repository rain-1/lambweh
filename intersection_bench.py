"""Compare type searches on frozen discovery tasks and the post-swarm frontier."""

import argparse
import csv
import gzip
import json
from multiprocessing import Pool
from pathlib import Path

import beta_types
import tactics
from blc import parse
from intersection_check import check
from intersections import STRATEGIES, search

OUT = Path("results/intersections")
SWARM = Path("results/swarm")


def rows(path):
    with open(path) as f:
        return list(csv.DictReader(f))


def write(path, data):
    with open(path, "w") as f:
        w = csv.DictWriter(f, fieldnames=list(data[0]), lineterminator="\n")
        w.writeheader()
        w.writerows(data)


def trial(bits):
    t = parse(bits)
    base = tactics.attempt(1.0, beta_types.search, t)
    result = {"input": bits, "beta_types": base["passes"] if base else ""}
    best = None
    for s in STRATEGIES:
        hit = tactics.attempt(1.0, search, bits, s)
        result[s] = hit[0] if hit else ""
        if hit:
            v, steps, proof = hit
            if check(bits, proof) != v:
                raise ValueError(bits)
            key = (v != "strong", len(proof[1]), s)
            if best is None or key < best[0]:
                best = key, proof, steps
    if best is None:
        return result, None
    key, proof, steps = best
    result.update(
        method=key[2],
        verdict=check(bits, proof),
        steps=steps,
        nodes=len(proof[1]),
        types=len(proof[0]) + 1,
        width=max((len(d) for d, r in proof[0]), default=0),
    )
    return result, proof


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("-j", type=int, default=5)
    parser.add_argument("--out", type=Path, default=OUT)
    options = parser.parse_args()
    out = options.out
    out.mkdir(parents=True, exist_ok=True)
    tasks = rows("results/discovery/matrix.csv")
    batches = {"matrix": tasks}
    for size in range(45, 51):
        batches[str(size)] = [
            r for r in rows(SWARM / f"remaining{size}.csv") if r["full"] == "unknown"
        ]
    archive = {}
    seen = {}
    with Pool(options.j, initializer=tactics.limit_worker) as pool:
        for name, source in batches.items():
            todo = list(
                dict.fromkeys(r["input"] for r in source if r["input"] not in seen)
            )
            for i, (r, p) in enumerate(pool.imap(trial, todo, chunksize=4)):
                b = r["input"]
                seen[b] = r
                if p is not None:
                    archive[b] = p
                if i % 500 == 499:
                    print(name, i + 1, len(archive), flush=True)
            data = []
            for item in source:
                b = item["input"]
                row = {
                    k: item[k]
                    for k in ("id", "mode", "reference", "wins", "head")
                    if k in item
                }
                row.update(seen[b])
                if "verdict" in row and "diverge" in (
                    row.get("reference"),
                    row.get("head"),
                ):
                    raise ValueError(b)
                for k in ("method", "verdict", "steps", "nodes", "types", "width"):
                    row.setdefault(k, "")
                data.append(row)
            write(out / f"{name}.csv", data)
            print(
                name,
                len(data),
                sum(bool(r["verdict"]) for r in data),
                len(archive),
                flush=True,
            )
            (out / "proofs.json.gz").write_bytes(
                gzip.compress(
                    json.dumps(archive, separators=(",", ":")).encode(), mtime=0
                )
            )


if __name__ == "__main__":
    main()
