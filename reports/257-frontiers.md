# Three full questions left at 47 bits

*Lambweh note 257 · [Remaining terms](../results/round219/remaining47_257.csv) · [Decision ledger](../results/round219/hits257.csv) · [Replay](../replay257.sh)*

Three of the [previous six](252-frontiers.md) have no full β-normal form. In ordinary call by name 527 never exposes a lambda. Rows 232 and 296 do. We use full β normalization without η.

| Row | What closed the case |
|---|---|
| 232 | [A fourteen-step induction](256-copier.md) keeps the register visible across arbitrarily many copying instructions. A second language describes stretches of letters that manufacture more such instructions. |
| 296 | [Constant binders](254-full.md) have a sharp threshold at 4·2ⁱ. Nested copiers cancel twice as many at each new level. |
| 527 | [Three countdowns](253-heads.md) finish with opaque results. The same argument returns with the counter increased by one. |

Under the [archive assumptions](223-frontiers.md) this gives **10,231,985,519 classified normalizers, 43,084,215 full negatives and three open** at exactly 47 bits. No new normalizer or maximum is claimed.

## What remains

* **42** reaches weak head. Removing an unused binder gives [45-C](187-delayed-composition.md), so a full answer here would settle an older question too.
* **345** would need [more than 2^4096 head contractions](253b-cost.md) to expose a lambda. Its weak head and full questions are both open.
* **547** reaches weak head. If it normalizes, the result contains [at least 2^1421 variable occurrences](255-copy.md). Its four-copy instruction lacks the register preservation used for 232.

The two numerical bounds measure different things. Neither implies divergence. Row 529 still has a separate weak-head question after its [full negative](244-grade.md).

## Replay

Run `bash replay257.sh` with Python 3 and assertions enabled. [The panel runner](../round257.py) checks for conflicts, padded copies, erasure controls and ledger agreement. The subsequent calculations replay the two lower bounds and regression-test the original compiler experiment. These are handwritten mathematical proofs with executable certificate checks, without a new Lean formalization.

| Bits | Entering full questions | New full negatives | Left |
|---:|---:|---:|---:|
| 46 | 5 | 0 | 5 |
| 47 | 6 | 3 | 3 |
| 48 | 907 | 0 | 907 |
| 49 | 492 | 3 | 489 |
| 50 | 4,013 | 0 | 4,013 |

The three 49-bit hits are leading-lambda copies. All panels use BLC strings as keys.
