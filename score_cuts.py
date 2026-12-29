"""Bound the unshared sizes behind the rigid cut proofs. See note 199."""

import blc
from composition_proofs import Cuts, shape

CASES = (
    (11, "010001101000011000011100000011100111001111010", (1, 1, 0)),
    (12, "010001101000011000011100000011110011100111010", (0, 1, 1)),
)


def measure(bits, order):
    """Count all recursively stored letters, treating each marker as one."""
    if shape(blc.parse(bits)) != (order, 1) or len(order) != 3:
        raise ValueError("unexpected source")
    graph = Cuts(order, width=5000)
    proof = graph.prove()
    if not proof or proof["rule"] != "rigid cuts" or proof["verdict"] != "halt":
        raise ValueError("cut proof failed")

    size = [1, 1]  # rigid marker and Q
    depth = [0, 0]
    for i, word in enumerate(graph.payload[2:], 2):
        if len(word) > graph.width or any(abs(c) >= i for c in word):
            raise ValueError("noncausal or oversized payload")
        size.append(1 + sum(size[abs(c)] for c in word))
        depth.append(1 + max((depth[abs(c)] for c in word), default=0))

    # Each terminal middle was passed through join's width check.
    pure_size = graph.width * max(size)
    joins = 3 * proof["longest"] + 2
    if not (proof["height"] <= 9400 and joins <= 11000 and
            max(depth) <= 1800 and pure_size < 2**3500):
        raise ValueError("outside the hypotheses of note 199")
    return dict(rank=proof["height"], joins=joins, depth=max(depth),
                letter_bits=max(size).bit_length(), segment_bits=pure_size.bit_length())


if __name__ == "__main__":
    for row, bits, order in CASES:
        print(row, measure(bits, order))
