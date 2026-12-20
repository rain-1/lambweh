# A comparison that proves its own recurrence

*Lambweh note 114 · Rows 12 and 29 of the [46-bit input panel](../results/stacks/remaining46.csv)*

Both programs diverge already at call-by-name weak head. The [search](../tower_induction.py) uses the compatible-reduction progress theorem of [note 109](109-stack-induction.md). Every outer advance starts with a head contraction. Subsequent reductions may occur inside operands. Any additional stack behind the exhibited call is immaterial. Write $Kxy=x$, $Ix=x$. No η rule is used.

## Row 12 · The diagonal is needed to prove the off-diagonal

    source = (λx.x x x) F
    F x y = y (y (K y)) x I y
    A₀ = F            Aᵢ₊₁ = Aᵢ (K Aᵢ)
    Bᵢ = K Aᵢ

The asymmetric law is

$$ A_i B_j \to^*
\begin{cases}
F B_j & i\le j,\\
B_j & i>j.
\end{cases} $$

In particular $A_{i+1}\to^* F B_i$. **This last formula is itself a consequence of the comparison.** Using it without an induction order would risk a circular proof.

Order the pairs by $(\max(i,j), i+j)$ lexicographically. At zero on the left the law is immediate. For $(i+1,j)$ the diagonal $(i,i)$ is earlier, so

$$ A_{i+1}B_j \to^* F B_i B_j\to^* A_j B_i I B_j. $$

The reversed pair $(j,i)$ is earlier too. When $i+1\le j$ the result becomes $B_i I B_j\to A_i B_j\to^* F B_j$. Otherwise it becomes $F B_i I B_j\to^* B_j$ by ordinary projection and identity steps. This establishes both cases.

From the source one reaches $F B_0 A_2$ with a suffix. Indeed $F F F\to F A_1 F I F\to F A_1 A_1 I F I F\to A_1 A_2 A_1 I A_1 I F I F$ and $A_1=F B_0$. Now

$$ F B_i A_{i+2}\to A_{i+2} A_{i+3} B_i I A_{i+2}
\to^* F B_{i+1} A_{i+3} B_i I A_{i+2}. $$

The live pair advances forever.

## Row 29 · An exceptional first row

    source = (λx.x (K x)) F
    F x = x (x x) (H x)
    H x y = y (y x I)
    A₀ = K F           Aᵢ₊₁ = H Aᵢ          J = H I

Here $A_i A_j$ reduces to $I$ if $1\le i\le j$, and to $F$ otherwise. We first prove the auxiliary laws

$$ A_i I\to^*F,\qquad J A_i\to^* A_i J,\qquad A_{i+1}J\to^*I. $$

For the first law the base is immediate and $H x I\to^* x I$. The second follows from $J x\to x(x I I)$ and $F I\to^*J$. For the third, $H x J\to J(J x I)\to^* J(x J I)$ for $x=A_i$. At zero the result reduces to $J J\to^*I$ since $J I\to^* I$. At positive index the preceding instance gives $J(I I)\to^* I$.

For the comparison, row zero gives $F$ and $A_{i+1} A_0$ also gives $F$. For positive $j$ expand to $A_j(A_j A_i I)$. Induct on the index sum. If $i+1\le j$ the reversed pair gives $F$, leaving $A_j J\to^*I$. Otherwise it gives $I$, leaving $A_j I\to^* F$.

The entry $F A_0$ advances to $F A_1$. For every $i\ge1$,

$$ F A_i\to A_i(A_i A_i) A_{i+1}\to^* A_i I A_{i+1}\to^* F A_{i+1}. $$

## How much of this was automated?

The two shapes of comparison, including the zero exception and the legal induction hypotheses, are built into `compare`. The search tries lifted combinators for the roles, then uses a bounded breadth-first search for each finite implication on opaque symbols. For row 12 the three implication costs are 0, 6 and 11. For row 29 the nine costs are 1, 4, 6, 17, 8, 1, 2, 7 and 4. Each appeal to a proved instance counts once. These numbers measure the path found, with no minimality claim. Neither row needs a concrete cutoff on its two indices.

[Input bits and replay parameters](../results/towers/proofs.json) · Run `python3 tower_induction.py`. Failure to instantiate the schemes leaves a term unclassified.
