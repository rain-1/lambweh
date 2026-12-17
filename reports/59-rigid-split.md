# Cutting the last 44-bit case into independent questions

*Lambweh note 59 · A 124-node target for a divergence search*

For ordinary full beta-normalization of

    01000110100001100110000111000000111100111010

we can now extract a small independent test. **If the
[124-constructor term](../results/split44.json) has no full normal form,
neither does the program.** This gives a way to try new divergence
arguments without carrying the entire original suspension. Proving that
the extracted term normalizes would instead reduce the original question
to the fourth argument of E. Both questions remain open.

## Splitting on a variable head

Write N(t) for existence of a full beta-normal form. A rigid prefix here
has the literal form v P₁ … Pₙ where v is a variable inherited from
outside the current obligation. It can have more arguments waiting
outside the prefix. Replace a nonempty collection of occurrences of the
prefix by a fresh variable K, leaving a term L. Then

    N(original)  ⇔  N(L) and N(P₁) and … and N(Pₙ).

For sufficiency follow the head-exposure tree of L. Whenever K is
exposed with pending arguments, substituting the prefix preserves all
those arguments and inserts the Pᵢ before them. They are separate
obligations since the head is a variable. The same argument applies to
any finite set of disjoint cuts and to different names for v.

For necessity this note uses the fact that all terms here are λI.
Every abstraction uses its parameter. Thus a normalizing term has only
finite reductions, as proved in [note 34](34-nonerasing.md). In
particular each Pᵢ normalizes. If L admitted an infinite reduction, the
same contractions after substitution would be infinite in the original
term. The need for the Pᵢ would fail, in general, with erasure.

The test also works after any finite sequence of contractions. Existence
of a normal form is unchanged by confluence. This detail matters here.
Many copies of a prefix have been distributed over separate arguments
of a composition combinator. Syntactic matching too early misses them.

## Automatic extraction

Use the machine and notation of [note 58](58-nested-copies.md).
After the initial contraction to F F, recover the first fourteen
arguments P of the first head. Descend through last arguments 81 times
to E with children E₁ through E₈. In each Eᵢ look for either of the
following prefixes, with v any already rigid variable.

    v P₁ … P₁₄            ↦ K
    v E₁ … Eᵢ₋₁           ↦ Y      (i > 1)

The [splitter](../rigid_split.cc) reduces the head of each candidate
using only the linear rules

    (H a) b   → a (B b)
    (B a) b c → a (b c).

It stops at F or an undersupplied operation. It compares the resulting
application spine to the saved argument lists. A match cuts the whole
prefix. Otherwise it applies the algorithm to the constituent terms,
including the left side of applications. That last step allows a cut even
when the prefix already has further arguments. All node comparisons use
interned syntax with exact ordered-pair comparison. Rigid variables
other than K and Y can share a name throughout this calculation.

Call the resulting terms Lᵢ. The check requires at least one K cut and,
when i > 1, at least one Y cut. The counts below exclude the four atoms.

| i | Constructors of Lᵢ after sharing | Head probes sufficient to cover the other removed arguments starting at Eᵢ₋₁ |
|---|---:|---:|
| 1 | 1,257 | No preceding sibling |
| 2 | 2,281 | 3 |
| 3 | 2,739 | No direct certificate within 32 probes |
| 4 | 2,969 | 10 |
| 5 | 124 | 11 |
| 6 | 44 | 5 |
| 7 | 30 | 2 |

The optional probe follows successive last children of the preceding
sibling, checking for the removed arguments among the children of the
heads visited. A successful check shows those arguments normalize if
the preceding sibling does. Even without that check the splitting
theorem gives

    N(Eᵢ)  ⇔  N(Lᵢ) and N(P₁)…N(P₁₄) and N(E₁)…N(Eᵢ₋₁).

In particular E₂ already requires E₁ and all of P. That settles the
missing implication at row 3. At row 5 the eleven probes give a direct
check independently of the other splits. Combining with note 58 gives

    N(program)  ⇔  N(L₅) and N(E₄)
                ⇔  N(L₅) and N(L₄) and N(L₃) and N(L₂) and N(L₁)
                    and N(P₁)…N(P₁₄).

These questions can be attacked independently. A single divergence
suffices. The earlier fourteen obligations still matter for a positive
answer. The final two rows serve as checks on the method. The seventh
recovers the counts from [note 57](57-rigid-copies.md) after linear
simplification.

## Reusing the fifth question

The [saved graph](../results/split44.json) uses indices 0, 1, 2, 3 for
X, F, K, Y. X represents already rigid variables. Entries in `code`
are numbered consecutively from 4. H and B stand for the literal
lambdas from note 58. An @ node applies its left operand to its right.
The root is 127. Expanding sharing yields 34,358 occurrences of F.

The [exporter](../rigid_split.py) closes X, K and Y with three lambdas.
Each shared definition becomes an application (λz.body) value. All
references go backward and every definition is used. Contracting these
administrative redexes yields the closed version of L₅. This gives a
[5,123-bit input](../results/split44.blc) suitable for independent full normalizers. It immediately
halts at weak head. Its head after 155 beta steps has eight binders,
head variable number two from the outside and one argument. The
existing automatic search on that export returned unknown.

    python3 -m unittest test_rigid_split
    python3 rigid_split.py --child 5 01000110100001100110000111000000111100111010
    python3 rigid_split.py --blc 01000110100001100110000111000000111100111010

With no flags the command emits the first five graphs. The checks
require Python 3 and a C++17 compiler. The graph format is also accepted
by the normalizer in [rigid_copies.py](../rigid_copies.py) after converting
the code rows to tuples. A limit reached in any of these searches is
inconclusive.
