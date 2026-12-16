"""Apply fast rules and a bounded parallel algebra search to one census row."""

import json
import sys
from multiprocessing import Pool

import deep_pump
from resolve import solve, valid


def search(bits):
    p = solve(bits, 1)
    if p:
        return p
    from synthesize import synthesize

    for n, flat in [
        (3, False),
        (4, False),
        (5, True),
        (6, True),
        (7, True),
        (8, True),
        (5, False),
        (6, False),
        (9, True),
    ]:
        p = synthesize(bits, n, 1, timeout=6000, flat=flat)
        if p:
            return p

    return deep_pump.prove(bits)


def complete(row):
    with Pool(6, maxtasksperchild=4) as pool:
        keys = row["unknown"][:]
        for s, p in zip(keys, pool.imap(search, keys), strict=True):
            if p:
                if not valid(s, p):
                    raise ValueError(s)
                row.setdefault("certificates", {})[s] = p
                row["unknown"].remove(s)
    return row


if __name__ == "__main__":
    with open(sys.argv[1]) as f:
        for line in f:
            print(json.dumps(complete(json.loads(line))), flush=True)
