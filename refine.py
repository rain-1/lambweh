"""Additional divergence proofs for inconclusive direct runs."""

from collections import Counter

from blc import Result, parse, subst


def lift(t, amount, cutoff=0):
    if isinstance(t, int):
        return t + amount if t >= cutoff else t
    return tuple(lift(x, amount, cutoff + (len(t) == 1)) for x in t)


def beta(t, arg, d=0):
    if isinstance(t, int):
        return lift(arg, d) if t == d else t - (t > d)
    return tuple(beta(x, arg, d + (len(t) == 1)) for x in t)


def simplify(t):
    # One bottom-up pass. Never recursively simplify a newly created redex.
    if isinstance(t, int):
        return t
    if len(t) == 1:
        return (simplify(t[0]),)
    f, x = map(simplify, t)
    if type(f) is tuple and len(f) == 1:
        result = beta(f[0], x)
        if not bounded(result):
            raise RecursionError("simplification budget exhausted")
        return result
    return f, x


def productive(t):
    # All free indices stand for productive closed terms. Applications
    # preserve productivity. A lambda must expose at least one application
    # of productive terms before any arbitrary trailing arguments.
    if isinstance(t, int):
        return True
    if len(t) == 2:
        return all(map(productive, t))
    body = t[0]
    while type(body) is tuple and len(body) == 2:
        left, right = body
        if type(left) is not tuple or len(left) != 2:
            return productive(left) and productive(right)
        body = left
    return False


def bounded(t):
    todo = [t]
    for _ in range(1000):
        if not todo:
            return True
        x = todo.pop()
        if type(x) is tuple:
            todo.extend(x)
    return False


def forced(t):
    # Any prefix of the spine must reach WHNF. For a function whose
    # body starts with its parameter, the first argument must too.
    while type(t) is tuple and len(t) == 2:
        f, x = t
        if type(f) is tuple and len(f) == 1:
            body = f[0]
            while type(body) is tuple and len(body) == 2:
                body = body[0]
            if body == 0:
                yield x
                yield from forced(x)
        t = f
        yield t


def demand(bits):
    # A branch carries the terms for which we have spent a head step.
    def visit(t, path, depth):
        nonlocal fuel
        fuel -= 1
        if fuel < 0 or depth > 16 or not bounded(t) or len(t) == 1:
            return False
        if t in path:
            return True
        if any(x in path for x in forced(t)):
            return True
        stack = []
        head = t
        while len(head) == 2:
            stack.append(head[1])
            head = head[0]
        u = subst(head[0], stack.pop())
        for arg in reversed(stack):
            u = (u, arg)
        if not bounded(u):
            return False
        extended = path | {t}
        if u in extended or any(x in extended for x in forced(u)):
            return True
        if len(u) == 2:
            f, x = u
            if len(x) == 2:
                a, b = x
                for _ in range(2):
                    b = simplify(b)
                    if not bounded(b):
                        break
                    if (a, b) in extended and (a, b) in forced((f, (a, b))):
                        return True
            for _ in range(2):
                y = simplify(x)
                if not bounded(y) or y == x:
                    break
                x = y
                if x in extended and x in forced((f, x)):
                    return True
        for x in forced(u):
            if len(x) == 2 and visit(x, extended, depth + 1):
                return True
        return visit(u, extended, depth + 1)

    fuel = 80
    try:
        return visit(parse(bits), set(), 0)
    except RecursionError:
        return False


def prove(bits, limit=32):
    t = parse(bits)
    stack = []
    seen = {}
    try:
        for i in range(limit + 1):
            while len(t) == 2:
                stack.append(t[1])
                t = t[0]
            if not stack or not bounded((t, *stack)):
                break
            if productive(t) and productive(stack[-1]):
                return Result("duplicate", i)
            args = tuple(reversed(stack))
            for old, j in seen.get(t, ()):
                if args[: len(old)] == old:
                    return Result("simplified", i, j, len(args) - len(old))
            seen.setdefault(t, []).append((args, i))
            if i == limit:
                break
            t = subst(t[0], stack.pop())
            if not bounded(t):
                break
            t = simplify(t)
            stack = list(map(simplify, stack))
    except RecursionError:
        pass
    return Result("demand" if demand(bits) else "unknown", i)


def classify(bits):
    return prove(bits).status


def refine(row, classify_many=map):
    if "refinement" in row:
        raise ValueError("expected raw census data")
    stats = Counter()
    remaining = []
    for bits, status in zip(
        row["unknown"], classify_many(classify, row["unknown"]), strict=True
    ):
        stats[status] += 1
        if status == "unknown":
            remaining.append(bits)
    return dict(row, refinement=dict(stats), unknown=remaining)


if __name__ == "__main__":
    import argparse
    import json
    from multiprocessing import Pool

    p = argparse.ArgumentParser()
    p.add_argument("files", nargs="*")
    p.add_argument("--workers", type=int, default=1)
    p.add_argument("--term")
    a = p.parse_args()
    if a.term:
        from blc import run

        result = run(parse(a.term))
        print(result)
        if result.status not in ("halt", "loop", "pump"):
            print("Additional proof:", prove(a.term).status)
    if a.files:
        with Pool(a.workers) as pool:
            for name in a.files:
                with open(name) as source:
                    print(json.dumps(refine(json.load(source), pool.map)))
