# Three 46-bit proofs and the programs they also settle

*Lambweh note 218 · [Ledger for 46 and 49](../results/round218/ledger.csv) · [Transfer to 47, 48 and 50](../results/round218/transfer.csv) · [Reproduce](#replay)*

**Cases 6, 11 and 28 are solved. Nine full-normalization questions remain at exactly 46 bits.** Each proof gave us a new automatic test. The most specialized argument settled the outstanding weak-head question on 28. The simpler change to grade inference in case 11 produced by far the most decisions.

Use call by name to the first lambda for weak head, full β-reduction without η for normalization. A full negative means there is no β-normal form. We do not infer this from an infinite reduction inside an arbitrary argument. A proof of weak-head divergence suffices for the full negative by standardization.

## What happened on the three targets?

| Specialist | Broad | Weak head | Full normal form | Decisive argument |
|---:|---:|---|---|---|
| 6 | 21 | Halts | None | [Two calls suffice to force an infinite readout](215-six.md) |
| 11 | 38 | Halts | None | [Five grade calculations](216-eleven.md) |
| 28 | 85 | Diverges | None | [A word that calls its successor](217-words.md) |

* **6.** A constant wrapper can throw away an entire computation. We found a grammar of arguments on which at most two calls force a readout containing another such readout. A smallest possible normal form would have to contain a smaller counterexample.
* **11.** The prover can now contract a redex locally when a subterm resists grading. A bound on a function in isolation can be hard to find. Once we see its operand we can unfold the function there and often find a bound on the result. The search starts with the original BLC without any of the handwritten helper names.
* **28.** The [old lower bound](213f-words.md) counted at least $2^{4096}$ compulsory steps if the program ever answered. The new proof uses [nine small counters and two facts about the length](217a-counters.md) to prove a [return law](217b-algebra.md) at every level. The law forces a fresh call at the next level. [Two parameters can vary](217c-family.md), and a finite automaton recognizes the argument profiles on which the checks succeed.

### Exactly 46 bits

The [remaining nine programs](../results/round218/remaining46.csv) are grouped here by weak head.

| Status | Specialist IDs | Broad rows in the same order |
|---|---|---|
| Lambda reached | 1, 5, 13, 14, 24, 27 | 1, 19, 47, 48, 77, 80 |
| Weak head open | 3, 7, 32 | 15, 22, 108 |

The groups refer only to these nine full questions. There are separate weak-head questions on programs already excluded from the size competition. Specialist 1 is [44-A](../VERIFICATION.md#44-bits) under an unused binder.

Under the [archive assumptions of note 197](197-audit.md), the 46-bit count is **5,473,058,886 normalizers, 22,870,201 full negatives and nine open**. The [nested square](202-nested-square.md) still wins among the classified normalizers. This pass found no new normalizers and proves no new maximum.

## How much transfers?

We applied all three tests to 6,604 distinct BLC sources that were full unknowns in the specified starting panels. **589** have no full normal form, including **276** with proofs that they diverge at weak head. We count source strings, so padding and programs reducing to the same core can give multiple entries. There is no claim of 589 independent mathematical problems.

| Exact bits | Starting full questions | Boxes (215) | Local grades (216) | Words (217) | Full negatives | Of which weak-head negatives | Left in panel |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 46 | 12 | 1 | 1 | 1 | 3 | 1 | [9](../results/round218/remaining46.csv) |
| 47 | 447 | 0 | 40 | 0 | 40 | 29 | 407 |
| 48 | 1,023 | 1 | 96 | 1 | 98 | 49 | 925 |
| 49 | 625 | 0 | 20 | 0 | 20 | 11 | [605](../results/round218/remaining49.csv) |
| 50 | 4,497 | 3 | 422 | 3 | 428 | 186 | 4,069 |
| **Total** | **6,604** | **5** | **579** | **5** | **589** | **276** | **6,015** |

The three sets of hits are disjoint here. The 579 grade results are a strong reason to integrate local reductions into the routine search. The counts measure performance on selected survivors of earlier searches and say nothing about logical subsumption. In particular, the 47-, 48- and 50-bit panels have received different levels of earlier attention from the [46- and 49-bit panels](214-frontiers.md).

There are instructive reasons for the other ten decisions.

* At 48 and 50 bits, wrapping either 6 or 28 with one or two unused lambdas preserves its full question. Only the full negative transfers. The wrappers themselves immediately reach weak head.
* At 50 bits, rankings rows **1710** and **2797** give the box recognizer two more inputs. Rows **2477** and **3101** give the word prover the two different bracketings $(F F)F$ and $F(F F)$ after one contraction, for F from case 28. The first already requires $F F$ in operator position. The second contracts to $(F F)(H(F F))$, demanding the same operator.
* All three methods work on families. These sparse hits for boxes and words reflect the particular census and their narrow entry conditions.

## Matching sources

[round218.py](../round218.py) takes the two open lists of [note 214](214-frontiers.md). The ledger retains the earlier specialist and filtered numbers. At 49 bits 388 of the 605 survivors reach a lambda and 217 have unknown weak head. The [last power hit](212-power.md) at filtered row 1871 remains open.

[transfer218.py](../transfer218.py) takes full unknowns from the rankings snapshot at [47](../results/rankings/remaining47.csv), [48](../results/rankings/remaining48.csv) and [50 bits](../results/rankings/remaining50.csv) and removes the exact sources in [note 207's decision list](../results/archive47/decisions.csv). The 50-bit numbers are relative to that rankings snapshot. Only the positive hits of the divergence tests are saved in the [transfer file](../results/round218/transfer.csv). Its `rankings_row` counts from one before filtering. The exact BLC is always the join key. To reconstruct the residual lists, remove those hits from the respective starting panels. These counts do not include any other unmerged later decisions.

For the transfer test we also try the box and word proofs on closed suffixes after removing leading lambdas, recording `pad1` or `pad2` when used. Parsing a suffix as closed verifies that it does not depend on those binders. On all panels the local grade search runs on the whole input with the four fixed weight pairs of note 216. Every verdict that would contradict an existing weak-head answer is rejected.

## Replay

From the repository root with Bash and Python 3, run

~~~sh
bash replay218.sh
TRANSFER_JOBS=4 bash replay218.sh
~~~

The first command checks the three arguments, exercises the counter period and family tests, runs the small regression suite and recomputes the 46- and 49-bit tables. The second additionally replays all 5,967 transfer inputs using four workers. Both compare regenerated CSVs byte for byte against the checked-in files. The checks use no success assumption on a budget failure.

These are mathematical proofs with executable searches and checks. The universal soundness proofs and the links to the earlier census have not been formalized in Lean here.
