"""Closed binary lambda calculus. int = zero-based index, (body,) = lambda,
(f, a) = application. Evaluation is weak head call-by-name."""

from collections import Counter
from functools import cache
from typing import NamedTuple


def parse(bits):
    def read(i, k):
        if bits[i] == "1":
            j = bits.index("0", i)
            if j - i > k:
                raise ValueError("free variable")
            return j - i - 1, j + 1
        left, pos = read(i + 2, k + (bits[i + 1] == "0"))
        if bits[i + 1] == "0":
            return (left,), pos
        y, j_end = read(pos, k)
        return (left, y), j_end

    if set(bits) - set("01"):
        raise ValueError("non-binary digit")
    try:
        term, end = read(0, 0)
    except IndexError:
        raise ValueError("truncated term") from None
    if end != len(bits):
        raise ValueError("trailing bits")
    return term


def encode(t):
    if isinstance(t, int):
        return "1" * (t + 1) + "0"
    return ("00" if len(t) == 1 else "01") + "".join(map(encode, t))


def subst(t, arg, index=0):
    # At a closed head redex arg is closed, so lifting it is unnecessary.
    if isinstance(t, int):
        return arg if t == index else t - (t > index)
    if len(t) == 1:
        return (subst(t[0], arg, index + 1),)
    return subst(t[0], arg, index), subst(t[1], arg, index)


class Result(NamedTuple):
    status: str
    steps: int
    start: int = -1
    growth: int = 0


def run(t, limit=128, nodes=20000, *, allow_growth=True):
    stack = []
    seen = {}
    try:
        for step in range(limit + 1):
            while len(t) == 2:
                stack.append(t[1])
                t = t[0]
            if not stack:
                return Result("halt", step)
            if step >= 4:
                pending = [t, *stack]
                for _ in range(nodes):
                    if not pending:
                        break
                    x = pending.pop()
                    if type(x) is tuple:
                        pending.extend(x)
                if pending:
                    return Result("size", step)
            args = tuple(reversed(stack))
            for old, start in seen.get(t, ()):
                if args[: len(old)] == old and (allow_growth or len(args) == len(old)):
                    growth = len(args) - len(old)
                    return Result("pump" if growth else "loop", step, start, growth)
            seen.setdefault(t, []).append((args, step))
            if step == limit:
                return Result("limit", step)
            t = subst(t[0], stack.pop())
    except RecursionError:
        return Result("recursion", step)


def generate(mode, n, k=0):
    if mode == "depth":
        yield from range(k)
        if n == 0:
            return
        sub = n - 1
        pairs = [(sub, sub)]
    else:
        if n < 2:
            return
        if n <= k + 1:
            yield n - 2
        sub = n - 2
        pairs = ((i, sub - i) for i in range(2, sub - 1))
    for x in small(mode, sub, k + 1):
        yield (x,)
    for a, b in pairs:
        for x in small(mode, a, k):
            for y in small(mode, b, k):
                yield x, y


@cache
def small(mode, n, k):
    return tuple(generate(mode, n, k))


@cache
def count(mode, n, k=0):
    if mode == "depth":
        return (
            k if n == 0 else k + count(mode, n - 1, k + 1) + count(mode, n - 1, k) ** 2
        )
    if n < 2:
        return 0
    return (
        int(n <= k + 1)
        + count(mode, n - 2, k + 1)
        + sum(count(mode, i, k) * count(mode, n - 2 - i, k) for i in range(2, n - 3))
    )


def batch(job):
    mode, n, i, j, limit = job
    if mode == "depth" and n:
        if i < 0:
            terms = ((x,) for x in small(mode, n - 1, 1))
        else:
            pool = small(mode, n - 1, 0)
            terms = ((x, y) for x in pool[i:j] for y in pool)
    else:
        terms = generate(mode, n)
    stats = Counter()
    records = {}
    unknown = []
    for term in terms:
        r = run(term, limit)
        stats[r.status] += 1
        if r.status not in ("halt", "loop", "pump"):
            unknown.append(encode(term))
        elif r.status not in records or r.steps > records[r.status][0]:
            records[r.status] = (r.steps, encode(term))
    return stats, records, unknown


def census(mode, n, limit, workers):
    from multiprocessing import Pool

    jobs = [(mode, n, -1, 0, limit)]
    if mode == "depth" and n:
        jobs += [(mode, n, i, i + 32, limit) for i in range(0, count(mode, n - 1), 32)]
    total = Counter()
    best = {}
    unresolved = []
    with Pool(workers) as pool:
        for stats, records, unknown in pool.imap(batch, jobs):
            total.update(stats)
            unresolved.extend(unknown)
            for key, value in records.items():
                if key not in best or value[0] > best[key][0]:
                    best[key] = value
    assert sum(total.values()) == count(mode, n)
    return {
        "mode": mode,
        "n": n,
        "limit": limit,
        "total": sum(total.values()),
        "counts": dict(total),
        "longest": best,
        "unknown": unresolved,
    }


if __name__ == "__main__":
    import argparse
    import json

    p = argparse.ArgumentParser()
    p.add_argument("mode", choices=["run", "bits", "depth", "count"])
    p.add_argument("value")
    p.add_argument("--limit", type=int, default=128)
    p.add_argument("--workers", type=int, default=1)
    a = p.parse_args()
    if a.mode != "run" and int(a.value) < 0:
        p.error("negative size")
    if a.limit < 0:
        p.error("negative limit")
    if a.mode == "run":
        print(run(parse(a.value), a.limit))
    elif a.mode == "count":
        print(count("depth", int(a.value)))
    else:
        print(json.dumps(census(a.mode, int(a.value), a.limit, a.workers)))
