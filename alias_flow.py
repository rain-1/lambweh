import json
import sys
from multiprocessing import Pool

from blc import parse
from flow import analyze


def check(bits):
    for k in range(1, 13):
        for mode in [1, 2, 3]:
            p = analyze(parse(bits), k, 30000, mode)
            if p:
                return dict(p, mode=mode)


if __name__ == "__main__":
    with Pool(5) as pool, open(sys.argv[1]) as source:
        for row in map(json.loads, source):
            keys = row["unknown"]
            row["alias"] = {
                s: r for s, r in zip(keys, pool.map(check, keys), strict=True) if r
            }
            row["unknown"] = [s for s in keys if s not in row["alias"]]
            print(json.dumps(row), flush=True)
