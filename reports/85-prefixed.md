# The five remaining cases and the first place a closure stops growing

All five [remaining ledger terms](84-saturation.md) are outside the entire finite-chain hierarchy on their original syntax. The 39-bit example stays outside after **every** finite head prefix. A common method works on all five. Pick a captured abstraction from the program, treat it as a function of its environment, and ask where it first stops increasing its input.

## Conventions

Evaluation is weak head, call by name. Contract the leftmost head redex. Stop at an unapplied abstraction. There is no η step. Use a finite chain with distinct endpoints 0 and ⊤. Application on labels is monotone in both arguments with constant endpoint rows. Variables read their environment. The label of a lambda is the least positive f such that f q covers its body value at q for every q. A head step cannot increase the interpretation by substitution and monotonicity. Thus a zero proves divergence. Failure of all these proofs by itself says nothing about whether the term diverges.

As in [note 83](83-compression.md), we can truncate at the least positive s with s 0 ≥ s, clipping outputs to s. A zero proof survives this operation, by induction on syntax. Thus every intermediate positive x satisfies x 0 < x.

Write I = λx.x and D = λx.x x, with labels i and d. Write K(X) = λz.X for fresh z and L(X) = λy.y X. Use lower case for labels, including κ and ℓ for the maps induced by K and L. In particular

    i x ≥ x          d x ≥ x x          κ(x) 0 ≥ x          ℓ(x) y ≥ y x.

Application associates to the left. For a captured term C(x) and lower bound b let p be the least q≥b with C(q)≤q. This is a **prefixed point**. Top qualifies. The two facts we need are C(p)≤p and C(x)>x whenever b≤x<p.

## A. The 39-bit term

The term `010001101000011001010011000000110111010` is the case n=1 of the following family, for n≥1.

    C(X) = Kⁿ(L(X))
    R(X) = K(X) C(X) X
    F    = λx.x (R(x))
    Aₙ   = D F

After the first step, put Q = R(R(F)). Each round is

    F F → F (R(F)) → R(F) Q → F F Q.

This grows forever because the round works with any existing suffix.

**Claim.** Every Aₙ and every finite head reduct has positive value in every chain.

Take the first prefixed point p of C above or equal to zero. Set a=ℓ(p). Since κ is extensive after truncation, 0<a≤p. Moreover p 0 ≥ a, and

    a a ≥ a p ≥ p p ≥ p 0 ≥ a.

Thus any two labels at least a give an output at least a. Write f for F's label. Since R(x)≥x x, we have f a≥a.

Suppose there is some x≥f with f x<a. Take the largest such x. Necessarily x<a≤p, so C(x)>x. Maximality yields f C(x)≥a. Then

    κ(x) C(x) ≥ f C(x) ≥ a
    R(x) ≥ a x ≥ x p ≥ f a ≥ a
    f x ≥ x R(x) ≥ f a ≥ a.

This contradiction proves f x≥a for all x≥f. In particular f f≥a. Also R(f)≥a directly since R(f)≥f f. Consequently Q has label at least a. Every checkpoint F F followed by any number of copies of Q stays at least a. Every finite cut eventually reaches one of those checkpoints, proving the claim. The actual number a can depend on the table.

The extra argument x in R was the obstacle in [note 84](84-saturation.md). The bound a survives it because a x ≥ x p. A bare lower bound on the square would not give that.

## Four cases at 41 bits

Here are the terms in ledger order. F, G and H are local to their row. The [machine-readable record](../results/probes/complete.json) gives the BLC codes in order A, B, C, E, J.

| Case | Term | F | Captured abstraction |
|---|---|---|---|
| B | F D | λx.x (G(x)) x | G(X) = λy.I (y I X) |
| C | D F | λx.x (I (H(x))) | H(X) = λy.y I y X |
| E | D F I | λx.x I (L(x)) x | L(X) = λy.y X |
| J | I I D F | λx.x (L(x)) x | L(X) = λy.y X |

### Operational divergence

* B reaches D D D in eight steps. This reproduces itself in one step.
* For C put W(X)=I (H(X)), U=W(F) and V=W(U). After three steps the term is U V. In seven more it reaches U V F, since U V reduces to V I V F and V I reduces to U. The suffix grows.
* E reaches F F I, which returns to itself after eight steps.
* J reaches F L(F) F in four steps. The prefix F L(F) reduces in three steps to F L(F) L(F), adding another L(F).

The [tests](../test_chain_landmarks.py) check these exact recurrences on de Bruijn syntax.

