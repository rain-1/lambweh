# Two nested feedback laws for a 46-bit holdout

*Lambweh note 213c · [Specialist 11, broad row 38](../results/reconcile46/full46.csv) · [The same F with the other bracketing](213b-strict.md)*

~~~text
0100011001101000011000000111100111001111000110
(λu.u (u u)) F
F = λx.x (λy z.x (y (x (λw.z))))
~~~

**This program has a weak-head answer. Full normalization remains open.** The first feedback law consumes two constant binders and returns the computation carried inside them. The second needs just one, and exposes a new pending argument.

## Trace convention

All definitions below are templates. Write $K(x)=\lambda z.x$ with z fresh, $L(x)=\lambda y z.x\,(y\,(x\,(K z)))$, $F=\lambda x.x\,(L x)$ and $D(x)=\lambda z.F(x z)$. Use juxtaposition for either template insertion or left-associative application. In particular $F x$ is a redex and $L x$ denotes a literal abstraction. Write

$$
 E(x)=F(D x),\qquad Z(x)=L(D x).
$$

Thus $E(x)\to^*F(x(Z x))$ and $E(K x)\to^* F x$. A trace $a\rightsquigarrow b$ means a finite sequence of β-contractions yields b **with a possibly empty trailing argument list**. An existing suffix remains intact on the far right. We only use this notation for a head prefix. Under a binder or inside an operand we use exact reductions only.

A possible route to a divergence proof would be to close a cycle of such traces. For a weak-head normalizing term, an arbitrary β-contraction cannot increase the number of leftmost head steps needed to expose its lambda. For a proof, induct on that number. At zero the outer lambda persists. At positive length, contracting the next head redex saves one step. Any other contraction is within the body of its operator or in one of the arguments. Do the head step first and contract all copies of that other redex. The resulting term is identical up to names, so induction gives the inequality after the head step, and hence before it. This argument also applies to a finite list of off-path contractions by successive application of the induction hypothesis. In particular a cycle with additional operands at every round and at least one actual head contraction per round is impossible for a weak-head normalizer.

## Putting the source into the calculus

Set
$$
 B=L(L F),\quad T=D B,\quad J(x)=F(T x),\quad
 Q_x=L(B x)\,(L(L(B x))).
$$

Direct reductions give $F F\to^*T$, $B x\,z\to^*D(x(K(F z)))$ and $F(L(B x))\to Q_x$. Therefore $J(x)\to^* E(x(K Q_x))$ and $J(K z)\to^*E(z)$.

Set
$$
 U=\lambda z.K(J(F z)),\quad M(y)=L(U)\,y,\quad
 A=\lambda z.K(J(M(J z))).
$$

Indeed $B(L T)\to^* U$, by opening on z and using $(L T)(K(F z))\to^*K(T(F z))$ and $D(K v)\to^* K(F v)$. Then

$$
 F(F F)\to^* F T\to^* F(B(L T))\to^* F U\to^* K(J(F(L U))).
$$

We have $U(K z)\to^* K(J z)$, hence $L(L U)(U(K z))\to^*K(M(J z))$. Consequently $F(L U)\to^* A$ by opening its reduct $L U(L(L U))$ with z. The remaining full question is normalization of $J(A)$.

## The common calculation

For $x=A$ or $x=M(y)$ write $x v\to^* K(g_x(v))$, where

$$
 g_A(v)=J(M(J v)),\qquad
 g_{M(y)}(v)=J(F(y(K(J v)))).
$$

Two formulas will carry the computation. First

$$
 E(x(K q))\to^* F(g_x(K q)).
$$

Second, with $p=K(E(Q_{M(y)}))$,

$$
 J(M(y))\rightsquigarrow y\,p\,(L(y p)).
$$

For the second formula use the first on $J(M(y))\to^*E(M(y)(K Q_{M(y)}))$. The result reduces to $F(J(F(y p)))$. Here $J(a)\to^*F((a(K Q_a))(Z(a(K Q_a))))$, so the head becomes $F(y p)$ with extra operands. One further step gives the claimed prefix. In particular $J(M(y))$ leaves **at least one** further operand after the displayed two.

For any v put $G_x(v)=F(Q_x v)$. The following three stages make a single calculation, with $b=B x$.

$$
\begin{aligned}
 q_1&=(L b)(F(g_x(K v))),\\
 q_2&=F\big((F(g_x(K v)))\,(b(K(Z q_1)))\big),\\
 G_x(v)&\to^* E(x(K q_1)),\\
 E(q_1)&\to^* E(x(K q_2)),\\
 E(q_2)&\rightsquigarrow g_x(K v).
\end{aligned}
$$

To check the first stage expand $Q_x v$ to $b((L(L b))(b(K v)))$. Now $b(K v)\to^*D(x(K v))$, and the rule for B puts $F((L(L b))(D(x(K v))))$ under K. This reduces to $q_1$ because applying the D to any operand gives $F(g_x(K v))$ here. The next stage uses $E(q_1)\to^*F(q_1(Z q_1))$ and the rule for B again. At the final stage $F(q_2(Z q_2))$ exposes $F(g_x(K v))$ with more operands.

## When the three stages can be linked

Suppose for one of the two x we know, uniformly in q,

