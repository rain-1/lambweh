# Two word lengths, one multiplied by three and one by seven

*Lambweh note 194 · [Recognizer and finite β checks](../box_clocks.py) · [A different box law](193-boxes.md)*

    0100011010000101100000000111100111110011101010
    (λd. d d) (λx. x (λy z u. y (x (z u))) x)

**This 46-bit input reaches weak head in seven contractions and has no full β-normal form.** It is row 18 of the 33-case specialist panel after the extended CTL pass. On one infinite reduction path two intermediate words have lengths $3,9,27,\ldots$ and $7,49,343,\ldots$. The words count top-level letters of compositions. Neither sequence counts β steps or sizes of normal forms.

## A family and its notation

For any integer $k\ge1$ put

$$
 H(X)=\lambda y z u.y(X^{[k]}(z\,u)),\qquad
 F=\lambda x.x\,H(x)\,x .
$$

Here $X^{[k]}$ denotes $k$ nested applications of $X$. The displayed term uses $k=1$. We will prove that $F\,F$ has no β-normal form for **every** $k\ge1$.

Use ordinary β-reduction under arbitrary contexts, including under lambdas, without η. All parameters are used. Thus one infinite sequence of actual contractions suffices, by the [nonerasing theorem](189-reachable.md#kernel-check-and-coverage). Write $T\leadsto T'$ for a positive number of steps to a term containing $T'$ as a literal subterm. After entering such a subterm we need never come back.

We distinguish ordinary application, written $X\langle Y\rangle$, from **composition**, written $XY$. Words are nonempty lists of letters of the following kinds.

* $F$ is the fixed abstraction.
* $H(X)$ carries a word $X$.
* A box $[X]$ carries a word $X$ and acts by $[X]\langle Y\rangle=XY$.

A word $X_1\cdots X_m$ denotes the composition $\lambda v.X_1(\cdots(X_m v)\cdots)$. Allow a single letter to denote itself and keep nested composition groups as they arise. In a box, $[X_1\cdots X_m]$ denotes $\lambda z u.X_1(\cdots(X_m(z\,u))\cdots)$. Here each $X_i$ may already be a composition. Superscripts $X^j$ mean concatenation of $j$ copies of the word.

The forward rules on application to a word $Y$ are

$$
\begin{aligned}
 [X]\langle Y\rangle &\to XY,\\
 H(X)\langle Y\rangle &\to [Y X^k],\\
 F\langle Y\rangle &\to Y\langle H(Y)\rangle\langle Y\rangle .
\end{aligned}
$$

The first two rules insert $Y$ into the written syntax and can keep it grouped. When a composed word acts on an argument, contract its outer binder to expose nested applications and flatten each applied group in turn. This always allows the letters to act from right to left. In particular a pair $FF$ acting on an operand exposes $F\langle F\langle\text{operand}\rangle\rangle$ as a subterm, whatever letters remain to the left. No reverse β expansion or η law is needed.

For a word $D$ consisting only of boxes write $\pi(D)$ for their contents concatenated in order. Then $D\langle X\rangle\to^*\pi(D)X$. This follows by the first rule one box at a time. Two useful calculations are

$$
\begin{aligned}
 F\langle D\rangle
   &\to^* \pi(D)\langle [D^{k+1}]\rangle,\\
 F\langle D H(R)\rangle
   &\to^* \pi(D)\langle H(DH(R))\,R^k\,D H(R)\rangle .
\end{aligned}
$$

For the first line $D$ prefixes $\pi(D)$ to $H(D)$, then $H(D)$ acts on $D$. For the second let $Y=DH(R)$. The innermost application is $H(R)\langle H(Y)\rangle\to[H(Y)R^k]$. Prefix $\pi(D)$, then act on $Y$.

## Entry

Put $A=H(F)$ and $J=H(A)$. Expanding $F\langle F\rangle$ twice gives

$$
 A\langle J\rangle\langle A\rangle\langle F\rangle
 \to^* (J F^k A)\langle F\rangle .
$$

The last $F$ among the $k$ copies acts on $A\langle F\rangle\to[F^{k+1}]$. Put $C=[F^{k+1}]$ and $E=[C^{k+1}]$. We have found $F\langle C\rangle$. By the first calculation,

$$
 F\langle C\rangle\to^*F^{k+1}\langle E\rangle,\qquad
 F\langle E\rangle\to^* C^{k+1}\langle[E^{k+1}]\rangle
 \to^*F^{(k+1)^2}[E^{k+1}] .
$$

Since $k+1\ge2$, an outer $F$ remains to act on this last word. Our starting checkpoint is therefore

$$
   F\langle R_0\rangle,\qquad R_0=F^{(k+1)^2}[E^{k+1}].
$$

For the original input, the seven weak-head steps are the first three contractions to $A\langle J\rangle\langle A\rangle\langle F\rangle$, the next three to $J$ applied to an argument and the step returning a box.

## One return, retaining just a suffix

**Invariant.** The word $R$ ends with $FF D$ for a nonempty word $D$. Each of $D$, $P=\pi(D)$ and $M=\pi(P)$ consists entirely of boxes. There is no condition on $N=\pi(M)$, nor on the part of $R$ before the two $F$ letters. At entry $D=[E^{k+1}]$, $P=E^{k+1}$ and $M=C^{(k+1)^2}$.

**First pair.** Expand $F\langle R\rangle$. While $R$ acts on $H(R)$, its final boxes give $Y=P H(R)$. Enter the occurrence $F\langle F\langle Y\rangle\rangle$ under any remaining prefix and before the trailing argument $R$. By the second calculation for $F$, and then by the box law for $M$,

$$
 F\langle Y\rangle\to^* M\langle H(Y) R^k Y\rangle
 \to^* N H(Y) R^k P H(R)=Z.
$$

We are at $F\langle Z\rangle$.

**Second pair.** The last copy of $R$ in $Z$ gives a suffix $FF D P H(R)$. In $Z\langle H(Z)\rangle$, reduce $H(R)\langle H(Z)\rangle$ and let $DP$ act on the resulting box. The two $F$ letters now act on

$$
 Q=P M [H(Z)R^k] .
$$

This word consists only of boxes. We need just the innermost application $F\langle Q\rangle$.

**Third pair.** By the first calculation for $F$,

$$
 F\langle Q\rangle\to^*
   (M N H(Z) R^k)\langle [Q^{k+1}]\rangle .
$$

The last copy of $R$ again has suffix $FF D$. We reach two $F$ letters acting on

$$
 Y'=P [Q^{k+1}] .
$$

The inner $F$ acts on a word of boxes, so that

$$
\begin{aligned}
 F\langle Y'\rangle
    &\to^* (M Q^{k+1})\langle [Y'^{k+1}]\rangle\\
    &\to^* N (M N H(Z) R^k)^{k+1} [Y'^{k+1}]
     = R'.
\end{aligned}
$$

Here $\pi(Q)=M N H(Z) R^k$. In particular the $k+1$ copies of $\pi(Q)$ all remain in the word. The last of them ends in $R$. Thus we have reached $F\langle R'\rangle$ with the required suffix $FF D'$ where

$$
\begin{aligned}
 D' &= D [Y'^{k+1}],\\
 P' &= P\,Y'^{k+1},\\
 M' &= M\,(M Q^{k+1})^{k+1}.
\end{aligned}
$$

Each consists of boxes, so we can repeat. Every round contracts genuine redexes. This proves the claimed divergence.

## Two exact lengths

Let $p=|P|$ and $m=|M|$ count top-level letters. At a given round put $s=p+1=|Y'|$ and $t=m+p+1=|Q|$. The three update equations give

$$
 s'=(k+2)s,\qquad
 m'=(k+2)m+(k+1)^2t,\qquad
 t'=(k^2+3k+3)t .
$$

At entry $p=k+1$ and $m=(k+1)^2$. Hence at round $n$ starting from zero,

$$
 |Y'|=(k+2)^{n+1},\qquad |Q|=(k^2+3k+3)^{n+1}.
$$

## Checks and limitations

Run `python3 -BO box_clocks.py`. The recognizer looks for a literal $F\langle F\rangle$ at some $k\ge1$ inside a nonerasing term on the demanded walk of [note 190](190-trees.md). It starts from the original BLC, with no row lookup. Erasing contexts are permitted on the way in only because each move on that walk preserves necessity of the selected normalization problem. The whole remaining term must pass the nonerasure check before choosing a subterm.

For the finite checks the code stores both the actual de Bruijn syntax and a description of each composed word. It performs substitutions by the [shared syntax engine](../reachable.py) and checks the equality with the claimed result at each elementary contraction, including when exposing the two $F$ letters from nested groups. It checks three rounds for $k=1$ and two each for $k=2,3$, measuring both lengths on each round. The general proof is mathematical. It has not been formalized in Lean. The particular reduction path does not give the arity or timing of normal-order readback. A failed match has no implication for normalization.
