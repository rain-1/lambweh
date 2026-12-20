"""All monotone chains with one binder probe, in one traversal. See note 78."""

from algebra import free


def spectrum(term):
    """For a closed term return a mask with bit d-1 set iff counter d proves it."""
    u = term
    bound = 0
    while type(u) != int:
        bound += 1 if len(u) == 2 else -1
        u = u[0]
    if bound <= 0:
        return 0
    all_bits = (1 << bound) - 1

    def zeros(offset, floor, finite):
        if floor or offset >= 0:
            return 0
        return finite & ((1 << min(-offset, bound)) - 1)

    def visit(t):
        # On the finite bits the value is max(d + offset, floor).
        if type(t) == int:
            return 0, 0, all_bits
        a, b, mask = visit(t[0])
        if len(t) == 1:
            return a + 1, b + 1, mask
        skip = zeros(a, b, mask)
        if skip != mask:
            c, e, rhs = visit(t[1])
            # The argument must cost at most d, unless the head is already zero.
            allowed = 0 if c > 0 else rhs & (-1 << max(0, e - 1))
            mask &= skip | allowed
        return a - 1, max(0, b - 1), mask

    return zeros(*visit(term))


def prove(t):
    if free(t):
        return
    mask = spectrum(t)
    if mask:
        return {"rule": "single_probe", "d": (mask & -mask).bit_length()}


def _replay(t, d):
    """Minimum table size for this counter, or None. No use of spectrum."""
    peak = d

    def value(u):
        nonlocal peak
        if type(u) == int:
            return d
        f = value(u[0])
        if len(u) == 1:
            peak = max(peak, f + 1)
            return f + 1
        if f == 0:
            return 0
        return f - 1 if value(u[1]) <= d else float("inf")

    if value(t) == 0:
        return peak + 2


def minimum_labels(t):
    """Smallest size among *all* one-probe chains, or None if none proves t."""
    p = prove(t)
    if p:
        return _replay(t, p["d"])


def validate(t, proof):
    """Replay just the claimed counter, independently of the bitset search."""
    d = proof.get("d")
    if type(d) is not int or d < 1 or free(t):
        return False
    return _replay(t, d) is not None
