"""Close the remaining cases with literal Omega and checked finite flow."""

import sys
import normal_size
import nf_flow
from words308 import composition
from blc import count, parse, encode, subst
from collections import Counter

delta = ((0, 0),)
omega = (delta, delta)


def term(code, data):
    x = omega
    for bit in reversed(data):
        b = ((1 - int(bit),),)
        x = (((0, b), x),)
    return parse(code), x


def pretty(t):
    if type(t) == int:
        return str(t + 1)
    if len(t) == 1:
        return "L" + pretty(t[0])
    x, y = t
    wrap = lambda t: "(" + pretty(t) + ")" if type(t) != int else pretty(t)
    return (pretty(x) if type(x) == tuple and len(x) == 2 else wrap(x)) + wrap(y)


def numeral(t):
    if type(t) != tuple or len(t) != 1 or type(t[0]) != tuple or len(t[0]) != 1:
        return
    n, x = 0, t[0][0]
    while type(x) == tuple and len(x) == 2 and x[0] == 1:
        n += 1
        x = x[1]
    if n and x == 0:
        return n


def positive_tree(t):
    if type(t) != tuple or len(t) != 2:
        return bool(numeral(t))
    return positive_tree(t[0]) and positive_tree(t[1])


def arithmetic(t):
    # Only for a tree of literal positive numerals. No eta rule.
    if type(t) != tuple or len(t) != 2:
        return numeral(t)
    a = arithmetic(t[0])
    if a is None:
        return
    b = arithmetic(t[1])
    if b and a * b.bit_length() <= 4096:
        return b**a


def expose(t):
    # One round of closed contractions outside any binder. Preserve
    # Church numeral applications for the arithmetic evaluation.
    if len(t) == 1 or arithmetic(t):
        return t
    f, a = t
    if len(f) == 1 and not numeral(f):
        return subst(f[0], a)
    return expose(f), expose(a)


def shortcut(t):
    # Peel closed head redexes. A A applied to any argument
    # returns A A with that argument self-applied.
    A = ((((1, 1), (0, 0)),),)
    for _ in range(10):
        if len(encode(t)) > 512:
            break
        u = t
        for _ in range(6):
            a = arithmetic(u)
            if a:
                return 5 * a + 6
            if len(u) == 2 and u[1] == omega and positive_tree(u[0]):
                return 0
            if len(encode(u)) > 512:
                break
            nxt = expose(u)
            if nxt == u:
                break
            u = nxt
        f = t
        args = []
        while len(f) == 2:
            args.append(f[1])
            f = f[0]
        if not args:
            break
        arg = args.pop()
        if f == arg == A and args:
            return 0
        t = subst(f[0], arg)
        for arg in reversed(args):
            t = t, arg


def guarded_zero(t):
    # Along each bound occurrence's path from its own binder body,
    # applications must outnumber abstractions. See Lambweh note 1.
    def weight(x, level, scope):
        if type(x) == int:
            if level <= scope[x]:
                raise ValueError
            return 0
        if len(x) == 1:
            return 1 + weight(x[0], level - 1, (level - 1,) + scope)
        return max(0, max(weight(y, level + 1, scope) for y in x) - 1)

    try:
        return weight(t, 0, ()) == 0
    except ValueError:
        return False


def classify(t):
    if guarded_zero(t[0]) or composition(t):
        return 0
    for k in (0, 1, 2):
        if nf_flow.analyze(t, k, 5000, 1):
            return 0
    v = shortcut(t)
    if v is not None:
        return v
    if len(t[0]) == 1 and len(t[0][0]) == 1:
        # Two unused lambdas. The body must be closed in isolation.
        try:
            closed = parse(encode(t[0][0][0]))
        except ValueError:
            pass
        else:
            v = shortcut(closed)
            if v is not None:
                return v + 2 if v else 0
    try:
        return normal_size.stack(t, 3000).bits
    except normal_size.Limit:
        pass
    for k in (2, 3, 4, 5):
        for mode in (0, 1, 2, 3):
            if nf_flow.analyze(t, k, 15000, mode):
                return 0
    return None


def main(lines):
    assert __debug__
    unresolved = []
    stats = {}
    open_counts = Counter()
    for line in lines:
        if line.startswith("?"):
            _, size, code, n, value = line.split()
            assert len(code) == int(size) and encode(parse(code)) == code
            n = int(n)
            bits = bin((1 << n) + int(value))[3:]
            assert len(bits) == n
            unresolved.append((code, bits))
            open_counts[len(code) + n] += 1
        else:
            n, src, ok, no, more, other, value, wit = line.split()
            n = int(n)
            assert n == 1 + len(stats) and int(src) == count("bits", n)
            assert int(ok) + int(no) + int(more) + int(other) == int(src) + 2 * (
                stats[n - 1][2] if n > 1 else 0
            )
            assert open_counts[n] == int(other)
            stats[n] = [int(ok), int(value), int(more), wit]
    limit = len(stats)
    assert all(len(c) + len(b) <= limit for c, b in unresolved)
    assert len(set(unresolved)) == len(unresolved)
    assert all(1 <= i <= limit for i in open_counts)
    left = Counter()
    checks = Counter()

    def revisit(c, b):
        n = len(c) + len(b)
        s = classify(term(c, b))
        if s is None:
            print("OPEN", n, c + "+" + b, pretty(parse(c)), flush=True)
            left[n] += 1
            return
        if s:
            stats[n][0] += 1
            if s > stats[n][1]:
                stats[n][1] = s
                stats[n][3] = c + "+" + b
            checks["normal"] += 1
        else:
            checks["diverges"] += 1
            if n < limit:
                revisit(c, b + "0")
                revisit(c, b + "1")

    for c, b in unresolved:
        revisit(c, b)
    print("replay", len(unresolved), dict(checks), dict(left))
    for n, (ok, v, more, wit) in stats.items():
        if v:
            c, b = wit.split("+")
            assert len(c) + len(b) == n
            t = term(c, b)
            if v <= 100000:
                assert normal_size.stack(t, 2000000).bits == v
                assert normal_size.trees(t).bits == v
            else:
                assert shortcut(t) == v
            for i in range(len(b)):
                assert classify(term(c, b[:i])) == 0
        print(n, ok, v, wit)
    assert not left


if __name__ == "__main__":
    main(sys.stdin)
