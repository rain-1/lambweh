"""Exact call-by-name cost certificates over interned de Bruijn trees."""

from functools import cache

from blc import parse


class Trees:
    def __init__(self):
        self.ids = {}
        self.nodes = []
        self.scope = []

    def intern(self, node):
        if node not in self.ids:
            if len(self.nodes) >= 100000:
                raise OverflowError
            if type(node) == int:
                depth = node + 1
            elif len(node) == 1:
                depth = max(0, self.scope[node[0]] - 1)
            else:
                depth = max(self.scope[node[0]], self.scope[node[1]])
            self.scope.append(depth)
            self.ids[node] = len(self.nodes)
            self.nodes.append(node)
        return self.ids[node]

    def build(self, t):
        if type(t) == int:
            return self.intern(t)
        return self.intern(tuple(self.build(x) for x in t))

    def substitute(self, body, arg):
        # All head arguments are closed.
        @cache
        def walk(i, d):
            # All indices are bound locally. Skip even enormous closed operands.
            if self.scope[i] <= d:
                return i
            t = self.nodes[i]
            if type(t) == int:
                if t == d:
                    return arg
                return self.intern(t - 1) if t > d else i
            if len(t) == 1:
                return self.intern((walk(t[0], d + 1),))
            return self.intern((walk(t[0], d), walk(t[1], d)))

        return walk(body, 0)


def certificate(bits):
    trees = Trees()
    rows = []

    @cache
    def ev(i):
        node = trees.nodes[i]
        if len(node) == 1:
            value, cost, refs = i, 0, []
        else:
            f, x = node
            lam, n, left = ev(f)
            (body,) = trees.nodes[lam]
            value, m, right = ev(trees.substitute(body, x))
            cost = n + 1 + m
            refs = [left, right]
        rows.append(refs)
        return value, cost, len(rows) - 1

    try:
        _, cost, _ = ev(trees.build(parse(bits)))
        return {"rule": "dag", "steps": cost, "rows": rows}
    except (RecursionError, OverflowError):
        return None


def validate(bits, p):
    # The proof supplies only edges. Infer the subject of each judgment from
    # its first use, then check that every reuse is on the same closed term.
    if p.get("rule") != "dag" or not p.get("rows"):
        return False
    trees = Trees()
    rows = p["rows"]
    done = {}

    def check(i, j):
        if j in done:
            t, v, n = done[j]
            if t != i:
                raise ValueError
            return v, n
        node = trees.nodes[i]
        if rows[j] == []:
            if len(node) != 1:
                raise ValueError
            v, n = i, 0
        else:
            a, b = rows[j]
            if any(type(x) != int or not 0 <= x < j for x in (a, b)):
                raise ValueError
            f, x = node
            l, m = check(f, a)
            (body,) = trees.nodes[l]
            v, k = check(trees.substitute(body, x), b)
            n = m + k + 1
        done[j] = (i, v, n)
        return v, n

    try:
        _, n = check(trees.build(parse(bits)), len(rows) - 1)
        return n == p["steps"] and len(done) == len(rows)
    except (TypeError, ValueError, IndexError, RecursionError, OverflowError):
        return False
