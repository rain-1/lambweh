"""Synthesize and replay triangular countdowns forcing unbounded rank (note 160)."""

from blc import encode, parse
from compressed_rank import free
from intersections import lam
from rank_induction import spine
from rank_relays import prefixes
from refine import beta


def apply(t, args):
    for a in args:
        t = t, a
    return t


def head(t):
    for i, u in enumerate(prefixes(t)):
        h, args = spine(u)
        if type(h) is int:
            return i, h, args
    return None, None, []


def equation(f):
    # F X -> X L(X). Then L(P) Y -> lambda Z. P ... (P Y) ...
    a, h, args = head((f, 0))
    if h != 0 or len(args) != 1:
        return
    template = args[0]
    for b, t in enumerate(prefixes((beta(template, 1), 0))):
        if lam(t):
            c, p, stack = head(t[0])
            if p == 2 and (2, 1) in stack:
                return template, stack, [a, b, c]
            return


def subterms(t):
    """Candidates for D(Z). Validate substitutions separately, including under λ."""
    yield t
    if type(t) is tuple:
        for x in t:
            yield from subterms(x)


def check(f, size, transform, arity):
    """All obligations use fresh open variables. No recursive search or sampling."""
    rule = equation(f)
    if not rule or free(f) or free(transform) != {0} or size < 1 or arity < 0:
        return
    template, stack, costs = rule
    args, tail = stack[:size], stack[size:]
    if (2, 1) not in tail or any(free(a) - {0} for a in args):
        return
    # Base F A(Z) and transfer L(P) A(Z) at P = 1, Z = 0.
    base, h, out = head(apply(f, args))
    step, p, nxt = head(apply(beta(template, 1), args))
    if h != 0 or len(out) < arity or p != 1:
        return
    if nxt[:size] != [beta(a, transform) for a in args]:
        return
    pop, z, rest = head(apply(transform, range(1, arity + 1)))
    if z != 0 or len(rest) + len(nxt) - size < arity:
        return
    # Every last head of a countdown supplies its own binder as a bare operand.
    if 0 not in out + tail:
        return
    return {
        "function": encode(f),
        "stack": [encode((a,)) for a in args],
        "transform": encode((transform,)),
        "arity": arity,
        "child_in_tail": tail.index((2, 1)) + 1,
        "steps": costs + [base, step, pop],
    }


def infer(f):
    rule = equation(f)
    if not rule:
        return
    template, stack, _ = rule
    for size in range(1, stack.index((2, 1)) + 1):
        args = stack[:size]
        if free(args[-1]) - {0}:
            break
        _, p, nxt = head(apply(beta(template, 1), args))
        if p != 1 or len(nxt) < size:
            continue
        for t in subterms(nxt[0]):
            if free(t) == {0}:
                for m in range(5):
                    if proof := check(f, size, t, m):
                        return proof


def starts(bits):
    t = parse(bits)
    while lam(t) and not free(t[0]):
        t = t[0]
    for i, u in enumerate(prefixes(t)):
        if type(u) is tuple and len(u) == 2 and u[0] == u[1]:
            yield i, u[0]


def discover(bits):
    for i, f in starts(bits):
        if proof := infer(f):
            return {"prefix": i, **proof}


def verify(bits, cert):
    transform = parse(cert["transform"])
    if not lam(transform):
        return False
    for i, f in starts(bits):
        if i == cert["prefix"]:
            proof = check(f, len(cert["stack"]), transform[0], cert["arity"])
            return bool(proof and cert == {"prefix": i, **proof})
    return False
