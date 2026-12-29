# When an odd count eats the next argument

*Lambweh note 205b · [Reproduction](../odd48.py) · [43-bit precursor](score43.md) · [48-bit archive](../results/rankings/remaining48.csv)*

The [archived 48-bit panel](../results/rankings/remaining48.csv) had both questions open for

~~~text
010001101000011000010110000001110011100111010110
(λu.u u) (λx.x (λy.y (λf z.f (f (f z))) x))
~~~

It **normalizes to a Church numeral**. Its score exceeds the fifteen-copy spine, an 88-bit relative of the [wiki's 48-bit spine](136-five-copies.md). It falls short of both [47-bit row 139](205-archive48.md) and the [46-bit nested square](203-square-lean.md).

The only change from the 43-bit record credited to mxdys is to replace Church two by three. Yet the 43-bit output is a branching tree and the 48-bit output a unary numeral. The difference is parity.

## A theorem for every positive seed

Use full β-normalization without η and count bits of the unshared BLC syntax tree. Application associates left. Write $A^{[i]}x$ for functional iteration and $x[A,B]_i$ for $x$ followed by $i$ argument pairs $A,B$. Let

$$
 C_n=\lambda fz.f^{[n]}z,\quad D=C_d,\quad T_X=\lambda y.y D X,\quad
 F=\lambda x.x T_x,\quad M=\lambda u.u u.
$$

For every $d\ge1$ the $33+5d$ bit term $M F$ has a full normal form, so also reaches weak head. Define

$$
 J=d^d,\quad E(x)=d^x,\quad H_0=1,\quad H_{i+1}=E(H_i),\quad
 B_n(x)=n^{d^x},\quad S(n)=B_n^{[(J+1)n-1]}(n).
$$

All equations on terms below are β-conversions or directed reductions. Each iteration count is finite. We use $C_a C_b=_\beta C_{b^a}$ for positive indices. In particular $D D=_\beta C_J$. The launch is

$$
 F F\to F T_F\to T_F T_{T_F}\to T_{T_F} D F\to D D T_F F
 =_\beta F[D,F]_J.
$$

For $N=C_n$, $F N$ gives the operator $P_n=\lambda z.z[D,N]_n$. The first pair $F D F$ therefore gives $F[D,D]_d$. Its prefix $F D D$ gives $D[D,D]_d$. The remaining $2d-2$ copies of $D$ make a left spine of $4d-1$ copies, hence $C_{H_{4d-1}}$. This already finishes $d=1$ with $C_1$. Otherwise absorb the next $D$. There remain $J-1$ occurrences of $F$, separated by single copies of $D$, after the head numeral $C_{H_{4d}}$.

Applying $F$ twice to a numeral returns a numeral,

$$
 F P_n \to P_n T_{P_n}
 \to T_{P_n} D N [D,N]_{n-1}
 \to D D P_n N [D,N]_{n-1}
 =_\beta N [D,N]_{(J+1)n-1}.
$$

Indeed $J$ copies of $P_n$ each append $n$ pairs. One pair following $C_x$ gives $C_{B_n(x)}$. Thus $F^{[2]} C_n=_\beta C_{S(n)}$.

## Even seeds leave one operation

Let $d$ be even. $S$ preserves evenness. Hence $C_m F D$ for even $m$ yields $C_{G(m)}$ with $G(m)=S^{[m/2]}(d)$. The $J-1$ trailing occurrences of $F$ give $J-2$ such transitions and a final $F$ alone. Put $m=G^{[J-2]}(H_{4d})$. The final term $C_m F$ has a normal body generated from a fresh name $z$ by

$$
 t_0=z,\qquad t_{i+1}=t_i(\lambda y.y D t_i).
$$

The second copy shifts each of $2^i$ occurrences of $z$ under one more binder. Thus body sizes satisfy $b_0=2$, $b_{i+1}=2b_i+5d+16+2^i$. Restoring the outer binder gives $(m+10d+36)2^{m-1}-(5d+14)$ bits. At $d=2$ this recovers the [43-bit formula](score43.md).

## Odd seeds consume two operations at once

Suppose $d\ge3$ is odd. $S$ preserves oddness. For odd $m$ put

$$
 q(m)=S^{[(m-1)/2]}(d).
$$

Then $C_m F D$ gives $P_{q(m)}$. The spare application of $F$ has constructed an operator instead of a number. The crucial observation is what happens when this operator **gets the next $F$ as input**. Writing $q=q(m)$,

$$
 P_q F\to F[D,C_q]_q
 =_\beta C_q[D,D]_d[D,C_q]_{q-1}.
$$

That is a numeral again. Define $Z(q)=B_q^{[q-1]}(E^{[2d]}(q))$. We just proved $C_m F D F=_\beta C_{Z(q(m))}$. The $J-1$ trailing occurrences of $F$ split into $r=(J-1)/2$ groups $F,D,F$ separated by one $D$. Every result is odd. Therefore

$$
 m_1=H_{4d},\quad y_i=Z(q(m_i)),\quad m_{i+1}=E(y_i)\ (i<r),
 \qquad\boxed{M F=_\beta C_{y_r},\quad |{\rm NF}(M F)|=5y_r+6}.
$$

At $d=3$ there are thirteen groups. The numeral obtained in the last one is already a normal form. Both parity arguments give actual normalization by confluence.

## Thirteen groups beat fifteen copies

Use the [spine](136-five-copies.md) with $L=\lambda x.x C_2 x$. Its $j$-copy left-associated source $(\lambda u.u\cdots u)L$ costs $4j+28$ bits and scores $22\cdot2^{k_j}-18$ for $j\ge2$, where

$$
 f(x)=x^{2^x},\quad g(x)=x f^{[x]}(2),\quad G_i=g^{[i]}(16),
 \quad k_2=16,\quad k_{j+1}=G_{k_j-1}.
$$

Here $G_i$ is the spine sequence. For every odd $d\ge3$ and $n\ge d$, $S(n)\ge g(n)$. To see this, $B_n(x)\ge2^{2^x}$ and $B_n(x)\ge2x$ for $x\ge2$. Hence $f(x)\le 2^{2^{2x}}\le B_n(B_n(x))$. Spend $2n$ steps of $B_n$ from $n$ to reach at least $z=f^{[n]}(2)\ge n$. One more step reaches $z^2$ or more, enough for $g(n)$. The budget $(J+1)n-1$ suffices.

If $m_i\ge2k_j+5$, we have at least $k_j+2$ iterations in $q(m_i)$. The first passes 16, leaving

$$
 q(m_i)\ge G_{k_j+1}=g(g(k_{j+1})).
$$

This exceeds both $2k_{j+1}+5$ and $22\cdot 2^{k_{j+1}}$ since $g(x)\ge 2^{2x}$ for $x\ge2$ because the first $x-1$ applications of $f$ from two reach at least $2x$, then the last one exponentiates. Neither $Z$ nor $E$ decreases the result. Starting at $m_1\ge2k_2+5$, the last group therefore beats the $(r+2)$-copy spine. At $d=3$ this gives $13+2=15$ copies.

## Why the square still wins

For $d=3$ and $n,x\le u$, $n,x\ge3$, we have $B_n(x)\le f(f(u))$ since $x\log_2 3\le f(u)$. Also $E(u)\le f(u)$. Thus

$$
 S(n)\le f^{[56n]}(n)\le f^{[57n]}(2)\le g(g(n)),\qquad
 E(Z(n))\le f^{[2n+5]}(n)\le g(g(n)).
$$

Here $g(n)\ge57n$ for $n\ge3$ since $f^{[2]}(2)=2^{262144}$. Consequently $q(m)\le G_{m-1}$ and $E(Z(q(m)))\le G_{m+1}$.

Use $a_i=h^{[i]}(1)$ from [the square comparison](203-square-lean.md), where $R(x)=f^{[x]}(x)$ and $h(x)=xR^{[x]}(2)$. We know $h(x)>G_{x-1}$ for $x\ge1$. Since $a_1\ge2$, $a_2>G_1=16 f^{[16]}(2)>H_{12}+3$ by $E(u)\le f(u)$ from three upwards. Whenever $a_i\ge m+3$, the next $a_{i+1}>G_{m+2}$ exceeds $E(Z(q(m)))+3$. After thirteen groups $a_{15}>y_{13}$, so $5y_{13}+6<a_{16}$. This is below both [47-bit row 139](205-archive48.md) and the [46-bit square](203-square-lean.md).

## Replay

Run `python3 -BO odd48.py`. It checks the original unresolved source and matches the exact pending arguments by ordinary head contractions. At 48 bits it takes 60 contractions to reach the 27 pairs and 12 more to expose eleven copies of $D$ followed by the remaining 26 pairs. The analogous counts at 43 bits are 17 and 10. The checker also tests both operator rules and the tree lengths for $1\le n\le9$ at $d=2,3$, plus the complete unit case. The unbounded conclusion and score comparisons are mathematical arguments, without a Lean certificate.
