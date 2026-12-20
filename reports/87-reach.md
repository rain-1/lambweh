# Which proofs travel?

**Eight of 25 methods reproduce all 29,536 divergence proofs in the pooled experiment.** There are exactly six ways to choose those eight. Yet choosing the smallest set on the old ledger alone loses 33 wins on other terms. The [theorem discovered through this experiment](88-flow-separation.md) explains why one probe is subsumed by flow, and why two probes can escape every fixed history depth.

We use weak head, call by name. An unapplied lambda halts. Divergence requires infinitely many head contractions. The large panel asks only for divergence. The two specialist panels also search for halting proofs and separate weak head from full β-normalization. These are measurements of incomplete searches. None of the misses reopens an archived verdict.

## What was measured

The [binary matrix](../results/reach/head.csv) has one column per independently invoked method. The method sees the term, never a previous success or its historical label. We used the seeded ledger sample and 42-bit residuals of [the earlier benchmark](../cross_bench.py), then the non-null entries from the archived head43 and head44 dictionaries. The last two consist of simplified goals indexed by source size. The same goal can arise at different sizes. These historical panels were available during development. They are neither blind tests nor uniform samples of all programs.

| Panel | Known divergers | Halting controls | Proved divergent | Minimum columns for these wins |
|---|---:|---:|---:|---:|
| Ledger | 12,000 | 1,232 | 11,991 | 5 |
| 42 | 4,751 | 148 | 4,561 | 6 |
| 43 | 5,349 | 314 | 4,869 | 7 |
| 44 | 9,593 | 534 | 8,596 | 7 |
| Distinct terms | 31,200 | 2,215 | 29,536 | 8 |

We ran all 25 tests on all 33,921 rows. All 506 repeated observations agreed. No method fired on a halting control. The 1,664 remaining known divergers need other methods or budgets. The labels come from previous project results, some obtained by related algorithms. This agreement check is no substitute for proof checking.

## Which ideas matter?

Group the columns before counting sole wins. A sole family win allows any number of proofs from that family and no proof from another listed family.

| Family | Distinct wins | Sole family wins | Equal share of each covered term |
|---|---:|---:|---:|
| Control flow, including forwarding | 28,640 | 8,795 | 15,690.38 |
| Weight invariant | 11,868 | 553 | 4,169.98 |
| Productivity, pair and all single counters | 11,862 | 0 | 3,155.23 |
| Six fixed two-probe tables | 10,168 | 281 | 2,837.80 |
| Execution with cycle or stack growth | 8,815 | 12 | 2,290.68 |
| Other fixed chains | 7,057 | 0 | 1,391.92 |

A term solved by r families contributes 1/r to each. This is the expected marginal contribution in a uniformly shuffled order, since each has probability 1/r of arriving first among the winners. The grouping is a choice. For example, preprocessing is credited to the final method, and the shortlist is separated from other chain models. No claim concerns all possible tables.

**Best individual coverage** goes to simplification followed by depth-one flow with variable forwarding (`shrink_alias`), at 27,280. **Most sole wins** goes to ordinary depth-two flow, at 776. The surprise is `table2`, the third entry of the [shortlist](../probe_order.py). It has 4,771 wins including 278 sole wins, 180 on the 44 panel alone. Across all rows including repeats it cost about 0.20 CPU seconds against 17.53 for depth-two flow. These are aggregate in-process timings from [one run](../results/reach/head_cpu.csv), excluding parsing. A redundant early pass can be a useful accelerator.

Of the [3,599 ledger terms excluded from all finite monotone chains](85-prefixed.md) at the root, 3,594 were caught here. Even the one-probe interpreter proved 1,504 **after simplification**. The exclusion is a property of the original syntax. This is a reason to measure preprocessing separately.

## A small, checkable optimality certificate

For each solved row, form the set of columns that won. To reproduce the union we must intersect each set. Delete duplicates and proper supersets, since intersecting the smaller set suffices. On the pooled WHNF panel only eight constraints remain.

* Six singleton sets force `flow2`, `pump`, `shrink_alias`, `shrink_weight`, `table2` and `table3`.
* One set requires `flow1` or `shrink_flow1`.
* One set requires `flow0`, `single` or `shrink_single`.

All eight sets are disjoint, proving the lower bound. Every choice of one per set works, giving 2 × 3 = 6 minimum portfolios. The [summary](../results/reach/head.json) gives a shortest actual term for every constraint under `pooled.constraints`. For general panels the [analysis](../reach_analysis.py) branches on every element of a smallest constraint, removes the constraints it hits, and memoizes the exact remaining optimum. This is cardinality minimization. Optimizing elapsed time would need a different objective.

