"""Direct search versus the finite multiplication table, note 190."""
import csv
from functools import cache
import json
from multiprocessing import Pool
import sys

from blc import parse
from reachable import search, validate
from reachable_audit import PANEL, audit, basis, check, wrapped


@cache
def trees(n):
    if n == 1:
        return (0,)
    return tuple((f, x) for i in range(1, n)
                 for f in trees(i) for x in trees(n-i))


def direct(t):
    bits = wrapped(t)
    term = parse(bits)
    cert = search(term)
    if cert is None:
        return "miss"
    check(validate(term, cert), "replay failure on " + bits)
    audit(bits, cert)
    return "capture" if "capture" in cert else "explicit"


def main():
    panel = json.loads(PANEL.read_text())
    for bits in basis().values():
        audit(bits, panel[bits])
        check(validate(parse(bits), panel[bits]), "bad basis certificate")
    table = csv.writer(sys.stdout, lineterminator="\n")
    table.writerow(["copies", "bits", "trees", "explicit", "capture", "miss", "diverge_by_table"])
    with Pool(4, maxtasksperchild=100) as pool:
        for n in range(1, 9):
            ts = trees(n)
            flags = pool.map(direct, ts, chunksize=4)
            for t, flag in zip(ts, flags):
                if t in (0, (0, 0), ((0, 0), 0)):
                    check(flag == "miss", "false positive on " + wrapped(t))
            table.writerow([n, len(wrapped(ts[0])), len(ts), flags.count("explicit"),
                            flags.count("capture"), flags.count("miss"), len(ts) - int(n <= 3)])
            sys.stdout.flush()


if __name__ == "__main__":
    main()
