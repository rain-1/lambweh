# 244. Counters and neutral towers at 47 bits

Rows 529 and 537 have no finite beta normal form. Row 537 reaches weak head normal form. Row 529 still needs a weak head verdict. All reasoning is about ordinary untyped beta reduction under lambdas, allowing reduction inside arguments. Powers denote iteration, so F² x = F (F x).

## 537. A growing prefix of unused binders

`01000110100001100110000001111001110000111000110`

Write K x = λz.x, U x = λz.x (K z), H x y z = x (y (U z)), F x = x (x (H x)). The term contracts to F F. In particular U (K x) reduces to K x and F (K x) reduces to x. Put

    A = H F (H F (H (H F)))
    B = H (H F) (U² (H A))
    L t = F² (H F t)
    C = H F (U (H B))
    V = U² (H C)
    X₁ = H F V
    Xₚ₊₁ = U (H Xₚ).

The following finite reductions are checked by symbolic substitution in grade244.py.

    F F       →* F A → A (A (H A)) →* A (F² B)
    A (K t)   →* F (H F t)
    B t       →* K (L (U t))
    C t       →* K (L (U² t))
    F B       →* K (F⁴ C)
    F C       →* K (F⁴ X₁)
    V t       →* K² (F² t)
    X₁ t      →* K (F² (U t))
    F X₁      →* K (F³ X₂).

For example L (K t) reduces to F² t. The two successive calls to B and C each supply one K and four F's. Consequently the argument of A reaches F⁶ X₁ and then F⁷ X₂. Now U (H x) t reduces to K (x t), whence Xₚ t reduces to Kᵖ (F² (U t)). For p ≥ 2 this gives

    F Xₚ →* Kᵖ (F² (Kᵖ (F² Xₚ₊₁))) →* K^(2p−2) (F² Xₚ₊₁).

It follows that F⁷ X₂ reaches F⁶ X₃, then F³ X₄, then K⁴ (F² X₅). Applying A to that last result leaves K (F² X₅). Every subsequent expansion of F² Xₚ contributes 2p−3 more unused outer lambdas while advancing p. By confluence a finite normal form would have to retain arbitrarily many leading lambdas, impossible. This argument survives erasure.

## 529. Counting down by twos to renew a higher index

`01000110100001100110000001100111100101100010110`

Here H x y z = z (x (z I y)), I is identity, F x = x (x (H x)), and again the term contracts to F F. Write Aᵢ = Hⁱ F and [i,w] = H Aᵢ w. Thus

    [i,w] t → t (Aᵢ (t I w))
    [i,w] I →* Aᵢ w.

All binders are used. By the lambda-I normalization theorem, existence of a beta normal form implies strong normalization. So it suffices to give an infinite reduction in arbitrary contexts. The script reaches a subterm B I [i,B] with B = Aₙ₊₂ and n = i = 4. We show how to renew this for unbounded n.

For any W, B I W reduces to W (Aₙ₊₁ (W I I)). If W = [i,b], this exposes a subterm b I (W I I). Indeed, writing T = W I I, we encounter (Aₙ₊₁ T) I b which reduces to (Aₙ T) b, containing b I T after one more expansion. With b = B and i ≥ 2, T reduces to [i−2,B], so the index counts down.

At i = 0 or 1 set C = Aₙ₊₃ and P = [n+1,C]. Then T reduces respectively to F B I or F B, hence to [j,P] with j = n or n+1. We now have B I [j,P]. Repeating the exposure with b = P yields P I V for V = [j−2,P]. But P I V reduces to [n,C] V and exposes V I C, which reduces to [j−3,P] C. The latter exposes C I P. This is the original pattern at n+1 with new counter n+1. All indices are valid since n ≥ 4. None of these contextual reductions asserts divergence of weak head evaluation.

## Replay

Run `python3 -B grade244.py`. The interpreter checks the operators against the source encodings, the finite prefix identities and the renewal entry witness. The two inductions above are mathematical proofs, not machine-checked inductions.

## 254. A hidden Church numeral with a moving seed

`01000110011001101000000001100101011110110111010`

This term **does** normalize. It contracts to F³ F with F a b c = c (a b a c). This section uses fresh notation. Let N denote any neutral beta normal form, meaning a variable applied to zero or more normal arguments. Put

    Q₀ = N
    Qₘ₊₁ = F Qₘ
    Zₘ(b,c) = Qₘ b Qₘ c.

The key is a numeral whose seed depends on both parameters. If b and c have normal forms then Zₘ(b,c) reduces to cᵐ N' for some neutral normal N'. We make no claim that arbitrary applications of c normalize. We only construct the spine with a normal seed.

For m = 0 normalize the arguments of N b N c. For m positive,

    Zₘ(b,c) →* c (Zₘ₋₁(Zₘ₋₁(b,Qₘ),c)).

To justify the inner call we need Qₘ to normalize even when applied to any normalizable term d. This follows from the already established statement at m−1. For a fresh variable u,

    Qₘ d u →* u (Zₘ₋₁(d,u)) →* uᵐ N'.

