# Finite-chain proofs of divergence in binary lambda calculus

*Lambweh research project · Working paper · December 2026*

## Abstract

We study certificates of weak-head divergence obtained by interpreting a closed lambda term in a finite chain. We count two resources, the number of labels and the number of fixed argument tests in the binder rule. For any fixed budget of argument tests, existence of a certificate on a chain of arbitrary size reduces to a finite order problem. Every level of the resulting hierarchy is necessary. Yet its union misses five diverging terms of just 25 bits. We give a common impossibility proof and an exhaustive minimum check. Two examples remain outside the hierarchy after any finite number of head steps. In a separate experiment on 4,002 previously selected divergers, three tests certify 385 terms beyond the two-test limit. We also develop a complementary procedure for proving that no finite chain can work.

## 1   A short loop that no chain can see

Let K(U) be U with a fresh unused binder, D = λx.x x, and C = λx.x (K(x)) x. Application associates to the left. The following 25-bit program reaches a two-step cycle.

    D C  →  C C  →  C (K(C)) C
                   →  K(C) (K(K(C))) (K(C)) C
                   →  C (K(C)) C  →  …

A direct evaluator needs to remember only two states of this cycle. Our proof system assigns upper bounds to subterms, using a monotone binary operation for application. For this system the very first term, the cycle, and everything in between resist every finite choice of bounds. The distinction matters when comparing proof methods by their success on enumerated programs.

The central question is which failures reflect too small a search and which reflect a limitation of the proof language. Sections 2–4 develop the positive search. Sections 5–7 prove the sharp size boundary. Sections 8–10 give an automatic exclusion procedure, measurements and reproduction details.

---

## 2   What a certificate means

### Terms and evaluation

We use pure untyped lambda terms up to renaming of bound variables. In Tromp’s encoding [1], an abstraction starts with 00 and an application with 01. A variable bound by the jth surrounding binder, starting at j = 1, is j ones followed by zero. We require closed terms and exact consumption of the input. For instance D is 00011010.

Weak-head call-by-name evaluation contracts only the leading redex on the left spine. A step takes (λx.M) N followed by any suffix of operands to M[x := N] with that suffix unchanged. A closed term halts on reaching an unapplied abstraction, possibly at step zero. Divergence means infinitely many such steps. We use no η rule and no descent into a returned lambda. This is the convergence observation of the lazy lambda calculus [2].

### Finite chains

Fix labels 0 < 1 < … < ⊤. The endpoints are distinct. A binary operation on labels, written by juxtaposition, is monotone in both coordinates and satisfies 0 q = 0 and ⊤ q = ⊤ for all q. Call labels below ⊤ finite. Variables read an environment of labels and applications use this operation. For a binder with body value B(q) when its parameter has label q, use

    label(λx.M) = min { f > 0  |  B(q) ≤ f q for all q }.

The set contains ⊤. Structural induction proves monotonicity in the environment. Increasing a free label can only increase the body pointwise, hence it can only remove admissible choices of f.

**Proposition 1.** A zero label certifies divergence. Moreover any finite prefix of head reduction from a zero-labelled term ends at another zero-labelled term.

**Proof.** Interpretation commutes with capture-avoiding substitution of a closed operand, by structural induction. The binder inequality therefore says that contracting the head redex cannot increase its label. Monotonicity in the operator preserves this inequality along any remaining suffix. Zero is least, and every weak-head return has positive label. A closed term cannot be stuck at a variable. This proves both claims. ∎

We call certification of the original syntax a root proof. A prefix proof certifies some finite head reduct instead. A positive label is inconclusive.

**Example.** On the three labels 0,1,2 choose the middle row (0,0,2). The body x x of D produces the diagonal (0,0,2), so D gets 1 and D D gets zero. Enclosing D D in an unused binder instead gives 1. This latter program already halts at weak head.

---

## 3   Bounding probes while freeing the label count

A **probe** is the final position of a constant run below ⊤ in a positive row of the application table. Take the union across all positive rows. The number of positions is a property of the table. On each run, checking its final argument suffices since the body is monotone. Bounds of ⊤ hold automatically. Each retained position is necessary for a fixed subset of comparisons valid for arbitrary monotone bodies. If row f ends a run of value v at q, use a body equal to zero before q and v+1 thereafter. That row fails precisely at q.

