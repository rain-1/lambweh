# Five questions for a stack of arbitrary length

*Lambweh note 118 · 45-bit case 3*

The last three weak-head questions on the published [tower frontier](../results/towers/remaining45.csv) all have negative answers. This note gives the stack argument. [Case 12](119-delays.md) uses weighted paths through an application tree. [Case 13](120-bridge.md) needs two kinds of argument at every level.

Numbers throughout these notes are one-based data rows of the earlier [45-bit](../results/stacks/remaining45.csv) and [46-bit](../results/stacks/remaining46.csv) files. The [prover](../argument_bounds.py) sees only the term. The [four records](../results/arguments/proofs.json) include one transfer to 46 bits.

| Published full frontier | Tested | New WH divergences | Still open at WH | Still open for full normalization |
|---|---:|---:|---:|---:|
| 45 bits | 17 | 3 | 0 | [14](../results/arguments/remaining45.csv) |
| 46 bits | 70 | 1 | 14 | [69](../results/arguments/remaining46.csv) |

The lookup check on the [original 61 rows](../results/open45.csv) gives **45 weak-head halters and 16 weak-head divergers**. There is a distinction between this milestone and a complete census. The [earlier account](iterate-classes.md#frontier-experiment) recorded 32 weak-head unknowns at 45 bits when only 16 of those were still on the full frontier. The other 16 already had full verdicts. Those separate head-only records were unavailable for this run. Their current status needs checking on goblin.

## A stack that builds its own next instruction

The input `010001011010100000010111010000111001100011110` is $(\lambda x.xxx)F$ with

    K x     = λa.x
    H x y   = λz.y (z (K x))
    F       = λx.λy.x y (H x y).

Use weak-head call by name. Each ordinary step contracts the head redex. The first exposed lambda ends evaluation. We prove that no such return exists, so there is no full β-normal form either.

Write $D x=F x$, $C=K F$, $A=D C$. List order is nearest argument first. Define

    P_[u,v,…](x) = x (K u) (K v) …
    W([])        = F
    W(u:L)       = H u (W(L))
    w_L          = W(C:L)
    L'           = w_L : A : L.

Thus $W(L)z\to^*F(P_L(z))$, by induction on the list. The term $w_L$ stores a copy of the entire stack. Each round puts this term on the stack it stores.

**Claim.** Suppose a finite seed $L$ passes the five tests below. Then $F\,w_L\,W(A:L)$ diverges with any suffix of further arguments. The seed recovered at lifted step 12 is $[H\,F\,F,F,F]$. At this entry the stored copy of $A$ still reads $((K F)(K F))(K F)$, which reduces to $F(K F)$.

## The five tests

Each of the following must reduce to $A$ by compatible β-reduction.

$$ P_L(C),\quad P_L(D A),\quad P_L(D(K A)),\quad P_L(w_L),\quad P_L(A). $$

The seed checks are short. Here is the whole calculation method, also used to **discover** the auxiliary tests. To process one letter $v$, act on the current term by $E_v(t)=t(K v)$. The simplifications are

    E_v(F)      →* D(K v)                 E_v(K x) →* x
    E_v(D x)    →* E_v(E_v(x))
    E_v(W(M))   →* D(P_M(K v))
    E_v(w_L)    →* D(P_L(v)).

In particular, $H\,x\,(K v)$ contracts under its binder to $K v$. This is where erasure helps. A copy of the argument survives and the entire computation of $x$ disappears. The equations use the displayed lambda definitions for partially applied $H$ and $K$.

For a hand check put $b=H\,F\,F$. The first row supplies the $P_L(b)$ used in the $w_L$ row.

| Start | After $b$ | After $b,F$ | After $b,F,F$ |
|---|---|---|---|
| $b$ or $D A$ | $D b$ | $A$ | $A$ |
| $C$ | $F$ | $A$ | $A$ |
| $A$ or $D(K A)$ | $D(K b)$ | $D F$ | $A$ |
| $w_L$ | $D A$ | $A$ | $A$ |

**A second infinite family.** Take any list of $n\ge2$ copies of $F$. One letter sends $C$ to $F$ and $F$ to $A$, which it fixes. It sends $A,D A,D(K A)$ all to $A$. Consequently the first letter sends $w_L$ to $D(P_L(F))\to^*D A$ and the second sends that to $A$. This proves all five tests for every such seed, before any application of the stack extension. The regression test constructs these programs independently of the original diagonal.

## Why the hypotheses reproduce themselves

Abbreviate $w=w_L$, $w'=w_{L'}$ and $R=D(K A)$. Process only the new two letters $w,A$, leaving the old tail untouched. The old tests give the following reductions.

| Start | After $w$ | After $w,A$ |
|---|---|---|
| $C$ | $F$ | $R$ |
| $A$ | $D(K w)$ | $D A$ |
| $R$ | $D(K w)$ | $D A$ |
| $D A$ | $D A$ | $R$ |
| $w$ | $D A$ | $R$ |
| $w'$ | $D A$ | $R$ |

For the $A$ row, $D(K w)(K A)$ reduces to $w(K A)$ and hence to $D(P_L(A))$. For the $D A$ row, the first column uses $w(K w)\to^*D A$. Then $E_A(D A)\to^*E_A(D(K A))\to^*A(K A)\to^*R$. The $w$ row proves $P_{L'}(w)\to^*A$ by the old test for $R$. This supplies the first column of the $w'$ row, so there is no circular appeal to a new test. Every final column is accepted by the old tail.

The worklist starts with only $C,D A$. Whenever an opaque tail must act on an expression, assume its result is $A$ and put the expression on the worklist for both the base and the induction step. A query involving a still-new word is refused. Closing this list gives the five simultaneous hypotheses. The temporary row for $w$ above is an intermediate calculation inside the last step.

## The infinite descent

Put $v=W(A:L)$ and $Y'=H\,w_L\,v=W(L')$. Starting with a head contraction gives

$$
\begin{aligned}
 F\,w_L\,v &\to^* w_L\,v\,Y' \\
 &\to^* F(P_L(v(K C)))\,Y' \\
 &\to^* F(P_L(D(P_L(C))))\,Y' \\
 &\to^* F\,A\,Y' \\
 &\to^* F\,w_{L'}\,W(A:L').
\end{aligned}
$$

The last line expands $A=F C$ and uses $C\,Y'\to F$. Only two of the five tests appear here.

Why can we simplify operands? A finite weak-head cost cannot increase under compatible β-reduction. For a parallel reduction, induct on this cost. Either the head redex was contracted, or one head step still suffices to reach a parallel reduct of its old successor. Parallel substitution gives this property even when an argument was duplicated. A lambda stays a lambda. See [note 109](109-stack-induction.md) for details. Each round begins with a genuine head contraction and therefore strictly decreases any hypothetical finite cost. All further arguments remain behind the displayed calls. This proves the claim.

## Checks and limits

    python3 argument_bounds.py
    python3 -m unittest test_argument_bounds.Arguments.test_fold

The independent test fully normalizes both sides of all five tests for the first three lists in ordinary de Bruijn syntax. The induction handles arbitrary lengths. The search recognizes a particular stack expansion and has finite work limits. Failure to close the worklist gives no verdict. All three notes use mathematical proofs and Python checks, without a proof-assistant formalization. Research runs used the authorized backup host after goblin timed out.
