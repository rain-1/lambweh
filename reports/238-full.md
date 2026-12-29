# Three ladders of growing wrappers

*Lambweh note 238 · [Checker and recognizer](../full238.py) · [Input panel](../results/round219/remaining47_237.csv)*

**Rows 220, 221 and 339 reach weak head but have no full β-normal form.** Each creates a new wrapper around one or both of its operands on each return. The small arithmetic hidden in the wrappers is enough to track this indefinitely.

    220  01000110001100000010101110100001100110001110110
    221  01000110001100000011001011101100001011000101110
    339  01000110100001011000000111001011110101100000110

Use β alone under arbitrary contexts. Let K(t) be the constant abstraction returning t, I the identity and L = λx y.x. Juxtaposition associates left. Subscripts on constructors below count iterations. If an expression has a finite β-normal form, every reduct shares that form. In particular any exposed rigid head forces the normal forms of its arguments to occur as proper subtrees. The same holds for the body of an exposed lambda. All our descents use these two positions.

## 220. Flip and discard

    H(x) = λz.z (z K(x))
    A    = λx y.x y H(y) x
    Xₙ   = Hⁿ(K(A))
    Zₙ   = Hⁿ(b)

The source reduces to A K(A). Under its binder use fresh b. We have

    A K(A) b →* A Z₁ X₀.

Indeed the first contraction pair produces K(A) b H(b) K(A). The key cancellation is H(x) H(y) →* H(y) x, since H(y) K(x) →* x. Thus Zₙ₊₁ Xₙ reduces to Xₙ Zₙ for n positive, and Xₙ Zₙ reduces to Zₙ Xₙ₋₁. The base Z₁ X₀ reduces to A. This gives

    A Zₙ₊₁ Xₙ →* A Xₙ₊₁ Zₙ₊₁ →* A Zₙ₊₂ Xₙ₊₁.

Each arrow starts with a forced head contraction, and subsequent compatible reductions cannot increase a putative finite head cost by the [residual lemma](212a-reverse.md#why-this-grammar-proves-divergence). Hence the body on b cannot reach weak head. A normal form for the original term would give one after applying it to b, since substitution of a fresh variable preserves normality.

## 221. Flip both operands

    D(x) = λz.z I x
    B    = λx y.y (x x D(x))
    Vₙ   = Dⁿ(K(B))

Now D(x) D(y) →* D(y) I x →* y x. Therefore Vₙ Vₙ reduces to B for every n, starting at K(B) K(B). The source contracts to B V₀ and each B Vₙ reduces to

    λy.y (B Vₙ₊₁).

This gives an infinite branch of successively smaller required normal forms.

## 339. Decrement by two, then change parity

    J(x) = λy z.y (x z y)
    F    = λx.x J(x) L
    Xᵢ   = Jⁱ(F)

Here the source contracts to F F. Put Rⱼ = F Xⱼ L. The following calculations use j ≥ 2.

    Xᵢ Xⱼ L →* K(Xᵢ₋₂ Xⱼ L)           i ≥ 2
    X₁ Xⱼ L →* Xⱼ Xⱼ
    Rⱼ      →* Xⱼ₋₂ Xⱼ₊₁ L

For the first line Xᵢ Xⱼ L reduces to Xⱼ (Xᵢ₋₁ L Xⱼ), and the argument becomes K(Xᵢ₋₂ Xⱼ L). Every positive Xⱼ maps K(t) to K(t) by reducing under its remaining binder. At i=1 the argument is F L Xⱼ. Since F L reduces to J(L), this gives λv.Xⱼ v which reduces to a copy of the abstraction Xⱼ by β. For the third line expand F, apply the first identity to Xⱼ Xⱼ₊₁ L, then discharge the last L.

Consequently for even j ≥ 2, Rⱼ reduces to Xⱼ₊₂ Xⱼ₊₂ under some constant wrappers. First reduce the index j−2 to zero in steps of two, reaching Rⱼ₊₁. The next index j−1 is odd and counts down to one instead. Also F F →* X₁ X₂ L L →* X₂ X₂ L →* K(R₂), giving the starting pair X₄ X₄.

To close the induction take fresh rigid b. For i ≥ 2,

    Xᵢ Xⱼ b →* Xⱼ (b (Xᵢ₋₂ Xⱼ b)).

The expression on the right reduces to a lambda whose body has head b and first operand Xᵢ₋₂ Xⱼ b, by the definition of J. Starting at Xⱼ Xⱼ on even j, open the first binder with b and repeat this descent to F Xⱼ b. Opening this binder just renames the parameter of the abstraction exposed by Xⱼ Xⱼ. Finally

    F Xⱼ b →* Xⱼ Xⱼ₊₁ L b →* Xⱼ₋₂ Xⱼ₊₁ L.

This last expression is the same one reached in the third line of the table, so its countdown ends at the next even diagonal Xⱼ₊₂ Xⱼ₊₂ under constant wrappers. At least one rigid descent occurred. A finite normal form would therefore contain an infinite sequence of strictly smaller subtrees, which is impossible.

## Reproduction

Run `python3 -B full238.py`. The finite checks exercise both cancellation identities on open terms, initial diagonals, small countdown instances and the source openings. The proofs for all indices are handwritten. The bounded recognizer accepts these families after opening initial binders and taking head steps. The additional hits at 49 bits are the three padded copies, filtered rows 238, 239 and 334.