**Theorem 2.** For any fixed positive k, existence of a root proof with at most k probes is decidable. If N is the number of distinct nodes in the expansion below, N+k+2 labels suffice.

Introduce ordered names p₁ < … < pₖ for column ends. Expand a term in an environment of these names. A variable uses the corresponding name. Each application has a result name y and child names f,x. Each lambda has a positive result name g and one body name bⱼ for each probe substituted for its bound variable. Share identical constructors with identical ordered children. Let N count the application and lambda nodes.

Seek a total ordering with ties of these names and distinct endpoints 0,⊤. The root must be 0. For every application require y = ⊤ if f = ⊤ or if f > 0 and x > pₖ. For every application, every lambda and every body index j require

    g ≤ f   and   (j = 1 or x > pⱼ₋₁)    ⇒    bⱼ ≤ y.                 (1)

**Proof.** A table supplies these labels. Pad the probes with redundant column ends if necessary. A smaller chain embeds in a larger one by rounding inputs up to old labels and embedding the old result, preserving endpoints. This lengthens runs. By induction the new interpretation is bounded by the embedded old one, using the old binder candidate at each rounded argument. Condition (1) follows from constancy on the jth interval and monotonicity thereafter. Compress all named values to consecutive ranks.

Conversely, for intermediate f and x in the interval ending at pᵢ set f x to the maximum of zero and all bⱼ with g ≤ f and j ≤ i. Set positive rows to ⊤ beyond the last interval and use the required endpoint rows. This monotone table has at most k probes. By (1) every annotated application bounds its table result. Each annotated lambda bounds every body at its probe. Induction therefore bounds the actual least interpretation by the annotations. The root is zero. ∎

---

## 4   Every level is necessary

Let P be D enclosed by k−1 unused binders. Apply the following closed function to D, with k occurrences of x in its body.

    Tₖ = (λx.x (x (… (x P)…))) D

**Theorem 3.** For every k ≥ 1 the minimum probe count for Tₖ is k and its minimum chain size is k+2. Both minima hold at once. Its encoding has 6k+18 bits.

**Proof of the lower bounds.** Write p and d for the labels of P and D, and R(q) = d q. By the lambda bound R(q) ≥ q q. A root proof forces R iterated k times on p to be zero. If q is the label of an unused wrapper around a term of label a, then q q ≥ a. Monotonicity thus keeps the first k−1 iterates positive. The start p is below ⊤ since R(⊤) = ⊤.

The sequence from p to its first zero strictly decreases. A nondecreasing adjacent pair would remain nondecreasing under iteration. Its k distinct outputs are finite entries of the one positive row d and hence force k probes. The start p and ⊤ give the two remaining labels.

**Matching construction.** Use labels 0 through k+1, the last being ⊤. For intermediate f and finite q put f q = max(f−1,q−1). Give positive rows the result ⊤ at argument ⊤. Keep both endpoint rows constant. D gets 1 and each wrapper increments that label, so P gets k. Starting at k, applying a fixed positive finite q as operator k times yields q−1. For q = 0 the result is 0. The outer lambda can therefore take label 1. Applying it to D gives zero. ∎

| k | BLC length | Minimum labels | An output sequence in row 1 |
|---|---|---|---|
| 1 | 24 | 3 | 1 → 0 |
| 2 | 30 | 4 | 2 → 1 → 0 |
| 3 | 36 | 5 | 3 → 2 → 1 → 0 |
| 4 | 42 | 6 | 4 → 3 → 2 → 1 → 0 |

The sequence includes the starting argument. These are separating examples. The theorem makes no claim that they are shortest at their respective levels.

---

## 5   A common obstruction

Let s be the least positive label with s 0 ≥ s. It exists since ⊤ qualifies. Labels at least s stay at least s under any suffix. Write κ(q) for the label of a fresh unused binder enclosing a value of label q. Thus κ(q) is the least positive a with a 0 ≥ q. If 0 < q < s then q 0 < q, so κ(q) > q.

