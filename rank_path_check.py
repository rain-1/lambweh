"""Replay a finite obstruction to a top-free rank bound. No path search."""

import json
from pathlib import Path

from blc import parse
from intersection_check import require


def lower(h):
    return h - 1 if h > 2 else 0


def verify(p):
    """Propagate actual rank ceilings, keeping binder names and pending slots."""
    k = p["excluded"]
    require(type(k) is int and k >= 0)
    k = 0 if k == 1 else k
    t, env, cap = parse(p["input"]), (), k
    names = [None]
    stack = []
    route = p["path"]
    calls = p["calls"]
    require(
        len(calls) in (0, 2)
        and all(type(i) is int and 0 <= i < len(route) for i in calls)
    )
    offsets = []
    beta = work = 0
    for i in range(len(route) + 1):
        ind = len(names)
        while True:
            work += 1
            require(work <= p["work"])
            if type(t) is int:
                val, h = env[t]
                cap = min(cap, h)
                if type(val) is int:
                    break
                t, env = val
            elif len(t) == 2:
                stack.append((t[1], env, cap))
                t, cap = t[0], k
            else:
                h = lower(cap)
                if stack:
                    u, r, bound = stack.pop()
                    entry = (u, r), h
                    beta += 1
                    cap = min(cap, bound)
                else:
                    entry = len(names), h
                    names.append(cap)
                t, env = t[0], (entry,) + env
        offsets.append((ind, len(names)))
        if i == len(route):
            break
        pos = route[i]
        require(type(pos) is int and 1 <= pos <= len(stack))
        if i in calls:
            require(val == p["owner"] and names[val] == 0 and pos == p["slot"])
        for _ in range(pos - 1):
            cap = min(cap, stack.pop()[2])
        t, env, _ = stack.pop()
        cap = lower(cap)
        stack.clear()

    # Each call reveals the same binder position of the same simple domain.
    require(val == p["operator"] and beta == p["beta"] and work == p["work"])
    if not calls:
        require(p["operator"] == p["argument"] == p["owner"] and names[val] == 0)
    for idx, target in zip(calls, (p["operator"], p["argument"])):
        start, stop = offsets[idx + 1]
        require(start <= target < stop and target == start + p["binder"] - 1)
    require(1 <= p["operand"] <= len(stack))
    t, env, _ = stack[-p["operand"]]
    while type(t) is int:
        v, _ = env[t]
        if type(v) is int:
            require(v == p["argument"])
            return p["excluded"] + 1
        t, env = v
    raise ValueError("the operand is not a bare alias")


if __name__ == "__main__":
    for p in json.loads(Path("results/parameterized/forks.json").read_text()):
        print(p["input"], "minimum rank at least", verify(p))
