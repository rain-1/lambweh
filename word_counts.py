"""Affine counts and marked paths under rigid substitution. Notes 66–67."""

import argparse
from functools import cache
import json

from blc import parse
import fragile
from head_normal import expose
import word_cover as wc


def count_trees(trees, *, bound_weight=1, precision=2048, up=False, paths=False,
                observe_free=None):
    """Return pairs (m, e) bounding the counts by m * 2**e.

    Each rigid leaf weighs 1. Lambda-bound variables weigh bound_weight.
    A precision of None requests exact integers, suitable for small trees.
    With paths=True return exact maximum numbers of Y heads on a path.
    In free-count mode observe_free(m, e) can inspect lower bounds on the
    constant part of a completed neutral-input calculation (note 78).
    """
    if bound_weight not in (0, 1) or (precision is not None and precision < 2):
        raise ValueError("bad parameters")

    if observe_free is not None and (bound_weight or up or paths):
        raise ValueError("observer needs downward free counts")

    def rounded(n, e):
        if precision is None or n.bit_length() <= precision:
            return n, e
        d = n.bit_length() - precision
        m = (n + ((1 << d) - 1 if up else 0)) >> d
        if m.bit_length() > precision:  # carry after rounding up
            return m >> 1, e + d + 1
        return m, e + d

    def add(x, y):
        if paths:
            return max(x, y)
        if x[1] < y[1]:
            x, y = y, x
        d = x[1] - y[1]
        if precision is not None and d > precision:
            # The smaller summand is strictly below one unit of x.
            return rounded(x[0] + int(up), x[1])
        return rounded((x[0] << d) + y[0], y[1])

    def mul(x, y):
        if paths:
            return x + y
        return rounded(x[0] * y[0], x[1] + y[1])

    unit = 0 if paths else (1, 0)

    class Form(tuple):
        """Constant in slot 0, followed by independent rigid markers."""

        def __new__(cls, values):
            return super().__new__(cls, sorted(values.items()))

        def __add__(self, other):
            result = dict(self)
            for i, n in other:
                result[i] = add(result[i], n) if i in result else n
            return Form(result)

        def __mul__(self, scalar):
            return Form({i: mul(n, scalar) for i, n in self})

    zero = Form({})
    one = Form({0: unit})
    binder = one if paths or bound_weight else zero
    # Positive 1 means F. Negative integers name absorbers. A pair is a
    # context (prefix, power of B), as in word_cover.cc.
    absorbers = []
    marker = 0

    @cache
    def absorber(c, d=unit, bare=None, head=unit):
        # The weight of the exposed head matters on later applications.
        absorbers.append((c, d, c if bare is None else bare, head))
        return -len(absorbers)

    def data(a):
        return absorbers[-a-1]

    def box(w):
        return ((w, 0),)

    def wrap(w, k):
        if w:
            for _ in range(k):
                w = box(w)
        return w

    def split(w):
        return next((i for i, a in enumerate(w) if type(a) is int and a < 0), -1)

    @cache
    def concat(u, v):
        if not u or not v:
            return u + v
        if type(u[-1]) is tuple and type(v[0]) is tuple:
            p, k = u[-1]
            q, l = v[0]
            w = u[:-1] + ((concat(p, wrap(q, k)), k+l),) + v[1:]
        else:
            w = u + v
        i = split(w)
        if i < 0:
            return w
        j = split(w[i+1:])
        if j < 0:
            return w
        j += i + 1
        # Replace L U R by a single absorber. Its bare form is a lambda.
        c, d, _, left = data(w[i])
        m, n, _, right = data(w[j])
        q, s = affine(w[i+1:j], right)
        f, g = c + (q + m*s)*d, mul(mul(d, s), n)
        return w[:i] + (absorber(f, g, f + binder*g, left),) + w[j+1:]

    @cache
    def act(w, y):
        for a in reversed(w):
            if a == fragile.F:
                y = act(y, act(y, concat(y, (((), 1),))))
            elif type(a) is int:
                c, d, _, h = data(a)
                y = (absorber(c + size(y)*d, h, head=h),)
            else:
                y = concat(a[0], wrap(y, a[1]))
        return y

    @cache
    def affine(w, head):
        """Constant and slope when w is applied to a neutral argument."""
        nonlocal marker
        if not w:
            return zero, unit
        i = split(w)
        if i >= 0:
            c, d, _, h = data(w[i])
            l, k = affine(w[:i], h)
            r, s = affine(w[i+1:], head)
            return l + (c + r*d)*k, mul(mul(k, d), s)
        marker += 1
        key = marker
        result = dict(size(act(w, (absorber(Form({key: unit}), head, head=head),))))
        slope = result.pop(key)  # present by nonerasure
        if observe_free is not None and 0 in result:
            observe_free(*result[0])
        return Form(result), slope

    @cache
    def size(w):
        if len(w) == 1 and type(w[0]) is int and w[0] < 0:
            return data(w[0])[2]
        if split(w) >= 0:
            c, d = affine(w, unit)
            return c + binder*d
        # Open the first binder of an explicit abstraction.
        return size(act(w, (absorber(binder),)))

    @cache
    def compile_tree(t):
        if t == fragile.F:
            return (fragile.F,)
        if paths and t == fragile.Y:
            return (absorber(Form({0: 1}), 1, head=1),)
        if t in (fragile.X, fragile.K, fragile.Y):
            return (absorber(one),)
        w = compile_tree(t[1])
        if t[0] == "@":
            return act(w, compile_tree(t[2]))
        if t[0] == "H":
            return concat(w, (((), 1),))
        if t[0] == "B":
            return box(w)
        raise ValueError("bad tree")

    result = []
    for t in trees:
        weight = dict(size(compile_tree(t)))
        value = weight.pop(0) if paths else weight.pop(0, (0, 0))
        if weight:
            raise ValueError("unbound marker")
        result.append(value)
    for fn in (compile_tree, size, affine, act, concat, absorber):
        fn.cache_clear()
    return result


