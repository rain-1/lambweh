# An interval of calls that can never return

*Lambweh note 115 · Rows 15, 16, 18 and 21 at [45 bits](../results/stacks/remaining45.csv), rows 65 and 71 at [46 bits](../results/stacks/remaining46.csv)*

All six start at $(\lambda x.xx)F$ with $F x=x(H x)$. Write $Kxy=x$, $Qxy=y$ and $Ix=x$. Application associates left, and $K^k t$ means $k$ nested $K$ wrappers. The symbol $H$ has a different definition in each program.

Rows 18, 21 and 71 diverge at weak head. Rows 15, 16 and 65 reach lambdas and lack full β-normal forms. We use call by name without η. A reducing call **forwards** an operand if it reaches that operand at the head with a possibly nonempty stack. Any old tail stays behind the new operands. As in [note 109](109-stack-induction.md), after a genuine head contraction we can use compatible reductions before advancing again.

## Row 21 · A doubly indexed region

    010001101000011000011100101011100011000001010
    H x y = x (x (K y) Q y)
    U₀ = F            Uᵢ₊₁ = H Uᵢ
    dᵢ = 2^(i+1) − 1

**Theorem.** For every $i<j$ and $0\le k<d_i$, the call $U_i(K^k U_j)$ diverges at weak head. This includes $F U_1$, which the source reaches after $F F$.

### Exact number of arguments

For arbitrary $t$, $U_i t$ forwards $t$ with exactly $d_i$ operands at a specified checkpoint. At zero this is $t(H t)$. At a successor,

$$ U_{i+1}t\to U_i(U_i(K t)Q t). $$

The outer call contributes $d_i$ operands. The inner call contributes another $d_i$, of which $K t$ eats one. Counting $Q,t$ gives $2d_i+1$. The argument $t$ need not be inspected. Consequently $U_i(K^{d_i}t)\to^*t$ with nothing left over.

### What happens one argument short?

We need $U_i Q$ to reduce to $Q$ applied to one argument. To prove this we use two possible seeds $T$, namely $Q$ and $I$. Treat $Q u$ as an identity when reduced under its binder. For $0\le k<d_i$,

$$ U_i(K^k T) Q\to^*
\begin{cases}
T & k\text{ even},\\
\text{the other seed} & k\text{ odd}.
\end{cases} $$

At $i=0$ only $k=0$ occurs. $F Q Q\to^* Q$ and $F I Q\to^*H I Q\to^* I$ by expansion. Put $d=d_i$ and $t=K^k T$. The successor test is $U_i(U_i(K t) Q t)Q$. The following exhaustive split proves the formula.

* $k<d-1$. The inner test on $k+1$ returns one of the seeds. If it returns $I$, the result is the old test at $k$. If it returns $Q$, the inner application to $t$ becomes $I$ and the outer test gives $I$. This is precisely the opposite of the inner answer, as required.
* $k=d-1$. The inner call before $Q$ returns $T$ exactly. Since $k$ is even, $T Q t$ reduces to $t$ for $T=Q$ and to $I$ for $T=I$. The outer test returns $T$ in both cases.
* $k=d$. The inner call returns $K T$, leaving $T t$. For $T=Q$ this gives $I$ and the outer test gives $I$. For $T=I$ it gives $t$ and the outer expression reduces to $I Q\to Q$.
* $d<k<2d+1$. The inner call and its next two operands leave $K^{k-d-1}T$. Its exponent is below $d$ and has the original parity.

Now $U_0 Q=F Q\to Q(H Q)$. And $U_{i+1}Q\to U_i(U_i(K Q)Q Q)\to^* U_i Q$. Indeed the odd test at $k=1$ gives $I$ for $i>0$, while $F(K Q)Q Q\to^*Q$ handles zero. Thus $U_i Q\,z\to^*z$ for arbitrary $z$.

### Every escape returns to the interval

Take a call in the claimed region. At $i=0$, $F U_j\to U_j U_{j+1}$, again in the region. At $i>0$ put $h=i-1$, $d=d_h$, $Y=U_j$, $t=K^k Y$. We start by contracting

$$ U_i t\to U_h(U_h(K t)Q t). $$

* If $k+1<d$, the outer call forwards its input, exposing the new call $(h,k+1,j)$ followed by $Q,t$ and other operands.
* If $k+1=d$, the inner call reduces to $Y$ and $Y Q t\to^*t$. We get $(h,k,j)$.
* If $k=d$, the inner expression reduces to $Y t$. The outer call forwards this expression. Expand $Y t$ and use forwarding again to expose $U_{j-1}(K^{d+1}Y)$. This is legal since $j-1\ge i$ and $d+1<2d+1\le d_{j-1}$.
* If $k>d$, the inner expression reduces to $K^{k-d-1}Y$, giving $(h,k-d-1,j)$.

