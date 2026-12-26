"""Generate candidate call triples for note 100. Lean checks the local equations."""
from functools import cache
from pathlib import Path
import sys

sys.setrecursionlimit(100000)
values = [(0, 0), (1, 0)]
live = set()
calls = {}


@cache
def tag(op, x):
    values.append((op, x))
    return len(values) - 1


def call(i, j):
    if i == 0 or (i, j) in live:
        return 0
    if (i, j) not in calls:
        live.add((i, j))
        op, x = values[i]
        if op == 1:
            r = call(j, tag(2, j))
        elif op == 2:
            k = tag(3, j)
            r = call(call(x, call(x, call(x, k))), k)
        else:
            assert op == 3
            r = x
        calls[i, j] = r
        live.remove((i, j))
    return calls[i, j]


if __name__ == "__main__":
    assert call(1, 1) == 0
    print(len(values), len(calls))

    def record(i, j, r):
        op, x = values[i]
        a = u = v = w = 0
        if op == 1:
            a = tag(2, j)
        if op == 2:
            a = tag(3, j)
            u = call(x, a)
            v = call(x, u)
            w = call(x, v)
        return " ".join(map(str, (i, j, r, a, u, v, w))) + "\n"

    Path("bottom.txt").write_text("".join(
        record(i, j, r) for (i, j), r in sorted(calls.items())))
    Path("values.txt").write_text("".join(
        f"{op} {x}\n" for op, x in values))
