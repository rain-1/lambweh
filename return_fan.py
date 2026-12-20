"""Rigidity, disjoint paths and learned returns in the 45-bit case. Notes 104–105."""

import argparse
from array import array
from collections import Counter
import csv
import json
from pathlib import Path
import sys

import blc
import head_normal

DATA = Path(__file__).parent / "results/branches"
BITS = "010001101000010110000001111000011110011101010"
F, H, B, X = -1, -2, -3, -4
TARGET, OTHER, TAIL, HOLE = -5, -6, -7, -8


class App:
    """Identity equality. H x and B y z are literal lambda abbreviations."""

    __slots__ = "f", "x"

    def __init__(self, f, x):
        self.f = f
        self.x = x


def app(f, *args):
    for x in args:
        f = App(f, x)
    return f


def unpack(t, read):
    if type(t) != App:
        raise ValueError("application expected")
    read.add(t)
    return t.f, t.x


def spine(t, read):
    stack = []
    while type(t) == App:
        t, u = unpack(t, read)
        stack.append(u)
    return t, stack[::-1]


def head(t, read, allow_binders=True, limit=5000):
    """Expose one rigid head. Count actual beta steps in F,H,B notation."""
    stack = []
    steps = binders = 0
    while True:
        if type(t) == App:
            t, u = unpack(t, read)
            stack.append(u)
            continue
        if t <= X:
            return t, stack[::-1], binders, steps
        if t not in (F, H, B) or steps >= limit:
            raise ValueError("no head within budget")
        need = 1 if t == F else 3
        missing = max(0, need - len(stack))
        if missing:
            if not allow_binders:
                raise ValueError("return consumed a trailing operand")
            stack[:0] = [X] * missing
            binders += missing
        steps += (2 if t == H else 1) - missing
        x = stack.pop()
        if t == F:
            stack.extend((x, App(H, x)))
        else:
            y, z = stack.pop(), stack.pop()
            stack.append(app(B, y, z) if t == H else App(y, z))
        t = x


def source(bits=BITS):
    # Check the literal abbreviation, including the argument order.
    d, f = blc.parse(bits)
    if d != ((0, 0),) or f != (((0, (((2, ((2, (1, 0)),)),),)), 0),):
        raise ValueError("expected D F")
    return App(F, F)


def abstract(u):
    """Keep graph sharing and replace arguments at rigid variables by fresh holes."""
    memo = {}
    hole = HOLE

    def copy(t):
        nonlocal hole
        if type(t) == int:
            return t
        if t not in memo:
            if t.f == X:
                memo[t] = App(X, hole)
                hole -= 1
            else:
                memo[t] = App(copy(t.f), copy(t.x))
        return memo[t]

    return copy(u)


def infer(t):
    """Try shared subterms of the form h u (u p q) r in source order."""
    _, args, _, _ = head(t, set())
    for index, v in enumerate(args):
        h, operands = spine(v, set())
        if len(operands) != 3:
            continue
        u, y, _ = operands
        if type(y) != App or type(y.f) != App or y.f.f != u:
            continue
        w = abstract(u)
        candidate = app(h, w, app(w, TARGET, OTHER), TAIL)
        try:
            paths = discover(candidate)
        except ValueError:
            continue
        if len(paths) > 1:
            return index, candidate, paths
    raise ValueError("no repeated target")


def discover(t, limit=20000):
    """Find prefix-free paths to a parameter, beneath variable heads only."""
    todo = [((), t)]
    found = []
    for _ in range(limit):
        if not todo:
            return sorted(found)
        path, u = todo.pop()
        symbol, args = spine(u, set())
        if symbol == TARGET:
            found.append((path, len(args)))
            continue
        g, xs, _, _ = head(u, set())
        if g == X:
            todo.extend((path + (j,), v) for j, v in enumerate(xs))
    raise ValueError("unfinished fan")


def match(template, value, read):
    bindings = {}

    def visit(t, v):
        if type(t) == int and t <= TARGET:
            if bindings.setdefault(t, v) != v:
                raise ValueError("inconsistent hole")
        elif type(t) == int:
            if t != v:
                raise ValueError("different primitive")
        elif t in bindings:
            if bindings[t] != v:
                raise ValueError("missing sharing")
        else:
            bindings[t] = v
            f, x = unpack(v, read)
            visit(t.f, f)
            visit(t.x, x)

    visit(template, value)
    return bindings[TARGET]


def advance(t, pattern, index, read, first=False):
    g, args, _, k = head(t, read, allow_binders=first)
    if g != X or len(args) <= index:
        raise ValueError("missing argument")
    return match(pattern, args[index], read), k


