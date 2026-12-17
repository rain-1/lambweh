# Twelve stack transitions, more than 2^(2^513) head steps

*Lambweh note 46 · Exact weak-head time and full normalization at 44 bits*

The eleventh [original holdout](../results/frontier44.csv) is
`01000110100001100110000001100001011110101110`. It **halts** at weak head and has a full beta-normal form. Define

    N = 1 + 2^513,     M = 1 + 2^N,     K = 2^M.

The exact call-by-name cost from the bits is **1587 + 3·2^513 + 3·2^N** beta contractions. The full beta-normal form has **(K+17)·2^(K−1) + 12** BLC bits. We can check the result with seven ordinary head steps followed by twelve operations on a short stack.

## Two forms of self-application

Let R and P be syntactic constructors. Their use in the following equations introduces no beta steps.

    R(t) = λw.t w t             P(t) = λw.w t
    D    = λy z.z R(y)          F    = λx.x (x D)

The input is (λx.x x) F. Consider all stacks of letters from two indexed families

    Aᵢ = Rⁱ(D)                  Bᵢ = Rⁱ(D D).

Stack notation lists the head and then its operands in application order. D D is stored uncontracted, a detail that matters for step counts.

**Lemma.** Aᵢ x reaches P(R^(2^i)(x)) in exactly cᵢ = 3·2^i − 2 head steps for every x. At zero D x needs one step. At the successor, the first contraction gives Aᵢ x Aᵢ. By induction this takes cᵢ steps to P(R^(2^i)(x)) Aᵢ. One more contraction applies Aᵢ to that growing operand. A second use of the induction adds another 2^i copies of R, so cᵢ₊₁ = 2cᵢ + 2. Each displayed step is at the head and no operand was simplified.

In the other family Bᵢ x reaches x A₁ B₀ … Bᵢ₋₁ in i+2 head steps. Each outer R supplies the previous iterate at the end of the stack. Finally D D x needs two steps to give x R(D).

## Stack rules

For either letter family X, and with any trailing stack, the lemmas give

    Aᵢ Xⱼ z …   →   z X_(j+2^i) …        cost 3·2^i − 1
    Bᵢ x …      →   x A₁ B₀ … Bᵢ₋₁ …     cost i + 2.

Aᵢ Xⱼ alone stops at P(X_(j+2^i)) and costs one less than the first rule. A single letter is already a lambda except for B₀, which costs one step. The first rule can create an enormous index in one operation. A subsequent B rule may demand a correspondingly long list, so the automatic procedure can give up. A successful finite run is a proof.

## The actual trace

The first seven contractions reach D (D D) D R(D D). Here are all remaining states. Costs are for moves out of the row.

| Head and operands | Beta cost |
|---|---:|
| A₀ B₀ A₀ B₁ | 2 |
| A₀ B₁ B₁ | 2 |
| B₁ B₂ | 3 |
| B₂ A₁ B₀ | 4 |
| A₁ A₁ B₀ B₁ B₀ | 5 |
| B₀ A₃ B₁ B₀ | 2 |
| A₃ A₁ B₁ B₀ | 23 |
| B₁ A₉ B₀ | 3 |
| A₉ A₁ B₀ B₀ | 1535 |
| B₀ A₅₁₃ B₀ | 2 |
| A₅₁₃ A₁ B₀ | 3·2^513 − 1 |
| B₀ A_N | 2 |
| A_N A₁ | 3·2^N − 2 |
| P(A_M) | 0 |

Adding the costs gives the claimed time. Twelve transitions with a nonempty trailing stack lead to a final two-letter stack. Its last operation stops at a lambda.

## Under the lambdas

For a variable x the full normal form of Rᵏ(x) is

    U₀(x) = x
    Uₖ(x) = λw.x w U₀(x) … Uₖ₋₁(x)       for k > 0.

This follows by peeling the turns on the head spine and applying the induction to each trailing operand. Hence Aᵢ has normal form λx y.y U_(2^i)(x), including i = 0. The B family normalizes too. B₀ reduces to P(A₁), and for i positive the body of Bᵢ has a variable head with operands A₁ and smaller B letters. This proves full normalization for every terminal stack above.

For this input the answer is λz.z (λx y.y U_K(x)). If x is at zero-based de Bruijn index d before entering Uₖ, write sₖ(d) for its BLC length. Each application and abstraction costs two, and a variable costs its index plus two.

    s₀(d) = d+2
    sₖ(d) = d+9+2k + Σ_{j<k} sⱼ(d+1)    for k > 0.

Thus sₖ(d) = (2d+k+15)·2^(k−1) − 2 for k positive by substitution. The outer context adds 14 bits and sets d = 1. This gives the announced length.

## Replay

    python3 -m unittest test_exponent_stack
    python3 advance44.py --discover

[The procedure](../exponent_stack.py) reads stacks after a bounded prefix of head steps. An index pair [j,i] encodes j+2^i. The field `offset` plus the sum of 3·2^i over `powers` gives the exact head cost. The tests compare 213 small stacks against an independent closure evaluator, normalize four small final forms directly and reject a changed cost. This proves no maximum over other programs.
