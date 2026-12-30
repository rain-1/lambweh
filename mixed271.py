"""Recognize divergent feedback using two fresh variables. See note 271 (mixed)."""
from collections import Counter
import csv
from itertools import product

from blc import encode, parse, run
from induction import apply, split
from refine import beta, bounded, lift


def church(n):
    z = 0
    for _ in range(n):
        z = (1, z)
    return ((z,),)


def numeral(t):
    if not abstraction(t) or not abstraction(t[0]):
        return None
    n, body = 0, t[0][0]
    while type(body) is tuple and len(body) == 2 and body[0] == 1:
        n, body = n+1, body[1]
    return n if body == 0 and n else None


def X(d):
    return ((apply(1, (d, 0, 1)),),)


def H(d):
    return ((apply(0, (d, 1, 0)),),)


def abstraction(t):
    return type(t) is tuple and len(t) == 1


def seed(t, make):
    # Extract the seed only when independent of the two binders and closed.
    if abstraction(t) and abstraction(t[0]):
        _, args = split(t[0][0])
        if len(args) == 3:
            d = args[0]
            if lift(d, 1) == d and t == make(d):
                return d


def heads(t, open_lambdas, fuel):
    """Expose only demanded heads. Each yield has the exact stack at that point."""
    depth = 0
    for _ in range(fuel):
        if not bounded(t):
            return
        op, args = split(t)
        yield depth, op, args
        if not abstraction(op):
            return
        if args:
            t = apply(beta(op[0], args[0]), args[1:])
        elif open_lambdas:
            depth += 1
            t = op[0]
        else:
            return


def power_prefix(op, args):
    """Read ((C_a C_b) ...) F without calculating the power of F."""
    i = 0
    while (k := numeral(op)):
        if i == len(args):
            return None
        last = k
        op = args[i]
        i += 1
    if i:
        return last, op, args[i:]


def transition(w, d, fuel):
    # Marker 1 is the payload, marker 0 is the return address. Neither occurs
    # in the lifted w. The key must not depend on either of these markers.
    t = apply(lift(w, 2), (d, 1, 0))
    for _, op, args in heads(t, False, fuel):
        if (op == 0 and len(args) >= 3 and args[2] == 0
                and lift(args[0], 1) == args[0]):
            return args[0]
        p = power_prefix(op, args)
        if p:
            _, f, rest = p
            if len(rest) >= 2 and rest[1] == 0:
                e = seed(f, H)
                if e is not None:
                    return e


def cycle(w, d, fuel):
    if lift(d, 1) != d:
        return False
    seen = set()
    for _ in range(fuel):
        if d in seen:
            return True
        seen.add(d)
        d = transition(w, d, fuel)
        if d is None:
            return False
    return False


def recognize(t, fuel=48):
    """Return 'head' for no WHNF, 'full' for no NF, or None for unknown."""
    try:
        for depth, op, args in heads(t, True, fuel):
            for i in range(len(args)-2):
                w = args[i+2]
                if w == apply(op, args[:i]) and cycle(w, args[i], fuel):
                    return "full" if depth else "head"
            p = power_prefix(op, args)
            if p:
                last, f, rest = p
                d = seed(f, X)
                if last >= 2 and rest and d is not None and cycle((f, rest[0]), d, fuel):
                    return "full" if depth or len(rest) == 1 else "head"
    except RecursionError:
        pass
    return None


def trees(n, atoms):
    if n == 1:
        yield from atoms
    for i in range(1, n):
        for a in trees(i, atoms):
            for b in trees(n-i, atoms):
                yield a, b


D = church(2)
P, Q = X(D), H(D)
ATOMS = (P, Q)
PAIRS = list(product(ATOMS, repeat=2))  # XX, XH, HX, HH
NORMAL, BODY, HEAD = "normal", "full", "head"


def triple(t):
    """Labels for the sixteen trees. B means lambda with no normal form."""
    a, b = t
    if a in ATOMS:
        assert b in PAIRS
        return "B" if a == P and b == (P, Q) else "N"
    f, u = a
    assert a in PAIRS and b in ATOMS
    i, j = (u, b) if f == P else (b, u)
    return {(P, P): "C", (Q, Q): "Z", (P, Q): "L", (Q, P): "B"}[i,j]


def contract2(t):
    (f, u), v = t
    return beta(beta(f[0], u)[0], v)


