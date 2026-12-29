# Fourteen decisions at 47 bits

*Lambweh note 232 · [74 remaining programs](../results/round219/remaining47_232.csv) · [All 78 decisions across widths](../results/round219/hits232.csv) · [Read-only replay](../replay232.sh)*

**The 47-bit full frontier falls from 88 to 74.** Eleven programs diverge before the first lambda, one reaches a lambda but has no normal form, and two have full normal forms. Both outputs are smaller than the [47-bit winner](206-benchmark49.md). Use weak-head call by name and full β-normalization without η. Size counts every bit of the unshared BLC encoding.

| 47-bit rankings rows | Result | Argument |
|---|---|---|
| 25 | No full normal form | [Single-copy countdown through a rigid variable](229-full.md) |
| 91, 123 | Normalize | [A value algebra with a second induction on prices](230-grade.md) |
| 120, 559 | No weak head | [A grammar keeping three operands](228-heads.md) |
| 432, 435, 441, 513 | No weak head | [Probe arbitrary layers with identity and constants](231-probes.md) |
| 407 | No weak head | [Alternating pairs of operands](231-probes.md#the-alternating-pairs-in-407) |
| 467, 514 | No weak head | [Two exponential thresholds](231-probes.md#an-exponential-threshold-for-514-and-467) |
| 474, 476 | No weak head | [Parity and forward pointers](231b-pointers.md) |

Under the [previous archive assumptions](223-frontiers.md), that gives **10,231,985,514 classified normalizers, 43,084,149 full negatives and 74 unresolved** at exactly 47 bits. Of the 74, 37 return a lambda and 37 have unknown weak head. There are also separate weak-head questions on some excluded full negatives. The two new positives are the only changes to the ranked set. There is no upper bound here on an unknown program.

## What generalized?

The most productive automatic test by count was the identity probe. It searches inside a program for a lambda template, checks that the original operator and the template preserve two probe answers, then tries to reduce the call between two arbitrary layers using those answers. It found four of the original 88 and a further 40 sources at larger widths. Even when a test fails, the answer can suggest a different induction. In 514, applying one constant wrapper does not always return its contents. The number of wrappers sufficient to do that doubles on each layer.

The two new normalizers were particularly deceptive. Both increased their number of outer U constructors on the first opening. The proof of termination works by first evaluating to a tree of operators, then proving that every such tree transforms a class of arguments whose output sizes can be bounded. The bound allows the operator to amplify one numerical parameter but requires it to preserve the second. This proves normalization for every bracketing of arbitrarily many copies of F in [note 230](230-grade.md). The bound on each of our two answers is below a tower of seven twos.

There is one further simplification without a verdict. [170 and 264](230-grade.md#six-steps-that-remove-a-duplicate) have the same head reduct after seven and one contractions respectively. They are two source strings but one remaining mathematical question. The ledger continues to count both.

## Test on the other panels

| Exact bits | Entering | Weak-head divergence | Other full negatives | Normalizers | Left |
|---:|---:|---:|---:|---:|---:|
| 46 | 5 | 0 | 0 | 0 | 5 |
| 47 | 88 | 11 | 1 | 2 | 74 |
| 48 | 923 | 8 | 5 | 0 | 910 |
| 49 | 586 | 6 | 13 | 2 | 565 |
| 50 | 4,064 | 11 | 18 | 1 | 4,034 |

For the 49-bit row the [previous round](227-frontiers.md) had 586 full questions and no hits at that width. The 21 decisions include all fourteen padded copies of this round's 47-bit answers. There are seven other hits there, including row 202 where the countdown survives an extra argument. These are counts of programs, not independent mathematical discoveries. The remaining panels at 48 and 50 also start after note 227. Larger widths have different earlier search histories, so the raw counts cannot measure intrinsic difficulty.

## Reproduction

Run `bash replay232.sh` from the repository root with Python 3 and assertions enabled. [test232.py](../test232.py) checks concrete low levels of the operator laws. [round232.py](../round232.py) checks the source identities, runs all four groups of recognizers, checks that wrapping each positive hit of the search in an erasing context does not trigger a verdict, and compares both output ledgers byte for byte. The proof label for a normalizer records its weight and the number of restored lambdas. The row at 49 is the filtered 49-bit row. At 48 and 50 the row is the original rankings row. Join by BLC string.

These are mathematical proofs with executable tests, without a new Lean formalization. Search failure is inconclusive. The finite pointer examples and finite tests of the cancellation thresholds are checks of the inductions in the reports.
