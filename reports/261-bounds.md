# One winner in the 50-bit positive archive

*Lambweh note 261 · [Size ledger](../results/archive50/bounds.csv) · [Checker](../bounds261.py) · [Source accounting](259-archive.md)*

**The triple square wins outright among the 67,618,482,994 positive sources through note 257.** This is a computer-assisted comparison of programs already classified as fully normalizing. The 4,013 full holdouts in that snapshot remain outside the quantifier.

    D = λf z.f (f z)       L = λx.x D x       S = λx.x L x
    T = (λu.u u u) S
    01000101101010000101100001011000000111001110101010

Use full β-normalization without η and count bits in the unshared BLC encoding. The exact length of T's normal form is [calculated in note 258](258-scoreboard.md#exact-score). It exceeds $2^{N(P)+4}$ for the 46-bit nested square P, although it still falls short of the published 47-bit candidate. The question here concerns exactly 50 input bits.

## Accounting for the last 1,483

[Note 259](259-archive.md) bounds all but the [shortlist](../results/archive50/50.csv) below T. The checker uses the first sufficient comparison on each original 50-bit input. Its counts depend on the order of tests.

| Reason | Sources |
|---|---:|
| Reduces to the mxdys 43-bit winner | 25 |
| Unused binder on a ranked 48-bit source | 329 |
| Positive iteration at depths 0, 1, 2, 3 | 14 + 419 + 227 + 27 |
| Intersection types | 72 |
| Multiset ranking | 15 |
| Forwarding expansion | 41 |
| Orbit at depths 0, 1, 2, 3 | 96 + 26 + 7 + 2 |
| Lazy or eager replay | 166 + 14 |
| Semantic type order | 2 |
| Triple square itself, row 1015 | 1 |

A particularly useful distinction appears in the first two rows. The 25 sources have **exactly** the score of mxdys's term. Non-growing β contractions on the entire input produce that closed term, so there is no residual context to price. For the other 329 the checker matches the literal source after removing two initial zero bits against the [48-bit bounds ledger](../results/archive47/bounds.csv). Those normal forms grow by exactly two bits, even when they already had leading binders. The [48-bit comparison](207-archive.md) bounds their scores by $N(P)+4$ after that increase. The [46-bit comparison](202-nested-square.md) places mxdys's score below $N(P)$.

## Iterations and contexts

Twenty-nine assignments use the third level of nested induction. The [depth-three bound](260-search.md) is the key additional inequality beyond the previous archive. It applies to the budgeted positive iteration and orbit proofs. In both tests the checker rejects deeper proofs as a method of excluding T.

For positive iteration, the input to [depth](../archive48.py) is the single exceptional goal. The checker reconstructs that singleton list from the **entire** source using [goal reduction](../nf_reduce.py). It first tries the goal directly, then up to twelve leftmost or six parallel β developments, stopping each sequence above 256 bits. Of 687 successes, 677 are direct, six use leftmost contractions and four use parallel steps. For a cached proof the height counts its inductive premises even on repeated uses. The [size argument](205-archive48.md#a-uniform-size-theorem-for-shallow-proofs) charges each such use at the current sizes. Each replay has at most 3,000 judgments and 512 child calls per judgment.

Any rigid names merged when opening the source can be separated again without affecting redex positions or the number of nodes. Shrinking never increases bit size. The rule restoring omitted binders and rigid heads adds at most 50 context nodes to the tree. A quoted goal with $v$ vertices therefore contributes to a closed score at most $(v+50)(v+52)$, including all index shifts. This polynomial allowance is absorbed by the final size update in the depth bound.

The [orbit rules](207-archive.md#bounding-iterations-when-the-exact-count-is-gone) apply to the whole closed source or a β reduct. They track small counts exactly and larger counts modulo four with a lower bound. Equality of descriptions allows repeating a checked transition on each new concrete realization. At most 3,000 paid visits are allowed and the input to the orbit proof has fewer than 1,000 vertices. Of 131 successes, 129 use the original source. Both depth-three proofs, rows 653 and 841, are in this group. The integer following the slash in an orbit entry indexes the version tried, starting at zero.

## Other bounds

Put $H_0=1$, $H_{j+1}=2^{H_j}$. The square alone exceeds $H_{2^{4096}+8}$ since $h^{[j]}(1)\ge H_j$ in [note 202](202-nested-square.md) and its iteration count exceeds $2^{100000}+10$.

* [Intersection replay](206-benchmark49.md) gives a bound of $H_{d+8}$ with $d<2^{4096}$. The checker validates the explicit derivations and the expanded depth estimates for compressed proofs.
* [Multiset replay](207-archive.md#a-finite-bound-from-a-multiset-ranking) validates at most 40 preliminary steps and ranks at most 1,000. For 50 bits use $25^{2^{40}}<H_6$ as the starting node bound. The same $H_{4000}$ ceiling follows.
* [Forwarding](139-eta.md) produces 4 terms of length 42, 32 of length 43 and 5 of length 44. The checker excludes 44-A. Each saves at least six bits per η contraction, so these are single expansions. By the [lifting estimate](206-benchmark49.md) at most four times the shorter normal form's nodes suffice to normalize the expansion using β alone. The 42-bit maximum is below the classified 44-bit leader by padding, and both the 43- and 44-bit leaders lie below the five-copy spine Q by [Church Growth 461](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/461-shorter.md). Thus even $(4N(Q)+2)^2$ is sufficient, below [the square](203-square-lean.md).
* [Lazy and eager replay](200-bounds.md) uses at most 50,000 entries, with the lazy type shortcut disabled. Even with 25 source vertices each subderivation needs fewer than 1,000 child calls. The resulting $H_{10}$ bound still holds.
* [Semantic order](207-archive.md#allowing-recursive-results-while-bounding-the-order-of-arguments) gives orders 32 and 6 for rows 598 and 685, both join proofs. The former uses three parallel developments followed by six β simplification passes, the latter one simplification pass. The checked starting trees have fewer than 1,000 nodes, giving the same $H_{4000}$ ceiling.

## Replay

From the repository root with Python 3.11+ and [Church Growth at 71aad07](https://github.com/rain-1/church-growth/tree/71aad073bea231318a762cd1f49e459f40803ba1) in the sibling directory, first run [the accounting checks](259-archive.md#replay). Then run

~~~sh
set -eu
tmp=$(mktemp)
python3 -B bounds261.py ../church-growth > "$tmp"
cmp "$tmp" results/archive50/bounds.csv
rm "$tmp"
~~~

The ledger appends the six later scores of [note 259](259-archive.md#six-later-scores) after the shortlist rows. They are counted only once. The ranking depends on the archived classifications, previous bounds, handwritten arguments and their finite checks. No new Lean proof of an archive maximum is claimed.
