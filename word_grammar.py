"""Synthesize a right-linear grammar of infinite normalization branches."""

from functools import lru_cache

from algebra import free, lambdas
from indexed import X, Y, atoms, trace
from induction import split
from nf_table import advance
from refine import bounded


def accepts(rows, final, word):
    state = 0
    for a in word:
        state = rows[state][a]
    return state in final


def minimize(rows, final):
    # First-encounter numbering on a breadth-first graph is canonical.
    classes = [int(i in final) for i in range(len(rows))]
    while True:
        ids = {}
        new = []
        for i, row in enumerate(rows):
            key = classes[i], tuple(classes[j] for j in row)
            new.append(ids.setdefault(key, len(ids)))
        if new == classes:
            break
        classes = new
    reps = {}
    for i, c in enumerate(classes):
        reps.setdefault(c, i)
    return [[classes[j] for j in rows[r]] for r in reps.values()], sorted(
        {classes[i] for i in final}
    )


def transitions(rows, cap, offsets, copies):
    """Stream b P_a B_c ... for the input a b c ... . A capped P may loop."""

    def block(states, a):
        if a == cap:
            states = set(states)
            todo = list(states)
            while todo:
                q = todo.pop()
                for _ in range(copies):
                    q = rows[q][cap]
                if q not in states:
                    states.add(q)
                    todo.append(q)
        for b in reversed(range(a)):
            for _ in range(copies):
                states = {rows[q][b] for q in states}
        return frozenset(states)

    def step(state, b):
        i, first, out = state
        j = rows[i][b]
        if first is None:
            return j, b, out
        if first >= 0:
            return j, -1, block([rows[0][b]], first)
        for d in offsets:
            out = {rows[q][min(cap, b + d)] for q in out}
        return j, -1, block(out, b)

    return step


def graph(rows, final, cap, offsets, copies):
    start = (0, None, ())
    step = transitions(rows, cap, offsets, copies)
    todo = [start]
    index = {start: 0}
    for state in todo:
        if len(todo) > 4096:
            raise OverflowError
        i, first, out = state
        row = []
        for a in range(cap + 1):
            s = step(state, a)
            if s not in index:
                index[s] = len(todo)
                todo.append(s)
            row.append(index[s])
        yield row, i in final, first == -1 and all(q in final for q in out)


@lru_cache(maxsize=128)
def synthesize(cap, offsets, copies):
    rows, final = [[0] * (cap + 1)], [0]
    for depth in range(1, 25):
        table = []
        ok = set()
        for i, (row, old, safe) in enumerate(graph(rows, final, cap, offsets, copies)):
            table.append(row)
            if old and safe:
                ok.add(i)
        new, good = minimize(table, ok)
        if (new, good) == (rows, final):
            return rows, final, depth - 1
        rows, final = new, good


def bind(t, d=0):
    # The only free atom is Y. Turn it into the outer parameter of a context.
    if type(t) == int:
        return d if t == Y else t
    return tuple(bind(u, d + (len(t) == 1)) for u in t)


def peel(body, t):
    """Match one context layer. Reject holes capturing a local binder."""
    found = None

    def lower(u, depth, local=0):
        if type(u) == int:
            if u < local:
                return u
            if u < local + depth:
                raise ValueError("capture")
            return u - depth
        return tuple(lower(x, depth, local + (len(u) == 1)) for x in u)

    def visit(pattern, u, depth):
        nonlocal found
        if type(pattern) == int:
            if pattern != depth:
                return u == pattern
            hole = lower(u, depth)
            if found is None:
                found = hole
            return found == hole
        if type(u) == int or len(pattern) != len(u):
            return False
        return all(
            visit(a, b, depth + (len(u) == 1)) for a, b in zip(pattern, u, strict=True)
        )

    try:
        if visit(body, t, 0):
            return found
    except ValueError:
        return None


def power(t, body, base, limit):
    for i in range(limit + 1):
        if t == base:
            return i
        t = peel(body, t)
        if t is None:
            return


def laws(f):
    # Infer F X Y --> Y (X C1[Y] ... Cs[Y]) and H[Y] X --> Y (X Y ... Y).
    if free(f):
        return
    for outer, u in trace(((f, X), Y)):
        if not (type(u) == tuple and len(u) == 2 and u[0] == Y):
            continue
        x, cs = split(u[1])
        if x != X or not 1 <= len(cs) <= 6:
            continue
        for h in cs:
            if type(h) == int or atoms(h) != {Y} or any(i >= 0 for i in free(h)):
                continue
            body = bind(h)
            offsets = tuple(power(c, body, Y, 6) for c in cs)
            if None in offsets:
                continue
            for inner, v in trace((h, X)):
                if not (type(v) == tuple and len(v) == 2 and v[0] == Y):
                    continue
                a, ys = split(v[1])
                if a == X and 1 <= len(ys) <= 6 and all(y == Y for y in ys):
                    yield body, offsets, len(ys), outer, inner


