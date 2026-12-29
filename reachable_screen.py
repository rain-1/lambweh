"""Replay note 190 on the same archived full questions as note 188."""
import json
from multiprocessing import Pool
import sys

from blc import parse
from reachable import search, validate
from reachable_audit import audit, check
from weighted_screen import inputs


def attempt(bits):
    t = parse(bits)
    cert = search(t)
    if not cert:
        return None
    check(validate(t, cert), "replay failed on " + bits)
    audit(bits, cert)
    return cert


def main():
    jobs = list(dict.fromkeys(inputs()))
    check(len(jobs) == 8207, "unexpected frontier")
    with Pool(4, maxtasksperchild=100) as pool:
        results = pool.map(attempt, jobs, chunksize=8)
    hits = {b: p for b, p in zip(jobs, results) if p}
    print(len(hits), "of", len(jobs), file=sys.stderr)
    print(json.dumps(hits, sort_keys=True, indent=2))


if __name__ == "__main__":
    main()
