# Three trailing arguments are necessary and sufficient for one proof of #356

*Lambweh note 15 · 16 December 2026 · Proof difficulty*

The last pilot holdout in [note 13](13-descent.md) was

    010001101000011000000111100111001111000110

It returns a lambda in four weak-head call-by-name steps and has no full beta-normal form. Its earlier proof quantified over argument lists of every length. Here we fix the number of trailing arguments in the induction hypothesis and ask how small that number can be.

**Result.** For the specific implications Pₙ and successor below, the induction closes exactly when n ≥ 3. At n = 2 it fails even if we also assume the cases n = 0 and n = 1. This gives a minimum for one proof method. Other invariants could still give shorter proofs.

## The measure that makes missing arguments free

Write L(t) for the number of lambda nodes in the full, unshared beta-normal form of t, defined only when that form exists. This is a proof measure. BBλ still scores the entire binary length.

**Padding lemma.** If t normalizes and z is a fresh variable, then t z normalizes and L(t z) ≤ L(t).

Reduce t to its normal form. If the head is a variable, appending z adds one application and one variable, leaving the lambda count unchanged. If the result is λx.u, substituting a fresh variable for x in the normal body u creates no redex and removes one lambda from the total. Repeat with distinct fresh variables to append any finite number. ∎

Counting all syntax nodes would charge two nodes in the first case. Counting only lambdas lets us infer obligations for short lists from one fixed length.

## The invariant

Let K x stand for λu.x with u fresh. Write T(x) for the two-binder template λy z.x (y (x (K z))). Let F = λx.x T(x). The input is (λx.x x) F. We use ordinary beta contractions, including beneath binders. In particular F (K x) reduces to x.

For a nonnegative integer n, say that **Pₙ(X)** holds if for all terms a, b₁, …, bₙ, possibly open, normalization of

    X a b₁ … bₙ

implies normalization of F a and every bᵢ, each with lambda count at most that of the displayed term. Application associates to the left. The padding lemma gives Pₘ(X) for every m ≤ n by appending n−m fresh variables to the shorter application.

For an arbitrary parameter r define the successor Y of X by

    D = T(X)      Q = T(D)      W = X (K r)      Y = Q W.

The question is whether Pₙ(X) always implies Pₙ(Y).

## Why three suffice

Take n ≥ 3. Given n trailing arguments, write c for the first and B for the remaining list of n−1 arguments. The beta reductions are

    Y a c B →* X M B
    p = D (K a)       q = X (K c)       M = W p q.

Assume the first term normalizes. Apply Pₙ₋₁(X) to the second. It accounts for every argument in B and requires F M. Now

    F M → X (K r) p q T(M).

This is the sole step that requires **three** trailing arguments after the first operand of X. P₃(X) gives p and q. As p reduces to λv.X a with v fresh, P₀(X) gives F a. As q = X (K c), another use of P₀(X) gives F (K c), which reduces to c. All the lambda counts are bounded by that of the initial application, by confluence, the implications just invoked and removal of a binder in p. Thus Pₙ(Y) holds.

## Why this proves divergence

Let H = T(F). With a fresh rigid variable z, set X₀ = T(H) z. The four head steps of the input end at

    λz.F (T(H) (F (K z))).

Two internal contractions reduce F (K z) to z. A normal form would therefore require F X₀ to normalize. For arbitrary u and v,

    X₀ u v →* F (z (K (F u)) v).

Expanding F exposes the rigid head z with K (F u) and v among its operands. Any further operands remain on this spine. All are required for normalization, so P₃(X₀) holds.

Suppose P₃(X) and that F X normalizes. Use D,Q as before and take r fresh. We have

    F X → X D
    F D → D Q → λr.X (Q (X (K r))).

The first line and P₀(X) give L(F D) ≤ L(F X). The second line exhibits one **unapplied binder** over X Y. P₀(X) now gives

    L(F Y) ≤ L(X Y) = L(F D) − 1 < L(F X).

We proved that Y again satisfies P₃. Iteration would give an infinite descent of nonnegative integers. Only the exposed lambda needs to pay for strict progress.

## A counterexample at every smaller width

Let I = λx.x and let E = K⁷ I discard seven arguments. Define the closed term

    R = λa u v d.d E (F a) u v.

R satisfies P₂. After three operands the last binder is still present. Its rigid body visibly requires F a, u and v, with room to spare in the lambda count. Padding gives P₀ and P₁ as well.

Use X = R in the successor construction, with r fresh. For **any** p, q let M = R (K r) p q and write h = F (K r). Then M d reduces in four steps to d E h p q. The fourth operand changes everything.

    F M → M T(M)
        →⁴ T(M) E h p q
        →² M (E (M (K h))) p q
        →⁴ E (M (K h)) E h p q p q
        →⁷ I.

In 18 head contractions both p and q disappear without being evaluated. In particular this works with p = D (K a) and q = R (K c). For the resulting successor Y, reducing beneath the binder over c gives

    Y a →* λc.R M →* λc u v d.d E I u v.

This normal form exists for every a, even Ω = (λx.x x) (λx.x x). Yet F Ω exposes Ω at its head and diverges. Hence P₀(Y) fails, and by padding so do P₁(Y) and P₂(Y). The example separates the universal closure rule even though R need never occur in the original computation.

## Reproduction and scope

Run `python3 -m unittest test_width356`. [The tests](../test_width356.py) check the finite reductions with opaque parameters, including the 18-step erasure and the three failures at Ω. The padding lemma, arbitrary-length induction and minimality argument above are mathematical proofs. We ran the tests on goblin. The bound concerns this particular parameterized implication, not all possible proofs of #356.
