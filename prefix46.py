"""Forward beta checks for the two-binder recurrence."""
from blc import encode, parse, run
from refine import beta, bounded, lift, simplify
from induction import split, apply

SOURCE = "0100011010000101100000000111110011111000111010"
F = parse(SOURCE)[1]


def K(t, n=1):
    for _ in range(n):
        t = (lift(t, 1),)
    return t


def calls(t, n=1):
    for _ in range(n):
        t = F, t
    return t


def B(t):
    return ((K((lift(t, 2), (lift(t, 2), K(0)))),),)


def Q(i):
    n, odd = divmod(i, 2)
    return (K(calls(K(0, odd), n+2+odd), i+2),)


def step(t, path=""):
    """Do one weak-head contraction at a specified subtree."""
    if not path:
        h, args = split(t)
        if not args or type(h) is int:
            raise ValueError("no head redex")
        return apply(beta(h[0], args[0]), args[1:])
    j = int(path[0])
    children = list(t)
    children[j] = step(children[j], path[1:])
    return tuple(children)


def many(t, path, n):
    for _ in range(n):
        t = step(t, path)
    return t


def check(t, u):
    if t != u:
        raise ValueError("unexpected reduct", t, u)


def seed():
    check(step(parse(SOURCE)), (F, F))
    t = many((F, F), "", 5)
    check(t, (F, (F, K(B(F)))))
    t = many(t, "1", 3)
    t = many(t, "1001", 2)
    p = (K((F, (0, K(0)))),)
    check(t, (F, p))
    t = many(t, "", 3)
    check(t, (F, (B(p), K(B(p)))))
    t = step(t, "1")
    t = step(t, "100")
    t = many(t, "10001", 2)
    t = step(t, "100011")
    check(t, (F, Q(0)))


def cancel(t, k, f, pairs):
    for j in range(pairs):
        t = many(t, "0"*k + "1"*(f-j-1), 3)
    return t


def successor(term, i, path):
    if path:
        j = int(path[0])
        children = list(term)
        children[j] = successor(children[j], i, path[1:])
        return tuple(children)
    check(term[0], B(Q(i)))
    n, odd = divmod(i, 2)
    t = step(term)
    t = step(t, "00")
    t = step(t, "0"*(i+4) + "1"*(n+2+odd) + "0"*odd)
    t = cancel(t, i+4, n+2+odd, n+1+odd)
    if odd:
        t = many(t, "0"*(i+4) + "1"*(n+3), 3)
    check(t, Q(i+1))
    return t


def phase(n):
    e, o = Q(2*n), Q(2*n+1)
    t = calls(e, n+1)
    t = many(t, "1"*n, 3)  # F e -> e (B e) e, consume two
    t = cancel(t, 0, n, n)
    check(t, K(calls(B(e), n+2)))
    t = step(t, "0" + "1"*(n+1))  # F(B(e)) -> B(e) B(B(e)) B(e)
    t = successor(t, 2*n, "0" + "1"*(n+1) + "0")
    t = step(t, "0" + "1"*(n+1))
    t = cancel(t, 1, n+1, n+1)
    t = many(t, "00" + "1"*(n+2), 2)
    t = successor(t, 2*n, "00" + "1"*(n+2))
    check(t, K(calls(o, n+2), 2))
    t = many(t, "00" + "1"*(n+1), 3)
    t = cancel(t, 2, n+1, n+1)
    t = many(t, "00" + "1"*(n+2), 2)
    t = successor(t, 2*n+1, "00" + "1"*(n+2))
    check(t, K(calls(Q(2*n+2), n+2), 2))


def discover(bits, limit=8):
    """Match F F or a round on a demanded spine, with arbitrary operands."""
    def visit(t, path):
        if not bounded(t):
            return
        f, xs = split(t)
        if f == F and xs:
            if xs[0] == F:
                return dict(rule="prefix46", full="diverge", path=path,
                            seed="FF", extra=len(xs)-1)
            for n in range(3):
                if xs[0] == calls(Q(2*n), n):
                    return dict(rule="prefix46", full="diverge", path=path,
                                seed=n, extra=len(xs)-1)
        if len(path) >= limit:
            return
        if type(f) is int:
            for i, x in enumerate(xs):
                if hit := visit(x, path + [i]):
                    return hit
        elif xs:
            return visit(step(t), path + ["beta"])
        else:
            return visit(f[0], path + ["body"])

    try:
        src = parse(bits)
        for simplify_first in (False, True):
            hit = visit(simplify(src) if simplify_first else src, [])
            if hit:
                return dict(hit, simplify=simplify_first)
    except RecursionError:
        pass
    return None


def replay():
    check(step((F, 0)), ((0, B(0)), 0))
    check(many((F, K(0)), "", 2), (0, K(0)))
    check(many((F, K(0, 2)), "", 3), 0)
    seed()
    for n in range(5):
        phase(n)
    h = run(parse(SOURCE), 32, 500000)
    check((h.status, h.steps), ("halt", 22))
    for t in ((F, F), ((F, F), (0,)), (F, (F, F)), calls(Q(4), 3), (parse(SOURCE),)):
        check(discover(encode(t))["full"], "diverge")
    for t in (F, (F, (0,)), (((0,),), (F, F))):
        check(discover(encode(t)), None)
    print("Symbolic laws, launch and rounds 0 through 4 passed")
    print(SOURCE, discover(SOURCE))


if __name__ == "__main__":
    import argparse
    from collections import Counter

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--panel", action="store_true")
    parser.add_argument("bits", nargs="*")
    args = parser.parse_args()
    if args.panel:
        from weighted_screen import inputs
        counts = Counter()
        for bits in dict.fromkeys(inputs()):
            if witness := discover(bits):
                print(bits, witness)
                counts[len(bits)] += 1
        print(sorted(counts.items()))
    elif args.bits:
        for bits in args.bits:
            print(bits, discover(bits))
    else:
        replay()
