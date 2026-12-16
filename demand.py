"""Synthesize implications about necessary normal forms and inductive descent.
The checker replays only the supplied paths. See note 16.
"""

from collections import deque

from algebra import free
from blc import encode, parse
from induction import apply, split
from refine import beta, bounded

# Head contractions, readback under a lambda, and a contraction in the operand.
HEAD, OPEN, ARG = -1, -2, -3
RIGID = -100
X = -1


# Atoms -2 through -10 are arbitrary arguments, never rigid.
def contract(t):
    h, xs = split(t)
    if type(h) == int or not xs:
        raise ValueError("no head contraction")
    return apply(beta(h[0], xs[0]), xs[1:])


def edge(t, code, f, n, fresh):
    """Codes >= 0 select a rigid argument, 0 being the first.
    Codes 10+i use implication i for an occurrence of X.
    """
    h, args = split(t)
    if code == HEAD:
        return contract(t)
    if code == OPEN and type(h) != int and not args:
        return beta(h[0], fresh)
    if code == ARG and args:
        return (t[0], contract(t[1]))
    if type(h) == int and h <= RIGID and 0 <= code < min(len(args), 10):
        return args[code]
    if (
        h == X
        and f is not None
        and 1 <= len(args) <= n + 1
        and 10 <= code < 10 + len(args)
    ):
        return (f, args[0]) if code == 10 else args[code - 10]
    raise ValueError("illegal inference")


def replay(t, path, f=None, n=0, available=(), start=-200):
    if len(path) > 96:
        raise ValueError("path length")
    for j, code in enumerate(path):
        if type(code) != int or (code >= 10 and code - 10 not in available):
            raise ValueError("missing hypothesis")
        t = edge(t, code, f, n, start - j)
        if not bounded(t):
            raise ValueError("oversize term")
    return t


def obligation(u, n):
    return apply(u, [-2 - j for j in range(n + 1)])


def expected(f, i):
    return (f, -2) if i == 0 else -2 - i


def validate(t, p):
    if p.get("rule") != "demand" or not free(t) <= {0}:
        return False
    f = parse(p["operator"])
    n = p["width"]
    if type(n) != int or not 0 <= n <= 8:
        return False
    indices = p["require"]
    if not indices or any(type(i) != int or not 0 <= i <= n for i in indices):
        return False
    if sorted(set(indices)) != indices:
        return False
    a = replay(beta(t, RIGID), p["start"])
    if type(a) != tuple or len(a) != 2 or a[0] != f:
        return False
    if OPEN not in p["advance"]:
        return False
    b = replay((f, X), p["advance"], f, n, indices)
    if type(b) != tuple or len(b) != 2 or b[0] != f:
        return False
    for u, paths, have in [(a[1], p["base"], ()), (b[1], p["closure"], indices)]:
        if len(paths) != len(indices):
            return False
        for i, path in zip(indices, paths):
            if replay(obligation(u, n), path, f, n, have, -1000) != expected(f, i):
                return False
    return True


def walk(root, f=None, n=0, fresh=-200, budget=100, depth=20, internal=True):
    todo = deque([(root, [])])
    seen = set()
    for _ in range(budget):
        if not todo:
            break
        t, path = todo.popleft()
        if not bounded(t):
            continue
        key = (t, OPEN in path)
        if key in seen:
            continue
        seen.add(key)
        yield t, path
        if len(path) >= depth:
            continue
        h, args = split(t)
        moves = []
        if type(h) != int:
            moves.append(HEAD if args else OPEN)
        elif h <= RIGID:
            moves.extend(range(min(10, len(args))))
        elif h == X and f is not None and 1 <= len(args) <= n + 1:
            moves.extend(range(10, 10 + len(args)))
        if internal and args:
            op, ys = split(args[-1])
            if type(op) != int and ys:
                moves.append(ARG)
        for move in moves:
            todo.append((edge(t, move, f, n, fresh - len(path)), path + [move]))


def imply(u, f, n, inductive):
    want = {expected(f, i): i for i in range(n + 1)}
    paths = {}
    for v, path in walk(obligation(u, n), f if inductive else None, n, -1000, 180, 28):
        if v in want:
            paths.setdefault(want[v], path)
            if len(paths) == n + 1:
                break
    return paths


def dependencies(path):
    return {c - 10 for c in path if c >= 10}


def discover(t, max_width=4):
    if not free(t) <= {0}:
        return
    for a, start in walk(beta(t, RIGID), budget=20, depth=12, internal=False):
        if type(a) != tuple or len(a) != 2:
            continue
        f, u = a
        if type(f) != tuple or len(f) != 1 or free(f):
            continue
        # First find a symbolic return, then infer exactly which facts its
        # proof uses by closing the dependency graph of the step derivation.
        for b, path in walk((f, X), f, max_width, budget=45, depth=16, internal=False):
            if OPEN not in path or type(b) != tuple or len(b) != 2 or b[0] != f:
                continue
            for n in range(max_width + 1):
                try:
                    replay((f, X), path, f, n, range(n + 1))
                except ValueError:
                    continue
                step = imply(b[1], f, n, True)
                need = dependencies(path)
                while need <= step.keys():
                    more = need.union(*(dependencies(step[i]) for i in need))
                    if more == need:
                        break
                    need = more
                if not need or not need <= step.keys():
                    continue
                base = imply(u, f, n, False)
                if not need <= base.keys():
                    continue
                ids = sorted(need)
                p = {
                    "rule": "demand",
                    "operator": encode(f),
                    "width": n,
                    "start": start,
                    "advance": path,
                    "require": ids,
                    "base": [base[i] for i in ids],
                    "closure": [step[i] for i in ids],
                }
                if not validate(t, p):
                    raise ValueError(p)
                return p
