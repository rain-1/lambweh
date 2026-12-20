"""Inductive stack summaries for the binomial fan, note 107. Python 3.10+."""

from functools import cache
from itertools import product
import json
from typing import NamedTuple
import sys

import return_fan as rf

F, H, B, X = -1, -2, -3, 0
ARGS = tuple(range(-5, -19, -1))
WRAP, ANY = -30, -31
PARAM = tuple(range(-100, -108, -1))
T, Y = PARAM[-2:]
WIDTH = 7
DATA = rf.DATA.parent / "fans"
PLAN = DATA / "fan.json"


def check(ok, why):
    if not ok:
        raise ValueError(why)


class Graph:
    """Positive IDs are interned applications. (WRAP,v) is a context, not an application."""

    def __init__(self):
        self.nodes = [None]
        self.ids = {}
        self.open = [False]

    def free(self, v):
        return self.open[v] if v > 0 else v in ARGS

    def app(self, f, x):
        key = (f, x)
        if key not in self.ids:
            self.ids[key] = len(self.nodes)
            self.nodes.append(key)
            self.open.append(self.free(f) or self.free(x))
        return self.ids[key]

    def pair(self, t):
        check(t > 0, "expected syntax")
        return self.nodes[t]

    def split(self, t):
        f, x = self.pair(t)
        check(f != WRAP, "opaque context")
        return f, x

    def compose(self, y, z):
        return self.app(self.app(B, y), z)

    def operands(self, t, f, n):
        out = []
        for _ in range(n):
            t, x = self.split(t)
            out.append(x)
        check(t == f, "wrong operator")
        return out[::-1]

    def instantiate(self, v, env):
        if not self.free(v):
            return v
        if v not in env:
            f, x = self.pair(v)
            env[v] = (
                self.app(f, self.instantiate(x, env))
                if f == WRAP
                else self.app(self.instantiate(f, env), self.instantiate(x, env))
            )
        return env[v]

    def exact(self, t):
        todo = [t]
        seen = set()
        while todo:
            u = todo.pop()
            if u == ANY:
                return False
            if u > 0 and u not in seen:
                seen.add(u)
                todo.extend(self.pair(u))
        return True

    def target(self, w):
        # The exact template verified by check_paths. Only J,P,Q,R can vary.
        u, v, _ = self.operands(w, H, 3)
        check(self.exact(u), "unknown sharing")
        target, _ = self.operands(v, u, 2)
        hc, m = self.operands(u, B, 2)
        hf = self.app(H, F)
        c = self.compose(self.app(H, hf), hf)
        check(hc == self.app(H, c), "wrong C")
        (fx,) = self.operands(m, c, 1)
        (xj,) = self.operands(fx, F, 1)
        self.operands(xj, X, 1)
        return target


def check_paths():
    # Replay the universal lemma, including every choice of eight optional edges.
    hf = rf.App(rf.H, F)
    c = rf.app(rf.B, rf.App(rf.H, hf), hf)
    u = rf.app(rf.B, rf.App(rf.H, c), rf.App(c, rf.App(rf.F, rf.App(rf.X, rf.HOLE))))
    w = rf.app(rf.H, u, rf.app(u, rf.TARGET, rf.OTHER), rf.TAIL)
    blocks = [
        tuple(i for i, b in zip((7, 6, 5, 4), bits) if b) + (3,)
        for bits in product([0, 1], repeat=4)
    ]
    check(
        rf.discover(w) == sorted((x + y, 2) for x in blocks for y in blocks),
        "fan paths",
    )


class Linear(tuple):
    """Round counts in the step proof. Eight effects, prefix cost, constant."""

    @staticmethod
    def basis(i):
        return Linear(int(i == j) for j in range(10))

    def __bool__(self):
        return any(self)

    def __add__(self, other):
        if isinstance(other, int):
            return Linear((*self[:-1], self[-1] + other))
        return Linear(map(int.__add__, self, other))

    __radd__ = __add__

    def at(self, x):
        return sum(a * b for a, b in zip(self, x, strict=True))


class Effect(NamedTuple):
    need: int
    outputs: tuple
    rounds: int | Linear

    def map(self, fn):
        return Effect(self.need, tuple(map(fn, self.outputs)), self.rounds)


