"""Replay the non-wrapper 35-bit witness, including Tromp's parser."""

from blc import encode, parse
from check308 import term, classify
from normal_size import trees, stack

# 232-bit universal machine from the OEIS reference
# https://gist.github.com/tromp/86b3184f852f65bfb814e3ab0987d861
u = (
    "0101000110100000000101011000000000011110000101111110011110"
    "0001011100111100000011110000101101101110011111000011111000"
    "0101111010011101001011001110000110110000101111100001111100"
    "0011100110111101111100111101110110000110010001101000011010"
)
program = "0100010110101000000111001100110110"
assert __debug__ and len(u) == 232 and len(program) == 34
assert encode(parse(u)) == u
assert classify(term(program, "")) == 0
raw = term(u, program + "0")
decoded = term(program, "0")
d, normal = trees(decoded, witness_bits=3638)
assert d == stack(decoded) == (3638, 1199)
assert len(encode(normal)) == d.bits
full, nf = trees(raw, witness_bits=3638)
assert stack(raw) == full
assert nf == normal
print("after decoding", d)
print("including parser", full)

# Independent readback formula, with x and y under two binders.
F = parse(program[14:])
assert F == (((1, (0, (0, 1))),),)
x, y = 1, 0


def twice(t, z):
    return t, (t, z)


def finish(c):
    return (((c, twice(y, c)),),)


B = finish(twice(x, F))
A = finish(twice(twice(x, B), F))
v = twice(x, A)
q = twice(v, B)
r = twice(q, F)
assert [len(encode(z)) for z in [F, B, A, v, q, r]] == [20, 74, 398, 408, 894, 1812]
assert finish(r) == nf
