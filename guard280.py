"""Right-guarded feedback words. See report 280."""
import argparse
import csv
import io
from collections import Counter
from pathlib import Path

import blc


def is_lam(t):
    return type(t) is tuple and len(t) == 1


def used(t, i=0):
    if type(t) is int:
        return i == t
    if len(t) == 1:
        return used(t[0], i+1)
    return used(t[0], i) or used(t[1], i)


def nonerasing(t):
    if type(t) is int:
        return True
    if len(t) == 1:
        return used(t[0]) and nonerasing(t[0])
    return nonerasing(t[0]) and nonerasing(t[1])


def rule(t):
    """H x = x^s (lambda y z. P(x,y) z). Read P outermost first."""
    if not is_lam(t):
        return
    b = t[0]
    s = 0
    while type(b) is tuple and len(b) == 2 and b[0] == 0:
        s += 1
        b = b[1]
    if not (s and is_lam(b) and is_lam(b[0])):
        return
    p, e = "", b[0][0]
    while type(e) is tuple and len(e) == 2 and e[0] in (1, 2):
        p += "x" if e[0] == 2 else "y"
        e = e[1]
    if e == 0 and p.endswith("y") and "x" in p:
        return p, s


def subs(t):
    yield t
    if type(t) is tuple:
        for x in t:
            yield from subs(x)


class Unknown(Exception):
    pass


class Trap(Exception):
    pass


# A word is a tuple of letters. 0 denotes H. A tuple denotes B(payload).
# A function denotes a closure from outside the feedback alphabet.
def pure(w):
    return all(x == 0 or type(x) is tuple and pure(x) for x in w)


def obstruction(w):
    if 0 not in w or not pure(w):
        return None
    if w.count(0) >= 2:
        return "double"
    if any(0 in letter for letter in w[w.index(0)+1:]):
        return "guard"


def scan_full(t, h, budget=30000):
    """Search a nonerasing term with one distinguished closed primitive h."""
    p, s = rule(h)
    steps = 0

    def spend(n):
        nonlocal steps
        steps += n
        if steps > budget:
            raise Unknown

    def mul(w, v):
        for a in reversed(w):
            spend(1)
            if a == 0:
                why = obstruction(v)
                if why:
                    raise Trap(why, steps)
                x, v = v, (v,)
                for _ in range(s):
                    v = mul(x, v)
            elif type(a) is tuple:
                spend(len(p)*(len(a)+len(v)))
                v = sum((a if c == "x" else v for c in p), ())
            else:
                v = a(v)
        return v

    def expr(u, env):
        spend(1)
        if u == h:
            return (0,)
        if type(u) is int:
            if u >= len(env):
                raise Unknown
            return env[u]
        if is_lam(u):
            if u == (0,):
                return ()
            return (lambda v: expr(u[0], (v,)+env),)
        if right_first:
            v = expr(u[1], env)
            return mul(expr(u[0], env), v)
        return mul(expr(u[0], env), expr(u[1], env))

    # A free variable can block one traversal. Try the other operand first.
    for right_first in (True, False):
        steps = 0
        try:
            expr(t, ())
        except (Unknown, RecursionError):
            pass


def reductions(t, limit=8):
    """Head reductions of a closed term; no binder crossing."""
    for _ in range(limit+1):
        yield t
        stack = []
        u = t
        while type(u) is tuple and len(u) == 2:
            stack.append(u[1])
            u = u[0]
        if not stack or not is_lam(u):
            return
        t = blc.subst(u[0], stack.pop())
        while stack:
            t = t, stack.pop()
        if sum(1 for _ in subs(t)) > 250:
            return


def force(t, h, reserve=0, budget=30000):
    """Prove weak-head failure by following only calls with enough operands."""
    pattern, s = rule(h)
    simple = pattern[0] == "y"
    if not simple and not (pattern in ("xy", "xyy") and s == 1):
        raise Unknown
    steps = 0

    def spend(n):
        nonlocal steps
        steps += n
        if steps > budget:
            raise Unknown

    def letter(a):
        if a == 0:
            return 0, 1
        if simple:
            return 1, 0
        d, g = rank(a)
        return d+1, g

    def rank(w):
        # Minimum spare operands and guaranteed gain on the demanded input.
        d = g = 0
        for a in w:
            x, y = letter(a)
            d = max(d, x-g)
            g += y
        return d, g

    def mul(w, v, b):
        d, g = rank(w)
        if b < d:
            raise Unknown
        for a in reversed(w):
            spend(1)
            g -= letter(a)[1]
            if a == 0:
                need = 1 if simple else rank(v)[0]
                why = obstruction(v)
                if b+g >= need and why:
                    raise Trap(why, steps)
                x, v = v, (v,)
                # Before spending the gain from outer copies, pay for the first.
                if b+g < rank(x)[0]:
                    raise Unknown
                for j in reversed(range(s)):
                    v = mul(x, v, b+g+j*rank(x)[1])
            else:
                spend(len(pattern)*(len(a)+len(v)))
                v = sum((a if c == "x" else v for c in pattern), ())
        return v

    def expr(u, b):
        spend(1)
        if u == h:
            return (0,)
        if u == (0,):
            return ()
        if type(u) is not tuple or len(u) == 1:
            raise Unknown
        w = expr(u[0], b+1)
        d, g = rank(w)
        if b < d:
            raise Unknown
        return mul(w, expr(u[1], b+g), b)

    expr(t, reserve)


