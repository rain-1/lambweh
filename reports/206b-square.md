# Two changes of seed in 48-bit case 716

*Lambweh note 206b · [Finite checks](../check716.py) · [The 46-bit nested square](203-square-lean.md)*

This 48-bit term has a full β-normal form that is a Church numeral. Its **exact bit length** is $5N+6$ with $N$ below. It loses to the 46-bit square even after adding one exponentiation to its score.

    010001101000010110000001110011101000011100110110
    (λu.u u) (λx.x (λf z.f (f z)) (λy.x (y x)))

Count the unshared BLC encoding under full β-normalization without η. Write $C_n=\lambda f z.f^{[n]}z$ with brackets for iteration and $D=C_2$. Put

$$
 B_X y=X(y X),\qquad F x=x D B_x,\qquad
 U_v=B_{C_v},\qquad T_{a,v}=B_{C_a U_v}.
$$

### The two seed rules

For positive indices,

$$
\begin{aligned}
 U_v C_n &=_\beta C_{u_v(n)}, & u_v(n)&=v^{vn},\\
 T_{a,v} C_n &=_\beta C_{t_{a,v}(n)}, &
 t_{a,v}(n)&=u_v^{[a-1]}\left(\big(u_v^{[an]}(v)\big)^v\right).
\end{aligned}
$$

The first is $C_v(C_n C_v)$. For the second put $P=C_a U_v$. Then $B_P C_n=P(C_n P)$ up to β. The argument $C_n P$ composes the block $n$ times, giving $C_{an}U_v$. The first of the $a$ applications of $U_v$ therefore gives

$$
 C_v((C_{an} U_v)C_v)=_\beta C_{(u_v^{[an]}(v))^v}.
$$

The remaining $a-1$ applications are numerical. The important point is that the seed **inside** this expression is $v$. The other seed enters when $F$ acts on a block,

$$
 F(C_a U_v)=_\beta C_{u_v^{[a]}(2)} T_{a,v}.
$$

Here the seed is **two** because $F$ first supplies $D$.

### Returning from functions to numbers

Abbreviate $U=U_2$, $u=u_2$, $P=C_4 U$, $Q=C_2 F$, $T=T_{4,2}$ and $t=t_{4,2}$. The first contractions give

$$
 F F=_\beta F D B_F=_\beta U^{[4]}B_F,\qquad F D=_\beta P.
$$

Put $r=u^{[4]}(2)$. The innermost application uses

$$
 B_F D=_\beta F Q=_\beta (Q D) B_Q
 =_\beta (F P) B_Q=_\beta C_r T B_Q.
$$

The special call is $T B_Q$. It gives $P(B_Q P)$ and hence

$$
 T B_Q=_\beta U^{[4]}\big(F(F(U^{[4]} Q))\big).
$$

To start the inside computation, $U Q=D(Q D)=_\beta D(C_r T)=_\beta C_{2r}T$. This is a block, so $U^{[2]}Q$ gives the numeral of index $(t^{[2r]}(2))^2$. Two further calls of $U$ give $C_v$ for the $v$ below. Next $F C_v$ gives $C_a U_v$, so $F(F C_v)$ gives $C_p T_{a,v}$. One call of $U$ on that block gives $C_{(t_{a,v}^{[p]}(2))^2}$. The other three calls give $C_w$. Thus the remaining $r-1$ calls of $T$ are numerical. Finally $U B_F=D(B_F D)$ squares the resulting index and three further calls of $U$ finish the job.

$$
\begin{aligned}
r&=u^{[4]}(2),\\
v&=u^{[2]}\!\left(\big(t^{[2r]}(2)\big)^2\right),\\
a&=2^v,\qquad p=u_v^{[a]}(2),\\
w&=u^{[3]}\!\left(\big(t_{a,v}^{[p]}(2)\big)^2\right),\\
z&=t^{[r-1]}(w),\qquad
\boxed{N=u^{[3]}(z^2).}
\end{aligned}
$$

All indices are positive, so each numerical rule follows by finite iteration including $C_i C_j=_\beta C_{j^i}$. Confluence gives a directed reduction to the normal numeral $C_N$.

### Counting nested runs instead of individual calls

Use the [square's functions](203-square-lean.md)

$$
 f(q)=q^{2^q},\quad g(q)=q f^{[q]}(2),\quad R(q)=f^{[q]}(q),\quad h(q)=q R^{[q]}(2).
$$

For $q\ge16$ bounding all current indices, a single $u_v$ costs at most $f(q)$ since $q^2\le2^q$. One $t_{a,v}$ costs at most $f^{[q^2+q]}(q)$, including its middle power. This fits inside $g(g(q))$ because $g(q)\ge q(q+2)$ and $q$ calls of $f$ from two already pass $q$. Thus any one run of at most $q$ calls costs at most

$$
 g^{[2q]}(q)\le g^{[3q]}(16)<h(h(q)).
$$

Indeed $g$ advances by at least one, $h(q)>3q+1$ and $h(x)>g^{[x-1]}(16)$ for $x\ge1$ by the square comparison. This same budget also covers each scalar square, doubling, exponential, or final conversion to a BLC length.

Starting at 16, pay one such budget for each of the following successive instructions,

    u run, double, t run, square, u run, exponentiate,
    u_v run, t_(a,v) run, square, u run, t run, square, u run, encode.

Keep the previous bounds available. The subtraction of one needs no increase. This gives $5N+6\le h^{[28]}(16)$. Using $h(1)>16$ and monotonicity on positive integers gives $5N+6<h^{[29]}(1)$. The square's exponent is $h^{[k]}(1)$ for $k=g^{[15]}(16)\ge31$, proving the gap. This charging argument also covers any fixed chain of these run types within the same budget.

Run `python3 -BO check716.py`. It checks the source, the finite β transitions, the seed and exponent positions at 36 small pairs with a free parameter, and full normal forms for small numerical operators. The large arithmetic and comparison are handwritten.
