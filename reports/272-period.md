# Row 404 from bits to a normal form in Lean

*Lambweh note 272 · [Formal conclusions](../formal/period/Record.lean) · [Growth proof](272-growth.md) · [Replay](../formal/period/replay.sh)*

A 48-bit closed program constructs operator number 65,537, then uses it to produce an immense finite tree. Its full normal form contains at least $G_{32768}(2)$ bits. [Lean checks this claim](../formal/period/Record.lean) from the syntax of the program. It also checks the 50-bit padded copy and the comparisons below, independently of any census.

~~~text
D = λf z.f (f z)       X = λx y.x D y x
R = (λu.u u u) X       010001011010100000010101110000001110011101010110
λw.R                   00010001011010100000010101110000001110011101010110
~~~

Use full β-reduction under lambdas, without η. Write $N$ for the BLC bit count of the unshared normal form and use bracketed superscripts for iteration. Define

$$
G_0(t)=t^2,\qquad G_{i+1}(t)=G_i^{[t]}(2).
$$

## The certificate

| Theorem | What it checks |
|---|---|
| [`inputs`](../formal/period/Record.lean) | Both strings, closure and exact input lengths |
| [`record` and `lower404`](../formal/period/Record.lean) | Existence of a directed reduction to a normal form, an exact score recurrence for every normal reduct, and the hierarchy lower bound |
| [`wins48`](../formal/period/Record.lean) | Strict victory over the old five-copy spine and over the 46-bit nested square with one unused binder |
| [`wins50`](../formal/period/Record.lean) | The padded result beats the former 50-bit triple square even after iterating $z\mapsto 2^z$ on its output length as many times as that length |
| [`Swap.wins`](../formal/period/Swap.lean) | A tower gap over the three-copy program built by swapping the two arguments |
| [`Spines.spines`](../formal/period/Spines.lean) | Normalization and score recurrences for four, five and six copies of X |

All theorem names have prefix `Period.`. The [older 48-bit witnesses](../formal/square/Comparison.lean) and [triple square](../formal/period/Triple.lean) have their own normalization proofs. Thus the comparisons are nonvacuous. The archive ordering and the maximality of any lower bound among *all* terms are separate questions. The mixed-tree census, the seven-copy failure and the reversal at four copies remain handwritten results.

## What makes the proof finite?

Set $x_0=D$ and $x_{i+1}=X x_i$. At index zero represent an even Church numeral of index $a\ge2$. At positive index j represent a block of a copies of $x_j$ in composition. Write $V_j(a)$ for this representation. In the formal theorem **any positive block length** is allowed on input. In particular neither an even length nor a large input needs to be assumed for a block.

The [operator equation](../formal/period/Values.lean) is

$$
x_{i+1}y =_\beta (x_i D)y\,x_i.
$$

It often makes y the next operator. The following table specifies the result index of $x_i V_j(a)$, with residues taken modulo four.

| Row | Output index |
|---|---|
| 1 | $j-1$ for $j\equiv3$, otherwise 0 |
| $i>1$ and $i\equiv1$ | 0 |
| $i\equiv2$ | $i-1$ at zero, 0 for $j\equiv1$, otherwise $j-1$ |
| $i\equiv3$ | $i-1$ |
| $i\equiv0$ | $i-1$ for even j, otherwise 0 |

[Table.lean](../formal/period/Table.lean) proves that four calls of any fixed row reach an index that two more calls leave unchanged. So every even orbit of length at least four has a known endpoint. This is a statement about indices. The lengths can keep growing without bound.

[Action.lean](../formal/period/Action.lean) proves that the lambda terms realize the table. At a new maximum index k first establish row k on arguments below k. Then prove column k in order of increasing row, ending at the diagonal. When a block becomes the operator, its first call uses a pair already proved and its output index drops strictly below the maximum. All subsequent calls are available. With a numerical lead, a block of length a repeated m times contributes $am$ calls. The lead supplies an even $m\ge4$, which explains why a itself can be odd. In both cases the returned length b is even and satisfies $b\ge\max(4,a^2,2a)$. See the [mathematical proof](264-binary.md) for the individual cases.

## How the source earns 32,768 levels

Write $A=x_1$, $B=x_2$, $C=x_3$, $q=65536$, $r=2^q$. Then

$$
A y=y^{[4]}D,\qquad B y=y^{[q]}A,\qquad C y=(A^{[r]}y)B.
$$

The [launch proof](../formal/period/Launch.lean) converts R to $(B^{[p]}X)C$ for an even $p\ge6$. The first B gives $x_{q+1}$. The second therefore runs $x_{65537}$ exactly q times beginning at A. One call gives a numeral. The next call is the critical one.

The [growth induction](../formal/period/Growth.lean) proves that on even numerals of index $t\ge2$, row $4i+1$ gives a numeral of index at least $G_{2i}(t)$. Here $65537=4\cdot16384+1$. The remaining calls preserve the bound. The last $p-2$ applications of B return to a numeral because the orbit is even. This gives a block of C of some length $n\ge G_{32768}(2)$. See [the two nested iterations](272-growth.md) for the arithmetic behind this argument.

## Counting the answer

An application with a variable at its head cannot be a β-redex. If such a normal term y costs w bits, $A y$ builds four copies around D and costs $4w+24$. This preserves the variable head. The normalized B costs $4q+36$ bits. Consequently acting by C on y has cost

$$
c(w)=4^r(w+8)+4q+30.
$$

The [readout proof](../formal/period/Readout.lean) starts at a two-bit fresh variable, repeats this operation n times and restores the outer binder. Thus $N(R)=2+c^{[n]}(2)$ and $N(\lambda w.R)=N(R)+2$. The recurrence is exact, with n specified by the block conversion. The certificate never writes the huge integer out. Conversions use the earlier [common-reduct calculus](../formal/square/Blocks.lean). Confluence and normality turn the last conversion into a directed reduction and force the same score on every normal reduct.

## Reproduction and trust

With Lean 4.37.1 on the path and the `lean43` branch history available, run

~~~sh
bash formal/period/replay.sh
~~~

The script extracts the three BLC modules at [8760d16](https://github.com/rain-1/lambweh/tree/8760d16826f9338f510091d3fcf26fbbc85cad07/lean/BLC), rebuilds the proof in a fresh directory, checks axiom reports and runs `leanchecker`. The main results use only `propext`, `Classical.choice` and `Quot.sound`. No `native_decide` or enumeration data are needed. The [mixed-tree obstruction](273-density.md) uses the same replay and the older nonerasure proof.
