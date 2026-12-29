# Which of the fourteen wins?

*Lambweh note 219 · [All fourteen scores or bounds](../results/round219/scores47.csv) · [Transfer](../lift219.py) · [Size checks](../price219.py)*

**Row 267 wins this group.** Its output is longer than a tower of six twos and shorter than a tower of seven. Even the [46-bit nested square](202-nested-square.md) is larger. The 47-bit winner among classified normalizers remains [50_ft_lock's program](206-benchmark49.md).

## Where the fourteen came from

Start with the [47-bit rankings file](../results/rankings/remaining47.csv), numbering data rows from one, including rows with only a weak-head question. Of the 484 full questions, [note 207](207-archive.md) removed 37 and [note 218](218-frontiers.md) another 40. Every one of the other 407 closed terms $t$ also occurs as $00t$ in the 49-bit panel. This is an unused lambda. Full β-normalization without η succeeds on both or neither, and the unshared BLC lengths differ by exactly two. The padded term always has a weak head, so that fact alone transfers nothing.

The [join](../results/round219/padding.csv) against notes 211, 214 and 218 gives **286 full negatives, 14 positives and 107 open**. Three of the positives also close weak-head questions. These are deductions from earlier proofs. They bring the 47-bit positive count to 10,231,985,511 under the same archive assumptions as note 207.

## A word of astronomical length described by one operation

Row 267, padded row 280, is

~~~text
01000110011010000101100000011100001110011101010
(λu.u (u u)) F
F = λx.x A x
A = λx y.x (λz.y (y z))
D = λy z.y (y z)
~~~

Use the [word calculus](208-runtime49.md). Write $[w]$ for composition with the outermost operator on the left. A singleton denotes the operator itself. For longer words compose on a fresh variable and bind it. By β-reduction $A[w]=[wD]$ and $D[w]=[ww]$ for these words. All operators used in these identities reduce to abstractions.

First $F F=(F A)F=[AAD]F=[FFDD]=X$. Then $F X=(X A)X=F(F([AAAA]))X$. For any pure word $w$ in $A,D$, compute $F[w]=([w]A)[w]$.

* $[AAAA]A=[AD^4]$, so $F([AAAA])=[A^{64}D]$. Four doublings make 64 letters, then append one $D$.
* $[A^{64}D]A=[AA D^{64}]$. Applied to $[A^{64}D]$ this gives $[(A^{64}D)^{2^{64}}DD]$.
* Now apply to $X$. The two rightmost doublers give four copies of $FFDD$. Each remaining block doubles the word and appends 64 doublers.

Thus the answer is the normal form of $[W_t]$, where

$$
t=2^{64},\qquad W_0=(FFDD)^4,\qquad W_{i+1}=W_i W_i D^{64}.
$$

Induction gives length $L_i=80\cdot 2^i-64$ and exactly $8\cdot 2^i$ copies of $F$. All the equalities above are β-conversions. The next calculation proves normalization as well as pricing it.

## The cost of moving under one binder

Start with a fresh rigid $x$. Read the word from right to left in blocks $FD^j$. The current normal answer $N$ has head $x$, bit length $s$ and $v$ free occurrences of $x$. Initially $(s,v)=(2,1)$. Put $m=2^j$. Then

$$
v'=2mv,\qquad
s'=2ms+23+
\begin{cases}
4 & j=0,\\
mv+4m+6 & j>0.
\end{cases}
$$

For $j=0$ the new answer is $N\,A\,N$, with $|A|=23$. Otherwise it is

$$
(N^{[m]} A)\,(\lambda z.N^{[m]}z)
$$

where brackets denote iteration by application. Both parts are already normal since $N$ is rigid. Only the right part passes under a fresh binder, adding one bit per free occurrence of $x$ in its $m$ copies. The newly bound variable costs two bits, the lambda two and the final application two. Restore the original outer lambda for two more bits at the end. This is an exact recurrence, even though evaluating it block by block is infeasible.

Write $H_0=1$, $H_{i+1}=2^{H_i}$. Each $F$ at least doubles the size, while $s'\le 2^{j+6}s$ since $v\le s$ and $s\ge2$. Hence the final length $B$ satisfies

$$
2^{2^{t+3}}\le B\le 2^{6L_t+3}<2^{2^{t+10}}.
$$

Since $H_4=65536<t+3<t+10<H_5$, this puts $B$ strictly between $H_6$ and $H_7$. In [note 206](206-benchmark49.md) the square uses more than sixteen iterations of $h$ from one, with $h(1)\ge4$ and $h(a)\ge 2^a$ thereafter. That suffices for both champion comparisons.

## Bounding the other thirteen

* **79, 83, 94, 117, 129, 230.** The [iteration theorem](210-iterate49.md) gives $11+4r+4rj$ bits, with the indices in the score file. Here $g_1(x)=(r^{rx+1}-1)/(r-1)$. The largest is $19+8(2^{65535}-1)$.
* **176, 284, 492, 555.** [Readback](210b-readback.md) on the unpadded terms gives lengths below $2^{2^{600}}$. The last two have exactly 3,607,656,716,997,157,876,000 and 17 bits.
* **22, 92, 124.** The general [certificate bound](211b-budget.md) allows a conversion that can substitute into an existing normal template. Checking the actual witnesses gives a much stronger result. All three lengths are below $2^{2^{2^{32}}}$, still smaller than row 267 since $t=2^{64}$.

Here is the last argument. Use the verified BEndo lines for the padded inputs. The checker in this note restricts the vocabulary further. In particular there is no `s` or `sc`. Starting at the closed root, the only initial S values are fresh rigid names from `nl`. Inductively `as` can only append a quoted argument to a rigid head. It cannot consume a binder. No operation ever substitutes into an already quoted normal form.

Unroll the proof calls, retaining sharing of the normal forms they build. Evaluation selects values, forgets them, packages closures and constants, or uses earlier applications. Applying a closure evaluates its body in the extended environment. Quotation returns a rigid expression or adds a binder by `nc` or `nl`. Use globally fresh names for each opening in the unrolled computation. Shared payloads retain their external references under extra binders. Thus a rigid application or a binder needs just one new syntax node. This argument would fail if applying S could copy a template with a changed argument.

For a line of $L<2^{18}$ bytes, each local block makes at most $100(L+1)^3<2^{64}$ elementary operations and references by the witness accounting of note 211b. References go to earlier blocks, so depth is at most $L+3$ including the root. The resulting graph has fewer than $2^{2^{26}}$ nodes by summing the geometric series. A binary graph of $d$ nodes unfolds to at most $P=2^d$ tree nodes. Each costs at most $P+2$ bits including the de Bruijn index. Thus $P(P+2)<2^{2^{2^{27}}}$, sufficient even before removing the padding.

## Reproduction and limits

Run `python3 -B lift219.py` and `python3 -B price219.py` with the stack limit of [note 211](211-runtime49.md#replay). The second checks the word identities on the small building blocks, compares the recurrence to direct normal forms on all 63 F-leading words of length through six, and checks the other thirteen against their respective hypotheses. Use the earlier replay for certificate validity. The inequalities and general inductions are handwritten. This ranks the fourteen and extends the archived comparison. It gives no upper bound for an unresolved program.
