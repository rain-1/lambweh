# Forty-six full questions left at 47 bits

*Lambweh note 237 · [Open list](../results/round219/remaining47_237.csv) · [63 new decisions](../results/round219/hits237.csv) · [Replay](../replay237.sh)*

**We resolved 28 of the [previous 74](232-frontiers.md).** Nineteen never reach a lambda. Five reach one but have no full normal form. Four normalize. The [47-bit leader](206-benchmark49.md) survives all four comparisons. Of the 46 still open, 29 reach a lambda and 17 still have unknown weak head. Throughout, use call by name for weak head, full β without η for normalization, and unshared BLC bits for output size.

| Original rankings rows | Result | Proof |
|---|---|---|
| 98, 141, 148, 150, 151 | No weak head | [Comparison, triangle and synchronized towers](233-heads.md) |
| 172 | Normalizes | [Two semantic types and a word budget](233b-word.md) |
| 162, 167, 262 | Normalize | [Reset arithmetic and hole counts](234-full.md) |
| 136, 157, 283 | No normal form | [Descent under constants](234b-extra.md) |
| 370, 548 | No normal form | [Pumping in the composition algebra](235-grade.md) |
| 359, 360, 429, 430, 459, 488, 489 | No weak head | [Probe tables and cancellation](236-tables.md) |
| 352, 399, 408, 409, 412, 426, 480 | No weak head | [Argument order and reset induction](236a-lists.md) |

Under the [archive assumptions](223-frontiers.md) the tally at exactly 47 bits is **10,231,985,518 classified normalizers, 43,084,173 full negatives and 46 unresolved**. This does not determine BBλ(47). Weak-head status on previously excluded full negatives is a separate question.

## What should transfer?

The most useful test was to apply an unknown operator A to a fresh name hidden beneath c constant functions. If the result reduces exactly to the name, we learn how many arguments A will pass to **any** input. This turns a local cancellation proof into information about the entire waiting stack. In 430 and 459 the resulting calculation repeats. In 359 and 489 the stack description keeps growing, but its capacity grows faster than the expense of scanning the word. In 429 and 488 even the probes differ, yet they generate the same evolving binary table.

The current implementation recognizes these proved equations inside demanded calls. It checks the finite cycles automatically. The choice of probe, table invariant and induction for each unbounded family is still human-readable mathematics supplied to the matcher. Automatic synthesis of those invariants remains open.

Row 548 is a good test for future proof search. A composition pump becomes visible after **149** fresh-variable openings. Stopping at the first returned lambda would hide it. And row 167 has between 2^402653108 inclusive and 2^402653109 exclusive output bits. Directed rounding proves that interval without ever constructing the output.

## Transfer across widths

| Bits | Entering | No weak head | Other full negatives | Normalizers | Remaining |
|---:|---:|---:|---:|---:|---:|
| 46 | 5 | 0 | 0 | 0 | 5 |
| 47 | 74 | 19 | 5 | 4 | 46 |
| 48 | 910 | 0 | 0 | 0 | 910 |
| 49 | 565 | 1 | 25 | 4 | 535 |
| 50 | 4,034 | 0 | 0 | 5 | 4,029 |

All 28 copies padded with one unused lambda recur at 49 bits. The two other hits there are filtered rows 677 and 776. All five at 50 use the arithmetic of note 234. These are counts of distinct source strings. Each width has its own preceding filters. Use BLC as the join key.

## Reproduce

Run `bash replay237.sh` from the repository root with Python 3 and assertions enabled. [Small probes](../test237.py) test the capacity and reset laws directly. The price calculator checks both rounding directions. [The panel runner](../round237.py) checks the source counts, rejects conflicting decisions, checks every padded copy and tests every 47-bit decision under an erasing function. In the last test the word classifier recognizes the resulting identity as a normalizer. The final two ledgers must agree byte for byte. These are executable checks with handwritten proofs, without a new Lean formalization.
