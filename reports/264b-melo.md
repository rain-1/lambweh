# Row 404 climbs 32,768 hierarchy levels

*Lambweh note 264b · [Normalization and the four-row table](264-binary.md) · [Finite checks](../growth264.py) · [The common hierarchy](206-benchmark49.md)*

**The 48-bit program in row 404 beats the 50-bit triple square even after exponentiating the square's output score as many times as that score.** The 47-bit program W of 50_ft_lock still beats 404 by the same test. Gustavo Melo's 49-bit program is larger again. These comparisons concern particular programs, with no claim of an absolute maximum.

    010001011010100000010101110000001110011101010110
    (λu.u u u) X      X x y = x D y x      D = λf z.f (f z)

Use full β reduction without η. Write $N$ for the bit length of the unshared BLC normal form. Iteration is marked by square brackets. Let

$$
 G_0(x)=x^2,\qquad G_{i+1}(x)=G_i^{[x]}(2),
 \qquad E(x)=2^x,\qquad J(x)=E^{[x]}(x).
$$

All $G_i$ are strictly increasing on arguments at least two, dominate squaring and increase with i by [note 206](206-benchmark49.md#a-common-ruler). With $T$ the [triple square](258-scoreboard.md) and $M$ Melo's program, we obtain

$$
\begin{aligned}
 J(N(T)) &< G_{32768}(2) \le N(404) \\
         &\le G_{20\,000\,000\,000}(65537),\\
 J(N(404)) &< N(W) < N(M).
\end{aligned}
$$

The upper index is deliberately loose. It counts table entries. The lower index reflects a mechanism in the term itself, where each group of four rows supplies two nested iterations.

## Arithmetic and exact score

Put $x_i=X^{[i]}D$ and $A=x_1$, $B=x_2$, $C=x_3$. Use the notation $V_0(a)$ for a Church numeral and $V_j(a)$ for the composition of a copies of $x_j$ when $j>0$, using the atom itself at one copy. Call a the **length** of the value. This is an arithmetic parameter, distinct from its BLC score. The [table theorem](264-binary.md) proves termination for the needed applications and tracks their value classes. Each $x_i$ with $i>0$ sends a value of length a to one of length at least $\max(4,a^2,2a)$.

The starting equations are

$$
\begin{aligned}
 A y &= y^{[4]}D, & B y &= y^{[q]} A, & C y &=(A^{[r]}y)\, B,\\
 q&=65536, & r&=2^q,& p&=v^{[r]}(2),\qquad v(t)=2^{t^4}.
\end{aligned}
$$

In fact $A D$ is the numeral q, $B D=V_1(r)$ and $C D=V_2(p)$. Since $X X X$ gives $x_4 X$, the source reduces to $(B^{[p]} X)\, C$. For $d=q+1$,

$$
 B X=x_d,\qquad B^{[2]}X=x_d^{[q]}A=V_0(u),\qquad
 B^{[p-2]}V_0(u)=V_0(n).
$$

Here $d=65537$ is one modulo four and larger than one, so $x_d$ always returns a numeral on this table. Positive even p gives an even number of remaining B steps, returning a numeral by the alternating B row. The output is $\lambda z.C^{[n]} z$ up to β.

For a neutral normal term y of w bits, $A y$ has four copies of y, four applications and one 16-bit D, so its score is $4w+24$. This result is neutral again. The closed score of A is 34 bits. The score of B is $4q+36$, including its lambda. Consequently $C y$ has score $c(w)$ given below. All copies stay at the same binder depth and B is closed. The final formula is

$$
 c(w)=4^r(w+8)+4q+30,\qquad
 \boxed{N(404)=2+c^{[n]}(2)} .
$$

## Lower bound from two iterations inside four rows

Group the rows by setting $A_i=x_{4i+1}$, $B_i=x_{4i+2}$, $C_i=x_{4i+3}$ and $L_i=x_{4i+4}$. Here $C_i$ denotes a row, not a Church numeral. Thus $A_0=A$, $B_0=B$, $C_0=C$. The table gives positive even lengths $m_i,r_i,s_i\ge4$ with

$$
 B_i y=y^{[m_i]} A_i,\qquad
 C_i y=(A_i^{[r_i]} y)\,B_i,\qquad
 A_{i+1}y=(C_i^{[s_i]} y)\,L_i.
$$

These come from $A_i D=V_0(m_i)$, $B_i D=V_{4i+1}(r_i)$ and $L_i D=V_{4i+3}(s_i)$. A useful observation is that each of the last two formulas has final length at least the length obtained **after the very first** call on y. All subsequent indexed row calls increase length. For the trailing argument, a numeral of length b applied to an atom gives a block of length b. A block of length b applied to an atom iterates its generator b times, giving length at least $2^b$.

Write $a_i(t)$ for the numeral index returned by $A_i V_0(t)$ on even $t\ge2$. We prove

$$
 a_i(t)\ge G_{2i}(t).
$$

For $i=0$ use $v(t)=2^{t^4}$. Suppose the claim holds at i.

**First iteration.** $B_i V_0(t)$ is a block of $A_i$ of length $t^{m_i}$. Its next B call gives

$$
 B_i^{[2]} V_0(t) = A_i^{[m_i t^{m_i}]} A_i .
$$

The first $A_i A_i$ gives a numeral by the table. At least t more calls to $A_i$ remain. The result is a numeral of index at least $G_{2i}^{[t]}(2)=G_{2i+1}(t)$, by the induction hypothesis and monotonicity of the G rows.

**Second iteration.** $C_i V_0(t)$ gives a block $Y$ of $B_i$ of length $b\ge t$. The next $C_i Y$ has length at least that of $A_i Y$ by the observation above. For $i>0$, the first call inside $A_i Y$ is $C_{i-1} Y$, whose first call in turn is $A_{i-1}Y$. Descend to $A_0 Y$, retaining the same argument Y at each first call. Its value is

$$
 A_0 Y = Y^{[4]}D = B_i^{[4b]}D .
$$

Starting from two, these are $2b$ pairs of B calls. The preceding paragraph bounds their result below by $G_{2i+1}^{[2b]}(2)\ge G_{2i+2}(t)$. Since $A_{i+1}$ performs at least two C calls on its input and its trailing application preserves the lower bound, this completes the induction.

Now $x_d=A_{16384}$. In $x_d^{[q]} A$ the first call produces a numeral and the second already reaches at least $G_{32768}(2)$. The later steps only raise lengths, and the score is larger than n.

## A finite upper bound without guessing the growth rate

The [normalization proof](264-binary.md) evaluates each pair $(i,j)$, $1\le i\le d$ and $0\le j\le d$, by a finite rule for $x_i V_j(a)$. We can charge three G levels per pair. Order the pairs by their largest index. At a new maximum h, first handle the row $i=h,\ j<h$, then the column $j=h,\ i<h$ in increasing i, then the diagonal. Every one-step result has index strictly below the maximum of the two indices.

Here is the arithmetic needed to compute one length.

1. For $i=1$ start with the numeral four. Otherwise obtain $x_{i-1}D$ by a previous rule. This is either a numeral of length m or a block of $x_{i-2}$ of length m.
2. In the numeral case compute $V_j(a)^{[m]}x_{i-1}$. If $j=0$ this gives a block of length $a^m$, or the numeral $2^{a^m}$ for $i=1$. Otherwise use $am$ successive row-j calls on $x_{i-1}$.
3. In the block case first apply row $i-2$ a total of m times to $V_j(a)$. A resulting numeral of length b gives length b on the last operand $x_{i-1}$. A resulting block of index l and length b needs b calls of row l on $x_{i-1}$.

Each loop uses only earlier rules. In step 2 a new row j, if needed, has already been handled on smaller arguments by the first part of the order. The first call of step 3 can require the new column at a smaller i. All subsequent calls there have smaller maximum. In both steps the index drops below the maximum after each call, so varying the index within a loop adds no new dependency.

Suppose all previous rules map any permissible length at most $y\ge65537$ to at most $G_l(y)$ for a common $l\ge1$. An elementary product or power on integers at most y also fits in one such step, since $y^y\le 2^{2^y}=G_1(y)$. A loop of at most y earlier calls, starting with length at most y, costs at most

$$
 G_l^{[y]}(y)\le G_{l+1}^{[2]}(y)\le G_{l+2}(y).
$$

For the first inequality $G_{l+1}(y)\ge y^2\ge 2y$ and y iterations from two already pass y. For the second, $y-2$ iterations from two suffice to reach y. The same charging works with the updated bound before each stage. The list above needs at most six successive stages including lookups, arithmetic and loops. Since $y-6$ squarings from two already pass y, these stages fit in $G_{l+3}(y)$.

Start at $l=1$. The $d(d+1)$ pairs therefore fit in $l=1+3d(d+1)$. For the final calculation retrieve p as the length of $x_3 D$, compute r, run q calls of row d, then $p-2$ calls of row two, then n updates by c and add two. Each c update also fits in $G_1(y)$ on a common bound for $w,r,q$ because $4^y(y+8)+4y+30<2^{4y}\le 2^{2^y}$. These six stages fit in three more levels. Even allowing ten spare levels gives $l+10<20\,000\,000\,000$ as claimed.

## Comparing the witnesses

By [note 258](258-scoreboard.md#why-the-47-bit-leader-still-wins) and [note 206](206-benchmark49.md#the-two-tower-gaps), $N(T)<G_{12}(2)$. For $x\ge4$, $G_3(x)\ge G_2^{[2]}(x)\ge J(x)$. Indeed $G_2(x)\ge 2x$ and $G_2(y)$ iterates a function dominating E a total of y times from two. Thus $G_{13}(2)=G_{12}(G_{12}(2))>J(N(T))$.

The reusable cutoff of [note 206](206-benchmark49.md#the-two-tower-gaps) gives $J(N(404))<N(W)$. Its parameter there, $C(2)=2^{B_4^{[5]}(2)}$ in that note's notation, exceeds $2^{64}$, more than both 65537 and the upper index plus two. The same note gives the comparison with Melo. Adding an unused binder to row 404 therefore also improves the exact 50-bit lower bound over T, with two more bits in the answer.

## Finite checks and scope

Run `python3 -B growth264.py` and the [table checker](../binary264.py). The first checks the BLC source, opening equations, score recurrence on smaller parameters and numerical index budgets. The table proof supplies the values and the termination argument. The hierarchy comparison is handwritten. No claim is made that the lower index is sharp or that further unresolved programs cannot beat this witness.
