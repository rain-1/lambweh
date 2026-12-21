"""Follow up unmeasured head halts, including those transferred from full proofs."""

import argparse
import csv
import gzip
import json
from pathlib import Path

import affine
import blc
import closures
import digits
import lookup


def measure(n, folder):
    stats = json.loads((folder / f"summary{n}.json").read_text())
    first = json.loads((folder / f"times{n}.json").read_text())
    with (folder / f"open{n}.csv").open() as f:
        pending = {r["input"] for r in csv.DictReader(f) if r["head"] == "unknown"}
    attempts = 0
    results = []
    with (
        lookup.Index(church=None) as db,
        gzip.open(folder / f"head{n}.hex.gz", "rt") as f,
    ):
        for x, v in map(str.split, f):
            if v == "diverge":
                continue
            b = f"{int(x, 16):0{n}b}"
            if v == "unknown" and (b in pending or db.lookup(b)["head"] == "diverge"):
                continue
            t = blc.parse(b)
            if v == "halt" and closures.count_steps(t, 12000):
                continue
            attempts += 1
            r = digits.certify(t)
            if r:
                # All the intervals found through 48 bits also fit exact arithmetic.
                exact = affine.evaluate(t)
                if exact is None or r["exp"] > 600000:
                    raise ValueError(("exact replay unavailable", b))
                v = exact["steps"]
                scale = 10 ** r["exp"]
                if not (
                    r["lower"] * scale <= v <= r["upper"] * scale
                    and str(v % 10**20).zfill(20) == r["last20"]
                    and exact["maps"] == r["maps"]
                ):
                    raise ValueError(("interval mismatch", b))
                results.append(r)
    if first["measured"] + attempts != stats["head"]["total"]["halt"] - (
        stats["total"] - stats["residual"] + stats["head_counts"][0]
    ):
        raise ValueError("unaccounted halters")
    results.sort(
        key=lambda r: (r["digits"], str(r["lower"])[:20], r["bits"]), reverse=True
    )
    return {"attempted": attempts, "measured": len(results), "intervals": results}


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("sizes", type=int, nargs="+")
    cli.add_argument("--folder", type=Path, default=Path("results/sweep"))
    cli.add_argument("--write", action="store_true")
    args = cli.parse_args()
    for n in args.sizes:
        data = measure(n, args.folder)
        dest = args.folder / f"extra{n}.json"
        if args.write:
            dest.write_text(json.dumps(data, indent=2) + "\n")
        elif data != json.loads(dest.read_text()):
            raise ValueError(dest)
        print(n, data["measured"], "of", data["attempted"])
        for r in data["intervals"][:4]:
            print(r["bits"], r["digits"], r["maps"])
