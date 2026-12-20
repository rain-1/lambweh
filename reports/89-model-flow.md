# A table that proves nothing on its own

A four-label application table which **cannot prove any closed term divergent** adds 2,646 proofs to depth-zero flow on the [comparison panel](90-model-results.md). There is an infinite family where the combination provably beats both parent methods. The first member has 41 bits.

## What changes in the calculus

Use closed untyped lambda terms and weak head, call by name. One step contracts the leftmost head redex. An unapplied lambda halts. A proof excludes every finite return. Use the original syntax without simplification.

A finite monotone chain has endpoints 0 and ⊤, with constant application rows there and application monotone in both inputs. Variables read their environment. The label of a lambda is the least positive row bounding all body results, column by column. A zero proves divergence because substitution commutes with interpretation and contraction at the head cannot increase the label. We use a tuple of such interpretations, called a **colour** below.

Ordinary [flow](../flow.py) tracks sets of possible lambda closures. Each abstract call allocates an address using the callee lambda occurrence and the last k call sites. Different arguments can consequently share an address, which can invent a return. Keep both pieces and add the colour of the operand, evaluated with the colours already on the environment's addresses.

    call of λx.B on U in environment ρ
    q = (⟦U⟧₁(colours ρ), …, ⟦U⟧ᵣ(colours ρ))
    address = (lambda occurrence, last k calls, q)

In forwarding mode a variable operand reuses its address, which already carries exactly its colour. The old flow inclusions remain unchanged. The actual argument flows to the address, the body with that parameter flows to the call site, and each variable reads its address. No closure is deleted on the strength of a table result. This matters for trust. Even an unhelpful partition is safe if all those inclusions hold.

The [implementation](../model_flow.py) shares the old [model interpreter](../probe_order.py) across open operands and reuses the [flow checker](../check_flow.py). The finite sets of addresses, environments of bounded lexical length, sites and closures give a finite saturation problem. At saturation any concrete weak-head return induces an abstract return by induction on its finite evaluation tree. In the application case the operator result supplies the call, the operand inclusion makes every demanded thunk result available at the formal, and the body inclusion delivers the result. Hence an empty root rules out a finite return.

## Two subsumptions for the price of one

Fix the allocation mode (ordinary or variable forwarding) and k. Ignore work limits throughout this section.

1. **Every proof by ordinary flow at this depth survives.** Erase the colours from a refined derivation of a possible return. Every rule projects to its old counterpart, including forwarding. Hence no new return can arise. The same projection proves that adding another colour coordinate preserves proofs.
2. **Every root zero in a constituent table survives.** For that coordinate, give each expression site its label in its address environment and each address its stored label. Maintain that every arriving lambda closure has label at most the receiving bound. A literal lambda gives itself. A variable reads exactly its address bound. If a call's operator site has bound f, the arriving closure has label g ≤ f. At operand label q the body is bounded by g q ≤ f q. The argument and body edges therefore preserve the invariant. A zero root cannot receive a positive lambda.

In particular, at depth zero a product of the original six tables contains all six of their root proof sets as well as ordinary flow's set. The implementation uses work limits, so a product may exhaust its budget even when one constituent is cheap.

For full β-normalization the [second engine](../nf_flow.py) does the same address split, using top for a fresh rigid variable. A neutral application still requires normalization of its operand, and quoting a lambda still requires normalization of its body on a fresh variable. The final closure checks for these obligations remain in force. Full failure can coexist with a weak-head return. The separation below concerns weak head.

## The useless table

| Function / argument | 0 | 1 | 2 | 3 |
|---|---:|---:|---:|---:|
| 0 | 0 | 0 | 0 | 0 |
| 1 | 0 | 1 | 2 | 3 |
| 2 | 1 | 2 | 3 | 3 |
| 3 | 3 | 3 | 3 | 3 |

Every positive pair gives a positive result, and every lambda is positive. By induction on closed syntax the root can never be zero. Nevertheless, row 1 is identity, row 2 is successor capped at 3, and these are useful distinctions. This is model 6 in the implementation.

Write

    I = λx.x                    D = λx.x x
    K(X) = λz.X                 C = λx.x (K(x)) x
    H₀ = D                      Hₙ₊₁ = λz.Hₙ (I z)
    Pₙ = (λh.h I (h C)) Hₙ

Here z in K is fresh, and applications associate to the left. The size of Pₙ is 41 + 12n. The first encoding is `01000101100010011000010110001101000011010`.

**Theorem.** A single successor coordinate at depth zero proves every Pₙ divergent. No finite monotone chain proves any Pₙ zero, even after any finite head prefix. At each fixed k, ordinary and forwarding flow admit a possible return for every n ≥ k. The witness may depend on k.

