import json
import sys
from multiprocessing import Pool

from induction import search

if __name__ == "__main__":
    with Pool(6) as pool:
        for name in sys.argv[1:]:
            with open(name) as fp:
                row = json.load(fp)
            keys = row["unknown"]
            proofs = {
                s: p for s, p in zip(keys, pool.imap(search, keys), strict=True) if p
            }
            row["induction"] = proofs
            row["unknown"] = [s for s in keys if s not in proofs]
            print(json.dumps(row), flush=True)
