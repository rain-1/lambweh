"""Search for divergence arguments with a universally quantified closed hole."""

from blc import encode, parse, subst
from refine import beta, bounded, forced

X = -1


def fill(t, x):
    if isinstance(t, int):
        return x if t == X else t
    return tuple(fill(u, x) for u in t)


def split(t):
    args = []
    while isinstance(t, tuple) and len(t) == 2:
        args.append(t[1])
        t = t[0]
    return t, args[::-1]


def apply(t, args):
    for x in args:
        t = (t, x)
    return t


def trace(t, n=12):
    # Stop if evaluation would inspect the unknown head.
    for _ in range(n):
        if not bounded(t):
            return
        yield t
        h, args = split(t)
        if not args or h == X:
            return
        t = apply(subst(h[0], args[0]), args[1:])


def matches(pattern, t, bindings):
    if pattern == X:
        bindings.append(t)
        return True
    if type(pattern) != type(t):
        return False
    if isinstance(t, int):
        return pattern == t
    return len(pattern) == len(t) and all(
        matches(a, b, bindings) for a, b in zip(pattern, t)
    )


def instance(pattern, t):
    bindings = []
    return (
        matches(pattern, t, bindings)
        and bindings
        and all(x == bindings[0] for x in bindings)
    )


def templates(t):
    h, args = split(t)
    for a in set(args):
        yield apply(h, [X if b == a else b for b in args])


def symbolic(t):
    for pattern in templates(t):
        for steps, u in enumerate(trace(pattern)):
            if steps and (
                instance(pattern, u) or any(instance(pattern, v) for v in forced(u))
            ):
                return {"rule": "symbolic", "period": steps}


def peel(t):
    # Seek F x ->+ P(x) C(x), P(a) ->* F, P(C(x)) ->* P(x).
    # Consequently F (C^n a) ->+ F (C^(n+1) a) for every n.
    f, args = split(t)
    if len(args) != 1:
        return
    a = args[0]
    for steps, u in enumerate(trace((f, X))):
        if not steps or type(u) != tuple or len(u) != 2:
            continue
        p, c = u
        if fill(p, a) == p or fill(c, a) == c:
            continue
        base = list(trace(fill(p, a)))
        induction = list(trace(fill(p, c)))
        if f in base and p in induction:
            return {
                "rule": "peel",
                "outer": steps,
                "base": base.index(f),
                "peel": induction.index(p),
            }


def contractions(t):
    if isinstance(t, int):
        return
    if len(t) == 2 and type(t[0]) is tuple and len(t[0]) == 1:
        yield beta(t[0][0], t[1])
    for i, x in enumerate(t):
        for y in contractions(x):
            yield t[:i] + (y,) + t[i + 1 :]


def inner(t):
    # One freely chosen beta contraction between two head runs.
    for i, u in enumerate(trace(t, 7)):
        if not i:
            continue
        for v in contractions(u):
            if not bounded(v):
                continue
            for j, w in enumerate(trace(v, 7)):
                if t == w or t in forced(w):
                    return {"rule": "inner", "before": i, "after": j}


def internal(t):
    # Search a short path of internal contractions in a demanded subterm.
    # A head step must already have been paid for.
    for i, u in enumerate(trace(t, 5)):
        if i:
            for d in range(1, 7):
                candidates = [v for v in contractions(u) if bounded(v)]
                if not candidates:
                    break
                u = min(candidates, key=lambda v: len(encode(v)))
                if t == u or t in forced(u):
                    return {"rule": "internal", "before": i, "contractions": d}
    seen = set()
    queue = []
    for i, u in enumerate(trace(t, 6)):
        if i:
            queue.append((u, i, 0))
    for u, i, d in queue:
        if u in seen:
            continue
        seen.add(u)
        if t == u or t in forced(u):
            return {"rule": "internal", "before": i, "contractions": d}
        if d < 4 and len(queue) < 1500:
            for v in contractions(u):
                if bounded(v) and v not in seen:
                    queue.append((v, i, d + 1))


def search(bits):
    for i, t in enumerate(trace(parse(bits), 10)):
        for v in [t, *forced(t)]:
            if len(v) != 2:
                continue
            for rule in (symbolic, peel, inner):
                proof = rule(v)
                if proof:
                    return dict(proof, initial=i, target=encode(v))

    for i, t in enumerate(trace(parse(bits), 6)):
        for v in [t, *forced(t)]:
            if len(v) == 2:
                proof = internal(v)
                if proof:
                    return dict(proof, initial=i, target=encode(v))


if __name__ == "__main__":
    import json
    import sys

    with open(sys.argv[1]) as source:
        rows = list(source)
    for line in rows:
        row = json.loads(line)
        proofs = {}
        for bits in row["unknown"]:
            proof = search(bits)
            if proof:
                proofs[bits] = proof
        row["induction"] = proofs
        row["unknown"] = [s for s in row["unknown"] if s not in proofs]
        print(json.dumps(row))
