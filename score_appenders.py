"""Recognize fourteen losing 46-bit competitors by syntax. See note 201."""

import blc


D = (((1, (1, 0)),),)
U = (((0, (0, (1, 0))),),)


def push(f, n=1):
    """The closed appender returning x^n f."""
    for _ in range(n):
        f = (0, f)
    return (f,)


def repeat(f, n=1):
    """The closed appender returning (x^n f) x."""
    return ((push(f, n)[0], 0),)


A, B, L, J = push(D), push(D, 2), repeat(D), repeat(D, 2)


def shapes():
    # The outer binder substitutes its closed operand at all copies of x.
    square = (0, 0)
    left = (square, 0)
    right = (0, square)
    yield 22, ((1, 1),), repeat(A), "unused binder"
    yield 31, (left, 0), push(A), "right application"
    yield 42, (square, ((0, 1),)), push(U), "right power"
    yield 52, left, repeat(A), "terminal iterate"
    yield 53, (0, left), push(A), "right application"
    yield 58, right, repeat(A), "terminal numeral"
    yield 59, right, push(L), "three copies"
    yield 60, right, push(A, 2), "alternating powers"
    # Row 64 is deliberately absent. It beats the padded 44-bit leader.
    yield 65, square, repeat(B), "numerical return"
    yield 67, square, repeat(A, 2), "alternating suffix"
    yield 68, square, push(J), "numerical return"
    yield 71, square, push(L, 2), "shifted iterate"
    yield 72, square, push(B, 2), "numerical return"
    yield 73, square, push(A, 3), "alternating powers"


def cases():
    for row, body, arg, rule in shapes():
        yield row, blc.encode(((body,), arg)), rule


RULES = {bits: rule for _, bits, rule in cases()}


def prove(bits):
    """Return a size argument below k_4, or None if none applies."""
    return RULES.get(bits)


if __name__ == "__main__":
    if len(RULES) != 14:
        raise ValueError("colliding shapes")
    for row, bits, rule in cases():
        if len(bits) != 46 or prove(bits) != rule:
            raise ValueError(bits)
        print(row, bits, rule)
