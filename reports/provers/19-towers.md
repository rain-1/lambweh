# 19 · Inducting on changing arguments

[Guide](README.md) · [Stack search](../../stack_induction.py) · [Tower search](../../tower_induction.py) · [Stack ledger](../../results/stacks/proofs.json) · [Tower ledger](../../results/towers/proofs.json)

**Result.** Prove weak-head divergence when the head recurs with different arguments each time. The key search question is which relation between the old and new arguments will survive one more visit. For full divergence we may also trace a necessary computation under a binder or inside a rigid child.

## What counts as progress?

Lift each consecutive lambda block to a combinator taking its captured variables in outer-to-inner order, then its actual parameters. Supply the captures at the old site. Expanding definitions and contracting capture applications recovers the source, preserving existence of weak head on closed terms and of full β-normal forms. One saturated head instruction contracts at least one head redex. Instruction counts differ from source β-costs.

Seek a reachable call and a universal advance such as

$$
F\,U_i\,\vec p\longrightarrow^+ F\,U_{i+1}\,\vec p\,\vec q_i.
$$

An older suffix must remain untouched. Start **every advance with a head contraction**. Subsequent reductions may occur inside arguments. Why is that safe with erasure?

Suppose a term takes $d$ head steps to a lambda. A parallel β-step cannot increase $d$. Induct on $d$. A lambda stays a lambda. Otherwise the term starts with $(\lambda x.M)N$ and perhaps more operands. If the parallel step contracts that redex, its result is a parallel reduct of the original head successor, by compatibility with substitution. If it leaves the redex in place, take one head step to get such a reduct. The bounds are $d-1$ and $1+(d-1)$ respectively. Compatibility follows by induction on the parallel step with fresh binders. Ordinary compatible steps are included. Thus each advance strictly decreases any hypothetical finite head cost. See [the progress proof](../109-stack-induction.md).

## Discovering the stronger lemma

Take $K x y=x$ and

$$
F x=x x(H x),\qquad H x y=y x K y,\qquad U_0=K F,\quad U_{i+1}=H U_i.
$$

The observed call is $F U_i$. Expanding it suggests $U_i U_i\to^*F$. Try the diagonal at a successor and the subgoal leaves the diagonal. Strengthen to **$U_i U_j\to^*F$ whenever $i\le j$**.

At zero on the left, $K F$ suffices. Otherwise put $x=U_{i-1}$ and $y=U_{j-1}$. Then

$$
(H x)(H y)\to^*x y K x K(H y)
\to^* F K x K(H y)\to^*x(H y)\to^*F.
$$

Both appeals reduce the first index. The intermediate simplification uses $F K\to^*K$. Now $F U_i\to U_i U_i(H U_i)\to^* F U_{i+1}$, proving divergence from the checked entry $F(K F)$.

The search extracts candidate seeds from short traces, tries unary patterns such as $x x$, $(H x)x$ and $x(C x)$ and proposes simple answers. Bounded breadth-first rewriting uses opaque variables and only the induction instances permitted by the selected scheme. Check the advance, the base and **all** successor obligations. In [skew comparisons](../114-skew.md) the useful order is $(\max(i,j),i+j)$. It lets the proof of $(i+1,j)$ first obtain the diagonal $(i,i)$ even when its sum is larger. A guessed recurrence cannot serve as its own justification.

### When the comparison proves the recurrence

For example, set $F x y=y(y(K y))x I y$, $I x=x$, $A_0=F$, $B_i=K A_i$, $A_{i+1}=A_i B_i$. Seek $A_i B_j\to^*F B_j$ for $i\le j$ and $A_i B_j\to^*B_j$ otherwise. This includes the diagonal claim $A_{i+1}\to^*F B_i$.

At zero on the left the law is immediate. At $(i+1,j)$ first use the earlier diagonal $(i,i)$ to get

$$
 A_{i+1}B_j\to^* F B_i B_j\to^* A_j B_i I B_j.
$$

The reversed pair $(j,i)$ is earlier as well. If $i+1\le j$, it leaves $B_i I B_j\to A_i B_j\to^*F B_j$. Otherwise it leaves $F B_i I B_j\to^*B_j$. A checked entry from $(\lambda x.xxx)F$ reaches $F B_0 A_2$ with a suffix. Now $F B_i A_{i+2}$ reaches $A_{i+2} A_{i+3} B_i I A_{i+2}$ and the proved diagonal puts $F B_{i+1} A_{i+3}$ at its front. The stronger lemma supplies exactly the infinite advance.

## Synchronized towers and unequal counters

[The synchronizer](../112-towers.md) compares visits to one head, considering up to five leading arguments. Explain each by a constant or $P(W^n s)$ with fixed prefix $P$, seed $s$ and repeated unary word $W$ of length at most three. Verify a concrete entry and a symbolic return. To discharge a stuck pair, try the one-layer law

$$
(W x)(D(V y))\to^*x(D y)
$$

by head reduction, allowing $D$ to be absent. Induction cancels all $n$ layers. A proof requiring $x=y$ can only cancel identical towers with identical seeds. At $n=0$ cancellation can do no work, so we still need the initial head step.

The affine variant has two counters. Set $C x y=y x$, $U_i=C^i F$, and now take

$$
F x y=y x(H x y),\qquad H x y z=z(x(K y)).
$$

Two swaps cancel since $(C x)(C y)\to^2 x y$. Also $H(C t)y\to^*\lambda z.z y$ under its binder. For $j>i\ge1$ cancel $i$ pairs and swap once to obtain

$$
F U_i U_j\to^*F U_{j-i-1} U_{j+1}.
$$

Entry is $(1,3)$. Two steps send $(n+1,2n+3)$ through $(n+1,2n+4)$ to $(n+2,2n+5)$. Both satisfy the guard. This proves an infinite execution with no fixed upper bound on the counters.

## A return to a closed term after every opening

[Row 20](../109-stack-induction.md) has $F x=x(H x)$, $H x y z=y(K y)(K x)y$, $U_i=H^i F$. The search proves $U_i(K U_i)(K U_i)\to^*F$. At zero expand $F$ and discard twice. At a successor $y=H x$,

$$
y(K y)(K y)\to^* y(K x)(K y)\to^* x(K x)(K x).
$$

It follows that $F(H x)z\to^*F(H(H x))$ for every fresh $z$ and $x=U_i$. From $F F\to F(H F)$, **any finite number of fresh arguments leads back to a closed term**. A head normal form with $k$ binders would instead return a rigid head equal to one of the $k$ fresh variables. No reduct of a closed term could have that free head. Confluence rules out a full normal form even though the source reaches weak head in four β-steps.

## Replay and limits

```sh
python3 stack_induction.py
python3 tower_induction.py
```

For full-only proofs, descend into a rigid operand or open a genuine partial call on fresh variables. If a round needs fresh inputs the synchronizer requires exact stack lengths on entry and return. A hidden suffix could otherwise supply a real argument. It follows actual head paths for repeated openings, so head standardization excludes a finite head normal form. Such a proof need not say anything negative about weak head. Failed entry matching or a rewrite budget overrun is inconclusive.
