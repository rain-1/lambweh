"""Build shared proofs for trees of tower-typed leaves and self-applications."""

import argparse
import gzip
import json
from collections import Counter
from functools import cache

from blc import encode, parse
from intersection_check import check, require
from intersections import Arena, Budget
from rank_bench import OUT, prior
from rank_types import attempt, rank

D = parse("00011010")


def height(proof):
    arrows, nodes, root = proof
    x = nodes[root][1]
    h = 0
    while x:
        d, x = arrows[x - 1]
        if tuple(d) != (x,):
            return None
        h += 1
    return h


def seeds():
    proofs = prior() | json.loads(
        gzip.decompress((OUT / "proofs.json.gz").read_bytes())
    )
    result = {}
    for bits, p in proofs.items():
        if height(p):
            require(check(bits, p) == "strong")
            result[parse(bits)] = p
    return result


def compose(bits, library, limit=100000):
    """Treat recognized closed subterms as lemmas with an instantiable atom."""
    a = Arena(node_limit=limit)
    powers = [0]

    def power(i):
        while i >= len(powers):
            powers.append(a.arrow((powers[-1],), powers[-1]))
        return powers[i]

    @cache
    def floor(u):
        if u in library:
            return height(library[u])
        if type(u) != tuple or len(u) != 2:
            raise ValueError("unrecognized leaf")
        if u[0] == D:
            return floor(u[1])
        return max(floor(u[0]) - 1, floor(u[1]))

    def instance(p, offset):
        arrows, nodes, root = p
        ts = [power(offset)]
        for dom, r in arrows:
            ts.append(a.arrow(sorted(ts[x] for x in dom), ts[r]))
        ids = []
        for tag, x, *kids in nodes:
            if tag == 2:
                kids[1:] = sorted(kids[1:], key=lambda j: ts[nodes[j][1]])
            ids.append(a.node(tag, ts[x], *(ids[j] for j in kids)))
        return ids[root]

    @cache
    def build(u, i):
        if u in library:
            return instance(library[u], i - floor(u))
        f, v = u
        x = power(i)
        if f == D:
            y = power(i + 1)
            body = a.node(2, x, a.node(0, y), a.node(0, x))
            op = a.node(1, a.arrow((x, y), x), body)
            return a.node(2, x, op, build(v, i), build(v, i + 1))
        return a.node(2, x, build(f, i + 1), build(v, i))

    t = parse(bits)
    p = a.export(build(t, floor(t)))
    require(check(bits, p) == "strong")
    return p


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("bits", nargs="?")
    args = cli.parse_args()
    lib = seeds()
    print("archived leaves", Counter(map(height, lib.values())))
    lib[(0,)] = attempt("0010", 0)[2]
    b = args.bits or ("01" + encode(D)) * 100 + "0010"
    try:
        p = compose(b, lib)
    except (ValueError, Budget, RecursionError):
        print("unknown")
    else:
        print("strong", len(b), "bits, rank", rank(p), "nodes", len(p[1]))
