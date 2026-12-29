# Synthesizing a comparison by asking two questions

*Lambweh note 241 · [Checker](../probe241.py) · [Sources](../results/round219/hits242.csv) · [Two stack grammars](241b-stacks.md)*

**Rows 397, 447 and 477 diverge at weak head.** All three have source $(λu.u\,u)F$ with $F x=x\,G(x)$. Write $I=λx.x$, $K(x)=λz.x$, $J(x)=λz.z\,x$ and $R(x)=λz.x\,K(z)$ with fresh z. Put $H_0=F$ and $H_{i+1}=G(H_i)$.

| Row | $G(A)b$ |
|---:|---|
|397|$b\,K(b)\,K(A)\,K(I)\,b$|
|447|$b\,(λc.A(c\,R(b)))$|
|477|$A(A(b\,I)\,J(b))$|

We use call by name to the first lambda, without η. Write $s↝t$ for compatible β-reduction to t with any trailing operands. This is safe only at a demanded prefix. By the [cost lemma](212a-reverse.md#why-this-grammar-proves-divergence) a finite head cost cannot increase along such a path. Each lap below forces a head contraction, so an infinite path rules out a finite cost.

## 397. Is one operator taller than another?

The checker extracts G from a closed F of shape $λx.x\,G(x)$, without requiring the body of G to equal the first row above. First prove $H_i K(I)→I$ at zero and at a successor using the previous value. Here the successor opens to

$$
 K(I)\,K^2(I)\,K(H_{i-1})\,K(I)\,K(I)
 → K(H_{i-1})\,K(I)\,K(I) → H_{i-1} K(I).
$$

Next ask what $H_i K(H_j)$ returns. Independently on each side of the cut $i≤j$, try I, $H_j$, $K(H_j)$ and $K^2(H_j)$. Of sixteen possible tables, the first one passing the proof obligations says

$$
 H_i K(H_j)→
 \begin{cases}
 H_j & i≤j,\\
 K(H_j) & i>j.
 \end{cases}
$$

Here is the generated induction in ordinary notation. At zero F simply removes K. Otherwise set $p=i-1$. Opening G reduces the question to

$$
 H_j K(H_p)\,K(I)\,K(H_j).
$$

If $i>j$, then $j≤p$ and the first call returns $H_p$. The identity probe then leaves $I K(H_j)→K(H_j)$. If $i≤j$ the first call returns $K(H_p)$, leaving $H_p K(H_j)→H_j$. Both calls use a strictly smaller index sum.

Finally test the unwrapped pair with $0<i≤j$.

$$
 H_i H_j→ H_j K(H_j)\,K(H_p)\,K(I)\,H_j
 → H_j K(H_p)\,K(I)\,H_j → H_p H_j.
$$

At zero $F H_j→H_j H_{j+1}$. This proves divergence starting at F F.

### What gets synthesized?

The search enumerates answers and symbolically contracts open terms. It keeps $H_p$ and $H_j$ as **different opaque names**, even when equality of indices is possible. Only the proved identity probe and explicitly smaller ordered pairs may be rewritten during an inductive step. The low branch permits $(j,p)$ and $(p,j)$, the high branch only $(j,p)$. The final test uses the finished table on $(j,j)$ and $(j,p)$. Negative integers represent the names and cannot be captured by a binder. Checking for a closed F before extraction prevents collisions with external variables.

The procedure supplies the cut, the reset question and the descending goal in advance. It discovers the answers and verifies them at arbitrary heights. It uses no sampled height limit. The bounded number of symbolic steps can make it miss a proof. A failed trial gives no verdict. The next two proofs use fixed equation matchers.

## 447. A growing staircase

Put $Q(a,b)=λc.a(c\,R(b))$. Then $G(a)b=b\,Q(a,b)$. We have $R(F)→I$, $R(G(a))→I$ and $R(Q(a,b))→λd.a\,d$. When a is F the last expression reduces to F by β inside the binder.

Take $U=Q(F,H_2)$. The first two steps from F F give $H_1 H_2$, then

    H₁ H₂ → H₂ U → U Q(H₁,U)
          → F (Q(H₁,U) I) ↝ Q(H₁,U) I
          → H₁ F → F Q(F,F).

Write $D_n=R^n(I)$, so $D_n x→K^n(x)$ by induction. Set $A_0=Q(F,F)$ and $A_{n+1}=Q(A_n,D_n)$. Unfolding one layer at a time gives

$$
 A_n x → F(x\,D_n\,D_{n-1}\ldots D_0).
$$

Therefore $F A_n→A_n G(A_n)→F(G(A_n)\,D_n\ldots D_0)$. The inner expression becomes $D_n A_{n+1}$ with exactly n more operands. It discards all n and returns $A_{n+1}$. The staircase grows forever.

## 477. A family of probes that collapses to identity

Write $P_m=J^m(I)$. Since $J(a)J(b)→a b$, we may cancel common layers on a pair. Also $P_m I→P_{m-1}$ for positive m. Let $T=G(I)$, so $T b→b I J(b)$ and $F I→T$.

**First $F P_m→I$ for positive m.** Expanding gives $G(P_m)P_{m-1}→P_m(P_m(P_{m-1} I)P_m)$. At one the inner application is $P_1 I P_1→P_1$. For $m≥2$ we have $P_m P_{m-2}→P_2 I→P_1$, then $P_1 P_m→P_{m-1}$. In either case the outer call gives I.

**Now $H_i P_m→I$ for all $i≥1,m≥0$.** At one we have $F(F(P_m I)P_{m+1})$. When m is zero or one this is $F(T P_{m+1})$ and both $T P_1$ and $T P_2$ reduce to $P_2$. Otherwise it is $F P_{m+1}$. The successor step uses the induction hypothesis twice, first on $P_m I$ and then on $P_{m+1}$.

All layers are strict, meaning $H_i b↝b$, by induction through the two nested calls. Hence for positive k we have $H_k J(x)↝H_{k-1}x$ by dropping the outer call and reducing $J(x)I$. For $j≥2$ track pairs $H_i H_j$ with $0≤i≤j$.

* At zero move to $H_j H_{j+1}$.
* At $i≥2$ the identity law gives $H_{i-1} J(H_j)↝H_{i-2}H_j$.
* At one we obtain $F(T J(H_j))→F(H_j J^2(H_j))↝H_{j-2}H_j$ by peeling twice.

The opening reaches $H_1 H_2$, so this class suffices.

Run `python3 -B probe241.py` to synthesize the comparison, check low probes and the stack openings, and replay the panel. The mathematical arguments are handwritten.

## How general was the synthesis?

[Run the template experiment](../templates241.py) with `python3 -B templates241.py`. Hold the solver fixed. Enumerate $G(A)b=b\,w_1\ldots w_k$, with k from one through five and each letter taken independently from $A,b,I,K(A),K(b),K(I)$. Among 9,330 distinct templates the solver proves the following four. Sizes include the self-application wrapper. Table columns give the answer on $K(H_j)$.

| Bits | Waiting letters | $i>j$ | $i≤j$ |
|---:|---|---|---|
| 47 | $K(b),K(A),K(I),b$ | $K(H_j)$ | $H_j$ |
| 48 | $K(I),K(A),K(I),b$ | $K(H_j)$ | $H_j$ |
| 52 | $K(I),K(I),K(b),A,b$ | $H_j$ | $H_j$ |
| 54 | $K(I),K(A),K(I),b,I$ | $H_j$ | $H_j$ |

The 54-bit operator shows why searching both columns matters. Its final I consumes the wrapper that would distinguish the two answers. On an unwrapped pair the I instead becomes a trailing argument after the demanded call. The same induction verifier accepts the resulting constant table.

This family was designed around row 397 and includes it. These are four successful proofs in a targeted test, not four extra frontier decisions. Nothing follows about the other 9,326 programs.
