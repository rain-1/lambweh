# 310. Iterating the Ackermann diagonal in thirty bits

[Paper](../output/pdf/thirty.pdf) · [LaTeX](../paper/thirty/thirty.tex) · [Lean statements](../formal/thirty/Main.lean) · [Audit](../formal/thirty/replay.txt) · [Source archive](../output/pdf/thirty-source.zip)

This develops source 62 from Church Growth notes 664–666. The explicit estimates below remove the unknown threshold from the even lower bound.

## Convention and result

Use full normal-order β reduction including under binders, without η. Count unshared BLC bits. Supply the Church numeral $C_n$ free. Let $s(n)$ be the resulting bit length and $R(N)$ the maximum among defined lengths for $0\le n\le N$. The closed source is

~~~text
P = (λx.x (x x)) (λt a.t a t)
010001100110100000010111010110
~~~

Define $F_0(x)=x+1$, $F_{r+1}(x)=F_r^{[x]}(x)$ and $A(x)=F_x(x)$, with brackets denoting iteration. For every even $n=2h\ge6$ the answer exists with exactly one leading lambda. For every $v\le2n$ it satisfies

$$
s(n)\ge 6 A^{[h-1]}(v)+6.
$$

At every cutoff $N\ge6$ choose $n=2\lfloor N/2\rfloor$ and $v=N$. This gives $R(N)\ge6 A^{[\lfloor N/2\rfloor-1]}(N)+6$. Lean checks a directed reduction to the closed full normal form, its shape and the inequalities. The ordinary normal-order interpretation uses the classical normalization and confluence theorems.

## Proof

Write $B=\lambda t a.t a t$, $L=B B$, $X_i=B^{[i]} C_u$ at a fixed even base $u\ge6$. Direct contraction gives $L y\to^* y B y$, $X_{i+1}b\to^*X_i b X_i$, hence

$$
L(L C_u)\to^* X_u X_1\cdots X_u,\qquad
P C_n\to^*(L^{[n]} C_n)X_1\cdots X_{n-1}.
$$

In the second formula the trailing operands keep their original base $n$. Represent the $b$-fold composition of $X_j$ by tag $j$ and count $b$. One $X_0$ multiplies the count by $u$. A positive $X_i$ first runs $bu$ copies of $X_j$ on $X_0$, then supplies $X_1$ through $X_{i-1}$. These actions terminate by induction on the maximum tag. At maximum $m$ first handle lower arguments, for which the displayed computations have tags below $m$. Repetitions of $X_m$ on a lower argument now stay lower. This gives the initial loop even when $j=m$. Every call at least doubles the count.

Here is the complete even transition rule. Let $D_i(j)$ be the tag after a positive even number of calls. It equals $j$ at zero, zero at one, $i-1$ at positive multiples of four and one at indices congruent to two. At all remaining indices it is two for positive even $j$ and zero otherwise. The single-call tags satisfy $d_0(j)=j$, $d_1(j)=D_j(0)$ and $d_{i+1}(j)=D_{d_i(j)}(i)$ for $i\ge1$. The [table proof](../formal/thirty/Tags.lean) checks explicit formulas, $d_i^2=D_i$ and $D_i^2=D_i$. These equations apply because every continuation count is even.

For $i\ge6$ some $k\in[i-5,i-2]$ has $d_k(j)=0$. Use residue three modulo four for zero or odd $j$, and residue one for positive even $j$, replacing $k=1$ by two. Thus one $X_i$ for $i\ge5r+1$ produces count at least $F_r(x)$ for every $x\le\max(u,b)$. At rank zero the initial loop gives at least $2bu$. For the step choose the indicated $k\ge5r+1$. The zero tag of count $a\ge2bu$ represents $C_{u^a}$. The next two operands supply $u^a$ calls of $X_k$ on $X_{k+1}$. Spend $x$ reaching count at least $x$, then $x$ applying the inductive estimate. Later operands preserve the bound.

After operand $k\ge2$ of the two-call return the tag is respectively $0,1,2,k$ when $u-k$ is $0,1,2,3$ modulo four. This follows at two by substitution and propagates by $D$. Hence $L(L C_u)$ reduces to a numeral $C_{g(u)}$ of even index. The first count is at least $u$ and at least $A(x)$ if $5x+1\le u$. The final count $b$ is at least twice the first, and $g(u)=u^b\ge6b+6$. Thus $g(u)\ge12u+6$, and $g(u)\ge6A(x)+6$ when $5x+1\le u$. Iterating proves the bound for the middle numeral index $z$ in $P C_n$.

Finally $C_z X_1 X_2$ has tag zero and count at least $2z$. Continue the same residue calculation with two in place of $u$ in the phase. The final tag is positive. Acting on a fresh variable at a positive tag builds a neutral with strictly increased length and only lower stored tags. Induction normalizes those stored terms. Unfolding the composition under its one binder therefore yields at least the count in bits.

## Replay and limits

Run `bash formal/thirty/replay.sh` from the repository root with Lean 4.37.1. The script builds in a fresh directory, checks the axiom lists and runs leanchecker. It needs no Mathlib or census data. The paper also gives handwritten proofs of the eventual even upper bound and the odd-input theorem. This development proves growth of one source. It does not formalize comparisons with the entire census.