def run(g, rules, t, stack, stop=None, opening=False):
    """Stop at a formal argument or a requested control term, before using its rule."""
    steps = rounds = opened = 0
    s = list(stack)
    while steps < 20000:
        if t == stop or t in ARGS:
            check(opened == int(opening), "outer binder count")
            return t, s, rounds, steps
        steps += 1
        if t in rules:
            e = rules[t]
            check(len(s) >= e.need, "short stack at summary")
            env = dict(zip(ARGS, s[: e.need]))
            t = s[0]
            tail = [] if e.rounds else s[e.need :]
            s = [g.instantiate(v, env) for v in e.outputs] + tail
            rounds += e.rounds
        elif t > 0:
            t, x = g.split(t)
            s.insert(0, x)
        elif t == X:
            check(len(s) >= 4, "short rigid spine")
            t = g.target(s[3])
            rounds += 1
            s = []
        elif t in (F, H, B):
            need = 1 if t == F else 3
            if len(s) < need:
                check(
                    opening and not opened and not rounds and len(s) == need - 1,
                    "unjustified binder",
                )
                opened = 1
                s.append(X)
            if t == F:
                t = s[0]
                s.insert(0, g.app(H, t))
            else:
                op = t
                t, y, z, *s = s
                s.insert(0, g.compose(y, z) if op == H else g.app(y, z))
        else:
            raise ValueError(f"unproved head {t}")
    raise ValueError("summary search budget exhausted")


def derive(g, rules, t, k):
    check(1 <= k <= len(ARGS), "arity")
    v, s, n, _ = run(g, rules, t, ARGS[:k])
    check(v == ARGS[0], "expected first argument")
    # Without a reset the exact output length is needed to append the caller's stack.
    return Effect(k, tuple(s[:WIDTH] if n else s), n)


def skeleton(plan):
    """Check all base rules bottom up. No saved outputs or step counts."""
    g = Graph()
    ids = {v: v for v in (F, H, B, X)}
    arity = {}
    for i, f, x, k in plan["nodes"]:
        check(i > 0 and i not in ids and f in ids and x in ids, "graph order")
        ids[i] = g.app(ids[f], ids[x])
        arity[ids[i]] = k
    old = tuple(ids[i] for i in plan["old"])
    new = tuple(ids[i] for i in plan["next"])
    prefix = ids[plan["prefix"]]
    entry = ids[plan["entry"]]
    check(
        len(set(old)) == len(set(new)) == len(old) == len(new) == len(PARAM),
        "state variables",
    )
    check(prefix == g.app(B, old[-1]), "first wrap")
    base = set()

    def visit(t):
        if t > 0 and t not in base:
            base.add(t)
            for x in g.split(t):
                visit(x)

    visit(old[-2])
    check(set(old) <= base, "unbound parameter")
    rules = {}
    for t, k in arity.items():
        if t in base and k:
            rules[t] = derive(g, rules, t, k)
    check(all(rules[t].rounds for t in old), "initial effects")
    # Actual source, through the unique opening, up to the seed call.
    _, s, n, _ = run(g, {}, g.app(F, F), [], entry, True)
    check(s and s[0] == g.app(H, entry) and n == 0, "seed")
    _, s, n, j = run(g, rules, entry, s[:1], old[-2])
    check(n > 0, "empty seed")
    state = {p: rules[t] for p, t in zip(PARAM, old)}
    state[0] = Effect(0, tuple(g.operands(s[0], B, 2)), 0)
    print("Seed", n, "rounds in", j, "instructions")
    check(state[Y].need == 1, "prefix must be unary")
    # Make the template language explicit. Every parameter denotes a closed
    # graph over F,H,B,X (closed here means free of formal arguments).
    abstract = dict(zip(old, PARAM))

    @cache
    def lift(t):
        if t <= 0:
            return t
        if t in abstract:
            return abstract[t]
        f, x = g.split(t)
        return g.app(WRAP if f == prefix else lift(f), lift(x))

    initial = {v: e.map(lift) for v, e in state.items()}
    constructors = [(lift(t), k) for t, k in arity.items() if t not in base]
    nxt = tuple(map(lift, new))
    # Only use constant rules whose inputs and outputs are literally fixed.
    fixed = {t: e for t, e in rules.items() if lift(t) == t and e.map(lift) == e}
    return g, initial, constructors, nxt, fixed, n


