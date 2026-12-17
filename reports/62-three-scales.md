# The extra child appears three heads from the end

*Lambweh note 62 · Three copies of a computation with a local change of shape*

The remaining 44-bit program is

    01000110100001100110000111000000111100111010

It reaches weak head in 16 beta steps. **Full normalization remains
open.** We can now describe a change of scale in terms of the actual
arguments of variable heads. A consequence is that any full normal form
has height greater than **2^394**, even with identical subtrees shared.

## The discovery

The two short insertions at the end of [note 61](61-ternary-clock.md)
looked like exceptions. Following the branch farther, we can use a
short return and a long return together as the unit of a new clock.
We can then find two more clocks at successively larger scales.

| Scale | Heads in one repeating calculation V | Heads in the block W₃₄ |
|---|---:|---:|
| I | 5.89 × 10⁵¹ | 2.92 × 10⁷³ |
| II | 2.63 × 10⁷⁴ | 1.30 × 10⁹⁶ |
| III | 1.17 × 10⁹⁷ | 5.81 × 10¹¹⁸ |

Before each V there is a short variable calculation, the **lead-in**.
One tick consists of the lead-in and V. Each of the three W₃₄ blocks
has exactly **4,956,574,442,834,559,809,005 ticks**.

Here is the surprising part. Remove a fixed beginning and ending from
each lead-in. On all three scales the remaining words of beta costs
and argument choices agree, position for position. The arities agree
too, with one local rule.

* On scale I, look for a variable head with one argument, zero beta
  cost and descent to that argument. Sometimes the child ends with a
  variable. The term then has the literal shape **x (A z)**.
* Every such occurrence lies **third from the end** of the remaining
  word. On both larger scales the corresponding head has shape
  **x′ y (A′ z′)**. The new first argument y is already a variable.
  The computation still descends into the last argument.
* All other occurrences of the unary observation have shape
  **x (A (D E))**. They occur earlier and stay unary on both larger
  scales.

Letters x, y, z and their primed versions denote variables, possibly
different at each occurrence. Capital letters in these shapes stand for
subterms. No equality between A and A′ is asserted.

| Occurrences in W₃₄ at scale I | Count |
|---|---:|
| Gain a variable child on each larger scale | 97,305,999,590,049,133,368 |
| Stay unary | 12,113,172,629,137,210,994 |

A timing comparison alone would miss this distinction completely.
Both kinds of head cost zero beta steps. The new child is an independent,
already normal argument, so its addition leaves the selected argument's
index from the right unchanged.

## What the comparison means

The initial contraction gives F F, using the following literal abbreviations.

    F = λx.x (x (H x))      H x = λy.x (B y)      B y = λz w.y (z w)

Expose a variable head by leftmost head reduction under lambdas.
Descending to one of its arguments is a necessary subproblem for full
beta-normalization. The [head machine](../rigid_machine.h) represents
every variable already rigid at this point by X. It never tests two
variables for identity. Entering an unapplied lambda counts as zero
contractions. Each exposure and choice of a child counts as one descent.

The experiment follows a particular branch. On individual steps we
prefer the last argument containing F, except at arity eight where the
search starts with the fourth from the right and moves left, falling
back to the third and then the second from the right. Replayed paths
keep their learned choices. Other arguments are left open.

Record one letter (arity, beta cost, child index from the right starting
at zero) per descent. The exact lead-in comparison removes the following
prefixes.

| Scale | Fixed prefix |
|---|---|
| I | (5,8,2) (6,6,3) (1,2,0) |
| II | (5,8,2) (6,6,4) (2,2,0) (2,4,1) |
| III | (5,8,2) (6,6,4) (2,2,1) (19,40,0) (2,4,1) |

On scales II and III also remove the same final 40 letters, learned
once and compared exactly at every use. They cost 1,481 beta steps.
On scale I remove no suffix. Call the remainder the middle. Change
(1,0,0) to (2,0,0) at the specified unary heads of scale I. Then the
three middles agree exactly. In particular, the lead-in cost on II
exceeds that on I by (41, 1485), and on III by (42, 1525).

The checker verifies the shape statements separately. For example,
a binary observation alone does not show that the first argument is
a variable. The checker tests the two application constructors and the
literal variable, then the final application of the selected child.
It also distinguishes binary heads already present at the smaller scale.

