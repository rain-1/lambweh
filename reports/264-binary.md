# The period-four theorem for a tower of binary operators

*Lambweh note 264 · [Checker](../binary264.py) · [48-bit source panel](../results/archive50/remaining48.csv)*

Rows 297, 355, 891, 948 and 1161 never reach a lambda. **Row 404 has a full normal form.** The proof of the latter passes through an operator of index 65,537. Its action depends on its index modulo four, with a special rule at index one.

Use closed weak-head evaluation by call by name and full β reduction without η. All scores count unshared BLC bits. Write $D=C_2$ for Church two, $C_a$ for a positive Church numeral and $f^{[a]}x$ for a-fold iteration. A block of f of length a means $\lambda z.f^{[a]}z$, using f itself at length one. Applying $C_m$ to a block of length a gives the block of length $ma$ by β reductions under binders. For product one we use that f exposes a lambda. Applications associate to the left.

## 404. Four rules plus one exception

    010001011010100000010101110000001110011101010110
    (λu.u u u) X        X x y = x D y x

Set $x_0=D$, $x_i=X x_{i-1}$ for $i>0$. Write $V_0(a)=C_a$ for even $a\ge2$ and $V_j(a)$ for a block of $x_j$ when $j\ge1$, with $a=1$ or even $a\ge4$.

**Theorem.** For every $i\ge1$ and every such input,

$$
 x_i V_j(a) \longrightarrow^* V_{T(i,j)}(b)
 \qquad\text{for an even } b\ge \max(4,a^2,2a).
$$

The result is a numeral at index zero. Here is the full table of indices, with congruences modulo four.

| Operator index i | Result index $T(i,j)$ |
|---|---|
| 1 | $j-1$ if $j\equiv3$, otherwise 0 |
| $i\equiv1$, $i>1$ | 0 |
| $i\equiv2$ | $i-1$ if $j=0$, 0 if $j\equiv1$, otherwise $j-1$ |
| $i\equiv3$ | $i-1$ |
| $i\equiv0$ | $i-1$ for j even, 0 for j odd |

**Proof order.** Induct on $k=\max(i,j)$. First prove row $i=k$ on all older inputs $j<k$. Then prove entries $(i,k)$ for $i=1,\ldots,k$ in that order. This matters when an input becomes an operator. In particular we may use the new operator on old inputs before evaluating its action on itself. Every entry in the table has output index strictly below $\max(i,j)$.

**Even orbits.** Here are the consequences of iterating any available row r an even number of times at least four on index j.

* Row 1 enters 0 within two steps. The first step can give $j-1\equiv2$, then the next gives 0. Higher rows congruent to 1 go straight to 0.
* A row $r\equiv2$ sends 0 to $r-1$ and back. A positive index decreases by one until reaching a number congruent to 1, then goes to 0. This takes at most four steps. The final index is 0 for even j, $r-1$ for odd j.
* A row $r\equiv3$ always gives $r-1$.
* A row $r\equiv0$ sends every even index to $r-1$ and every odd index to 0. Thus the even orbit ends at 0 for even j and $r-1$ for odd j.

These are computations in the displayed table. When invoking an orbit in the induction only entries already proved may be used.

**Row 1 and rows congruent to 2.** Write $y=V_j(a)$. Directly $x_1 y=D D y D\to^* y^{[4]}D$. If $i\equiv2$ then $x_{i-1}D$ gives a numeral $C_m$ by the earlier entry, hence

$$
 x_i y\to^* y^{[m]}x_{i-1}.
$$

Use $m=4$ for the same formula at $i=1$. At $j=0$, iterating $C_a$ on D gives the numeral $2^{a^m}$, and on $x_{i-1}$ with $i>1$ gives the block of length $a^m$. Both satisfy the bound. Otherwise apply the even orbit of row j for $am$ steps starting at index $i-1$. For $i=1$ the start is 0. Otherwise the start is odd and congruent to 1. Substitution in the orbit list gives exactly the claimed entries. The first call uses $(j,i-1)$, already known in the stated proof order, and all later calls stay on older inputs to j or on indices below k. Each at least doubles the previous length, giving $b\ge 2^{am}$ and the required parity.

**Remaining rows.** For $i\ge3$ in classes 3, 0 and 1 we have $x_{i-1}D\to^*V_{i-2}(m)$ with m even and at least four. Thus

$$
 x_i y\to^* (x_{i-2}^{[m]}y)\,x_{i-1}.
$$

The first computation is the even orbit of row $i-2$ on j. Its first call is to a lower row on j, all later indices are below k. Its length c already satisfies the bound. If its result is numerical, applying it to $x_{i-1}$ gives index $i-1$ with length c. Otherwise a result of index s calls row s on $i-1$ for c steps, preserving the bound since the final length is at least $2^c$.

