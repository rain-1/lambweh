"""Infer a reusable collection of arrow types from a variable return path."""

from blc import parse
from graph_profile import HOLDOUT
from head_normal import expose
from intersection_check import require


def gaps(bits, count, limit=1100000):
    """Stop as soon as the head variable or arity changes."""
    value, depth = (parse(bits), ()), 0
    start = None
    word = []
    for _ in range(count + 1):
        row = expose(value, limit, depth)
        if not row:
            return None
        h, args = row
        limit -= h.head_steps
        depth += h.binders
        if not args:
            return None
        if start is None:
            start = h.variable, len(args)
        elif start != (h.variable, len(args)):
            break
        else:
            word.append(h.binders)
        value = args[-1]
    return start, word


def possible(word, width):
    """Necessary condition only. Every ordered pair has one gap label."""

    def extend(i, source, used, labels):
        if i == len(word):
            return True
        for target in range(min(used + 1, width)):
            pair = source, target
            if labels.get(pair, word[i]) == word[i] and extend(
                i + 1, target, max(used, target + 1), {**labels, pair: word[i]}
            ):
                return True
        return False

    return width > 0 and extend(0, 0, 1, {})


def obstruction(word, width):
    """Shortest interval that already excludes the proposed width."""
    for size in range(1, len(word) + 1):
        for start in range(len(word) + 1 - size):
            if not possible(word[start : start + size], width):
                return start, word[start : start + size]


if __name__ == "__main__":
    start, word = gaps(HOLDOUT, 81)
    require(start == (1, 15) and len(word) == 80)
    alphabet = sorted(set(word))
    print("heads", len(word) + 1, "gaps", alphabet, "total binders", sum(word))
    print("width two obstruction", obstruction(word, 2))
