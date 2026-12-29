# Six full questions left at 47 bits

*Lambweh note 252 · [Six open sources](../results/round219/remaining47_252.csv) · [Decisions](../results/round219/hits252.csv) · [Replay](../replay252.sh)*

Eight of the [previous fourteen](247-frontiers.md) have no full β-normal form. Two never reach a lambda by call by name. The other six reach a lambda. No η steps are used.

| Row | Weak head | Reason for divergence |
|---|---|---|
| 170, 264 | Diverges | [Arity profiles](250-heads.md) reflect a difference d to −2−d, preserving the interval [−3,1] even as the arities grow. |
| 202, 306 | Lambda | [Lowering a composition word](248-full.md) gives a recurring demand in 202 and arbitrarily many leading binders in 306. |
| 258, 391 | Lambda | [Countdown and identity](249-grade.md) yield an increasing sequence of counters and a hidden cycle, respectively. |
| 503, 523 | Lambda | [Three generations](249-grade.md#523-the-same-induction-with-a-different-composition-law) suffice to force the next call, even when composition passes a second copy of its right operand. |

Under the [archive assumptions](223-frontiers.md), at exactly 47 bits we now have **10,231,985,519 classified normalizers, 43,084,212 full negatives and six open**. Rows 42, 232, 296 and 547 reach a lambda. Both questions remain open for 345 and 527. Row 529 has a separate weak-head question after its full negative in [note 244](244-grade.md).

[Two copiers inside reverse composition](251-reverse.md) reduces 232 and 547 to the same tree problem with different copying instructions. It gives conditional lower bounds on output size. Neither program is counted as a normalizer. This round establishes no new maximum.

| Bits | Entering full questions | New full negatives | Left |
|---:|---:|---:|---:|
| 46 | 5 | 0 | 5 |
| 47 | 14 | 8 | 6 |
| 48 | 907 | 0 | 907 |
| 49 | 500 | 8 | 492 |
| 50 | 4,013 | 0 | 4,013 |

Every 49-bit hit is an extra outer binder on a 47-bit hit. Join the panels by BLC string. These recognizers capture particular entry shapes. The unbounded inductions are handwritten, including the extension to 523. The code checks finite computations and source matches, without a new Lean formalization.

Run `bash replay252.sh` with Python 3 and assertions enabled. [The panel runner](../round252.py) checks the entering counts, conflicts, padded copies, erasure controls and both output ledgers. The final experiment reproduces the two conditional bounds independently of classification.
