# 279. Why the answer at six beats Ackermann of Ackermann of six

[Read the full derivation with exact arithmetic and digits in Church Growth 478][long].

~~~text
R b c = c b
J m   = m (λa.a R m) m
00010110000101100000011011011010
~~~

Give J a Church numeral $M=C_n=\lambda f x.f^{[n]}x$ and take the full normal-order β-normal form without η. Write $j(n)$ for the index of a literal numerical answer and $R_J(N)$ for the maximum of these indices through N. [Note 278](278-champion.md) proves J always normalizes and scores precisely at three and the multiples of six, including zero.

## An example you can follow without expanding the answer

Use $F_0(x)=x+1$, $F_{i+1}(x)=F_i^{[x]}(x)$. Row one doubles, row two sends x to $x2^x$, and row three repeats row two x times. The **Ackermann diagonal** $A(x)=F_x(x)$ uses the input to select the row as well as the starting value.

Write $L a=a\,R\,M$ and $X_i=R^{[i]} M$. At input six the six updates fall into two groups.

$$
\begin{aligned}
C_6 &\longmapsto X_6\longmapsto(\lambda t.X_5^{[6]}t)\longmapsto C_p,\\
C_p &\longmapsto X_p\longmapsto(\lambda t.X_{p-1}^{[6]}t)\longmapsto C_{j(6)}.
\end{aligned}
$$

The first group already gives $p>A(6)$. The second uses that p as its **new stack height** and produces more than $A(p)$. The two sixes inside the composition powers stay six. In particular

$$A(A(6))<j(6)<A(A(7)).$$

At input three there is a simpler exact answer. The third update gives $(X_2 C_{27})M=X_1^{[27]} M$. Each call of $X_1$ on a numeral raises three to its index, so the answer is a tower of 28 threes.

## Two diagonals, one result

For a positive multiple $n=6k$, put $a=n/3$ and $B=n^n$. The [three-update law](274-tiny.md#three-outer-steps-pay-for-a-fresh-diagonal) gives $j(n)=T_n^{[a]}(n)$. The new [row estimate][bound] gives, for every multiple $p\ge n$ of six,

$$
12 F_p^{[a]}(B/12)\le T_n(p)< F_p^{[a]}(B).
$$

Since $F_p(2)>p$, $a\ge2$ and $B<F_p(p)$, this implies $A(p)<T_n(p)$ and $T_n(p)+1<A(p+1)$. Inducting on the rounds gives $A^{[a]}(n)<j(n)<A^{[a]}(n+1)$. Meanwhile the first round exceeds $n+5$, so $j(n)>A^{[a-1]}(n+5)$.

The depth relative to f counts how many complete applications of f from N fit below the record. We previously used $G_0(x)=x^2$, $G_{i+1}(x)=G_i^{[x]}(2)$ and $\Delta(x)=G_x(x)$. Combining the bounds above with [278](278-champion.md) gives the exact comparison.

| Cutoff | Record | Depth using A | Depth using $\Delta$ |
|---|---|---:|---:|
| $n=6k\ge6$ | $j(n)$ | $2k$ | $2k-1$ |
| $n+1$ through $n+5$ | $j(n)$ | $2k-1$ | $2k-1$ |

The apparent drop at seven comes entirely from moving the starting point of the comparison. The same integer still holds the record.

[Lean](../formal/period/Domains.lean) checks the domains and the [earlier witness](../formal/period/Reversal.lean) checks the lower bound with $\Delta$. The sharper A comparison is a hand proof. To reproduce the numerical readout, run `python3 reversal32.py 3 6 8 12 --digits 80` in [Church Growth][cg]. It reports suffixes of the index, with a separate indication when there is no numerical answer. [The next two programs][next] spend their rounds on higher diagonals.

[cg]: https://github.com/rain-1/church-growth/tree/4f86a8201b4710332c17104da84924615f348532
[long]: https://github.com/rain-1/church-growth/blob/4f86a8201b4710332c17104da84924615f348532/reports/478-diagonal.md
[bound]: https://github.com/rain-1/church-growth/blob/4f86a8201b4710332c17104da84924615f348532/reports/478-diagonal.md#how-close-is-one-round-to-ackermann
[next]: https://github.com/rain-1/church-growth/blob/4f86a8201b4710332c17104da84924615f348532/reports/479-rounds.md
