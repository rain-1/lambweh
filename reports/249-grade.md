# 249. A hidden identity and two descending counters

Rows 391, 258, 503 and 523 of the 47-bit frontier reach weak head normal form but have **no finite beta normal form**. We use head reduction under binders, which stops at a variable on the head spine. We may supply fresh variables when opening a lambda with no arguments pending.

These proofs occasionally simplify an internal redex before continuing on the spine. This is safe because a beta step cannot increase the finite number of head steps to a variable head. To see it, induct on this number for parallel reduction. At a variable head the statement is immediate. Otherwise if the parallel step leaves the head redex, contract that residual first. The resulting term, or the immediate parallel reduct if the head was contracted, is a parallel reduct of the original head contractum by substitution compatibility. Apply induction. Thus an infinite succession of finite shortcuts interleaved with infinitely many actual head contractions precludes a head normal form. This matters because the programs contain erasing abstractions.

## 391. The zero probe manufactures an identity

`01000110100001100000011110010111100111000001010`

Write I for identity, K x = λu.x and Z = K I. The source contracts to F F with

    F x = x (H x)
    H x y t = x (x (y Z) t).

Define N = H F (H I). Since H I Z reduces to I, N reduces to M = λt.F (t Z). Therefore M I reduces to F Z and then I. Now

    F M → M (H M) → F (H M Z)
        →* F (λt.M (M I t)) →* F M.

For the last step simplify M I to I, then expand M t by one beta contraction under the binder. This cycle works even with arbitrary pending arguments and spends an actual head contraction each round.

The finite entry calculation is in `cycle()`. Open the result of F F with a fresh variable. Contract applications using the two equations above, with partial applications H x and H x y stored as constructors. Mark F N when it occurs. Further applications of a marked expression remain marked, since they only add pending arguments. A marker supplied **to** another expression enjoys no such privilege and can be erased. The calculation returns a marked expression at the root after 192 distinct application judgments. Thus the cycle is really exposed, regardless of erasure. Opening is justified because F F reduces to H F (H (H F)), a lambda.

## 258. Each countdown manufactures the next one

`01000110011010000000010111010010111100011110110`

Use fresh notation. The term contracts to F (F F), where

    F a b c = b c (a (K a) b).

Define r₋₁ = F, r₀ = F (K F), r₁ = F F and rᵢ₊₁ = F (K rᵢ) for i ≥ 1. Then

    rᵢ b c →* b c (rᵢ₋₁ b)      for all i ≥ 0.

The case i = 1 uses the definition of r₀. Put pₙ = rₙ (K rₙ). The source opens to λb c.b c (p₁ b), so it suffices to show the latter argument has no head normal form.

We prove that pₙ exposes pₙ₊₁ on the head spine, for every n ≥ 1. Pending arguments can always be retained. Write an arrow with ellipsis for exposure at the head with additional arguments.

### Removing the constants

Put Sᵢ(x) = rᵢ (K x), so Sᵢ(x) t reduces to x (Sᵢ₋₁(x)) for i ≥ 0. Put Y = rₙ rₙ₊₁ and R = F (K Y). In particular S₀(rₙ) reduces to K Y.

Starting at pₙ and supplying arguments as needed gives rₙ Sₙ₋₁(rₙ). For i > 0, rₙ Sᵢ(rₙ) t exposes rₙ Sᵢ₋₁(rₙ), with rₙ₋₁ Sᵢ(rₙ) appended. At i = 0 we get Y Sₙ₋₁(Y), using S₀(rₙ) →* K Y. Since

    Y u →* u (rₙ₋₁ rₙ₊₁) (rₙ u),

Y Sᵢ(Y) exposes Y Sᵢ₋₁(Y) for i ≥ 0. Thus we arrive at Y R.

### Two interlocking descents

Put zᵢ = rᵢ rₙ₊₁, wᵢ = rᵢ R, L = z₋₁ and vᵢ = rᵢ L. Write p = pₙ₊₁. The crucial application rules are

    R b c →* b c (Y b)
    L b c →* b c (p b)
    zᵢ u  →* u zᵢ₋₁ (rₙ u)     for i ≥ 0.

