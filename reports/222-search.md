# Constant towers and a self-applying triangle

*Lambweh note 222 · [Search and replay](../search222.py) · [46-bit panel](../results/round218/remaining46.csv) · [47-bit panel](../results/round219/open47.csv)*

Ten of the 107 open 47-bit sources admit divergence proofs with this search. Eight diverge already at weak head. The other two expose a lambda but have no full β-normal form. The search did not settle any of the nine open 46-bit sources. Counts refer to these input panels, before deduplicating against other searches.

| Proof | 47-bit `row` | Conclusion |
|---|---|---|
| Constant towers | 81, 84, 119, 558 | Weak-head divergence |
| Self-applying triangle | 104, 132, 561 | Weak-head divergence |
| Sharper grades | 428 | Weak-head divergence |
| Grades through a rigid head | 260, 387 | Full divergence |

Use left-associated application, fresh binders and β only. Weak head means call by name to the first lambda for closed terms. Full normalization asks if a β-normal form exists, including under lambdas.

We will take β steps anywhere, written $\to^*$, including inside operands. The key [cost lemma](212a-reverse.md#why-this-grammar-proves-divergence) says that any such sequence cannot increase a finite weak-head cost. In brief, simultaneously contract a disjoint set of marked redexes. If the first head redex is marked its cost has already been paid. Otherwise take that head step on both sides, then match the disjoint residuals of the marks, possibly duplicated. Induct on the original cost, with an exposed lambda as base case. Thus an infinite succession of rounds, each containing a forced head step, is impossible at finite cost. Additional arguments on the right cannot save a weak-head diverger.

## Two counters hidden in constant abstractions

Take $K(x)=\lambda z.x$, $I=\lambda z.z$ and define

$$
 F=\lambda x y.x\,y\,(x\,y\,(K(y))),\qquad
 C(x)=F\,(K(x)),\qquad D(x)=F\,x,\qquad A_i=C^i(F).
$$

The trick is that a wrapper C applied to a constant disappears. Indeed $C(x)\,y\to^* x\,(x\,(K(y)))$. Reducing under the binder for y gives $C(K(x))\to^* K(x)$, since the outer copy of $K(x)$ ignores its argument. Equivalently $D(K(K(x)))\to^* K(x)$.

**Transport lemma.** For any $i\ge0$ and y,

$$
 A_i\,y\to^* D(C^i(y)).
$$

At zero this is just syntax. At the next index we have $A_{i+1}\,y\to^* A_i\,(A_i\,(K(y)))$. The inner call reduces by induction to $D(C^i(K(y)))\to^*D(K(y))=C(y)$. The outer call now gives $D(C^i(C(y)))$ as required.

In particular $A_i\,A_j\to^*D(A_{i+j})$ and $A_i\,(K(A_j))\to^* A_{j+1}$. A call on a constant also returns a tower,

$$
\begin{aligned}
 D(A_i)\,(K(A_j))
 &\to^* A_{j+1}\,(A_{j+1}\,(K(K(A_j))))\\
 &\to^* A_{j+1}\,(K(A_j))\to^* A_{j+1}.
\end{aligned}
$$

The middle step uses transport followed by the double-constant identity. Now expand the outer F in $D(A_i)\,A_j$. Transport both copies of $A_i\,A_j$ and use the last calculation.

$$
 D(A_i)\,A_j \to^* D(A_{i+j})\,(D(A_{i+j})\,(K(A_j)))
 \to^* D(A_{i+j})\,A_{j+1}.
$$

Every round starts with a forced contraction. This proves weak-head divergence for **every** pair of natural indices. From $(0,0)$ the two counters after r rounds are $\left(\binom r2,r\right)$. These counters describe a chosen reduction with shortcuts inside arguments, not exact call-by-name timings.

Rows 84 and 558 reduce to $F\,F\,F\,I$. Row 81 gives $F\,I\,F\,F$, where $F\,I\,F\to^* F\,(F\,(K(F)))=D(A_1)$. Row 119 gives $F\,(F\,I)\,F\to^* D(A_1)\,(D(A_1)\,(K(F)))\to^*D(A_1)\,A_1$.

The recognizer needs no counter arithmetic. Its labels `atom`, `constant` and `call` mean that a term reduces to some $A_i$, $K(A_i)$ or $D(A_i)$ respectively. F starts as an atom. Two atoms applied together give a call. A call on an atom diverges, while a call or literal F on a constant gives an atom. Congruence lets each child independently take its witnessing reductions. Divergence propagates in operator position only.

## A self-applying triangle

Define $\Delta(b)=\lambda z.z\,b$ and

$$
 G=\lambda x y.x\,(y\,y\,x)\,(\Delta(y)).
$$

The invariant is a three-vertex application $b\,b\,G\to^*G$. It survives wrapping because
$\Delta(b)\,\Delta(b)\,G\to^*\Delta(b)\,b\,G\to^*b\,b\,G$.
Whenever the invariant holds,

$$
 G\,G\,b \to^* G\,(b\,b\,G)\,(\Delta(b))\to^*G\,G\,(\Delta(b)).
$$

Again the first contraction is forced, so the entire family diverges at weak head. The base $b=I$ works. Rows 132 and 561 give $G\,G\,I$, and 104 gives $G\,I\,G\to^*G\,G\,I\,(\Delta(G))$. The search checks the invariant by up to 20 head steps, allowing an arbitrary argument suffix after the three vertices.

## Two changes to the grade prover

Use the [grade rules](213-grades.md) and [local search](216-eleven.md) with $p=q=1$. At grade k an application needs bounds $k+p$ and $k+q$ on its children, or a zero operator with any operand. A lambda of positive grade n must give a body of grade k for every $k\ge\max(0,n-p)$ with binder grade $k+q$. In full mode a lambda can also have grade zero if its body has grade zero without assuming anything about the binder.

1. **Look past success.** A syntax calculation gives a bound $\max(c,a_i+e_i,\ldots)$ on a single reduct, valid for every assignment of grades $a_i$ to marked variables. Application subtracts p and q respectively and takes the maximum with zero. At a lambda, the binder offset must be absent or at most $-q$. Drop it, add p to the remaining offsets and map c to $c+p$ if positive and 1 otherwise. An identically zero body can use the full-mode exception. Even when syntax succeeds at a nonzero application, also try a head step there. Keep the alternative bound if its constant is no larger and all its variable offsets occur in the first estimate with at least as large a value. Each choice uses a single reduct uniformly in the parameters. This can make a previously unusable estimate small enough to close an enclosing binder.
2. **Follow an argument past a rigid head.** In full mode give $z\,u_1\cdots u_m$ grade zero if z is permanently free and any one $u_i$ has grade zero. The other operands need no proof. Only variables opened at the outermost level become rigid. A binder still under consideration inside a grade calculation is never eligible, even if its assumption is unused. Otherwise an erasing substitution could destroy the entire argument.

Here the full-mode conclusion is absence of a full β-normal form. A rigid spine can itself be head normal. To check soundness, treat these as grading rules on the selected reduct. Substitution for a marked variable by a term meeting its grade preserves the derivation by induction. Unused assumptions admit arbitrary substitution. In the new rule z cannot be replaced. In a head redex the operand bound meets the positive lambda premise at the application allowance, or the zero lambda ignores the assumption. Thus head contraction preserves grade as before.

If a grade-zero term with only rigid free names normalized, choose a counterexample minimizing normal-order contraction count and then size of the normal form. A head contraction decreases the count. At a zero lambda open its binder as a fresh rigid name and take the body, decreasing size without increasing count. At a neutral spine trace the operator derivation back until it uses the rigid rule, since there is no grade assumption for the head. Some argument then has grade zero, no greater count and a smaller normal form. This exhausts the possibilities. In weak mode both the rigid rule and the zero lambda rule are disabled, so grade zero already excludes reaching a lambda. Confluence and standardization transfer both negative conclusions from a chosen reduct to the original term. Opening top-level lambdas during search is only allowed in full mode.

## Reproduction and limits

~~~sh
python3 -B search222.py --ablate
~~~

This checks sample identities, erasing controls and both panels. The family recognizer tries up to ten nested local head steps. Grades try local depths 1, 6 and 9 with up to 30 prefix steps or openings, 9,000 cached grade subproblems and 18,000 syntax nodes per attempt. After full success the search retries that depth in weak mode. The optional ablation repeats the successful grade cases at all three depths in their reported mode.

| Row | Neither change | Rigid only | Sharpen only | Both |
|---|---|---|---|---|
| 260 | — | 1, 6, 9 | — | 1, 6, 9 |
| 387 | — | — | — | 6, 9 |
| 428 | — | — | 9 | 9 |

The entries are successful depths. In this experiment 387 needed both changes together. This does not establish a lower bound on proof difficulty or exclude other proofs. The arguments are mathematical with executable checks, without Lean verification. Search failure is inconclusive.
