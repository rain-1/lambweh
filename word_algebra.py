"""Direct checks of the word algebra in Lambweh note 217b."""

from functools import cache

from word28 import act, clean


def require(ok):
    if not ok:
        raise ValueError("word algebra check failed")


def base(y):
    """The U rule of note 213f, nearest operand last."""
    return ["KKK" + y, "KK" + y, clean("H" + y)]


@cache
def call(x, y):
    """Run on a single operand up to the first external demand."""
    require(not x.startswith("R"))
    if x:
        stack = [y]
        act(x[0], x[1:], stack)
        x = x[1:]
    else:
        stack = base(y)
        x = y
    while x.startswith("R") or stack:
        if x.startswith("R"):
            x = x[1:]
            act("R", x, stack)
        else:
            x = call(x, stack.pop())
    return x


def expose(w):
    """Action on an indeterminate X, stopping just before the base step."""
    stack = ["X"]
    for i, letter in enumerate(w):
        act(letter, w[i+1:], stack)
    return stack[::-1]


def bind(ds, x):
    return ["K"*d + x for d in ds]


def trace(ds, counter):
    out = []
    c = 0
    for d in ds:
        c = c - 1 if c else counter[d-1]
        out.append(str(c))
    return "".join(out)


def checks():
    J = (2,) + (3,)*5 + (2, 3)
    D = (2, 3) + J
    plus = tuple(d+1 for d in D)
    prefix = (1, 3) + D[1:] + (2,)
    for counter, first, second in (
        ((0, 0, 0, 0), "000000000000", "0000000000"),
        ((3, 0, 1, 0), "321010101010", "1010000010"),
        ((1, 0, 3, 0), "103210321032", "3210000032"),
    ):
        require(trace(prefix, counter) == first)
        require(trace(plus, counter) == second)
    for n in range(1, 9):
        w = "HI"*n + "HHII"*2 + "HI"*4 + "HH"
        v, t, p = "I" + w, "II" + w, "III" + w
        E = plus + (3,) + (4,)*(n+1)
        require(expose(w) == ["RRX"] + bind(J, "RRX") +
                bind((1,) + (2,)*n, "RX") + ["KX"])
        require(expose(v) == ["RX"] + bind(J, "RX") +
                bind((1,) + (2,)*(n+1), "X"))
        require(expose(t) == ["X"] + bind(tuple(d-1 for d in E[2:]), "X"))
        require(expose(p) == ["KX"] + bind(E[2:], "X"))
        require(call(p, "H"+p) == "H"+p)
        require(call(t, p) == ("K" if n % 2 == 0 else "") + p)
        require(call(v, t) == t)
        require(call(w, v) == v)
        call.cache_clear()
    print("Counter traces, stack formulas and reductions checked for n=1..8.")


if __name__ == "__main__":
    checks()