Hence Y R exposes zₙ₋₁ wₙ. For each i from n−1 down to zero,

    zᵢ wᵢ₊₁ →* wᵢ₊₁ zᵢ₋₁ …
             →* R zᵢ₋₁ wᵢ …
             →* zᵢ₋₁ wᵢ (Y zᵢ₋₁) …

At the bottom we have L w₀ (Y L). This exposes w₀ (Y L), then R (Y L) (F R), hence Y L. Now Y L exposes zₙ₋₁ vₙ. A second descent uses

    zᵢ vᵢ₊₁ →* vᵢ₊₁ zᵢ₋₁ …
             →* L zᵢ₋₁ vᵢ …
             →* zᵢ₋₁ vᵢ (p zᵢ₋₁) …

The bottom is L v₀ (p L). Put B = p L. Then

    L v₀ B →* v₀ B (p v₀) →* L B (F L) (p v₀)
           →* B (F L) (p B) (p v₀).

This actually exposes p on the spine. Tracking the first pending argument through the last descent is essential. Merely producing p inside an argument would not establish divergence. The counter n now increases and the whole process repeats.

## 503. Words that reproduce every third generation

`01000110100001100101100000000111110011110100010`

This third row also reaches weak head normal form but has no full normal form. Its source contracts to F F with

    F x = x (x (H x) I)
    H x y = K (x ∘ y)

where I is identity, K x = λu.x and x ∘ y = λz.x (y z). Use [a,b,…,t] for right-nested composition. A word built from F by H and composition is strict in its next argument in the following precise sense. W t exposes t on the head spine after finitely many head contractions under binders, with possible additional arguments. For F it follows from the definition, for H x it follows by opening the constant and composition and using strictness of x, and for composition it follows by traversing both component words. Pending arguments do not invalidate this reasoning.

Write

    X₀ = F
    X₁ = H F
    X₂ = [F,F,H X₁]
    X₃ = [X₁,H X₂]
    X₄ = [X₂,H X₃]
    X₅ = [F,F,X₃,F,X₃,H X₄]
    X₆ = [X₁,X₄,H X₅]
    X₇ = [X₂,X₅,H X₆]
    X₈ = [F,X₃,X₆,H X₇].

Define the prefix operation Pⱼ(t) by replacing the final H Xⱼ₋₁ in Xⱼ with t. Continue for j ≥ 9 by Pⱼ(t) = Pⱼ₋₃(Xⱼ₋₂ ∘ t), Xⱼ = Pⱼ(H Xⱼ₋₁). Every word from X₄ onward ends in H Xⱼ₋₁, and from X₆ onward the preceding letter is Xⱼ₋₂.

The script verifies the finite identities by symbolic substitution, expanding F only when needed and using F (K x) →* x. The initial ones are

    F X₁ →* K X₂
    X₂ t →* F [X₁,t]
    X₃ t →* K² (F [X₂,t])
    X₄ t →* K [F,X₃,t]
    F X₄ →* K [F,X₃,F,X₃,H X₄].

Hence F F reduces to F X₂. Since X₂ (H X₂) reduces to F X₃, and X₃ (H X₃) to K² (F X₄), expand

    F X₃ →* X₃ (K (F X₄)) →* K³ X₅
    F X₂ →* X₂ (K² X₅) →* K² (F X₅).

The induction claim is that Xⱼ t exposes F (Pⱼ₊₁(t)) on the head spine for every j ≥ 5. The three base reductions are

    X₅ t →* X₂ (X₂ [X₄,t])
    X₆ t →* K³ (F [X₂,X₅,t])
    X₇ t →* K² (F³ [F,X₃,X₆,t]).

For X₅ use strictness of the outer X₂ and expand the inner X₂. For X₇ use strictness of the two outer F's.

For j ≥ 8, the last two letters of Xⱼ force

    Xⱼ₋₂ (K (Xⱼ₋₁ ∘ t)).

