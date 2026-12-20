"""An exact head-trace compression for the open 46-bit row 33 (note 129)."""

from optional_returns import ROOT, read
import blc
from stack_induction import apply, lift, spine, step


def inspect(power=7):
    bits = read(ROOT / "arguments/remaining46.csv")[32]["input"]
    root, rules = lift(blc.parse(bits))
    # Infer F and H from the outer diagonal and check the defining equations.
    delta, f = root
    h = rules[f][1][0][1][0]
    if (rules[delta], rules[f], rules[h]) != (
        (1, (0, 0)),
        (1, ((0, (h, 0)), 0)),
        (4, (1, (0, (2, 3)))),
    ):
        raise ValueError(bits)

    def advance(t, n):
        for _ in range(n):
            t = step(t, rules)
            if t is None:
                raise ValueError("unsaturated call")
        return t

    def sigma(t):
        return [(h, t), t, (h, (f, t)), (f, t)]

    def extra(n, args):
        if n == 1:
            return sigma(apply(*args))
        p = (args[0], args[1])
        return extra(n - 1, [p, *args[2:]]) + extra(n - 1, [(ds[n - 1], p), *args[2:]])

    ds = [f]
    for n in range(1, max(power, 3) + 1):
        ds.append(apply(h, ds[-1], ds[-1]))
        args = list(range(n + 1))
        expected = args[1:] + extra(n, args)
        t = advance(apply(ds[n], *args), 2 ** (n + 1) - 1)
        if spine(t) != (0, expected) or len(expected) != n + 2 ** (n + 1):
            raise ValueError(n)
    l = (f, ds[2])
    s = (h, l)
    x = 1
    eight = extra(2, [(h, ds[2]), ds[2], x])
    expected = eight[:3] + extra(3, [x, *eight[:3]]) + eight[3:]
    op, args = spine(advance((l, x), 23))
    if op != x or len(args) != 24 or args != expected:
        raise ValueError("L")

    # Open only the two missing binders in the first returned abstraction.
    t = advance(root, 4)
    t = advance(apply(t, 0, 1), 4)
    first = (ds[3], s)
    b = (first, (h, (f, first)))
    a = (ds[3], b)
    for index, goal, length in [(8, s, 4), (33, b, 24), (73, apply(h, a, a), 61)]:
        op, args = spine(t)
        if op != f or args[:2] != [ds[2], goal] or len(args) != length:
            raise ValueError(index)
        if index != 73:
            t = advance(t, 25 if index == 8 else 40)
    return bits


if __name__ == "__main__":
    print(inspect(), "checked through D7 and three checkpoints, full verdict open")
