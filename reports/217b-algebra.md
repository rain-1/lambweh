# A parity switch hidden behind one more binder

*Lambweh note 217b · [Case 28](217-words.md) · [Counter lemma](217a-counters.md) · [Two unbounded lengths](217c-family.md) · [Checks](../word_algebra.py)*

A word occurring in 46-bit specialist 28 has a simple self-application law despite an extremely expensive evaluation. We show that every positive length of a repeated block satisfies the same law. One level down, the law depends on parity.

Use compatible β-reduction without η. Write $\to$ for a finite sequence of these reductions. Application associates to the left. Letters in a word denote composition of templates, outermost first, with fresh binders. Use the [word rules of note 213f](213f-words.md),

$$
 K(x)=\lambda z.x,\quad I(x)=\lambda z.x(K(z)),\quad
 R(x)=x(I(x)),\quad H(x)=\lambda y.x(R(y))(K(y)).
$$

The only property of the base U needed here is

$$
 U x\to x(H(x))(K^2(x))(K^3(x))
$$

for arbitrary x. For an integer $n\ge1$ put

~~~text
W = (HI)^n HHII HHII (HI)^4 HH U
V = I W         T = II W         P = III W
~~~

The main identities are

$$
 \boxed{R(T)\to
 \begin{cases}
 P& n\text{ odd},\\
 K(P)& n\text{ even},
 \end{cases}
 \qquad R(V)\to T,\qquad R(W)\to V.}
$$

The final identity explains why an HR prefix can become an HI prefix under the next binder. The entire chain needs the positive-length condition. At $n=0$ the middle calculation changes.

## Writing the stacks

For a sequence of positive integers D let $[D:x]$ denote the **list of operands** $K^{d_1}(x),\ldots,K^{d_r}(x)$. Juxtaposing a list to a term means apply it to those operands in order. A superscript on a digit repeats that digit in the list. Define

$$
 J=(2,3^5,2,3),\quad D=(2,3,J),\quad
 E=(D+1,3,4^{n+1}),\qquad m=|E|=n+12 .
$$

Addition to a list is componentwise. So $E-1=(D,2,3^{n+1})$.

With $s=R(y)$ and $t=R(s)$ we have

$$
\begin{aligned}
 W\,y &\to U\,t\,[J:t]\,[1,2^n:s]\,(K(y)),\\
 V\,y &\to U\,s\,[J:s]\,[1,2^{n+1}:y],\\
 T\,y &\to U\,y\,[J:y]\,[2,3^{n+1}:y]
          \to y\,(H(y))\,[E-1:y],\\
 P\,y &\to y\,[E:y].
\end{aligned}
$$

To see the first line put $C=(HI)^4 HH U$. Since $R(K(x))\to x$, each HI acting on $K^2(x)$ strips off one HI and appends $K^3(x)$. The final HH contributes another copy. Thus $C(K^2(x))\to U\,x\,[2,3^5:x]$. Next, $(HHII\,a)y\to a(K^2(t))(K(s))(K(y))$ for any a. Apply this twice to obtain the first line with zero HI blocks. To prepend HI, apply the previous word to $K(s)$ and then append $K(y)$. The new $R(K(s))$ reduces to s, preserving t and adding a copy of $K^2(s)$.

The next three lines use successive substitutions $y\mapsto K(y)$. At the last one $U(K(y))\to y(K^3(y))(K^4(y))$. In particular the last line still holds if any number of the three outer I operations have already been performed.

**Generalization.** From here until the concrete calculation, take any list J over $\{2,3\}$ of length at least two, use $D,E$ as defined above and take $m=|J|+n+4$. Require only the first stack formula on W. The other three then follow, and the same induction permits prepending another HI if we wish to increase n. The concrete instance will use the displayed J.

## The counter interface

Put $T_0=P$, $T_1=T$, $T_2=V$. For $d=0,1,2$, the [counter lemma](217a-counters.md) gives

$$
 T_d(K^{j+d}(T_d))\to K^{g_d(j)}(T_d).
$$

Indeed $P(K^j(T_d))$ first reduces to the left side, which then exposes the appender in the last line above.

Thus to apply $K^c(P)$ to $K^j(P)$, decrement c if positive, otherwise replace it by $g_0(j)$. The new c gives the number of constant binders remaining over P.

## The H operand

Put $B=H(P)$. We claim $P B\to B$. For $j\ge3$,

