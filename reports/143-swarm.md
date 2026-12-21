# One more bit of context and 3,290 fewer holdouts

*Lambweh note 143 · Continuing [the 45–50 bit holdout search](137-thin.md)*

Two older specialist cases fell to different ideas. At 45 bits [an exponential tower recurrence](143a-tower-feedback.md) proves full divergence for row 2 of the six remaining questions. At 46 bits row 33 of [the 37](../results/thin/specialist46.csv) diverges under full normalization by a finite flow calculation using just **one extra Boolean label**. They both reach weak head. This leaves [five](../results/swarm/specialist45.csv) and [36](../results/swarm/specialist46.csv) full questions on those lists. The [13 separate head questions](../results/optional/head46.csv) are unchanged.

## The systematic comparison

We started from the 14,306 inputs with at least one open verdict after note 137. Here head means ordinary call-by-name evaluation to the first lambda, and full means existence of a β-normal form, without η. A lack of evidence stays unknown. The [new answers](../results/swarm/decisions.csv) include 57 head successes, 1,309 head divergences, 527 full successes and 2,456 full divergences. The 4,349 answers remove 3,290 programs. Each program needs both answers to leave the list.

| Bits | Before | Head open | Full open | Both open | After |
|---|---:|---:|---:|---:|---:|
| [45](../results/swarm/remaining45.csv) | 41 | 21 | 25 | 8 | 38 |
| [46](../results/swarm/remaining46.csv) | 141 | 86 | 102 | 65 | 123 |
| [47](../results/swarm/remaining47.csv) | 921 | 391 | 598 | 303 | 686 |
| [48](../results/swarm/remaining48.csv) | 1,734 | 637 | 1,236 | 518 | 1,355 |
| [49](../results/swarm/remaining49.csv) | 3,795 | 1,198 | 2,511 | 830 | 2,879 |
| [50](../results/swarm/remaining50.csv) | 7,674 | 2,537 | 5,321 | 1,923 | 5,935 |
| Total | 14,306 | 4,870 | 9,793 | 3,647 | 11,016 |

## A bit that sees past the depth limit

Consider the 46-bit input

    0100011010000110011000000001111100101111010110

The [earlier lazy flow](138-lazy-flow.md) remembers the syntax of a suspended operand and a bounded projection of its environment. Two arguments can look identical through that window and behave differently. We now also compute one bit that depends recursively on bits recorded when *earlier* suspensions were created. Even with a depth-three window, this extra bit can carry information across arbitrarily many calls.

Let $A,L$ be arbitrary Boolean functions of two arguments. For an environment $e$ of bits, compute

$$
c(i,e)=e_i,\quad
c(P\,Q,e)=A(c(P,e),c(Q,e)),\quad
c(\lambda P,e)=L(c(P,0:e),c(P,1:e)).
$$

The two evaluations of the body test the influence of a bound variable under both labels. They recurse only over the finite syntax. Rigid parameters are labelled zero. When allocating a suspension for $Q$ in the actual abstract environment, read the bits stored in its addresses to obtain $e$. Include $c(Q,e)$ in the address, retaining the bit when projecting that address into a shorter environment. Forwarding a variable may instead reuse its old address.

For this case, both $A$ and $L$ are NAND. Thus an application is labelled zero precisely when both inputs have label one. A lambda is labelled zero precisely when its body gets label one on both probes. This particular assignment produced a proof with **4,863 active cells**. A depth-four assignment with the same gates also succeeded in a pilot, using 6,257 cells.

### Why any choice of gates is sound

We use the gates to select abstract addresses. A Boolean label by itself makes no claim of termination. In particular these functions need not interpret β reduction. The untrusted [C++ search](../swarm_flow.cc) outputs active cells and binding choices. The [Python checker](../lazy_flow.py) receives neither gate. At each possible lambda call it checks that the body site exists in the captured environment extended with the selected address, with returned values included in those of the application. If a fresh binding is ever read, it requires the suspended operand site to supply that address. All merged operands are checked against the same set. A forwarded variable must use its actual binding.

Induct on any finite evaluation or full readback as in [note 138](138-lazy-flow.md). A variable read finds a represented value by the address constraint. A possible operator closure licenses the checked extended environment for its body. Fresh rigid arguments, and operands demanded by rigid heads, use the readback obligations. Consequently every actual finite head result is represented, and every successful needed readback has the normal flag. Missing that flag at the full root rules out normalization. This argument never asks how the address was chosen. We can search over arbitrary tables without adding any trusted algebraic laws.

### Which choices helped?

Encode the two truth tables by four bits each, indexed by $2i+j$. The low nibble selects $A$ and the next selects $L$. Bit 8 disables forwarding, bit 9 includes the receiving binder, and the remaining high bits encode depth minus one. For example $2167=2\cdot1024+119$ has both nibbles equal to 7, the NAND pattern. We used 20 policies with 5,000 queued events, then ran 2167 with 15,000 after the specialist pilot. These are exploratory selections, with no independent test split.

The [first pass](../results/swarm/colour.txt) and [NAND pass](../results/swarm/nand.txt) produced 843 and 228 successful recipes. There are 933 distinct mode/goal pairs after overlap. Keeping the first pass when both succeeded gave a median of 482 active cells and a range from 93 to 6,062. For comparison, here are two weak-head divergence proofs at the extremes.

| Reduced goal | Policy | Active cells |
|---|---:|---:|
| §010001101000010110000001010111101011000001000110§ | 1147 | 93 |
| §01000101101010000110000110000001100101111010110§ | 2167 | 6,062 |

These are sizes of the discovered certificates. Smaller ones may exist.

## Overlap and reuse

| Available evidence from this round | Programs settled |
|---|---:|
| Shallow lazy flow alone | 421 |
| Coloured flow including NAND alone | 850 |
| Both of these | 1,177 |
| Selected older methods and source rechecks alone | 2,246 |
| All methods except coloured flow, including [feedback](143a-tower-feedback.md) | 2,646 |
| All methods | 3,290 |

The coloured method therefore added 644 programs beyond the other runs. These are empirical marginal gains on the archived inputs. They say nothing about theoretical subsumption.

[Shallow flow](../results/swarm/shallow.txt) tries policies 11, 22, 12, 21, 31, 32, 1 and 2 of note 138 with 13,000 events. The [older methods](../results/swarm/search.txt) include tower inductions, indexed search, return bounds, powers and model flow with short independent attempt limits. A [supplement](../results/swarm/raw.txt) also tries indexed search on the original input when it differs from the reduced goal, following the independent benchmark. We check the reduction when transferring a goal and propagate only weak-head divergence to full divergence and full success to weak-head success. The method column of the final CSV assigns only one reason to each answer.

## Replay

The first command regenerates each logged success, checks it, and compares all verdicts and output lists. The last command starts fresh discovery in a separate directory. Wall-clock limits during discovery can affect which recipes are found. Replay omits those timers.

    python3 swarm.py
    python3 -m unittest test_swarm test_thin test_sweep.Sweep.test_flow
    python3 swarm.py --search --recipes build/swarm --export build/swarm

The results use the project ledgers and executable checks with paper arguments. The calculations ran on tiamat when goblin was unreachable.
