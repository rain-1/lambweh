# Four boxes suffice and three do not

*Lambweh note 97 · Two fixed probes and a 561-call normalization proof*

Work in λI under full β-reduction without η. Write N for existence
of a β-normal form. In ordinary application put B f g x = f (g x)
and C x y z = x (x (λw.x (y (z w)))). X is rigid. Switch to
composition by juxtaposition and application in angle brackets.
Write [u] = B⟨u⟩ and [u]ₙ for n nested boxes.

    S = C C [C] B               P = S [X]                    L(t) = C [t]
    J(t) = t L(t L(t) L(t L(t))) B
    O(t,v) = t L(t) L(t) L(v)   K_t(v) = L(t) L(O(t,v))
    o = O(P,J(P) X)             M = o B
    α = X (C⟨P B⟩)             β = S⟨α⟩                    j = J(α)
    z = o β                     h₀ = X z M                  g(v) = j M B [v] B
    D = P L(P)                  E = D X
    r₀ = X [D L(E) D L(E D L(E))] B
    W = [X] B                   V = K_{r₀}(X).

For either operator T = h₀ or T = M and any Q the following are
**necessary and sufficient** conditions.

| Judgment | Condition |
|---|---|
| N(T⟨[Q]₂⟩) | N(Q⟨W⟩) and N(Q⟨V⟩) |
| N(T⟨[Q]₃⟩) | N(Q⟨W⟩) |
| N(T⟨[Q]ₙ⟩), n ≥ 4 | N(Q) |
| N(g(X)⟨Q⟩) | N(Q⟨W⟩) and N(Q⟨V⟩) |

In particular **N(h₀⟨g(X)⟩)**. This last result requires a further
finite induction. The two fixed probes alone do not prove it.

## Proving a generated argument is inert

The [replay](../tromp_domain.py) opens the terms on the left with
Q unknown, using the unary checker of [note 96](96-tromp-domain.md).
There are five recorded calls at depth two, three at depth three,
two at depth four and five for g(X). Some of their arguments contain Q.

Keep the actual calls on X, W or V wherever present. For each
other probe the checker accepts only one of two forms.

* A rigid word r. Prove r interchangeable with X given the kept calls.
* A word [r] B with r rigid. Prove the same for r, giving W by
  replacement inside the box. In this case require the call on W
  even if it did not occur in the initial list.

For the proof introduce an independent opaque u. Opening r⟨u⟩
may require only the original kept calls and N(u⟨X⟩), the latter
equivalent to N(u). No newly projected probe is available as a
hypothesis. This avoids assuming a condition while deriving it.
The rigid head absorbs all further normalizing arguments. The
context lemma of [note 83](83-tromp-order.md) proves the replacement
in both directions. The original calls imply the kept ones, so the
conditional equivalences give equivalence of the whole conjunction.
A remaining probe X is redundant whenever another call on Q is kept.

This proves the finite rows. For n greater than four use the fourth
box law on the remaining nested boxes, since N([q]) ⇔ N(q).

## Two strict separations

In this paragraph use ordinary application. Set δ = λx.x x and
M₁ = λs v.v v s. Take Q₁ = λt.t δ M₁. This is closed and normal.
But W δ M₁ requires δ (M₁ X) to normalize, by probing the composition
of δ and M₁. For L = λv.v v X the reduction

    δ L → L L → (L L) X → ((L L) X) X → …

is infinite. Nonerasure rules out a normal form by
[note 34](34-nonerasing.md). This separates three boxes from four.

For two versus three put M₂ = λs v w.w w v s and Q₂ = λt.t δ M₂.
Now δ (M₂ X) reduces to λw.w w (M₂ X) X in normal form, so
N(Q₂ W). But N(Q₂ V) would force N(δ (M₂ X X)).

To see the last implication, switch back to composition. Cut r₀ to
X in the definition of V. Normalization would be preserved by this
cut. Write O₀ = O(X,X). Then

    K_X(X)⟨δ⟩ = C⟨X C⟨O₀ δ⟩⟩.

For any r and a, N(C⟨r⟩⟨a⟩) requires N(r a) by exposing
r r [r a] or directly by probing and taking the innermost
composition. Thus applying the display to M₂ requires
N(C⟨O₀ δ⟩⟨M₂⟨X⟩⟩). Use the same implication again and probe
O₀ δ (M₂⟨X⟩). This forces the claimed divergent subterm. In
ordinary application M₂ X X reduces to λw.w w X X, whose
self-application grows by two operands on every contraction.
Consequently the two probes for g(X) cannot be reduced to W alone.

## A finite proof using the two probes

Open h₀⟨Q⟩, obtaining the 101 calls from note 96. Interpret Q as
g(X) but leave the letter unexpanded everywhere inside a saved
operand. To prove Q⟨t⟩, it suffices to prove

    N(t),  N(t⟨W⟩),  N(t⟨V⟩).

Open these three judgments with the same unary calculus, retaining
all cuts. Repeat on the resulting calls. The checker verifies that
the two probes are constant words with no saved Q. It rejects a
dependency on any active call. Exactly **561 distinct calls** finish
in dependency order, giving the unconditional proof.

More generally the same induction works for any Q that normalizes
on every normalizing t passing those two probes. This hypothesis is
one-way. No equality of normal forms or run lengths is involved.

    python3 tromp_domain.py
    python3 -m unittest test_tromp_domain

By notes [95](95-tromp-observe.md) and [96](96-tromp-domain.md),
the conjunction of all four tests in the smallest row T(X) now
costs exactly N(h). Indeed it already requires N(h), and given
N(h) we may replace h by h₀ in the call on g(X). The two larger
rows still require the analysis of [note 98](98-tromp-arguments.md).
