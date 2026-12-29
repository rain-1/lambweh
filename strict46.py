"""Check the head traces for Lambweh note 213b."""
import blc
from induction import split, apply
from refine import beta, lift


def K(x):
    return (lift(x, 1),)


def L(x):
    t = lift(x, 2)
    return (((t, (1, (t, K(0)))),),)


F = ((0, L(0)),)
Y = (((F, ((F, 1), 0)),),)
SOURCE = ((((0, 0), 0),), F)


def trace(t, expected):
    for _ in range(32):
        if t == expected:
            return
        f, args = split(t)
        if type(f) is int or not args:
            break
        t = apply(beta(f[0], args[0]), args[1:])
    raise ValueError("head trace failed")


def controls():
    if blc.encode(SOURCE) != "0100010110101000011000000111100111001111000110":
        raise ValueError("source mismatch")
    x, y = 5, 6
    trace(((Y, x), y), (((x, L(x)), y), L(((F, x), y))))
    z = Y
    for r in range(4):
        q = (z, K(r))
        new = (L(L(z)), q)
        trace(((Y, L(z)), r), ((z, new), L(((F, L(z)), r))))
        trace(((new, x), y), (z, ((q, (L(z), K(x))), (z, K(y)))))
        z = new


if __name__ == "__main__":
    controls()
    print("Source and strictness equations checked.")
