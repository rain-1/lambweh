# The last small square and the first growing square

The [383 open cases](82-chain-barrier.md) were already known to diverge. The question here is whether the original syntax admits a zero in **any** finite monotone chain. We exclude 378. Five are still open in this proof system. The first is 39 bits long.

## Semantics

Use weak head, call by name. One step contracts the leftmost head redex. Stop at an unapplied abstraction. There is no η reduction. Application on labels, written by juxtaposition, is monotone in both coordinates on a finite chain with constant endpoint rows 0 and ⊤. Variables read the environment. The label of a lambda is the least positive f with f q at least the body value at q for every q. A head contraction cannot increase the interpretation by substitution and monotonicity. Thus a zero excludes every finite return.

As in [note 83](83-compression.md), truncate at the least positive s with s 0 ≥ s, clipping outputs to s. A zero proof would survive. So every intermediate positive x has x 0 < x. Write K(X) = λz.X for a fresh z and κ(x) for its label given x. We have κ(x) 0 ≥ x. Thus κ(x)>x for every x below top, including zero.

## The 32-bit case

The shortest old holdout is `01000110100001100001011100011010`. Put

    D = λx.x x
    G(X) = λy.X (K(y)) y
    F = λx.x (G(x))
    T = D F

The last y in G is essential. For any Y, G(G(F)) Y reduces to G(F) (K(Y)) Y, then to F (K(K(Y))) (K(Y)) Y and then in three steps to Y Y. From D F we reach F F, then F (G(F)), then G(F) (G(G(F))). With Q = G(G(F)) the latter reduces to F (K(Q)) Q and then to Q Q. The previous calculation with Y = Q is a nonempty cycle.

**No finite chain gives T zero.** Let r be the greatest x with x x < ⊤. It exists since 0 qualifies. Two labels strictly above r always give ⊤ when applied to each other. Let f and g(x) denote the interpretations of F and G. The function g is monotone by structural induction. A zero for T implies f f = 0 and hence f ≤ r.

We have r g(r) ≤ f r ≤ r r < ⊤. If g(r)>r, then f g(r) ≤ r g(r) < ⊤, yet f g(r) ≥ g(r) g(g(r)) = ⊤ by monotonicity of g and maximality of r. Hence g(r)≤r.

Now g(r) r ≥ (r κ(r)) r. The left side is below top, so r κ(r) is below top too. Hence f κ(r) < ⊤ and κ(r) g(κ(r)) < ⊤. Since κ(r)>r this forces g(κ(r)) ≤ r. But

    r r ≥ g(κ(r)) r ≥ (κ(r) κ(r)) r = ⊤.

This contradiction uses no bound on the number of labels.

## The 38-bit wrapper and its 39-bit relative

Define L(X)=λy.y X. Let L⁰ be the identity on syntax, with Lⁿ denoting n wrappers. The family is

    Bₙ = λx.x (x (K(Lⁿ(x))))
    Uₙ = Bₙ D

The 38-bit term `01000100011001100000011011101000011010` is (λa.B₁ a) D, one extra head step. The 39-bit term `010001100110000001100001101111000011010` is U₂.

**Every Uₙ diverges.** It reaches D P and then P P, where P = D (K(Lⁿ(D))). P reduces to Lⁿ(D). For n>0, Lⁿ(D) P reduces to P (Lⁿ⁻¹(D)) and then to Lⁿ(D) (Lⁿ⁻¹(D)). One more step gives the square of Lⁿ⁻¹(D). More generally L(X) (L(X)) reduces to L(X) X and then X X. Thus we reach D D. At n=0 we have D P → P P →* D P directly. In this last case the displayed computation is a cycle, without needing to reduce the operand P.

**No finite chain proves any Uₙ at the root.** This time let t be the *least* positive x with x x ≥ x. It exists since ⊤ qualifies. Below t a positive square decreases strictly. At or above t, any pair gives at least t.

The useful fact is that L preserves a lower bound on the square, even if it shrinks the label itself. For ℓ the label of L(X) with x the label of X,

    ℓ ℓ ≥ ℓ x ≥ x x.

More generally if g interprets λy.y M(y), put x equal to the interpretation of M at zero. Then g q ≥ q x for every q by monotonicity, giving the same two inequalities. This rule is in the prover.

