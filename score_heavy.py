"""Small upper bounds for the 46-bit full-normalization sample. See note 200."""

import sys

from blc import parse
import eager_nf
import lazy_halt
import normal_size


# One-based positions in the candidate batch. These choose an evaluator only.
SAMPLES = {
    24: "0100010101011010101010000001110000111100111010",
    26: "0100010101100110101010000001110000111100111010",
    29: "0100010101101010100000011100101011100011101010",
    30: "0100010101101010100000011100111001011100011010",
    37: "0100010110011010001100000011100110011100111010",
    38: "0100010110011010100000011100101011100011101010",
    39: "0100010110011010100000011100111001011100011010",
    44: "0100010110100110100000011100111001011100011010",
    45: "0100010110100110100000011100111001100111000110",
    46: "0100010110101000000101100001111001111000110110",
    47: "0100010110101000000110011100111001011000111010",
    48: "0100010110101000000111001110010101100011011010",
    49: "0100010110101000000111001110010101110001101010",
    50: "0100010110101000000111001110010111010011000110",
    69: "0100011010000110011000000111001111000011110110",
    70: "0100011010000110011000000111001111001111000110",
}
ROWS = {bits: row for row, bits in SAMPLES.items()}

# F = λx y. x (x (x (λz.y) y))
F = (((1, (1, ((1, (1,)), 0))),),)


def small_index(t):
    """Recognize (λx.T[x]) F with T ::= x | T T and index at most four."""
    def index(u):
        if u == 0:
            return 0
        if type(u) != tuple or len(u) != 2:
            return None
        a, b = map(index, u)
        if a is not None and b is not None and (1 << a) + b <= 4:
            return (1 << a) + b
        return None

    if (type(t) == tuple and len(t) == 2 and t[1] == F
            and type(t[0]) == tuple and len(t[0]) == 1):
        return index(t[0][0])
    return None


def prove(bits):
    """Return a rule proving a full NF of < H_10 bits, or None on a miss."""
    row = ROWS.get(bits)
    if row is None or len(bits) != 46:
        return None
    t = parse(bits)
    if row in (30, 39):
        if small_index(t) == 4:
            return "application-index-4"
        return None
    if row == 46:
        try:
            size = normal_size.stack(t, limit=100000)
        except normal_size.Limit:
            return None
        if size.bits.bit_length() <= 12500:
            return "stack-size"
        return None
    prev = sys.getrecursionlimit()
    try:
        sys.setrecursionlimit(max(prev, 100000))
        if row in (24, 26):
            result = eager_nf.search(t, limit=50000)
            if result and result["nodes"] <= 50000:
                return "eager-replay"
        else:
            result = lazy_halt.search(t, cut=False, limit=50000)
            if result and not result["cuts"] and result["closures"] <= 50000:
                return "lazy-replay"
    finally:
        sys.setrecursionlimit(prev)
    return None


if __name__ == "__main__":
    for i, bits in SAMPLES.items():
        rule = prove(bits)
        if rule is None:
            raise SystemExit(f"miss on {i}")
        print(i, bits, rule)
    if small_index(((0,), F)) != 0 or small_index(((0,), (0,))) is not None:
        raise SystemExit("grammar self-test failed")
    if prove("0010") or prove(SAMPLES[30][:-1] + "1"):
        raise SystemExit("unexpected match")
