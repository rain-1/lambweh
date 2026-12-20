"""Recognize powers of variables, compress them and check all finite expansions."""

from itertools import islice, product

import flow
import learn_flow
from algebra import free


def power(t):
    x = t[0]
    h = 0
    while type(t) != int and len(t) == 2 and t[0] == x:
        h += 1
        t = t[1]
    return x, h, t


def powers(t):
    """Preorder lengths of maximal iterates x^h u occurring at least twice."""
    if type(t) is int:
        return
    if len(t) == 2 and type(t[0]) is int:
        _, h, t = power(t)
        if h >= 2:
            yield h
        yield from powers(t)
    else:
        for u in t:
            yield from powers(u)


def compress(t, lengths):
    """Each jump replaces a right operand by its parent with no binder change."""
    choices = iter(lengths)
    jumps = {}
    pos = 0

    def visit(t):
        nonlocal pos
        i = pos
        pos += 1
        if type(t) is int:
            return t
        if len(t) == 2 and type(t[0]) is int:
            x, h, t = power(t)
            if h >= 2:
                r = next(choices, None)
                if type(r) != int or not 1 <= r <= h:
                    raise ValueError("invalid lower bound")
                h = r
                jumps[i + 2] = i
            # The first application is counted already. Each pair is app, var.
            pos += 2 * h - 1
            u = visit(t)
            for _ in range(h):
                u = x, u
            return u
        return tuple(map(visit, t))

    core = visit(t)
    if list(choices):
        raise ValueError("extra exponent")
    return core, jumps


def prove(t, lengths, k, policy=None):
    if free(t) or type(k) != int or not 0 <= k <= 4:
        raise ValueError("closed goal and bounded history required")
    core, jumps = compress(t, lengths)
    if not jumps:
        return
    if policy is None:
        p = flow._saturate(core, k, 60000, 0, None, pump=jumps)
    else:
        a, l, m = policy.get("app"), policy.get("lam"), policy.get("mode")
        if type(m) != int or m not in (0, 1) or not learn_flow.valid_table(a, l):
            raise ValueError("invalid allocation policy")
        p, _, _ = learn_flow.run(core, False, (a, l), k, m, 60000, pump=jumps)
    if p:
        return dict(p, rule="pump_flow", lengths=list(lengths))


def generalize(t, p):
    """Reuse a learned head policy on all expansions of the observed powers."""
    if p.get("rule") != "learn_flow" or not learn_flow.validate(t, p):
        raise ValueError("expected a replayable learned head proof")
    return prove(t, list(powers(t)), p["k"], p)


def search(t):
    hs = list(powers(t))
    if not hs:
        return
    for lengths in islice(product(*(range(1, min(4, h) + 1) for h in hs)), 32):
        for k in range(4):
            if p := prove(t, lengths, k):
                return p


def validate(t, p):
    try:
        policy = p if "app" in p else None
        return (
            type(p.get("lengths")) == list
            and prove(t, p["lengths"], p.get("k"), policy) == p
        )
    except ValueError:
        return False


if __name__ == "__main__":
    import json
    import sys

    from blc import parse

    print(json.dumps(search(parse(sys.argv[1]))))
