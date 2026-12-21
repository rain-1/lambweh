"""Exact argument transformations for a ternary family. See note 102."""

from functools import cache
from typing import NamedTuple

from graph_families import advance, front
from growth_graph import Graph

# Extra inputs consumed by the six beta identities, after the main argument.
EXTRA = (2, 3, 5, 9, 14, 27)
COST = (12, 21, 37, 71, 113, 223)
GAIN = (1, 2, 1, 4, 1, 8)


class Stats(NamedTuple):
    heads: int
    beta: int
    binders: int

    def __add__(self, other):
        return Stats(*(x + y for x, y in zip(self, other, strict=True)))


def capacity(w):
    return 1 + sum(EXTRA[int(d)] for d in w)


def arity(w):
    return 1 + sum(GAIN[int(d)] for d in w)


def schedule(d, u):
    if d == "1":
        return ("0" + u,)
    if d == "3":
        return ("02" + u, "12" + u)
    if d == "5":
        return tuple(prefix + "4" + u for prefix in ("02", "12", "03", "13"))
    return ()


@cache
def stats(w, r=0, prefix_beta=0):
    """Count through the return to an arbitrary control, without building any tail."""
    if not 0 <= r <= capacity(w):
        raise ValueError("outside capacity")
    if not w:
        return Stats(1, 1 + r + prefix_beta, 1 - r)
    d, u = w[0], w[1:]
    k = EXTRA[int(d)]
    missing = max(0, k - r)
    out = Stats(0, COST[int(d)] - missing, missing) + stats(
        u, max(0, r - k), prefix_beta
    )
    n = arity(u) + 1
    for extra, lower in zip(
        {"1": [0], "3": [1, 0], "5": [2, 0, 1, 0]}.get(d, []),
        schedule(d, u),
        strict=True,
    ):
        n += extra
        out += pair_stats(lower, n, prefix_beta)
        n = arity(lower) + 1
    return out


def pair_stats(w, r, prefix_beta=0):
    return (
        Stats(0, 11, 0) + stats(w, r, prefix_beta) + stats(w, arity(w) - 1, prefix_beta)
    )


