# Three self-application tests share one calculation

*Lambweh note 88 · An exact transfer and five additional instances*

We study full β-normalization N of λI terms, including open terms,
without η. In ordinary application put B f g x = f (g x),
C x y z = x (x (λw.x (y (z w)))), S = B C (B C (λy.B C (B y))),
H = B S (λy.B S (B y)), Y = H X and F = Y X for rigid X.

**Y applied to itself normalizes iff Core(p) holds for each of eight
specified parameters.** The point of increasing the count from three
to eight is that the same calculation now works for every parameter.
The result is a reduction. It leaves the eight verdicts open.

Use the word notation of [note 87](87-tromp-nine.md). Juxtaposition
is composition, ⟨ ⟩ is application and [t] = B⟨t⟩. Recall

    P = S [X]                    L(t) = C [t]
    J(t) = t L(t L(t) L(t L(t))) B                     J = J(P)
    O(t,v) = t L(t) L(t) L(v)
    K_t(v) = L(t) L(O(t,v))                            Z_t(v) = [K_t(v)] B²
    A = P (F⟨p⟩)                 h = X [A A [A]] B      R_p = h L(h) L(X).

Here R_p is auxiliary. Define

    H_p = X (F⟨X⟩⟨R_p⟩)         b_p = S⟨H_p⟩
    Core(p) = N(O(P,J X)⟨b_p⟩).

## One layer of S

Call a word starting with X rigid. For any such r let p = S⟨r⟩.
For every argument t,

    N(p⟨t⟩)  ⇔  N(p) and N(J(r)⟨t⟨X⟩⟩).

By [note 81](81-tromp-transfer.md), p⟨t⟩ = Z_r(J(r) t). Probe
on X to obtain K_r(J(r) t X). Since J(r) starts with X, its
composition with t and X can be replaced by X given N(J(r) t).
This condition is necessary by nonerasure. The remaining K_r(X)
normalizes whenever p does, by the same calculation with t rigid
and equal to X. Probing J(r) t gives the stated test.

Moreover if b = S⟨u⟩ for rigid u, then given N(b⟨t⟩) we have

    b⟨t⟩⟨X⟩  ≈  K_u(X).

This is exactly the probe calculation above. The sign ≈ concerns
normalization in every enclosing context, as in [note 83](83-tromp-order.md).

## Removing p

The three operators in note 87 all have the form S⟨r⟩ with r rigid.
For such p the precise law is

    Key(p)  ⇔  Core(p) and N(J(r)⟨K_{H_p}(X)⟩).

First, for every rigid R we have F⟨p⟩⟨R⟩ ≈ F⟨X⟩⟨R⟩ given N(p).
In the two-input formula of note 87 compare O(P,J X p) R with
O(P,J X) R on an arbitrary t. They differ inside C at

    J X p (R⟨t⟩)       versus       J X (R⟨t⟩).

If R⟨t⟩ fails, both fail. Otherwise this term is neutral. It feeds
only neutral arguments into p, so X p (R⟨t⟩) and X (R⟨t⟩) agree for
N on all argument lists. Use the context lemma twice, padding empty
lists with a fresh variable. This proves the claimed interchange.

In the shorter Key of note 87 take R = R_p. Both Key and Core
require N(p) since R_p contains p. We now compare
O(P,J X p)⟨b_p⟩ with O(P,J X)⟨b_p⟩. The sole difference inside
the last C is X p b_p versus X b_p. On t the former has condition
N(p⟨b_p⟨t⟩⟩). By the two S laws this is equivalent to

    N(p), N(b_p⟨t⟩) and N(J(r)⟨K_{H_p}(X)⟩).

The outer X permits every further normalizing argument. Hence the
extra test suffices to replace the first expression by the second.
It is necessary too. Before fusion the first contains the composition
p b_p, so take t = X. This proves both directions.

## Closing the side tests

The [replay](../tromp_eight.py) verifies the literal form S⟨r⟩
by reconstruction for every parameter. It expands each Core to
exactly 117 calls of the form F⟨X⟩⟨R_p⟩⟨t⟩ with six trailing rigid
probes. For the extra test the checker can use the calls forced
by N(p) and those 117 calls. In each case exactly three calls beyond
the N(p) list are supplied by Core itself. The rest are as follows.

| Operator volume | Additional groups of eleven |
|---:|---|
| 12,147 | 43,251 · 55,644 · 67,578 · 141,045 · 202,281 |
| 12,552 and 13,065 | none |
| Each of the five new volumes | none |

Every additional group is checked by the Key calculation of note 87.
The five new Keys are necessary because each is itself a member of its
group. Conversely the five Keys supply all 55 calls. Apply the new
law to each of them. There are no further groups and no circular
assumptions. The volumes are convenient names for actual reconstructed
words. They play no role in the inference.

    python3 tromp_eight.py
    python3 -m unittest test_tromp_nine
