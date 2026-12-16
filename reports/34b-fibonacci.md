# How much search can one induction save?

*Lambweh note 34b · 16 December 2026 · Proof difficulty*

The second [43-bit proof in note 34](34-nonerasing.md#2-a-chain-of-wrappers) needs a fact about a chain of functions applied to a fresh variable. Take the simplest possible functions satisfying its hypothesis. Use ordinary full beta reduction, counting one contracted redex at a time, even inside an abstraction. Identify terms up to alpha conversion. Let

    S       = λa b. b (a b)
    Y₀      = S
    Yₙ₊₁    = S Yₙ
    problem = Yₙ z                   (z fresh)

For n ≥ 1 we want to reach **any term containing z (S z)**, where both occurrences of z are free. The problem is deliberately local. By [note 34](34-nonerasing.md), the closed application Yₙ (S Yₙ) has no beta-normal form. The open problem Yₙ z itself always normalizes.

## The result

* Exposing that subterm costs **exactly 2n** beta contractions, regardless of the order used to reach it. A strategy can also miss it entirely.
* There are **F₂ₙ₊₃ distinct reachable terms**, including the start, where F₀ = 0 and F₁ = 1 are the first Fibonacci numbers. Exactly one term contains the desired subterm.
* The inductive proof checks **one** two-contraction calculation, S a b →² b (a b), and verifies the chain's syntax. This still takes a linear scan. The number of distinct calculations stays constant.

For n = 2 the successful route is

    S (S S) z  →²  z (S S z)  →²  z (z (S z)).

One more step destroys the witness. Reducing under the lambdas first can skip it.

## Counting all reducts

Let Cₙ be the set of reducts of the closed Yₙ and Wₙ(x) those of Yₙ x, including zero steps. Rename bound variables freshly. Initially C₀ = {S} and W₀(x) = {S x, λb.b (x b)}. The following are disjoint unions.

    Cₙ₊₁    = { S c      | c ∈ Cₙ }      ⊔ { λb.b w | w ∈ Wₙ(b) }
    Wₙ₊₁(x) = { c x      | c ∈ Cₙ₊₁ }    ⊔ { x w    | w ∈ Wₙ(x) }

For the first equation, until S consumes its argument we can only reduce that argument. Once it does, the result is λb.b (c b). The head b is rigid. All remaining work takes place in the argument. Conversely we can contract at once and then choose any reduction of Yₙ b.

For the second equation, before the outer application contracts we have c x. If it contracts, c must be from the lambda half of the first equation. Substitution of the variable x merely renames the parameter in w. The result is x w with a rigid head. Conversely two initial head contractions suffice to reach x (Yₙ x). The two sets are disjoint because c is closed whereas x is free. The constructors in both equations are injective up to alpha conversion.

Thus the counts start at 1 and 2. Each round first adds the second number to the first, then adds the new first number to the second. They are F₂ₙ₊₂ and F₂ₙ₊₃ respectively.

## Why a different reduction order cannot do better

Every contraction in these two sets removes exactly one lambda node. Indeed S applied to a closed c uses c once. The other outer contractions substitute a variable, which contains no lambdas to duplicate. The decompositions above account inductively for every internal contraction. This also proves strong normalization of these particular open terms.

The left half c z of Wₙ(z) has only one free z. In the right half z w, a match at the root requires w = S z. This belongs to W₀(z) alone, since S is absent from Cᵢ for i ≥ 1 by the first equation. Otherwise the match must lie inside w. Descending gives a unique successful term

    z (z (… (z (S z)) …))            (n outer z's).

It has two lambdas. The input has 2(n+1). Subtraction gives exactly 2n. For a more detailed count, let cₙ(q) and wₙ(q) count distinct terms by depth, i.e. the coefficient of qᵈ counts those reachable in d steps. Since depth is well-defined, the same decomposition gives

    c₀ = 1                w₀ = 1 + q
    cₙ₊₁ = cₙ + q wₙ      wₙ₊₁ = cₙ₊₁ + q² wₙ.

## Exhaustive check

On goblin, [the test](../test_nonerasing.py) enumerated every one-step beta contraction at every position and deduplicated de Bruijn terms within each level. It checked every coefficient and every successful depth through n = 8.

| n | Distinct reducts | Widest level | Successful depth |
|---:|---:|---:|---:|
| 1 | 5 | 2 | 2 |
| 2 | 13 | 3 | 4 |
| 3 | 34 | 7 | 6 |
| 4 | 89 | 17 | 8 |
| 5 | 233 | 40 | 10 |
| 6 | 610 | 97 | 12 |
| 7 | 1,597 | 238 | 14 |
| 8 | 4,181 | 587 | 16 |

    python3 -m unittest test_nonerasing.Nonerasing.test_minimum

This distinguishes the size of a reduction graph, the cost of one successful route, and the cost of checking a shared lemma. Only an exhaustive traversal incurs the first cost. The theorem gives no lower bound on proofs in a different calculus or on proofs of the original 43-bit input, which uses several distinct wrappers.
