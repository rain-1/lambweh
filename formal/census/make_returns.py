"""Generate candidate upper bounds for the three nonerasing 45-bit calls."""
from collections import defaultdict
from pathlib import Path
import sys
import blc
import return_bounds as m

sys.setrecursionlimit(30000)


def exact():
    values = {(): 1, (1,): 2}
    calls = {}
    specs = defaultdict(set)

    class Loop(Exception):
        pass

    def add(*key):
        i = values.setdefault(key, len(values) + 1)
        specs[i].add(key)
        return i

    def call(i, j):
        if (i, j) in calls:
            r = calls[i, j]
            if not r:
                raise Loop
            return r
        calls[i, j] = 0
        if i == 1:
            r = 1 if j == 1 else call(1, call(j, 1))
        elif i == 2:
            r = call(j, call(j, add(2, j)))
        else:
            (v,) = specs[i]
            if v[0] == 2:
                r = add(3, v[1], j)
            elif v[0] == 3:
                r = call(v[1], add(4, v[2], j))
            else:
                r = call(v[1], call(j, v[2]))
        calls[i, j] = r
        return r

    try:
        call(1, call(2, 2))
    except Loop:
        return specs, {ij: [r] if r else [] for ij, r in calls.items()}
    raise AssertionError("no loop")


def abstract(bits, depth):
    p = m.lift(blc.parse(bits))
    addresses, calls = m.discover(p, depth, 80000)
    m.verify(p, depth, addresses, calls)
    print("depth", depth, "tags", len(addresses), "empty", sum(not s for s in calls.values()),
          "multiple", sum(len(s) > 1 for s in calls.values()))
    ids = {(): 1, (-4,): 2}

    def index(a):
        return ids.setdefault(a, len(ids) + 1)

    specs = defaultdict(set)
    for a, vs in addresses.items():
        for f, *xs in vs:
            if f == -3 and xs:
                op = len(xs) + 1
            elif f == -2 and len(xs) == 2:
                op = 4
            else:
                continue
            specs[index(a)].add((op, *map(index, xs)))
    return specs, {(index(i), index(j)): sorted(map(index, rs))
                   for (i, j), rs in calls.items()}


def emit(name, specs, calls):
    lines = []
    for i, vs in specs.items():
        for op, *xy in sorted(vs):
            lines.append([i, op, *xy, *([0] * (2 - len(xy)))])
    for (i, j), r in sorted(calls.items()):
        lines.append([0, i, j, *r])
    print(name, len(lines), len(calls), calls[2, 2], [calls[1, r] for r in calls[2, 2]])
    Path(name + ".txt").write_text("".join(
        " ".join(map(str, line)) + "\n" for line in lines))


if __name__ == "__main__":
    emit("concrete", *exact())
    emit("abstract", *abstract("010001101000011001100000011110000111100111010", 3))
    emit("fan", *abstract("010001101000010110000001111000011110011101010", 6))
