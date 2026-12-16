# A beta-only route for the two iteration proofs

*Lambweh note 32 · Full beta normalization*

Two of the four positive answers that Lambweh can offer the [Limb census](33-comparison.md) used eta contraction in [note 23](23-iteration.md). Limb works with pure beta reduction. Both proofs transfer by finding a simply typed reduct, without an eta step or any assumption about normal-form size.

    0100010110101000000111001110000101111011010
    0100011010000110011000000111001110000111010

**Claim.** Write L = λf x.f (f (λz.f x z)) and M = λf x.f (f (λz.x z)). Every binary application tree of L and M has a full beta-normal form.

Put τ₀ = o → o for a base type o and τᵢ₊₁ = τᵢ → τᵢ. For every i ≥ 2, each leaf has type τᵢ. Give x the arrow type τᵢ₋₂ and f the endofunction type τᵢ₋₁. The expression under the inner lambda uses z at the domain of x. Both inner lambdas therefore have the same type as x. Two applications of f preserve that type, as required.

If two subtrees admit every such type, give the left subtree type τᵢ₊₁ and the right subtree type τᵢ. Their application has type τᵢ. This induction assigns types separately to syntactically repeated copies. By strong normalization of simply typed lambda calculus, every such tree normalizes.

The first program reduces to L L L. The second reaches G G where G = λx.x (x M). It then reduces as follows.

    G G → G (G M) → (G M) ((G M) M)

Each G M contracts to M (M M), giving a pure M tree. Both original programs thus have normal forms by a finite prefix followed by the theorem. The conclusion concerns existence of a beta normal form. It supplies neither an exact size nor strong normalization of every program that can reach a typable reduct.

## An automatic version

[beta_types.py](../beta_types.py) tries simple type inference before and after a bounded number of bottom-up beta passes. Each binder introduces a fresh type variable, used consistently at all its occurrences. Application equates the operator type with an arrow from its operand type to a fresh result type. Unification rejects circular types. Remaining type variables can all be instantiated with a base type. The procedure accepts many other terms besides trees of L and M.

On the two programs it succeeds after one and two passes respectively. These counts denote passes, not individual contractions. The second pass can contract both G M and the surrounding application in one traversal. A failed search is inconclusive.

    python3 verify_joint43.py
    python3 -m unittest test_coordination.Coordination.test_beta_only

The handoff checker replays the original positive proofs and also requires the beta-only proofs for these two inputs.
