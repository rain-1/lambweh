# Twenty-five full questions left at 47 bits

*Lambweh note 242 · [25 remaining sources](../results/round219/remaining47_242.csv) · [54 decisions across widths](../results/round219/hits242.csv) · [Replay](../replay242.sh)*

**21 of the [previous 46](237-frontiers.md) have no full β-normal form.** Eleven never return a first lambda. The other ten do, then fail during readback. There are no new normalizers in this round. The [leader at 47 bits](206-benchmark49.md) survives, with no upper bound implied for the open cases.

| Original 47-bit rows | Weak head | Argument |
|---|---|---|
| 220, 221, 339 | Lambda | [Flip two wrappers or count down by two](238-full.md) |
| 73, 324 | Lambda | [Word classes and a forbidden product](238b-words.md) |
| 222 | Lambda | [A hereditary subterm](238c-ladder.md) |
| 452, 455, 497, 550 | Lambda | [Composition suffixes, rigid chains and doubling](239-grade.md) |
| 206, 223, 227, 228, 229 | Diverges | [Renew a square root](240-heads.md) |
| 504 | Diverges | [Subtract a power of two](240-heads.md#504-binary-subtraction-by-constant-wrappers) |
| 397, 447, 477 | Diverges | [Compare two heights, build a staircase or reset to identity](241-probes.md) |
| 353, 416 | Diverges | [Two grammars of safe operands](241b-stacks.md) |

Use call by name for weak head and full β-normalization without η for scoring. Row 550 uses η-contraction in an auxiliary argument about strong normalization. Under the [archive assumptions](223-frontiers.md) the tally at exactly 47 bits is **10,231,985,518 classified normalizers, 43,084,194 full negatives and 25 unresolved**.

## How much did the machine discover?

In 397 we supplied a comparison question and four possible answers for each column. The program searched the sixteen tables and proved its answer symbolically for arbitrary heights. It also checked that the resulting laws return the evaluator to the same family. A [targeted experiment](241-probes.md#how-general-was-the-synthesis) over 9,330 operator templates proved four examples, including 397, with two different tables. This is a narrow positive result. The other twenty decisions at 47 bits use separate arguments. The template experiment adds no decisions to the counts below.

Row 222 illustrates why we check the openings. A preliminary calculation dropped a repeated wrapper and suggested normalization. Expanding the actual operator twice exposed a subterm which can reproduce its own obligation beneath more binders. The corrected divergence argument also works at 48 bits.

## Remaining questions

Nineteen of the remaining programs already reach a lambda. The six with unknown weak head are **170, 264, 333, 345, 527 and 529**. The first two share a [common reduct](230-grade.md#six-steps-that-remove-a-duplicate), so at most five distinct weak-head problems remain within this panel. There may be separate unanswered weak-head questions among earlier full negatives. For full normalization, the neighboring rows 391–394 all start with a two-argument transformation of the previous operator, a candidate for another shared induction.

| Exact bits | Entering | Weak-head divergence | Other full negatives | Left |
|---:|---:|---:|---:|---:|
| 46 | 5 | 0 | 0 | 5 |
| 47 | 46 | 11 | 10 | 25 |
| 48 | 910 | 0 | 1 | 909 |
| 49 | 535 | 1 | 21 | 513 |
| 50 | 4,029 | 5 | 5 | 4,019 |

All 21 padded copies recur at 49 bits. The extra 49-bit hit is filtered row 1004. The 48-bit hit is rankings row 629. Counts refer to distinct source strings, with different earlier filters across widths. Use the BLC string as join key.

## Replay

Run `bash replay242.sh` from the repository root with Python 3 and assertions enabled. [The panel runner](../round242.py) verifies the local equation checks, reconstructs the entering panels, rejects conflicting decisions, checks every padded 47-bit hit, tests that an erasing context does not trigger a verdict and compares both output files byte for byte. The [template search](../templates241.py) also checks the four successful sizes and tables. These are mathematical proofs and executable tests without a new Lean formalization. Search failure remains inconclusive.
