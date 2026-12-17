# A copying proof inside a copying proof

*Lambweh note 58 · A reduction to the fifth argument and a lower bound even with sharing*

The last [44-bit program](../results/open44.csv) is

    01000110100001100110000111000000111100111010

It halts at weak head in 16 beta steps. Its full normalization is **still
open**. There is now a proof that the fifth argument of the eight-argument
head E from [note 55](55-sibling-obligations.md) decides the question.
The sixth and seventh arguments can both be discharged conditionally.

The surprise is that a calculation which looked like a long succession
of different terms can be turned into a **single terminating open term**.
Two free variables suffice. We can prove that term normalizes once, then
use the proof at many different arguments without replaying the calculation.

## A library rule for rigid substitutions

A head exposure reduces leftmost outermost under lambdas until the head
is a variable. Each argument of that variable then gives a separate
obligation. Call a term rigid here if exposure reaches a variable **without
passing under any new lambda**. This tests how it behaves with further
arguments. It does not test whether its own arguments normalize.

Write ν for the number of variable occurrences in a full normal form, b
for the ordinary unshared normal-order beta cost, and h for the largest
number of heads on a path down through arguments. In particular

    h(λx₁ … xₙ. v A₁ … Aₖ) = 1 + maxᵢ h(Aᵢ),

with maximum zero for an empty list. All three measures are conditional
on existence of the full normal form.

Suppose a template normalizes with free variables K and Y. Substitute a
rigid term for K and a rigid application S Z for Y, with S itself rigid.
If K's replacement, S and Z normalize then so does the instance. Indeed,
the head reductions lift to the free variable where the replacement adds
its own arguments without consuming any pending arguments. Continue down
the finite tree. Different occurrences may use different rigid names.
Identifying already free names is safe since their identities never
control a beta contraction.

If Y occurs M times, each occurrence needs a separate copy of Z. If
some path down to a Y head has d heads **including Y**, the instance
has a path of at least d heads before entering Z. Thus a parent with
both the instance and Z as children has

    ν(parent) ≥ (1 + M) ν(Z)
    b(parent) ≥ (1 + M) b(Z)
    h(parent) ≥ 1 + d + h(Z).

For the first two inequalities use both children. For the last follow
the longer route through the instance. This is why a large multiplicity
alone would not prove a large height.

## The two templates

As in [note 57](57-rigid-copies.md), the input reduces in one step to
F F. H and B abbreviate literal lambdas.

    F x → x (x (H x))       H x = λy.x (B y)       B y = λz w.y (z w)
    D(t) = B (B t)          J(t) = t (H t)         I₂(t) = t X X
    R = B (H (H F))

Each X is an arbitrary rigid variable. Write C(W) for the following
expression, with application associating to the left.

    P = D(J(R) W)           Q = D((H R) W)
    U = J(Q) I₂(J(P)) X
    C(W) = U I₂(J(D((B W) U)))

The inner template is C(D(K) Y). The [graph calculation](../rigid_copies.py)
from note 57 gives 312,502 distinct obligations, and its Y count M has
39,552 bits. We now also propagate the longest path **ending at Y**.
It has **312,490** heads. The unrestricted longest path has 312,498.
Using that slightly bigger number would give an unjustified bound.

Here is the outer template.

    G = (H (B (J(H F)))) (B K)
    W = D(K) ((H R) G Y)
    A(K,Y) = J(D((B G) Y)) C(W) X

The occurrence of C in this formula cannot immediately use the inner
proof. Its argument contains a live computation. Instead the
[checker](../nested_copies.cc) starts exposing heads of A with K and Y
as distinct rigid atoms. Whenever it finds the inner template alongside
the child it copies, it invokes the inner proof. It checks both rigidity
and absence of F in the two guards. Terms without F in this syntax
normalize because the remaining lambdas use their argument exactly once
and each contraction strictly reduces tree size.

All other children containing F go onto a depth-first work list. The
checker interns ordered pairs by exact equality and refuses a return to
an unfinished obligation. A previously completed obligation is reusable.
Only variable names already rigid are identified, keeping the distinguished
atoms separate. No hash equality suffices for a proof. Finishing this graph
proves **full normalization of A(K,Y)**.

| Check on the open term A | Count |
|---|---:|
| Distinct obligations containing F | 6,988,056 |
| Invocations of the inner proof | 2,654,648 |
| Invocations on one checked path before a Y head | 2,654,647 |

