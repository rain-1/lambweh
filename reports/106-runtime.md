# A different 47-bit record question

*Lambweh note 106 · Separating normal-form size, normal-order runtime and proof effort*

[BBλ](https://wiki.bbchallenge.org/wiki/BB%CE%BB) scores the BLC size of the full normal form. For a separate experiment, let $T(n)$ be the maximum number of leftmost-outermost β-contractions over all normalizing closed programs of exactly $n$ bits, with zero for an empty set. Count reductions under lambdas and in all arguments of a rigid head, without sharing or η-conversion. A strategy matters even on terminating programs.

The [151-bit output](102-deep47.md) scores 151 on the first measure and about $3.895\cdot10^{148}$ on the second. Its compact termination proof uses 139 application pairs. **It loses on both record questions.** Here is an explicit witness for the more delicate runtime comparison, independent of any outside record table.

```text
01000100011101010000110011001100000011100111010
```

Write $C_j=\lambda s z.s^j z$ for Church numerals. This is the 47-bit program

$$
D' F,\qquad D'=\lambda x.(\lambda y.x y)x,\qquad F x=x(x(x C_2)).
$$

The first two contractions yield $F F$, then $F(F(F C_2))$. For positive $n,m$, applying $C_n$ to $C_m$ gives the numeral $C_{m^n}$ by β-reduction. Indeed iterating the operation of taking a function to its $m$-fold composition $n$ times raises the iteration count to $m^n$. Thus $F C_n$ normalizes to $C_{2^{n^3}}$. Starting at 2 the three successive values are

$$
2^8,\qquad 2^{2^{24}},\qquad 2^{2^{50\,331\,648}}.
$$

Put $N=2^{50\,331\,648}$. The final numeral has $2^N$ occurrences of its first variable, so its score is $5\cdot2^N+6$ bits. Existence of this normal form suffices for termination by normal order.

## An automatic lower bound on ordinary contractions

Let the initial program have $v$ variable occurrences and at most $d$ uses of any one bound parameter, with $d$ rounded up to one if necessary. After $k$ leftmost-outermost contractions it has at most $v d^k$ variable occurrences.

To prove this, consider a binder at the instant it is contracted. Normal order has never reduced inside that binder. It enters a lambda body only after the lambda has been exposed with no pending argument in a full-normalization subproblem. That lambda stays in the answer, under earlier permanent binders or a permanent variable spine. Any binder subsequently contracted therefore matches a copy of an original binder up to substitutions for outer variables. Capture avoidance ensures those substitutions cannot introduce uses of its parameter. Consequently the contraction copies its argument at most $d$ times. Counting all variable occurrences gives the claimed multiplicative bound by induction.

Here $v=9$ and $d=3$. For $N\ge16$, $9\cdot3^{N/2}<2^N$, since $(4/3)^8>9$. Hence

$$
T(47)>N/2=2^{50\,331\,647}.
$$

This is only a lower bound. No claim is made that this witness wins or that its evaluation takes close to the stated number of steps. A separate study of extreme runtime **subject to small output** could still find the 151-bit example interesting.

## Check

Run `python3 -m unittest test_return_fan.Runtime`. [The automatic iterate prover](../fixed_iterate.py) now accepts the expanded duplicator as well. The test checks the first two reductions, exact source length, extracted parameters and smaller instances. Its optional bounded size routine declines the enormous instance. The arithmetic above uses the [general iteration theorem](103-fixed-iterate.md) specialized to Church two.
