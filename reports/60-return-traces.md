# What changes in a block of 1,474,514 heads?

*Lambweh note 60 · Experimental observations and two competing hypotheses*

The last full-normalization problem at 44 bits is

    01000110100001100110000111000000111100111010

It halts at weak head. The following observations concern descent through
arguments of variable heads in the full beta-normalization problem.
They give **no verdict**. They describe the original program on the
branch in [note 58](58-nested-copies.md). Applying the same measurements
to the isolated fifth term from [note 59](59-rigid-split.md) would require
accounting for the prefixes removed by the split.

## Observation on goblin

There are occasional five-argument heads where the last argument contains
no F and the branch continues through an earlier child. Use these as
boundaries. Each complete block starts at a boundary and ends just before
the next. Record one triple per head, giving the beta cost of exposing
that head, its arity, and the chosen argument numbered from the right.

In the first 200,000,000 heads from E there were 135 boundaries. Ignore
the incomplete parts at both ends. The 134 complete blocks have lengths
1,474,514 through 1,474,517. **Their final 1,474,511 triples are identical.**
The comparison was entry by entry. At least one pair of consecutive blocks
disagrees immediately before that suffix.

Independently, record the positions where the outer copying rule fails
to earn credit, numbering just the eight-argument heads from one in each
block. Each complete block contains exactly 297,066 such heads. There
are 2,719 common misses, starting at positions 37, 97, 229, 361 and 439.
All are congruent to 1 modulo 3. Exactly four blocks, numbered 11, 31,
75 and 119, also miss at position 1. There are no other differences
in the sets of misses. A miss concerns a sufficient test for copying.
It does not indicate that the corresponding term diverges.

## Reproducing the measurements

Use the [head machine](../rigid_machine.h) and the Source matcher in
[nested_copies.cc](../nested_copies.cc). Start at the same E, after 81
last-child descents from F F. Use the ordinary unshared machine. Index
the stack w from zero with the last source argument first.

    repeat 200,000,000 times:
        save the beta counter
        expose the current term to a variable head, obtaining w
        cost = change in the beta counter before any pattern probes
        j = 3 if len(w) == 8 else 0
        while j < len(w) and w[j] contains no F: increment j
        stop if j == len(w)
        if len(w) == 5 and j > 0:
            close the previous block if one was started
            start a block with an empty trace and zero trials
        if inside a block:
            append (cost, len(w), j) to its trace
            if len(w) == 8:
                increment trials
                if j != 3 or Source.matches(m, w[2], w[3], nullptr) fails:
                    record trials as a miss
        continue from w[j], collecting unreachable nodes as in note 58

Do not close the unfinished block at the end of the budget. Compare
successive completed traces from the right. The minimum common suffix
length over neighbouring pairs gives the common suffix length of the
whole sample. Two runs separated the expensive source matching from
the trace comparisons. The match never influences the choice of child.

## What would decide the issue?

The repeated suffix suggests trying to infer a single operation on
the terms carried across the boundary. The most interesting data are
the three to six preceding triples and the suspended terms they pass
to the common computation. Equality of triples leaves those terms
unconstrained. Even the same number of beta steps can hide different
redexes and different numbers of fresh binders.

One possibility is a finite nested counter. A higher digit decreases
and replenishes lower digits, permitting an enormous finite computation.
The factor of three is a conjectural clue from the three uses of x in
F x and the observed residue class. A termination proof would require
a well-founded measure and coverage of every other child.

The rival possibility is that a return produces a new instance of the
same class of obligations indefinitely. A useful divergence certificate
would exhibit a reachable class, a symbolic return to it, and strict
progress by reduction or descent on every iteration. For this direction
one infinite branch suffices. The same finite data fit both hypotheses.
