"""Synthesize a recurring head prefix with a changing parameter (note 220)."""

from blc import encode, parse
from induction import apply, split
from refine import beta, bounded, lift

ROW7 = "0100010110101000011000000111100101110001101110"


def hterm(v):
    a = lift(v, 2)
    return (((a, ((1, (1,)), a)),),)


fterm = ((0, hterm(0)),)


def contract(f, *args):
    for a in args:
        assert len(f) == 1
        f = beta(f[0], a)
    return f


def check_rules():
    x, y, z = 0, 1, 2
    assert contract(fterm, x) == (x, hterm(x))
    assert contract(hterm(x), y, z) == (x, ((y, (lift(z, 1),)), x))
    assert contract((lift(z, 1),), x) == z
    assert encode(((((0, 0), 0),), fterm)) == ROW7


def H(v):
    return ("H", v)


def K(v):
    return ("K", v)


def app(x, *args):
    for a in args:
        x = x[1] if x[0] == "K" else ("@", x, a)
    return x


def prefixes(x, *args, limit=64):
    """Symbolic head execution. At v, discard the entire untrusted suffix."""
    stack = list(reversed(args))
    for i in range(limit):
        while x[0] == "@":
            stack.append(x[2])
            x = x[1]
        yield i, x, stack[::-1]
        if not stack:
            return
        y = stack.pop()
        if x == "F":
            x = y
            stack.append(H(y))
        elif x == "v":
            x = y
            stack = ["F", H(y)]
        elif x[0] == "K":
            x = x[1]
        elif x[0] == "H" and stack:
            x = x[1]
            stack.append(app(y, K(stack.pop()), x))
        else:
            return


def synthesize(v):
    """Find an e with both C(v) -> C(e) ... and e x -> x H(x) F ..."""
    for i, head, args in prefixes(H(v), H(H(v)), "F"):
        if i and head[0] == "H" and args[:2] == [H(head), "F"]:
            e = head[1]
            for j, op, xs in prefixes(e, "x"):
                if op == "x" and xs[:2] == [H("x"), "F"]:
                    return i, j, e
    raise ValueError("no returning prefix")


def verify():
    check_rules()
    return [synthesize(v) for v in ("F", "v")]


def seed(v, limit=24):
    """Sufficient condition for a closed term v to start the induction."""
    try:
        parse(encode(v))
    except ValueError:
        return False
    if v == fterm:
        return True
    t = v, 0  # fresh probe
    for _ in range(limit):
        if not bounded(t):
            break
        h, args = split(t)
        if isinstance(h, int):
            return h == 0 and args[:2] == [hterm(0), fterm]
        if not args:
            break
        t = apply(beta(h[0], args[0]), args[1:])
    return False


def decide(bits, limit=24):
    """Return 'head' for weak-head divergence, 'full' for no NF, else None."""
    t = parse(bits)
    mode = "head"
    for _ in range(limit):
        if not bounded(t):
            break
        h, args = split(t)
        if isinstance(h, int):
            break
        if len(args) >= 2 and args[1] == fterm and args[0] == hterm(h):
            try:
                v = h[0][0][0]
            except TypeError:
                pass
            else:
                if h == hterm(v) and seed(v):
                    return mode
        if args:
            t = apply(beta(h[0], args[0]), args[1:])
        else:
            t = h[0]
            mode = "full"
    return None


def relay32():
    """Two symbolic stack laws for specialist 32. No divergence conclusion."""
    def hh(v):
        a = lift(v, 2)
        return ((((a, (a, (1,))), 1),),)

    ff = ((0, (0, hh(0))),)
    assert encode((((0, 0),), ff)) == "0100011010000110011000000101111001111000110110"
    assert contract(ff, 0) == (0, (0, hh(0)))
    assert contract(hh(0), 1, 2) == ((0, (0, (3,))), 1)

    # Hash-consing preserves literal term equality even when trees are huge.
    nodes, refs = [], {}

    def node(*a):
        if a not in refs:
            refs[a] = len(nodes)
            nodes.append(a)
        return refs[a]

    def k(v):
        return node("K", v)

    def h(v):
        return node("H", v)

    def ap(a, b):
        if nodes[a][0] == "K":
            return nodes[a][1]
        if a == f and nodes[b][0] == "K":
            return nodes[b][1]
        if nodes[a][0] == "@":
            _, p, y = nodes[a]
            if nodes[p][0] == "H":
                v = nodes[p][1]
                return ap(ap(v, ap(v, k(b))), y)
        return node("@", a, b)

    def run(op, *args, goal, prefix=None):
        s = list(reversed(args))
        for i in range(2500):
            while nodes[op][0] == "@":
                _, op, t = nodes[op]
                s.append(t)
            if op == goal and (not prefix or s[::-1][:len(prefix)] == prefix):
                return i, s[::-1]
            tag, *a = nodes[op]
            b = s.pop()
            if tag == "F":
                op = b
                s.append(ap(b, h(b)))
            elif tag == "K":
                op = a[0]
            elif tag == "H":
                op = a[0]
                z = s.pop()
                s.extend((b, ap(op, k(z))))
            else:
                raise ValueError("inspected an opaque variable")
        raise ValueError("no return")

    f, x, y = node("F"), node("x"), node("y")
    j = h(f)
    w = h(j)
    t = h(ap(w, h(w)))
    u = h(ap(w, k(ap(j, k(y)))))

    def g(z):
        return ap(ap(f, h(w)), ap(j, k(z)))

    i, s = run(f, f, goal=f, prefix=[h(w), ap(j, k(g(t)))])
    assert i == 32 and len(s) == 13
    i, s = run(g(y), goal=u)
    assert i == 24 and len(s) == 13 and s[1] == k(u)
    for op, args, goal, steps, count, index, marker in [
        (u, [x, k(u)], y, 1063, 412, 6, k(y)),
        (g(y), [], y, 1087, 423, 6, k(y)),
        (t, [x, y], y, 2178, 846, 5, k(k(y))),
        (f, [f], t, 2206, 857, 0, None),
    ]:
        i, s = run(op, *args, goal=goal)
        assert i == steps and len(s) == count
        if index:
            assert s[index - 1] == marker
        print("32", i, len(s))


if __name__ == "__main__":
    import csv
    import sys

    for name, (i, j, _) in zip(("F", "v"), verify()):
        print(name, "return", i, "probe", j)
    relay32()
    assert decide(ROW7) == "head"
    assert decide("00" + ROW7) == "full"
    assert decide("01" + ROW7 + "0010") == "head"
    assert decide("01000010" + ROW7) is None  # ignored argument
    assert decide(encode(fterm)) is None
    assert not seed((0,))
    assert not seed((((0, hterm(0)), (0,)),))  # wrong second argument
    assert seed((((0, hterm(0)), fterm),))
    for path in sys.argv[1:]:
        with open(path) as f:
            for row in csv.DictReader(f):
                result = decide(row["input"])
                if result:
                    print(path, row["input"], result)
