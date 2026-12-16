# Five tiny divergers and a sharp four-label bound

*16 December 2026 · Lambweh note 1*

Five 37-bit programs reached ten million steps without exposing a lambda. The smallest observed peak argument stack was 47 and the largest was 1,686,290. All five diverge. Four proofs can be read straight from the syntax tree. The fifth has a four-label proof, and we can prove that three labels are insufficient for that particular method.

## The common shape

Application associates to the left. We count a step only when contracting the head redex of a closed term. An unapplied lambda halts immediately. Set

    D = λx. x x
    I = λw. w
    J = λz. I
    K y = λz. y        with z fresh
    F = λx. x (λy. B)

Each input is D F, so its first step is F F. Only B changes.

| Case | B | Peak argument stack after sampling 10 million steps |
|---|---|---:|
| 1 | y (x (x (K y))) | 297 |
| 2 | x (y (x (K y))) | 378,306 |
| 3 | x (y J y) | 47 |
| 4 | x (x (K y) y) | 1,686,290 |
| 5 | x (K y) (x y) | 23,239 |

[Original bit strings and traces](../results/frontier.jsonl) are in the same order. Stack size plays no part in the proofs.

## Four cases by inspection

Call an occurrence guarded if the path from the body of its own binder to that occurrence passes through strictly more applications than lambdas. Exclude its own binder. Check every occurrence, including repeated uses of a variable. Define

    w(x)     = 0
    w(λx.M)  = 1 + w(M)
    w(M N)   = max(0, w(M) − 1, w(N) − 1).

**Proposition.** A closed term in which every occurrence is guarded and whose weight is zero diverges.

Take a head redex (λx.M) A. Its weight is max(w(M), w(A) − 1). Each substituted copy of A contributes its weight plus one for each enclosing lambda in M and minus one for each enclosing application. This contribution is at most w(A) − 1 because the replaced occurrence was guarded. At every application the independent zero in the maximum was already present in M. More formally, expand the maximum at the root into one summand per leaf and one per zero floor. Only the leaf summands for x change. Consequently

    w(M[x := A]) ≤ max(w(M), w(A) − 1).

Trailing applications preserve the inequality. Moreover A is closed, so its internal binding paths do not change. Binding paths of all surviving occurrences in M and in trailing arguments are unchanged too. This proves preservation of guardedness. Since a closed term of weight zero cannot be a lambda, the next head contraction is always possible. ∎

In cases 1, 2, 4 and 5 the occurrences under K have at least two applications above them inside B. Each x crosses the binder of y but at least two applications on its way to the binder of x. In all four cases w(B) = 0, w(F) = w(D) = 1 and w(D F) = 0. The condition matters. I I has weight zero but halts in one step.

## Case 3 and the identity hidden inside J

The occurrence of w in I is unguarded. Use a preorder of labels with zero reserved for impossibility of a return. No positive label may lie below zero. Each lambda receives a positive label, possibly depending on the labels of its free variables. Application is a table that is monotone in the **function** argument. The label of a lambda body, with the parameter assigned label a, must be at most the table entry for the lambda applied to a.

These conditions imply that any finite evaluation returns a closure whose label lies below the expression's label. To see this, use environments of suspended arguments, with each suspension labeled by the expression in its captured environment. Induct on the finite evaluation derivation. A lambda returns itself. Looking up a variable forces its suspension, to which induction applies. For application the function returns a closure with label below the function expression's label. The argument is bound without evaluation. Apply induction to the body, then the body inequality, then left monotonicity. As every returned closure is a lambda, a zero root label rules out a finite derivation.

Write G(x) = λy. x (y J y). We label F F after the first step. Take the flat preorder, where zero is below everything and the three other elements are pairwise incomparable. Give J, I, F labels 1, 2, 3 respectively. The labels of G for inputs 0, 1, 2, 3 are 3, 1, 2, 3.

| Function ↓ / argument → | 0 | 1 | 2 | 3 |
|---|---:|---:|---:|---:|
| 0 | 0 | 0 | 0 | 0 |
| 1 | 2 | 2 | 2 | 2 |
| 2 | 0 | 1 | 2 | 3 |
| 3 | 0 | 2 | 2 | 0 |

The key identity in this algebra is **(y 1) y = y**. Read column 1, then apply each resulting row to the original y. Thus G(x) has the same behavior as x for nonzero x. At x = 0 its body has the least label, so choosing 3 is safe. The four labels of x G(x) give row 3. The final entry 3 applied to 3 is zero. This identity is specific to the table and is not a beta equation between arbitrary terms.

## Why three labels cannot suffice

Fix the syntax F F above, with one interpretation per syntactically identical lambda and free-variable assignment, as in [the checker](../algebra.py). Allow any preorder satisfying the conditions just given. Write f, i, j for the labels of F, I, J. We require f f = 0. The lambda inequalities give

    a ≤ i a,      i ≤ j a,      x G(x) ≤ f x,      x ((y j) y) ≤ G(x) y.

Both i and j differ from f, by applying the first two inequalities at f. Suppose there are at most three labels including zero. Then i = j = c, the only other positive label. We cannot have c ≤ f, since c f is above c but would have to lie below f f = 0. Hence c a = c for every a, because c a is above c and neither zero nor f can be above c.

Now c G(c) ≤ f c forces f c = c. Also f G(f) ≤ f f forces G(f) = f. Substituting x = y = f in the last inequality gives

    c = f ((f c) f) ≤ G(f) f = f f = 0,

a contradiction. Four labels are therefore optimal **at this cut in the execution and within this certificate language**. This says nothing about shortest proofs in other systems or at later cuts.

## Replay

Run `python3 audit.py` in the checkout to check all five stored certificates. [Weight](../weight.py) is a direct syntax traversal. [Table synthesis](../synthesize.py) uses Z3, but the stored proof can be checked using only Python. To repeat the search with the solver installed, run

    python3 resolve.py --term 0100011010000110000111001011000001010

The minimality argument above is independent of solver timeouts.

## Postscript at 39 bits — an extra lambda changes the algebra

A close relative, `010001101000011000011100101100000001010`, replaces J by L = λu.J. Now T(y) = y L y no longer has the old table identity. The prover found an eight-label certificate by fixing a preorder with bottom and top and making the intermediate labels incomparable. Eight is an upper bound. Here is a second proof that explains why the example works.

Let G(x) = λy.x (T(y)), F = λx.x G(x), A₀ = F and Aₙ₊₁ = G(Aₙ). For any z,

    Aₙ z →ⁿ F (Tⁿ(z)).

The small calculation T(L) →* I, T(I) →* J and T(J) →* J means that for m ≥ 2, Aₘ L beta-reduces to F J and then to I. Thus T(Aₘ) = Aₘ L Aₘ reduces to Aₘ. The orbit of L has reached a fixed point.

Now F Aₙ takes a head step to Aₙ Aₙ₊₁, then n steps to F (Tⁿ(Aₙ₊₁)). At n = 0 there is no T to remove. Otherwise n+1 ≥ 2, so internal contractions give F Aₙ₊₁. If the original cost were finite, every round would strictly reduce it. This uses the head-cost argument in [note 4](04-replacing-a-stack.md). The infinite chain proves divergence.

The same argument works for **any closed L** for which F applied to Tᵐ(L) beta-reduces to I for every m ≥ 2. An easy sufficient test is that T²(L) reaches a fixed point J′ under T and F J′ reduces to I. The current automatic proof for the 39-bit case is the checked table, not a search for such fixed points.
