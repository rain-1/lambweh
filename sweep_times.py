"""Time the original inputs marked halt in the independent head residuals."""

import argparse
import gzip
import json
from pathlib import Path

import blc
import closures
import dag


def measure(n, folder):
    measurements = []
    attempted = 0
    with gzip.open(folder / f"head{n}.hex.gz", "rt") as f:
        for x, verdict in map(str.split, f):
            if verdict != "halt":
                continue
            b = f"{int(x, 16):0{n}b}"
            attempted += 1
            r = closures.count_steps(blc.parse(b), 12000)
            if r is not None:
                measurements.append((*r, b))
    top = []
    for steps, judgments, b in sorted(measurements, reverse=True)[:10]:
        proof = dag.certificate(b)
        if proof and (not dag.validate(b, proof) or proof["steps"] != steps):
            raise ValueError(b)
        top.append(
            {
                "bits": b,
                "steps": str(steps),
                "judgments": judgments,
                "dag_rows": len(proof["rows"]) if proof else None,
            }
        )
    return {"attempted": attempted, "measured": len(measurements), "top": top}


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("sizes", type=int, nargs="+")
    cli.add_argument("--folder", type=Path, default=Path("results/sweep"))
    cli.add_argument("--write", action="store_true")
    args = cli.parse_args()
    for n in args.sizes:
        data = measure(n, args.folder)
        dest = args.folder / f"times{n}.json"
        if args.write:
            dest.write_text(json.dumps(data, indent=2) + "\n")
        elif data != json.loads(dest.read_text()):
            raise ValueError(dest)
        print(n, data["measured"], "of", data["attempted"])
        for row in data["top"][:2]:
            print(row["bits"], len(row["steps"]), "digits", row["dag_rows"], "DAG rows")
