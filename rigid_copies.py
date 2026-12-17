"""Infer a normal-form multiplier from an adjacent pair of arguments. Note 57."""

import argparse
import hashlib
import os
import subprocess
import tempfile
from functools import cache
from pathlib import Path

from blc import parse
from indexed import trace
from nonerasing import nonerasing

# Codes for a rigid variable, the duplicator, and the two rigid placeholders.
X, F, K, Y = range(4)
DUPLICATOR = ((0, (0, ((1, (((2, (1, 0)),),)),))),)


def family(t):
    if nonerasing(t):
        for cut, u in trace(t, 8):
            if u == (DUPLICATOR, DUPLICATOR):
                return cut


def graph(code, limit):
    """Postorder of the full normalization dependencies, retaining edge multiplicity."""
    arena = [None] * 4

    @cache
    def make(tag, a, b=None):
        if tag not in ("H", "B", "@") or (tag == "@") != (b is not None):
            raise ValueError("bad constructor")
        if not all(0 <= i < len(arena) for i in (a, b) if i is not None):
            raise ValueError("bad child")
        if len(arena) >= 4 * limit:
            raise OverflowError
        arena.append((tag, a, b))
        return len(arena) - 1

    def expose(x):
        stack = []

        def take():
            return stack.pop() if stack else X

        for _ in range(limit):
            if x == F:
                x = take()
                stack.append(make("@", x, make("H", x)))
            elif x < 4:
                return x, tuple(stack)
            else:
                tag, u, v = arena[x]
                if tag == "@":
                    stack.append(v)
                elif tag == "H":
                    stack.append(make("B", take()))
                else:
                    stack.append(make("@", take(), take()))
                x = u
        raise OverflowError

    ids = [X, F, K, Y]
    for tag, *args in code:
        if not all(0 <= i < len(ids) for i in args):
            raise ValueError("bad pattern reference")
        ids.append(make(tag, *(ids[i] for i in args)))
    root = ids[-1]
    order, active = {}, {}
    todo = [(root, False)]
    while todo:
        u, finish = todo.pop()
        if finish:
            order[u] = active.pop(u)
        elif u not in order:
            if u in active or len(active) + len(order) >= limit:
                raise OverflowError
            head, children = active[u] = expose(u)
            todo.append((u, True))
            todo.extend((v, False) for v in children)
    make.cache_clear()
    return root, order


@cache
def statistics(code, limit=500000):
    # Push multiplicities from parents to children. Release a large integer
    # as soon as all its outgoing edges have been counted.
    root, order = graph(code, limit)
    heights, to_y = {}, {}
    for u, (head, children) in order.items():
        heights[u] = 1 + max((heights[v] for v in children), default=0)
        # The longest head path ending at Y, inclusive. Zero means absent.
        below = max((to_y[v] for v in children), default=0)
        to_y[u] = 1 + below if below or head == Y else 0
    depth, y_depth = heights[root], to_y[root]
    del heights, to_y
    weight = {root: 1}
    counts = [0] * 4
    for u in reversed(order):
        head, children = order[u]
        copies = weight.pop(u)
        counts[head] += copies
        for v in children:
            weight[v] = weight.get(v, 0) + copies
    return counts[X], counts[K], counts[Y], len(order), depth, y_depth


def multiplier(code, limit=500000):
    return statistics(code, limit)[:5]


def inspect(t, heads):
    cut = family(t)
    if cut is None:
        return
    if type(heads) != int or not 1 <= heads <= 100_000_000:
        raise ValueError("head budget")
    with tempfile.TemporaryDirectory() as tmp:
        exe = Path(tmp) / "copies"
        src = Path(__file__).with_suffix(".cc")
        subprocess.run([os.environ.get("CXX", "c++"), "-std=c++17", "-O3", src, "-o", exe],
                       check=True)
        lines = subprocess.check_output([exe], input=f"{heads}\n", text=True).splitlines()
    if not lines:
        return
    visited, steps, first, arity, child, hits, before, cover, skipped, *samples = map(
        int, lines[0].split()
    )
    code = tuple((tag, *map(int, args)) for tag, *args in (s.split() for s in lines[1:]))
    return dict(heads=visited, path_beta=cut + steps, first=first, arity=arity,
                child=child, matches=hits, before_beta=before, coverage=cover,
                bypassed=skipped, hits_at_bypass=samples), code


def bound(t, heads):
    result = inspect(t, heads)
    if not result:
        return
    stats, code = result
    try:
        plain, fixed, copies, goals, depth = multiplier(code)
    except OverflowError:
        return
    if not copies:
        return
    gain = (copies + 1).bit_length() - 1
    return dict(stats, goals=goals, depth=depth, fixed_equals_copies=fixed == copies,
                plain_bits=plain.bit_length(), copy_bits=copies.bit_length(),
                copy_sha256=hashlib.sha256(format(copies, "x").encode()).hexdigest(),
                size_exponent=stats["matches"] * gain,
                beta_exponent=stats["before_beta"] * gain)


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("bits")
    cli.add_argument("--heads", type=int, default=10000)
    args = cli.parse_args()
    print("if normalizing", bound(parse(args.bits), args.heads))
