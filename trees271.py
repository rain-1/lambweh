"""Finite case ledger of pure X trees in note 271c, seed Church two."""
from collections import Counter
from functools import cache

from binary264 import X
from blc import encode, parse
from lift219 import check
from loop271 import recognize

RULES = {
    # Two and three leaves
    "XX": "U", "UX": "P", "XU": "V",
    # Four leaves
    "XP": "T", "XV": "R", "UU": "body", "PX": "E", "VX": "head",
    # Five leaves
    "XE": "F", "XT": "G", "XR": "S",
    "UP": "Z", "UV": "J", "PU": "E", "VU": "head",
    "EX": "Z", "TX": "P", "RX": "body",
    # Six leaves (earlier rules with the same tags still apply)
    "XF": "N", "XG": "N", "XS": "N", "XZ": "N", "XJ": "N",
    "UE": "N", "UT": "N", "UR": "head",
    "PP": "N", "PV": "N", "VP": "N", "VV": "head",
    "EU": "N", "TU": "N", "RU": "N",
    "FX": "N", "GX": "N", "SX": "head", "ZX": "N", "JX": "body",
}


@cache
def trees(n):
    if n == 1:
        return (0,)
    return tuple((f, a) for k in range(1, n)
                 for f in trees(k) for a in trees(n-k))


def tag(t):
    if t == 0:
        return "X"
    f, a = map(tag, t)
    if f in ("body", "head"):
        return "head"
    if a in ("body", "head"):
        check(f in ("X", "U"))
        return "body" if f == "X" else "head"
    return RULES[f+a]


def ledger(n):
    if not 2 <= n <= 6:
        raise ValueError("the case proof covers 2 through 6 leaves")
    for tree in trees(n):
        t = (tree,), X
        r = tag(tree)
        yield t, (r if r in ("body", "head") else "halt")


def verify():
    sources = set()
    for n, expected in enumerate([(1, 0, 0), (2, 0, 0), (3, 1, 1),
                                  (8, 3, 3), (22, 7, 13)], 2):
        counts = Counter()
        for t, verdict in ledger(n):
            bits = encode(t)
            check(len(bits) == 36+4*n and parse(bits) == t and bits not in sources)
            sources.add(bits)
            verdict2 = recognize(t)
            check(verdict2 in (None, "full" if verdict == "body" else verdict))
            counts[verdict] += 1
        check(tuple(counts[s] for s in ("halt", "body", "head")) == expected)
        print(n, dict(counts))
    check(len(sources) == 64)


if __name__ == "__main__":
    verify()
