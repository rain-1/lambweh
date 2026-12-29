# Three applications turn feedback back into a numeral

*Lambweh note 267 · [Finite checks](../cycle267.py) · [Earlier square](202-nested-square.md) · [Triple square](258-scoreboard.md)*

**48-bit row 798 beats the previous 48-bit leader, even after exponentiating the latter's entire output length.** Row 848 at 50 bits adds an unused lambda. Both still lose to the triple square.

    010001101000010110000001110011101000010111010110
    (λx.x x) F        F x = x D (λy.x y x)        D = λf z.f (f z)

Use full β normalization without η and count bits of the unshared BLC syntax. Equality of terms means β-convertibility, so a finite derivation to a normal form suffices by confluence. Bracketed superscripts mean functional iteration. Composition powers denote the blocks $\lambda z.X^{[j]}z$ for positive j. All bases here are lambdas up to β, so the first power is β-equal to the base.

## The cycle

Write $C_n$ for a positive Church numeral. Set $J(X)y=X y X$, so $F X=X D J(X)$. Fix $n\ge2$ and abbreviate

$$
 U=J(C_n),\quad m=2^n,\quad P=U^m,\quad
 r(t)=n^{t^n},\quad A(t)=r^{[m]}(t),\quad k=A(2).
$$

The first two applications are

$$
 F C_n=P,\qquad F P=Q=J(P)^k .
$$

Indeed $U y=y^{[n]}C_n$ and $U C_t=C_{r(t)}$ since $C_a C_b=C_{b^a}$. Thus $P D=C_k$. Although P and Q are operators, **the third application always gives a numeral**.

Notice that P reads a block of its own kind as a number. For $b\ge1$,

$$
 P(P^b)=C_{E(b)},\qquad E(b)=r^{[mnb+m-1]}(n).
$$

The innermost U applies $P^b$ n times to $C_n$, then the other $m-1$ copies of U act numerically. Since $J(P)y=P y P$, an input with $P y=C_s$ gives $J(P)y=P^s$. Hence

$$
 Q^{[j]} C_t = P^{q(t,j)},\qquad
 q(t,j)=E^{[kj-1]}(A(t)).
$$

This also deals with Q used as an argument. Put $v=q(n,n)$, so $U Q=Q^{[n]} C_n=P^v$. One more U gives $C_{r^{[mnv]}(n)}$. Consequently

$$
 J(Q) C_t=P^{q(t,1)} Q=C_{Z(t)},\qquad
 Z(t)=r^{[mnv + m q(t,1)-2]}(n).
$$

The two subtracted copies are the two U calls just evaluated. Now $F Q=(Q D) J(Q)=P^{q(2,1)} J(Q)$. The first U iterates $J(Q)$ n times on $C_n$. Every subsequent U acts numerically. We have proved

$$
 F^{[3]}C_n=C_{H(n)},\qquad
 H(n)=r^{[m q(2,1)-1]}(Z^{[n]}(n)).
$$

All quantities on the right use the original fixed n. On the next cycle, start afresh with $H(n)$.

## The exact output

Reinstate subscripts on the functions that depend on n. Define $B(n)$ by $J(F) C_n=F C_n F=P_n F=C_{B(n)}$. The first $U_n$ gives $F^{[n]}C_n$. Put $b=H^{[\lfloor n/3\rfloor]}(n)$. This first result is respectively $C_b,P_b,Q_b$ for remainders 0, 1, 2. At most two more $U_n$ calls return a numeral. Explicitly, with $m_a=2^a$,

$$
 B(n)=\begin{cases}
 r_n^{[m_n-1]}(b) & n\equiv0\\
 r_n^{[m_n-2]}(r_b^{[m_b n]}(n)) & n\equiv1\\
 r_n^{[m_n-3]}(r_b^{[m_b n q_b(n,n)]}(n)) & n\equiv2 .
 \end{cases}
$$

The last case uses $U_n Q_b=Q_b^{[n]}C_n=P_b^{q_b(n,n)}$. These expressions give $B(n)\ge b$.

Finally $V=J(D)$ satisfies $V x=x(x D)$, so $F F=V^{[4]} J(F)$. The first V gives $C_{B(B(2))}$. Each remaining V sends $C_a$ to $C_{2^{a^2}}$. For $w(a)=2^{a^2}$ the score is therefore

$$
 \boxed{5w^{[3]}(B(B(2)))+6}.
$$

## Between the square and the triple square

Use [note 258](258-scoreboard.md#exact-score) with
$f(x)=x^{2^x}$, $g(x)=x f^{[x]}(2)$, $R(x)=f^{[x]}(x)$, $h(x)=x R^{[x]}(2)$, $k_3=g^{[15]}(16)$ and $e=h^{[k_3]}(1)$. The previous 48-bit leader scores $32\cdot 2^e-26$.

**Lower bound.** For $x,n\ge2$ we have $r_n(x)\ge2^{x^2}$ and $r_n^{[2]}(x)\ge f(x)$. In $E_n(a)$ the first a iterations already reach a, the next $2a$ cover $R(a)$ and one more squaring covers $g(a)$ as well. There are at least $8a+3$ iterations available. Hence $E_n(a)\ge\max(R(a),g(a))$.

Now $q_n(2,1)=E_n^{[k-1]}(k)$ exceeds $h(n)$, since $k=A_n(2)>n+3$, and an extra squaring pays for the factor n. Thus $H(n)>h(n)$ already from the outer iteration count in H. Also $q_2(2,2)> 3(k_3+4)$ since $k=A_2(2)>32$, giving more than fifteen g steps from at least 16 and another squaring. The last case for $B(2)$ gives at least that much. Consequently $B(B(2))$ exceeds $h^{[4]}(e)$, which exceeds $2^{32\cdot2^e}$ by $h(x)>2^x$ for $x\ge2$.

**Upper bound.** Start with a common bound $x\ge2$ for all register values. One call of $r_n(t)$ costs at most two updates $x\mapsto f(x)$ since $t^n\le x^x\le f(x)$. An iteration of r of length bounded by $4x^4+4$ therefore costs at most four R updates. Indeed $R^{[3]}(x)>8x^4+8$ and the fourth R supplies that many f calls. In particular A and E cost at most five R updates each, including the computation of m first if necessary.

For q first compute m, k and the initial A value. These use at most twelve R updates. With y the resulting bound, at most $5y^2$ more R updates cover the loop of E calls. A pair of h updates covers these since $h(y)>5y^2+y$ and the first y calls of R inside the second h reach y from two. Also $h(z)\ge R(z)$ for $z\ge2$ (inside h the last R starts at least at z). Thus twenty h updates cover q. This estimate takes both arguments into account. Two q calls and one r loop give Z within fifty h updates. Counting the n calls of Z and the last q and r loop, we get $H(n)\le h^{[100n]}(n)$.

In the notation of note 258, $d(x)=h^{[p^{[x-1]}(k_3)]}(x)$ exceeds $h^{[1000x]}(x)$ since $p(y)\ge2y$ for $y\ge16$. Thus $H(x)<d(x)$. After the H loop in B, at most fifty h updates cover its remaining operations by the same q and r estimates. In particular $B(2)\le h^{[50]}(2)<e/2$. For $n=B(2)$, one further d call covers the end of B and another covers the three w calls, encoding and the unused binder. Since $d(1)=e>n$ and $1+\lfloor n/3\rfloor+2<e$, even the padded score falls below $d^{[e]}(1)$ and hence below the triple square.

Run `python3 -B cycle267.py`. It checks the original and padded sources, the symbolic opening with free variables, and small instances of the block and numeral rules. The general identities, iteration and bounds are handwritten.
