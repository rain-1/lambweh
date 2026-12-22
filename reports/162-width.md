# Rank two, unbounded width

*Lambweh note 162 · [Search and replay](../intersection_width.py) · [Proofs for finite projections](../width_projection.py) · [Induction certificates](../results/width/induction.json) · [Updated lists](../results/width/)*

The [rank induction](160-triangular-rank.md) made each new demand go deeper. Here the same variable comes back again and again. The prover discovers a reason why, after $N$ rounds, it must have at least $\lceil\sqrt N\rceil$ distinct types simultaneously. **Four programs have no full β-normal form.** Their weak heads halt. Two are 48-bit programs and the other two put one unused lambda around them.

    A   010001101000000110010110100101110110000111000110
    B   010001101000000101101001100101110110000111000110

For the finite path observations below, rank two suffices forever and the minimum width grows as $\Theta(\sqrt N)$. This is a separation between resources on finite normal forms. The actual programs have no such finite forms.

## What the two programs do

Work with pure β reduction under lambdas, no η. Let $K(t)=\lambda u.t$ with $u$ fresh, $L(y)=\lambda z.y(K(z))$, and $D=\lambda x.x\,x$. Each term is $D F$, where

$$
\begin{aligned}
 F_A &= \lambda x y.y\,(y\,y\,(x\,x\,L(y))),\\
 F_B &= \lambda x y.y\,y\,(y\,(x\,x\,L(y))).
\end{aligned}
$$

Write $M=F F$, open its first binder as $y$, and put $Y_n=L^n(y)$. The essential invariant holds for any operand $a$ and residual stack $S$.

$$
 Y_n\,a\,S \to^* y\,(K^n(a))\,S.
$$

At zero this is immediate. One layer removes the first argument, wraps it once, and calls the previous layer with the remaining stack unchanged. Induction proves the formula. Thus a call of $Y_n$ always exposes the original $y$. Descending into its first argument crosses $n$ unused lambdas. Other arguments survive untouched.

For A, each round of $M Y_n$ exposes a unary call, then a binary call, then the recursive operand $M Y_{n+1}$.

$$
 M Y_n \to^* y\,\big(K^n(y\,(K^n(Y_n))\,(M Y_{n+1}))\big).
$$

For B we see the same calls in the opposite order.

$$
 M Y_n \to^* y\,(K^n(Y_n))\,(y\,(K^n(M Y_{n+1}))).
$$

In both cases a unary call leads through its first slot to a binary call of the same original binder after exactly $n$ lambdas. In B that binary call begins the next round. All traversed arguments sit beneath exposed variable heads. Confluence makes every finite observation necessary in any putative full normal form, even though $K$ erases its parameter. We never need to evaluate the side arguments. Weak head evaluation stops at the outer lambda after two β steps on the 48-bit programs, immediately on their wrappers.

## Counting possible gaps

Use [strict top-free types](151-ranks.md) with no subtyping. Every finite normal form has a finite typing by assigning each variable occurrence the arrow consuming its arguments and collecting the resulting demands at its binder. Suppose the domain of $y$ in such a typing has width $w$. For every component $i$ used at a unary call fix one component of its first arrow domain. Its right-spine length is $a_i$. A binary call using component $j$ has a result type whose right-spine length after consuming two arguments is $b_j$.

Every argument must be typed at the chosen component. Inverting the intervening lambdas forces

$$
 n=a_i-b_j.
$$

Consequently only $w^2$ distinct gaps are available. The first $N$ gaps force $w^2\ge N$. The induction provides every $N$, excluding any finite normal form. It also exposes an infinite path directly. The width inequality gives extra information even when we stop after a finite number of rounds.

## Why the square root is real

Keep the unary-to-binary edges of A, put $I=\lambda v.v$ into the binary side slots and end at a bare $y$. Define $P_N=y$, and for $n=N-1,\ldots,0$ put

$$
 P_n = y\,\big(K^n(y\,I\,P_{n+1})\big).
$$

Consider the closed normal form $\lambda y.P_0$. The counting argument applies verbatim. To come close to its lower bound, set $p=\lceil\sqrt N\rceil$, $T_0=o$, $T_{s+1}=o\to T_s$. Write $n=ip+j$ with $0\le i,j<p$. Assign the following simple components to the three kinds of uses of $y$.

| Use | Type |
|---|---|
| Unary call | $T_{(i+1)p-1}\to o$ |
| Binary call | $(o\to o)\to o\to T_{p-1-j}$ |
| Final bare occurrence | $o$ |

By downward induction $P_{n+1}$ has type $o$. The binary call returns $T_{p-1-j}$. Its $n$ unused binders add precisely $n$ arrows, giving $T_{(i+1)p-1}$, the input expected by the unary call. Thus $P_n$ has type $o$ as required.

The quotient and remainder of the gap are stored in **different variable occurrences**. At most $2p+1$ distinct components suffice and only the outer binder needs a nonsingleton domain. This gives rank two. For $N>1$ the width bound rules out simple typing. The [constructor](../width_projection.py) emits actual top-free proofs for the existing checker. At 16 gaps the construction uses nine components. We do not claim the optimal constant.

## General induction discovered by the program

Starting from a short head prefix exposing a function $M$, the search uses a fresh variable $X$. It follows a nonempty path of calls headed by $X$ in $M X$ until the selected child reduces to $M(L(X))$. Each call records its arity $a$ and selected slot $j$. It tries a number $q$ of opaque operands no larger than any observed arity. On fresh distinct operands it checks

$$
 L(X)\,z_1\cdots z_q \to^* X\,U_1\cdots U_{q+d},\qquad d\ge0.
$$

For each selected slot $j\le q$ require $U_j=K^{k_j}(z_j)$ literally with fresh unused binders. For $j>q$ the untouched tail supplies the operand and $k_j=0$. Substitution makes the calculation valid with arbitrary actual operands. Each layer adds $d$ arguments. By induction at round $n$ the arity is $a+nd$, the selected operand has $nk_j$ added binders, and its position is fixed for $j\le q$ or shifted by $nd$ otherwise.

One edge must have fixed position and $k_j\ne d$. For that edge the gap minus the entire next arity is

$$
 nk_j-a'-(n+e)d,
$$

where $e$ is one when the edge starts the next round and zero otherwise. This sequence is injective. Just as above, the quantity is a difference of two lengths, now using the **whole** right-spine length of the child component. Hence the same width proof works. Equal slopes alone give no certificate. A test family uses $L(X)=\lambda z.X\,z\,z$ with growing arity and zero padding, the complementary case to the examples.

The search tries at most five calls and five opaque operands. A separate path replay checks the reductions and recomputes the layer law with the supplied arity. It shares the β engine and layer test with discovery. These are executable checks of the argument, without formal verification.

## Results and limitations

Of the previous 9,385 open full questions the search proves four, leaving **9,381**. The [48-bit list](../results/width/remaining48.csv) falls to 1,303 programs open in either mode and [50 bits](../results/width/remaining50.csv) to 5,735, with 10,604 remaining across all six lists. The 569 known normalizers yield no hits. The [44-bit mystery](161-rank-siblings.md) remains open. Its first returns have gaps five, six and seven, and no certified recurrence of the required form was found. A large finite width alone would be insufficient.

    python3 unbounded_bench.py --width --write
    python3 unbounded_bench.py --width
    python3 width_projection.py
    python3 -m unittest test_width
    python3 audit_lookup50.py --width

The first command reruns the search, the second checks the archive. The tests also observe 80 variable heads per example through the independent closure evaluator. The audit uses the optional through-50 index.