* For $i\equiv3$ the first orbit gives 0. This yields $i-1$.
* For $i\equiv0$ the first orbit gives 0 if j is even, yielding $i-1$. If j is odd it gives $s=i-3\equiv1$. The second orbit then gives 0.
* For $i\equiv1$ with $i>1$ the first orbit gives $s=i-3\equiv2$. The second orbit on even $i-1$ gives 0.

In the last two cases the second orbit uses only rows strictly below i on arguments initially at $i-1$. This completes the induction.

## What the program computes

Put $A=x_1$, $B=x_2$, $C=x_3$, $q=65536$, $r=2^q$. Since $A y=y^{[4]}D$, its numerical action is $v(n)=2^{n^4}$ and $A D=C_q$. We obtain

$$
 B y=y^{[q]} A,\quad B D=V_1(r),\qquad C y=(A^{[r]}y)\, B,\quad C D=V_2(p),
 \qquad p=v^{[r]}(2).
$$

All equations here stand for β reductions. The source now gives

$$
 X X X \to^* X D X X \to^* X^{[4]} D\, X
 \to^* (B^{[p]}X)\, C .
$$

The first B sends X to $X^{[q]}A=x_{65537}$. The second gives $x_{65537}^{[q]}A$, a numeral by the theorem. On numerals, two B calls return a numeral by the table for row 2. Since p is even, $B^{[p]}X$ therefore produces a numeral $C_n$.

The answer is a block of C of length n. This block **fully normalizes**. Indeed A and B have normal forms $\lambda y.y^{[4]}D$ and $\lambda y.y^{[q]}A$ with A normalized. Acting on a normal term with variable head, A makes four copies of that term around D, preserving neutrality. C does this r times and appends the closed normal B. Starting at the fresh z under the final binder therefore gives a normal body with exactly $4^{rn}$ free copies of z. In particular the unshared score is at least $4^{rn}$ bits.

**Exact score.** With z at index zero no binder is introduced above z in the copies. The normalized A has $16+4\cdot4+2=34$ bits. The normalized B has $4q+36$ bits. On a neutral with s bits, A yields $4s+24$ bits. Thus C yields $4^r(s+8)-8+4q+38$ bits. Starting from the two bits of z, iterating this affine map n times and restoring the outer binder gives

$$
 N(404)=10\cdot 4^{rn}+(4q+38)\frac{4^{rn}-1}{4^r-1}-6.
$$

## The whole family of even seeds

Replace D in X and the sequence $x_i$ by any even positive Church numeral $C_c$. **The program $(\lambda u.u\,u\,u)X$ still fully normalizes.**

The table proof holds unchanged except that $x_1 y=y^{[c^c]}C_c$, so the starting iteration count is $c^c$ instead of four and the first numerical result on $C_a$ is $c^{a^{c^c}}$. All lengths b returned by the theorem are divisible by four. In the numerical base cases this follows from raising even numbers to powers at least two. Every other case propagates a previously obtained length or ends in another call covered by the induction.

Now $k=c^c$ is divisible by four. The program reaches $x_k X=(x_{k-2}^{[m]}X)\,x_{k-1}$, with m a multiple of four. The first call gives $x_{k-2} X=X^{[h]}x_{k-3}=x_{h+k-3}$ for another multiple h of four. This index is congruent to 1. The next call gives a numeral, and the remaining even number of calls returns a numeral by the row $k-2$ rule. Thus the answer is an $x_{k-1}$ block.

Every positive-index $x_i$ normalizes and sends variable-headed normal terms to variable-headed normal forms. Indeed apply the row formulas to a neutral t. The first and second classes iterate t on a lower closed operator. The remaining classes iterate a lower positive-index operator on t and append a lower closed operator. Both preserve neutrality by induction on i. Opening $x_i$ itself on a fresh variable proves its normalization since it exposes a lambda. This proves normalization of the whole block.

## 297, 355 and 1161. A seven-state table for binary redexes

    F x y = y (x y) x

Rows 297, 355 and 1161 contract respectively to $F D F$, $F F D$ and $F F D$. On application trees over D and F set the leaf states to 1 and 2, respectively. For an application use the operator's state as the row and its operand's state as the column, numbered from zero.

    0 0 0 0 0 0 0
    3 1 4 3 4 3 6
    6 3 5 6 5 6 6
    0 1 0 0 3 3 0
    6 6 6 6 6 6 6
    0 0 5 0 5 0 0
    0 3 5 0 0 0 0

