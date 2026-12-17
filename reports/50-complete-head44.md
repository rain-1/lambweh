# Every closed 44-bit program has a weak-head verdict

*Lambweh note 50 · 17 December 2026 · The final period and the cost of discovery*

The result is for programs of **exactly** 44 bits. Weak head means an unapplied lambda reached by deterministic call-by-name reduction. Full normalization asks whether a beta-normal form exists.

| Question | Yes | Proved no | Open |
|---|---:|---:|---:|
| Reaches weak head | 1,571,466,839 | 1,864,913 | 0 |
| Has a full normal form | 1,567,074,167 | 6,257,580 | 5 |

The [five remaining programs](../results/open44.csv) all halt at weak head. This does not determine BBλ(44).

## Delete almost the entire stack

The last weak-head question, `01000101101010000110011000000001111100110110`, begins with the following step.

    (λu.u u u) F → F F F
    F x = x (x (λy z w.x (w z)))

It diverges. Its head expands in an apparently irregular way. There is a simple period once we forget almost everything about the stack.

Split the application spine before each contraction into a lambda L with arguments a₁ through aₖ, nearest first. The next step substitutes a₁ into the body, leaving a₂ through aₖ underneath all the arguments exposed by substitution. All these terms are closed, so exact equality of de Bruijn trees suffices.

| Contractions | Stack depth | Observation |
|---:|---:|---|
| 79,458 | 4,338 | Save L and a₁ |
| 115,156 | 6,425 | Same L and a₁ |

An equal pair alone could be a coincidence. Start over at step 79,458 with **only L and a₁**, discarding 4,337 arguments. The computation still makes all 35,698 contractions. It returns to L and a₁ with another 2,087 arguments beneath them. Denote that extra list by A. For every list S the head trace therefore has the segment

    (L, a₁ :: S) →³⁵⁶⁹⁸ (L, a₁ :: A ++ S).

This holds because each contraction seen in isolation has a local operand, so the arbitrary suffix is never inspected. Iterate the segment forever. No lambda is reached with an empty stack.

## Discovery and checking

The general [stack search](../deep_pump.py) keeps a candidate pair active until the depth before a contraction drops below its original height. It uses exact interned syntax. The initial search allowed 5,000 pure contractions. Increasing the budget to 150,000 and skipping already closed subtrees in substitution finds the certificate with 61,712 distinct syntax nodes. The separate isolated replay takes the supplied endpoints, drops the old stack, and checks the entire period without the search table or memoized contractions.

This case separates two notions of proof difficulty. The finite witness is much longer than the [cycle in note 49](49-erase-cycle.md) measured in saved frames. The mathematical rule is an old one, already useful at [41 bits](09-seven.md). A search stopping at 100,000 head steps would still have missed this particular witness. These are costs of methods, with no claim of minimal proof length.

## Accounting for the frontier

Starting from [note 40](40-survey44.md), seven weak-head gaps were negative and one positive. The row numbers below refer to the [original joint list](../results/frontier44.csv).

| Rows | Evidence | Weak head | Full |
|---|---|---|---|
| 6 | [Three layers](42-three-layers.md) | diverges | no |
| 4 | [Passing](43-passing.md) | diverges | already negative |
| 10 | [Restart](45-restart.md) | already halts | no |
| 11 | [Exponential stack](46-exponent-stack.md) | halts | yes |
| 2 | [Growing word](47-unary-pump.md) | diverges | no |
| 3, 8 | [Continuation chain](48-forcing-chain.md) | diverge | no |
| 7 | [Change of cut](49-erase-cycle.md) | diverges | no |
| 5 | Isolated period above | diverges | no |

## Reproduction

    python3 -m unittest test_advance44
    python3 advance44.py --discover
    OMP_NUM_THREADS=7 ./replay44.sh ../Limb

The second command rediscovers the [nine records](../results/advance44.json) and replays them against the 14 inputs. The last command regenerates the census and checks the archived evidence before the additional records. See [the pinned Limb revision and build instructions](40-survey44.md#replaying-the-evidence). The results are computer-assisted. The mathematical schemas, the enumeration and the checkers require review. The upstream Lean verifier covers the Limb evidence only.