The final distinction matters. We record the number of credited edges
on the current path **when arriving** at a Y head. A call at that head
cannot be credited for reaching it. At a credited edge the direct child
is the next vertex of the path. The sibling supplies the extra copies
and the longer alternative path. Composing the inequalities gives at
least (1 + M)^2,654,647 copies of the payload of Y, and at least
2,654,647 × 312,491 heads before entering that payload. The traversal
does not have to maximize either quantity.

## Why the fifth argument suffices

Here is how to recognize the outer term even though the spelling on
the evaluator's stack differs. For fresh parameters S, T, V put

    Z = T V
    Y₀ = (B S T) V                    →* S Z
    Q₀ = D((H R) G)
    Y₁ = (H Q₀) S T V                 →* (H R) G (S Z).

The last identity follows from D(f) a b c →* f (a b c).
In A, replace the first Y inside (B G) Y by Y₀ and the entire
expression (H R) G Y by Y₁. This is the source pattern. It reduces
to A(K,S Z) by the displayed contractions. The checker matches the
whole source pattern, checks that the adjacent sibling is T V,
and checks K and S for rigidity.

A beta reduct has the same normal form when one exists. For the cost
inequality we also need that these preliminary contractions cannot
increase the remaining normal-order cost. In the nonerasing λI fragment
normal order has maximum length among complete reductions. To see this,
induct on maximum reduction length, breaking ties by term size. Finiteness
follows from [note 34](34-nonerasing.md#the-permission-to-look-anywhere).
Under a lambda or a variable head, use induction on the body or sum
over arguments. At a head redex, doing some other contraction first
and then the head gives the same term as doing the head first and then
contracting the residuals of that other contraction. There is at least
one residual, including when the contraction is inside the operand.
By induction, after either first step normal order is longest, so doing
the head first is at least as good. This proves the claimed inequality.

Follow last arguments from F F for 81 descents to E. The first source
match uses E₆ as the instance and E₅ as Z. The checker collects all
arguments exposed by K and S. Starting at E₅ it exposes five heads,
taking the last child between exposures. Every collected argument is
a rigid variable or is found among the exposed children, by comparison
of complete suspensions modulo already rigid names. Thus normalization
of E₅ implies normalization of both guards and hence of E₆. Conversely
E₅ is required by the original head. By the equivalence with E₆ from
[note 57](57-rigid-copies.md), this proves the claim for the input.

## How large is any finite answer?

The branch traversal starts at E. At arity eight it tries the source
pattern and prefers the fifth argument. Elsewhere it follows the last
argument containing F. A successful match earns credit only when taking
the corresponding fifth argument. A mismatch still allows ordinary
descent but earns nothing.

| On goblin | Count |
|---|---:|
| Heads visited, starting at E | 900,000,000 |
| Eight-argument heads | 181,320,257 |
| Credited matches | 179,660,642 |
| Credited matches before a later beta contraction | 179,660,642 |
| Eight-argument heads without credit | 1,659,615 |

Each credit contributes at least 2,654,647 × 39,551 = 104,993,943,497
to the base-two exponent of both multiplicative bounds. For b the
last later contraction supplies a unit of work. For ν a terminal
variable supplies a unit. Therefore **if the input normalizes**, both
the number of variable occurrences and the number of normal-order
beta contractions are at least

    2^18,863,279,294,782,745,074 > 2^(2^64).

The height result survives ordinary sharing. Each credit contributes
at least 1 + 2,654,647 × 312,491 = 829,553,295,678 heads. Including
a final head gives

    h ≥ 149,038,077,674,725,305,277 > 2^67.

A path through arguments visits strictly smaller subtrees. Even perfect
sharing of identical subtrees cannot put two of those subtrees at the
same node of a finite acyclic graph. So even one unsigned 64-bit index
per node, with every possible index available, cannot address such a
graph. This says nothing against representations by grammars, programs
or arithmetic recurrences. The proof itself exploits such compression.

## Limits and reproduction

The original spacing of 2,654,648 credits in note 57 motivated the
second template. Its termination is now proved. Extrapolating that
spacing indefinitely would be unsound. Even the next level has more
than a million uncredited events in this finite run. A substitution
that introduces a lambda in place of a rigid variable could use a
pending operand. The checker declines to give such a match credit.

    python3 -m unittest test_nested_copies test_rigid_copies test_head_obligations
    python3 nested_copies.py --heads 900000000 \
        01000110100001100110000111000000111100111010

The default 1,000 heads already check the entire outer template. The
larger budget reproduces the quantitative bounds. The C++17 checker
reserves roughly 1.6 GB for the shared graph. A budget failure gives
no result. The [shared machine](../rigid_machine.h), the pattern
and graph checks, the [integer calculation](../nested_copies.py) and
the arguments here form a computer-assisted proof. No full verdict
has been added to the census.
