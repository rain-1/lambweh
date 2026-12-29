"""Finite witnesses for the return identities in note 206b."""
from blc import encode, parse
from benchmark49 import app, iterate, numeral, require
from refine import beta, lift
from formal.square.independent import decode, normal

BITS = "010001101000010110000001110011101000011100110110"


def step(t):
    f, a = t
    if len(f) == 1:
        return beta(f[0], a)
    return step(f), a


def steps(t, n):
    for _ in range(n):
        t = step(t)
    return t


def B(x):
    y = lift(x, 1)
    return ((y, (0, y)),)


def check():
    d = numeral(2)
    f = (app(0, d, B(0)),)
    u = B(d)
    p = (numeral(4), u)
    q = (d, f)
    w = B(q)
    t = B(p)
    source = parse(BITS)
    require(source == (((0, 0),), f), "source")
    require(steps(source, 3) == app(d, d, u, B(f)), "launch")
    require(steps((B(f), d), 1) == (f, q), "first return")
    require(steps((f, q), 3) == app(f, (f, d), w), "second return")
    require(step((f, d)) == app(d, d, u), "p")
    require(steps((f, p), 3) == (iterate(u, 4, d), t), "T")
    require(steps((t, w), 3) == iterate(u, 4, (w, p)), "paired update")
    require(steps((w, p), 3) == iterate(f, 2, (p, q)), "inner pair")
    require(steps((p, q), 2) == iterate(u, 4, q), "inner block")
    require(step((u, q)) == (d, (q, d)), "U Q")
    require(steps((q, d), 2) == (f, (f, d)), "Q D")
    # Open parameters check the general update before numerical evaluation.
    for a in range(1, 7):
        block = (numeral(a), B(0))
        for n in range(1, 7):
            x = steps((B(block), numeral(n)), 3)
            require(x == iterate(B(0), a, (numeral(n), block)), "block count")
            op, z = step((B(0), (numeral(a*n), B(0))))
            y = op, steps(z, 2)
            require(y == (0, iterate(B(0), a*n, 0)), "seed and exponent")
    for n in range(1, 5):
        require(normal(decode(encode((u, numeral(n))))) ==
                decode(encode(numeral(2**(2*n)))), "u")
        one = numeral(1)
        tiny = B((numeral(n), B(one))), numeral(n)
        require(normal(decode(encode(tiny))) == decode(encode(one)), "small T")
    print("716 source, returns, 36 block controls and small operators OK")


if __name__ == "__main__":
    check()
