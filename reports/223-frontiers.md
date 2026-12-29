# Seven left at 46 bits, 88 at 47

*Lambweh note 223 · [All 116 inputs](../results/round219/ledger.csv) · [Remaining 46](../results/round219/remaining46.csv) · [Remaining 47](../results/round219/remaining47.csv) · [Replay](../replay223.sh)*

**Neither champion changes.** [Row 267](219-scores.md) wins the group of fourteen recovered by removing a binder from 49-bit proofs. It loses to the 46-bit nested square. There is also a **fifteenth** normalizer at 47 bits, recovered in the opposite direction by adding a binder to a 45-bit proof. Its earlier size bound also excludes a record.

Count unshared binary lambda calculus bits after full β-normalization without η. Weak head uses call by name to the first lambda. A negative in the full column excludes a normal form even when a lambda is reached.

| Exact bits | Classified normalizers | Full negatives | Open | Largest classified output comes from |
|---:|---:|---:|---:|---|
| 46 | 5,473,058,886 | 22,870,203 | 7 | [Nested square](202-nested-square.md) |
| 47 | 10,231,985,512 | 43,084,137 | 88 | [50_ft_lock](206-benchmark49.md) |

As in [197](197-audit.md) and [207](207-archive.md), these counts depend on the saved census and intervening proofs. Full negatives can have unresolved weak-head behavior. This is a research ledger with mathematical arguments and executable checks. It does not certify the maxima or extend the Lean census.

## Two ways of forgetting arguments

**[46-bit case 5](221-full.md)** reaches a lambda. On three fresh variables it eventually executes a little language with three instructions. One instruction needs ten arguments, yet only two need to be described. The other eight just have to be present. The output supplies enough arguments for the next instruction, and the two values that matter stay inside the language.

**[46-bit case 7](220-heads.md)** never reaches a lambda. Here the number of unknown extra operands can vary. The proof discards them altogether. In exchange it must show that a new operator performs the same transformation on an arbitrary fresh argument at every lap.

Remaining specialist IDs **1, 13, 14, 24, 27** reach a lambda. **3 and 32** remain open even at weak head. Case 1 is 44-A under a lambda. In 32 we can now explain the stack of 857 operands by two consecutive returns adding 423 each to a suffix of eleven. This does not yet explain what happens when the operands are used.

## The 107 at 47 bits

[Note 219](219-scores.md) reconciles the 407 full questions after [218](218-frontiers.md) with the 49-bit panel, settling 300. For the other 107 we use one-based data rows of [the original rankings file](../results/rankings/remaining47.csv).

| Source of proof | Rows | Full decisions |
|---|---|---:|
| [45-bit results](../VERIFICATION.md) under a fresh lambda | 19, 23, 24, 37, 39, 41, 44 | 7 |
| [Constant towers, triangles and grade bounds](222-search.md) | 81, 84, 104, 119, 132, 260, 387, 428, 558, 561 | 10 |
| [Cyclic calls](212c-operands.md) on selected reducts | 44, 427, 453 | 3 |
| **Distinct decisions** | Row 44 occurs twice | **19** |

The 19 answers include eight weak-head negatives. Of the ten other full negatives, nine have a known lambda and row 427 has unknown weak head. The sole positive is 37. Among the remaining 88, forty have a known lambda and 48 have unknown weak head.

### Going down to 45

The [eight-case ledger](../results/formal/45/eight/ledger.csv) supplies rows 23, 37, 39, 41 and 44. [45-A](189-reachable.md) and [45-B](184-infinite-prefix.md) supply 19 and 24. Row 42 strips to [45-C](187-delayed-composition.md), which remains open. Row 25 uses the binder and cannot be stripped this way.

Row 37 is `00010001101000011000011100000011110011100111010`. Removing its first two bits gives case 12 of [the rigid cut proof](125-rigid-cuts.md). By [note 199](199-score-cuts.md) the new score is below $H_{15000}+2$, counting that binder. This fits under the shallow ceiling of [note 207](207-archive.md), hence below the 47-bit winner. We have not ordered row 37 against row 267.

### Three cycle witnesses

The [search](../cycle223.py) tries the source, bottom-up and parallel β-reducts and [necessary subgoals](211-runtime49.md). Use [note 212c](212c-operands.md)'s eager machine, with 12,000 entries and live depth limit 5,000 for the successful replays.

| Row | Input to machine | Mode | Entries | Depth | Period or promises |
|---:|---|---|---:|---:|---:|
| 44 | Remove the unused lambda | Strict | 2,284 | 212 | Period 21 |
| 427 | Five complete developments | Guarded | 4,718 | 877 | One promise |
| 453 | Unchanged | Strict | 11,143 | 115 | Period 103 |

For 44 the transformed goal is the same 45-bit term as in the first proof. For 453 every binder is already used. In either strict case a repeated active key contradicts strong normalization, which follows from normalizability for nonerasing terms. For 427 a development recursively develops the body and operand of each pre-existing redex, then contracts it. The result is β-convertible to the source. Here an erased operand could contain a loop. The guarded rule checks that its provisional recursive answer is reproduced and that the root quotation itself fails. By confluence the original cannot have a normal form. No timing cutoff supplies a verdict.

## Reproduction

Run `bash replay223.sh`. It checks the [reverse transfers](../lift219.py), [scores](../price219.py), new proof searches and [merged ledger](../round223.py). The archived decisions are inputs. Set `LIMB_VERIFY` to the absolute verifier path from [note 211](211-runtime49.md#replay) to repeat the 49-bit certificate checks. Two additional time-limited Limb searches on the unpadded panel produced no usable output before timeout. No completeness conclusion follows. Run `python3 -B cycle223.py` for the slower discovery pass. The ordinary replay rechecks its three successes directly.

Finally each of the 19 decisions transfers to a [distinct 49-bit copy](../results/round219/copies49.csv) by adding a lambda. Removing those exact strings from [the previous 605](../results/round218/remaining49.csv) leaves 586. These are the same mathematical problems and contribute no independent confirmation.
