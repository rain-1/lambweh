"""A selector-based divergence test on application trees. Lambweh note 191.

The theorem requires two schematic head reductions. No λI assumption.
Only full-normalization conclusions propagate under leading lambdas.
"""
from functools import lru_cache

from algebra import free
from blc import encode, parse, run
from induction import apply, split
from refine import beta, bounded, simplify


SOURCES = (
    "0100010110101000000110000101111011100111000110",
    "0100011001101000000110000101111011100111000110",
)
# F is the (single) leaf, G is F F, P exposes an unstable F argument,
# and D diverges at weak head. Only G, P and D imply full divergence.
COLUMNS = "FGPD"
TABLE = dict(F="GPPP", G="PDDD", P="PDDD", D="DDDD")


def head(t):
    """One head contraction. Open terms use ordinary de Bruijn lifting."""
    f, args = split(t)
    if not args or type(f) is int:
        return None
    return apply(beta(f[0], args[0]), args[1:])


def expose(t, fuel):
    for i in range(fuel + 1):
        if not bounded(t):
            return None
        u = head(t)
        if u is None:
            return t, i
        t = u


@lru_cache(maxsize=256)
def laws(f):
    """Read off k and check F x y -> y (λz.x x (y (k z))), (k z) v -> z."""
    if free(f):
        return None
    witness = expose(((f, 1), 0), 16)
    if not witness:
        return None
    t, n = witness
    # In the body the indices for x,y,z are 2,1,0.
    match t:
        case (0, (((2, 2), (1, k)),)):
            if free(k) != {0}:
                return None
            # Reuse the index of z, and give the discarded argument index 1.
            erased = expose((k, 1), 16)
            if erased and erased[0] == 0:
                return n, erased[1]
    return None


def classify(t, f):
    if t == f:
        return "F"
    if type(t) is int or len(t) != 2:
        return None
    a = classify(t[0], f)
    b = classify(t[1], f)
    if a and b:
        return TABLE[a][COLUMNS.index(b)]
    return None


def discover(bits, limit=8):
    """Return a sufficient full divergence witness, or None on a miss."""
    try:
        src = parse(bits)
        for simplify_first in (False, True):
            t = simplify(src) if simplify_first else src
            path = ""
            for _ in range(limit + 1):
                if not bounded(t):
                    break
                f, xs = split(t)
                if xs and type(f) is tuple and (checks := laws(f)):
                    state = classify(t, f)
                    if state in ("G", "P", "D"):
                        return dict(
                            rule="selectors", simplify=simplify_first, path=path,
                            leaf=encode(f), steps=list(checks), state=state,
                            full="diverge",
                        )
                if type(f) is int:
                    break
                path += "b" if xs else "l"
                t = head(t) if xs else t[0]
    except RecursionError:
        pass
    return None


def examples():
    f = parse(SOURCES[0])[1]
    if laws(f) != (2, 1):
        raise ValueError("wrong schematic reductions")
    for bits, cost in zip(SOURCES, (4, 2), strict=True):
        proof = discover(bits)
        if not proof or proof["state"] != "P" or run(parse(bits)).steps != cost:
            raise ValueError(bits)
        print(bits, proof)
    # Negative controls. The discard test must use distinct names.
    wrong = (((0, (((2, 2), (1, (0,))),)),),)
    if laws(wrong) or discover(encode(f)) or discover(encode((((0,),), (f, f)))):
        raise ValueError("false positive")
    # Positive control with a longer discard template and a different leaf.
    context = (((0,), 1),)
    g = (((0, (((2, 2), (1, context)),)),),)
    if not laws(g) or not discover(encode((g, (g, g)))):
        raise ValueError("generalization")


if __name__ == "__main__":
    import argparse
    from collections import Counter

    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--panel", action="store_true")
    parser.add_argument("bits", nargs="*")
    args = parser.parse_args()
    if args.panel:
        from weighted_screen import inputs
        counts = Counter()
        for bits in dict.fromkeys(inputs()):
            if witness := discover(bits):
                print(bits, witness)
                counts[len(bits)] += 1
        print(sorted(counts.items()))
    elif args.bits:
        for bits in args.bits:
            print(bits, discover(bits))
    else:
        examples()
