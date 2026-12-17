# A growing word and a missing equation

*Lambweh note 47 · Weak-head divergence by automatic induction*

The second [original holdout](../results/frontier44.csv) is
`01000101101010000001011000011100111000110110`. One step gives F F F. It **diverges at weak head**, as does every closed implementation of the following positive head reductions.

    F x y   →⁺ y (G y) x
    G y z   →⁺ y (y (K z))          K z = λw.z

The same expression G y must work independently of x. K z is a literal abstraction with w fresh. The argument allows arbitrary extra trailing operands. The [prover](../unary_pump.py) infers a growing word in the middle of the trace. It also discovers a second hypothesis needed for the induction.

## The unary language

Let P x denote F x. Write T₀ = F and Tₙ₊₁ = G Tₙ. A word of letters P and K around a terminal Tₙ denotes nested unary constructors, outermost first. Put

    S₀ = P,        Sₙ₊₁ = Sₙ Sₙ K.

Then Tₙ x reduces to Sₙ applied to x by induction on n. Set R(y) = y (G y). The evaluator uses two sorts of request, application of a word to a word and computation of R on a word. For immediate cases it uses

    (K x) y →⁺ x                  R(K t) →⁺ t
    (P x) y →⁺ R(y) x             R(Tₙ) →* Sₙ Tₙ₊₁.

The interesting case is R(P t). Since (P t) (K z) reduces to z t, we have

    G(P t) z →⁺ (P t) (z t)
    G(G(P t)) t →⁺ (P t) ((P t) t t).

For the second line, G(P t) (K t) reduces to (P t) t. Consequently, with v = (P t) t t and w = (P t) v,

    R(P t) →⁺ (P t) (G(G(P t)) t) t →* (P t) w t →⁺ R(w) t t.

This gives a recursive evaluator. Compute v, then w, then R(w), then apply to t twice.

## Which recursive calls are forced?

Every completed request gives an actual reduct. Every pending request on the evaluator's chain has finite head cost no larger than the parent if the parent has finite head cost. To see this, projecting to the function part is safe. An arbitrary beta reduction cannot increase finite head cost by the [commutation argument](39b-head-invariants.md#exact-recurrence-with-projections). For the only delicate ordering above, R(w) forces w, and w = (P t) v forces v by the first law. Thus the earlier requests for v and w are legitimate even before their results are known. Both subsequent applications force their operator. The very first contraction in expanding R(P t) is a genuine head step, giving a **strict** decrease for every proper recursive descendant of that request.

## The invariant the search found

In the next display juxtaposition inside a word means nesting. Put

    U = P K P P K¹⁵ T₈,     W = P K P P K⁸,     J(t) = P K⁸ t.

The unknown t in the induction is a whole word. The two hypotheses are ordinary reductions

    R(t)   →* T₈
    t J(t) →* K⁶ T₈.

The checker verifies four facts using only the unary evaluator.

1. Both reductions hold at t = U.
2. Given both at a formal t, they hold at W t. A request on t is opaque unless it matches one of the two hypotheses exactly.
3. Under the same assumptions the evaluation of R(P t) reaches a forced request for R(P W t).
4. The initial application (P F) F reaches a forced request for R(P U).

For example the first part of the third calculation gives v = (P t) t t reducing to T₈ t t. The first application gives S₈ t, beginning with P. The next again uses R(t) →* T₈. Thus v reduces to S₈ followed by S₈ without its first P, followed by t. The evaluator works through the long prefix symbolically. Neither its length nor a repeated trace pattern alone would prove the theorem.

By induction the two hypotheses hold at all Wⁿ U. The third calculation would strictly decrease finite head cost at every insertion of W. The fourth transfers the contradiction to F F F.

## Automatic discovery and replay

The search compares active R requests looking for P t and P W t. It first tries a single terminal answer to R(t). During symbolic replay a request to apply t to J(t) gets stuck. The search instantiates that request on the seed, learns its reduct, and starts the induction checks over with the enlarged set of hypotheses. The new fact needs its own preservation proof. This is why a regularity seen in a trace can be turned into a reusable argument.

    python3 survey.py head --term 01000101101010000001011000011100111000110110
    python3 -m unittest test_unary_pump
    python3 advance44.py --discover

The search and replay are separate. The checker uses the proposed seed and block, rebuilds the facts and checks the reductions and the two forced paths. In [the packet](../results/advance44.json) the prefix and period fields count evaluator iterations (4,624 and 3,506), with no interpretation as beta lengths. Bounded discovery can miss other inductions.
