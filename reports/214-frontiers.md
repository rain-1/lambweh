# Twelve open at 46 bits, 625 at 49

*Lambweh note 214 · [All 707 inputs and decisions](../results/round214/ledger.csv) · [46-bit survivors](../results/round214/remaining46.csv) · [49-bit survivors](../results/round214/remaining49.csv) · [Replay](../replay214.sh)*

We started with the [eight unresolved runtime powers](212-power.md) and settled seven. Applying the new methods beyond that sample brings the total to **70 additional proofs of absence of a full β-normal form**. Of these, 29 also prove failure to reach the very first lambda. No new normalizer was found in this pass.

| Exact bits | Full questions before | Newly proved without a normal form | Full questions left | Of those, reached a lambda | Of those, weak head open |
|---:|---:|---:|---:|---:|---:|
| [46](196-frontier46.md) | 19 | 7 | **12** | 8 | 4 |
| [49](211-runtime49.md) | 688 | 63 | **625** | 397 | 228 |

Use call by name for weak head, full β-reduction with no η for the size question, and unshared BLC bit length to score a normal form. Both lists are restricted to **full** unknowns. A term with a known full divergence may retain a separate open weak-head question. No time, depth or memory limit counts as a negative result.

## Exactly 46 bits

The labels in this section are specialist IDs from [note 196](196-frontier46.md). The CSV also records the broad row, so for example specialist 8 and broad row 23 refer to the same input.

| Specialist | Broad row | Weak head | Why full normalization fails |
|---:|---:|---|---|
| 8 | 23 | Halts | [An argument forces its cost even on an arbitrary continuation](213b-strict.md) |
| 10 | 37 | Diverges | [Symbolic grades](213-grades.md), weights 1 and 2 |
| 16 | 52 | Halts | [Symbolic grades](213-grades.md), weights 1 and 1 |
| 20 | 66 | Diverges | [Symbolic grades](213-grades.md), weights 1 and 3 |
| 21 | 68 | Halts | [An iterator generates the height required for the next call](213e-height.md) |
| 23 | 72 | Diverges | [Symbolic grades](213-grades.md), weights 1 and 3 |
| 25 | 78 | Halts | [A zero grade under a binder](213-grades.md) and [a checked recursive assumption](212c-operands.md) |

Here are all twelve remaining questions, grouped by the first lambda.

* **Reached it** — 1, 5, 6, 11, 13, 14, 24, 27.
* **Still unknown** — 3, 7, 28, 32.

Case 1 is [44-A](../VERIFICATION.md#44-bits) under an unused binder. Even perfect progress on all eleven others will leave the exact 46-bit level dependent on that older question. There are new reductions for [case 6](213d-resets.md) and [case 11](213c-feedback.md). The latter uses precisely the same operand as solved case 8, changing only the parentheses of its three-copy application.

**Case 28** has a certified long prefix in the mathematical sense of [note 213f](213f-words.md). If it ever exposes a lambda, it needs at least $2^{4096}$ call-by-name β-steps. A four-argument stack reproduces itself as a word. We can count many uses of the same word by solving a pair of words once, up to its first request for an external argument. The finite prefix leaves both the weak-head and the full question open.

On the archive assumptions of [note 197](197-audit.md), the exact 46-bit census now consists of **5,473,058,886 normalizers, 22,870,198 without a normal form and 12 open**. The [nested square](202-nested-square.md) still wins among the classified normalizers. The [Lean comparison](203-square-lean.md) of specific programs stands independently. Establishing the exact maximum would also require excluding larger answers from every open source, for instance by divergence proofs or upper bounds.

## Exactly 49 bits

The 49-bit row numbers are the filtered IDs from [note 211](211-runtime49.md). Every one of the eight target programs already returned a lambda. Their [separate table](../results/round214/powers.csv) retains the original IDs too. The one left, filtered **1871**, is original **2238** and also Church Growth wrapper 14.

| Method | New full divergences at 46 | New full divergences at 49 |
|---|---:|---:|
| [Symbolic grades with a separate zero case](213-grades.md) | 5 | 41 |
| [Cycles after forgetting neutral arguments](212c-operands.md), first budget | 1 | 16 |
| [Same method with a larger budget on power hits](212-power.md) | 0 | 1 |
| [Two countdowns and a doubling clock](212b-external.md) | 0 | 3 |
| [Reversed two](212a-reverse.md) and [period-three seeds](212d-residues.md) | 0 | 2 |
| [Strictness](213b-strict.md) and [height](213e-height.md) | 2 | 0 |
| **Distinct inputs** | **7** | **63** |

Case 25 at 46 bits counts in two rows. At 49 bits the recorded proof sets are disjoint. These are hits on a selected panel under the stated budgets. The table cannot establish subsumption. In particular the larger cycle budget was tried selectively.

Of the 63 new negatives, 30 reach weak head, 26 diverge at weak head and seven have unresolved weak head. On the same archive assumptions as before, Melo remains the unique largest of **35,980,634,765** classified 49-bit normalizers. This pass gives no new size record or exact BBλ value.

## Replay

From the repository root with Python 3 and Bash run

~~~sh
bash replay214.sh
~~~

This runs the regression suite, the large prefix count, detectors and equation checks, and the finite checks embedded in the proofs. It regenerates and byte-compares the [cycle table](../results/runtime49/eager.csv). Then [round214.py](../round214.py) reruns the grade searches, template matching and the larger cycle pass, and compares all four output CSVs byte for byte. It reads the two earlier open lists, without repeating the original exhaustive enumeration. Use `python3 -BO round214.py --write` only to regenerate the four output files.

The exact BLC is the join key. The row IDs are one-based in their respective panels. The `proof` field records note numbers and method parameters. A semicolon separates independent proofs. A trailing `unknown` in a grade record refers to the weak-head test alone. The code checks for conflicting weak-head results and retains prior head answers.

Four source-specific verdicts (212a, 212d, 213b and 213e) enter the ledger by explicit BLC and row references to handwritten proofs. The finite equation tests are checks on those arguments. The two other partial calculations and the long prefix enter no verdicts. The general automatic rules also have mathematical soundness arguments. **These new results have not been formalized in Lean.**
