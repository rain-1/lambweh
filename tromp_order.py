"""Find and replay a two-marker refutation of preservation. Note 83."""

from algebra import free
from blc import encode
from head_normal import expose
from nonerasing import nonerasing
from tromp import H

X, Q, R, M = -1, -2, -3, -4
DELTA = ((0, 0),)
FIRST = ((0, DELTA),)
SECOND = ((((0, 0), 1),),)
Y = (H, 0)


def route(term, prefix=40, inside=60):
    """Try feeding two rigid names to each argument of the first Q.

    Only the last child is followed here. A miss is inconclusive.
    The input may use one free variable. Note 83 assumes lambda-I.
    """
    if free(term) - {0} or not nonerasing(term):
        raise ValueError("expected a lambda-I operator with at most free index 0")
    value = ((term, 1), (X, Q))
    depth = 0
    for before in range(prefix + 1):
        step = expose(value, 10000, depth)
        if not step:
            return None
        sig, args = step
        depth += sig.binders
        if sig.variable == Q:
            break
        if not args:
            return None
        value = args[-1]
    else:
        return None
    for i, child in enumerate(args):
        # The child suspension retains its original environment.
        z = (((0, 1), 2), (child, R, M))
        d = depth
        for after in range(inside + 1):
            step = expose(z, 10000, d)
            if not step:
                break
            head, ys = step
            if not ys:
                break
            d += head.binders
            if head.variable == R:
                test = expose(ys[0], 10000, d)
                if (
                    test
                    and not test[0].binders
                    and test[0].variable == M
                    and len(test[1]) == 1
                ):
                    return before, len(args), i, after
            z = ys[-1]
    return None


def witness(index):
    """λx₁ … xᵢ. xᵢ FIRST SECOND xᵢ₋₁ … x₁, with i=index+1."""
    body = ((0, FIRST), SECOND)
    for k in range(1, index + 1):
        body = body, k
    for _ in range(index + 1):
        body = (body,)
    return body


def replay():
    if not __debug__:
        raise RuntimeError("run without -O")
    found = route(Y)
    assert found == (9, 4, 2, 18)
    probe = witness(found[2])
    bits = encode(probe)
    assert bits == "0000000101010110000110000110100000010110101101101110"
    # Check the literal head independently of the two-marker calculation.
    sig, _ = expose(((Y, probe), (X,)), 10000)
    assert tuple(sig) == (16, 96, 9, X, 1)
    print("Route", found, "witness", bits)
    return probe


if __name__ == "__main__":
    replay()