class Rule:
    """A partial input graph and a straight-line construction over its slots."""

    def __init__(self, src, dst, read, rounds, beta):
        self.rounds, self.beta = rounds, beta
        self.pattern = []
        ids = {}

        def encode(t):
            if type(t) == int:
                return t
            if t not in ids:
                ids[t] = i = len(self.pattern)
                self.pattern.append(None)
                if t in read:
                    self.pattern[i] = (encode(t.f), encode(t.x))
            return ids[t]

        if encode(src) != 0 or self.pattern[0] is None:
            raise ValueError("no input test")
        out = array("i")

        def emit(u):
            if type(u) == int:
                return u
            if u not in ids:
                a, b = emit(u.f), emit(u.x)
                ids[u] = len(ids)
                out.append(a)
                out.append(b)
            return ids[u]

        self.result = emit(dst)
        self.out = out

    def apply(self, t, read):
        val = [None] * len(self.pattern)
        val[0] = t
        for j, pat in enumerate(self.pattern):
            if pat is None:
                continue
            u = val[j]
            if type(u) != App:
                return
            for key, w in zip(pat, (u.f, u.x)):
                if key < 0:
                    if w != key:
                        return
                elif val[key] is None:
                    val[key] = w
                elif val[key] != w:
                    return
        read.update(val[j] for j, p in enumerate(self.pattern) if p is not None)
        it = iter(self.out)
        for a, b in zip(it, it):
            val.append(App(val[a] if a >= 0 else a, val[b] if b >= 0 else b))
        return val[self.result] if self.result >= 0 else self.result


def execute(count, plan=None, progress=False):
    """Learn a list of compositions or replay only the supplied choices."""
    t = source()
    index, pattern, paths = infer(t)
    # Only the initial exposure is allowed to pass under a binder.
    t, first = advance(t, pattern, index, set(), True)
    rounds = 1
    beta = first + 1  # D F -> F F
    rules = []
    record = []
    uses = Counter(i for row in (plan or []) for i in row)

    def attempt(t, read, which=None):
        if which is not None and (type(which) != int or not -1 <= which < len(rules)):
            raise ValueError("invalid rule index")
        for i in (range(len(rules) - 1, -1, -1) if which is None else [which]):
            if i == -1:
                break
            r = rules[i]
            v = r.apply(t, read)
            if v is not None:
                return v, r.rounds, r.beta, i
            if which is not None:
                raise ValueError("rule does not match")
        if which is None:
            return
        v, b = advance(t, pattern, index, read)
        return v, 1, b, -1

    for j in range(count):
        src = t
        read = set()
        steps = []
        if plan is not None:
            if not plan[j]:
                raise ValueError("empty composition")
            n = k = 0
            for i in plan[j]:
                t, length, m, _ = attempt(t, read, i)
                n += length
                k += m
                uses[i] -= 1
                if i >= 0 and not uses[i]:
                    rules[i] = None
            steps = plan[j]
            r = Rule(src, t, read, n, k) if uses[j] else None
        else:
            first_step = attempt(t, read)
            if not first_step:
                t, n, k, i = attempt(t, read, -1)
                steps.append(i)
            else:
                t, n, k, i = first_step
                steps.append(i)
                t, length, m, i = attempt(t, read) or attempt(t, read, -1)
                n += length
                k += m
                steps.append(i)
            r = Rule(src, t, read, n, k)
            for _ in range(50):
                extra = set()
                hit = attempt(t, extra)
                if not hit:
                    break
                v, length, m, i = hit
                q = Rule(src, v, read | extra, n + length, k + m)
                if len(q.pattern) > len(r.pattern):
                    break
                steps.append(i)
                read.update(extra)
                t, n, k, r = v, n + length, k + m, q
        rules.append(r)
        record.append(steps)
        rounds += n
        beta += k
        if progress and j % 50 == 0:
            print(j, rounds, len(r.out) // 2 if r else 0, flush=True)
    stats = dict(
        rounds=rounds,
        wide_beta=beta,
        primitives=sum(row.count(-1) for row in record) + 1,
        paths=len(paths),
        depths=sorted(Counter(len(p) for p, _ in paths).items()),
    )
    return dict(bits=BITS, stats=stats, plan=record)


def profile():
    t = blc.parse(BITS)
    root, kids = head_normal.expose((t, ()), 10000)
    _, args, d, k = head(source(), set())
    if (k + 1, d, len(args)) != (root.head_steps, root.binders, root.arguments):
        raise ValueError("root mismatch")
    rows = []
    for i, (v, u) in enumerate(zip(kids, args), 1):
        sig, xs = head_normal.expose(v, 10000, 1)
        g, ys, d, k = head(u, set())
        if (k, d, len(ys)) != (sig.head_steps, sig.binders, sig.arguments):
            raise ValueError(i)
        rows.append((i, *sig, int(bool(xs) and xs[0] is kids[0])))
    return rows


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--learn", type=int, help="write a new plan with this many rules")
    args = cli.parse_args()
    sys.setrecursionlimit(20000)
    path = DATA / "returns45.json"
    children = DATA / "children45.csv"
    rows = [("child", *head_normal.Signature._fields, "first_is_child_1"), *profile()]
    if args.learn:
        result = execute(args.learn, progress=True)
        path.write_text(json.dumps(result, indent=1) + "\n")
        with children.open("w") as f:
            csv.writer(f, lineterminator="\n").writerows(rows)
    else:
        saved = json.loads(path.read_text())
        plan = saved["plan"]
        result = execute(len(plan), plan)
        with children.open() as f:
            if list(csv.reader(f)) != [list(map(str, row)) for row in rows]:
                raise ValueError("profile mismatch")
        if json.loads(json.dumps(result)) != saved:
            raise ValueError("plan mismatch")
    print(result["stats"])