$$
 B(K^j(B))\to P(K^{j-1}(B))(K^{j+1}(B))
       \to K^{j-1}(B)\,[E+j-1:B]\,(K^{j+1}(B)).
$$

If $j\ge m+2$ the $m+1$ arguments leave exactly $j-m-2$ binders over B. We show by descending induction that the answer is B throughout $3\le j\le m+2$.

* At $j=m+2$ this was just proved. At $j=m+1$ the last argument gives the case $m+2$.
* At $j=m$ just one list element survives the initial erasures. It has depth $m+3$ since E ends in four. That case gives $K(B)$ and the final argument removes the K.
* For $3\le j<m$ every surviving depth in the list lies between $j+2$ and $m+2$. The final depth is $j+1$. The induction hypothesis therefore returns B at each of these calls.

Now $P B\to B[E:B]$, and every depth in E is three or four. This proves the claim without any induction on a possibly divergent computation.

## Three sufficient checks

For a list beginning with a two, let $\sigma$ replace that initial digit by $1,3$. Let $f(A)$ be the final counter on list A, starting at zero and using $g_0$.

1. Compute $e=f(\sigma(E-1))$ and require $e\in\{0,1\}$.
2. Compute $b=f(\sigma(D))$ if $e=0$, or $b=f(D+1)$ if $e=1$. Require $0\le b\le n$.
3. Require $g_1(1)=g_1(2)=g_2(0)=0$.

**Claim.** When all checks succeed, $R(T)\to K^e(P)$, $R(V)\to T$ and $R(W)\to V$.

Start at $R(T)=T P\to P B[E-1:P]\to B[E-1:P]$. The first depth is two. Since $B(K^2(P))\to P(K(P))(K^3(P))$, the rest is exactly the first check.

Let $p=R(T)$ and consider the common prefix

$$
 L=U\,p\,[J:p]\,[1,2^n:T].
$$

When $e=0$ use $p\to P$. The part before $[1,2^n:T]$ becomes $P B[D:P]\to B[D:P]$ so we use $\sigma$ once more. When $e=1$ use $p\to K(P)$. The same part now becomes $P[D+1:P]$. Thus either path returns $K^b(P)$ before the final list.

The b binders consume at most n of the $n+1$ remaining arguments. The first surviving argument has depth one or two over T, giving T by $g_1(1)=g_1(2)=0$. Every remaining depth two preserves T by $g_1(1)=0$. Consequently $L\to T$.

Finally apply the stack formulas twice. First

$$
 R(V)=V T\to L(K^2(T))\to T
$$

by $g_1(1)=0$. Then $R(V)\to T$ and $R^2(V)\to p$ give

$$
 R(W)=W V\to L(K(V))\to T(K(V))\to V
$$

by $g_2(0)=0$. This proves all three identities.

## The concrete calculation

For $J=(2,3^5,2,3)$, [note 217a](217a-counters.md) supplies the following values and check 3 at all $n\ge1$.

| $n\bmod 4$ | $g_0(1)$ | $g_0(2)$ | $g_0(3)$ | $g_0(4)$ |
|---:|---:|---:|---:|---:|
| 1 or 3 | 0 | 0 | 0 | 0 |
| 2 | 3 | 0 | 1 | 0 |
| 0 | 1 | 0 | 3 | 0 |

For e we process the fixed prefix `133233333232` and $n+1$ final threes. On the prefix the counter takes these successive values.

| $n\bmod4$ | Values after successive arguments |
|---:|---|
| 1 or 3 | `000000000000` |
| 2 | `321010101010` |
| 0 | `103210321032` |

In the odd case the counter stays zero. For $n\equiv2$ the remaining threes decrement modulo two from zero. For $n\equiv0$ they decrement modulo four from two. In both even cases the result is one. This proves the parity switch.

For b at odd n all the counters stay zero. At even n the list $D+1$ is `3434444434`. The counter sequences are `1010000010` for $n\equiv2$ and `3210000032` for $n\equiv0$. The only nonzero answer, two, occurs when $4\mid n$ and hence $n\ge4$. Thus $b\le n$, completing the proof.

## Check

Run `python3 -B word_algebra.py` from the repository root. Independent small word executions test both the stack formulas and the three conclusions, with no use of those conclusions as shortcuts. Separate checks reproduce the finite counter calculations. The universally quantified claims use the induction above and the counter lemma. These identities alone do not claim divergence for every choice of starting arguments. [Note 217](217-words.md) supplies the forced sequence for the source.
