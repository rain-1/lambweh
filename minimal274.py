"""Recognize the hierarchy test of reports/274-minimal.md on BLC syntax.

Without arguments, replay finite checks. Classify one BLC program or compare
two. Reject programs outside the proved one-occurrence family.
"""

import argparse
from functools import cache
from math import comb

import blc

DUP = ((0, 0),)
I = (0,)
ZERO = ((0,),)


def program(e):
    return DUP, ((e,),)


def path_labels(e):
    """None for an unmarked subtree. Letters are read from leaf to root."""
    if type(e) is int and e in (0, 1):
        return () if e == 1 else None
    if not isinstance(e, tuple) or len(e) != 2:
        raise ValueError("body must be an application tree on t and a")
    left, right = map(path_labels, e)
    if left is not None and right is not None:
        raise ValueError("multiple t occurrences")
    if left is not None:
        return left + (("L", e[1]),)
    if right is not None:
        return right + (("R", e[0]),)
    return None


def canonical(children):
    # Lexicographic comparison of descending tuples is CNF comparison.
    return tuple(sorted(children, reverse=True))


def forest(e):
    if e == 0:
        return ()
    return canonical([forest(e[0]), *forest(e[1])])


def classify(bits):
    term = blc.parse(bits)
    try:
        e = term[1][0][0]
    except (IndexError, TypeError):
        raise ValueError("expected (λv.v v)(λt a.E)") from None
    if term != program(e):
        raise ValueError("expected (λv.v v)(λt a.E)")
    labels = path_labels(e)
    if labels is None:
        raise ValueError("missing t")
    path = "".join(letter for letter, _ in labels)
    if not path.startswith("R") or path.count("L") < 2:
        return path, None
    return path, canonical(forest(s) for _, s in labels[:path.index("L")])


def nodes(f):
    return sum(1 + nodes(child) for child in f)


def block(f):
    result = 0
    for child in reversed(f):
        result = block(child), result
    return result


def winning(f):
    """Normal play on the forest. Move to a child forest."""
    return any(not winning(child) for child in f)


def shortest(f, strict=False):
    if not f:
        raise ValueError("expected a nonempty forest")
    result = 1
    for child in f:
        result = block(child), result
    result = ((result, 0), 0)
    if strict and winning(f):
        result = result, 0
    return blc.encode(program(result))


def ordinal(f):
    return " + ".join(f"ω^({ordinal(c)})" if c else "1" for c in f) or "0"


def zero_output(t):
    """Independent β check for the large branch. All head arguments are closed."""
    stack = [ZERO]
    for _ in range(10000):
        while len(t) == 2:
            stack.append(t[1])
            t = t[0]
        if not stack:
            assert t in (ZERO, I)
            return t
        t = blc.subst(t[0], stack.pop())
    raise RuntimeError("head reduction budget exhausted")


@cache
def trees(m, marked):
    """All full trees with m unmarked leaves and zero or one marked leaf."""
    if m + marked == 1:
        return (marked,)
    return tuple(
        (left, right)
        for k in range(m + 1)
        for b in range(marked + 1)
        if 0 < k + b < m + marked
        for left in trees(k, b)
        for right in trees(m - k, marked - b)
    )


def expected(m):
    if m < 2:
        return 0
    return comb(2*m, m)//2 - comb(2*m, m)//(m+1) - 4*comb(2*m, m-2)//(2*m)


def replay():
    print("bits   total   above-PR   also strict   levels")
    for m in range(9):
        pool = trees(m, 1)
        assert len(set(pool)) == len(pool) == comb(2*m, m)
        fast, strict, levels = [], [], set()
        for e in pool:
            bits = blc.encode(program(e))
            assert len(bits) == 17 + 4*m
            path, rank = classify(bits)
            if rank is not None:
                levels.add(rank)
                minimum = shortest(rank)
                assert classify(minimum)[1] == rank
                assert len(minimum) == 25 + 4*nodes(rank) <= len(bits)
                strict_minimum = shortest(rank, strict=True)
                assert classify(strict_minimum)[1] == rank
                assert zero_output(blc.parse(strict_minimum)) == ZERO
                fast.append((path, bits))
                at_zero = zero_output(program(e))
                if len(bits) == len(minimum):
                    assert (at_zero == I) == winning(rank)
                if at_zero == ZERO:
                    assert len(strict_minimum) <= len(bits)
                    strict.append((path, bits))
        assert len(fast) == expected(m)
        if m >= 3:
            assert len(fast) == comb(2*m - 1, m - 3)
            assert all(nodes(f) <= m - 2 for f in levels)
            assert all(len(shortest(f)) <= 17 + 4*m for f in levels)
        if m == 3:
            assert fast == [("RLL", "01000110100000010101101101010")]
            assert not strict
        if m == 4:
            assert ("RLL", "010001101000000101010110101101010") in strict
        print(f"{17+4*m:4} {len(pool):7} {len(fast):10} {len(strict):13} {len(levels):8}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("bits", nargs="?")
    parser.add_argument("other", nargs="?")
    args = parser.parse_args()
    if args.bits is None:
        replay()
    else:
        try:
            ranks = []
            for bits in (args.bits, args.other):
                if bits is None:
                    continue
                word, rank = classify(bits)
                ranks.append(rank)
                print(word or "(empty)", "PR bound" if rank is None else ordinal(rank))
                if rank is not None:
                    print("Shortest at this level", shortest(rank))
                    print("Shortest strict representative", shortest(rank, strict=True))
        except ValueError as exc:
            parser.error(str(exc))
        if len(ranks) == 2:
            a, b = ranks
            if a == b:
                print("Same class. Exact eventual order undecided.")
            elif (a or ()) < (b or ()):
                print("Second eventually larger")
            else:
                print("First eventually larger")