class Machine:
    def __init__(self, m, k):
        self.m = m
        self.k = k
        self.f = m.close(((0, (0, ((1, (((2, (1, 0)),),)),))),), {})
        self.hcode = m.nodes[self.f][0][0][1][1]
        self.bcode = self.hcode[0][1]
        r = self.B(self.H(self.H(self.f)))
        l = self.B(self.J(self.H(self.f)))
        z = self.B(self.J(self.f))
        self.letters = (
            self.H(r),
            self.J(r),
            self.H(l),
            self.J(l),
            self.H(z),
            self.J(z),
        )
        self.outputs = []
        self.memo = {"": self.B(k)}

    def app(self, x, *args):
        for a in args:
            x = self.m.node(None, (x, a))
        return x

    def B(self, x):
        return self.m.node(self.bcode, (x,))

    def H(self, x):
        return self.m.node(self.hcode, (x,))

    def J(self, x):
        return self.app(x, self.H(x))

    def D(self, x):
        return self.B(self.B(x))

    def Q(self, x):
        return self.J(self.D(x))

    def word(self, w):
        if w not in self.memo:
            self.memo[w] = self.app(self.letters[int(w[0])], self.word(w[1:]))
        return self.memo[w]

    def packet(self, u, a, b, c, d, e):
        """One fixed suspended payload, common to digits 2 and 3."""
        h, j = self.letters[:2]
        v = self.app(self.Q(self.app(h, u)), self.app(self.Q(self.app(j, u)), a, b), c)
        return self.app(v, self.app(self.Q(self.app(self.B(u), v)), d, e))

    def double(self, u, *xs):
        if len(xs) != 14:
            raise ValueError("expected fourteen arguments")
        v = self.packet(
            self.app(self.letters[2], u),
            self.packet(self.app(self.letters[3], u), *xs[:5]),
            *xs[5:9],
        )
        return self.app(v, self.packet(self.app(self.B(u), v), *xs[9:]))

    def pieces(self, d, u, a, ys):
        """Transform the leading arguments. Concatenation is performed by the caller."""
        if d == "0":
            return a, (self.app(self.Q(self.app(self.B(u), a)), *ys),)
        if d == "1":
            b, c, e = ys
            v = self.app(self.Q(self.app(self.letters[0], u)), a, b)
            return v, (self.app(self.Q(self.app(self.B(u), v)), c, e),)
        if d == "2":
            return a, (self.packet(self.app(self.B(u), a), *ys),)
        if d == "3":
            t = self.app(self.letters[2], u)
            b, c, e, f, *back = ys
            v = self.app(
                self.Q(self.app(self.letters[0], t)),
                self.app(self.Q(self.app(self.letters[1], t)), a, b),
                c,
            )
            x = self.app(self.Q(self.app(self.B(t), v)), e, f)
            return v, (x, self.packet(self.app(self.B(u), self.app(v, x)), *back))
        if d == "4":
            return a, (self.double(self.app(self.B(u), a), *ys),)
        if d == "5":
            v = self.double(self.app(self.letters[4], u), a, *ys[:13])
            return v, (self.double(self.app(self.B(u), v), *ys[13:]),)
        raise ValueError(d)

    def send(self, w, a, tail):
        """Emit the last children until control returns to a. Do not inspect a."""
        if len(tail) > capacity(w):
            raise ValueError("outside capacity")
        if not w:
            row = tail or (0,)
            self.outputs.append(self.app(a, *row))
            return row
        d, u = w[0], w[1:]
        n = EXTRA[int(d)]
        ys = tail[:n] + (0,) * max(0, n - len(tail))
        v, ts = self.pieces(d, self.word(u), a, ys)
        pending = ts + self.send(u, self.app(v, *ts), tail[n:])
        for lower in schedule(d, u):
            v, b, extra = self.pop_pair(lower, v)
            pending = self.pair(lower, v, b, extra + pending)
        if v != a:
            raise ValueError("control mismatch")
        return pending

    def pair(self, w, a, b, tail):
        """Q(T_w) a b followed by tail. Return the stack for a."""
        t = self.word(w)
        s = self.send(w, self.app(self.H(self.D(t)), a, b), tail)
        r = self.send(w, self.app(self.B(a), b, s[0]), s[1:])
        return (self.app(b, s[0]), *r)

    def pop_pair(self, w, x):
        h, *s = front(self.m, (x,))
        if len(s) < 3 or self.app(h, s[0]) != self.Q(self.word(w)):
            raise ValueError("missing pair")
        return s[1], s[2], tuple(s[3:])

    def ladder(self, seed, prefix_beta=0):
        """Infer nested Q words and carry their actual arguments across separators."""
        x = seed
        rows = []
        while True:
            h, *s = front(self.m, (x,))
            if h <= 0 or len(s) < 3 or self.m.nodes[h][0] != self.bcode:
                break
            b = self.m.nodes[h][1][0]
            if b <= 0 or self.m.nodes[b][0] != self.bcode or s[0] != self.H(h):
                break
            t = self.m.nodes[b][1][0]
            digits = []
            while t > 0 and self.m.nodes[t][0] is None:
                letter, t = self.m.nodes[t][1]
                if letter not in self.letters:
                    return x, rows
                digits.append(str(self.letters.index(letter)))
            w = "".join(digits)
            if t != self.word("") or len(s) - 3 > capacity(w):
                break
            _, a, b, *tail = s
            ys = self.pair(w, a, b, tuple(tail))
            rows.append((w, len(tail), len(ys), pair_stats(w, len(tail), prefix_beta)))
            x = self.app(a, *ys)
        return x, rows


def stop(m, x, budget=512):
    """Follow actual head contractions to a rigid variable or a blocked hole."""
    s = front(m, (x,))
    n = 0
    while s[0] > 0:
        if n >= budget or len(s) < 2:
            raise ValueError("not a bounded head reduction")
        s, _ = advance(m, s, -1, True)
        n += 1
    return n, s


def check_identities():
    m = Graph()
    p = Machine(m, -1)
    u, a, b, c = -1, -2, -3, -4
    for i, op in enumerate(p.letters):
        xs = tuple(range(-3, -3 - EXTRA[i], -1))
        v, ts = p.pieces(str(i), u, a, xs)
        if stop(m, p.app(op, u, a, *xs)) != (COST[i], (u, p.app(v, *ts))):
            raise ValueError("wrong digit formula")
    for x, n, y in (
        (p.app(p.Q(u), a, b), 4, p.app(p.H(p.D(u)), a, b)),
        (p.app(p.H(p.D(u)), a, b, c), 5, p.app(p.B(a), b, c)),
        (p.app(p.B(a), b, c), 2, None),
    ):
        if stop(m, x) != (n, (u, y) if y is not None else (a, p.app(b, c))):
            raise ValueError("wrong pair formula")
    return True


