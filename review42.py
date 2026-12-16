"""Generate a spreadsheet-compatible index from the checked snapshot."""

import argparse
import csv
import json
import sys

from bb42 import DATA
from blc import parse, run


def review(out, complete=False):
    if complete:
        import frontier42

        extra = frontier42.proofs()
    w = csv.writer(out)
    w.writerow(
        [
            "id",
            "blc",
            "snapshot_status",
            "whnf_first_128_steps",
            "result",
            "method",
            "nf_bits",
            "nf_size_decimal_digits",
            "normal_order_steps",
        ]
    )
    for r in json.loads(DATA.read_text())["cases"]:
        p = r["proof"] or {}
        b = r["bits"]
        if complete and not p:
            p = extra[b]
            if frontier42.check(b, p):
                raise ValueError("expected non-normalization proof")
        h = run(parse(b))
        result = (
            "unclassified"
            if not p
            else "normal"
            if p["rule"] == "normal"
            else "diverges"
        )
        size = p.get("size", "")
        w.writerow(
            [
                r["id"],
                "blc:" + b,
                r["status"],
                h.steps if h.status == "halt" else h.status,
                result,
                p.get("lemma", p.get("rule", "")),
                "bits:" + str(size) if size else "",
                len(str(size)) if size else p.get("digits", ""),
                p.get("normal_order_steps", ""),
            ]
        )


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument(
        "--complete", action="store_true", help="include the last 41 proofs"
    )
    review(sys.stdout, cli.parse_args().complete)
