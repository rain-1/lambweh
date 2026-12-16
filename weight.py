"""Syntactic upper bound preserved under weak-head contraction."""

from blc import encode, parse
from induction import trace


def weight(term):
    """Return None if some occurrence lacks the required application depth."""

    def visit(t, path, binders):
        if isinstance(t, int):
            if path >= binders[t]:
                raise ValueError
            return 0
        if len(t) == 1:
            return 1 + visit(t[0], path + 1, (path + 1,) + binders)
        return max(0, max(visit(x, path - 1, binders) for x in t) - 1)

    try:
        return visit(term, 0, ())
    except ValueError:
        return None


def prove(bits, limit=8):
    for i, t in enumerate(trace(parse(bits), limit + 1)):
        if weight(t) == 0:
            return {"rule": "weight", "steps": i, "target": encode(t)}
