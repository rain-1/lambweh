# Reducing the 50-bit positive archive to 1,483 candidates

*Lambweh note 259 · [Shortlist](../results/archive50/50.csv) · [Accounting](../archive259.py) · [Triple square](258-scoreboard.md)*

**At exactly 50 bits, 67,618,481,511 of the 67,618,482,994 classified normalizers are already smaller than the triple square by elementary screening and six earlier proofs.** The remaining 1,483 include the triple square itself at data row **1015**. All these terms have full β-normal forms. The separate 4,013 full holdouts in [note 257](257-frontiers.md) are outside this comparison. Scores count the bits of the full unshared BLC syntax without η.

This is a computer-assisted bound relative to the archived census. It leaves the ordering of the shortlist to further work.

## Reconstructing the population

| Positive evidence | Sources | Sent to the shortlist |
|---|---:|---:|
| Two bounded passes | 67,617,628,088 | 0 |
| Full search on residual sources | 838,047 | 100 |
| Later proofs through the rankings panel | 16,853 | 1,383 |
| New positives between rankings and note 257 | 6 | 0 |
| Total | 67,618,482,994 | 1,483 |

The [sweep summary](../results/sweep/summary50.json) records 67,928,087,938 sources and 311,535,668 misses on the first pass. Add back the 1,075,818 normalizers of the second pass to obtain the first row. Both passes counted completed outputs directly. Their largest scores were 9,996 and 4,352 bits respectively.

[The loader](../score_frontier.py) checks the decompressed [source stream](../results/sweep/full50.hex.gz) digest and verdict totals for 9,396,865 residuals. Their 838,047 positives bring the sweep to exactly 67,618,466,135 normalizers. This matches the archived total without any contribution from older positive verdicts.

At that point there were 56,533 full questions. The loader joins by reduced goal where proofs are shared and by original BLC string for source-specific proofs. It checks consistency and exact agreement with both the [thin](../results/thin/remaining50.csv) and [rankings](../results/rankings/remaining50.csv) open panels. By rankings there were 16,853 additional positives, 35,183 additional negatives and 4,497 full questions. A second [positive-only extraction](../benchmark49.py) agrees on all 16,853 original strings. Next [note 218](218-frontiers.md) and the subsequent rounds through [257](257-frontiers.md) contribute 478 negatives and six positives. The final accounting has **309,600,931 full negatives**. Every post-rankings hit must remove a distinct previously open source.

## Why the first screen is sufficient

For the 854,900 sources in the middle two rows, [goal reduction](../nf_reduce.py) finds **371,875 distinct goals**. The [screen](../archive47.py) checks the [goal stream](../results/sweep/full50.goals.gz) digest and membership, reusing successful finite and hoisted table bounds there. It applies the earlier [size tests](197-audit.md) to the remaining 27,750 goals.

| Bound used | Distinct goals |
|---|---:|
| Finite application table | 342,563 |
| Weighted count | 11,883 |
| Shorter closed problem | 10,246 |
| Hoisted table | 2,131 |
| Church powers | 2,008 |
| Simply typed reduct | 1,662 |
| Retained earlier leaders | 2 |
| No first-pass bound | 1,380 |

The last two rows account for all 1,382 distinct exceptional goals. There is exactly one goal in each shortlisted source. **Different sources survive even when they share the goal.** For example 1,105 shortlisted sources contain a literal Church numeral of index at least two, leaving 378 with no such subtree.

Here are the bounds used to justify discarding the other goals.

* The [table argument](197-audit.md) applies with the [larger hoisting allowances](206-benchmark49.md) for a goal with one extra binder. There are at most 26 initial vertices. Hoisting expands by at most $10(s+1)$ from size $s$ per lambda before unfolding names, so $2^{120}$ covers a compiled body and $2^{4000}$ the unfolded program. At most 12,000 call keys with an allowance of $2^{120}$ child requests per key keep the expanded trace below $2^{2000000}$ steps. Ordinary tables have at most 90,000 work items, with an expanded trace bounded by $2^{90000}$ steps. Each contraction at most squares the node count.
* Weighted counts have at most 100,000 binary digits, the Church-power test limits the height to 1,000, and [simple types](192-score44.md) bound the required parallel stages by 1,000. These estimates and the table bounds fit below a tower of 2,000 twos, even after quadratic encoding.
* For a short goal, close a possible rigid marker with one binder and pad to exactly 43 or 44 bits with unused lambdas. The loader rejects an unresolved 44-A. Both classified maxima are below the five-copy spine by [Church Growth 461](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/461-shorter.md).
* The goal reduction only shrinks syntax, opens binders and selects arguments of rigid heads. Restoring rigid names creates no redex. There are at most 50 omitted context bits before restoring their occurrences, at most 25 sibling goals and at most 50 extra bits per variable occurrence in each answer. Thus $10^4$ times one plus the largest goal length covers the entire result. These estimates stay below the [46-bit square](203-square-lean.md) and hence below the triple square of [note 258](258-scoreboard.md).

## Six later scores

Use the original rankings row numbers here. The checks are included in [the next screen](../bounds261.py).

* Row 1767 has weight 69,052 with zero restored binders by [note 230](230-grade.md). Its score is below $2^{2^{280000}}$.
* Rows 1584 and 1611 each have $\lfloor\log_2 N\rfloor=4,294,901,780$, where $N$ is output bit length. Rows 1639, 1878 and 1899 each give 65,292. All five contract in one step to application trees in [note 234](234-full.md) with $(i,j)=(1,0)$. The number of iterations on the rigid argument is 65,536 or 256 respectively. Rounding in both directions in the nonnegative recurrence gives the same integer logarithm.

These widths in the exponents are small compared with the height of the square's tower. No comparison depends on attempting to print the output.

## Replay

Run from the repository root with Python 3.11 or later. The first command checks the joins and the stored shortlist. Rebuilding the shortlist also checks the large source and goal digests. Both rely on the archived proofs and the mathematical bounds above.

~~~sh
set -eu
python3 -B archive259.py
tmp=$(mktemp)
python3 -B archive47.py -j2 50 > "$tmp"
cmp "$tmp" results/archive50/50.csv
rm "$tmp"
~~~
