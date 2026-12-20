# Self-application of Y reduces to three calls

*Lambweh note 87 · A nine-input operator that can stop after two*

Take full β-normalization N in λI, without η. In ordinary application
let X be rigid and put

    B f g x = f (g x)                    C x y z = x (x (λw.x (y (z w))))
    S = B C (B C (λy.B C (B y)))        H = B S (λy.B S (B y))
    Y = H X                              F = Y X.

**N(Y Y) is equivalent to three specific normalization judgments.**
All three are open. This is the actual self-application following
[the proof for Y U](85-tromp-shield.md). Failure of any one would
settle the full-normalization problem for the 44-bit term
`01000110100001100110000111000000111100111010` by
[note 82](82-tromp-self.md). Success would leave further questions.

## The two-input law

From here juxtaposition means composition and angle brackets mean
application. Use [u] = B⟨u⟩ and the definitions of [note 81](81-tromp-transfer.md).

    S = C C [C] B             P = S [X]                L(t) = C [t]
    J(t) = t L(t L(t) L(t L(t))) B                     J = J(P)
    O(t,v) = t L(t) L(t) L(v)
    K_t(v) = L(t) L(O(t,v))                            Z_t(v) = [K_t(v)] B²

Then Y = [Z_P(J)] B, F = Z_P(J X), and N(Y⟨Y⟩) ⇔ N(J⟨F⟩)
by probing J Y on X. Write ≈ for interchangeability for N in
arbitrary λI contexts, as proved in [note 83](83-tromp-order.md).
In particular no size equality is intended.

The first input p leaves F⟨p⟩ = K_P(J X p). Hence

    F⟨p⟩⟨q⟩ = C⟨P C⟨O(P,J X p) q⟩⟩.

If q = v X, allowing v empty, this gives the **exact** law

    N(F⟨p⟩⟨v X⟩)  ⇔  N(O(P,J X p) v).

Given that condition the result is interchangeable with
D = C⟨P B⟩. Indeed, call the word on the right w. In the expression
C⟨P C⟨w X⟩⟩ the inner C gives [w X] B up to ≈. Then
P [w X] = S [X [w X]] ≈ P. Necessity follows from the literal
occurrence of w before fusion. D itself normalizes, for instance
by probing K_P(X), which normalizes by note 81. Its probe has exactly
this reduction with w = O(P,X).

In particular N(F⟨p⟩⟨X⟩) ⇔ N(p). Here N(O(P,J X p)) ⇔ N(J X p)
by note 81, and N(J) follows from N(Y) by probing. The rigid split
then applies. Thus **F preserves and reflects N on a single input**,
even though Y itself fails to preserve N.

## Six arguments disappear

On the literal syntax of H, exposing F takes 96 head steps, leaving
nine lambdas and the free X with one operand. Hence after nine
arguments F has a rigid head. Its normalization can be recorded as
one obligation and the resulting neutral term replaced by X. This
works even if more applications are waiting. Conversely every saved
obligation is necessary by nonerasure. We never infer N from a head
calculation alone.

The [replay](../tromp_nine.py) uses the word rules of
[note 79](79-tromp-r.md), storing F with its saved arguments as one
letter. Start at J⟨F⟩ and recursively open all word obligations, stopping
at recorded calls. In the first run wait for all nine arguments.
In the second, also use the two-input law when the second word
ends in X, recording the exact call before replacing its result by D.

| Run | Word states | Recorded calls |
|---|---:|---:|
| Wait for nine inputs | 5,589 | 600 |
| Allow early replacement | 1,749 | 220 |

All 600 calls end with six rigid arguments. The second run gives
20 groups indexed by p. Each contains five early calls and six
nine-input calls. The latter all start F⟨p⟩⟨β⟩ with β = S⟨X D⟩,
and again only the third argument varies after this prefix. Padding
or removing the last six rigid probes preserves N.

## One member forces ten others

Define the following words for p. The subscript on R distinguishes
this auxiliary word from Tromp's R.

    A = P (F⟨p⟩)                h = X [A A [A]] B
    R_p = h L(h) L(X)           s = h L(h) L(R_p)
    y_p = A [s] B X             Key(p) = N(F⟨p⟩⟨y_p⟩).

Each of our three selected groups contains its Key. Its operator p
and R_p are literal subterms. Opening R_p in the same machine gives
eight members of the group, including the base call on A X. That
call reduces by the two-input law to N(O(P,J X p) A). Probe this
composition. We have A⟨X⟩ ≈ β given N(p).

For each remaining call on v X the checker computes v⟨X⟩. It gets
either β or S⟨X (F⟨p⟩⟨u⟩)⟩ with u inert by the test in
[note 84](84-tromp-relay.md). In the second case replace u by X
and use the same law. All side conditions are among the eight or
follow from N(p). The base call therefore supplies both tests.

For later use the Key itself has an equivalent, shorter expression.
Probe A [s] B on X. Box fusion reduces s [X] to R_p with side
conditions supplied by R_p and p, checked separately in `third`.
Thus the Key requires

    N(O(P,J X p)⟨S⟨X (F⟨p⟩⟨R_p⟩)⟩⟩).

This expression also contains R_p and p, giving the converse.

## Which three?

Take the unique operators of volumes **12,147**, **12,552** and
**13,065** in the second run. As in note 84 every suspended letter
counts once independently of its saved operands. All three y_p have
volume 132. The lengths only select the terms.

The checker verifies membership, proves the three whole groups from
their Keys and opens the three p themselves. The union of these
necessary consequences covers all 220 original calls. Necessity in
the other direction is immediate from membership. No shortest-proof
or minimal-cardinality claim is involved.

    python3 tromp_nine.py
    python3 -m unittest test_tromp_nine
