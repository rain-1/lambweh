"""Discover and replay a recurring variable with unbounded type width. Note 162."""

from blc import encode, parse
from compressed_rank import free
from intersections import lam
from rank_induction import spine
from rank_relays import prefixes
from unbounded_rank import apply, head


def starts(bits):
    t = parse(bits)
    while lam(t) and not free(t[0]):
        t = t[0]
    for i, m in enumerate(prefixes(t, 6)):
        if lam(m):
            yield i, m
            break
        # The next contractions must really expose a fresh parameter.
        if any(lam(u) for u in prefixes(m, 4)):
            yield i, m


def loops(m, t, depth):
    """Expose a path of calls of variable 0 ending in M (L 0)."""
    for steps, u in enumerate(prefixes(t, 6)):
        if type(u) is tuple and len(u) == 2 and u[0] == m:
            yield u[1], [], steps
        h, args = spine(u)
        if h == 0 and depth:
            for j, a in enumerate(args, 1):
                for layer, tail, end in loops(m, a, depth - 1):
                    yield layer, [[steps, len(args), j], *tail], end


def padding(u, j):
    k = 0
    while lam(u):
        k += 1
        u = u[0]
    if u == j + k:
        return k


def check_layer(layer, calls, q):
    """Apply L to q opaque operands. Infer the affine slot and gap laws."""
    if not calls or not 0 <= q <= min(a for _, a, _ in calls):
        return
    steps, h, out = head(apply(layer, range(1, q + 1)))
    if h != 0 or len(out) < q:
        return
    gain = len(out) - q
    pads = []
    witness = None
    for i, (_, _, j) in enumerate(calls):
        pad = padding(out[j - 1], j) if j <= q else 0
        if pad is None:
            return
        pads.append(pad)
        if (j <= q or not gain) and pad != gain:
            witness = i
    if witness is not None:
        return {
            "arity": q,
            "layer_steps": steps,
            "gain": gain,
            "padding": pads,
            "edge": witness,
        }


def candidate(prefix, m, layer, calls, end, q):
    law = check_layer(layer, calls, q)
    if law:
        return {
            "prefix": prefix,
            "loop": encode(m),
            "layer": encode((layer,)),
            "calls": calls,
            "end": end,
            **law,
        }


def discover(bits):
    for i, m in starts(bits):
        for layer, calls, end in loops(m, (m, 0), 5):
            if calls:
                for q in range(min(5, min(a for _, a, _ in calls)) + 1):
                    if proof := candidate(i, m, layer, calls, end, q):
                        return proof


def verify(bits, proof):
    """Replay only the selected path. Recompute the symbolic layer equation."""
    m = next((t for i, t in starts(bits) if i == proof["prefix"]), None)
    if m is None:
        return False
    t = (m, 0)
    for steps, count, slot in proof["calls"]:
        s, h, args = head(t)
        if (s, h, len(args)) != (steps, 0, count) or not 1 <= slot <= count:
            return False
        t = args[slot - 1]
    for end, u in enumerate(prefixes(t)):
        if end == proof["end"] and type(u) is tuple and len(u) == 2 and u[0] == m:
            return proof == candidate(
                proof["prefix"], m, u[1], proof["calls"], end, proof["arity"]
            )
    return False
