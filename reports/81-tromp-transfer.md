# How to remove the fourth child's outer calculation

*Lambweh note 81 · A normalization test that transfers through two boxes*

**Tromp's R, its fourth child E₄ and the word J(P) O(Y,J(Y) X)
all normalize together or all fail together.** The last expression
is one open test built from two short definitions. Its verdict is
still open. This note gives an algebraic proof and a separate finite
replay of the equivalence with R.

## Dictionary

Work in λI with full β-reduction and no η. Write N for existence of
a β-normal form. In ordinary application B f g x = f (g x) and
C x y z = x (x (λw.x (y (z w)))). In the equations below **juxtaposition
is composition**, [u] = B⟨u⟩ and angle brackets mean application.
B² means B B. X denotes a fresh rigid variable. Different rigid names
may be identified for N because this changes no redex.

    S = C C [C] B              H = S [S] B             R = S H
    P = S [X]                  Y = S⟨P⟩ = H⟨X⟩

    L(a)   = C [a]
    M(a)   = a L(a) L(a L(a))
    J(a)   = a L(M(a)) B
    O(a,v) = a L(a) L(a) L(v)

J in these local equations is a word abbreviation, distinct from
Tromp's iteration 𝒟 of [note 80](80-tromp-map.md). The target is

    N(R)  ⇔  N(J(P) O(Y,J(Y) X)).

Use [note 79](79-tromp-r.md) for E₄. We will not need its graph.

## Three rules for rigid arguments

1. N(u) ⇔ N(u⟨X⟩). One direction uses substitution of a fresh name
   after normalizing u. The other uses [nonerasure](34-nonerasing.md).
   Also N(u X v) ⇔ N(u) and N(v) with empty sides omitted.
2. Inside any word we may replace X u X by X given N(u). Likewise
   X [u X] can be replaced by X given N(u). To see the second,
   [u X] sends each normalizing v to u X v, which normalizes by
   rule 1. Thus X [u X] takes any finite list of normalizing arguments
   to a normalizing result. Such an inert term can replace a variable
   in a normalizing term by processing its normal form inside out.
   The converse lifts reductions through substitution. The first
   replacement has the same proof since u receives a neutral argument.
   See [notes 63](63-three-questions.md) and [68](68-reset.md).
3. From B [u] = [[u]] B and [u][v] = [u v], obtain

       C⟨u⟩ = [u u [u]] B
       C⟨t X⟩ ≈ [t X] B     given N(t).

   Here ≈ means interchangeable **for N in any enclosing word**.
   In t X t X [t X], first collapse X t X and then X [t X].
   These replacements make no quantitative claim about normal forms.

## The first transfer

For **any** word A, possibly empty, and any term t,

    N(A L(P) L(t))  ⇔  N(t) and N(A L(P) L(X)).

Indeed t is necessary by selecting a subterm before box fusion.
Probe the left side with a fresh X. Inside A the value supplied is

    C⟨P C⟨t X⟩⟩  ≈  C⟨S [X] [t X] B⟩  ≈  C⟨P B⟩.

The same happens for t = X. Prefixing any A preserves the comparison.
The general law allows us to remove a whole argument from an unknown
calculation without assuming that calculation normalizes.

Two finite base cases, N(L(P) L(X)) and N(O(P,X)), take 1,631
completed nonempty states together in [the checker](../tromp_words.py).
Take A empty or P L(P) respectively. Define

    K(v) = L(P) L(O(P,v))               Z(v) = [K(v)] B².

The transfer twice gives N(K(v)) ⇔ N(O(P,v)) ⇔ N(v).
Box fusion gives K(v) [[u]] = K(v u), hence

    Z(v)⟨u⟩ = K(v u)                 Z(v) [u] = Z(v u).

In particular N(Z(v)) ⇔ N(v), by probing on X. There is a useful
distinction between applying Z(v) to an argument and composing it
with a box. Both append to v, but only the second keeps the Z.

## What S does

The following identity uses only β conversion.

    S⟨a⟩ = [[L(a) L(O(a,J(a)))] B²] B.

For a derivation set V = L(a) L(a L(a)). Then C⟨L(a)⟩ = [V] B
and S⟨a⟩ = C⟨[V] B⟩. Fusing boxes gives

    C⟨[V] B⟩ = [[V [V] [[[V] B]]] B²] B.

In the innermost word, V [V] = L(a) L(a L(a) V). Appending the
remaining double box around [V] B extends the last argument a L(a)
to a L(a) [V] B = a L(a V) B = J(a). This gives the identity.

For a = P it says Y = [Z(J(P))] B. For general a, applying the
identity to two fresh names appends them in composition to J(a).
More explicitly the first probe leaves [L(a) L(O(a,J(a) X))] B².
The second gives L(a) L(O(a,J(a) X X)). Adjacent rigid letters can
be collapsed by rule 2. Thus

    N(S⟨a⟩)  ⇔  N(L(a) L(O(a,J(a) X))).

## The second transfer

We claim that for every t,

    N(L(Y) L(t))  ⇔  N(J(P) t).

The left side requires N(t), as does the right. Assume it for the
comparison. Probe on X. By rule 3 the result is C⟨E(v)⟩, up to ≈,
where

    Y C⟨t X⟩  ≈  [Z(J(P))] B [t X] B
               =  [Z(J(P)) [t X]] B²
               =  [Z(v)] B²  =  E(v)        with v = J(P) t X.

Necessity follows because E(v) contains v in its defining expression.
For sufficiency suppose N(J(P) t). For every normalizing u we have

    E(v)⟨u⟩ = Z(v) [[u]] = Z(v [u]).

This normalizes. Indeed N(Z(v [u])) ⇔ N(v [u]) and the latter splits
at the trailing X of v. So E(v) maps normalizing inputs to normalizing
outputs. It follows that C⟨E(v)⟩ normalizes. In the ordinary formula
for C, with y,z fresh, apply this property three times, starting
inside λw.E(v)⟨y⟨z⟨w⟩⟩⟩. This proves the second transfer.

Finally R⟨X⟩ = S⟨Y⟩. Use the S identity and then the second transfer
with t = O(Y,J(Y) X). This proves the stated equivalence.

## A second check and its limit

    python3 tromp.py
    python3 tromp.py --search
    python3 -m unittest test_tromp

The first command also checks the concrete implication both ways
without invoking either transfer theorem. Starting with R, nine rounds
of opening words and retaining **all** necessary side conditions reach
the stated test. In a separate arena assume only this test and its
right factor, necessary by λI before fusion. The checker derives R in
1,646 additional completed states. No active proof is reused. The two
runs and the unconditional base checks do not share assumptions.

The search command tries the test and the [two necessary applications](82-tromp-self.md) with bounded arenas. It ran
out of space in this search. The equivalence is useful in either
direction, but the finite checks do not determine N(R). Even a proof
of N(R) would leave the full application A R of [note 77](77-tromp-size.md)
to decide.
