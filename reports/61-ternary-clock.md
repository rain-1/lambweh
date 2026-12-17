# The same ternary clock at two scales

*Lambweh note 61 · A finite self-similarity theorem for the last 44-bit case*

    01000110100001100110000111000000111100111010

This program reaches weak head in 16 steps. **Full beta-normalization
remains open.** There is now a way to follow one branch much farther
and to explain some of its arithmetic. The most striking result concerns
two runs *inside the same term*. One uses a repeating calculation lasting
1,474,510 heads. In the other, the repeating calculation lasts

    29,328,825,914,365,798,743,917,608,298,330 heads.

Between repetitions the computation does a little extra work. Record the
cost of that work as a pair (variable heads, beta contractions). Compare
the two sequences after subtracting (40, 1487) from each pair at the
larger scale. The following is a computer-assisted finite theorem.

* In two corresponding blocks of **200,871,492,341,599,486,564** entries
  each, the pairs agree at every position except two.
* At both exceptions the smaller pair is (17, 650) and the adjusted
  larger pair is (31, 1106). Both occur at the same place inside a
  ternary carry.
* If the program has a normal form, its longest path through variable
  heads exceeds **2^173**, even with identical subtrees shared.

The agreement is about costs along particular paths. It grants no
permission to replace one subterm by another. All shortcuts below are
checked on the terms themselves.

## What moves on a tick?

The first contraction gives F F. Use literal abbreviations

    F = λx.x (x (H x))      H x = λy.x (B y)      B y = λz w.y (z w).

Expose a head under lambdas until it is a variable. Every argument of
that variable is a necessary subproblem for a full normal form. One
**descent** exposes the head and chooses one of those arguments. Record
one head and the number of actual beta contractions used in exposure.
Passing under an unapplied lambda is free. A path of d descents leaves
a further subproblem, so any normal form has height at least d + 1.
Two different vertices on this path cannot have identical finite
subtrees since one is a proper descendant of the other.

Use the reverse argument stack w of [the machine](../rigid_machine.h).
Start with 81 last-child descents from F F as in [note 58](58-nested-copies.md).
When searching, start at w[3] at arity eight and w[0] otherwise. Scan
toward larger indices until the argument contains F. If this fails at
arity eight, try w[2] and then w[1]. This last provision continues past
a fork where the preference of [note 60](60-return-traces.md) runs out.
If no choice succeeds the search is inconclusive.

At the smaller scale take 1,474,984 more descents, then learn a return
T over the next 1,474,510 descents. A **tick** consists of a short
lead-in of individual descents until T matches, followed by T itself.
We count the cost of the lead-in separately. During replay each shortcut
follows the children chosen when it was learned. A fresh search at the
new input could choose differently.

## Why one run proves a rule with holes

The argument works for any finite sequence of descents in this machine.
Keep the original suspension graph fixed while executing the sequence.
Mark each original constructor inspected by head exposure. Starting at
the input root, keep the marked constructors and replace uninspected
subgraphs by holes. Keep F and rigid variables literal, treating the
latter as a single symbol X. Record the output as new constructors over
references into this input pattern.

For any match of the pattern, there is a path with exactly the recorded
cost ending at the instantiated output. To prove it, follow each exposure
with the same pending arguments under substitution. Only the current
head constructor and availability of arguments determine the next
instruction. Every original constructor demanded there is marked. Every
new one is built by the same instruction from corresponding arguments.
Every rigid variable still stops exposure, including fresh ones introduced
on crossing a lambda. Thus corresponding stacks have the same length,
and taking the recorded child is legal. Induct over the path.

The implementation requires repeated input nodes to match the same
suspension identifier. It can miss legitimate matches that happen to
have different representations. The proof only uses the implication
from a successful match. In particular, a hole may change whether it
contains F. That bit selected the path during learning and plays no role
in its validity.

This argument composes. When learning a larger return, mark every old
constructor demanded by a successful smaller match. Shared references
remain shared under substitution. A failed probe does nothing to the
path. The checker rejects an old node in the output if it cannot be
named from the projected input. Garbage collection fixes the initial
graph during learning and relocates only newer nodes. No hash or equality
of costs is used to establish a return.

