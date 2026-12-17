# A sibling that makes a 39,552-bit number of copies

*Lambweh note 57 · A lower bound on normal-order beta steps as well as size*

The last [open program at 44 bits](../results/open44.csv) is

    01000110100001100110000111000000111100111010

It reaches weak head in 16 beta steps. **If it has a full normal form,
both the number of variable occurrences in that form and the number
of leftmost-outermost beta contractions needed to reach it are at least**

    2^1,066,757,232,088.

The exponent itself exceeds a trillion. The cost bound counts ordinary
tree reduction, without sharing. It does not apply to arbitrary reduction
orders or machines with memoization. The full verdict remains open.

There is a second result. [Note 55](55-sibling-obligations.md) reduced
the question to a term E with eight arguments. **It suffices to decide
the sixth argument of E.** The seventh is a very expensive consequence
of the sixth and some earlier obligations.

## How to multiply work without doing it

For an open term M, let ν(M) count variable occurrences in its full
beta-normal form and b(M) count leftmost-outermost contractions to that
form, when it exists. All variables inherited from outer binders are
rigid throughout a subproblem. If exposing a head takes h steps and gives

    λx₁ … xₙ. xⱼ V₁ … Vₖ,

then ν(M) = 1 + Σ ν(Vᵢ) and b(M) = h + Σ b(Vᵢ). The descent into
arguments takes place only after the head has become a variable.

Now consider a term C with distinguished free variables K and Y.
Assume we can normalize C with these as rigid symbols. Let M be the
number of Y occurrences in its normal form. Replace K by an expression
that exposes a variable head with **no leading lambdas**. Replace Y by
L Z where L also exposes a variable head with no leading lambdas.

Every one of the M occurrences now requires an independent full
normalization of Z. To see why, follow the tree of head exposures of C.
All contractions up to a distinguished variable lift through substitution.
If the variable is Y with some pending arguments, the new head is L with Z
and those arguments. Reducing L exposes a variable without taking any of
them. Z is therefore an extra argument under that variable. All previously
pending arguments remain as separate children. The same reasoning at K
preserves its pending arguments. Induct through the finite exposure tree.
The reasoning permits different replacements at distinct occurrences,
provided each meets its own condition. All substitutions avoid capture.

Consequently, if a head has **both** Z and such an instance of C as
siblings, either measure at that head dominates **(1 + M)** times the
measure at Z. Conversely, if Z and the expressions substituted for K and
L normalize, the entire instance normalizes. The hypothesis about leading
lambdas is essential. A lambda could consume Z and change the cost of
normalizing it.

## The actual context

The input reduces in one contraction to F F. The following abbreviations
use literal lambdas for H x and B y.

    F x → x (x (H x))       H x = λy.x (B y)       B y = λz w.y (z w)

The [search](../rigid_copies.cc) descends through argument lists, looking
for two adjacent children where one occurs in a rigid application inside
the other. It replaces those applications by Y, and other rigid expressions
by K. It tests rigidity by head reduction, failing as soon as it needs an
unapplied lambda. It bounds the number of distinct suspensions inspected
during inference. The following context was recovered automatically.
Juxtaposition means ordinary application. X denotes a rigid variable at
each occurrence. Its occurrences need not have the same name.

    D(t) = B (B t)          J(t) = t (H t)          I₂(t) = t X X

    W = D(K) Y              R = B (H (H F))
    P = D(J(R) W)           Q = D((H R) W)
    U = J(Q) I₂(J(P)) X
    C = U I₂(J(D((B W) U)))

There is a reason K and Y have identical counts. W reduces to
λu v.K ((Y u) v). Every use of this pair leaves one K and one Y.
With K and Y rigid, applying the pair can send arguments below the two
heads but cannot separate them by consuming one of the heads.

The [Python calculation](../rigid_copies.py) normalizes this context by
building a directed acyclic graph of argument dependencies. A state is
a suspension with all already rigid names identified, keeping K and Y
distinct. No such name can later be bound by substitution. Thus their
identities cannot affect the head rules or the counts. A suspension
visited during its own expansion would invalidate this calculation.
After constructing the graph, propagate multiplicities in topological
order, adding once per edge even for repeated edges to the same child.

| Exact calculation on C | Result |
|---|---:|
| Distinct goals in the graph | 312,502 |
| Maximum number of heads along a path | 312,498 |
| Bit length of M | 39,552 |
| Bit length of the count excluding K and Y | 39,556 |

The SHA-256 of M written in lowercase hexadecimal with no prefix or
newline is `12bf65561a8cd7e5d67fb761c275244ef96617bb4ced6a3266df53fe441ad3ca`.
The computation uses exact integers. The digest is only for comparison.

## Why the sixth argument suffices

Following the last argument of the fifteen-argument head 81 times reaches
the exit E of note 55. Write its eight children in source order. The first
match uses child six as Z and child seven as the instance of C.

The checker exposes the heads of the rigid expressions substituted for K
and L. It collects their arguments and all six remaining siblings outside
the matched pair. Each is either a rigid variable or occurs among the
children exposed by **two** head probes, first on Z and then on its last
argument. Comparisons use the whole suspended expression modulo renaming
or identification of already rigid names. Hence normalization of Z implies
normalization of all the collected obligations. The context lemma supplies
child seven. Necessity follows from Z being a direct child of E. Composing
with note 55 gives the claimed equivalence for the original input.

## One long, finite branch

After inference, every use checks the context structure again, including
the zero-binder side conditions and the occurrence of the actual selected
sibling in each Y. The traversal prefers siblings containing F. This
preference only chooses a branch. It never proves that a discarded branch
terminates. When the selected child changes, no multiplication is credited.

| Replay on goblin | Count |
|---|---:|
| Heads exposed along the branch | 71,000,000 |
| Beta steps on that branch including the initial contraction | 2,103,123,366 |
| Credited matches | 26,971,688 |
| Credited matches preceding a later positive beta step | 26,971,688 |

Every other descent can only decrease the remaining size and cost. For ν
the last selected term has at least one occurrence if it normalizes. For b
use the last observed positive contraction as a unit, crediting only
matches strictly before it. This last qualification avoids multiplying
a zero cost. Since 1 + M ≥ 2^39551, both measures are bounded below by

    (2^39551)^26971688 = 2^1066757232088.

This method would give full divergence from infinitely many such matches.
The finite count alone cannot give that conclusion. Even in this run there
are ten eight-argument heads where the search moves past the sixth child
and the multiplier is unavailable for the chosen descent. These events
occur after **exactly 2,654,648 more credits each time**, including the
first interval. At each of them child six contains no F. This is a clue
to where a second context might be hiding. There is no proof that the
spacing continues or that the same computation recurs in each interval.

## Reproduction

    python3 -m unittest test_rigid_copies test_head_obligations
    python3 rigid_copies.py --heads 71000000 \
        01000110100001100110000111000000111100111010

The checker uses Python 3 and a C++17 compiler. The tests rebuild the
displayed expression independently of the node numbers used by the
search. The C++ traversal, Python graph calculation and their interpretation
above are part of the proof. The family test accepts the exact F F and
nonerasing head prefixes reducing to it within the search budget.
This calculation supplies no positive or negative census verdict.
