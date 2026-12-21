# Both calls close. Y U has a full normal form.

*Lambweh note 85 · When the third input hides the first two*

Use ordinary application and a rigid variable X. Define

    B f g x = f (g x)
    C x y z = x (x (λw.x (y (z w))))
    S = B C (B C (λy.B C (B y)))
    H = B S (λy.B S (B y))
    Y = H X                    U = S X

**(H X) (S X) normalizes under full β-reduction.** Equivalently
λx.(H x) (S x) normalizes. We work in λI, without η. In particular
the term is strongly normalizing by [note 34](34-nonerasing.md).
No choice of internal reductions can activate the divergence mechanism
of [the 52-bit witness](83-tromp-order.md) here.

This resolves both outstanding calls of [note 84](84-tromp-relay.md).
There is also a direct proof bypassing their discovery entirely.

## The new rule

Write N for existence of a full β-normal form, f ∘ g for λt.f (g t),
[u] for B u and Bᵏ for k copies in composition. Write ≈ for
interchangeability for N in arbitrary λI contexts, with capture
avoided. The four-input operator T of [note 71](71-tests.md) has a
rigid head after its fourth argument and obeys

    N(T p q r s)  ⇔  N(p (q (r (s X) X) X)).

Call a term rigid here if applying it to one argument exposes a
variable head, possibly with unevaluated operands. We use only X and
terms X ∘ v for this purpose. Rigidity alone says nothing about the
normalization of the operands.

Suppose **q and u are rigid**. Put A = [u] ∘ Bᵏ, allowing k = 0.
Given N(p) and N(q), we have

    X ∘ (T p q) ∘ A   ≈   X ∘ A.

In using this rule, **keep N(p) and N(q) as proof obligations**.
Both are necessary on the left by nonerasure. The right side
still has to be proved. There is no assumption that u preserves N.

### Proof

Supply any term t. The third input r = A t is u composed with
[t] nested to depth k, with depth zero meaning t itself. Thus r
exposes a variable head after one argument. To test N(T p q r),
pad with a fresh variable s. The test becomes

    N(p (q (r (s X) X) X)).

If r normalizes then r (s X) X normalizes with a variable head.
A normalizing neutral term can be substituted for a variable without
introducing a redex at the boundary. Hence q accepts this input, and
its rigidity lets us append X and obtain another normalizing neutral
term. Finally p accepts that term. Conversely r must normalize because
it occurs in T p q r. This proves N(T p q r) ⇔ N(r).

The outer X turns that equivalence into a comparison on all lists.
After t either side has a variable head, so further arguments need
only normalize. For the empty list use a fresh t. Apply the contextual
lemma of [note 83](83-tromp-order.md). This proves the rule even when
the whole expression will be passed to another function.

In the smallest useful instance A = [X] ∘ B. A t = X ∘ [t],
so this instance even permits replacing the whole left side by X,
given the two obligations. The checker can use just this instance.

## Connecting the calculation to Y U

Let L(a) = C ∘ [a] and put

    m = L(X)                       D = m ∘ m ∘ [m ∘ m ∘ m]
    T = [D] ∘ B²                   P = S ∘ [X]
    V = P ∘ L(P)                   J = P ∘ L(V ∘ L(V)) ∘ B.

[Note 82](82-tromp-self.md) gives N(Y U) ⇔ N(J ∘ U).
Probe with a fresh name, identify rigid names and use U X ≈ T from
note 83. It remains to prove **N(J T)**. Here J T is application.

The [replay](../tromp_shield.py) starts at J T, using the word and
partial application rules of [note 84](84-tromp-relay.md) plus the
new rule. Each node is a normalization judgment on a word or an
application. Its children are all the required judgments, including
the side conditions generated during word construction. A leaf has
height one. A parent is admitted only after all its children have
heights, and gets one plus their maximum. There are no assumed
judgments. A cycle or budget exhaustion fails the proof.

For each of the separate call proofs the checker first disables the
new rule, reconstructs the original 985 word states and 56 calls for
the short word, and locates the requested fourth test by operator
volume. It clears the edge table before starting the proof.

| Start | Allowed A | Judgments | Height | New rule uses |
|---|---|---:|---:|---:|
| Fourth test, volume 28,295 | general | 132,439 | 6,420 | 6,986 |
| Fourth test, volume 52,235 | general | 165,577 | 7,576 | 8,668 |
| J T | only [X] ∘ B | 272,554 | 13,163 | 14,807 |
| J T | general | 187,338 | 8,926 | 9,187 |

These are sizes of particular shared derivations. The direct proof
can share work between branches. The counts measure neither β steps
nor minimum proof size. This is a computer-assisted proof with a
Python checker and mathematical rules, without kernel verification.

    python3 tromp_shield.py --calls
    python3 tromp_shield.py --narrow
    python3 -m unittest test_tromp test_tromp_relay test_tromp_shield

## What remains

Both U Y and Y U now normalize, despite the difference between the
domains of U and Y. This settles a necessary condition in
[note 82](82-tromp-self.md). Replacing the rigid input to the second
S by P gives Y Y. The proof above uses the four-input behavior of
U X and gives no such behavior for Y X. **Y Y, R = B S H and the
original 44-bit term remain open here.**
