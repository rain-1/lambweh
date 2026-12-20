# Five 25-bit divergers outside every finite monotone chain

The smallest failure in the two-probe sample was `0100011010000101100011010`. Adding a third probe failed too. In fact **no number of probes or labels suffices**, even after an arbitrary finite prefix. It enters a two-step head cycle. An exhaustive search through this size gave four companions, including a growing computation with the same permanent obstruction.

The [paper](../output/pdf/finite-chains.pdf) gives the argument in context. This note gives the proof and minimum check independently of the 4,002-case experiment.

## Evaluation and claim

Use Tromp BLC and weak head, call by name. Contract one leftmost head redex per step and halt on an unapplied lambda. Interpret closed terms in finite chains with distinct endpoints 0 and ⊤. Application, written by juxtaposition even on labels, is monotone in both inputs with 0 q = 0 and ⊤ q = ⊤. Variables read their environment. The label of a lambda is the least positive f with f q ≥ B(q) everywhere, where B is its body label with parameter q. The body inequality and monotonicity on the remaining spine imply that a head step cannot increase the label. This uses the substitution identity, by structural induction. A zero excludes any return since lambdas are positive.

Write K(U) = λz.U for fresh z and put

    A = λx.x (K(x))           D = λx.x x
    B = λx.x (x (K(x)))       E = λx.x x x
    C = λx.x (K(x)) x

Exactly five closed divergers of length at most 25 bits have no such proof on their original syntax. All five have length 25. Exactly two resist a proof after every finite head prefix.

| BLC | Term | Head behaviour | First successful cut |
|---|---|---|---|
| 0100011010000110011000110 | D B | grows | none |
| 0100011010000101100011010 | D C | period 2 | none |
| 0100011000110000101101010 | A E | period 2 | 1 |
| 0100011001100011000011010 | B D | period 3 | 1 |
| 0100010110001101000011010 | C D | period 1 | 1 |

## The last bad input

Let s be the smallest positive label such that s 0 ≥ s. It exists since ⊤ qualifies. Labels at least s stay at least s under any suffix. Write κ(q) for the least positive u with u 0 ≥ q. This is precisely the label of an unused wrapper around q. For 0 < q < s we have q 0 < q, so κ(q) > q.

**Lemma.** If F is A, B or C and f is its label, then f x ≥ s whenever x ≥ f.

Otherwise take the largest x ≥ f such that f x < s. We have x < s since the body has head x. Then both κ(x) and s exceed x. Maximality gives f κ(x) ≥ s and f s ≥ s, hence x κ(x) ≥ s and x s ≥ s. This suffices for all three bodies. In B, x (x κ(x)) ≥ x s ≥ s. In C, x κ(x) stays above the threshold on the extra argument. Each contradicts f x < s.

Thus D F has label at least f f ≥ s. Also F V cannot get zero for V in {D,E}. If f v = 0 then κ(v) > f since κ(v) 0 ≥ v > 0. So f κ(v) ≥ s. Consequently κ(v) κ(v) ≥ s, and v κ(v) ≥ s by duplication and persistence. Similarly v s ≥ s. All three possible bodies of F at v therefore reach at least s, a contradiction.

## What happens after a head step?

D C reaches C C and then the following loop.

    C (K(C)) C → K(C) (K(K(C))) (K(C)) C → C (K(C)) C

At the checkpoint, c ≥ s suffices by persistence. Otherwise κ(c) > c, so the lemma again places the checkpoint above the threshold. No earlier zero is possible since every cut eventually reaches that checkpoint.

For D B set X₀ = B and Xₙ₊₁ = Xₙ (K(Xₙ)). Each Xₙ reaches B. Indeed Xₙ₊₁ first exposes B (K(Xₙ)), then reduces in two more steps to Xₙ. The cost of reaching B is therefore t₀=0, tₙ₊₁=2tₙ+2, or 2(2ⁿ−1). D B reaches B B, then each round is

    B Xₙ → Xₙ Xₙ₊₁ →* B Xₙ₊₁.

The rounds are nonempty and finite. Each Xₙ has label at least b because it reaches B, so the checkpoints have label at least b b ≥ s. This again excludes every prefix.

The other first reducts are E (K(E)), D (D (K(D))) and D (K(D)) D. The first two repeat after two and three steps respectively. The last reaches D D in two more steps. Use labels 0,1,2,⊤ with intermediate rows (0,0,0,⊤) and (1,1,1,⊤) for the first. Change the first row to (0,0,1,⊤) for the other two. All three reducts get zero.

## Minimum and reproducibility

Run `python3 tiny_chains.py`. This [standalone checker](../tiny_chains.py) generates every closed tree through 25 bits by splitting the length between children, including an index exactly when it fits the binder depth. It checks encoding uniqueness, accepts only actual weak-head returns, then tests four explicitly listed tables at every argument value. Neither Z3 nor the ledger is involved.

| Bits | Terms | Returned | Zero proof | Remaining |
|---|---:|---:|---:|---:|
| 4–24 | 19,048 | 19,027 | 21 | 0 |
| 25 | 14,334 | 14,315 | 14 | 5 |

The remaining five are the terms above. The 32-step budget contributes no inference. Run `python3 -m unittest test_chain_barrier` for the count cross-check, early rounds and solver comparisons. The proofs are mathematical arguments, without formalization.

The restriction to chains monotone in both arguments is important. [Note 2](02-balanced-stacks.md) treated a different, more permissive proof system. Neither minimum here is claimed for arbitrary finite preorders. The [companion note](82-chain-barrier.md) describes the automatic method.
