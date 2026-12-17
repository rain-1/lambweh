# Six pairs inside the last 44-bit program

*Lambweh note 72 · Synthesizing a conjunction and proving most of it redundant*

The program is

    01000110100001100110000111000000111100111010

It reaches weak head in 16 steps. Its full beta-normalization is open.
Here is an exact reduction of a **necessary subproblem** to six pairs
of calls. If any of the twelve calls diverges then the program has no
full normal form. Proving all twelve normalize would settle the subproblem
positively. It would leave the larger program to be checked.

## The subproblem

Use [note 71](71-tests.md), with ordinary application, ∘ for
composition, [u] = B u, and N for full normalization of lambda-I terms.
X is rigid. Recall

    L(t) = A ∘ [t]                 m = L(X)
    P = A ∘ A ∘ [m] ∘ B            W = L(P) ∘ m ∘ B
    D = m ∘ m ∘ [m ∘ m ∘ m]        D₂ = [D] ∘ B ∘ B
    Δ(t) = A (A (L(X ∘ L(P) ∘ L(t)))).

[Note 68](68-reset.md) proves that N of the program implies
N(Δ(X ∘ W)). It also identifies this last question with every
N(G(Zₙ) ∘ A) for n ≥ 2. Those equivalences make a positive answer
useful too.

## Open the computation at W

Run the test extraction of note 71 with Q in place of W. It terminates
after 95,373 completed word states, producing 45 different nontrivial
operands. Call them U₁(Q) through U₄₅(Q) in the order printed by

    python3 word_tests.py --words

This command is an executable definition of the numbered words. It
prints one per line. Concatenation is composition, square brackets
are boxes, A = F ∘ B ∘ B, and Q is the one unknown operator. For
example, the first word represents X ∘ W independently of Q. The
third is X ∘ [[X]]. The [record](../results/tests44.json) gives a
digest of the whole list using ASCII with line separators and no
trailing newline.

The result is a theorem for arbitrary normalizing q, even when q
is used many times inside its own test arguments.

    N(Δ(X ∘ q))  ⇔  for every i, N(q Uᵢ(q)).

Here the distinction between the unknown operator and a result of
one of its calls matters. An occurrence of Q in Uᵢ means the original
q. The extractor checks that no placeholder for a previous result
survives in any Uᵢ.

Now W normalizes by a separate 23-state proof. Put uᵢ = Uᵢ(W).
By the k = 1 theorem of note 71, N(W uᵢ) is equivalent to

    N(uᵢ D)  and  N(uᵢ D₂).

The additional condition N(uᵢ) follows already by subterm closure.
This gives 90 normalization questions. On trying them individually
with the uniform checker, 50 have finite positive proofs at the
chosen budget. A null entry means no verdict in that run.

## A proof that can throw away other proofs

Suppose each question is represented by a finite set of word obligations.
Expansion of one obligation gives a conjunction of necessary conditions.
All of its descendants are therefore necessary too, to arbitrary depth.
We can use them as hypotheses when trying to prove a different question.

The [batch search](../word_cover.cc) tries removing one question at a
time. At each attempt it uses a finite breadth-first expansion of every
other remaining question as hypotheses. It clears all conditional
proofs before the next attempt. The retained list only shrinks. This
order prevents an invalid simultaneous deletion of two questions that
imply each other.

A second process rechecks the result without any of that history.
It starts with the proposed subset alone. From each member it expands
up to 12,000 distinct active words breadth first. Take those words
and their emitted children as hypotheses. A finite proof must now
finish **all 90** original questions, with no other assumptions.
The reverse implication is immediate since the hypotheses came from
a subset. The final replay completes 7,579 additional word states.

| Stage | Rows whose two calls suffice | Calls |
|---|---|---:|
| Extract and instantiate | 1 through 45 | 90 |
| Replay from subset | 12, 14, 16, 17, 22, 24, 26, 27 | 16 |
| Replace factors by X | 12, 14, 17, 22, 24, 27 | 12 |

For the last step, U₁₆ is obtained by weakening U₁₂, and U₂₆ by
weakening U₂₂. This is checked **before** substituting W. The
[matcher](../word_tests.py) reads each box as a single letter, descends
recursively into matched boxes and permits X in the target to cover a
nonempty consecutive run of letters in the source. Reassociate the
composition so each run is a subterm. Replacing it by a fresh variable
preserves normalization, since reductions of the weakened term lift
under substitution. Identify rigid variables afterwards. The same
replacement works with either supplied argument D or D₂. This proves

    N(Δ(X ∘ W))  ⇔  N(uᵢ D) and N(uᵢ D₂) for i in {12,14,17,22,24,27}.

There is no minimality claim for this set. In particular, the
independence of the two tests for arbitrary inputs in note 71
does not imply independence for these six particular inputs.

## Reproduction

    python3 word_tests.py
    python3 word_tests.py --direct
    python3 -m unittest test_word_tests

The first command does the extraction, subset search and independent
replay. The second adds the slower individual attempts on goblin.
The machine record numbers calls from zero, so row i has indices
2(i−1) and 2(i−1)+1. The optional individual runs contribute no
hypotheses to the subset proof. Neither a resource cutoff nor a back
edge counts as evidence of divergence.
