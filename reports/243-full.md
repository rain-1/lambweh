# Erasure that protects the next call

*Lambweh note 243 · [Equation checker](../full243.py) · [Panel](../results/round219/remaining47_242.csv)*

**Rows 322 and 338 reach weak head but have no full normal form.** Each begins with an application of λx.x x to an operator taking one input. In both, a constant function that would defeat a naive search for infinite reductions instead makes it possible to prove which recursive call survives.

    322  01000110100001011000000000011100101111101101010
    338  01000110100001011000000111000000111001111011010

Use full β-reduction without η. Write K(t) for an abstraction ignoring its fresh binder and returning t. All powers denote iteration. We may choose compatible β-reductions by confluence. Under a binder we use its fresh variable as a rigid name. A normal form must include the normal forms of each operand of a rigid head and of every lambda body as proper subtrees.

## 322. Two countdowns

    B x = K(M(x))         M(x) z w = z (x z w)
    Q x = x B x
    Tᵢ = Mⁱ(Q)           Lᵢ = Tᵢ Tᵢ₊₁

The source reduces to Q Q. Directly Q B = B B B reduces to M(B), so Q B x reduces to K(x M(x)). In particular Q Q reduces to K(Q T₁). Two general identities follow by induction on i, the second from the first.

    Tᵢ x y →* xⁱ (Q x y)
    Q Tᵢ   →* Bⁱ (K(Lᵢ))

Thus the initial question requires L₁ to normalize. We show Lᵢ requires Lᵢ₊₁ for every i ≥ 1.

Fix i. Put k = i+1, L = Lᵢ₊₁, Dⱼ = M(Bʲ(K(L))) for j ≥ 0, and D₋₁ = L. Then

    Dⱼ x y →* x (Dⱼ₋₁ y)                 j ≥ 0
    Dⱼᵏ x y →* x (Dⱼ₋₁ᵏ y)               j ≥ 0

because B discards the first operand after its parameter and the base K(L) does the same. Also Q Dᵢ t = Dᵢ B Dᵢ t reduces to M(Dᵢ₋₁ Dᵢ) independently of t. This gives

    Lᵢ w      →* Tₖⁱ (Q Tₖ w) →* Tₖⁱ Dᵢ
    Tₖ Dᵢ t   →* Dᵢᵏ (M(Dᵢ₋₁ Dᵢ)) = X.

The latter defines X. Since M(a) K(u) reduces to K(u), Tₖ fixes any constant. So Tₖⁱ Dᵢ reduces to K(X) and Lᵢ reduces to K²(X). All identities on fresh variables here are reductions under actual binders.

Open X on fresh z and w. With A = Dᵢ₋₁ᵏ z we get

    X z w →* A (Dᵢ₋₁ Dᵢ A w)
          →* z (Dᵢ₋₂ᵏ (Dᵢ₋₁ Dᵢ A w)).

At i=1 the required argument starts with Lᵏ. Its outermost L reduces to K²(X') by the same calculation at the next index. It consumes one operand, leaving K(X'), so normalization would require X' to normalize.

At i ≥ 2 the input to Dᵢ₋₂ᵏ reduces to a rigid head:

    Dᵢ₋₁ Dᵢ A w →* Dᵢ (Dᵢ₋₂ A) w
                  →* Dᵢ₋₂ A (Dᵢ₋₁ w)
                  →* A (Dᵢ₋₃ (Dᵢ₋₁ w)) →* z (…).

Whenever r has rigid head, Dⱼᵏ r for j ≥ 0 exposes a fresh binder v with body r (Dⱼ₋₁ᵏ v). This gives a second countdown ending at Lᵏ applied to a fresh variable. As before we get K(X'). Hence for every i the normal form of X would contain a strictly smaller normal form for the X at i+1, an impossibility.

## 338. Chains with two weights

    C x y = x J(y)           J(x) y = K(y (x y))
    R x = x C x
    Nₚ(x) = C Jᵖ(x)          E = N₂(C (C (C C)))

Thus with T = C (C C) we have E = N₂(C T).

For p ≥ 1, Jᵖ(x) J(y) reduces to Kᵖ(J(y) (x J(y))). Indeed J(y) K(t) reduces to K(t), so every further J adds one K. Write

    Hᵢ(x) = Jⁱ(x) Nᵢ₊₃(x).

Since (C T) J(x) reduces to N₄(x), we get E x →* K²(H₁(x)). A chain starts at E and is extended by any Nₚ with p ≥ 1. Give it length n starting at 1 and weight s starting at 2, adding 1 and p respectively per extension. For every chain x,

    x u →* Kˢ(Hₙ(u)).

For the step, Nₚ(x) u reduces to Kᵖ(J(u) (x J(u))). The argument x J(u) reduces to a constant by induction, so the surrounding J(u) disappears. Finally Hₙ(J(u)) = Hₙ₊₁(u).

Now fix i ≥ 1 and let m = i+3 and Zⱼ = Jʲ(x) Nₘ(x). Thus Hᵢ(x) = Zᵢ. For j positive,

    Zⱼ →* K(Jᵐ(x) J(Zⱼ₋₁))
       →* Kᵐ⁺²(x J(Zⱼ₋₁) Zⱼ₋₁)
       →* Kᵐ⁺¹⁺ˢ(Hₙ₊₁(Zⱼ₋₁)).

The first two arrows work for any x, including a constant. In particular Hᵣ(Kᵈ(t)) reduces to t under r+3+d constant binders for d ≥ 2 and r ≥ 1. Every Zⱼ can expose at least two constants, including Z₀ = x Nₘ(x). Consequently Hₙ₊₁(Zⱼ₋₁) preserves the full question of Zⱼ₋₁. Count down to Z₀, which gives Hₙ(Nₘ(x)) under s binders. This is a new instance with a longer chain and positive first index. A normal form would have to contain successively smaller subtrees forever.

To enter the chain put V = C J(R). Using R J(t) →* C (t C), direct reduction gives

    R R →* K(J(R) V) →* K²(V (R V))
    R V →* J(C) (R J(C)) →* K(T (C T)) →* K(E)
    V K(E) →* K²(E J(E)) →* K⁴(H₂(E)).

Thus the initial call reaches K⁶(H₂(E)), as required.

## Replay and a distinct open case

Run `python3 -B full243.py`. The finite checks exercise the opening reductions and small instances of the induction laws. The recognizer works after head steps and opening initial binders. The inductions are handwritten. The other matches are filtered 49-bit copies 323 and 333.

The checker also records a reduction of **row 306**, without giving it a verdict. Let H(a) x y = a (x y), F x = H(x) (x K(H(x))) and A, B, C be the first three iterates of H on F. Then F F reduces to K(F A), F A to K(A (F B)), and F B to K(B (A C)). Since A (F B) z reduces to F ((F B) z), the result is K³(F (B (A C))). Here B (A C) x y reduces to F (F (C x) y). Iterating H delays the first application by one argument each time. It does not iterate F on a single input.