The third case can jump to a much **higher** index. No decreasing index is required. Every case produces another member after strict head progress. An old stack can never rescue the computation.

## Row 18 · A parity test

Here $H x y=y(K x)(x y Q)$, again with $U_i=H^i F$. Every $U_i$ forwards any input. We claim $P(j,k)=U_j(K U_k)$ forwards any input too, provided $j\ge2$.

For $k>0$, $U_k Q$ alternates between $Q$ at odd $k$ and $Q Q$ at even $k$, since $U_{k+1}Q\to^*U_k Q Q$ and $F Q Q\to^*Q$. Also $U_k(Q Q)\to^*U_{k-1}$. Now $P(0,k)\to^* U_k$ and

$$ P(j+1,k)\to^* U_k(P(j,k) Q). $$

For odd $k$, the first iterate gives $Q$ and the second $U_{k-1}$. This last answer is stable, including $k=1$ where $U_0 Q=Q(H Q)$ is an identity. For even positive $k$, the first gives $U_{k-1}$ and the second $Q Q$, again stable. For $k=0$ the first gives $H(F Q)$, the second $H(Q Q)$ and all later ones $H(Q Q)$. Each stable answer forwards its input.

For $j\ge2$, $U_{k+1}U_j\to P(j,k)(U_k U_j Q)$, so we can remove one layer from the left operand, keeping a suffix. Starting at $F U_i$ for $i\ge1$, expand to $U_i U_{i+1}$ and peel back to $F U_{i+1}$. This proves weak-head divergence.

## Row 71 · A stack of skips

Here $H x y=y(K y)(C x)$ and $C x z=x z(K z)$. Write $V_m=C^m F$. Then $V_m z$ reaches $F z$ followed by $m$ copies of $K z$.

For $v=V_m$, $v(K^j v)$ reduces to $v$ with $m+1-j$ copies of $K^{j+1}v$ for $1\le j\le m+1$. The $j$ erasers consume the first argument supplied by $F$ and $j-1$ of the $m$ copies. Descending induction from $j=m+1$ therefore gives $v(K^j v)\to^*v$ exactly.

Start at $F V_m$, exposing $F(H V_m)$ with a suffix. Put $x=V_m$ and $v=C x$. Then $H x(K y)\to^* y(C x)$. Using this rule,

$$ F(H x)\to^* H(H x)(C(H x))\,v
\to^* C(H x)\,v\,\cdots
\to^* H x\,v\,\cdots
\to v(K v)v\,\cdots . $$

Indeed the second call expands to $C(H x)(K(C(H x)))(C(H x))\,v$, and $C$ puts the extra argument behind the selected call. The skip law leaves $v v$, which reaches $F V_{m+1}$ with a suffix. The source starts at $m=0$.

## Rows 15, 16 and 65 · When is it safe to follow a subterm?

At 45 bits the bodies $H x y z$ are $x(z I)(x y)$ and $x z(x y I)$. More generally suppose every binder is used and the body of $H x y$ under any remaining lambdas contains $x y$ as a subterm. Then $F U_i\to U_i U_{i+1}$ with $U_i=H^i F$. Reducing under binders and selecting the displayed occurrence repeatedly gives a subterm $F U_{i+1}$. This constructs an infinite compatible reduction. The [nonerasing theorem](34-nonerasing.md) excludes a full normal form.

Row 65 has $H x y z=x z(K z)(x y)$, with an eraser. Here it matters that $U_i z(K z)$ exposes a rigid head when $z$ is fresh. Indeed each layer of $H$ replaces the leading pair $t,K t$ by $K t,K(K t)$ and appends one operand immediately behind the pair. After $i$ layers we have $F(K^i z)(K^{i+1}z)$ followed by $i$ operands. The $i$ erasers of $K^i z$ consume available operands and expose $z$. Therefore $U_{i+1} y$ under a fresh binder has $U_i y$ as a **surviving child** of a rigid head. Descend from $F U_n$ through $U_n U_{n+1}$ to $F U_{n+1}$ for every positive $n$. An infinite chain of proper children cannot occur in a finite normal form.

## Reproduction and limits

[Search](../tower_induction.py) · [Ledger and inputs](../results/towers/proofs.json). Run `python3 tower_induction.py` and `python3 -m unittest test_tower_induction.Towers.test_interval`. The latter directly checks both seeds and the exact boundary through $d=15$. The induction proves the unbounded law. The parity, interval, shield and skip rules are syntactic family recognizers applied after a searched prefix. The subterm test additionally checks variable use in every lifted rule. None licenses arbitrary descent through erasing contexts.