def lengths(trees, bound_weight):
    def bits(up):
        return [n.bit_length() + e for n, e in
                count_trees(trees, bound_weight=bound_weight, up=up)]

    low, high = bits(False), bits(True)
    if low != high:
        raise ArithmeticError("precision insufficient to certify bit lengths")
    return low


def census(goal):
    cuts = [(p, u, cut) for p, u, cut in fragile.cuts(goal) if p]
    reduced = [cut for _, _, cut in cuts]
    all_vars, free_vars = lengths(reduced, 1), lengths(reduced, 0)
    return [dict(path="".join(map(str, p)), leaf=u == fragile.F, total=n, free=m)
            for (p, u, _), n, m in zip(cuts, all_vars, free_vars, strict=True)]


def marked(part):
    goal = fragile.source(part, mark_y=True)
    cuts = [("".join(map(str, p)), t) for p, _, t in fragile.cuts(goal) if p]
    paths, trees = zip(*cuts)
    return dict(zip(paths, count_trees(trees, paths=True), strict=True))


def prices(t):
    """Head costs of the second children in the two restored rigid prefixes."""
    value, depth, costs = (t, ()), 0, []
    for i in range(82):
        result = expose(value, 2000000, depth)
        if result is None or not result[1]:
            return None
        head, args = result
        depth += head.binders
        if i in (0, 81):
            if len(args) != (15 if i == 0 else 8):
                return None
            child = expose(args[1], 2000000, depth)
            if child is None:
                return None
            costs.append(child[0].head_steps)
        value = args[-1]
    return tuple(costs)


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("bits")
    cli.add_argument("--prices", action="store_true")
    cli.add_argument("--marked", action="store_true")
    args = cli.parse_args()
    t = parse(args.bits)
    parts = wc.rs.split(t, [5])
    if not parts:
        print("unknown")
    elif args.prices:
        print(prices(t))
    elif args.marked:
        print(json.dumps(marked(parts[5]), indent=2))
    else:
        print(json.dumps(census(fragile.source(parts[5])), indent=2))
