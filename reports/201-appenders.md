# Fourteen 46-bit competitors and an exceptional square

*Lambweh note 201 · Full β-normalization without η, counting unshared BLC bits*

All fourteen programs printed by [score_appenders.py](../score_appenders.py) have scores **strictly below $k_4$** from [note 192](192-score44.md). That is already less than the exponent needed to compete with the four-copy leader at 44 bits. One close syntactic neighbor, row 64, crosses that threshold. The distinction comes from whether applying a generator to itself returns a numeral or another iterate.

## A budget for composition

Use $D=C_2$, $H_0=1$, $H_{i+1}=2^{H_i}$ and the following functions from note 192.

$$
f(n)=n^{2^n},\qquad g(n)=n f^{\circ n}(2),\qquad G_i=g^{\circ i}(16),
\qquad k_3=G_{15},\qquad k_4=G_{k_3-1}.
$$

Write $P_F x=x F$, $Q_F x=x(x F)$, $R_F x=x(x(x F))$, $S_F x=x F x$ and $T_F x=x(x F)x$. Put $A=P_D$, $B=Q_D$, $L=S_D$, $J=T_D$. For each generator $F$ let $O_a^F=\lambda z.F^a z$ for positive $a$. The exponent counts unary iterations, whereas ordinary application associates left. We use β-convertibility throughout.

Each of $A,B,L,J$ sends a numeral $C_n$ to a numeral $C_{E_F(n)}$. For example $E_A(n)=2^n$, $E_B(n)=2^{n^2}$ and $E_L=f$. Each is built with at most three numeral applications, so $E_F(n)\le f^{\circ 3}(M)$ for $M\ge\max(16,n)$. For these four bases, each of

$$
C_a C_b=C_{b^a},\qquad C_a O_b^F=O_{ab}^F,\qquad
O_a^F C_b=C_{E_F^{\circ a}(b)}
$$

raises an index bound $M\ge16$ at most to $g(g(M))$. For the third inequality use $f^{\circ(3M)}(M)\le f^{\circ(4M)}(2)$ and $g(M)\ge16M$. For $A$ the additional identity $O_a^A A=C_{H_{a+1}}$ follows from $A A=C_4$ and $a-1$ further increments of the tower height. Its index is at most $g(a)$ for $a\ge 2$.

We have ample room. A calculation from indices at most 16 with at most 50 of these operations ends below $G_{101}$. Even a final index up to $X=G_{k_3-3}$ suffices. A numeral has size $5n+6$. Every final iterate used below has a closed normal generator of at most 46 bits with variable head in its body. Substitution on a fresh variable keeps that head rigid and multiplies the node count by at most 46 per iteration. Thus $50^{X+1}$ nodes suffice including the binders. Even quadratic encoding cost is below $2^{100X}<g(X)<k_4$.

## When the generator is an appender

The row numbers label the 46-bit candidates. The checker generates the exact source for each row, so no external row order is needed.

* **31 and 53.** With $F=P_A$ these are $F F F F$ and $F(F F F)$ after contracting the outer duplicator. [Note 113](113-right-application.md) gives $4+18\cdot 2^{65536}$ bits for both.
* **42.** This is the separate power case of the same note, with $U x y=y(y(x y))$, $F=P_U$ and source $(\lambda x.x x (\lambda y.y x)) F$. Its normal form $\lambda x.x^{65534}(\lambda y.y^2(x y))$ has fewer than a million bits.
* **22, 52 and 58.** Write $W=S_A$. The common square $W W=(A A A)W=O_4^A W$ is $W A A A A$, hence six left-associated copies of $A$. Starting at $A A=C_4$, appending $A$ alternates numeral and iterate, ending at a numeral $C_t$. Row 22 encloses that numeral in one unused binder. Row 52 gives $C_t W=O_t^W$. Row 58 gives $W C_t=C_t A C_t=O_t^A C_t$. All use fewer than 20 elementary operations, including the final composition in row 52.
* **60 and 73.** These give $Q_A(Q_A Q_A)=Q_A^3 A$ and $R_A R_A=R_A^3 A$. On argument $A$, $Q_A$ and $R_A$ first give numerals by $A A=C_4$. On a numeral they give an $A$-iterate by repeated left application of the numeral. On an $A$-iterate they give a numeral by $O_a^A A=C_{H_{a+1}}$ followed by actions on numerals. Each row uses at most nine elementary operations.

**67 has a long suffix.** Put $T=T_A$. Then $T A=A(A A) A=O_{16}^A=V$ and

$$
T T=T V T,\qquad T V=V(V A)V=C_{H_{33}}V=O_a^A,\qquad a=16 H_{33}.
$$

Indeed $V A=C_{H_{17}}$ and $V$ adds 16 more tower levels on that numeral. Thus $T T=A^a T$ is $T$ followed by $a$ copies of $A$. The first gives $V$. Each subsequent copy raises the index at most by $g$ by the same alternation as above. The final index is at most $G_{a-1}$, safely below $X$ since $g(j)\ge H_{j+1}$, $G_1\ge H_{17}$ and $G_{15}>16H_{33}+3$.

## Moving a single application

**65.** Set $W=S_B$. We have $B B=B(B D)=C_m$ with $m=2^{256}$. Therefore

$$
W W=(B B B)W=B^m W.
$$

The first action $B W=W(W D)$ gives a numeral. Indeed $W C_n=C_n B C_n=O_n^B C_n$, so each $W$ on a numeral uses only two elementary operations. The remaining $m-1$ actions of $B$ stay numerical. Bounding each by two iterations of $g$ gives final index at most $G_{8+2m}<X$.

**72 and 68.** Row 72 gives $Q_B Q_B=V(V B)$ with $V=B(B B)$ numerical, so the result is a $B$-iterate. Row 68 gives $P_J P_J=J J=J(J D) J$. Here $J(J D)$ is numerical, so the result is a $J$-iterate. Both use fewer than 20 elementary operations.

**59 and 71.** For $F=L$ use $O_j=O_j^L$. Note 192 gives $L L=O_{16}$, $L O_j=O_{g(j)}$, $O_j L=O_{G_{j-1}}$. Row 59 is $P_L(P_L P_L)=(L L)L=O_{k_3}$. Row 71 is $Q_L Q_L=V(V L)$ with $V=L(L L)=O_{G_1}$. Its index is $G_{2G_1-1}$, since $V L$ has index $G_{G_1-1}$ and $V$ applies $g$ another $G_1$ times. Both indices are below $X$.

**Why row 64 is excluded.** Substituting $L$ for $B$ in row 65 gives $S_L S_L=(L L L) S_L=L^{k_3} S_L$. Now $L$ acting on an $S_L$-iterate returns another $S_L$-iterate. The numerically bounded suffix argument of row 65 no longer applies. In fact putting $R(n)=f^{\circ n}(n)$ gives $S_L C_n=C_{R(n)}$, so each $L$ updates index $a$ to $a R^{\circ a}(2)$. This exceeds $g(a)$, and the first update from 1 exceeds 16. The resulting index exceeds $k_4$.

## Check

Run `python3 score_appenders.py`. Its fourteen generated bit strings were checked against the candidate list on kbld.uk, including a negative control for row 64. The checker tests syntax. The size comparisons above are mathematical arguments, without formal verification.
