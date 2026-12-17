# An 892-digit exponent from cutting only the middle copy

*Lambweh note 69 · A bound on the last 44-bit case*

For the program

    01000110100001100110000111000000111100111010

**if a full beta-normal form exists**, the number of variable
occurrences and the ordinary leftmost-outermost beta cost both exceed
**2^(10^891)**. The height in variable heads exceeds **2^2961**,
including with identical subtrees shared. Weak head takes 16 steps.

The two bounds come from an unconditional normalization proof with
**333** completed word states. The [exact bit length and marked
height](../results/resets44.json) each have 892 decimal digits.
The previous [free occurrence](66-affine-counts.md) and [height](67-marked-height.md)
bounds used a 103-state proof.

## Make the copies first

In [note 65](65-eight-copies.md) every single proper cut in the
specified tree of s normalized. But cutting a factor there changes
every future copy. We may instead reduce until copies have separated,
then cut just one. In particular it is possible to remove something
from the middle copy while leaving both of its neighbours intact.

Use the notation of [note 68](68-reset.md). Here X and Y are rigid
and Y marks the argument in V(P)⟨Y⟩. In the syntax of note 65,
P = A A [A] B [X] by the box laws. Put

    V(t) = A⟨L(t)⟩                 s = V([X] (A⟨X (V(P)⟨Y⟩)⟩))
    d = P L(P) Y                   u = L(P) L(d)
    h = P L(P) Y X u               e = C(X X u X u [X u]).

The equations below are beta conversions. Do not collapse adjacent
rigid variables here. From A⟨t⟩ = C(t t [t]) and [a][b] = [a b],
we get V(t) = C(L(t) L(t L(t))). Applying this to Y for t = P
gives u. The outer [X] composed with A⟨X u⟩ then gives e.

Consequently s converts to C(L(e) L(e L(e))). To expose the cut use

    u [X u] = L(P) L(h)
    e       = C(X X u X L(P) A [h]).

In **just the second** e, replace the contiguous prefix inside C
through the displayed A by a fresh X. Call the resulting factor m.
The whole question now has the form

    m = C(X [h])
    W = C(L(e) L(m L(e))).

We count this W with the full, unshortened other two copies of e.
The [implementation](../word_resets.py) constructs the tree without
sharing the occurrences in the proof graph. Its arithmetic routine
may still share identical intermediate results.

## Two measurements of W

The ordinary finite word proof establishes N(W). For its unshared
normal form let M count free occurrences of X and Y together and
let H count the most Y heads on any one path. The calculation gives

    bit_length(M) = 1.045958872145347… × 10^891
    H             = 2.837174514842433… × 10^891.

The ellipses here truncate the integers for display. For M we
calculate the affine transformations of note 66 twice at 4,096 bits,
rounding in opposite directions. Both bounds have the same bit length.
For H the maximum and addition calculation of note 67 uses exact
integers. Only the second count distinguishes Y. The cuts in the
qualitative checker do not throw away contributions to either count
in the separate arithmetic calculation.

## Restoring what was cut

The prefix removed from the middle copy contains an inherited X.
In the earlier projections from node 27 every X stood for a factor
containing at least one inherited K. The other free occurrences
counted in W likewise stand for factors containing a K or Y. We can
use fresh names for each occurrence before lifting the reduction.
This matters because the removed prefix also contains Y. Its own
marks are simply ignored for the lower bound.

Assume the full program normalizes. By nonerasure all the necessary
subterms normalize. Lift the normalization of W through substitution
of the removed factor. Every counted free occurrence contributes at
least one inherited occurrence, and no later lambda-I contraction
can delete the last copy. The selected chain of Y heads outside
the cut also survives. A redex can copy a chain inside its argument,
or retain a chain in its body, and a chain cannot cross between those
two separate subtrees. None of the marked heads is a redex.
Confluence allows the beta conversions above.

This gives at least M inherited occurrences and a path with at least
H marked heads inside the fifth split. Restore the two rigid prefixes
as in notes 66 and 67. Each restored occurrence brings its own copy
of an argument with head cost at least 86 in full normal order.
The prefix substitutions keep the existing children of every marked
head. Linear simplifications made by the splitter cannot increase
the remaining normal-order cost, as proved in note 66. Thus total
cost is at least 86 M, size at least M, and height at least H.
A path in a finite tree cannot visit two identical subtrees at
different depths. This explains the height claim with sharing.

No bound here implies divergence or a minimum proof size.

    python3 word_resets.py 01000110100001100110000111000000111100111010
    python3 word_counts.py 01000110100001100110000111000000111100111010 --prices
    python3 -m unittest test_word_resets test_word_counts
