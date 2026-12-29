# A long row of identical pairs changes meaning after one pass

*Lambweh note 205c · [Replay](../blocks48.py) · [Archived source](../results/rankings/remaining48.csv)*

The 48-bit input in data row 914 of the original rankings CSV has full normal form a Church numeral. Its score lies strictly between the three- and four-copy spines of [note 136](136-five-copies.md), so it loses to the [46-bit square](203-square-lean.md). A long stream of pairs looks capable of repeatedly launching a powerful iteration. The trick is that **only the first pass does so**.

~~~text
010001101000011000010110011100000011100111010110
(λu.u u) (λx.x (λy.y (x D) x))     D = λf z.f (f z)
~~~

We use full β-normalization without η and count bits of the unshared BLC syntax tree. Application associates left. Use $C_n=\lambda fz.f^{[n]}z$ with brackets for iteration and $t[X,Y]_j$ for $t$ followed by $j$ pairs of arguments $X,Y$. Term equalities below allow β-conversion.

## Two actions of a block

Let $D=C_2$, $T_X=\lambda y.y(X D) X$, $F=\lambda x.x T_x$. Put

$$
 p_n=2^n,\qquad A_n=C_{p_n},\qquad B_n(x)=n^{p_n^x}.
$$

With $N=C_n$, $F N$ is the block $P_n=\lambda z.z[A_n,N]_n$ because $N D=A_n$. Each appended pair acts on $C_x$ by $B_n(x)$, since $C_a C_b=C_{b^a}$ for positive indices. In particular $P_n D=C_{\alpha_n}$ with $\alpha_n=B_n^{[n]}(2)$.

**Block as operand.** $F P_n$ gives $P_n T_{P_n}$ and then

$$
 A_n(P_n D)P_n N[A_n,N]_{n-1}.
$$

The first two terms give $C_{\beta_n}$ with $\beta_n=\alpha_n^{p_n}$. Each of its $\beta_n$ copies of $P_n$ appends $n$ pairs to $N$. Therefore $F^{[2]} C_n=C_{S(n)}$ with

$$
 S(n)=B_n^{[n\beta_n+n-1]}(n).
$$

**Block as operator.** $P_n F=F[A_n,N]_n$. The prefix $F A_n N=P_{p_n}N$ gives $N[A_{p_n},A_n]_{p_n}$. Hence $P_n F=C_{Z(n)}$ with

$$
 Z(n)=B_n^{[n-1]}(B_{p_n}^{[p_n]}(n)).
$$

## The launch and the change of phase

Write $P=P_2=F D$. Since $T_F D=D P F=P(P F)$,

$$
 F F=F T_F=T_F T_{T_F}=T_{T_F}P F
 =P(T_F D)T_F F=F[A_2,D]_6 T_F F.
$$

Each copy of $P$ contributed two pairs. The prefix $F A_2 D=P_4 D$ is a numeral. Put

$$
 W(x)=B_2^{[2x-1]}(B_4^{[4]}(2)),\qquad m=W(3).
$$

The six pairs yield $C_m$, leaving $C_m T_F F=F[P,F]_m$. The first two pairs yield

$$
 F P F P F=C_s F P F,\qquad s=S(2).
$$

Here $s$ is even. The expression $C_s F P$ gives $F^{[s]}P=F^{[s-1]} C_s$. Pairing the first $s-2$ applications of $F$ and keeping the last one gives $P_q$ with $q=S^{[(s-2)/2]}(s)$. Applying the trailing $F$ gives the numeral $C_{Z(q)}$.

Every remaining pair now acts directly on a numeral. In fact

$$
 C_x P F=P^{[x]} F=F[A_2,D]_{2x}=C_{W(x)}.
$$

The prefix $F A_2 D$ again accounts for the subtraction of one in $W$. Therefore the original program has full normal form $C_N$ where

$$
 \boxed{N=W^{[m-2]}(Z(q)),\qquad \text{score}=5N+6.}
$$

Every iteration here is finite, and the final numeral is β-normal. Confluence turns the conversions into a directed reduction to that numeral.

## Locating the score

Use $f(x)=x^{2^x}$, $g(x)=x f^{[x]}(2)$, $G_i=g^{[i]}(16)$, $k_3=G_{15}$, $k_4=G_{k_3-1}$. The three- and four-copy spines of $L=\lambda x.x D x$ score $22\cdot2^{k_j}-18$ for $j=3,4$ respectively.

For $2\le n,x\le u$, $B_n(x)\le f(f(u))$ since $nx\le u^2\le f(u)$. Also $g(n)\ge4n2^n$ since $f(2)=16$ and $f$ at least doubles its argument thereafter. Thus

$$
 Z(n)\le f^{[2(n+p_n)]}(p_n)\le f^{[3(n+p_n)]}(2)\le g(g(n)),
$$

using at most $p_n$ extra steps from two to reach $p_n$. Similarly $W(x)\le f^{[4x+6]}(4)\le f^{[4x+7]}(2)\le g(g(x))$.

We have $\alpha_n\le f^{[3n]}(2)$ and $\alpha_n\ge n$, so $\beta_n\le f(\alpha_n)\le g(g(n))$. With $z=g(g(n))$,

$$
 S(n)\le f^{[2n\beta_n+3n]}(2)\le g(g(z))=g^{[4]}(n)
$$

because $2n\beta_n+3n\le 2z^2+3z\le g(z)$. Consequently $m\le G_2$, $s\le G_4$, $q\le G_{2s+4}$ and $N\le G_{2s+2m+2}$. The last subscript is less than $k_3-1$ since $g(x)\ge16x$ for $x\ge2$ and $k_3=G_{15}$. Thus $N<k_4$ and the four-copy spine wins.

For the other direction, $B_n(x)\ge f(x)$ for $n,x\ge2$ since $2^{nx}\ge 2^x\log_2 x$. Hence $S(n)\ge f^{[n+1]}(2)\ge g(n)$, using $f(y)\ge y^2$ for $y=f^{[n]}(2)\ge n$. In particular $s\ge g(2)>34$, so $q\ge G_{16}=g(k_3)$. Since $g(x)\ge 2^{2x}$ for $x\ge2$ by doubling $x-1$ times before the last exponential, $q>22\cdot2^{k_3}$. Neither $Z$ nor $W$ decreases the index. This proves strict separation.

Run `python3 -BO blocks48.py`. It checks the original BLC source, matches the launch by 23 head contractions followed by 13 more to expose the nineteen numeral expressions, and checks the block identities at indices one through nine. The symbolic score and unbounded proof above are handwritten.
