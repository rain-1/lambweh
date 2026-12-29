# Three applications erase two layers of appenders

*Lambweh note 204b · [Finite β checks](../odd_appender.py) · [Archived 48-bit panel](../results/rankings/remaining48.csv)*

One of the 48-bit programs newly proved to normalize has a Church numeral as its entire answer. It is enormous, yet smaller than the [44-bit spine](192-score44.md). Here is its exact index, and a termination argument that works for an infinite family.

    010001101000010110000001110011100111010000110110
    (λu.u u) (λx.x (λf z.f (f (f z))) (λy.y x))

This is zero-based index 714 among `full == unknown` in the archived panel. We measure the unshared BLC encoding after full β-normalization without η. Write $C_n=\lambda f z.f^{[n]}z$ for a Church numeral. A bracketed exponent counts functional iterations, with zero iterations the identity. Write $v[u]_k$ for a **left-associated** application of $v$ to $k$ successive copies of $u$.

## Exact answer

Define

$$
 A_0=3,\qquad A_{j+1}=3^{A_j},\qquad
 t(x)=A_{27(x+1)-1},\qquad a=A_{27},
$$

$$
 b=t^{[(a-1)/2]}(3),\qquad c=t^{[(3a-1)/2]}(3).
$$

The normal form is **$C_I$**, with

$$
 \boxed{I=A_{27(b+c)+22},\qquad N=5I+6\ \text{bits}.}
$$

The sum $b+c$ comes from two independent passes through the same list of appenders. The first pass leaves a suffix. The second pass works only on the prefix. That suffix still contributes to the final tower height.

## An odd parameter gives a three-call return law

Let $m,n$ be odd integers at least three, and set

$$
 F x=x\,C_m\,(\lambda y.y\,x),\quad B_u=\lambda y.y\,u,\quad
 T(x)=n^x,\quad p=m^n,\quad a=T^{[p]}(m).
$$

Here $F$ abbreviates the literal lambda with its body as displayed. The source above is a self-application of $F$ at $m=3$. For the general argument let $P=\lambda z.z[C_n]_p$ and $Q=\lambda z.z[P]_a$. By $C_x C_y=_\beta C_{y^x}$ and the action of Church iteration,

$$
 F C_n=_\beta C_p B_{C_n}=_\beta P,\qquad
 F P=_\beta C_m[C_n]_p B_P=_\beta C_a B_P=_\beta Q.
$$

One more call begins with $F Q=_\beta C_m[P]_a B_Q$. **Every pair of $P$ arguments returns to a numeral.** Indeed

$$
 C_x P P\to^* P[C_n]_{xp}\to^* C_n[C_n]_{(x+1)p-1}
 =_\beta C_{t(x)},\qquad t(x)=T^{[(x+1)p-1]}(n).
$$

The first appender sees one copy of $C_n$, which accounts for the subtraction of one. Both $a$ and $na$ are odd. Put $b=t^{[(a-1)/2]}(m)$ and $c=t^{[(na-1)/2]}(n)$. Peeling the first set of pairs gives

$$
 F Q=_\beta C_b P B_Q
 =_\beta B_Q[C_n]_{bp}
 \to C_n Q[C_n]_{bp-1}.
$$

One more copy of $C_n$ starts the second pass. Its computation is

$$
 C_n Q C_n=_\beta C_n[P]_{na}=_\beta C_c P.
$$

The next copy gives $C_c P C_n=_\beta C_n[C_n]_{cp}$. There are $bp-3$ untouched copies, hence

$$
 \boxed{F^{[3]} C_n=_\beta C_{T^{[(b+c)p-3]}(n)}.}
$$

This is an odd numeral again. These β-conversions identify finite normal forms by confluence. No bound on a reduction step counter is assumed.

## Launch and termination of the family

The self-application contracts as follows, with $q=m^m$,

$$
 F F\to F C_m B_F=_\beta C_q B_{C_m} B_F
 =_\beta B_F[C_m]_q\to C_m F[C_m]_{q-1}
 =_\beta (F^{[m]} C_m)[C_m]_{q-2}.
$$

Apply the three-call law repeatedly. Zero leftover calls give a numeral directly. One gives $P$, so the next argument gives a numeral. Two give $Q$, so the next argument gives $C_m[P]_a=_\beta C_b P$ and a further one gives a numeral. There are always at least two arguments left. All remaining arguments are numerals too. Thus **every odd $m\ge3$ gives a numeral**.

At $m=3$ there is exactly one triple, then $27-2=25$ copies of $C_3$. Those copies increase the height $(b+c)27-3$ by 25, proving the claimed $+22$.

## Between two spine scores

Use the [spine notation](202-nested-square.md)

$$
 f(x)=x^{2^x},\quad g(x)=x f^{[x]}(2),\quad
 k_3=g^{[15]}(16),\quad k_4=g^{[k_3-1]}(16).
$$

The three- and four-copy spines of $L=\lambda x.x\,C_2\,x$ have scores $22\cdot2^{k_3}-18$ and $22\cdot2^{k_4}-18$. In fact

$$
 22\cdot2^{k_3}-18 < 5I+6 < k_4.
$$

For the lower bound, $f(v)\le 3^{3^v}$ for $v\ge2$ because $\log_3 v\le v\le (3/2)^v$. Thus $A_{2x}\ge f^{[x]}(2)>x$. One more step at least squares this value, giving $t(x)>g(x)$ for $x\ge3$. Since $t(3)>16$ and $(3a-1)/2\ge16$, we have $c>k_3$. The index $I$ exceeds $3^{3^c}$ since $A_j>j$ and its height is at least $c+2$. This suffices for the first inequality.

For the upper bound, $A_j\le f^{[j+1]}(2)$ since $f(2)=16$ and $f(v)\ge3^v$ for $v\ge3$. Also $g(x)\ge64x$ for $x\ge3$. Thus $t(x)\le g(g(x))$ since $27(x+1)\le g(x)$. It follows that

$$
 a\le g^{[2]}(16),\qquad b\le c\le g^{[3a-1]}(16).
$$

As $27(b+c)+23\le64c\le g(c)$, the same comparison gives $I\le g(g(c))$. Therefore $5I+6<g(I)\le g^{[3a+2]}(16)\le k_4$, since $k_3\ge g^{[3]}(16)\ge64a$. This also rules out a win against the [46-bit nested square](203-square-lean.md).

Run `python3 -BO odd_appender.py`. It checks the source, the 27-copy launch and finite instances of the appender identities by β-substitution. The general identities, parity argument and order comparison are mathematical proofs on paper.
