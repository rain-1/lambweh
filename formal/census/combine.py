"""Use minimal-closure table proofs first, then fall back to a parity census."""

import argparse

from assemble import paths
from shard import source


def combine(n):
    known = set()
    with open(f"data/{n}.certs", "w") as out:
        with open(f"focused/{n}.tab") as quick:
            for line in quick:
                if not line.startswith("T "):
                    known.add(int(source(line), 2))
                out.write(line)
        out.write("Reset\n")
        print(n, "minimal", len(known))
        with open(f"full/{n}.certs") as full:
            for line in full:
                if not line.startswith("T "):
                    x = int(source(line), 2)
                    if x in known:
                        known.remove(x)
                        continue
                out.write(paths(line))
    if known:
        raise ValueError(f"unmatched table certificates: {len(known)}")


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("n", type=int)
    combine(p.parse_args().n)
