# How many arguments does the second operand need?

*Lambweh note 21 · Weak-head call-by-name*

The example at the end of [note 20](20-survey.md) is now settled. With application associating left, take

    F x       →⁺ x B(x)
    B(x) y z  →⁺ x (x z y).

**Every binary application tree with at least three F leaves diverges.** In contrast F F for the literal F = λx.x (λy z.x (x z y)) reaches a lambda. The extra leaf can go on either side.

More generally, replace the second right-hand side by an applicative expression E over x,y,z. The following finite calculation suffices. The arrows in the two hypotheses must be positive head traces on arbitrary symbols. B may contain several copies of its input.

## An argument pays for more than its own application

Work on formal syntax built from F, the unary constructor B and application. Give F rank zero and B(t) rank 1+ρ(t). For a nonempty application spine h a₁ … aₖ allow a rank equal to the maximum of

    0,   ρ(h)−k,   ρ(aⱼ)−k+max(0,j−2)  for 1 ≤ j ≤ k.

We may use any decomposition and its derivation, retaining it after substitutions. Equivalently minimize over all decompositions. Rank zero does not by itself imply divergence.

Maintain a call t a z₁ … zₘ with

    ρ(t),ρ(a) ≤ m,     ρ(zⱼ) ≤ m+1−j.

Exclude the bare pair F F when m = 0. If t is an application, expose the k arguments from its rank derivation. There are now m+k spare arguments. The old a becomes spare number k and is allowed rank m+1. The other bounds are exactly those in the formula. This explains the unusual j−2. There are two privileged positions at the front.

If t = B(x), m ≥ 1. The next call is E followed by m−1 old arguments. If t = F, take the step to a B(a) with the same spares. When a is an application expose its k arguments as above. The new spare number k, B(a), fits at rank m+1. If a = F then m ≥ 1, so take another step to B(F) B(B(F)). If a was a box we already have a box in front. In both box cases we can spend the first spare. All these box transitions satisfy

    ρ(x) ≤ m−1,    ρ(y) ≤ m+1,    ρ(z) ≤ m.

## The finite test

Write E = h a₁ … aₖ with k ≥ 1. Require the argument to be an application if k = 1 to avoid the excluded pair. Substitute the worst ranks 0,2,1 for x,y,z at m = 1. Check the call bounds with k−1 spares, using the displayed rank formula recursively for subexpressions. At greater m every calculated bound increases by at most m−1, exactly the extra allowance. The remaining old arguments still fit in their new positions.

For x (x z y), the inner spine has rank zero even with y of rank two. Dropping the final operand in the accounting would miss this proof. The invariant always continues. Purely exposing applications can only follow a finite left branch before a genuine head contraction, so infinitely many contractions occur. Every application tree of F leaves has rank zero and the stated trees start in the invariant.

[credit.py](../credit.py) checks the laws and one set of integer inequalities. It accepts seven of the original 35 weak-head goals. Failure of the inequalities says nothing about termination. Run

    python3 -m unittest test_43.Frontier.test_credit
    python3 survey.py head --term 0100010110101000011000000111100101111010110