$$
 F(g_x(K q))\rightsquigarrow E(q).
$$

Then the first stage links to the second, and the second to the third, giving $G_x(v)\rightsquigarrow g_x(K v)$. The same condition gives $G_x(v)\rightsquigarrow E(v)$ because the third stage exposes $F(g_x(K v))$ itself before its final step.

Define
$$
 W_x=Z(Q_x),\qquad H_x=W_x\,(Z W_x).
$$

Under the stated condition $H_x\,u$ reaches **the third stage of $G_x(K u)$**, retaining the suffix of that stage. Here are all the intervening calls. Write $w=W_x,\ h=H_x,\ d=Z(w)(D(Q_x)(K u))$. Then
$$
 h u\to^* G_x(d)\rightsquigarrow E(d)
 \to^*F(d(Z d))\rightsquigarrow G_x(e)\rightsquigarrow E(e),
$$
where
$$
 a=D(Q_x)(K u)\,(D(w)(K(Z d))),\qquad e=a\,(D(Q_x)(K(L(w a)))).
$$
Indeed $d(Z d)$ reduces to $F(w a)$ and this inner F supplies the additional operand $L(w a)$ while an outer F adds a trailing operand. In $E(e)\to^*F(e(Z e))$ the head $D(Q_x)(K u)$ gives exactly $G_x(K u)$. Each occurrence of $G_x$ at the head can now use all three stages.

## The first feedback loop

For $x=A$ the linking condition holds because $g_A(K q)\to^*J(M(E q))$. The prefix for $J(M(y))$ therefore gives
$$
 H_A u\rightsquigarrow
 u\,(L u)\,(K(E(Q_{M(F u)})))\,
 \big(L((F u)(K(E(Q_{M(F u)}))))\big).
$$
Here we used $E(K u)\to^*F u$ in the third stage. There is at least one further operand.

Put $t=L(H_A)$ and $X=M(F t)$. For every e,
$$
 t\,(L t)\,(K e)\rightsquigarrow e\,(L e).
$$
To verify this let $b=H_A(K(K e))$ and $v=(L t)b$. The left side reduces to $H_A v$, which starts with $v(L v)$ and a further operand c. This gives
$$
 t\,(b\,(t(K(L v))))\,c\to^*
 H_A\big((b\,(t(K(L v))))\,(H_A(K c))\big).
$$
The prefix rule for $H_A$ now exposes b with a tail. Applying the same rule to b itself, its two constant binders swallow the first two operands. The third is $L((F(K(K e)))(K(\cdots)))$, which reduces to $L e$. Thus the displayed trace retains at least one more operand after $L e$.

In particular $J(A)\to^*E(A(K Q_A))\to^*F(g_A(K Q_A))\rightsquigarrow E(Q_A)$. This reduces to $G_A(W_A)$, which reaches $E(W_A)\to^*F(H_A)\to H_A t$. The prefix for $H_A t$ and the loop above bring us to $E(Q_X)$ with a tail.

## The second feedback loop

Now $g_X(K q)\to^*J(F((F t)(K(E q))))$. Its head trace exposes $F t$ followed by $K(E q)$ and more operands. Hence
$$
 F(g_X(K q))\rightsquigarrow t\,(L t)\,(K(E q))
 \rightsquigarrow E(q)\,(L(E(q))).
$$

This proves the linking condition for X, including a compulsory next operand. Thus $E(Q_X)\rightsquigarrow E(W_X)\to^*F(H_X)\to H_X(L H_X)$. At the third stage of $G_X(K u)$ the stronger condition gives $E(K u)(L(E(K u)))$, so
$$
 H_X u\rightsquigarrow u\,(L u)\,(L(F u))
$$
with at least one further operand.

## Why the apparent loop is still open

Put $s=L(H_X)$ and $p=F s$. Then $H_X s\rightsquigarrow s(L s)(L p)$. For any v we have
$$
 p\,v\rightsquigarrow v\,(L v).
$$
Indeed $p\,v\to s(L s)v$. Put $b=H_X(K v)$ and $d=(L s)b$. Expanding s gives $H_X d$, then $d(L d)c$ for a further c, then $H_X((b(s(K(L d))))(H_X(K c)))$. The prefix for $H_X$ exposes b. Applying it once more on b, the single constant binder swallows the first operand. The resulting head is v with operand $L(F(K v))$ which simplifies to $L v$. At least one further argument remains.

Consequently $H_X s$ reaches the same head prefix as $p(L p)$, and applying this law shows that the computation reaches $(L p)(L(L p))$ with some further argument b. This exposes $p((L(L p))(p(K b)))$. The new operand is **different**. In particular $F s$ contracts to $s(L s)$, leaving the next argument to the calling context. It would take more information about that context to prove infinite descent. Neither this recurrence nor the bounded checks give a full verdict.

## Reproduction

Run `python3 -BO feedback46.py`. The [checker](../feedback46.py) checks the source, preliminary identities on fresh variables, the three stages for A and X, and the head reductions connecting the stages. It expands literal templates, including $L(F)\,u\to^*D(u)$, $D(K u)\to^*K(F u)$ and $(L u)(K v)\to^*K(u v)$ under binders. It checks the individual traces used to derive the laws. Their composition and the argument-list accounting above are handwritten.
