# When the next call always has enough arguments

*Lambweh note 18 · 16 December 2026 · Weak-head call-by-name*

Two of the 43-bit weak-head holdouts were

    0100010110101000011000000111100101111011010
    0100011001101000011000000111100101111011010

Let F x → x B(x), with B(x) y z →² x (x y z). The inputs reach F F F and F (F F) respectively. The latter reaches F F with B(F F) in the last position. That last argument can be anything. **F F halts, yet F F a diverges for every a.**

## The counting argument

Write X₀ = F and Xᵢ₊₁ = B(Xᵢ). Suppose Xᵢ gets an operand y and m further arguments. If m ≥ i, head steps expose y with B(y) as its first argument and **m + 2ⁱ arguments in total**. Stop the trace immediately upon exposing y, whatever y may be.

For i = 0 use the law of F. For the next layer consume y and one spare z to get Xᵢ (Xᵢ y z), with m−1 trailing arguments. By induction the outer call exposes Xᵢ y z with m−1+2ⁱ more arguments. The inner call has z plus those new arguments. It exposes y with m+2ⁱ⁺¹ in total, led by B(y).

Start with F F and one spare argument. Two F steps give X₁ X₂ with one spare. From Xᵢ Xᵢ₊₁ with m ≥ i spares for i ≥ 1, the calculation reaches Xᵢ₊₁ Xᵢ₊₂ with m + 2ⁱ − 1 spares, enough for the next round. Each round takes positive head steps. By contrast, F F by itself reaches X₁ X₂ with no spare and stops after exposing a lambda.

## Compiling the argument from a trace

[The search](../gain.py) infers the following data on opaque symbols. F x must reach x B(x) S by positive head steps. Put g₀ = 1 + |S|. For some r ≥ 0, B(x) supplied with y and r other symbols must expose a nest of k ≥ 1 calls of x. Starting with Uₖ₊₁ = y, the target is U₁ where

    Uⱼ = x Uⱼ₊₁ Sⱼ           sⱼ = |Sⱼ|.

The side lists may contain arbitrary expressions in the symbols, including repeats. The checker follows the first operand of each call, collecting the side lengths. It infers

    gᵢ₊₁ = k gᵢ + Σⱼ sⱼ − r
    d = max(0, r − s₁).

The rule accepts if g₁ ≥ max(g₀, 1 + d) and the original F F has m spares satisfying m + g₀ − 1 ≥ r. The latter bound is conservative. Both initial F steps can add spares.

**Proof.** The gain sequence is nondecreasing since k ≥ 1 and g₁ ≥ g₀. Set R₀ = 0 and Rᵢ = r + (i−1)d for i ≥ 1. With m ≥ Rᵢ spares, Xᵢ y exposes y with B(y) first and m+gᵢ arguments in total. At zero this is the outer trace. At the successor m ≥ r pays for the r extra parameters, leaving m−r+s₁ spares for the first nested call, at least Rᵢ. Each successive call inherits every argument produced by its predecessor and adds its own side list, so the reserve never falls below Rᵢ. The innermost call exposes y with exactly the stated total by summation. This proves the claim.

The entry condition supplies R₁ after the two F steps. Every later round on Xᵢ Xᵢ₊₁ adds gᵢ−1 ≥ d spares, covering the increase from Rᵢ to Rᵢ₊₁. Thus the program diverges. The induction uses only symbolic head traces and integer inequalities.

In full mode a missing initial reserve can be supplied by applying the term to fresh variables. If a normal form existed, padding would preserve normalizability by [note 15](15-width.md). The resulting head divergence contradicts this. The weak-head rule forbids that padding.

## Reproduction and scope

    python3 survey.py head --term 0100010110101000011000000111100101111011010
    python3 -m unittest test_survey.Search.test_gain

The returned side lengths are [0,1], giving k = 2, r = 1, d = 1, g₀ = 1, g₁ = 2. The tests also generate longer nests with several spare arguments and check their halting neighbours. The implementation tries r through five and bounded prefix traces. The theorem has no such bound. It gives no decision for a nest whose innermost call passes control to a different operand. Those permutations are a natural next test.
