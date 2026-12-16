# Replacing a stack with a deeper stack

*16 December 2026 · Lambweh note 4*

The last 39-bit divergence proof needs a decreasing measure **inside** a computation that never ends. Each finite subcomputation consumes a stack. The next round constructs a larger one.

    010001101000011001100000010111101000110

We use call-by-name weak-head evaluation. Write C(z) = λu.z and

    H(x) = λz. x z C(z)
    G(x) = λy. H(x)
    F    = λx. x (x G(x))
    D    = λx. x x

In G(x), y is unused. The input D F reaches F F in one step.

## The finite calculation

Define T₀ = F and Tₙ₊₁ = H(Tₙ). Repeated application of the defining equation for H gives

    Tₘ z →ᵐ F z C(z) … C(z)       with m trailing copies.

Fix m ≥ 1. Put B₀ = G(Tₘ₋₁) and Bⱼ₊₁ = C(Bⱼ). The central lemma is

    Tₘ Bⱼ →* Tₘ        for 1 ≤ j ≤ m.

This is a head reduction ending at the original lambda. To prove it, expose F Bⱼ with m copies of Bⱼ₊₁ pending. F Bⱼ reaches Bⱼ₋₁ in two steps, since the constant function Bⱼ discards its argument. The next j−1 arguments expose B₀. One more argument is discarded by B₀, leaving Tₘ with m−j copies of Bⱼ₊₁ pending.

For j = m there are no copies left. For smaller j the claim for j+1 lets us remove each copy in turn. This is descending induction on j. The stack can grow temporarily, but the distance m−j decreases at every recursive call.

The exact cost of the lemma satisfies

    Pₘ(j) = m + j + 2 + (m−j) Pₘ(j+1)

where the last term is absent at j = m. The factor m−j is real call-by-name work. No copy receives credit for earlier copies having been evaluated.

## The infinite calculation

Take m = n+1. Tₙ G(Tₙ) reduces in n steps to F G(Tₙ) with n copies of B₁ pending. Two more steps expose Tₙ₊₁, since G ignores its first argument. The lemma removes the n copies, giving

    Tₙ G(Tₙ) →* Tₙ₊₁
    Q(n) = n + 2 + n Pₙ₊₁(1).

The first costs are 2, 14, 76, 440, 2,870, 21,202 and 176,144. These are costs of the auxiliary calculation only.

Now suppose F Tₙ has a finite head cost. Spend one genuine head step to get Tₙ (Tₙ G(Tₙ)). After n more head steps the forced prefix is F (Tₙ G(Tₙ)). Drop trailing arguments and reduce the inner argument by the finite calculation. We obtain F Tₙ₊₁ with strictly smaller remaining head cost. Repetition contradicts well-foundedness of the natural numbers. Thus F T₀ diverges.

Two facts justify this proof step. Dropping trailing arguments cannot increase finite head cost, since the prefix must first produce a lambda. Internal beta contraction cannot increase it either. To see the latter, induct on finite head cost for a parallel beta step. A lambda stays a lambda. For an application, contracting the head redex in parallel produces a parallel reduct of the original head successor. If it is left intact, one head step reaches such a reduct. Both statements follow by pushing parallel substitution through the body. Apply induction to the successor. A finite series of ordinary contractions is a sequence of such parallel steps. In particular Q(n) is not claimed to be the time between literal repeats in the original trace.

## The automatic rule

[The implementation](../layers.py) searches for a forced starting point F F along a bounded head trace. It derives four contexts using fresh opaque atoms x, y, z and checks the following identities without inspecting those atoms.

    F x    →+ x (x G(x))
    G(x) y →+ H(x)
    H(x) z →+ x z C(z) … C(z)       r identical copies, r ≥ 1
    C(z) y →+ z
    F C(z) →+ z

The third line allows a general width r. G(x) y must eliminate y and C(z) can depend only on z. Since all paths are symbolic, substituting any closed terms for the atoms preserves them. Replace m by r m in the number of pending arguments and the range of j, and n by r n in the number of copies to remove. The same induction proves the general rule.

Run `python3 resolve.py --term 010001101000011001100000010111101000110`. The resulting witness gives the five local reduction lengths, the initial prefix length and the width. [The tests](../test_blc.py) compare the predicted finite costs to actual contractions on small inputs.
