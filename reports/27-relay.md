# When a forced subproblem returns the identity

*Lambweh note 27 · Weak-head call-by-name*

Eight of the final 35 weak-head goals are covered by [relay.py](../relay.py). All start at a prefix F F. Put I = λx.x, K y = λu.y for fresh u, T₀ = F and Tᵢ₊₁ = B(Tᵢ). We use the cost convention of [note 4](04-replacing-a-stack.md). A forced subcall of a halting computation has finite head cost at most the original cost. A paid head step before a forced subcall makes the inequality strict. An expression is strict here if its application forces the operand.

## Two thresholds

Compare the two placements of I below.

    even    F x →⁺ x B(x) I        B(x) y →⁺ x (x (K y) y)
    odd     F x →⁺ x B(x)          B(x) y →⁺ x (x (K y) y) I.

Let a be 0 for even and 1 for odd. Set M₀ = 2−a and Mᵢ₊₁ = 2Mᵢ+a. Thus Mᵢ is 2^(i+1) or 2^(i+1)−1. Write [I]ᵃ for the optional suffix.

**Threshold lemma.** For j ≥ Mᵢ, Tᵢ (Kʲ z) reduces to K^(j−Mᵢ) z. Below the threshold it forces z. This is immediate for F. For the successor put M = Mᵢ and expand to

    Tᵢ (Tᵢ (Kʲ⁺¹ z) (Kʲ z)) [I]ᵃ.

For j ≥ M the inner calculation leaves K^(j−M) z as the operand of the outer Tᵢ. Apply the smaller lemma and account for the final a arguments. At j = M−1 the operand becomes z (Kʲ z). For j < M−1 use strictness of the outer Tᵢ, then force z from the inner Tᵢ. This establishes all cases, including strictness at j = 0.

**Identity lemma.** For i ≥ 1 and j < Mᵢ, Tᵢ (Kʲ I) reduces to I. This also holds at i = 0 in the even case. Indeed in that case F I and F (K I) both reduce to I. In the odd case F I = B(I) up to beta and B(I) z reduces to z I. The three cases at i = 1 reduce respectively to F (I I) I, F (I (K I)) I and F (K I) I, all giving I. For the induction use the same expansion. Below M−1 the inner Tᵢ gives I, which passes Kʲ I back to the outer Tᵢ. At M−1 it gives I by the threshold lemma, with the same effect. At and above M the remaining exponent j−M is either below M or, in the odd case at the very top, equal to M. Both give I, and a final I leaves it unchanged.

**Main descent.** Consider all calls Tᵢ (Kʲ Tₘ) for m ≥ 1, 0 ≤ i ≤ m and 0 ≤ j < Mᵢ. We claim that if one halts, then j > 0 and the call beta-reduces to I. Induct on finite remaining head cost across this whole set.

* For i = 0, j = 0 the paid step forces Tₘ Tₘ₊₁, contradicting the smaller claim at exponent zero. The other possibility is the even law at j = 1, giving Tₘ I and hence I.
* At level i+1, j ≥ M, use the expansion to reach Tᵢ (K^(j−M) Tₘ) [I]ᵃ. If j−M < M use the smaller claim. If equal, the suffix is present and we get Tₘ I. In both cases j is positive and the result reduces to I.
* For j < M−1 the inner Tᵢ (Kʲ⁺¹ Tₘ) is forced. The smaller claim says it reduces to I. At j = M−1 the whole operand becomes Tₘ (Kʲ Tₘ). The restriction i+1 ≤ m gives j < Mₘ, so the smaller claim applies. Hence at the boundary the whole operand reduces to I, with j positive. The outer Tᵢ I then gives I, using the additional I in the odd law when i = 0.
* In the strict lower case j < M−1 the identity returned by the inner call leaves Tᵢ (Kʲ Tₘ) [I]ᵃ. Apply the smaller claim again, giving both conclusions.

All comparisons use the paid successor step before any internal reductions. Finally F F forces F T₁, impossible at exponent zero. The useful strengthening is that a terminating intermediate call must return a particular value. Strictness alone would lose the rest of the computation.

## Three ways to forward a call

The following three variants all make every Tᵢ strict. The key is how far Tᵢ (K y) exposes y.

    left     F x →⁺ x B(x) I     B(x) y →⁺ x (K y) (x y)
    right    F x →⁺ x B(x)       B(x) y →⁺ x (K y) (x y) I
    inside   F x →⁺ x B(x)       B(x) y →⁺ x (K y) (x y I).