## A second appearance of the earlier carries

We can describe the three W₃₄ blocks with a single finite grammar.
An exponent on a tick or a block means that many successive uses.
Let t denote a tick at the scale in question. Set W₀ to a learned block
of 297,061 ticks. Starting at a fixed anchor, find three occurrences
of Wᵢ by matching the suspended terms. Between successive matches, use
the largest already learned subblock that applies and otherwise take
a tick. Learn the entire resulting prefix as Wᵢ₊₁.

Both intervening gaps have the following form, on every scale.

    Wᵢ₊₁ = Wᵢ gapᵢ Wᵢ gapᵢ Wᵢ
    gapᵢ = t^a(i) (W₅ t^435)^b(i)

These equations specify the block calls and tick counts. Separate
occurrences may have different lead-ins. In particular the notation
does not require equal beta costs for the two gaps.

| i | a(i) in increasing order | b(i) |
|---|---|---:|
| 0–11 | 9, 10, 11, 12, 13, 13, 424, 431, 432, 433, 434, 435 | 0 |
| 12–18 | 13, 424, 431, 432, 433, 434, 435 | 1 |
| 19–33 | 442 + g(i−19) − g(0) | 2 |

Here g is the gap length of the earlier pair of clocks from note 61.
For completeness the fifteen differences used in the last row are

    0, 1, 2, 3, 4, 4, 415, 826, 833, 834, 835, 836, 837, 837, 1248.

Thus the old carry sequence reappears **19 levels deeper**. The search
in C++ has no table of these gaps. Python compares its discoveries
with the table, independently at every level, on both sides of each
tripling and on all three scales.

Writing nᵢ for the number of ticks in Wᵢ gives

    n₀ = 297061
    nᵢ₊₁ = 3 nᵢ + 2 a(i) + 2 b(i) (n₅ + 435).

The last term is absent until n₅ is already known. This gives n₅ =
72,188,117 and n₃₄ = 4,956,574,442,834,559,809,005. When counting
unary heads, replace the direct tick count by the number of relevant
letters observed outside subblock calls. For either kind of unary head
the corresponding recurrence becomes

    uᵢ₊₁ = 3 uᵢ + 2 b(i) u₅ + directᵢ₊₁.

For the two rows of the count table the initial values are 5,832 and
726. The extra W₅ terms matter. Counting only the three principal
copies would underestimate both numbers.

## How the proof fits in memory

The proof uses the symbolic return argument of note 61. During a
finite path, freeze the entry graph and record which constructors the
machine reads. Project its input to a pattern, leaving holes wherever
execution did not inspect the data. Record the output as new constructors
over references into the pattern. A match at another input fixes every
constructor used in an exposure. Newly built nodes therefore correspond
step by step, stacks have equal length, and the recorded child still
exists. Induction gives the same word of observations and the recorded
output under the new hole bindings.

There is one extra requirement here. Reading a constructor to prove a
shape must leave a mark just as reading it during execution does.
Otherwise, a shortcut could preserve costs and child choices while
silently changing an asserted variable sibling. The checker marks
all additional application tests. Literal X is retained by the pattern.
To prove that a piece is an application it positively inspects that
constructor. A failed equality test on an arbitrary hole would be
insufficient.

The comparison stores the middle letters, the special marks for binary
heads, delimiters, and calls to earlier blocks. Each call on one scale
must correspond to a call to the same numbered, already compared block
on the others. Induction on construction order then proves equality
of the expanded words after the stated adjustment. This takes 1,478,936
entries including the alignment work. No probabilistic equality test
is involved. The final block on scale III uses a pattern of 863
non-atom input nodes, 66 of them holes, and 1,220 new output nodes.

As a separate check, let vⱼ be the cost pair for V on scale j.
For each k from 0 through 34, Python checks

    cost(Wₖ on II)  − cost(Wₖ on I) = nₖ (v₂ − v₁ + (41, 1485))
    cost(Wₖ on III) − cost(Wₖ on I) = nₖ (v₃ − v₁ + (42, 1525)).

The count includes every use of a learned return, with its full cost.
Learning a longer prefix again from its anchor does not add its shorter
training runs to the path.

## Locating the three blocks in the original term