def read(t, f, body):
    h, args = split(t)
    word = []
    tail = False
    for v in [h, *args]:
        i = power(v, body, f, 16)
        if not tail and i is not None:
            word.append(i)
        elif power(v, body, 0, 16) is not None:
            tail = True
        else:
            return
    return word


def candidates(t):
    for index, f in enumerate(dict.fromkeys(lambdas(t))):
        for body, offsets, copies, outer, inner in laws(f):
            yield index, f, body, offsets, copies, outer, inner


def prefixes(t):
    for i in range(17):
        yield i, t
        if not bounded(t):
            return
        try:
            t = advance(t, 1, True)
        except ValueError:
            return


def next_word(word):
    # The single-copy, offset-one transducer. Keep exact heights for halting.
    a, b, *tail = word
    out = [b, *reversed(range(a))]
    for c in tail:
        out.append(c + 1)
        out.extend(reversed(range(c)))
    return out


def singleton(word):
    """The terminating exceptions of note 94 take at most six rounds."""
    if not word:
        return
    for i in range(7):
        if len(word) == 1:
            return i
        if len(word) > 3 or max(word) > 64:
            return
        word = next_word(word)


def search(t):
    for index, f, body, offsets, copies, outer, inner in candidates(t):
        # Positive certificates may use head contractions only. Choosing
        # one neutral argument would discard other normality obligations.
        if (offsets, copies) == ((1,), 1):
            for cut, u in trace(t, 16):
                if (steps := singleton(read(u, f, body))) is not None:
                    return {
                        "rule": "word_halt",
                        "index": index,
                        "outer": outer,
                        "inner": inner,
                        "cut": cut,
                        "rounds": steps,
                    }
        for cut, u in prefixes(t):
            word = read(u, f, body)
            if not word or len(word) < 2:
                continue
            for cap in (3, 2, 4, 1):
                try:
                    dfa = synthesize(cap, offsets, copies)
                except OverflowError:
                    continue
                if dfa:
                    rows, final, _ = dfa
                    if accepts(rows, final, [min(cap, i) for i in word]):
                        return {
                            "rule": "word_grammar",
                            "index": index,
                            "outer": outer,
                            "inner": inner,
                            "cut": cut,
                            "cap": cap,
                            "rows": rows,
                            "final": final,
                        }
            break


def validate(t, p):
    # Only check closure and membership. No minimization or fixed point search.
    if not isinstance(p, dict):
        return False
    if p.get("rule") == "word_halt":
        if any(
            type(p.get(k)) != int for k in ("index", "outer", "inner", "cut", "rounds")
        ):
            return False
        for index, f, body, offsets, copies, outer, inner in candidates(t):
            if (index, outer, inner) != (p["index"], p["outer"], p["inner"]) or (
                offsets,
                copies,
            ) != ((1,), 1):
                continue
            for cut, u in trace(t, 16):
                if cut == p["cut"] and singleton(read(u, f, body)) == p["rounds"]:
                    return True
        return False
    if p.get("rule") != "word_grammar":
        return False
    cap, rows, final = p.get("cap"), p.get("rows"), p.get("final")
    if (
        type(cap) != int
        or not 1 <= cap <= 4
        or type(rows) != list
        or not 1 <= len(rows) <= 256
        or type(final) != list
    ):
        return False
    if any(type(r) != list or len(r) != cap + 1 for r in rows):
        return False
    if any(
        type(x) != int or not 0 <= x < len(rows) for row in [*rows, final] for x in row
    ):
        return False
    if any(type(p.get(k)) != int for k in ("index", "outer", "inner", "cut")):
        return False
    for index, f, body, offsets, copies, outer, inner in candidates(t):
        if (index, outer, inner) != (p["index"], p["outer"], p["inner"]):
            continue
        for cut, u in prefixes(t):
            if cut != p["cut"]:
                continue
            word = read(u, f, body)
            if not word or not accepts(rows, final, [min(cap, i) for i in word]):
                continue
            try:
                if all(
                    not old or safe
                    for _, old, safe in graph(rows, final, cap, offsets, copies)
                ):
                    return True
            except OverflowError:
                continue
    return False