Write z for the label of Lⁿ(x). Then z z ≥ x x. If x<t we must have κ(z)>x. Otherwise x 0 ≥ z, and for n>0 we have z>0. Put w=x 0. Then 0<w≤x<t and

    w w ≥ z z ≥ x x ≥ w,

a contradiction. The n=0 case is the ordinary strict increase of κ.

Let b be the label of Bₙ. We claim b x ≥ t for every x≥b. Otherwise take the largest such x with b x<t. Necessarily x<t, since for x≥t we have z z≥t, whence z≥t and κ(z)≥t, and both applications headed by x yield at least t. Now κ(z)>x. Maximality gives b κ(z)≥t, so x κ(z)≥t. Likewise x t ≥ b t ≥ t. Thus b x ≥ x (x κ(z)) ≥ t, a contradiction.

Finally let d be the label of D. If b d=0 then b 0=0. For y=κ(Lⁿ(d)) we have y 0>0 since d is positive and each L is an abstraction. Therefore y>b and y y≥b y≥t. Then d y≥y y≥t and d (d y)≥(d y) (d y)≥t, contradicting b d=0. This also excludes the extra head step at 38 bits.

For positive n the reduct D D has a three-label proof. Finite-chain membership can change along evaluation even though zero itself is preserved.

## From hand proofs to an automatic exclusion

The [propagator](../chain_saturate.py) starts from a hypothetical zero. It records non-strict and strict comparisons as bit sets and closes them under transitivity. A contradiction is a strict cycle. The names are symbolic and may coincide in a real table.

* Besides r and t it uses h = max{x | x 0 = 0} and d₀ = max{x | x x = 0}. Thus d₀ ≤ h, d₀ ≤ r and d₀ < t. A zero application requires an operator at most h and at least one input at most d₀. A result below top requires at least one input at most r.
* For a selected row g and an initial interval of outputs (zero, below top, or below t), name the last argument c whose output belongs to the interval. Use an arbitrary name if there is none. Whenever f≥g and f x belongs to that interval, the set is nonempty, x≤c and g c belongs to the interval. This implication also works by contraposition.
* Each observed application f x = y supplies an upper and lower bound. Testing the body of g at q with result b supplies just a lower bound. For g≤f and q≤x infer b≤y. For instance, knowing b>y and q≤x instead forces f<g.
* When g≤f is forced and y is below top, instantiate the body of g at x. An existing sample at a larger argument with a sufficiently small upper bound can discharge the test. This can open nested abstractions under new environments. Further passes vary which rows receive cuts and which additional bodies are tested. Limits on names and rounds only stop the search.

The [Z3 audit](../order_check.py) rebuilds implications from the selected applications, body samples, cuts and diagonal lemmas. It solves the resulting integer inequalities without assuming the propagator's derived comparisons. The two checks share parsing, sample generation and the mathematical rules. Neither is a formalization of the semantics in a proof assistant.

## Experiment

In increasing length and lexicographic order, the first pass with row cuts closed 327. Removing the cuts exposed 18 more within the search budget. Other passes added 33. These are first successes, not disjoint capabilities. The [full list](../results/probes/saturation.csv) preserves the stage for each input. All five remaining inputs fail even the exact seven-probe test of [note 79](79-probe-order.md).

| Bits | Open BLC |
|---:|---|
| 39 | `010001101000011001010011000000110111010` |
| 41 | `01000101100001001001011000101101000011010` |
| 41 | `01000110100001100100100001010110001010110` |
| 41 | `01010001101000010101110100111001110100010` |
| 41 | `01010100100010000110100001011000011011010` |

The first is D (λx.x ((K(x)) (K(L(x))) x)). The difficult difference from the wrapper family is the final application to x inside the operand. Reaching t before that argument need not preserve t when x<t.

On the original 12,000 divergers, 8,401 have certificates, 3,594 are excluded and five are open. This is a sample, not a census of all programs through 41 bits. Neither the finite experiment nor the partial decision theorem gives a general decision procedure.

Run with Python and z3-solver for the audit and discovery options.

```sh
python3 chain_frontier.py
python3 chain_frontier.py --audit
python3 chain_frontier.py --discover --audit
python3 chain_frontier.py --fragment
python3 -m unittest test_chain_saturate test_chain_barrier test_probe_order
```
