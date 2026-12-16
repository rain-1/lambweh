# An infinite stack with a three-state test

*Lambweh note 30 · Weak-head call-by-name inside full normalization*

Four of the [30 original open inputs](https://github.com/rain-1/lambweh/blob/a93af488afb9c60550dd30c39a71db7ca7e796f7/results/full43-open.csv) share a small calculation. All four return a lambda at weak head. All four **lack a full beta-normal form**. Opening the required binders exposes a prefix F F with one of these laws. Put I = λx.x and K z = λu.z for fresh u.

    F x       →⁺ x B(x)
    B(x) y    →⁺ x (y A y) S

| Original BLC input | A | S |
|---|---|---|
| 0000010001101000011000011100101100000001010 | K² I | empty |
| 0001000110100001100001011100101100010100010 | I | one I |
| 0001000110100001100001110010110000000001010 | K³ I | empty |
| 0100000111011000011000011100101100000001010 | K² I | empty |

For the first row, applying one more layer replaces its argument y by H(y) = y A y. The number of layers grows without bound. Yet **H applied repeatedly to A itself** has only three states.

    K² I   →   I   →   K I   →   K I   → …

Each arrow denotes one application of H followed by beta reduction. The point of the fixed value K I is that F (K I) reduces to I. We can use it to erase the effect of an arbitrarily tall stack on one particular argument.

## What the procedure infers

Allow the more general laws

    F x      →⁺ x B(x) R(x)
    B(x) y   →⁺ x H(y) S
    H(y)      = y A E(y).

Here R and E denote lists of operands. A and every element of the list S are closed and fixed. H has no dependence on x. Superscripts on H denote iteration, and Sʲ denotes j copies of the list. The sufficient condition checked by [orbit.py](../orbit.py) is

    F (Hᵐ A) Sʲ E(y) →β* y     for all m,j ≥ 2 and arbitrary y.       (1)

Only the diagonal j = m is needed. Proving the stronger rectangle allows two separate finite searches. First iterate H on A, reducing to weak head after each application. Seek an exact repeated state among indices at least two. For each state a in the finite prefix and period from index two, start with F a S². Iterate application of the list S, reducing to weak head until a state repeats. Every state in this second calculation must return the fresh symbol y when given E(y). These are finite reductions stable under substitution. The recorded bounds are search limits. An incomplete orbit or a failed test gives no conclusion.

In the second row H I reduces to I, F I reduces to B(I), and B(I) I reduces to I. Further copies of I preserve I. In the third row H (K³ I) already reduces to K I. All four pass (1). The same method also accepts K⁵ I with no suffix, a case outside the 43-bit list.

## Why the test is enough

Set T₀ = F and Tₘ₊₁ = B(Tₘ). By induction Tₘ z reduces to F (Hᵐ z) Sᵐ. Hence for m ≥ 2,

    H(Tₘ) = Tₘ A E(Tₘ) →β* F (Hᵐ A) Sᵐ E(Tₘ) →β* Tₘ.

The calculation works because the last operand list is passed the original Tₘ. We have learned nothing about the effect of Tₘ on arbitrary arguments.

Now assume F Tₙ reaches weak head in finitely many head contractions. Spend a head step, discard R(Tₙ), and unfold the tower to expose

    Tₙ Tₙ₊₁ →* F (Hⁿ Tₙ₊₁) Sⁿ.

At n = 0 the operand is already T₁. At n ≥ 1 we have n+1 ≥ 2, so the preceding identity removes all n iterations of H inside the operand. By the [head-cost lemma](04-replacing-a-stack.md), discarding a suffix and making internal beta reductions cannot increase the remaining finite head cost. Thus F Tₙ₊₁ has strictly smaller cost. Starting with F F gives a contradiction.

## Reproduction

    python3 -m unittest test_43.Frontier.test_orbit
    python3 survey.py full --term 0000010001101000011000011100101100000001010
    python3 advance43.py trial

The tests include probes of different depths, a damaged orbit certificate, a finite beta calculation at level two and a mode check. The archived full census now counts 837,753,657 normalizing inputs, 3,161,036 without a normal form and 26 open. The weak-head census is unchanged.
