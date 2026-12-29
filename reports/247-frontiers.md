# Fourteen full questions left at 47 bits

*Lambweh note 247 · [Remaining programs](../results/round219/remaining47_247.csv) · [32 decisions across widths](../results/round219/hits247.csv) · [Read-only replay](../replay247.sh)*

**Eleven of the [previous 25](242-frontiers.md) are settled.** One normalizes, one never reaches a lambda, eight reach a lambda but have no full normal form, and one has no full normal form with weak head still unknown. Use call by name for weak head, full β without η for normalization and unshared BLC bits for output size.

| Original 47-bit row | Verdict | Argument |
|---|---|---|
| 165 | Lambda, no normal form | [Strict contexts inside an iteration](244-grade.md#165-an-internal-shortcut-on-a-strict-path) |
| 177 | Lambda, no normal form | [A countdown builds its successor](243b-extra.md) |
| 254 | Normalizes | [Church iteration with a changing seed](244-grade.md#254-a-hidden-church-numeral-with-a-moving-seed) |
| 322, 338 | Lambda, no normal form | [Two countdowns and a weighted chain](243-full.md) |
| 333 | No weak head | [A wrapper that forgets its own parameter](245-heads.md) |
| 392, 393 | Lambda, no normal form | [A synthesized table of argument obligations](246-relays.md) |
| 394 | Lambda, no normal form | [A forbidden product](246b-product.md) |
| 529 | No normal form, weak head open | [Renewal at a higher index](244-grade.md#529-counting-down-by-twos-to-renew-a-higher-index) |
| 537 | Lambda, no normal form | [A growing prefix](244-grade.md#537-a-growing-prefix-of-unused-binders) |

Under the [archive assumptions](223-frontiers.md), at exactly 47 bits this gives **10,231,985,519 classified normalizers, 43,084,204 full negatives and 14 unresolved**. The bound for 254 is below the [46-bit square](203-square-lean.md) and hence below the [47-bit leader](206-benchmark49.md). It is a coarse upper bound. The remaining programs can still change the ranking.

## What generalized?

The two-argument search proved 392 and 393 by the same table. A program can pass an operand along with more arguments attached, even if the operand alone does not have a normal form. The prover tracks the size of the result on **some** suffix of arguments. This lets it prove that a later obligation must have a strictly smaller normal form than its parent. In these two programs the obligation repeats indefinitely.

The original symbolic search transferred to twelve larger sources before adding a direct recognizer. The fourteen hits contain seven distinct operators. Their differences suggested a [theorem for arbitrary extra operands](246-relays.md#the-tail-is-arbitrary), including operands that diverge. The checker supplies the two proposed types and the idea of trying a double layer. It verifies the table entries and searches for the initial and recurring obligations. This is one specialized procedure among the methods in this round.

Row 394 has a different proof. The evaluator finds a forbidden product in a shared graph of 14,659 nodes. All binders are used, so an infinite reduction inside that subterm suffices. That shortcut does not apply to the neighboring 391, which remains open.

## State of the panels

| Bits | Entering | No weak head | Other full negatives | Normalizers | Left |
|---:|---:|---:|---:|---:|---:|
| 46 | 5 | 0 | 0 | 0 | 5 |
| 47 | 25 | 1 | 9 | 1 | 14 |
| 48 | 909 | 0 | 2 | 0 | 907 |
| 49 | 513 | 0 | 12 | 1 | 500 |
| 50 | 4,019 | 0 | 6 | 0 | 4,013 |

These are distinct source strings, including eleven 49-bit copies with an extra binder. The other two 49-bit hits are filtered rows 790 and 1577. The panels have different histories. Join by BLC string.

Of the fourteen full holdouts, ten reach a lambda. The four with unresolved weak head are 170, 264, 345 and 527. Row 529 still belongs on a separate weak-head list. Rows 170 and 264 have a common reduct. [The arity calculation](245-heads.md#a-different-return-with-growing-arity-170-and-264-open) gives a lower bound of 390,393 head contractions if they return. It does not prove that the argument stack lasts forever.

Run `bash replay247.sh` from the repository root with Python 3 and assertions enabled. [The panel runner](../round247.py) rechecks the entering counts, checks for conflicts, verifies padded copies and erasure controls and compares both output ledgers byte for byte. [Additional tests](../test247.py) check small arities and recover all fourteen relay proofs with the original symbolic search. The arguments are handwritten with executable checks, without a new Lean formalization.