The final letter of Xⱼ₋₂ is H Xⱼ₋₃. All letters before it are strict, so we reach H Xⱼ₋₃ (K (Xⱼ₋₁ ∘ t)), which reduces to K² (Xⱼ₋₃ (Xⱼ₋₁ ∘ t)). Apply the induction hypothesis three indices back to expose F (Pⱼ₋₂(Xⱼ₋₁ ∘ t)), exactly the desired expression.

Finally F Xⱼ takes an actual head step to Xⱼ (Xⱼ (H Xⱼ) I). Strictness forces Xⱼ (H Xⱼ), so the claim exposes F Xⱼ₊₁. Thus the indices rise without bound. The head-length argument at the start applies again. In particular the constant wrappers here cannot be used to dismiss the recurrent call as dead code.

## 523. The same induction with a different composition law

`01000110100001100110000000010111110011110101110`

This row has the same verdict. Change the notation locally to

    F x = x (x (H x))
    H x y = K (J(x,y))
    J(x,y) t = x (y t) y.

The source contracts to F F. Again every word built from F by H and J is strict in its first argument. In the case J(x,y) t, strictness of x exposes y t and strictness of y exposes t. Use right-associated brackets for J instead of ordinary composition. Write B = H (H F) and

    X₂ = [F,B]
    X₃ = [X₂,B]
    X₄ = [X₃,B]
    X₅ = [F,H F,H X₄]
    X₆ = [X₄,H X₅]
    X₇ = [F,X₅,H X₆]
    X₈ = [F,H F,X₆,H X₇].

Define P and subsequent X as in 503, now with Pⱼ(t) = Pⱼ₋₃([Xⱼ₋₂,t]) for j ≥ 9. We need the following head exposures, allowing additional arguments at the right.

    X₂ t →* [F,t B]
    X₃ t →* F [F,t B] …
    X₄ t →* F [F,H F,t] …

Indeed X₂ t = F (B t) B reduces to J(H F,t) B then J(F,t B). Consequently X₃ t reduces to J(F,(B t) B) B, where (B t) B reduces to J(H F,t). This gives the second line, and substituting B t for t gives the third. For any u, [u,K t] reduces to K (u t (K t)). In particular F [F,K t] exposes F t. Thus F F reduces to K (F X₂ (K X₂)), and F X₂ forces X₂ (H X₂) which reduces to [F,K X₃], exposing F X₃. Next X₃ (H X₃) exposes F [F,K X₄], forcing F X₄. Finally X₄ (H X₄) exposes F X₅.

For the three induction bases, X₅ t exposes F [X₄,t] since [H F,H X₄] t reduces to [F,K [X₄,t]]. Next X₆ t forces X₄ (K [X₅,t]). For any u, X₄ (K u) exposes F [F,H F,K u], which exposes F [F,u] because [H F,K u] reduces to K [F,u]. This gives F (P₇(t)). Finally X₇ t forces X₅ (K [X₆,t]). But X₅ (K u) exposes F [X₄,K u], hence X₄ u and then F [F,H F,u], giving F (P₈(t)).

For j ≥ 8 the last two letters force Xⱼ₋₂ (K [Xⱼ₋₁,t]). Its final H Xⱼ₋₃ forces Xⱼ₋₃ [Xⱼ₋₁,t] by the constant rule for J. The same induction three generations back therefore proves that F Xⱼ exposes F Xⱼ₊₁ indefinitely. This case is a hand proof with a source-shape check in the script. It illustrates how little of ordinary composition was needed.

## Replay and limits

Run `python3 -B grade249.py`. The finite replay for 391 checks entry into the cycle. For 258 the script checks the head machine from Y R up to the next p for indices 1 through 128. It takes 29n+47 machine transitions and leaves 4n+7 pending arguments in these tests. The general proof above needs neither empirical formula. The recognizer handles the four source shapes and their initial contractions, including extra outer binders. It does not claim a general decision procedure for all counters.