Consider the following operators, using K(x) for λz.x. Injecting the unused binder is the important feature.

    A = λx.x (K(x))        B = λx.x (x (K(x)))
    C = λx.x (K(x)) x      D = λx.x x        E = λx.x x x

**Lemma 4.** For F in {A,B,C} with label f, every x ≥ f satisfies f x ≥ s.

**Proof.** Otherwise take the largest x ≥ f with f x < s. At x ≥ s the body of each F has head x and stays at least s, impossible. Thus x < s. By maximality both f κ(x) and f s are at least s. Monotonicity gives x κ(x) ≥ s and x s ≥ s. The first inequality suffices for A and survives a further operand for C. For B it yields x (x κ(x)) ≥ x s ≥ s. This contradicts the binder inequality in all three cases. ∎

**Lemma 5.** Neither D F nor F V admits a root proof for F in {A,B,C} and V in {D,E}.

**Proof.** The label of D F is at least f f ≥ s. For the other order let v be the positive label of V and suppose f v = 0. Then κ(v) > f, since κ(v) 0 ≥ v. By Lemma 4, f κ(v) ≥ s, hence κ(v) κ(v) ≥ s. As V duplicates its input, v κ(v) ≥ s, also for the extra application in E.

This suffices for A and C. For B we also need v s ≥ s. Both s s and (s s) s are at least s, proving this last bound. The body of F at v therefore has label at least s, contradicting f v = 0. ∎

The argument uses finiteness to take a last bad input and totality of the order to force the strict increase of κ below s. It does not exclude proofs in arbitrary finite partially ordered algebras.

### Why head steps matter

Write d for the label of D. Put I = λx.x and U = D (K(D) I). Then U returns to itself in two head steps. If U had label zero, d 0 would be zero, hence κ(d) > d. Writing i for the label of I gives κ(d) i ≥ d i ≥ i i ≥ i. Thus U has label at least d i ≥ i > 0, a contradiction. Every finite head cut returns eventually to U. But a single contraction inside its operand produces D D, certified in Section 2. Allowing arbitrary preliminary reduction changes the question.

---

## 6   Five programs, two kinds of failure

Of the applications in Lemma 5, five have length 25. Here we verify their actual divergence and determine which failures survive head reduction.

| Term | Binary encoding | Head behaviour | Chain proof after a cut |
|---|---|---|---|
| D B | 0100011010000110011000110 | Growing | Never |
| D C | 0100011010000101100011010 | Period 2 | Never |
| A E | 0100011000110000101101010 | Period 2 | After one step |
| B D | 0100011001100011000011010 | Period 3 | After one step |
| C D | 0100010110001101000011010 | Period 1 | After one step |

**The growing computation.** Define X₀ = B and Xₙ₊₁ = Xₙ (K(Xₙ)). Each Xₙ reaches B. Indeed Xₙ₊₁ first exposes B (K(Xₙ)), then B applied to that wrapper returns Xₙ in two contractions. Now D B reaches B B, and each round runs

    B Xₙ  →  Xₙ Xₙ₊₁  →*  B Xₙ₊₁.

These nonempty finite rounds continue forever. Since Xₙ reduces to B, its label is at least b, the label of B. Every checkpoint B Xₙ has label at least b b ≥ s. A zero at any earlier cut would persist to that checkpoint by Proposition 1.

**The short loop.** Section 1 gives the cycle of D C. At its repeated checkpoint C (K(C)) C, the wrapper label κ(c) is at least c whenever c < s. Lemma 4 then applies. If c ≥ s the head is already persistent. In either case the checkpoint has label at least s, excluding every finite cut.

**The other three.** Their first reducts are E (K(E)), D (D (K(D))) and D (K(D)) D. The first two return to themselves in two and three contractions respectively. The third reaches D D in two more steps. Use labels 0,1,2,⊤. For the first reduct set rows 1 and 2 on finite arguments constantly to 0 and 1 respectively. For the other two use the construction of Theorem 3 at k = 2. In both tables positive rows at ⊤ give ⊤. Direct evaluation gives zero on the stated reducts.

