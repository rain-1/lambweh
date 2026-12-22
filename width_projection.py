"""Rank-two proofs with square-root width for the finite projections in note 162."""

from math import isqrt

from blc import encode
from intersection_check import check, require
from intersections import Arena
from rank_types import rank


def projection(n):
    if n < 1:
        raise ValueError("need a positive number of gaps")
    p = isqrt(n - 1) + 1
    arena = Arena()

    def arrow(a, b):
        return arena.arrow((a,), b)

    atom = 0
    tower = [atom]
    for _ in range(p * p):
        tower.append(arrow(atom, tower[-1]))
    ident = arena.node(1, tower[1], arena.node(0, atom))
    types = {atom}
    # Start with the final bare x. Depth counts intervening unused lambdas.
    depth = n * (n - 1) // 2
    t, proof = depth, arena.node(0, atom)
    for k in reversed(range(n)):
        i, j = divmod(k, p)
        b = tower[p - 1 - j]
        partial = arrow(atom, b)
        binary = arrow(tower[1], partial)
        call = arena.node(2, partial, arena.node(0, binary), ident)
        t, proof = ((depth, (0,)), t), arena.node(2, b, call, proof)
        for _ in range(k):
            depth -= 1
            b = arrow(atom, b)
            t, proof = (t,), arena.node(1, b, proof)
        require(b == tower[(i + 1) * p - 1])
        unary = arrow(b, atom)
        types.update((unary, binary))
        t, proof = (depth, t), arena.node(2, atom, arena.node(0, unary), proof)
    root = arena.node(1, arena.arrow(sorted(types), atom), proof)
    return encode((t,)), arena.export(root)


if __name__ == "__main__":
    for n in (1, 4, 9, 16, 20):
        bits, proof = projection(n)
        require(check(bits, proof) == "strong" and rank(proof) == 2)
        print(n, "gaps, width", max(len(dom) for dom, _ in proof[0]))