The first T has just 131 non-atom input nodes including 38 holes. Its
output needs 55 new nodes. The same algorithm will later compress a
block longer than 10^51 descents into 608 non-atom input nodes, including
54 holes, and 636 new nodes.

## The arithmetic inside one scale

Write v(n) for the number of factors of three in n. Write c(n) for
0 when v = 0, 411 when v = 1, and 416 + v otherwise. The following
schedule specifies where to try matches. An unsuccessful mandatory
match invalidates the calculation. A distance in ticks can be traversed
using previously checked blocks that fit, longest first.

1. Take 1,687 ticks and learn S over the next 1,334.
2. Learn M. For n from 1 to 727, take a short word of ticks followed
   by a match of S. When v = 0 the word has the single lead-in length
   18. When v > 0 its lengths are 8, then 3 + v copies of 4, then
   5, 5, 17. At the larger scale subtract 40 from lengths throughout.
   End M with another 1,334 ticks.
3. Take 1,769 ticks and M. Learn L starting with another 1,769 ticks
   and M. For n from 1 to 2,185 append 1,347 + c(n) ticks followed by M.
4. Take 1,950,072 ticks and L. Call this position the anchor. Learn
   P₀ from here by appending 1,950,072 + c(n) ticks followed by L for
   each n from 2 through 2,185.

The lengths in ticks are identical at both scales.

| Block | Ticks |
|---|---:|
| S | 1,334 |
| M | 973,689 |
| L | 2,131,730,136 |
| P₀ | 4,659,957,875,290 |

Now start again at the anchor. Apply Pᵢ, advance until it matches again,
apply it, and repeat the search and application once more. Learn this
whole run as Pᵢ₊₁. Both intervening gaps have the same tick length g(i)
for every i from 0 through 15, checked at both scales. Subtracting
6,402,016,511 gives this table.

| i | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| offset | 0 | 1 | 2 | 3 | 4 | 4 | 415 | 826 |
| i | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 |
| offset | 833 | 834 | 835 | 836 | 837 | 837 | 1248 | 1470 |

Adding 833 to the first row correctly predicts seven entries of the
second row. It misses the last by 189. The change occurs in the first
gap where the alternate child at arity eight is used at the small scale.

**Carry law.** Number the 3^k copies of P₀ inside Pₖ starting at one.
After copy n, for 1 ≤ n < 3^k, the gap has length g(v(n)).
Indeed, inside each third adding a multiple of 3^(k−1) to the local
index preserves its valuation. The two boundaries between thirds have
valuation k−1. This proves the claim by induction for 0 ≤ k ≤ 16.
Consequently the total number of ticks is

    |Pₖ| = 3^k |P₀| + Σ_{0 ≤ i < k} 2 × 3^(k−1−i) g(i).

The last two gaps in the construction of P₁₆ are the ones between
thirds. In each of those gaps the exceptional lead-in follows exactly
2,134,655,467 ticks. That specifies both positions without printing a
word with twenty-one digits in its length.

## How to get from one scale to the other

Here is the bridge. Put G = 6,402,017,981 and K = 2,134,655,467.
At the smaller scale write R for G ticks followed by P₁₆.

Starting at the end of P₁₆ take two more R's. These give the smaller
P₁₇ discussed below. Take another 5 × 99,021 + 2 copies of R. Learn
a rule whenever none of the previously learned variants of R matches.
This needs 117 variants. Now learn a single return Z for the next
99,020 copies of R, using those variants. Advance K ticks. This is
where the larger clock starts.

The first lead-in there costs (44, 1596), compared with (4, 109) at
the smaller scale. Learn the larger T by taking, in order,

    G − K smaller ticks, smaller P₁₆, Z, K smaller ticks.

Thus the cut is inside a group of 99,021 copies. Z does almost all
the work. What gave away the cut experimentally was that successive
groups agreed for 99,020 entries, leaving just one place to look for
the change. At the new scale start the same schedule from that first
lead-in, including it in the 1,687 initial ticks.

