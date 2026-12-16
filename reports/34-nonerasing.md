# Three inductions finish the 43-bit normalization census

*Lambweh note 34 · 16 December 2026 · Full beta normalization*

All [three inputs](../results/joint43-open.txt) left by the [pinned comparison with David Beteta's Limb](33-comparison.md) halt at weak head. **None has a beta-normal form.** Each starts as (λx.x x) F and takes one beta step to F F. Here are the actual inputs and the finite prefixes found by the new automatic prover on goblin.

| Original closed BLC | Weak-head steps | Proof prefix | Witness |
|---|---:|---:|---|
| `0100011010000101100000000110010111101011010` | 12 | 22 | One turn, width 1 |
| `0100011010000101100000000111100110011101010` | 7 | 48 | Five wrappers, four distinct actions including the base |
| `0100011010000110010110000000011110011101010` | 11 | 1 | A composition with an empty prefix |

The prefix counts beta contractions in the proof search, which can visit any subterm. They are upper bounds for reaching these hypotheses. The [companion note](34b-fibonacci.md) gives a sharp cost and a Fibonacci count for one of the symbolic subproblems.

Combining the archived Lambweh census, 21 additional Limb certificates and these three inductions gives the following **computer-assisted classification at exactly 43 bits**.

| Full beta-normal form | Count |
|---|---:|
| Exists | 837,753,659 |
| Does not exist | 3,161,060 |
| Unknown | 0 |
| Total | 840,914,719 |

Maximizing the size of the normal forms is a further problem. This count leaves the exact BBλ(43) score open.

## The permission to look anywhere

We use ordinary capture-avoiding beta reduction under arbitrary contexts. Application associates left. Write A ↝ B when A has a finite reduction to a term containing B, possibly as the whole term. We can compose such arguments by continuing inside the chosen occurrence. A chain with infinitely many actual contractions gives an infinite beta reduction.

Why does this settle existence of a normal form? In each input **every lambda uses its parameter**. This is the λI fragment. Reduction preserves this property because substitution never loses the whole argument or any free variable. In this fragment, a term with a normal form is strongly normalizing, so every beta reduction is finite.

Here is a proof using the normal-order normalization theorem. First suppose the head contractum

    M[x := N] A₁ … Aₖ

is strongly normalizing. Its maximum reduction length is finite by finite branching. The original head redex with its trailing arguments is strongly normalizing too. Induct on that maximum. A contraction inside M or an Aᵢ induces at least one step in the displayed term. A contraction inside N does so as well, by contracting in every substituted copy, of which there is at least one. The new head contractum therefore has smaller maximum length in each case. Contracting the head itself gives the assumed strongly normalizing term directly. This covers every first step.

Now take a term with a normal form. Leftmost outermost reduction reaches it. Induct on the length of that computation, breaking ties by term size. A leading abstraction reduces the question to its body, and a variable head to each argument. At a head redex the induction hypothesis gives strong normalization of the contractum, so the preceding paragraph applies. This proof works for open terms too.

Thus we can follow an occurrence even when the evaluator has no reason to demand it at weak head. For example, the first proof descends under a returned lambda. The checker requires λI for the entire input. Allowing an erasing context such as (λu.λv.v) [ ] would invalidate the inference.

## 1. A stack of turns

Use H a b c →³ c (a c b). For any positive **odd** m let

    F x     → x Hᵐ x
    T₀      = F
    Tᵢ₊₁    = H Tᵢ H
    Tᵢ₊₁ x  →³ x (Tᵢ x H).

Here Hᵐ in an argument list means m separate copies of H. The rule recognizes **Tₙ Tₙ₊₁ for every n ≥ 1**. The proof constructs the next such occurrence.

Put Q = Tₙ, P = Tₙ₊₁. We first produce n pairs of arguments. Write X = Tₙ₋₁ P H. Then

    Q P →* P X →* X (Q X H) ↝ Q X H →* X (Tₙ₋₁ X H) H.

The descent into Q X H gives us the first pair. For the rest use

    Tᵢ₊₁ P H →* P (Tᵢ P H) H →* Tᵢ P H (Q (Tᵢ P H) H) H.

Repeating n−1 times gives an occurrence of

    F P H [Y₁ H] … [Yₙ H]  →  P Hᵐ P H [Y₁ H] … [Yₙ H].

Square brackets here and below **group two successive arguments**, so the list after F P is H, Y₁, H, …, Yₙ, H. The Yᵢ can be anything.

Now spend the pairs. For odd s, with i pairs, we have the following reduction. Inside the large parentheses the list after P is H, Y₁, …, H, Yᵢ.

    Tᵢ₊₁ Hˢ P H [Y₁ H] … [Yᵢ H]
       →* H (Tᵢ Hˢ⁺² P [H Y₁] … [H Yᵢ]).

Indeed the first H argument produces H (Tᵢ H H). Every remaining H H pair changes H A H H to H (A H H). Next H A P H becomes H (A H P), and each H A Y H becomes H (A H Y). For i > 0 take the inner term without its last argument Yᵢ. It has precisely the starting shape with i decreased by one and s increased by two. For i = 0 we get T₀ Hˢ⁺² P inside the outer H.

Starting at i = n, s = m, this yields F followed by m+2(n+1) copies of H and then P. Contract F. There are now **2m+2n+3** copies of H in a left-associated chain ending in P. For any odd r ≥ 5,

    Hʳ P →* P (Hʳ⁻² P H) ↝ Hʳ⁻² P.

Here Hʳ at the head counts the head itself. The same H A H H calculation proves the formula. At r = 3 we reach H H H P →³ P (H P H) = Tₙ₊₁ Tₙ₊₂. This closes the induction.

We can price one round of this particular proof exactly. Producing the pairs costs 2n+1 contractions of the H law. Each of the n+1 rounds of spending costs (s+3)/2 + i = (m+3)/2 + n applications of that law, as s increases by two whenever i decreases by one. Reducing the final chain takes m+n+1, m+n, …, 1 applications successively. Each H law costs three beta steps and we contract F twice. The total is

    2 + 3 [2n+1 + (n+1)(n+(m+3)/2) + (m+n+1)(m+n+2)/2].

This is the cost of the displayed route, including the contractions inside chosen occurrences. Selecting a subterm costs zero. [The test](../test_nonerasing.py) performs every beta step up to the next occurrence for m = 1, 3, 5, 7 and 1 ≤ n ≤ 6.

For the actual input m = 1. The finite prefix reaches T₁ T₂ under a binder. One way to see the entrance is F F →* F T₁ →* H (F H H) T₁. Reducing the two supplied arguments of H leaves λv.v (F H H v T₁). Inside, F H H v T₁ →* T₁ (H H H T₁ v), and H H H T₁ v →* T₁ T₂ v.

## 2. A chain of wrappers

For the second input F x → x H x and H a b c →³ a (c (b c)). The key observation is that **every H a** satisfies the same local rule, independently of a.

Call S an action when S y z reduces in positive time to a term containing z (y z), for arbitrary y and z. The checker uses two distinct fresh variables and looks through applications for this pattern. Substituting arbitrary terms in the witnessed reductions proves the universal statement. The freshness check matters for open terms.

Take actions D, S₁, …, Sₙ with n ≥ 1. Define

    Y = S₁ (S₂ (… (Sₙ D) …)).

Then Y z ↝ z (D z). At each layer except the last, descend into y z inside the witnessed z (y z). At the last layer keep z (D z) itself. In particular,

    Y (D Y) ↝ (D Y) (D (D Y)).

This is the original question with Y replaced by D Y. The chain gains one layer, and all its functions are still actions. The [finite certificate](../results/nonerasing43.json) finds five layers in the actual input. Each action check uses at most ten head contractions, a search bound sufficient for this case.

## 3. A composition that returns to F

Write B a b c →³ a (b c), so B is composition. In the third program F x → x (x B x). The prover allows any F whose body contains x (x K x) through applications for some closed K, provided the one-step reduct of F K belongs to V below.

Define three languages by their finite syntax trees. Each occurrence of a class on the right may be chosen independently.

    U ::= B B B | B V | B U U
    V ::= B U   | B V V
    P ::= F     | B U P

The important base is **B B B**, which applies B twice. A single B would turn the next argument into a partial application of the wrong class. The following four facts suffice.

1. **U applied to V reduces to a V.** The base B B B v reduces to B (B v), a V. For B v₁ applied to v₂ we already have a V. For a composition of two U's, use induction on the inner function then the outer.
2. **V applied to P reduces to a P.** The base B u p is a P by definition. A composition of two V's follows by induction.
3. **P applied to K reduces to a V.** At F this is the premise. At B u p reduce to u (p K) and use induction and fact 1.
4. **P applied to any z contains F z after some reductions.** At F we are done. At B u p reduce to u (p z) and continue inside p z.

Facts 1–3 allow zero steps when the syntax already belongs to the class. For any p in P,

    F p ↝ p (p K p) →* p p′ ↝ F p′

with p′ in P. The first move includes an actual beta contraction. The middle move uses facts 3 and 2, and the last uses fact 4. For the original program K = B and F B → B (B B B) belongs to V. We start immediately at F F.

## Reproduction and trust

[Search](../find_nonerasing.py) tries saturated applications before opening partial applications under lambdas. [Replay](../nonerasing.py) follows the listed beta addresses from the original de Bruijn term and checks the induction hypothesis at the indicated site. A 0 chooses the body or function and a 1 chooses the argument. The empty address is the root. No bit string or census index occurs in the rules. The ordinary survey runs this search only for full normalization. A missed pattern or a resource limit leaves the question open.

    python3 finish43.py --discover
    python3 -m unittest test_nonerasing

For a full replay, build [the pinned Limb verifier](33-comparison.md#short-replay), then run

    OMP_NUM_THREADS=6 ./replay43.sh
    python3 finish43.py --discover ../Limb

The first command preserves the archived 24 open cases. The second checks the exchange from note 33, including the 21 Limb proofs, then verifies that the three new proofs cover exactly the remainder. We ran both stages on goblin. The enumeration, Python checkers and the mathematical inductions above require review. Lean checks the imported Limb certificates. The new induction theorems have not been formalized in Lean.