The result is normal under the binder for u. Taking d itself fresh proves normalization of Qₘ. Thus Zₘ₋₁(b,Qₘ) reduces to Qₘ iterated m−1 times on a normal seed, and every such application normalizes. Applying the induction hypothesis once more to the outer Z proves the lemma.

The replay in `neutral()` interprets all normal neutrals together. H(a) represents F a, J(a,b) represents F a b and Pₘ represents Qₘ d with d already normalized. All constructors represent actual expressions, with arbitrary normal neutrals at their leaves. Applying F to a neutral starts Q₁ and applying it to Qₘ increments m. Applying Qₘ to d first checks normalization of d and yields Pₘ. Applying Pₘ to c checks normalization of c and performs m abstract applications of c starting at the neutral class, by the lemma. This remains sound even when the new seed contains copies of c. Applying a neutral to a checked argument gives a neutral. The other rules are literal beta expansions. To check a nonneutral for normalization we apply it to a fresh neutral variable and recursively check the result. Each nonneutral constructor exposes a lambda, so this amounts to opening its binder. Cache entries are uniform in the actual neutral leaves. Only completed calls are cached.

The finite derivation uses 485 values, reaching Q₁₅₂. Replay with `python3 -B grade244.py`. The bound below explains why an exact score was unnecessary for a first comparison.

### A coarse upper bound

Count syntax nodes, using one per variable, lambda or application. For normal b,c,N of size at most s ≥ 1 the seed produced by the lemma has size at most gₘ s, with

    g₀ = 10
    gₘ = (1000 gₘ₋₁)^(m+4)   for 1 ≤ m ≤ 152.

Indeed Qₘ uses fewer than 20m+s nodes, and a normal form of Qₘ follows by opening two binders and using the previous seed bound. Both Qₘ and the normal form of Qₘ d have size at most 1000 gₘ₋₁ times the maximum of s and the normal size of d. The inner Z reduction costs one more factor gₘ₋₁ in seed size, then m−1 applications of Qₘ each cost at most 1000 gₘ₋₁, then the outer seed costs one further factor gₘ₋₁. This fits the displayed bound. In particular g₁₅₂ < 2^(2^2000) by taking logs and bounding each successive log by 1000 times the preceding log.

In the finite replay there are 970 application and 88 normalization judgments. Unfolding the cache gives a tree of depth at most 1058 with fewer than 256 children at each vertex, hence fewer than 2^8500 vertices. At each vertex, apart from its children, the maximum size of represented terms grows by at most a factor 1000 g₁₅₂. This allows for the seed, primitive applications, constructors and opening or closing a binder. For Pₘ we store the normalized d in the represented expression and use the separately checked normal form of c when building the seed. The copies of c used in the iteration may keep their original representation. Consequently even the fully expanded normal form has fewer than 2^(2^11000) nodes. A closed term with r nodes takes at most r(r+2) bits, leaving this far below the million successive exponentiations in [the square comparison](203-square-lean.md). This is an upper bound only.

## 165. An internal shortcut on a strict path

`01000101101010000001110010111001110011101000110`

This term has no full normal form. It contracts to T F where

    K b = λz.b
    F a b = a (a³ b (K b))
    Aₙ = Fⁿ F
    T = A₁ = F F
    U = A₂ = F T.

We use head reduction under lambdas, stopping only at a variable head. The contexts Aₙ □ and □ a expose the hole on the head spine after finitely many head contractions, allowing arbitrary pending arguments and supplying fresh variables for missing binders. Indeed F x b exposes x directly and Aₙ₊₁ x reduces to Aₙ (Aₙ³ x (K x)), so induction applies. Each Aₙ □ costs at least one head contraction.

Set Xₙ = T Aₙ. We have F (K b) →* K b by reducing under one binder, hence T (K b) → F (F³ (K b) (K² b)) →* F b. Now

    Xₙ → F (Aₙ₊₃ (K Aₙ)).

Whenever j > 2 expand Aⱼ (K Aₙ) into Aⱼ₋₁ (Aⱼ₋₁³ (K Aₙ) (K² Aₙ)). Inside strict contexts this reveals Aⱼ₋₁ (K Aₙ). Repeat down to j = 2. At that point

    U (K Aₙ) → T (T³ (K Aₙ) (K² Aₙ))
              →* T (T (T Aₙ₊₁) (K² Aₙ)).

The last step uses the shortcut T (K Aₙ) →* F Aₙ = Aₙ₊₁. So Xₙ reduces to a composition of strict contexts around Xₙ₊₁.

To account for internal shortcuts, on a head-normalizing term any beta reduction weakly decreases the number of remaining head steps. Prove this for parallel beta reduction by induction on that number. At a variable head there is nothing to show. Otherwise a parallel step either contracts the head redex or leaves it in place. In the latter case perform the residual head step. In both cases the result is a parallel reduct of the original head contractum by substitution compatibility, so the induction applies. Starting with X₀, make the displayed reductions, then spend at least one head step exposing X₁ with any surrounding binders and pending arguments. Repeat for X₂ and so on. This would decrease a finite head length indefinitely. Hence there is no head normal form, although the original term does reach weak head normal form. The script checks the operator and source shape for this hand argument.
