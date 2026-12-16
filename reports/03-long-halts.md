# A 39-bit program, 125 quadrillion steps, 379 judgments

*16 December 2026 · Lambweh note 3*

The longest halt through 39 bits takes exactly **125,557,300,843,682,497** weak-head beta contractions. It has this encoding.

    010001101000011000011001011001100010110

With D = λx.x x and I = λz.z, it is D F where

    F = λx. x (λy. y ((y (y I)) x))

The parentheses matter. For example, y (y I) is applied to x. No evaluation occurs inside an unapplied lambda. Counts below are for call-by-name, charging every recomputation.

## How to check a halt without waiting for it

Write a judgment M ⇓ⁿ V for evaluation of the closed term M to the unapplied lambda V in exactly n steps. Two rules suffice.

    λx.M ⇓⁰ λx.M

    M ⇓ᵃ λx.P       P[x := N] ⇓ᵇ V
    ───────────────────────────────
              M N ⇓ᵃ⁺¹⁺ᵇ V

In the second rule, reducing the operator with one extra argument pending reproduces its entire head evaluation. The next contraction substitutes the unevaluated operand. This proves the addition of costs and also shows that the first WHNF occurs exactly at the stated step.

The same judgment can occur many times. Store one row for each distinct judgment. An empty row means a lambda. An application row names two earlier rows, one for each premise. When a row is referenced twice, **charge its cost twice**. The proof graph is small even when its unfolding is enormous.

[The checker](../dag.py) starts at the final row with the claimed input, infers each premise's term using substitution and checks exact term equality on every repeated use. Backwards edges guarantee well-foundedness. There are no supplied intermediate costs to trust. For this program, 379 rows suffice. The 39-bit row of [the census](../results/bits.jsonl) contains the complete graph under `certificates` keyed by the encoding above.

A second calculation uses [affine cost maps](../affine.py) over closures. A closure shape keeps a lambda body and the shapes of the captured suspensions' results. Each node carries the cost of forcing the corresponding suspension. For fixed shapes, binding and lookup select, copy or discard costs. A beta step adds one plus the cost of exposing the function. Composing these operations yields affine maps with nonnegative integer coefficients. The evaluator computes each map on formal basis vectors, then substitutes the actual costs at each use. The champion took 22 maps with at most six columns including the constant. This method can fail when it tries to summarize an unneeded divergent argument. Only successful runs with a checked derivation graph are accepted as halts.

## A different 39-bit halter leads to an infinite family

The program below takes 63,548 steps when k = 3. Varying one repetition count gives a family for which the cost has a closed form. Use y⁰ u = u and yⁿ⁺¹ u = y (yⁿ u).

    A(x) = λy. yᵏ (x I)
    F    = λx. x A(x)
    B    = A(I)
    C    = A(F)
    E    = A(C)
    Tₖ   = D F

The BLC length is 27 + 4k. Four steps reduce Tₖ to Eᵏ (F I), via F F, F C and C E. F I reaches B in two steps. C I reaches B in k+3. For k = 0 the entire cost is six.

For k ≥ 1 call a term I-like or B-like when it reaches respectively I or B. Keep its full cost t as part of its description. The following two transformations suffice.

* If U is I-like with cost t, E U is B-like with cost **k t + 2k + 4**. The first step yields Uᵏ (C I), the k copies each consume t+1 steps, and C I costs k+3.
* If U is B-like with cost t, E U is I-like. Its cost is **m t + b** as derived below.

To derive the second line, first observe that B V takes one step to Vᵏ (I I). For I-like V of cost v this gives an I-like result of cost k v + k + 2. Thus applying a B-like U of cost t to an I-like argument of cost v updates v to k v + t + k + 2.

Write S(r,n) = 1 + r + ⋯ + rⁿ⁻¹, with S(r,0) = 0. In E U the innermost argument C I is B-like, so treat the first copy of U separately. The cost of B (C I) is

    p = 1 + kᵏ + (2k + 5) S(k,k).

Indeed, start at I I with cost 1, then apply C I, a B-like term of cost k+3, k times using the update above. The first copy of U therefore costs t+p. Apply the remaining k−1 copies to I-like arguments, then include the outer E contraction. This gives

    m = S(k,k)
    b = 1 + k^(k−1) p + (k+2) S(k,k−1).

Starting at F I with cost 2, every pair of E applications returns to B-like shape and transforms t to k m t + k b + 2k + 4. Put q = floor(k/2) and

    t = 2 (k m)^q + (k b + 2k + 4) S(k m,q).

The exact answer is **4 + t** for even k and **4 + m t + b** for odd k. This proves halting for every k, including values too large for a direct trace.

| k | Bits | Exact steps |
|---:|---:|---:|
| 0 | 27 | 6 |
| 1 | 31 | 16 |
| 2 | 35 | 162 |
| 3 | 39 | 63,548 |
| 4 | 43 | 119,305,676 |
| 5 | 47 | 141,521,001,245,716 |
| 6 | 51 | 30,021,867,453,647,567,294 |

Since m = Θ(k^(k−1)), the logarithm of the cost is (½ + o(1)) k² log k. In particular this family gives a superexponential lower bound in bit length for the maximum halting time through a length cutoff. It does not give an upper bound or claim optimality beyond the census.

[All exact values through k = 32](../results/iterates.csv) were cross-checked by an independent closure evaluator. The 155-bit member has an 820-digit step count. Run `python3 iterates.py` to regenerate the table and `python3 audit.py` to replay the stored proofs.