def expose(t, h):
    """Reduce only operator-position redexes outside the selected H alphabet."""
    if t == h or is_lam(t):
        return t
    a, b = t
    if is_lam(a) and a != h:
        return blc.subst(a[0], b)
    return expose(a, h), expose(b, h)


def routes(v, h):
    for i in range(5):
        yield i, v
        v2 = expose(v, h)
        if v2 == v or sum(1 for _ in subs(v2)) > 250:
            return
        v = v2


def proof(t):
    """For a closed AST, return the first head witness or fallback full witness."""
    full = None
    for steps, v in enumerate(reductions(t)):
        for h in dict.fromkeys(u for u in subs(v) if rule(u)):
            p, s = rule(h)
            for i, x in routes(v, h):
                try:
                    force(x, h)
                except (Unknown, RecursionError):
                    pass
                except Trap as e:
                    return "head", p, s, steps, i, *e.args
                if full is None:
                    z = x
                    while is_lam(z):
                        z = z[0]
                    if not nonerasing(z):
                        continue
                    try:
                        scan_full(z, h)
                    except (Unknown, RecursionError):
                        pass
                    except Trap as e:
                        full = "full", p, s, steps, i, *e.args
    return full



def numeral(t):
    if is_lam(t) and is_lam(t[0]):
        v = t[0][0]
        n = 0
        while type(v) is tuple and len(v) == 2 and v[0] == 1:
            v = v[1]
            n += 1
        if n >= 2 and v == 0:
            return True
    return False


INPUT = Path("results/paper270/holdouts.csv")
OUTPUT = Path("results/guards280.csv")
REMAINING = Path("results/remaining280.csv")


def replay():
    with INPUT.open(newline="") as f:
        rows = list(csv.DictReader(f))
    out = io.StringIO()
    writer = csv.writer(out, lineterminator="\n")
    writer.writerow(("bits", "row", "input", "padded_from", "head", "full",
                     "pattern", "s", "head_steps", "exposure_passes", "trap", "work"))
    eligible, hits, padded = Counter(), Counter(), Counter()
    seen = set()
    for r in rows:
        src, bits = r["input"], int(r["bits"])
        t = blc.parse(src)
        if src in seen or len(src) != bits or r["full"] != "unknown":
            raise ValueError(r)
        seen.add(src)
        if any(numeral(u) for u in subs(t)):
            raise ValueError("unexpected literal Church numeral in archive")
        if any(rule(u) for u in subs(t)):
            eligible[bits] += 1
        answer = proof(t)
        if not answer:
            continue
        kind, *witness = answer
        if r["head"] != ("unknown" if kind == "head" else "halt"):
            raise ValueError(("check head status", r))
        head = "diverge" if kind == "head" else "halt"
        hits[bits, head] += 1
        if r["padded_from"]:
            padded[bits] += 1
        writer.writerow((bits, r["row"], src, r["padded_from"], head, "diverge", *witness))
    print(len(rows), "sources, none contains a Church literal >= 2")
    print("literal H in source", sorted(eligible.items()))
    print("hits by width and head verdict", sorted(hits.items()))
    print(sum(hits.values()), "new full negatives including padding", sorted(padded.items()))
    return out.getvalue().encode()


def remaining(ledger):
    """Preserve the paper archive schema and ordering for the next search."""
    closed = {r["input"] for r in csv.DictReader(io.StringIO(ledger.decode()))}
    out = io.StringIO()
    with INPUT.open(newline="") as f:
        rows = csv.DictReader(f)
        writer = csv.DictWriter(out, fieldnames=rows.fieldnames, lineterminator="\n")
        writer.writeheader()
        for row in rows:
            if row["input"] in closed:
                closed.remove(row["input"])
            else:
                writer.writerow(row)
    if closed:
        raise ValueError("certificates outside the paper archive")
    return out.getvalue().encode()


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="regenerate results/guards280.csv")
    args = parser.parse_args()
    data = replay()
    for path, content in ((OUTPUT, data), (REMAINING, remaining(data))):
        if args.write:
            path.write_bytes(content)
        elif content != path.read_bytes():
            raise SystemExit(f"replay differs from {path}")
