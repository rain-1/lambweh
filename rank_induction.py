"""Synthesize a rank recurrence for a neutral context iterated by Church powers."""

import argparse
from functools import cache

from blc import encode, parse, subst
from compressed_rank import free
from intersections import lam
from rank_transfer import simple
from refine import bounded


def spine(t):
    tail = []
    while type(t) is tuple and len(t) == 2:
        t, a = t
        tail.append(a)
    return t, tail[::-1]


@cache
def numeral(t):
    if not lam(t) or not lam(t[0]):
        return None
    t, n = t[0][0], 0
    while type(t) is tuple and len(t) == 2 and t[0] == 1:
        t, n = t[1], n + 1
    return n if n and t == 0 else None


def layer(t, parameter):
    """Infer a context whose output rank is exactly two above its input."""
    depth = 0
    while lam(t):
        t = t[0]
        depth += 1
    h, args = spine(t)
    hole = depth - 1 if parameter else -1
    if type(h) is not int or h == hole or h not in args:
        return None
    if parameter and hole not in args:
        return None
    if not all(type(a) is int or simple(a) for a in args):
        return None
    return {"lambdas": depth, "head": h, "arguments": [encode(a) for a in args]}


def head_debt(t, steps):
    """Replay precisely the prefix, then read the ceiling of its next operator."""
    stack, env, d = [], (), 0
    while True:
        if type(t) is int:
            t, env, cap = env[t]
            d = max(d, cap)
        elif len(t) == 2:
            stack.append((t[1], env, d))
            t, d = t[0], 0
        elif not steps:
            return d
        else:
            a, r, post = stack.pop()
            t, env = t[0], ((a, r, d + 1),) + env
            d = max(d, post)
            steps -= 1


def power(values, max_bits=2048):
    """Leave a symbolic expression when the integer itself is too long."""
    n = values[0]
    for base in values[1:]:
        if base == 1:
            n = 1
        elif n is None or n > max_bits:
            n = None
        else:
            n = base**n
            if n.bit_length() > max_bits:
                n = None
    return n


def learn(bits, limit=20):
    source = parse(bits)
    while lam(source) and not free(source[0]):
        source = source[0]
    t = source
    groups = []
    for _ in range(limit + 1):
        f, args = spine(t)
        if len(args) >= 2 and numeral(f):
            powers = list(map(numeral, [f] + args[:-2]))
            if all(powers):
                step = layer(args[-2], True)
                base = layer(args[-1], False)
                if step and base:
                    debt = head_debt(source, sum(groups))
                    n = power(powers)
                    r = None if n is None else 2 * n + 2 + len(powers)
                    return {
                        "input": bits,
                        "groups": groups,
                        "debt": debt,
                        "powers": powers,
                        "step": step,
                        "seed": base,
                        "iterations": n,
                        "lower": None if r is None else r + debt,
                        "upper": None if r is None else r + len(groups),
                    }
        # Contract only lambdas in this original prefix. A lambda introduced
        # by a substitution starts a new group. No erased operand is allowed.
        g = f
        take = 0
        while take < len(args) and lam(g):
            if 0 not in free(g[0]):
                return None
            g = g[0]
            take += 1
        if not take:
            return None
        groups.append(take)
        for a in args[:take]:
            f = subst(f[0], a)
            if not bounded(f):
                return None
        t = f
        for a in args[take:]:
            t = t, a
        if not bounded(t):
            return None


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("bits")
    print(learn(cli.parse_args().bits))
