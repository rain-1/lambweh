"""Max-plus arity bounds and cycles of complete beta developments. Note 39."""

from algebra import free
from nf_table import advance
from refine import beta, bounded


class NoBound(Exception):
    pass


def grade(t, p=1, q=1):
    # Max of a constant >= 0 and the input grades with individual offsets.
    if type(t) == int:
        return 0, {t: 0}
    if len(t) == 1:
        c, terms = grade(t[0], p, q)
        if terms.get(0, -q) > -q:
            raise NoBound
        return (c + p if c else 1), {i - 1: n + p for i, n in terms.items() if i}
    a, x = grade(t[0], p, q)
    if a == 0 and not x:
        return 0, {}
    b, y = grade(t[1], p, q)
    terms = {i: k - p for i, k in x.items()}
    for i, k in y.items():
        terms[i] = max(terms.get(i, k - q), k - q)
    return max(0, a - p, b - q), terms


def develop(t):
    if type(t) == int:
        return t
    if len(t) == 2 and type(t[0]) == tuple and len(t[0]) == 1:
        return beta(develop(t[0][0]), develop(t[1]))
    return tuple(map(develop, t))


def cycle(t):
    if free(t):
        return
    seen = {}
    for i in range(10):
        if not bounded(t) or len(t) != 2:
            return
        if t in seen:
            return {"rule": "development", "start": seen[t], "period": i - seen[t]}
        seen[t] = i
        t = develop(t)


def search(t, full):
    for j in range(13):
        if not bounded(t):
            break
        if not free(t):
            for p, q in ((1, 1), (1, 2), (2, 1), (1, 3), (2, 3)):
                try:
                    if grade(t, p, q) == (0, {}):
                        return {"rule": "grade", "cut": j, "p": p, "q": q}
                except NoBound:
                    pass
        try:
            t = advance(t, 1, full)
        except ValueError:
            break