On the ledger the five forced columns are the six above except `table3`. Freeze them and test only terms absent from the ledger. They miss 33 of the 17,545 other distinct wins. Of 76 nonempty strict inclusions on that first panel, **21 break** on the pooled data. The [pairwise file](../results/reach/head_pairs.csv) gives counts and a shortest separating term for every direction with an ordinary miss. For example, `flow0` appeared contained in `flow1` across 10,043 ledger successes. There are twelve exceptions elsewhere under the original limits.

## Budget or mathematics?

The [second pass](../results/reach/flow.csv) took selected differences A minus B and ran B with 60,000 work units instead of 2,000. The flow worklist distinguishes saturation with no return, an abstract lambda at the root, and exhaustion. An abstract lambda blocks this analysis even with unlimited work. It does not imply actual halting.

| A won, B missed | Recovered | Abstract return | Still exhausted |
|---|---:|---:|---:|
| flow0 vs flow1 | 12 | 0 | 0 |
| flow1 vs flow2 | 414 | 0 | 13 |
| flow1 vs alias | 45 | 0 | 0 |
| single vs flow1 | 12 | 0 | 0 |
| single vs alias | 10 | 0 | 0 |
| table2 vs flow0 | 0 | 1,378 | 0 |
| table2 vs flow2 | 13 | 381 | 116 |
| table2 vs alias | 49 | 424 | 28 |

This is why a sampled inclusion, a budget failure and a subsumption theorem are different claims. See [note 88](88-flow-separation.md) for the proof and the family generated from the last three rows.

## The specialist panels

For each of 43 and 44, take the first two goals in length and bit order per archived proof rule and verdict, or one when only one exists. Re-run the applicable [specialist searches](../reach_deep.py) independently, replaying every success with `survey.check`. The two matrices contain 77 and 113 rows before deduplication. We retained the first observation per goal for pooling. Two repeated full goals changed between a shared-machine win and timeout. These panels oversample rare proofs by design.

| Distinct goals | Methods | Halts recovered | Divergers recovered | Smallest union cover | Sole wins |
|---|---:|---:|---:|---:|---:|
| [Weak head](../results/reach/deep_head.csv) | 44 | 11/11 | 56/59 | 17 | 31 |
| [Full normalization](../results/reach/deep_full.csv) | 55 | 24/24 | 71/77 | 20 | 39 |

The shared machine leads weak head with 15 wins. Bounded-stack CTL leads full normalization with 22. On the full panel, orbit induction has six wins, five of them sole wins. These results argue for keeping specialist proofs available. The [head](../results/reach/deep_head.json) and [full](../results/reach/deep_full.json) summaries also separate halts from divergence. There were 352 and 641 CPU timeouts respectively on distinct goals. No solver synthesis was included. Some columns search over internal parameter choices, and individual rules share libraries. The comparison is between entry points, not independent codebases.

## Reproduction and data conventions

Run on Linux from this repository. The optional last step uses [Church Growth](https://github.com/rain-1/church-growth/blob/main/reports/161-reach.md) checked out alongside Lambweh and creates a standalone interactive matrix in `build/reach.html`.

```sh
python3 reach.py -j 3
python3 reach_flow.py
python3 reach_deep.py head full -j 3
python3 reach_analysis.py results/reach/head.csv results/reach/deep_{head,full}.csv
python3 -m unittest test_reach
python3 reach_explorer.py
```

The [broad runner](../reach.py) tests execution for 32 steps with the 1,000-node guard, ordinary flow at depths 0–2 and forwarding at depth 1, the root weight predicate, the productive-operands predicate, pair, the one-probe interpreter, three other fixed chains and six two-probe tables. Six variants independently run size-nonincreasing β-simplification before their test. The `identity` variant had no successes and cannot supply evidence of subsumption. In this matrix 1 means a divergence proof and 0 means no proof within that method's native bounds. The ledger tag is a previously established minimum probe count or exclusion method, used only for checks and subgroup analysis.

Specialist searches have a 100 ms process CPU timer per cell and a 950 MiB worker address-space cap. Replay is outside the timer. A 1 means the archived verdict was recovered, 0 an ordinary miss including internal limits, ? an external timer, ! a caught resource exception and - an inapplicable closed-only search. Timings and near-limit wins may vary. Every cover and inclusion uses just the observed 1s. The pair files separate cases where B was interrupted or inapplicable from other A-only hits. The full goals may use one free variable as in the original survey. No unlabelled frontier is included.