### The common bound

Assume a zero proof. In all four cases f<i. In B, f d=0 but i d≥d>0. In C and J, f f=0 by head reduction. In E, f f i=0. Each is impossible for f≥i.

Let M stand for the captured abstraction in the row, and m for its label map. Let p be its first prefixed point above or equal to i. Thus p≥i and p≥m(p). We claim

    p ≤ i i.

Otherwise choose the greatest c with i c<p. It exists and c≥i by the contrary assumption. Since i c≥c we have c<p. Hence m(c)>c and i m(c)≥p by maximality.

In C this immediately gives f c≥c (i m(c))≥p. In B and J we have f c≥c m(c) c≥p c. In E the same conclusion follows from c i≥i and f c≥c i m(c) c. In these three cases p c≥m(p) c≥p, since c p≥p for L and c i p≥p for G. Thus in every case f c≥p, contradicting f≤i and i c<p.

### B and J

In both cases p d≥p. For B use p d≥g(p) d≥d i p≥i p≥p. For J use p d≥ℓ(p) d≥d p≥p p≥p.

In J this gives i i d f≥p f≥f>0. In B write z=g(d). Then z i≥i i d≥p and z z≥z i d≥p d≥p. Hence f d≥d z d≥z z d≥p d≥p. These contradict the proposed zeros.

### E

We have f i≥i i ℓ(i) i≥ℓ(i) i≥i i≥p. Therefore p f≥ℓ(p) f≥f p≥p. Also p ℓ(f)≥ℓ(f) p≥p f≥p. Now

    f f i ≥ f i ℓ(f) f i ≥ p ℓ(f) f i ≥ p f i ≥ p i ≥ p.

### C

First f i≥i. To see this put z=h(i). Then z i≥i i i i≥i. If z≥i we are done by f i≥i (i z)≥z. Otherwise z z≥z i z i≥i z i≥z i≥i, so i z≥z z≥i.

Next f p≥p. Indeed h(p) p≥p i p p≥p because p i≥i i≥p. Since p≥h(p), we get

    f p ≥ p (i h(p)) ≥ h(p) h(p)
        ≥ h(p) i h(p) p ≥ p h(p) p ≥ h(p) p ≥ p,

where h(p) i≥i i i p≥p. Consequently p f≥h(p) f≥f i f p≥i f p≥f p≥p.

Here is the useful propagation rule. If y i≥p then

    p y ≥ h(p) y ≥ y i y p ≥ p y p ≥ y p ≥ y i ≥ p.

Let u=i h(f) and v=i h(u). We have u i≥i i i f≥p f≥p. The rule gives p u≥p. Thus v i≥i i i u≥p u≥p, and again p v≥p. Finally

    u v ≥ h(f) v ≥ v i v f ≥ p v f ≥ p f ≥ p.

The term reaches U V, so a zero was impossible. Here the assumption f<i was obtained from the proposed root zero. We make no claim for arbitrary head cuts in C, B or J. In E the cycle excludes every head cut since a later zero would propagate back to the same checkpoint F F I.

## Automation and scope

[The prover](../chain_landmarks.py) extracts open abstractions with the single free index 0. For a used parameter it takes the first prefixed point above i, testing strict growth at the last argument sent below p by i. For an unused parameter it takes the first prefixed point above zero and uses the body at p with parameter zero as a further output threshold. It samples additional applications, body inequalities and maximal zero arguments. The selection heuristics affect coverage only.

The check assumes root zero and uses integer order constraints. For any proposed chain, the actual labels, prefixed points and last arguments would satisfy every generated implication. A last argument is used only when existence is witnessed. Unsatisfiability therefore excludes all finite chains. Satisfiability is inconclusive. The code does not match the five bit strings. The hand proofs above are separate from the solver and have no machine formalization.

Run `python3 chain_ledger.py` with z3-solver. It checks the joins of the earlier inventories and reruns the five exclusions. It reuses the earlier outcomes for the other rows. See [note 84](84-saturation.md) and [note 82](82-chain-barrier.md) for their audits. Run `python3 chain_landmarks.py 010001101000011001010011000000110111010` for one input.

Of the 12,000 known weak-head divergers, 5,877 need one probe, 2,121 need two, 385 need three and 18 need four. The other **3,599** are excluded for every finite number of probes. This completes the sample. It does not impose a universal four-probe bound, as [note 80](80-probes.md) already shows. [Note 86](86-operators.md) gives a separate generalization of the membership algorithm.
