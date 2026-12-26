# The 217-step holdout grows an infinite lambda prefix

*Lambweh note 184 · [45-B in the formal exception list](../VERIFICATION.md#45-bits)*

**45-B has no full β-normal form.** It has reducts with arbitrarily many leading lambdas, all with unused binders. This also rules out a head normal form with a variable at the head. It is consistent with the [217-step weak-head theorem](../formal/census/Frontier.lean), which stops at the first exposed lambda.

    010001101000010110000001111001111000111000110
    (λd. d d) (λx. x (λy. λz. x (x (λw. y))) (λu. x))

Use pure β-reduction anywhere, including in arguments and under lambdas. There is no η rule. Application associates left. Write $K(t)=λu.t$ with a fresh binder. Superscripts count nested calls, so $F^2(t)=F(Ft)$ and $K^2(t)=λu v.t$. The operator and its successive wrappers are

$$
F=λx.x\,(λy z.x(x(K(y))))\,(K(x)),\quad
D_0=F,\qquad D_{n+1}=λy.K(D_n(D_n(K(y)))).
$$

We will show that $S_r=F^{r+1}(D_{2r+1})$ satisfies

$$ S_r\longrightarrow^* K(S_{r+1})\qquad(r\ge 0). $$

The source reduces to $F F$, then to $(F D_1)(K(F))=S_0(K(F))$. The first round discards that last argument, giving $S_1$. Every later round leaves its lambda in place.

## Why doubling becomes addition

For any $t$, contracting the head of $F(K^2(t))$ supplies two arguments to $K^2(t)$, so

$$ F(K^2(t))\longrightarrow^*t. \tag{1} $$

In particular $F^j(K^{2j}(t))$ reduces to $t$. This cancellation removes most of the effect of using the previous wrapper twice.

**Lemma.** For all $n\ge0$ and all $y$,

$$ D_n y\longrightarrow^* K^n\big(F^{n+1}(K^n(y))\big). \tag{2} $$

At zero the two terms are identical. In $D_{n+1}y$ expand the outer and inner calls of $D_n$ by induction. Inside the first $n+1$ unused binders the result is

$$ F^{n+1}\big(K^{2n}(F^{n+1}(K^{n+1}(y)))\big). $$

Equation (1) cancels $n$ calls, leaving $F^{n+2}(K^{n+1}(y))$ as required. This is a linear formula for a recursively doubled expression.

## One even step and one odd step

For $n\ge1$, the head contraction of $F D_n$ gives $D_n D_{n+1}(K(D_n))$. Applying (2) to the first application supplies $n$ unused binders. The trailing argument consumes the first. Thus

$$ F D_n\longrightarrow^* K^{n-1}\big(F^{n+1}(K^n(D_{n+1}))\big). \tag{3} $$

For $n=2s$, $s\ge1$, equation (1) gives

$$ F D_{2s}\longrightarrow^* K^{2s-1}\big(F^{s+1}(D_{2s+1})\big). \tag{4} $$

For $n=2r+1$ one inner $K$ remains unpaired. The extra identity needed is

$$
\begin{aligned}
F(K(D_{2s})) &\longrightarrow^* D_{2s}(K^2(D_{2s}))\\
&\longrightarrow^* K^{2s}\big(F^{2s+1}(K^{2s+2}(D_{2s}))\big)\\
&\longrightarrow^* K^{2s}\big(F^s(D_{2s})\big).
\end{aligned}
$$

The first line uses the first argument of $K(D_{2s})$ only to discard it. Put $s=r+1$ and $U=D_{2r+2}$. After the first $r$ cancellations in (3), the expression inside $K^{2r}$ reduces as follows.

$$ F^{r+2}(K(U))
\longrightarrow^* F^{r+1}\big(K^{2r+2}(F^{r+1}(U))\big)
\longrightarrow^* F^{r+1}(U). $$

Consequently $F D_{2r+1}\to^* K^{2r}(F^{r+1}(D_{2r+2}))$. The $r$ surrounding calls of $F$ in $S_r$ remove all $2r$ binders. Applying (4) with $s=r+1$ then leaves exactly **one** binder.

$$
\begin{aligned}
S_r &\longrightarrow^* F^{r+1}(D_{2r+2})\\
&\longrightarrow^* F^r(K^{2r+1}(F^{r+2}(D_{2r+3})))\\
&\longrightarrow^* K(S_{r+1}).
\end{aligned}
$$

## Why every normalizing path is excluded

By induction under lambdas the program reduces to $K^m(S_{m+1})$ for every $m\ge0$. Every reduct of this term retains its first $m$ lambdas. If the program had a full normal form, confluence would force that same finite form to start with at least $m$ lambdas for every $m$, a contradiction. A head normal form with a variable at the head would also retain its exact prefix length in all reducts, contradicting confluence in the same way.

This argument matters because $F$ erases arguments. An infinite path by itself would be insufficient. No claim is made about the normal-order time between these checkpoints.

A short hand check starts with $F D_1\to^* F D_2\to^* K(F^2(D_3))$. Consume the pending $K(F)$. The next two checkpoints are $F^2(D_3)\to^* F^2(D_4)\to^* K(F^3(D_5))$. These are the cases $r=0,1$ of the uniform proof.

## Kernel check and coverage

[InfinitePrefix.lean](../formal/census/InfinitePrefix.lean) checks the source, reductions and contradiction in the same de Bruijn syntax used by the census. Run this from the repository root with Lean 4.37.1 on the path.

    bash formal/census/replay-prefix.sh

The replay extracts just three pinned BLC modules from Git and compiles them with the census encoder and the proof. It uses no packet archive or external search. The result proved is

    ∃ t, enc t = src ∧ fvb t = 0 ∧ size t = 45 ∧ ¬ WN t

The proof of `action` is (2) on closed arguments, sufficient here. The proof of `round` checks the recurrence and `prefixes` starts it from the original bits for every prefix length. The stronger theorem `noHead` rules out a reduct consisting of any finite lambda prefix followed by a variable spine, even with arbitrary unreduced operands. The kernel proof joins the two paths by confluence. Every reduct of a variable spine retains its head, whereas every reduct of the other endpoint has too many lambdas. The `normalHead` lemma then gives full divergence. Both `noHead` and `result` printed only `propext`, `Classical.choice` and `Quot.sound`.

The [older classifier](../formal/census/Eight.lean) still returns `none` on all three original 45-bit exceptions. The new `extend` answers false on this single source before consulting that classifier. The `sound` and `exact45` lemmas take its earlier soundness and exception theorems as inputs. Here is the specialization in a workspace with both modules imported.

```lean
open BLC Scan
namespace Scan.Next
example {s b} (h : InfinitePrefix.extend Eight.classify s = some b) : Claim s b :=
  InfinitePrefix.sound Eight.sound h

example (t : Term) (hc : fvb t = 0) (hb : (enc t).length = 45) :
    InfinitePrefix.extend Eight.classify (enc t) = none ↔
      enc t ∈ [InfinitePrefix.a, InfinitePrefix.c] :=
  InfinitePrefix.exact45 (Eight.exact45 t hc hb)
end Scan.Next
```

The two extension lemmas were checked parametrically. The short replay does not run the old census or compile the specialization above. Combining the results leaves 45-A and 45-C at exactly 45 bits, together with 44-A through 45. Exhaustiveness retains the native evaluation dependencies of the old census. The new individual divergence proof has none of those dependencies.