The following gives the cuts used by the [checker](../carry_tower.h).
The cuts were found experimentally. The checker learns the returns
afresh and requires actual pattern matches. The grammar of the 34
carries is discovered separately on each run.

In this section juxtaposition means successive path segments. Write
[n] for n individual descents and tⱼ for a tick on the new scale j.
For each scale, after training V, take 1,685 ticks on I, or 1,684 on
II and III. The training lead on II and III corresponds to the first
of the 1,685 on I. Learn W₀ over the next 297,061 ticks. Seek and
apply W₀ another 485 times using individual ticks to reach each match.
Take 435 further ticks to reach the anchor for that scale. Construct
through W₃₄ at that anchor. For later uses abbreviate

    Lⱼ = (W₅ tⱼ^435)² W₃₄

with all blocks in the formula taken from scale j.

**Scale I.** Start at the end of the larger P₁₇ in note 61. Put
G = 6,402,017,981 and K = 2,134,655,467. Let Xₛ and Xₗ denote the
operation of taking G − K old ticks, applying the old P₁₆, and taking
K old ticks, respectively on the smaller and larger clocks of that
note. Advance K larger old ticks. After [5], train

    V₁ = [40] Xₛ [70] Xₗ.

This is where the short and long routes first combine.

**Scale II.** After W₃₄ on I take t₁ [71]. Learn a return f for Xₛ.
From that same point learn E comprising 99,022 uses of f, taking
individual descents between successive matches. Later learn R in
the same way over 99,021 uses. The first use in each starts immediately.

After E take t₁^1689 L₁ t₁ [71] E. Learn the following C, then
take [72] and learn R.

    C = t₁^1689 L₁ (t₁^1690 L₁)² t₁
    D = C ([72] R C)²

After R take C [72] R C and three copies of [46] E D. After one
more [46] train V₂ = E D.

**Scale III.** After W₃₄ on II take t₂. Form

    B = t₁^1689 L₁ t₁ [71] E
    J = D t₂^1688 L₂ t₂

Take [45] f [70] E B B J. On repeating this segment, start each B
with a checked [30] V₁. Learn U for the rest of the first B following
its [30], including V₁. Learn A for the rest of the second B following
its [30], including V₁ and extending through J. Now take six copies of

    [45] f [70] E [30] U [30] A.

The remaining schedule is

    M = [30] A [33] A [33] A
    N = ([73] R M)².

Take [33] A [33] A N followed by three copies of [47] E M N.
After one more [47] train V₃ = E M N.

The repeated grouping into threes thus occurs both inside the carry
grammar and in the bridges connecting its three realizations.

## Height, limitations and reproduction

From the original 44 bits, the path to the end of the third W₃₄ has

    58108933196867880220558926307119948736947551286014918645327235973757583580592056775313725423003837274947887340343749276 descents
    1778874205492094552321157288941527881233297709391520332401654516630891745861446835531669261242700904258387483194569860456 beta contractions.

The second count includes the initial step to F F. If a normal form
exists then each selected argument has a normal form. A path of d
descents leaves another obligation, so its height is at least d + 1.
Identical-subtree sharing cannot merge a finite subtree with its proper
descendant. This gives the height bound above. [Note 58](58-nested-copies.md)
still gives a much stronger bound on total unshared work.

The inserted sibling has an immediate normal form. The interesting
unanswered question is what happens to the other child, A′ z′.
The comparison recovers a local change of shape and a common word
of observations. It does not equate the continuations. In particular,
neither the first 34 carries nor the existence of three scales proves
there is a fourth one. An induction needs a description of suspended
terms that is closed under the bridges, or a measure of what each
bridge consumes. Full normalization would also require the other
branches.

Run on goblin with Python 3.10+, a C++17 compiler and the Boost
Multiprecision headers.

    python3 branch_clock.py --tower 01000110100001100110000111000000111100111010
    python3 -m unittest test_branch_clock

The [C++ driver](../branch_clock.cc) first checks note 61, then
continues from its actual final state. The [Python wrapper](../branch_clock.py)
checks the input family, the carry equations, the cost shifts and
the expansions of the counts. The argument relies on these programs,
the head machine, and the symbolic substitution proof above. A replay
failure is inconclusive. No normalization verdict is added to the census.