### Why the combination succeeds

The labels of I, C and K(C) are respectively 1, 2 and 3. Indeed the four K labels are 1, 2, 3, 3 and the body of C gives 0, 2, 3, 3. D and every Hₙ have label 2, since I z preserves the label of z.

Follow the flow inclusions. The two H calls supply I and C separately. Each wrapper forwards through its own identity without mixing colours 1 and 2. At D the first call produces I via I I. The second requires C C.

To see precisely what happens there, name the closure for K(C) by U and the closure for K(U) by V. In the following equations a call on an expression refers to the set of closures that can return. At C the only parameter arriving at address 2 is C, and the only one at address 3 is U.

    C C  = (C U) C
    C U  = (U V) U
    U V  = C

These inclusions close with C U empty. U returns its captured C and ignores V. Thus C U only demands C U again and C C has no result. There is no obligation to call V. This is a closed assignment of possible values, so the least saturation is contained in it. The two occurrences of the identity call in the outer expression cannot pollute one another either. I I binds at 1, while the final identity receives h C at 3, with no possible value. The root stays empty. This argument uses a single colour coordinate and no call history.

### Why the table family fails, even after a cut

Here is a self-contained version of the obstruction from [note 81](81-five-at-25.md). In any finite monotone chain let s be the smallest positive label with s 0 ≥ s. Once a label reaches s, no suffix takes it below s. Write κ(q) for the label of K at q, so κ(q) 0 ≥ q. For 0 < q < s we have q 0 < q and therefore κ(q) > q.

Let c label C. We claim c x ≥ s whenever x ≥ c. Otherwise choose the largest x ≥ c with c x < s. The body lower bound c x ≥ (x κ(x)) x forces x < s by persistence. Both κ(x) and s exceed x. Thus c κ(x) and c s are at least s by maximality. Hence x κ(x) ≥ s and the body lower bound contradicts c x < s.

Put Vₙ = Iⁿ C. A head evaluation of Pₙ goes through Hₙ I applied to Hₙ C, then Hₙ C, then D Vₙ. It reaches C Vₙ and the following cycle.

    Vₙ (K(Vₙ)) Vₙ
      →* C (K(Vₙ)) Vₙ
      →  K(Vₙ) (K(K(Vₙ))) (K(Vₙ)) Vₙ
      →  Vₙ (K(Vₙ)) Vₙ

The label v of Vₙ is at least c. If v ≥ s, the checkpoint is at least s. Otherwise κ(v) > v ≥ c, so v κ(v) ≥ c κ(v) ≥ s. The same checkpoint recurs forever. Head contraction never increases the interpretation, so every finite prefix has positive label. This proof allows arbitrarily many probes and labels.

### Why fixed call history fails

The first H call carries the distinguished identity to D. Thus D can return I and the outer application must activate h C. On this second path, the same n internal application sites lead into D. For n ≥ k, the two parameter addresses of D coincide. All operands on that path are lambdas or applications, so forwarding does not change this merger. Both occurrences of x in x x may now receive I again. The abstract second call may return I and the entire expression may return I. This is a finite derivation of a spurious result. Additional time cannot remove it.

### Four labels are minimal for one coordinate at depth zero

Already P₀ requires four labels for this allocation rule. Let i, c and u be the labels of I, C and K(C). If i = c the preceding false return at D applies. If c = u, the address of x in C C also receives K(C) from the call x (K(x)). Choosing that wrapper as operator permits the inner application to return any value in the captured address, including the wrapper itself. Applying it once more can return C. Thus both i ≠ c and c ≠ u are necessary.

Two labels cannot distinguish the lambdas. In a three-label chain 0, 1, 2, if c = 2 and u = 1 then 1 applied to 0 must give 2. Row 1 would be constant top and every lambda would have label 1. If c = 1 then 1 applied to 2 must be 2, by the body of C at top. For i ≠ c we would need 1 applied to 1 to be zero, since otherwise row 1 already bounds identity. But u = 2 then makes the body at 1 equal to (1 2) 1 = 2, a contradiction. This proves minimality among single finite monotone chains. Products and arbitrary partitions are different questions.

## Reproduction

Run `python3 -m unittest test_model_flow`. The [tests](../test_model_flow.py) check n from 0 to 6, all depths through n in both ordinary modes, all two- and three-label monotone tables at P₀, and replay for both evaluation conventions. On these seven n values the refined depth-zero proof has 28 + 12n active sites. The proof above establishes the separation for all n. The measured site count is a finite check.

The [next report](90-model-results.md) measures these and other coordinates on the archived panels and searches the 45- and 46-bit frontiers.