def check_packets():
    """Two symbolic identities used when discarding the last two siblings."""
    m = Graph()
    p = Machine(m, 0)
    for t, count, steps, build in [
        (p.J(p.H(p.f)), 5, 32, p.packet),
        (p.J(p.f), 14, 108, p.double),
    ]:
        xs = range(-2, -2 - count, -1)
        if stop(m, p.app(t, -1, *xs)) != (steps, (-1, build(-1, *xs))):
            raise ValueError("packet identity")
    return True


def verify_patterns():
    """Reconstruct note 101 by formulas and read off dependencies at both separators."""
    import json
    from pathlib import Path

    from graph_returns import block, canonical, instantiate, unpack

    file = Path(__file__).parent / "results/graph-profile.json"
    rules = json.loads(file.read_text())[-1]["returns"]["rules"]
    m = Graph()

    @cache
    def support(i):
        if i < 0:
            return frozenset([i]) if i < -22 else frozenset()
        return frozenset().union(*(support(c) for c in m.nodes[i][1]))

    def name(i):
        return (
            "".join(chr(97 - j - 23) for j in sorted(support(i), reverse=True)) or "-"
        )

    previous = None
    data = []
    for row in rules:
        width = row["width"]
        seed = unpack(m, row["pattern"])
        prefix = block(m, seed, 1)[0][-1][:-1]
        *prefix, x = canonical(m, (*prefix, seed))
        # Read B K at the bottom of the first Q word.
        h = front(m, (x,))[0]
        t = m.nodes[m.nodes[h][1][0]][1][0]
        while m.nodes[t][0] is None:
            t = m.nodes[t][1][1]
        k = m.nodes[t][1][0]
        cost, head = stop(m, k)
        if head != (0, *prefix):
            raise ValueError("not a rigid common prefix")
        p = Machine(m, k)
        result, rows = p.ladder(x, cost)
        proof = block(m, x, width)
        if [(*prefix, q) for q in p.outputs] != [s for _, _, s in proof]:
            raise ValueError("wrong suspensions")
        n, last = stop(m, p.outputs[-1])
        if last != front(m, (result,)) or last[0] != -23:
            raise ValueError("wrong exit")
        total = sum((r[-1] for r in rows), Stats(0, 0, 0))
        if total != Stats(width, row["beta"] + n, row["binders"]):
            raise ValueError("wrong cost")
        substitutions = []
        if previous:
            old, w, free = previous
            for i in [0, w + 1, 2 * (w + 1)]:
                sample = x if not i else p.outputs[i - 1]
                replay = instantiate(m, old, sample, [(0, 0, range(-1, -free - 1, -1))])
                if not replay or replay[0][2][:22] != tuple(range(-1, -23, -1)):
                    raise ValueError("changed common parameters")
                substitutions.append([name(q) for q in replay[0][2][22:]])
        data.append(
            {
                "width": width,
                "pairs": rows,
                "tail_steps": n,
                "dependencies": substitutions,
            }
        )
        previous = x, width, row["free_after_unification"]
    return data


def verify_input(m, stack):
    """Run after the first variable head of the 44-bit input, from graph_profile."""
    from graph_returns import block

    siblings = tuple(reversed(stack))
    x = siblings[-1]
    h = front(m, (x,))[0]
    t = m.nodes[m.nodes[h][1][0]][1][0]
    while m.nodes[t][0] is None:
        t = m.nodes[t][1][1]
    k = m.nodes[t][1][0]
    p = Machine(m, k)
    cost, head = stop(m, k)
    if head != (0, *siblings[:-1]) or cost != 16:
        raise ValueError("prefix mismatch")
    if p.app(p.double(p.B(k), *([0] * 14)), 0) != x:
        raise ValueError("wrong packet")
    if block(m, p.app(p.J(p.f), p.B(k)), 1) != [(126, 111, siblings)]:
        raise ValueError("short reconstruction")
    y, rows = p.ladder(x, cost)
    raw = block(m, x, 81)
    if [(*siblings[:-1], q) for q in p.outputs] != [s for _, _, s in raw[:80]]:
        raise ValueError("wrong returns")
    if len(raw[80][-1]) != 8 or front(m, (y,)) != (0, *raw[80][-1]):
        raise ValueError("wrong final arguments")
    return rows


if __name__ == "__main__":
    import argparse
    import json

    from graph_profile import profile

    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--from-bits", action="store_true")
    args = cli.parse_args()
    check_identities()
    check_packets()
    print(json.dumps(verify_patterns()))
    if args.from_bits:
        print(profile(checkpoints=(1100000,), analyze=verify_input)[-1]["returns"])
