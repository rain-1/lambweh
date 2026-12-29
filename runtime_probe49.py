"""Report 208. Isolate real iterator closures and check full decisions.

Run python3 -BO runtime_probe49.py > probe.csv. Uses beta alone. The closure
search suggests examples only. The recursive stack check is a proof rule,
while the source matches refer to mathematical arguments in the notes.
"""
from collections import Counter, deque
import csv
from functools import lru_cache
from pathlib import Path
import sys

import blc
from refine import beta, lift, simplify

ARITY = 8


def power(t, env, fuel):
    """Recognize the complete beta normal form of one isolated closure."""
    stack = []
    binders = 0
    count = 0
    op = None
    for i in range(fuel):
        if type(t) is int:
            if t >= 0:
                t, env = env[t]
            elif len(stack) == 1 and (op is None or t == op):
                op = t
                count += 1
                t, env = stack.pop()
            else:
                if not stack and count >= 2 and t != op:
                    operator = -op if -op <= ARITY else 0
                    seed = -t if -t <= ARITY else 0
                    return (binders, operator, seed, count), i + 1
                return None
        elif len(t) == 2:
            stack.append((t[1], env))
            t = t[0]
        else:
            if stack:
                arg = stack.pop()
            elif binders < ARITY and op is None:
                arg = -1 - binders, ()
                binders += 1
            else:
                return None
            env = (arg,) + env
            t = t[0]
    return None


def scan(t, steps=4096, probe=256):
    stack = []
    base = 0
    env = ()
    hits = {}
    seen = set()
    saved = []  # Keep env objects alive while using their identities as keys.
    for k in range(steps):
        if type(t) is int:
            if t >= 0:
                t, env = env[t]
            elif stack:
                t, env = stack.pop()
                base = len(stack)
            else:
                break
        else:
            app = len(t) == 2
            check = t[1] if app else t
            site = "operand" if app else "active"
            if type(check) is not int:
                key = (check, id(env), site)
                if key not in seen:
                    seen.add(key)
                    saved.append(env)
                    h = power(check, env, probe)
                    if h:
                        n, cost = h
                        hits.setdefault((site, n), (k, cost))
            if app:
                stack.append((t[1], env))
            else:
                arg = stack.pop() if len(stack) > base else (-1 - ARITY - k, ())
                env = (arg,) + env
            t = t[0]
    return hits


def panel():
    d = Path(__file__).parent / "results"
    with (d / "archive47/literal49.csv").open() as f:
        excludes = {r['input'] for r in csv.DictReader(f)}
    with (d / "rankings/remaining49.csv").open() as f:
        for i, r in enumerate(csv.DictReader(f), 1):
            if r["full"] == "unknown" and r["input"] not in excludes:
                yield i, r["input"], r["head"]


def require(ok, message):
    if not ok:
        raise ValueError(message)


@lru_cache(12000)
def relevant(t):
    if type(t) is int:
        return True
    if len(t) == 1 and not uses(t[0], 0):
        return False
    return all(map(relevant, t))


def uses(t, index):
    if type(t) is int:
        return t == index
    return any(uses(u, index + (len(t) == 1)) for u in t)


@lru_cache(12000)
def size(t):
    return 1 if type(t) is int else 1 + sum(map(size, t))


def cores(t, fuel=5, budget=180):
    """Necessary subgoals only. Open variables are permitted."""
    seen = set()
    trials = deque([("", t)])
    while trials:
        path, u = trials.popleft()
        if size(u) > budget or u in seen:
            continue
        seen.add(u)
        if type(u) is int:
            continue
        if len(u) == 2 and relevant(u):
            yield u, path or "-"
        if len(path) >= fuel:
            continue
        if len(u) == 1:
            trials.append((path + "p", u[0]))
            continue
        f = u
        args = []
        while type(f) is tuple and len(f) == 2:
            args.append(f[1])
            f = f[0]
        if type(f) is int:
            continue
        v = beta(f[0], args.pop())
        for arg in reversed(args):
            v = v, arg
        trials.append((path + "h", v))
        try:
            trials.append((path + "s", simplify(u)))
        except RecursionError:
            pass


def make_test(pattern):
    """A is the recursive observation 'fails on a stack matching pattern'."""
    guard = tuple(c == "1" for c in pattern)

    @lru_cache(12000)
    def bad(t, env, stack):
        if type(t) is int:
            return (t < len(env) and env[t] and len(stack) >= len(guard)
                    and all(not need or have for need, have in zip(guard, stack)))
        if len(t) == 1:
            arg = stack[0] if stack else False
            return bad(t[0], (arg,) + env, stack[1:])
        f, v = t
        return (bad(v, env, ()) or
                bad(f, env, (bad(v, env, guard),) + stack))

    return lambda t: relevant(t) and bad(t, (), ())


