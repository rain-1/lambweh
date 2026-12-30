# Four copies reverse the order of two argument permutations

*Lambweh note 271 · [Source checks and a normalization test](../crossing271.py) · [Period-four theorem](264-binary.md) · [The H ladder](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/466-ladder.md)*

**X wins at three copies. H wins at four, five and six.** The third X produces a very long sequence of operators. The fourth X runs that sequence, but its intermediate results all return to one fixed kind of block. The fourth H instead uses its previous result as an index into a hierarchy of functions.

Use full β-normalization without η. Write $N(t)$ for the unshared BLC bit count of the normal form. Let $D$ be Church two and put

~~~text
D = λf z.f (f z)
X = λx y.x D y x
H = λx y.y D x y
~~~

Write $S_k(F)$ for the left-associated application of k copies of F encoded as $(\lambda u.u\,u\cdots u)F$. This costs $36+4k$ bits for X and $35+4k$ for H. In particular, the programs compared at each k have **different input lengths**.

| Copies | H bits | X bits | Result of the X spine | Larger score |
|---:|---:|---:|---|---|
| 3 | 47 | 48 | C-block of length $n$ | X |
| 4 | 51 | 52 | B-block of length $m$ | H |
| 5 | 55 | 56 | Church numeral $\ell$ | H |
| 6 | 59 | 60 | X-block of length $\ell$ | H |

~~~text
51  010001010110101010000001010110000001110011101011010
52  0100010101101010100000010101110000001110011101010110
56  01000101010110101010100000010101110000001110011101010110
60  010001010101011010101010100000010101110000001110011101010110
~~~

The comparison is quite far from a tie. Let $J(t)$ iterate $z\mapsto 2^z$ exactly t times starting at t. Write $s_k=N(S_k(X))$. Then

$$
 J(s_3)<s_4,\qquad J(s_4)<s_5,\qquad s_5<s_6,
 \qquad J(s_6)<N(W)<N(S_4(H)),
$$