**Every tree assigned zero is weak-head divergent.** Indeed any tree whose head has fewer than two operands has nonzero state. If there are two or more operands, contracting the first two is forced. For every choice of x and y in the table, $x(x y)$ has either the state of $D x y$ or zero, and $y(x y)x$ has either the state of $F x y$ or zero. Zero absorbs trailing arguments. A zero tree thus remains zero after each pair of contractions, so the procedure never stops. Both displayed forms have state zero.

The table was synthesized by finite constraint search, with the two one-sided conditions above, absorption, nonzero states for the partial applications and a zero goal. This relaxation works because head reduction only propagates an altered state up the operator spine. It would be unsound to assume absorption from an operand.

## 891 and 948. Recovering a block inside its own argument

Here use

    891   Y Y      Y x = x (X x)      X x y = x D y x
    948   Z Z      Z x = x (Q x)      Q x y = x (y D) x

The sources duplicate a version of Y or Z with the inner X or Q application already contracted. The displayed versions have those reducts. By confluence and standardization, weak-head normalizability is invariant under this change. For the proofs use the [head-cost lemma](212a-reverse.md#why-this-grammar-proves-divergence). A forced head step decreases a finite cost, and compatible β contractions cannot increase it. An operator is strict here if it must evaluate its operand to weak head before reaching weak head itself.

### 948

Put $U=Q Z$. Both Z and U are strict by their equations. If N is a positive numeral then $Q N$ sends numerals to numerals, since $Q N\,t=(t D)^{[N]}N$, writing the numeral itself for its index in an exponent. So $Z N$ also sends numerals to numerals. In fact $Z N\,Z$ is numerical. The first call $Q N\,Z$ iterates $Z D$ on N, and every subsequent call is numerical. Hence $U t=Z(t D)Z$ gives a numeral whenever t is a numeral.

The opening is $Z Z\to^* Z H\, Z$ with $H=U(D D)U$, a positive U-block since $U(D D)$ is numerical. For an arbitrary U-block P of length k,

$$
 Z P\to^* U^{[k]}(Q P), \qquad
 U(Q P)\to^* Z((P(D D))P)\, Z.
$$

Here $P(D D)$ is numerical, so $(P(D D))P$ gives another positive U-block. The opening step at $Z P$ is forced. All outer U calls are strict and trailing operands can only add to the cost. Thus a least finite head cost for Z on a positive U-block would lead to a smaller one, a contradiction.

### 891

Put $U=X Y$ and again $A=X D$. Thus $U t=A(A t)Y$. All three Y, U and A are strict. We need an arithmetic fact before the same idea works.

**Parity lemma.** Y applied twice to an even positive numeral gives another even positive numeral. To see this, fix $N=C_n$ and $L=X N$. Then $L t=t^{[2^n]}N$, and $R=Y N$ is an L-block of length n. L sends positive even numerals to positive even numerals. Also $L L$ is numerical since it iterates L on N. Consequently R sends positive even numerals to positive even numerals and $R R$ is numerical, by expanding the applied blocks.

Now $R D=C_b$ is numerical and $X R\,t=t^{[b]}R$. This sends an even numeral to an R-block of even positive length, and sends any such R-block to an even numeral. For the latter, iterate R on R, starting with the already numerical $R R$. Hence $L(X R)=(X R)^{[2^n]}N$ is numerical because the iteration count is even. This gives $Y R=R(X R)=L^{[n]}(X R)$ numerical as required. All these numeral outputs are even.

**Regeneration.** For an even Y-block P, $A P=P^{[4]}D$ gives a numeral by the parity lemma. Consequently U applied to D or to an even Y-block gives an even Y-block, since $U t=A(A t)Y$. Let H be U or any positive U-block. We now have $H D$ an even Y-block, and

$$
 X H\,t\to^* (Y^{[k]}t)\, H
$$

for some positive even k. In particular $X H$ is strict and $(X H)D$ gives a positive U-block $H'$.

The original opening yields $Y Y\to^* U(X U)$. For every H as above,

$$
 U(X H)\to^* A\big((X H)^{[4]}D\big)\,Y .
$$

The first step at U on the left is forced. By strictness of A and $X H$, the second iteration must succeed if the whole call does. But it gives $(X H)H'\to^*(Y^{[k]}H')H$. Each Y is strict, so we must reach weak head on $Y H'$. Writing h for the positive length of $H'$, this reduces to $U^{[h]}(X H')$. Thus the innermost $U(X H')$ is again demanded. The cost descent from 948 applies verbatim. This proves weak-head divergence.

## Replay and limitations

Run `python3 -B binary264.py` in the repository root. This checks the six sources, the binary β equations and openings, all seven-state table obligations and a finite sample of the period-four arithmetic. The period-four induction and both block recurrences are handwritten. The explicit numeral sizes may be infeasible to expand. The checker uses only the saved table and requires no search solver. A nonzero state alone gives no classification.
