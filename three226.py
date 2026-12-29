"""A symbolic return at increasing constant depth. Lambweh note 226."""

from functools import cache
from blc import parse
from search222 import head_step, K
from induction import split
from refine import bounded

SOURCE = "0100010110101000000101011001100011100111010110"
F = parse(SOURCE)[1]
HIT = "!"


def require(ok):
    if not ok:
        raise ValueError("failed symbolic return")


def index(w):
    # d 2^i X stands for K^d(W_{n+i}) for a common arbitrary n.
    if w.endswith("X") and w[1:-1] == "2" * (len(w) - 2):
        return len(w) - 2
    return None


def check(start, goal):
    @cache
    def app(x, y):
        if (x, y) == ("00", goal):
            return HIT
        if x == HIT:
            return HIT
        if y == HIT:
            # F a y demands y. Do not retain a prefix in operand position.
            require(x.startswith("0") and len(x) > 1)
            return HIT
        if x == "0":
            return "0" + y
        if x[0] != "0":
            return str(int(x[0]) - 1) + x[1:]

        i, j = index(x), index(y)
        if i is not None:
            if j is not None:
                if y[0] == "0" and i in (j, j + 1):
                    return "0"
                if y[0] == "1":
                    return x if i > j else "0"
                if y[0] == "2":
                    return "0"
            if y == "2":
                return x
            if y == "3":
                return "0"

        # F a y = y (y (K a)) (a y) a
        require(x != "0X")
        a = x[1:]
        if int(y[0]) >= 3:
            return str(int(y[0]) - 3) + y[1:]
        if y[0] == "2":
            return app("0" + y[1:], a)
        if y[0] == "1":
            return app(app("0" + y[1:], app(a, y)), a)
        require(int(a[0]) < 9)
        z = app(y, str(int(a[0]) + 1) + a[1:])
        return app(app(app(y, z), app(a, y)), a)

    require(start != goal and app("00", start) == HIT)
    print(start, "->", goal, app.cache_info().misses)
    app.cache_clear()


def decide(bits):
    """Recognize a demanded F F F prefix or F F W_i."""
    t = parse(bits)
    mode = "head"
    for _ in range(24):
        if type(t) is int or not bounded(t):
            break
        if len(t) == 1:
            mode = "full"
            t = t[0]
            continue
        h, args = split(t)
        if h == F and len(args) >= 2 and args[0] == F:
            u = args[1]
            if u == F:
                return mode
            while type(u) is tuple and len(u) == 2 and u[0] == F:
                if u[1] == K(K(K(F))):
                    return mode
                v = u[1]
                if type(v) is not tuple or len(v) != 1 or type(v[0]) is not tuple or len(v[0]) != 1:
                    break
                u = v[0][0]
        t = head_step(t)
        if t is None:
            break
    return None


if __name__ == "__main__":
    x, y = 0, 1
    require(head_step(head_step(((F, x), y))) == (((y, (y, K(x))), (x, y)), x))
    require(decide(SOURCE) == "head")
    require(decide("00" + SOURCE) == "full")
    require(decide("01000010" + SOURCE) is None)
    check("0", "03")
    for w in ("03", "023", "0223", "0222X"):
        check(w, "02" + w[1:])