---

## 7   Establishing minimality by enumeration

**Theorem 6.** The shortest closed BLC terms that diverge without a root certificate have 25 bits. Exactly five at that length do so. If arbitrary finite head prefixes are allowed, the shortest length remains 25 and exactly two examples remain.

**Exhaustion.** Generate each tree of size n under m binders once. A variable exists precisely when 2 ≤ n ≤ m+1, with zero-based index n−2. Recurse on n−2 under m+1 for a lambda. For an application split n−2 into two ordered parts of at least two bits and generate both children at depth m. The cases are disjoint by the prefix encoding. The resulting counts agree with the enumeration in [3,4].

Run at most 32 head steps. Accept only actual returns as halting evidence. For the others evaluate the following four tables, retaining a proof only at zero. Each row vector below lists the results at every argument, including ⊤. The bottom and top rows are implicit.

| Table | Row 1 | Row 2 |
|---|---|---|
| P | 0 0 2 | — |
| R | 0 0 3 3 | 1 1 3 3 |
| L | 0 0 3 3 | 0 1 3 3 |
| J | 0 0 2 3 | 1 1 2 3 |

| Bits | All closed terms | Returns | Certified zero | Residual |
|---|---|---|---|---|
| 4–24 | 19,048 | 19,027 | 21 | 0 |
| 25 | 14,334 | 14,315 | 14 | 5 |
| Total | 33,382 | 33,342 | 35 | 5 |

The five residual encodings are exactly those of Section 6. Proposition 1 handles the certified zeros. Lemma 5 excludes every finite table at the root on the five residuals. Section 6 resolves divergence and all finite cuts. This proves the claimed minimum, subject to the finite enumeration. ∎

The standalone checker uses structural recursion, direct substitution and all columns at each binder. It needs no SAT solver, compressed proof ledger or prior census. A run limit contributes no mathematical inference.

---

## 8   Mechanizing the impossibility argument

The order problem of Section 3 asks whether a table exists within a probe budget. For a negative result independent of that budget, we instead generate a finite list of necessary inequalities. The model may contain arbitrarily many unnamed values. A contradiction on the named values suffices.

### Ground instances

Name the labels of closed subterms and of the operator and operand at each observed application. Include 0, the threshold s of Section 5, and h, the greatest a with a 0 = 0. Then h < s. An observed application y = f x has y > 0 if f > h, and y ≥ s if f ≥ s. A lambda g with a positive body value at 0 must exceed h. When g < s its body at 0 must be strictly below g.

Instantiate each original closed lambda at zero and the closed subterm labels. Instantiate newly exposed lambdas at zero. Each body instance b at q supplies the implication

    f ≥ g  and  x ≥ q   ⇒   y ≥ b       for every observed y = f x.

These constraints may lose information, but every actual table satisfies them. We include the proposed root equation with zero.

### A last bad argument

For each original lambda g, name the value g g. Either g g ≥ s, or there is a largest c ≥ g with g c < s. In the latter case the body at c is below s. For any observed y = f x with f ≥ g and x ≥ g, require

    y ≥ s   or   (g g < s  and  x ≤ c).

This follows directly from monotonicity and the maximality of c. The guard x ≥ g matters. Without it, a large diagonal entry would incorrectly constrain earlier columns. Adding these conditional witnesses makes the proof of Lemma 4 accessible without identifying its three example terms in the implementation.

### Extra instances and trust

A final pass follows two more rounds of observed applications whose operator name denotes a known lambda. It also compares observed applications coordinatewise. We solve the resulting order formula with Z3 [7]. Unsatisfiability excludes every finite chain. Satisfiability leaves the question open. An exclusion is never used as evidence for divergence. A terminating term necessarily lacks a zero proof too.

---

## 9   A larger test of the two searches

We reused a fixed panel of 12,000 weak-head divergers from the Lambweh proof ledger through 41 bits [8]. The panel is sampled from known difficult cases. It is not a uniform sample of all closed terms. At most one probe certifies 5,877. At most two certify 7,998. We processed the 4,002 remaining inputs by increasing BLC size, breaking ties lexicographically.

