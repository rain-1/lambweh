# The entire outer computation disappears

*Lambweh note 89 · A uniform theorem with 572 application steps in its proof*

For every λI term p, open or closed, **Core(p) ⇔ N(R_p)**.
Here N means full β-normalization without η. In particular all eight
tests from [note 88](88-tromp-eight.md) have this simplification.
The parameter is completely opaque in the proof.

In ordinary application choose rigid X and define

    B f g x = f (g x)                    C x y z = x (x (λw.x (y (z w))))
    S = B C (B C (λy.B C (B y)))        H = B S (λy.B S (B y))
    Y = H X                              F = Y X.

Now switch to composition by juxtaposition and application in angle
brackets. Define [u] = B⟨u⟩ and

    P = S [X]                    L(t) = C [t]
    J = P L(P L(P) L(P L(P))) B
    O(t,v) = t L(t) L(t) L(v)
    A = P (F⟨p⟩)                 h = X [A A [A]] B
    R_p = h L(h) L(X)            H_p = X (F⟨X⟩⟨R_p⟩)
    Core(p) = N(O(P,J X)⟨S⟨H_p⟩⟩).

Necessity follows at once from the occurrence of R_p. The converse
is a finite proof about how this specific expression uses R_p.
General substitution of normalizing terms need not preserve N.

## A test for a function behaving like a variable

Suppose

    u = X [a [b X e]] B².

The word e can be empty. It is enough for inertness of u to prove

    N(a [b X])      and      N(e⟨t X⟩) for every normalizing t.

For empty e the second condition is automatic. Inert means that
every finite list of normalizing arguments gives a normalizing
result, so u is interchangeable with X for N by the context lemma
of [note 83](83-tromp-order.md).

Indeed u⟨t⟩ exposes a rigid head with operand a [b X e [t]].
Probe this operand with a fresh variable. The argument to a is
b X e [t] X. The middle e [t] normalizes precisely when
e⟨t X⟩ does. Thus the surrounding X letters collapse to one
by the rigid rule of [note 81](81-tromp-transfer.md), leaving the
probe of a [b X]. Every further argument only has to normalize.
This extends the syntactic test of note 84 by allowing a separate
symbolic proof for e.

## Why this test is enough

The [checker](../tromp_absorb.py) first derives the eight necessary
application judgments of R_p, treating p as a new letter. It then
expands Core(p) to the 117 calls of note 88. Only two new kinds of
step are needed to prove those from the eight.

* A call F⟨X⟩⟨R_p⟩⟨t⟩ with six trailing rigid probes can be opened
  using the literal word F = S⟨P⟩⟨X⟩. Remove those six probes for N.
  Repeated occurrences of F inside R_p and t retain their suspended
  representation. Keep every generated condition.
* A remaining early call has second argument A [s] B X.
  [Note 87](87-tromp-nine.md) reduces it to N(O(P,J X p) A [s] B).
  Probe on X. The operand of O(P,J X p) is A⟨s [X]⟩.
  Prove s [X] inert by the test above or see that it is X already.
  Include all side conditions from constructing s [X]. Replacing
  it by X gives the base test on A X, one of the eight hypotheses.

For the universal test on e the checker introduces a second opaque
letter t with N(t) assumed. Neither p nor t may ever act as a function
in the word calculation. A bare t is allowed. A bare p is rejected.
All newly required calls are checked recursively, including inside
saved operands, to exclude t. This last guard permits sharing the
same proof across arbitrary choices of t.

The proof is checked in completion order. There are 188 new calls of
the first kind and 384 of the second, with 22,145 memoized word
states. An active call cannot supply a hypothesis. The optional
boundary check expands only the first kind before stopping, leaving
392 distinct calls including some original hypotheses. Counts are
specific to these shared proofs and say nothing about β-reduction time.

    python3 tromp_absorb.py --boundary
    python3 -m unittest test_tromp_nine

This is a computer-assisted mathematical proof with a Python replay.
It does not settle N(R_p) for the eight particular inputs, or
normalization of Tromp's separate closed term R.
