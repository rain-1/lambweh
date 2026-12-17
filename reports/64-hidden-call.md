# A self-call hidden behind a strict variable order

*Lambweh note 64 · A failed termination conjecture gives a divergence test*

The last 44-bit question motivated the following conjecture. In a λI
term, order variables by when their binders were introduced, oldest
first. At **every** application U V, require V to have a free variable
later than every free variable of U. Free here means free in that
operand, even if an enclosing lambda binds the variable. Does this imply
full beta-normalization?

**No.** The order survives every beta step and excludes a literal x x,
yet a term satisfying it can still simulate self-application indefinitely.
Here is an 89-bit counterexample. It reaches weak head immediately.

    00000100000111000000101111101100111111100111101000000111000000101111101100111111001111010

In ordinary application notation it is

    λs t. D_s D_t          D_s = λx y.x (λa b.x a (s (y b))).

The outermost application is legal because s precedes t. In the
critical body, x a has latest variable a, while the argument s (y b)
has latest variable b. Abstracting a and b leaves the latest free
variable y, which is later than x. The other comparisons are immediate.

## Why the conjecture was plausible

[Note 41](41-head-projection.md) converts the open 44-bit case into a
closed word over composition, boxes and the letters

    A = λx y z.x (x (λw.x (y (z w))))
    B = λx y z.x (y z).

Here A is the beta-normal form of F composed with B twice. Both
letters satisfy the order. So do the composition λz.U(V z) and the
box λz w.U(z w) of closed ordered terms. Expand boxes as abstractions
when making the comparison.

Consider an ordered redex (λx.M) N. All variables free in λx.M are
earlier than the latest variable of N. The binders inside M can be
renamed later than every free variable of N. At each application in
M, substituting replaces x in the order of maxima by the latest
variable of N, strictly between the outer variables and those local
binders. This preserves every strict comparison. The redex and its
contractum have the same free variables since x is used, so comparisons
above the redex survive too.

## The missing distinction

A function can pass on the *first* argument it receives unchanged,
then do arbitrary work with later arguments. For instance

    W = λa b.T a (s (y b))

has the property that W Z reduces to a term containing T Z for every Z.
It does not matter what the second argument does.

Write W ≽ T if W Z reduces in zero or more steps to a term containing
T Z for every Z, allowing fresh names for enclosing binders. This
relation is reflexive and transitive by reducing inside the occurrence.
For the following use the selected occurrence is never captured.

Say that an expression passes x if it is x or has the form λa.C[x a],
where the displayed x and a denote those very parameters, even deep
under lambdas. On substituting W for x, the expression passes calls
on to W, hence is ≽ W. Call a lambda D a copier if its body contains
U V where both pass its parameter.

**For any two copiers C and D in λI, C D has no full normal form.**
Contract once and select the indicated occurrence. Passing the argument
through the first factor yields D W for some W ≽ D. Now from D W,
contract D and select the indicated application again. Its operator
passes calls through W to D and its argument W′ satisfies W′ ≽ W ≽ D.
This restores the hypothesis. Every round contracts at least D, so
the reductions inside selected subterms give an infinite beta reduction.
[Nonerasure](34-nonerasing.md) rules out a normal form. This reasoning
also applies to an enclosing λI context.

[The automatic test](../hidden_call.py) scans applications even under
binders and optionally tries a bounded head prefix first. For D_s,
the first factor is x and the second passes x by the occurrence x a.
The test succeeds on the counterexample and gives no certificate on
the actual 44-bit input. In particular λy.x (B y) supplies a changed
argument, so that occurrence alone does not justify a call to x on y.

    python3 -m unittest test_word_cover.WordCover.test_order

This checks the order, the witness, the nonerasing condition and the
calculation of A. It does not assert a weak-head divergence result.