def classify4(t):
    """Decision by the four handwritten cases of note 271 (mixed)."""
    a, b = t
    if a in ATOMS:
        return BODY if triple(b) == "B" else NORMAL
    if b in ATOMS:
        f, u = a
        if f in PAIRS:
            return {"L": BODY, "B": HEAD}.get(triple(a), NORMAL)
        # X u b and H b u share exactly the same two-step reduct.
        assert f in ATOMS and u in PAIRS
        a, b = ((Q if f == P else P), b), u
        assert contract2((a, b)) == contract2(t)
    row, col = PAIRS.index(a), PAIRS.index(b)
    key = ["BNNN", "NHNN", "HHNB", "HHNN"][row][col]
    return {"B": BODY, "N": NORMAL, "H": HEAD}[key]


def classify(t):
    """Literal X/H tree, one to four leaves, else no verdict."""
    if t in ATOMS or t in PAIRS:
        return NORMAL
    if type(t) != tuple or len(t) != 2:
        return None
    a, b = t
    if (a in ATOMS and b in PAIRS) or (a in PAIRS and b in ATOMS):
        return BODY if triple(t) == "B" else NORMAL
    if a in PAIRS and b in PAIRS:
        return classify4(t)
    if a in ATOMS:
        a, b = b, a
    if b in ATOMS and type(a) == tuple and len(a) == 2:
        if ((a[0] in ATOMS and a[1] in PAIRS)
                or (a[0] in PAIRS and a[1] in ATOMS)):
            return classify4(t)
    return None


def check():
    d = church(2)
    x, h = X(d), H(d)
    w = x, h
    assert (len(encode(x)), len(encode(h))) == (34, 33)
    assert run((x, w)).status == 'halt'
    for n in range(1, 5):
        cases = list(trees(n, [x, h]))
        assert len(set(cases)) == [2, 4, 16, 80][n-1]
        expected = Counter(classify(t) for t in cases)
        assert [expected[k] for k in (NORMAL, BODY, HEAD)] == [
            [2,0,0], [4,0,0], [13,3,0], [52,14,14]][n-1]
        hits = {}
        for t in cases:
            assert parse(encode(t)) == t
            verdict = recognize(t)
            if verdict:
                assert verdict == classify(t)
                hits[t] = verdict
        if n <= 2:
            assert not hits
        if n == 3:
            assert hits == {(x, w): "full", (w, x): "full", ((h, x), h): "full"}
        if n == 4:
            assert hits[w, w] == "head"
        print(n, "leaves", dict(expected), "probe", dict(Counter(hits.values())))
    for a, b, c in product(range(1, 5), repeat=3):
        p, q, y = X(church(a)), X(church(b)), H(church(c))
        assert recognize((p, (q, y))) == "full"
        assert recognize(((p, (q, y)), h)) == "head"
        assert recognize(((y, h), (q, y))) == "head"
    # The extra payload can be arbitrary. The return address must survive.
    assert recognize(((h, h), w)) == "head"
    assert recognize(((h, h), d)) is None
    assert recognize(((0,), (x, w))) == "full"
    assert recognize(((d,), (x, w))) is None  # the operand is erased
    assert recognize((church(1), x)) is None
    assert recognize(((church(1), x), h)) is None
    assert recognize(((church(2), x), h)) == "full"
    assert recognize((x, w), 0) is None
    assert classify((x, church(1))) is None
    assert classify((x, ((x,x),(x,x)))) is None
    # A cycle with genuinely different keys and an almost identical escape.
    yes, no = ((1,),), ((0,),)
    left = apply(0, (no, 1, 0))
    right = apply(0, (yes, 1, 0))
    switch = (( (apply(2, (left, right)),),),)
    escape = (( (apply(2, (left, d)),),),)
    for k in (yes, no):
        assert recognize(apply(switch, (k, h, switch))) == HEAD
        assert recognize(apply(escape, (k, h, escape))) is None
    assert transition(switch, yes, 8) == no
    assert transition(switch, no, 8) == yes
    for t in ((x, w), (w, w)):
        print(len(encode(t)), encode(t), recognize(t))
    with open("results/paper270/holdouts.csv") as f:
        rows = list(csv.DictReader(f))
    print("open panel", len(rows), Counter(recognize(parse(r["input"])) for r in rows))


if __name__ == "__main__":
    if not __debug__:
        raise ValueError("assertions required")
    check()
