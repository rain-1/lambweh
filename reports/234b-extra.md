# Three infinite descents through constant wrappers

*Lambweh note 234b · [Equation checks and recognizer](../extra234.py)*

**Rows 136, 157 and 283 reach a lambda but have no full β-normal form.** Use β alone, including under lambdas, and write K(x) = λw.x and C(x) = λz.x K(z) with fresh binders. Powers of a constructor denote iteration.

    136  01000101101001101000000110010110110000111000110
    157  01000101101010000001100101100111010000111000110
    283  01000110011010000110000001111001110000111000110

Each proof exhibits an unbounded chain of proper subtrees of a supposed normal form. We only select arguments of rigid variables or bodies of lambdas after β-reduction. Confluence makes this sufficient even with erasing combinators.

## The common engine of 136 and 157

    F x y = y (y g(x,y) C(y))
    g(x,y) = x        for 136
    g(x,y) = x y      for 157
    A(x) = F x       S = F F

The openings after one step are S S and S F respectively. Both operators have F x K(z) →* z, hence C(A(x)) reduces to identity I. Write Bₙ = Cⁿ(F) and Dₙ(x) = A(x) Bₙ for n ≥ 1. Since Bₙ z reduces to A(Kⁿ(z)), we have

    Dₙ(x) →* Bₙ (Bₙ g(x,Bₙ) Bₙ₊₁)
          →* A(Kⁿ(Dₙ₊₁(Kⁿ(g(x,Bₙ))))).

The displayed A applied to Kⁿ(t) exposes λy.y (y g(Kⁿ(t),y) C(y)). Both occurrences of y on this spine are rigid, and g leaves either n or n−1 constant wrappers around t. Thus normalization requires a strictly smaller normal form for the next D. This works for arbitrary x.

For 136, put E = D₂(K(F)). Then S C(F) →* A(K(E)) by the recurrence at n=1. Hence S F →* A(A(K(E))). Now A(x) I →* x C(I), where C(I) reduces to the usual constant combinator L = λa b.a. Also A(x) L →* K(x). Consequently

    S S →* S (S F I) →* S (K²(E)) →* K(E).

For 157, S F reduces to A(D₁(S)). Its body at fresh y contains D₁(S) y under a rigid head. Reducing D₁(S) first gives A(K(D₂(t))) for some t. Applied to y this exposes y (y D₂(t) C(y)), giving the required descent.

## Row 283

Here use new operators. Its opening is F (F F).

    F x = x H(x)             H(x) y z = x (y C(z))
    P = H(F)                 Q = H(P)
    U(x) = C(H(x))           T(x) = U(P C(x))
    Y₀ = P Q                 Y₁ = Q U(Y₀)
    Y = Q C(U(Y₁))           W = T(T(H(Y)))

We use F K(x) →* x, P K(x) →* K(F x), and C(K(x)) →* K(x). In particular U(x) z →* K(x z) and T(x) z →* K(F (x K(C(z)))). Also Y₁ z →* K(F (Y₀ C(z))). Therefore

    Y z →* P (U(Y₁) K(C(z))) →* K(F (Y₁ K(C(z))))
        →* K(F (Y₀ K(C(z)))) →* K(F (F (Q K(C(z)))))
        →* K(F (P C(z))) →* K(F (z K(T(z)))).

This last rule at K(z) gives Y K(z) →* K(F z). To start the process,

    F (F F) →* F Y₀ →* F Y₁ →* K(F (Y₀ U(Y₁)))
            →* K(F (F Y)) →* K(Y T(H(Y))) →* K²(Y K(W)).

For the last two steps use F (H(Y) K(t)) →* Y t. Combining this with the T equation gives F (T(H(Y)) K(t)) →* Y K(t) and W z →* K(Y K(C(z))).

Finally set Zₙ = Uⁿ(W). At every n ≥ 0,

    Y K(Zₙ) →* K(F Zₙ) →* Kⁿ⁺¹(W H(Zₙ))
            →* Kⁿ⁺²(Y K(Zₙ₊₁)).

The middle step simply opens each U on the same operand H(Zₙ). This proves the infinite descent without assuming anything about which subterms of a discarded operand survive.

## Checking

Run `python3 -B extra234.py`. The checker replays the critical identities by compatible de Bruijn reductions, including the complete opening of row 283 and the first four returns. The recognizer searches for the openings and for D calls below initial lambdas and along head reductions. It also finds filtered 49-bit rows 144, 161, 288 and 677. The inductions are handwritten.
