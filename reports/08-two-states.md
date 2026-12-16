# Two states and a counter

*Lambweh note 8 · 41 bits*

Write I = λx.x, D = λx.x x and let superscripts denote iteration. For any p,k ≥ 0 put

    G(x) = λy.xᵖ (y (xᵏ I))
    F    = λx.x G(x).

**Theorem.** D F always halts under weak-head call-by-name reduction. Its exact beta count can be computed in O(log(p+k+2)) integer arithmetic operations, with no bound on operand size. The program occupies 26 + 5(p+k) bits. Compare the [periodic family](05-stripes.md) where the iterated operator was y.

At 41 bits all four splits of p+k = 3 occur.

| p | k | Steps |
|---:|---:|---:|
| 0 | 3 | 516 |
| 1 | 2 | 11,514 |
| 2 | 1 | 653,346 |
| 3 | 0 | 67,641,474 |

## What information survives application?

A delay of d means a prefix of d head steps. Call the delayed identity Iᵣ. The other state is a delayed G(Iᵣ). With outer delay e it acts on any argument Z as

    Z I_b   after t steps,   t = e+1+p(r+1),   b = k(r+1).

Indeed the p outer copies of Iᵣ each take r+1 steps, and the k inner copies are suspended. Denote this behaviour by Lₕ with h = t+1+b. Many pairs (t,b) collapse to the same number. Write +d for adding an outer delay, increasing the subscript in either state by d.

    Iᵣ V   = V + (r+1)
    Lₕ Iᵣ  = I_(h+r)
    Lₕ Lⱼ  = I_(h+j−1)

The last line is the key. If the two pairs are (t,b) and (u,c), evaluation spends t steps to expose Lⱼ I_b, then u steps to expose I_b I_c, then b+1+c more. Only the two sums matter. These equations describe suspended computations, so duplicating a state duplicates its entire cost.

## The two transitions

Put q = p+k. Applying F gives a map f with two branches.

    f(Iᵣ) = L_((q+1)r+q+4)
    f(Lₕ) = I_((q+1)h+2)

For the first, F Iᵣ takes r+2 steps to expose G(Iᵣ). For the second, F Lₕ takes 1+t steps to reach G(Lₕ) I_b and one more to reach Lₕᵖ (I_b (Lₕᵏ I)). The remaining cost is qh+b+1. Again t and b occur only through their sum.

Let B = G(F), C = G(B). Three steps take D F to B C. Its next step gives Fᵖ (C (Fᵏ I)). Here is the full calculation in the two states, using juxtaposition for the application table.

    X    = fᵏ(I₀)
    g(V) = fᵖ(V X) + 1
    Y    = gᵏ(I₀)
    Z    = gᵖ(X Y) + 1
    W    = fᵖ(Z)

The map g is precisely application of B. Thus Y represents Bᵏ I and Z represents C X. Every operation is total on the states generated here. This proves termination by finite composition.

## Why the last step is different

If W is Iᵣ the answer is 4+r. For Lₕ the subscript measures future use and does not tell us how long it took to expose the lambda. On state tags alone f flips, and g maps I to the parity of p+k and L to the parity of p (even means I). For even k, X and Y are I, and gᵖ(I) has the parity of p. For odd k, X is L, so X Y is I. Then g is the identity if p is odd and flips if p is even. Consequently W is L exactly when both exponents are odd.

In that case compute f^(p−1)(Z) = Iᵣ. The last F Iᵣ takes r+2 steps to expose its lambda and stops there. The answer is **4+r+2**. This distinction is observable already at (1,1), where the exact answer is 121.

## Fast powering and checks

Each map sends a tag to a fixed tag and updates the counter by an affine function of the counter. This property is closed under composition. On each branch the values at formal inputs 0 and 1 recover the two coefficients, even when those inputs are outside the reachable range. Repeated squaring now proves the operation bound. The bit complexity still depends on the size of the resulting integers.

Run `python3 two_states.py` for the four encodings and costs. [The implementation](../two_states.py) was checked on goblin against the independent affine closure evaluator for 0 ≤ p,k < 20. The finite checks test the implementation. The argument above covers every pair and relies on stopping at WHNF.