def transfer(g, state, constructors, nxt, fixed):
    rules = {
        **fixed,
        **{v: state[v]._replace(rounds=Linear.basis(i)) for i, v in enumerate(PARAM)},
    }
    prefix = Linear.basis(8)
    # The prefix is a nonempty right-nested chain of unary effects. Only
    # the last effect's output survives when another unary effect follows.
    extension = g.app(B, nxt[-1])
    for u, k in constructors:
        if u in rules:
            continue
        f, x = g.pair(u)
        if f == WRAP:
            check(
                g.split(x)[0] == extension
                and rules[nxt[-1]].need == 1
                and rules[nxt[-1]].rounds,
                "bad extension",
            )
            e = rules[x]
            check(e.need == 1 and e.rounds, "unsafe tail removal")
            rules[u] = e._replace(rounds=prefix + e.rounds)
        else:
            rules[u] = derive(g, rules, u, k)
    check(all(rules[t].rounds for t in nxt), "empty next effect")
    # Entry and exit are T (B a b), up to arbitrary trailing operands.
    _, s, n, j = run(g, rules, T, [g.compose(*state[0].outputs)], nxt[-2])
    check(
        n and all(rules[t].need == state[v].need for t, v in zip(nxt, PARAM)),
        "unproductive or changed effects",
    )
    a, b = g.operands(s[0], B, 2)
    rename = dict(zip(nxt, PARAM))

    @cache
    def lower(t):
        if t in rename:
            return rename[t]
        if t in PARAM:
            return ANY
        if t <= 0:
            return t
        f, x = g.pair(t)
        if f == WRAP:
            if x > 0 and g.pair(x)[0] == extension:
                return g.app(WRAP, lower(g.pair(x)[1]))
            return ANY
        return g.app(lower(f), lower(x))

    out = {v: rules[t].map(lower) for t, v in rename.items()}
    out[0] = Effect(0, (lower(a), lower(b)), 0)
    lower.cache_clear()
    rows = [out[v].rounds for v in PARAM]
    rows.extend([prefix + rules[nxt[-1]].rounds, Linear.basis(9), n])
    return out, j, [Linear([0] * 9 + [r]) if isinstance(r, int) else r for r in rows]


def widen(g, state, out):
    """Keep common syntax. ANY denotes an arbitrary term independently at each use."""

    @cache
    def common(u, v):
        if u == v:
            return u
        if u <= 0 or v <= 0 or common.cache_info().currsize > 200000:
            return ANY
        a, b = g.pair(u)
        x, y = g.pair(v)
        if (a == WRAP) != (x == WRAP):
            return ANY
        return g.app(common(a, x), common(b, y))

    result = {}
    for k, e in state.items():
        r = out[k]
        check(e.need == r.need and len(e.outputs) <= len(r.outputs), "changed arity")
        result[k] = e._replace(outputs=tuple(map(common, e.outputs, r.outputs)))
    common.cache_clear()
    return result


def includes(g, state, out):
    """Check the final induction independently of the widening heuristic."""

    @cache
    def covers(x, y):
        if x == ANY or x == y:
            return True
        if x <= 0 or y <= 0:
            return False
        a, b = g.pair(x)
        u, v = g.pair(y)
        return (a == WRAP) == (u == WRAP) and covers(a, u) and covers(b, v)

    for k, e in state.items():
        r = out[k]
        check(
            e.need == r.need
            and len(e.outputs) <= len(r.outputs)
            and all(map(covers, e.outputs, r.outputs)),
            "not closed",
        )
    covers.cache_clear()


def prove(plan, bits=rf.BITS):
    rf.source(bits)
    check_paths()
    sys.setrecursionlimit(max(20000, sys.getrecursionlimit()))
    g, state, constructors, nxt, fixed, seed = skeleton(plan)
    initial = [state[v].rounds for v in PARAM] + [state[Y].rounds, 1]
    base = state
    for i in range(12):
        out, steps, rows = transfer(g, state, constructors, nxt, fixed)
        new = widen(g, state, out)
        print(
            "Pass",
            i + 1,
            steps,
            "instructions. Changed",
            sum(new[k] != state[k] for k in state),
            "patterns",
        )
        if new == state:
            includes(g, state, base)
            includes(g, state, out)
            return dict(seed=seed, initial=initial, matrix=rows[:-1], gap=rows[-1])
        state = new
    raise ValueError("no inductive invariant")


def recurrence(data):
    """Prove the affine identity for all gaps, including the first one."""
    matrix = data["matrix"]
    x = data["initial"]
    gap = data["gap"]

    def advance(row):
        return Linear(row.at(col) for col in zip(*matrix))

    a = 27006147027727
    r1 = advance(gap)
    r2 = advance(r1)
    residual = Linear(u - (2 * a + 1) * v - a * w for u, v, w in zip(r2, r1, gap))
    # The residual becomes a fixed row after one step.
    fixed = advance(residual)
    check(advance(fixed) == fixed and residual.at(x) == fixed.at(x), "gap identity")
    return gap.at(x), r1.at(x), 2 * a + 1, a, residual.at(x)


if __name__ == "__main__":
    ledger = json.loads((DATA / "proofs.json").read_text())
    check(
        ledger == [dict(input=rf.BITS, mode="full", verdict="diverge", plan=PLAN.name)],
        "unexpected ledger",
    )
    result = prove(json.loads(PLAN.read_text()), ledger[0]["input"])
    saved = json.loads((DATA / "clock.json").read_text())
    check(json.loads(json.dumps(result)) == saved, "clock mismatch")
    print("Gap recurrence", recurrence(result))
    print("Full normalization diverges")
