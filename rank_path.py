"""Learn a necessary intersection rank from selected head paths (note 157)."""

import argparse
import json
from functools import cache

from blc import parse
from compressed_rank import free
from graph_profile import HOLDOUT


@cache
def nonlinear(t):
    """Mark closed duplicating lambdas. Used only for child selection."""
    if type(t) is int:
        return False
    if len(t) == 1 and not free(t):

        def uses(u, depth=0):
            if type(u) is int:
                return int(u == depth)
            return sum(uses(x, depth + (len(u) == 1)) for x in u)

        if uses(t[0]) > 1:
            return True
    return any(map(nonlinear, t))


def marked(c):
    t, env = c
    return nonlinear(t) or any(env[i][2] for i in free(t))


def rigid(c):
    """Follow aliases to a bare variable, without opening further lambdas."""
    t, env = c
    while type(t) is int:
        _, ptr, _, name = env[t]
        if ptr is None:
            return name
        t, env = ptr


def expose(c, debt, outer, fuel):
    """A rank-independent traversal. Cost is the number of machine transitions."""
    stack = []
    opened = []
    beta = 0
    for work in range(1, fuel + 1):
        t, env = c
        if type(t) is int:
            cap, c, _, name = env[t]
            debt = max(cap, debt)
            if c is None:
                args = []
                for x, after in reversed(stack):
                    args.append((x, debt + 1))
                    debt = max(debt, after)
                return opened, name, args, work, beta
        elif len(t) == 2:
            stack.append(((t[1], env), debt))
            c, debt = (t[0], env), 0
        else:
            if stack:
                a, post = stack.pop()
                beta += 1
                entry = debt + 1, a, marked(a), None
                debt = max(debt, post)
            else:
                opened.append(debt)
                entry = debt + 1, None, False, outer + len(opened)
            c = t[0], (entry,) + env


def choose(args, policy):
    start = min(policy.get(len(args), len(args)), len(args))
    for j in range(start, 0, -1):
        if marked(args[j - 1][0]):
            return j
    return start


def discover(bits, policy, heads=1000, fuel=4000000, first=None):
    """Find a strongest detected obstruction. Paths use 1-based child indices."""
    c, debt = (parse(bits), ()), 0
    cost = beta = 0
    debts = [None]
    origins = {}
    path = []
    best = previous = None
    for i in range(heads):
        v = first if not i and first else expose(c, debt, len(debts) - 1, fuel - cost)
        if not v:
            break
        opened, name, args, work, steps = v
        cost += work
        beta += steps
        if previous:
            for j in range(len(opened)):
                origins[len(debts) + j] = previous, j + 1, i - 1
        debts.extend(opened)
        for slot, (operand, _) in enumerate(args, 1):
            y = rigid(operand)
            if name == y:
                key, pos, calls = (name, None), None, []
            elif (
                name in origins and y in origins and origins[name][:2] == origins[y][:2]
            ):
                key, pos, a = origins[name]
                calls = [a, origins[y][2]]
            else:
                continue
            bound = debts[key[0]] + 1
            if best and best["excluded"] >= bound:
                continue
            best = {
                "input": bits,
                "excluded": bound,
                "path": i,
                "calls": calls,
                "owner": key[0],
                "slot": key[1],
                "binder": pos,
                "operator": name,
                "argument": y,
                "operand": slot,
                "beta": beta,
                "work": cost,
            }
        if not args:
            break
        child = choose(args, policy)
        path.append(child)
        previous = name, child
        c, debt = args[child - 1]
    if best:
        best["path"] = path[: best["path"]]
    return best


def learn44():
    # Share the first head. The policy changes only the preferred child at arity eight.
    first = expose((parse(HOLDOUT), ()), 0, 0, 4000000)
    return [discover(HOLDOUT, {8: j}, first=first) for j in (5, 4)]


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("bits", nargs="?")
    cli.add_argument("--fuel", type=int, default=4000000)
    cli.add_argument("--heads", type=int, default=1000)
    args = cli.parse_args()
    proofs = (
        learn44() if not args.bits else [discover(args.bits, {}, args.heads, args.fuel)]
    )
    print(json.dumps(proofs, separators=(",", ":")))
