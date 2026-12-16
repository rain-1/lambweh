"""Cache exact weak-head results for closed arguments, including full costs."""

import json
import sys

from blc import parse, subst
from refine import bounded


def evaluate(t):
    cache = {}

    def ev(t):
        if len(t) == 1:
            return t, 0
        if not bounded(t) or len(cache) > 20000:
            raise RecursionError
        if t in cache:
            return cache[t]
        f, n = ev(t[0])
        y, m = ev(subst(f[0], t[1]))
        cache[t] = (y, n + 1 + m)
        return cache[t]

    try:
        _v, n = ev(t)
        return n, len(cache)
    except RecursionError:
        return None


if __name__ == "__main__":
    with open(sys.argv[1]) as source:
        rows = list(map(json.loads, source))
    for r in rows:
        for s in r["unknown"]:
            print(s, evaluate(parse(s)))
