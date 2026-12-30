"""Automatic left, right and four-leaf X tests. See reports/271b-loop.md."""
from binary264 import power, row
from blc import encode, parse, run
from extra234 import reduces, iterate
from lift219 import check

# The head label means that even WHNF fails. The full label means
# that WHNF exists and the full normal form does not.
FOUR = {
    "LEFT": (((0, 0), 0), 0),
    "HEAD": ((0, (0, 0)), 0),
    "BALANCED": ((0, 0), (0, 0)),
    "INNER": (0, ((0, 0), 0)),
    "RIGHT": (0, (0, (0, 0))),
}


def x(c):
    d = ((power(1, c, 0),),)
    return (((((1, d), 0), 1),),)


def seed(t):
    if type(t) is not tuple or len(t) != 1:
        return None
    y = t[0]
    if type(y) is not tuple or len(y) != 1:
        return None
    z = y[0]
    n = 0
    while type(z) is tuple and len(z) == 2 and z[0] == 1:
        n += 1
        z = z[1]
    return n if n and z == 0 else None


def parameter(t):
    # Check the whole X node after reading the numeral.
    try:
        n = seed(t[0][0][0][0][1])
    except (TypeError, IndexError):
        return None
    return n if n and t == x(n) else None


def spine(t, side):
    n = 1
    while type(t) is tuple and len(t) == 2 and t[1-side] == 0:
        t = t[side]
        n += 1
    return n if t == 0 else None


def recognize(t):
    """For the closed source (λu.tree) X return halt/full/head, else None."""
    if type(t) is not tuple or len(t) != 2:
        return None
    f, g = t
    if type(f) is not tuple or len(f) != 1:
        return None
    c = parameter(g)
    if not c or c % 2:
        return None
    tree = f[0]
    if tree == FOUR["HEAD"]:
        return "head"
    if tree == FOUR["BALANCED"]:
        return "halt" if c % 3 == 0 else "full"
    if tree == FOUR["INNER"]:
        return "halt"
    for side in (0, 1):
        n = spine(tree, side)
        if n is not None:
            return "halt" if n <= 6 else "full" if n == 7 or side else "head"
    return None


def check_cycles():
    # Orbit over numeral, X-block, index 3 modulo four.
    for h in range(2, 60, 2):
        for m in range(4, 17, 4):
            q = 16
            i = q-2
            # Starting at z_(q-3), first U gives an X-block,
            # then a class-three block, then a numeral, ...
            after_one = iterate(lambda n: (n+1) % 3, h*h, 0)
            check(after_one in (0, 1))
            if after_one == 1:
                # An X-block of any positive length b.
                for b in (1, 2, 5, 16):
                    second = q-3+b*h*h
                    check(second % 4 == 1 and row(i, second) == 0)
                    check(iterate(lambda j: row(i, j), m-2, second) == q-3)
            else:
                check(iterate(lambda j: row(i, j), m-1, 0) == q-3)
            check(row(q-3, q-1) == 0 and row(q-3, 0) == 0)
    for c in range(2, 65, 2):
        check(pow(c, c, 3) == (0 if c % 3 == 0 else 1))
        check(pow(c, c, 4) == 0)


def verify():
    check_cycles()
    for c in (1, 2, 3, 4, 6, 8, 10, 12):
        op = x(c)
        d = ((power(1, c, 0),),)
        check(parameter(op) == c and reduces(((op, 0), 1), (((0, d), 1), 0)))
        v = (op, (op, op))
        check(reduces((v, 0), ((((op, op), d), 0), (op, op))))
        for n in range(1, 16):
            for side in (0, 1):
                tree = iterate(lambda t: (0, t) if side else (t, 0), n-1, 0)
                t = (tree,), op
                check(parse(encode(t)) == t and len(encode(t)) == 26+5*c+4*n)
                verdict = recognize(t)
                if c % 2:
                    check(verdict is None)
                elif side or n <= 2:
                    check(run(t, 6).status == "halt")
                    check(verdict == ("halt" if n <= 6 else "full"))
                else:
                    check(verdict == ("halt" if n <= 6 else "full" if n == 7 else "head"))
        for name, tree in FOUR.items():
            t = (tree,), op
            verdict = recognize(t)
            if c % 2:
                check(verdict is None)
            else:
                check(verdict == ("head" if name == "HEAD" else
                                  "full" if name == "BALANCED" and c % 3 else "halt"))
            if c == 2:
                print(name, encode(t), verdict)
    check(recognize(((FOUR["HEAD"],), (0,))) is None)
    check(recognize(((((0, 0), (0, (0, 0))),), x(2))) is None)


if __name__ == "__main__":
    verify()
    print("spines, shape controls, three-cycle and two-period returns checked")