For **inside**, Tᵢ (K y) reduces to y by induction, since K y discards the last operand. Thus Tᵢ₊₁ y reduces to y (Tᵢ y I). For y = Tₘ, strictness of y forces Tᵢ y.

For **left**, Tᵢ (K² y) reduces to y by induction. Consequently Tᵢ₊₁ (K y) reduces to y (Tᵢ (K y)), starting at F (K y) →* y I. This gives strictness of Tᵢ₊₁ by exposing y at the head of Tᵢ (K y) (Tᵢ y). Also Tᵢ I →* I by induction starting with F I →* I. Whenever y I →* I we have Tᵢ (K y) →* I at every i. Hence Tᵢ₊₁ Tₘ forces Tᵢ Tₘ.

For **right**, Tᵢ (Kʲ y) reduces to K^(j−i−1) y for j ≥ i+1 by counting the two suffix arguments at each successor. Below that threshold it forces y, by expanding Tᵢ₊₁ (Kʲ y) to

    Tᵢ (Kʲ⁺¹ y) (Tᵢ (Kʲ y)) I.

If y I →* I, the result for 1 ≤ j ≤ i is I. For j = i+1 at the successor the operator reduces to K y and for j = i it reduces to y, with the argument then reducing to I when i ≥ 1. Smaller positive j use the identity twice. This induction starts with T₁ (K y) →* y I. Also T₁ I →* F I I →* I and hence Tᵢ I →* I for i ≥ 1. For m ≥ 1, Tᵢ₊₁ Tₘ now forces Tᵢ Tₘ. At i = 0 the operator F (K Tₘ) gives Tₘ itself, which is strict.

In each variant we can therefore descend to F Tₘ, which forces Tₘ Tₘ₊₁. Starting from F F gives an infinite descent of any proposed finite cost.

## A two-level jump

    F x →⁺ x B(x)       B(x) y →⁺ y I (x (x (K y))).

All levels are strict. For i ≥ 1, Tᵢ (K² y) reduces to y by discarding both arguments. Hence T₁ (K y) →* y y and Tᵢ₊₁ (K y) →* y (Tᵢ y) for i ≥ 1. Write P = B(I). Then P z →* z I (K z), so P is strict and P I →* K I. Every Tᵢ I reduces to P or I. At levels zero and one the answer is P. In the successor formula Tᵢ₊₁ I →* Tᵢ (Tᵢ (K I)), the inner term gives I at i = 1 and Tᵢ₋₁ I for i ≥ 2. Use induction and Tᵢ P →* I for i ≥ 1.

Take Tᵢ Tₘ with 0 ≤ i ≤ m, allowing only odd i or zero when m is even. For positive i, Tₘ I is strict, so the call forces Tᵢ₋₁ (K Tₘ). At i = 1 use the **outer** T₀ as well to obtain F Tₘ since F (K Tₘ) reduces to Tₘ. At i = 2 we force Tₘ Tₘ, permitted because m is odd. For i ≥ 3 we force Tᵢ₋₂ Tₘ. At zero the next pair is (m,m+1). Each comparison spends a head step. Start at (0,0).

## Cancellation and restoration

Suppose B(x) y →⁺ x (x C(y)), F x →⁺ x B(x) with an optional side argument. If the prover finds F C(y) →⁺ y, then Tᵢ C(y) →* y by two uses of the smaller identity. Thus Tᵢ₊₁ y reduces to Tᵢ y and the same descent works.

For the last variant omit the side argument. Require C(y) z →⁺ y E(z) and T₁ C(E(z)) →⁺ z. Put U = T₂. Then U E(z) →* T₁ z. F F reaches T₁ U and then F (F C(U)), forcing U E(B(C(U))). The invariant is a forced

    U E(B(V))     with V y →* T₁ y for arbitrary y.

Initially V = C(U). Also B(V) y →* V (V C(y)) →* T₁ (T₁ C(y)). This last expression is the unfolding of U y. In particular B(V) E(z) reduces to T₁ z, just as U E(z) does. Each round goes from T₁ B(V) to F (F C(B(V))), forcing B(V) E(B(C(B(V)))) and hence T₁ B(V′) with V′ = C(B(V)). The new V′ has the required action. Use the round starting at T₁ B(V) to count the paid step explicitly.

## Checking the laws

    python3 advance43.py new-proofs
    python3 -m unittest test_43.Frontier.test_frontier

The program checks the symbolic head equations, including the cancellation and restoration tests, with bounded traces. The inductions above are the justification for the schemas. Failure to recognize a schema leaves the input undecided.