| Outcome on these 4,002 inputs | Count |
|---|---|
| Minimum of three probes | 385 |
| Minimum of four probes | 18 |
| Excluded by ground inequalities | 1,520 |
| Further exclusions by the last bad argument | 1,171 |
| Further exclusions by extra instances | 525 |
| No proof through four probes, larger budgets open | 383 |

**Frontier results.** Exclusion counts are incremental in the listed order. Every input was already known to diverge. These are classifications of proofs at the root.

For the 385 three-probe winners, the minimum label counts at that budget are four for 106 inputs, five for 201, six for 71 and seven for seven. The first is a 34-bit term. The four-probe winners split 5, 8 and 5 across five, six and seven labels. These minima concern the least successful probe budget. Allowing extra probes can change the label minimum.

### Two resources can trade places

One example from the earlier panel has encoding

    01000101000101001010110001001101000011010

It requires six labels at two probes and only four at three. No single probe succeeds, and three labels admit at most two probes because only one intermediate row is available. The two resource pairs (2,6) and (3,4) are incomparable. The downloadable tables allow both upper bounds to be checked by direct interpretation. The lower bounds use Theorem 2.

### Open problem

Does existence of a finite-chain proof admit a decision procedure when neither resource is bounded? Enumerating probe budgets eventually finds every positive witness. The necessary inequalities prove many exclusions, but we have no completeness argument for them. The 383 open instances provide concrete tests for stronger methods.

---

## 10   Context and reproducibility

### Related work

We use the weak-head observation of lazy lambda calculus [2] with the binary encoding and size discipline of [1,3,4]. Our finite chains are abstract interpretations in the sense of using ordered abstract values to establish a concrete property [5]. Endrullis and Zantema [6] search for nontermination certificates via finite tree automata and satisfiability. Here the object is one closed term, the reduction strategy is fixed, and the unknown operation must obey a binder inequality for every input label. The distinction between test count and chain size comes from that inequality.

An earlier Lambweh example [8, note 2] defeats a broader class of finite tables by synchronizing two growing stacks. The present 25-bit minimum concerns the narrower class of chains monotone in both coordinates. It implies no corresponding minimum for the broader class or for general nontermination provers.

### Artifact

The [Lambweh repository](https://github.com/rain-1/lambweh) contains the code, individual certificates, exclusion classes and input order. Run the following in the repository root with Python 3.10 or later. Only the last command requires Z3 for these checks. The experiments used z3-solver 5.5.0.0.

    python3 tiny_chains.py
    python3 three_probes.py
    python3 three_probes.py --audit

The first command checks the finite enumeration. The second replays positive certificates. The third also checks negative order queries and unrestricted exclusions. The proofs above are mathematical arguments, without proof-assistant formalization. The solver is trusted for the reported large-panel exclusions.

### References

[1] J. Tromp. [Binary Lambda Calculus](https://tromp.github.io/cl/Binary_lambda_calculus.html). Encoding and program size.

[2] S. Abramsky. [The Lazy Lambda Calculus](https://www.cs.ox.ac.uk/files/293/lazy.pdf). Online manuscript, §2.

[3] K. Grygiel and P. Lescanne. [Counting Terms in the Binary Lambda Calculus](https://arxiv.org/abs/1401.0379). 2014.

[4] OEIS Foundation. [A114852](https://oeis.org/A114852). Closed terms by binary length.

[5] P. Cousot and R. Cousot. [Abstract interpretation](https://www.di.ens.fr/~cousot/COUSOTpapers/POPL77.shtml). POPL, 1977.

[6] J. Endrullis and H. Zantema. [Proving Looping and Non-Looping Non-Termination by Finite Automata](https://arxiv.org/abs/1505.00478). 2015.

[7] L. de Moura and N. Bjørner. [Z3, an efficient SMT solver](https://www.microsoft.com/en-us/research/publication/z3-an-efficient-smt-solver/). TACAS, 2008.

[8] Lambweh project. [Research notes and proof ledger](https://github.com/rain-1/lambweh/tree/master/reports). Notes 2 and 74–82.
