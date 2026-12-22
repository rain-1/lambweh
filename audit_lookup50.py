"""Check every previously open input and time fixed-size query panels."""

import argparse
import csv
import json
import random
from collections import Counter
from time import process_time_ns

import blc
import lookup
import lookup_bench
from lookup50 import DATABASE, MODES


def audit(
    *,
    swarm=False,
    intersections=False,
    ranks=False,
    compressed=False,
    parameterized=False,
    unbounded=False,
    width=False,
    halting=False,
):
    rng = random.Random(2741)
    results = lookup.ROOT / "results"
    record = {"bytes": DATABASE.stat().st_size, "sizes": {}}
    width = width or halting
    unbounded = unbounded or width
    parameterized = parameterized or unbounded
    compressed = compressed or parameterized
    ranks = ranks or compressed
    intersections = intersections or ranks
    swarm = swarm or intersections
    folder = "intersections" if intersections else "swarm" if swarm else "thin"
    if ranks:
        folder = "compressed" if compressed else "ranks"
    if parameterized:
        folder = "parameterized"
    if unbounded:
        folder = "unbounded"
    if width:
        folder = "width"
    if halting:
        folder = "halting"
    if swarm and not lookup.SWARM.is_file():
        raise FileNotFoundError(lookup.SWARM)
    with lookup.Index(
        through50=True,
        church=None,
        swarm=lookup.SWARM if swarm else None,
        intersections=intersections,
        ranks=ranks,
        compressed=compressed,
        parameterized=parameterized,
        unbounded=unbounded,
        width=width,
        halting=halting,
    ) as db:
        for n in range(45, 51):
            with (results / f"{folder}/remaining{n}.csv").open() as f:
                remaining = {row["input"]: row for row in csv.DictReader(f)}
            with (results / f"sweep/open{n}.csv").open() as f:
                panel = list(csv.DictReader(f))
            counts = Counter()
            start = process_time_ns()
            for row in panel:
                b = row["input"]
                found = db.lookup(b)
                final = remaining.pop(b, None)
                if (final is None) != all(found[m] != "unknown" for m in MODES):
                    raise ValueError((b, "open mismatch", found))
                for m in MODES:
                    if row[m] not in ("unknown", found[m]) or (
                        final and found[m] != final[m]
                    ):
                        raise ValueError((row, found, final))
                    if row[m] == "unknown":
                        counts[m + "_" + found[m]] += 1
            elapsed = process_time_ns() - start
            if remaining:
                raise ValueError(("missing inputs", n))
            samples = [
                lookup_bench.unrank(n, rng.randrange(blc.count("bits", n)))
                for _ in range(5000)
            ]
            start = process_time_ns()
            known = Counter(db.lookup(b)["full"] for b in samples)
            random_time = process_time_ns() - start
            record["sizes"][n] = {
                "prior_open": len(panel),
                "verdicts": dict(counts),
                "panel_us": round(elapsed / len(panel) / 1000, 2),
                "random_count": len(samples),
                "random_full": dict(known),
                "random_us": round(random_time / len(samples) / 1000, 2),
            }
    return record


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument(
        "--swarm",
        action="store_true",
        help="include later discoveries and check against the newer lists",
    )
    cli.add_argument("--intersections", action="store_true", help="include note 148")
    cli.add_argument("--ranks", action="store_true", help="include notes 151–153")
    cli.add_argument("--compressed", action="store_true", help="include note 154")
    cli.add_argument(
        "--parameterized", action="store_true", help="include notes 157–159"
    )
    cli.add_argument("--unbounded", action="store_true", help="include note 160")
    cli.add_argument("--width", action="store_true", help="include note 162")
    cli.add_argument(
        "--halting", action="store_true", help="include the halting comparison"
    )
    print(json.dumps(audit(**vars(cli.parse_args())), indent=2))
