# One quarter of an infinite family halts

*Lambweh note 5*

Fix positive integers p,k. Write yⁿ z for n nested applications of y to z. Consider the closed program D F of length 27 + 4(p+k) bits, where

    I = λx.x             D = λx.x x
    G(x) = λy.yᵖ ((yᵏ I) x)
    F = λx.x G(x).

Count leftmost weak-head beta steps, stopping at the first unapplied lambda. With p = 1, increasing k from 1 to 2 changes the cost from 665 to 125,557,300,843,682,497. For every k ≥ 3 the program diverges. What happens when we also vary p?

## The classification

| p | Exactly the halting k |
|---|---|
| 1 | 1 and 2 |
| even | none |
| 1 modulo 6, p ≥ 7 | 2 modulo 3 |
| 3 modulo 6 | 0 or 2 modulo 3 |
| 5 modulo 6 | 0, 3, 5, 8, 9 or 11 modulo 12 |

The repeating rectangle has 4 + 8 + 6 halting cells out of 72. The exceptional first row has vanishing weight. Thus the halting density in [1,P] × [1,K] tends to **1/4** as both bounds grow. This says nothing about the density among arbitrary programs.

## Why an eager cycle proves lazy divergence here

Every lambda in the family starts its body with its own parameter at the head. Closed substitution preserves this property. In this fragment weak eager evaluation and call-by-name agree on termination.

Indeed suppose M N halts in h head steps. M halts in fewer steps, and after the exposed lambda contracts, N is at the head. Thus N too halts in fewer steps. Inductively both evaluate eagerly to values. Replacing M and N by those values cannot increase the finite head cost. This uses the beta contraction lemma of [note 4](04-replacing-a-stack.md). One head contraction now leaves strictly less than h, so induction completes the eager evaluation. The base case is a lambda. Conversely a finite eager evaluation gives a beta reduction to a lambda, sufficient by weak-head standardization. This argument would fail for an erasing lambda applied to Ω.

## A finite proof for unbounded exponents

Encode values by I = 0, F = 1, G(x) = x+2. These codes describe finite closures. Let A(f,y) return the code of the eager application, starting with A(1,1) after the first step. Write R(y,n,z) for n iterations of A(y,·) from z. The complete evaluator is

    A(0,y)   = y
    A(1,y)   = A(y,y+2)
    A(x+2,y) = R(y,p,A(R(y,k,0),x)).

A repeated **active** pair entails infinite descent in the height of a hypothetical finite evaluation tree. For example at (p,k) = (1,3) the calls include (1,1) → (1,3) → (3,5) → (1,1). A repeated **completed** pair can instead save work.

For each exponent take three singletons 1,2,3 and twelve progressions b+12j with 4 ≤ b ≤ 15 and j ≥ 0. Replay each of the 225 products using the smallest exponents. At every completed iteration with a variable exponent require that its orbit has entered a cycle whose period divides 12 by the last iteration. All edges of the cycle have already returned. Extra laps therefore leave the value unchanged. If an active call repeats during a mandatory prefix, no later iterations need checking.

This is a uniform proof by induction on the finite replay. Each returned subcall has the same value throughout the block by the preceding orbit check. Hence the next mandatory call has the same arguments, including any call closing an active cycle. The two exponents may vary independently. A missing orbit witness would leave a block open.

Run `python3 stripes.py` to replay the [225 blocks](../results/stripes.jsonl) and compare every outcome to the table, which is constant on each block. The largest replay visits 24 distinct pairs. The observed periods are 1,2,3,4. [strict.py](../strict.py) implements the active-cycle test for general closed terms satisfying the syntactic condition.

## How fast can a halting stripe grow?

Here is a lower bound without any large-number computation. Fix k = 3 and p ≡ 3 modulo 6. Set m = (p−1)/2 and abbreviate G(I), G(F), G(A), G(B) by A,B,C,E respectively, now using letters for terms. Ignoring costs, the following applications yield the indicated closure shapes.

    A I = I    C I = A    B I = F    E I = B
    A A = I    C A = I    A C = A    F A = A    F I = A
    A F = A    B F = A    B A = I    B B = F    A B = I
    E A = I    E B = I

To check the rows in order use G(x) y = yᵖ ((y³ I) x). After the first row, A fixes I and C alternates I,A once C A is known. Thus A C = Cᵖ I = A. F sends I to A and fixes A. Consequently A F and B F both return A. B A = Aᵖ F = I, so B cycles I,F,A. This gives B B = Bᵖ F, A B = Bᵖ I, E A = Aᵖ B and E B = Bᵖ B as displayed.

Let c(U,V) measure the extra head cost of U V per step of delay in V before it exposes its outer lambda. A delay is paid every time the suspended expression is forced. Each argument is forced at least once. For fixed shapes all costs are nonnegative affine functions of the delays by [note 3](03-long-halts.md). Hence successive multipliers give a lower bound even when additional delayed copies survive inside closures.

* c(A,I) = p+3. All p+3 copies of the identity are forced once.
* c(C,A) ≥ (p+3)^(p−1). In C A the final Aᵖ starts at shape A. The first application forces a delayed A as operator and returns I. The remaining p−1 steps of the orbit amplify that delay.
* c(F,A) ≥ c(C,A)^m. In F V → V G(V) the delayed V of shape A is captured by C. In A C the final Cᵖ starts at I. The first C I returns the captured delayed A. Each of m subsequent pairs C A, C I multiplies the accumulated delay by at least c(C,A).
* c(B,F) ≥ c(F,A)^(p−1). The final Fᵖ starts at A. The first F introduces the delay and the rest amplify it.
* c(E,B) ≥ c(B,F)^(p/3). The final Bᵖ starts at B. The first B introduces the delay, then the orbit F,A,I,F,… includes p/3 transitions from F to A.

Finally D F reaches B E, whose final Eᵖ starts at shape A because E³ I = B and B F = A. The first E A costs at least one and returns I. The remaining m pairs E I, E B amplify this cost. Thus the full step count is at least

    (p+3)^((p−1)² m² p/3).

Even on this one stripe the logarithm of the cost grows at least as fast as a constant times p⁵ log p. This bound concerns unshared head reduction. The shape table stays the same size.

## Measuring costs too large to print

For p = 1, k = 2, charging only one lambda at a time gives the following breakdown with `python3 profile_cost.py`.

| Lambda | Contractions |
|---|---:|
| D | 1 |
| F | 9,527,308,861,012,030 |
| G | 21,104,468,516,326,881 |
| I | 94,925,523,466,343,585 |

For larger examples [digits.py](../digits.py) evaluates the nonnegative affine maps with outward rounding to 60 significant decimal digits and separately retains residues modulo 10²⁰. Equal endpoint digit counts certify the length. [verify_digits.py](../verify_digits.py) checks the recorded results with a separate closure recurrence and directed decimal rounding. Run both scripts in the project root, saving the first script's output as [results/digits.jsonl](../results/digits.jsonl).

At (51,6) the step count has 639,549,757 decimal digits. At (243,6) a 1,023-bit program needs only 25 affine maps to certify **1,495,670,122,788 decimal digits** in its step count. These are individual bounds on the exact integer's representation. The classification above covers infinitely many programs independently of this arithmetic.
