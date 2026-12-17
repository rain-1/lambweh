"""Find a growing family of forced unary computations. See note 47."""

from algebra import free
from indexed import X, Y, Z, atoms, reaches, trace
from induction import split

# A word consists of P and K constructors over a terminal. 'a' = F,
# 'b' = G F, ... . '?' denotes the uninspected argument of the induction.
TERMINALS = "abcdefghijklm"
BLOCKS = ["P", "PPK"]
for _ in TERMINALS[2:]:
    BLOCKS.append(BLOCKS[-1] * 2 + "K")


def law(f):
    for outer, u in trace(((f, X), Y)):
        h, vs = split(u)
        if h == Y and len(vs) == 2 and vs[1] == X and atoms(vs[0]) == {Y}:
            inner = reaches((vs[0], Z), (Y, (Y, (Z,))))
            if inner:
                return [outer, inner]


class Unknown(Exception):
    pass


def expand(q):
    """Yield only forced requests. On success return a reduct as a word."""
    if len(q) == 2:
        x, y = q
        if x[0] == "K":
            return x[1:]
        if x[0] == "P":
            v = yield (y,)
            return (yield (v, x[1:]))
        if x in TERMINALS and len(x) == 1:
            return BLOCKS[TERMINALS.index(x)] + y
        raise Unknown(q)

    (y,) = q  # R(y) = y (G y)
    if y[0] == "K":
        return y[1:]
    if y[0] == "P":
        t = y[1:]
        u = yield (y, t)
        v = yield (u, t)
        w = yield (y, v)
        r = yield (w,)
        s = yield (r, t)
        return (yield (s, t))
    if len(y) == 1 and y in TERMINALS[:-1]:
        i = TERMINALS.index(y)
        return BLOCKS[i] + TERMINALS[i + 1]
    raise Unknown(q)


def evaluate(q, facts=None, stop=None, observe=None, limit=8000):
    """A one-word request is R, a two-word request is application."""
    frames = []
    trail = []
    value = None
    for cost in range(limit):
        if q is not None:
            if max(map(len, q)) > 4096:
                break
            if q == stop:
                return None, cost
            if observe:
                observe(q, trail)
            if facts and q in facts:
                value = facts[q]
                q = None
            else:
                frames.append(expand(q))
                trail.append(q)
                value = None
        if not frames:
            return value, cost
        try:
            q = frames[-1].send(value)
            value = None
        except StopIteration as result:
            frames.pop()
            trail.pop()
            value = result.value
            q = None
            if not frames:
                return value, cost + 1
    raise Unknown()


def substitute(q, t):
    return tuple(w.replace("?", t) for w in q)


START = ("Pa", "a")  # F F F


def induction(seed, block):
    """Infer missing hypotheses from stuck symbolic calls, then recheck all."""
    if not seed or not block or set(block) - {"P", "K"}:
        return
    answer, _ = evaluate((seed,), limit=150)
    if len(answer) != 1 or answer not in TERMINALS:
        return
    facts = {("?",): answer}
    for _ in range(4):
        try:
            for q, expected in facts.items():
                value, _ = evaluate(substitute(q, block + "?"), facts, limit=500)
                if value != expected:
                    return
            value, period = evaluate(("P?",), facts, ("P" + block + "?",))
            if value is not None:
                return
            value, prefix = evaluate(START, stop=("P" + seed,))
            if value is not None:
                return
            return dict(
                seed=seed, block=block, facts=[[list(q), v] for q, v in facts.items()],
                prefix=prefix, period=period,
            )
        except Unknown as exc:
            if not exc.args:
                return
            (missing,) = exc.args
            if missing[0] != "?" or missing in facts:
                return
            actual, _ = evaluate(substitute(missing, seed), limit=500)
            facts[missing] = actual


class Found(Exception):
    pass


def discover():
    tried = set()

    def observe(q, trail):
        if len(q) != 1 or not q[0].startswith("P") or len(q[0]) > 64:
            return
        for old in reversed(trail):
            if len(old) != 1 or not old[0].startswith("P"):
                continue
            t = old[0][1:]
            if not t or len(t) >= len(q[0]) - 1 or not q[0].endswith(t):
                continue
            w = q[0][1:-len(t)]
            if len(w) > 24 or (t, w) in tried:
                continue
            tried.add((t, w))
            try:
                if proof := induction(t, w):
                    raise Found(proof)
            except Unknown:
                continue

    try:
        evaluate(START, observe=observe, limit=15000)
    except Found as hit:
        return hit.args[0]
    except Unknown:
        return


def matches(t):
    if free(t):
        return
    for cut, u in trace(t, 8):
        h, args = split(u)
        if args[:2] == [h, h] and (steps := law(h)):
            return cut, steps


def search(t):
    if (match := matches(t)) and (p := discover()):
        return dict(p, rule="unary_pump", cut=match[0], laws=match[1])


def validate(t, proof):
    match = matches(t)
    if not match:
        return False
    seed, block = proof["seed"], proof["block"]
    if not (1 <= len(seed) <= 64 and set(seed[:-1]) <= {"P", "K"}
            and seed[-1] in TERMINALS and 1 <= len(block) <= 24):
        return False
    try:
        p = induction(seed, block)
    except Unknown:
        return False
    return p is not None and proof == dict(
        p, rule="unary_pump", cut=match[0], laws=match[1]
    )
