"""Bounded search for lambda-I witnesses, with a trace for nonerasing.validate."""

from induction import apply, split
from nonerasing import app, lam, nonerasing, small, witness
from refine import beta


class Found(Exception):
    pass


class Limit(Exception):
    pass


def search(t, steps=120, visits=8000):
    trace = []

    def check(u, path):
        nonlocal visits
        visits -= 1
        if visits < 0:
            raise Limit
        info = witness(u)
        if info:
            raise Found(dict(info, rule="nonerasing", beta=trace, site=path))

    def reduce(h, args, path, count):
        for _ in range(count):
            if len(trace) >= steps:
                raise Limit
            trace.append(path + "0" * (len(args) - 1))
            h = beta(h[0], args.pop(0))
            if not small(h):
                raise Limit
        return apply(h, args)

    def inner(u, path):
        # Keep combinators intact until they have all their arguments.
        check(u, path)
        if not app(u):
            return u
        left = inner(u[0], path + "0")
        right = inner(u[1], path + "1")
        u = left, right
        check(u, path)
        h, args = split(u)
        body, k = h, 0
        while lam(body):
            body, k = body[0], k + 1
        if k and len(args) >= k:
            return inner(reduce(h, args, path, k), path)
        return u

    def explore(u, path):
        u = inner(u, path)
        if lam(u):
            explore(u[0], path + "0")
        elif app(u):
            h, args = split(u)
            if lam(h):
                explore(reduce(h, args, path, len(args)), path)
            else:
                for i, x in enumerate(reversed(args)):
                    explore(x, path + "0" * i + "1")

    try:
        if nonerasing(t):
            explore(t, "")
    except Found as match:
        return match.args[0]
    except (Limit, RecursionError):
        pass
