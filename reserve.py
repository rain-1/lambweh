"""Symbolic stack reserves for self-applications. See note 9."""

from balance import X, Y, Z, reaches, reductions
from blc import parse
from induction import split


def profile(word):
    need = extra = 0
    for letter in word:
        r, s = (0, 1) if letter is None else profile(letter)
        need = max(need, r + (letter is not None) - extra)
        extra += s
    return need, extra


def strip(word):
    if any(x is None for x in word):
        raise ValueError
    return tuple(y for x in word for y in x)


def invariant(word):
    fs = [i for i, c in enumerate(word) if c is None]
    if len(fs) < 2:
        return
    a, b = fs[-2:]
    p, q, r = word[:a], word[a + 1 : b], word[b + 1 :]
    u, d = strip(q), strip(strip(r))
    if not u or not d:
        return
    stats = [list(profile(v)) for v in [p, u, d, word]]
    if stats[0][0] == 0 and stats[0][1] >= 2 and all(r <= 2 for r, s in stats):
        return stats


def composition(term, f):
    # A word is a sequence of F (None) and boxed nonempty words.
    fuel = 60

    def act(w, y):
        nonlocal fuel
        for c in reversed(w):
            fuel -= 1
            if fuel < 0:
                raise ValueError
            if c is None:
                y = act(y, (y,))
            else:
                y = c + y
        return y

    def translate(t):
        if t == f:
            return (None,)
        if len(t) != 2:
            raise ValueError
        return act(translate(t[0]), translate(t[1]))

    try:
        left = translate(term[0])
        right = translate(term[1])
        # At the root only, evaluate a suffix of the operator word.
        for c in reversed(left[1:]):
            right = act((c,), right)
        if left[0] is not None:
            return
        return invariant(right)
    except ValueError:
        return


def prove(bits):
    for steps, t in reductions(parse(bits), 5):
        f, args = split(t)
        if not args:
            continue
        for outer, u in reductions((f, X)):
            op, a = split(u)
            if not outer or op != X or len(a) not in (1, 2):
                continue
            inner = ((a[0], Y), Z)
            if len(a) == 2 and args[0] == f and (k := reaches(inner, (X, (X, Y)))):
                return {"rule": "cascade", "steps": steps, "outer": outer, "inner": k}
            if len(a) == 1 and (k := reaches(inner, (X, (Y, Z)))):
                stats = composition(t, f)
                if stats:
                    return {
                        "rule": "reserve",
                        "steps": steps,
                        "outer": outer,
                        "inner": k,
                        "stats": stats,
                    }


def triangular(bits):
    # X_i = C^i(F), C(t)=F(K t), K t=λz.t for closed t.
    for steps, t in reductions(parse(bits), 6):
        f, args = split(t)
        if len(args) < 2:
            continue
        u = (X, Y)
        inner = reaches(((f, X), Y), (u, (u, (Y,))))
        if not inner:
            continue

        def index(x, f=f):
            n = 0
            while x != f:
                if (
                    type(x) != tuple
                    or len(x) != 2
                    or x[0] != f
                    or type(x[1]) != tuple
                    or len(x[1]) != 1
                ):
                    return None
                x = x[1][0]
                n += 1
            return n

        i, j = map(index, args[:2])
        if i is not None and j is not None:
            return {
                "rule": "triangular",
                "steps": steps,
                "inner": inner,
                "i": i,
                "j": j,
            }
