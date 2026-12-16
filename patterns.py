"""Prove divergence by replaying a head trace with erased subtrees."""

import json
import sys
from multiprocessing import Pool

from blc import encode, parse
from induction import X, trace
from refine import beta, forced, prove


def join(t, u):
    if t == u:
        return t
    if type(t) != tuple or type(u) != tuple or len(t) != len(u):
        return X
    return tuple(join(a, b) for a, b in zip(t, u))


def shrink(t):
    if isinstance(t, int):
        return t
    t = tuple(map(shrink, t))
    if len(t) == 2 and type(t[0]) == tuple and len(t[0]) == 1:
        v = beta(t[0][0], t[1])
        if len(encode(v)) < len(encode(t)):
            return v
    return t


def replay(t, n, j):
    for i, u in enumerate(trace(t, n + 1)):
        if i == n:
            return next((v for k, v in enumerate([u, *forced(u)]) if k == j), None)


def widen(t, n, j, u):
    p = t
    for _ in range(10):
        q = join(p, u)
        if q == p:
            return p
        if q == X or len(q) != 2:
            return
        p = q
        u = replay(p, n, j)
        if u is None:
            return


def discover(t):
    states = list(trace(t, 22))
    for end, u in enumerate(states):
        for j, v in enumerate([u, *forced(u)]):
            if len(v) != 2:
                continue
            for i in range(max(0, end - 10), min(end, 9)):
                p = widen(states[i], end - i, j, v)
                if p is not None:
                    return {
                        "rule": "pattern",
                        "initial": i,
                        "period": end - i,
                        "forced": j,
                        "pattern": p,
                    }


def check(bits):
    t = parse(bits)
    for _ in range(5):
        v = shrink(t)
        if v == t:
            break
        t = v
    if encode(t) != bits:
        p = prove(encode(t))
        if p.status != "unknown":
            return {"rule": "reuse", "target": encode(t), "method": p.status}
    r = discover(t)
    if r:
        return dict(r, target=encode(t))


if __name__ == "__main__":
    with Pool(6) as pool:
        for name in sys.argv[1:]:
            with open(name) as source:
                row = json.load(source)
            keys = row["unknown"]
            row["patterns"] = {
                s: r
                for s, r in zip(keys, pool.imap(check, keys, chunksize=4), strict=True)
                if r
            }
            row["unknown"] = [s for s in keys if s not in row["patterns"]]
            print(json.dumps(row), flush=True)