TESTS = {p: make_test(p) for p in ("1", "01", "11", "111")}


def guard_proof(t):
    for u, path in cores(t):
        for p, accept in TESTS.items():
            if accept(u):
                return f"stack/{p}/{path}"
    return ""


# Names here refer to the unfiltered data rows of remaining49.csv.
# Where the stack proof works as well, keep its independent certificate.
CHURCH = {
    193: ("0001000101101010000101100010000111000011100111010", "halt", "208/exact"),
    393: ("0001000110100001011000100110000111000011100111010", "diverge", "CG404/6"),
    1042: ("0100010110101000000101110100101110000111100011010", "diverge", "CG407/14"),
    1499: ("0100011010000001011100101110001011000011100111010", "diverge", "CG392/B"),
    1613: ("0100011010000101011000001010000111000011100111010", "diverge", "CG392/C"),
    2053: ("0100011010000110000111000010111100010011100111010", "diverge", "CG392/D"),
    2364: ("0100011010000110011001100000011100111001111000110", "halt", "CG392/E"),
}


def word_case(t):
    # A x y = x (lambda z. y (y z)), F x = x A x, G x = x (x A) x.
    a = (((1, ((1, (1, 0)),)),),)
    f = (((0, a), 0),)
    g = (((0, (0, a)), 0),)
    if t == ((((0, (0, 0)),), f),):
        return "208/F"
    if t == ((((0, 0),), g),):
        return "208/G"
    return ""


def exact_check():
    # Normal K_k(x) with x rigid at index zero. Check the index shift
    # directly on trees, then evaluate one block by affine coefficients.
    def nest(k, op, x):
        for _ in range(k):
            x = op, x
        return x

    n = 2
    copies = 1
    t = 0
    for k in (4, 1, 2, 1):
        t = (nest(k, t, (0,)), (nest(k, lift(t, 1), ((1, (1, 0)),)),))
        n, copies = 2*k*n + k*copies + 4*k + 22, 2*k*copies
        require(n == len(blc.encode(t)), "de Bruijn shift")
    m, c, b = 1, 0, 0
    for k in (4, 1) + (2, 1)*7:
        m, c, b = 2*k*m, 2*k*c + k*m, 2*k*b + 4*k + 22
    require((m, c, b) == (2**25, 8*2**25, 239674502), (m, c, b))
    q = 1
    for _ in range(8):
        q = 4*q*q
    require(q == 2**510, q)
    require(9*(2**24-1)+19 == 150994954, "CG392 E")


def format_hits(hits):
    return " ".join(f"{site}/{b}/{x}/{y}/{n}/{k}/{cost}"
                    for (site, (b, x, y, n)), (k, cost) in sorted(hits.items()))


def main():
    exact_check()
    ledger = []
    stats = Counter()
    seen = set()
    for i, bits, head in panel():
        t = blc.parse(bits)
        require(len(bits) == 49 and blc.encode(t) == bits and bits not in seen, i)
        seen.add(bits)
        hits = scan(t)
        if hits:
            stats["hit"] += 1
        shapes = {p[:3] for _, p in hits}
        require(((2, 1, 2) in shapes) == (i in CHURCH), i)
        for shape in shapes:
            stats[shape] += 1
        proof = guard_proof(t)
        if proof:
            _, p, path = proof.split("/")
            stats["guard" + p] += 1
            if not set(path) - set("p-"):
                stats["direct"] += 1
        full, reason = "unknown", ""
        if i in CHURCH:
            expected, full, reason = CHURCH[i]
            require(bits == expected, i)
        elif w := word_case(t):
            full, reason = "halt", w
        if proof:
            require(full != "halt", i)
            full = "diverge"
            reason = "+".join(filter(None, (proof, reason)))
        stats[full] += 1
        ledger.append((49, bits, i, head, full, reason, format_hits(hits)))
    require(len(seen) == 2011, len(seen))
    print(stats, file=sys.stderr)
    out = csv.writer(sys.stdout, lineterminator="\n")
    out.writerow(["bits", "input", "row", "head_before", "full", "evidence", "powers"])
    out.writerows(ledger)


if __name__ == "__main__":
    main()
