# The missing unit in a divergence proof

*Lambweh note 39 · Weak-head call-by-name*

Take K u = λv.u, J y = λz.y (K z), and write xᵐ t for m applications of x to t. Consider

    F x   = x (G x)
    G x y = x² (y (J y)).

Then **F F never exposes a lambda**. The input `01000110100001100001110011100110000111000110` reaches this expression after one step. A tempting invariant almost works. It asks for s ≤ s−1 when a function is fed its own delayed variant. Changing the invariant by one unit repairs this obligation. The price is that we must check more cases everywhere else.

## A family and a certificate

Let p ≥ 1 and take F x = xᵖ (G x). Use any one row below, with m ≥ 2 when present. The names refer to the rules in [the recognizer](../delay_rates.py).

| Rule | G x y | Rate R assigned to G x when x has rate r |
|---|---|---|
| clamp | x (K x) y (K y) | r+1 |
| sum | xᵐ (J y) | m r |
| slack | xᵐ (y (J y)) | m r+1 |

For every row, F F, any right nesting F (F (… (F F))) and any extension of their argument stacks diverge at weak head. The search matches the equations by capture-avoiding substitution on fresh symbols, after at most seven head contractions. The exponents and nesting are recovered from the input.

## What the labels mean

Use labels D and T(r,k), where r ≥ 1 and k ≥ 0. D is sufficient for divergence. The number k records delays that can be removed by applying arbitrary arguments. Rates control what happens after the delays run out. Take the following as typing rules.

* D implies every label. A function with D consumes any operand and returns D. **No abstraction can be introduced at D.**
* T(r,k+1) accepts any argument and returns T(r,k).
* T(r,0) accepts a T(s,k) argument according to the policy below.
* To introduce a label at a lambda, prove its body has the prescribed result for **every** permitted argument label, using the corresponding assumption on the bound variable. For an arbitrary operand there is no assumption on that variable.

In the sum and slack policies require r ≤ s+k+δ, with δ = 0 and 1 respectively. If k ≥ r the result is T(s,k−r). Otherwise it is D.

In the clamp policy, k = 0 gives D and k ≥ r gives T(s,k−r). In the gap 0 < k < r, permit the application only if k < s and return T(s,0).

These are syntactic derivations with a universal premise at the lambda rule. Substitution holds by induction on derivations, instantiating the bound variable with an operand having the required label. Thus a root beta step preserves a result label, as does a step on the function spine by the application rule. Subsumption from D causes no exception because a lambda cannot have D. Hence a closed D term keeps D and can never become a lambda. This proof does not assume that the labels predict the eventual behaviour of arbitrary untyped arguments.

## The calculation

We prove F has T(1,0). Given x of label T(r,k) with k positive, the outermost occurrence of x consumes anything and gives T(r,k−1), as required. Now give x label T(r,0). It suffices to give G x the promised T(R,0). Indeed x (G x) then has D, and further applications of x preserve D by viewing the operand as T(r,0).

**Clamp.** First x (K x) has T(r,0). For r = 1 the one delay is removed exactly. For larger r the gap rule applies since 1 < r. Take an allowed y of label T(s,k) for rate r+1. At k = 0 the first application to y already gives D. At k > r the remaining k−r delays lose one more to K y. In the remaining allowed case 1 ≤ k ≤ r we know k < s. Applying to y gives T(s,0), using the exact case if k = r. K y has k+1 delays. Feeding it to T(s,0) with k+1 ≤ s gives T(s,0), as wanted.

**Sum.** Give y label T(s,k) with m r ≤ s+k. For k > 0, J y has T(s,k) because its body consumes one delay of y on an arbitrary input. Each of the m applications of x subtracts r until the count falls short. Before application i+1, if we have not reached D, the guard follows from (m−i)r ≤ s+k−ir. The result is exactly that required for rate m r.

At k = 0 we have s ≥ m r ≥ 2. Here J y has T(s−1,0). To see this, take any allowed z of label T(t,l). The guard for applying y to K z is precisely the guard for rate s−1 applied to z, since K adds one delay. The result labels also agree. Now r ≤ s−1, so x (J y) has D and the remaining applications preserve D.

**Slack.** The guard for rate m r+1 is m r ≤ s+k. At k > 0 the subterm y (J y) has T(s,k−1). Each subsequent application of x can subtract r, because the extra one in the guard compensates exactly for the missing delay. The final answer is D for k < m r+1 and T(s,k−1−m r) otherwise.

At k = 0 the same argument for J y works with δ = 1 on both sides. We get T(s−1,0). The central application is now legal by

    s ≤ (s−1) + 1.

It returns D. This is the one inequality that motivated the change. Using D at T(r,0) finishes all m applications. The argument for F now gives F F at D in all three rows.

## Scope and checks

The sum and clamp constructions build on the rate policies in David Beteta's [CounterMarks](https://github.com/bVidDa/Limb/blob/d684526ef4251484065b0332c2cf70b672a81344/lean/Theory/CounterMarks.lean). Here the bottom rule is strict at lambdas so the conclusion applies to weak head. The third policy and these family proofs are mathematical arguments implemented as syntax checks. They have no Lean formalization here.

    python3 -m unittest test_44.Methods44.test_delay_families
    python3 survey.py head --term 01000110100001100001110011100110000111000110

Seven late 44-bit weak-head goals use the rules, three each for clamp and sum, one for slack. The tests generate additional instances, including larger exponents. A failed match says nothing about termination.