| Return | Variable heads | Beta contractions |
|---|---:|---:|
| Smaller T | 1,474,510 | 45,138,833 |
| Larger T | 29,328,825,914,365,798,743,917,608,298,330 | 897,835,995,709,615,671,606,714,104,784,867 |

## A proof about words, and a second kind of exception

For individual ticks compare lead-in pairs. For a reuse of S, M or L
require the same previously compared block in the same position.
For Pᵢ₊₁ use the three copies of Pᵢ and compare both intervening gaps.
Induction on construction order proves the claim about the expanded
words. A learned return can be used this way because the proof with
holes preserves the whole path. There are **759,697** corresponding
events in the construction through P₁₆, including the preparatory
stages. The checker compares them directly. The two exceptional events
are in the new gaps at the final stage, so neither has yet been copied.

Let Δ be the larger T cost minus the smaller T cost plus (40, 1487).
As a cross-check, for all blocks S, M, L, P₀ through P₁₅, the cost
difference is the number of ticks times Δ. For P₁₆ add (28, 912).

We can now do **one more tripling**. Form P₁₇ at each scale using two
gaps of G *paired* ticks. In each of these gaps at the larger scale,
after K ticks, insert the following shorter operation.

    45 individual descents, G − K smaller ticks, smaller P₁₆, K smaller ticks.

It omits Z entirely. Both insertions cost exactly

    Q = (296187939067125142585084069, 9067127131715652958531161595).

Immediately after each insertion the next paired lead-in changes
from (31, 1155) to an adjusted (30, 1114). Every other paired entry
in these two gaps agrees. The three copies of P₁₆ bring six earlier
exceptions with them. Thus across P₁₇ there are **eight** differing
pairs and **two** insertions. The carry law extends to k = 17 with
g(16) = G when counting paired ticks. With N = 602,614,477,037,602,495,654,
the difference of the two P₁₇ costs is exactly

    N Δ + 3 (28, 912) + 2 (−1, −41) + 2 Q.

This explains why even a very accurate linear cost prediction can
break down. At the same offset where a lead-in changed, an entire
extra computation now fits between corresponding ticks.

## What this proves and what is missing

Including the path from the original program to the larger anchor,
the replay reaches the end of the larger P₁₇ after

    17673975090637586378138942443678802567567380302136307 descents
    541048969023916557618361833013983502146437585043959963 beta contractions.

The second count includes the first contraction to F F. These count
the selected path only. Prefixes replayed for learning are counted
once. If a full normal form exists, its height therefore exceeds
2^173. This improves the height bound of [note 58](58-nested-copies.md).
That note still gives a much larger lower bound on total unshared work.

The construction exposes a precise question for an induction. What
information in the arguments at offset K decides whether to traverse
Z, to omit it, or to change the lead-in? A useful invariant would
describe those arguments before and after a change of scale. The
arithmetic shows where to look. It does not establish closure of the
class of possible arguments. A finite counter can run through both
scales. Proving divergence would require a way to continue indefinitely.
Proving normalization would also require control of the other branches.

## Reproduction and trust

Run on goblin with Python 3.10+, a C++17 compiler and the Boost
Multiprecision headers.

    python3 branch_clock.py 01000110100001100110000111000000111100111010
    python3 -m unittest test_branch_clock

The [C++ checker](../branch_clock.cc) learns all the patterns afresh
and checks the two words and the extension. Path costs use arbitrary
precision. The [Python wrapper](../branch_clock.py) verifies the
nonerasing prefix to F F, counts the gaps by valuation and checks the
cost identities independently from the reported block totals. The
prefix test is shared with [note 57](57-rigid-copies.md). The
Python arithmetic by itself cannot certify a path. This proof relies
on the exposure machine, symbolic matcher, and the arguments here.
The cuts and schedule were found experimentally and are supplied to
the checker. There is no automated discovery claim for that schedule
and no new verdict in the census.
