"""Make BN witnesses for small step counts with large intermediate reducts."""
import sys

import blc
import suspensions as su


def trace(bits, limit=2000):
    t = blc.parse(bits)
    paths = []
    for _ in range(limit + 1):
        for p, _, u in su.nodes(t):
            if len(u) == 2 and isinstance(u[0], tuple) and len(u[0]) == 1:
                paths.append("r" + "".join(map(str, p)))
                t = su.replace(t, p, su.beta(u[0][0], u[1]))
                break
        else:
            return paths
    raise ValueError(f"{bits} needs more than {limit} steps")


if __name__ == "__main__":
    for raw in sys.stdin:
        bits = raw.strip()
        steps = trace(bits)
        print("BN", bits, "-", *steps)
        print(bits, len(steps), file=sys.stderr)