where W is [50_ft_lock's 47-bit program](206-benchmark49.md). W is different from $S_3(H)$. These statements compare particular terms. They imply no new archive maximum.

## The fourth copy

Write $F^{[a]}y$ for a repeated application and $[F]_a$ for the block $\lambda z.F^{[a]}z$, using F itself when $a=1$ and F exposes a lambda. Write $\bar t$ for a Church numeral. Use $x_i=X^{[i]}D$, $A=x_1$, $B=x_2$, $C=x_3$, $q=65536$ and $r=2^q$. From [note 264b](264b-melo.md#arithmetic-and-exact-score),

$$
 A y=y^{[4]}D,\qquad B y=y^{[q]} A,\qquad C y=(A^{[r]}y)B.
$$

On numerals A acts by $v(t)=2^{t^4}$. Set $p=v^{[r]}(2)$. The triple spine gives $[C]_n$ where $B^{[p]}X$ gives $\bar n$. Its length parameter satisfies $n\ge G_{32768}(2)$ by [the two-step lower bound](264b-melo.md#lower-bound-from-two-iterations-inside-four-rows). The G rows are defined below. The fourth spine therefore reduces to $C^{[n]}X$.

**Start.** $A X=x_4$ and $A x_4=x_4^{[4]}D$. The [table](264-binary.md#404-four-rules-plus-one-exception) sends index zero to three and back under row four. Let $t$ be the numeral index after the four calls. Thus $C X$ gives $[B]_{m_1}$ with $m_1=v^{[r-2]}(t)$.

**Return.** Two calls of B on an even numeral of index $z\ge2$ yield another numeral. Indeed

$$
 B\bar z=[A]_{z^q},\qquad
 B^{[2]}\bar z=A^{[q z^q]}A=\overline{k(z)},\qquad
 k(z)=v^{[q z^q+3]}(2).
$$

The shift by three follows from $A A=A^{[4]}D$. Now $A[B]_a=B^{[4a]}D$ is numerical, so every subsequent C call returns a B-block. Its length update is

$$
 b(a)=v^{[r-1]}\big(k^{[2a]}(2)\big),\qquad
 m=b^{[n-1]}(m_1).
$$

This proves the claimed finite iteration. For a neutral normal term y of w bits, $B y=y^{[q]}A$ stays neutral, with $q$ copies of y, $q$ applications and the 34 bits of normalized A. No binder moves above y. Taking a fresh variable as the starting term gives

$$
 d(w)=q(w+2)+34,\qquad \boxed{s_4=2+d^{[m]}(2)}.
$$

## The fifth copy is a numeral

We have $B^{[2]}X=\bar u$ from the triple-spine proof. Indeed $B X=x_{65537}$, and $x_{65537}^{[q]}A$ is numerical by the period-four table. Since $m$ is even and at least four, the fifth spine is

$$
 S_5(X)=_\beta B^{[m]}X=_\beta\bar\ell,\qquad
 \ell=k^{[(m-2)/2]}(u),\qquad \boxed{s_5=5\ell+6}.
$$

In particular $\ell$ is positive and even. No claim that this is a cheap way to compute a prescribed index is needed to use it as a numerical seed.

## The sixth copy records every binder shift

We get $S_6(X)=_\beta[X]_\ell$. Define $U_j=X^{[j]}z$ and $P_j=U_j D$ for a fresh z. Starting from $U_0=z$, $P_0=zD$, we have

$$
 U_{j+1}=\lambda y.P_j\,y\,U_j,\qquad P_{j+1}=P_j\,D\,U_j .
$$

Here y is fresh each time. The $P_j$ are neutral throughout, so both recurrences directly build normal forms. Let $u_j(h),p_j(h)$ be the lengths with the free z initially at de Bruijn index h. Then

$$
 u_0(h)=h+2,\quad p_0(h)=h+20,\quad
 p_{j+1}(h)=p_j(h)+20+u_j(h),\quad
 u_{j+1}(h)=p_{j+1}(h+1)-12.
$$

In the last equation, a new lambda costs two bits and replaces a 16-bit D by a two-bit variable at one site. Induction gives $p_j(h)=(2h+j+49)2^{j-1}-8$ for positive j. Restoring the outer binder around $U_\ell$ gives

$$
 \boxed{s_6=(\ell+51)2^{\ell-1}-18}.
$$

In particular $s_6>s_5$ since $\ell\ge 8$.

## Two tower gaps

For $z\ge2$, $k(z)>J(z)$ since $qz^q+3>2z$, $v$ dominates exponentiation, and the first z iterations already pass z. Likewise $b(a)>J(a)$ for $a\ge2$. Write $m_i=b^{[i-1]}(m_1)$.

Here $m_1>r$ since even doubling two for $r-2$ steps exceeds $2^q$. Each call at least doubles, so $m_{n-2}>r2^{n-3}>4rn$ since $n\ge10$. By [the exact triple score](264-binary.md#what-the-program-computes),

$$
 s_3=10\cdot4^{rn}+(4q+38)\frac{4^{rn}-1}{4^r-1}-6
 < 2^{4rn}.
$$

Thus $m_{n-1}>s_3$ and $s_4>m>J(s_3)$.

For the next comparison, $d(w)<2^{18}w$ for $w\ge2$, so $s_4<2^{18(m+1)}$. Of the $(m-2)/2$ iterations in $\ell$, use all but the last two to pass $18(m+1)$ by doubling alone. Indeed $2^{m/2-3}>18(m+1)$ for even $m\ge 64$. One more call passes $s_4$, and the last exceeds $J(s_4)$.

## Why the order reverses

Set $G_0(x)=x^2$ and $G_{i+1}(x)=G_i^{[x]}(2)$. Put $L=20\,000\,000\,000$ and $a=65537$. The [table upper bound](264b-melo.md#a-finite-upper-bound-without-guessing-the-growth-rate) covers $s_3,n,u,q,r$ by $G_L(a)$. It also bounds **any** permitted table call on indices through a and length at most $y\ge a$ by $G_L(y)$.

The remaining computation fits into just three further levels. On a common bound y for lengths and loop counts, one loop of at most y earlier calls on an initial length at most y fits in

$$
 G_L^{[y]}(y)\le G_{L+2}(y).
$$

Indeed $G_{L+1}(y)\ge 2y$, so two calls of $G_{L+1}$ from y suffice. The first $y-2$ calls of $G_{L+1}$ from two already pass y. Apply this accounting at the updated bound after each stage.

1. Compute $t$ with four calls of row four.
2. Compute $m_1$ with $r-2$ calls of row one.
3. Compute m with $n-1$ calls of row three on index two.
4. Compute $\ell$ with $m-2$ calls of row two starting at $\bar u$.
5. The formula for $s_6$ fits in $G_1(y)=2^{2^y}$ at the current bound y.

Already $a-6$ squarings from two pass a. Six calls of $G_{L+2}$ then cover the initial bound and those five stages. Hence $s_6\le G_{L+3}(a)$. [The cutoff for W](206-benchmark49.md#the-two-tower-gaps) gives $J(s_6)<N(W)$ since both $a$ and $L+5$ are below $2^{64}$.

The [H ladder](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/466-ladder.md#the-choice-of-parentheses) gives $N(S_3(H))=33+28\cdot65536=1{,}835{,}041$ and $N(S_4(H))=33+28c_{65536}(0)$. The triple therefore falls short of $G_{32768}(2)$, even of $G_2(2)=2^{65536}$. The fourth H exceeds [Double](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/466-ladder.md#why-this-beats-double), which [beats W](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/390-level.md#a-number-becomes-a-level) as W is the case $W(2,1)$. Later H spines increase strictly by the ladder recurrence. This proves the reversal and both further comparisons.

## A direct explanation of the reversal

One can see the gap without going through W or Double. Use the H recurrences from [the two ladders](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/466-ladder.md#two-ladders-and-a-multiplication-rule). In that notation

$$
f_0(t)=t^2,\quad f_{i+1}(t)=f_i^{[2^t]}(t),\qquad
B_0(j)=j+1,\quad B_{i+1}(j)=B_i^{[f_j(2)]}(j).
$$

For $t\ge2$ we have $f_i(t)\ge G_i(t)$ by induction, since the next row starts no lower than two and makes at least t calls. Each $B_i$ increases its input strictly, and $B_{i+1}(j)\ge B_i(j)$ since the iteration count is positive. Thus $B_i(0)\ge1+3i$ by the four calls at zero. For $t\ge2$ put $u=B_{t-1}(0)\ge t$. The **second** of the four calls in $B_t(0)$ already gives

$$
B_{t-1}(u)\ge B_1(u)=u+f_u(2)\ge G_t(2).
$$

The H ladder gives $c_1(0)=65536$, $c_1(t)\ge 2^{B_t(0)}$ and $c_{i+1}(t)\ge c_i^{[4]}(t)$. So the second call of $c_1$ from zero passes $2^{65536}$. The third call uses that enormous number as a hierarchy index. In particular with $b=2^{65536}$,

$$
c_{65536}(0)\ge c_2(0)\ge c_1^{[4]}(0)>G_b(2)>G_{L+3}(a).
$$

The last step uses $b-1>L+3$ and $G_{b-1}(2)>a$, since each new row at two strictly increases an integer. Thus the four-copy H answer exceeds even the six-copy X upper bound. The distinction already appears in the first few calls of the recurrence.

## Normalization by rank

The period-four table suggests a simpler rule with much wider applicability. We can discard the residues if we ask only for termination. Define finite representations recursively.

* Rank zero consists of **all positive** Church numerals.
* The atoms of rank $i+1$ are $X u$ for **any** value u of rank i. A value of rank $i+1$ is a composition block of any positive length of one such atom.

This allows odd lengths, arbitrary nesting of blocks and different seeds on opposite sides of an application. A rank belongs to a representation. No uniqueness is required.

**Descent lemma.** An atom of rank i applied to a value of rank j is β-convertible to a value of rank strictly below $\max(i,j)$. Also a numeral applied to any value preserves its rank, since it exponentiates a numeral or multiplies a block length.

Use the same order as in [note 264](264-binary.md#404-four-rules-plus-one-exception). At each new maximum h, prove row h on all smaller arguments, then column h in order of increasing positive row, ending with the diagonal. An atom on the left has form $X u$ with u of rank $i-1$. Its action on y is

$$
 (X u)y\to^*(u D)y u.
$$

By smaller maxima, $u D$ has rank below i. If u is a block, apply its atom successively, starting with D. Every call uses indices smaller than i. If u is a numeral use rank preservation.

* If $u D$ is a numeral of index e, evaluate $y^{[e]}u$. For numerical y this preserves rank $i-1$. For a block y the first call uses $(j,i-1)$, already proved. Every later call of row j is on a rank strictly below h, so all are also available.
* Otherwise $u D$ is a block of rank $k<i$. Its first call on y needs $(k,j)$, already available even if $j=h$. All later calls have both ranks below h. The result acts on u with both ranks below h, again by iterating an earlier row or preserving rank with a numeral.

This proves descent. Iterating the lemma proves closure under application of any two ranked values.

**Full normalization.** By induction on positive rank, every atom sends a variable-headed normal argument to a variable-headed normal form. Indeed $u D$ has lower rank. If numerical, the action iterates the neutral argument on normalized u. Otherwise the action iterates a lower atom on the neutral argument and appends normalized u. Opening the atom on a fresh variable therefore gives its normal body, and iterating a single atom on that variable proves normalization of its whole block. Numerals themselves are normal. All conversions here suffice by confluence.

**One extra class.** An X-block $[X]_b$ for positive b normalizes by the binder calculation for the sixth copy. On a ranked input it raises rank b times. Conversely a positive-rank value on $[X]_b$ gives a ranked result. To prove this for $X u$, if $u D$ is the numeral e the result is $X^{[eb]}u$. Otherwise apply the induction hypothesis to the lower rank $u D$ on $[X]_b$, then use ranked closure on u. A block repeats the operation, needing the special first step just once. A numeral on $[X]_b$ gives another X-block.

The saturated form $H s t$ has exactly the action of $(X t)s$. Thus arbitrary expressions generated from positive numerals, the three-, four- and five-copy X spines, ordinary application, $X t$ and $H s t$ normalize. A bare H is outside these rules. This restriction matters when H itself becomes a pending operand.

## Checks and boundaries

Run from the Lambweh root with Python 3.

    python3 -B crossing271.py

The checker recovers the eight source encodings, tests the opening reductions and table indices, and independently counts B-block and X-block normal forms at small parameters. Its function `classify(parse(bits))` is a sufficient normalization test. It propagates sets of possible tags for a numeral, a positive rank and an X-block, with the empty set indicating unknown. A call is accepted only when every pair of possible tags is supported. For instance, two unspecified X-blocks need a separate proof. Explicit short spines are recognized first. The checker may expand a binder applied to a literal H or X, leaving these two operators opaque. This removes an outer binder without introducing further expandable binders in the substituted constants.

[Lean now checks](272-period.md) the three-copy comparison and the X score recurrences through six copies. The rank argument, the reversal and the later tower comparisons here are handwritten. The upper bound does not apply to arbitrary mixtures. A seventh spine applies an X-block directly to X, precisely the missing pair in this rank test. [The demanded loop](271b-loop.md) explains why that seventh copy fails. [The next note](271b-loop.md) resolves it by a different argument.
