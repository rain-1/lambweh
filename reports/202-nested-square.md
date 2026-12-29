# A 46-bit nested square beats the listed 48-bit spine

*Lambweh note 202 · [Size audit](197-audit.md) · [Hypothesis checks](../score_leaders.py)*

A **46-bit** program hidden in [our old normalization proofs](../results/iterate-proofs.csv) outgrows both the 46-bit and the 48-bit entries in the [Busy Beaver Wiki table](https://wiki.bbchallenge.org/wiki/Lambda_Calculus#Champions). Look for this exact source in the archive. Its proof had seven abstract values, 26 judgments and five invariants. None of those numbers hinted at the size of the answer.

    0100011010000101100001011000000111001110101010
    (λu.u u) (λx.x (λy.y (λf z.f (f z)) y) x)

Set $D=C_2$, $L=\lambda x.x\,D\,x$ and $S=\lambda x.x\,L\,x$. Here $C_n=\lambda f z.f^{[n]}z$ is the positive Church numeral. A bracketed superscript means iteration, with zero iterations the identity. Ordinary application associates to the left. The source contracts to $S\,S$. Each step from $D$ to $L$ to $S$ costs ten bits, giving lengths 16, 26 and 36. The self-application wrapper adds ten more.

We use full β-normalization without η and measure the unshared BLC encoding. The size calculation below is a direct lower bound independent of any census. The separate [audit](197-audit.md) finds this to be the **unique maximum among classified 46-bit normalizers**. There are still 19 unclassified sources. This is a computer-assisted research claim, without a Lean proof of the ranking or a priority claim.

## The exact score

For positive integers define

$$
\begin{aligned}
 f(n)&=n^{2^n}, & g(j)&=j f^{[j]}(2), & G_i&=g^{[i]}(16),\\
 R(n)&=f^{[n]}(n), & h(a)&=a R^{[a]}(2).
\end{aligned}
$$

Write $k_2=16$ and $k_{r+1}=G_{k_r-1}$. In particular $k_3=G_{15}$. The answer is

$$
\boxed{32\cdot 2^e-28\quad\text{bits},\qquad e=h^{[k_3]}(1).}
$$

To see where the iteration count comes from, put $P_j=C_j L$. Recall from [note 192](192-score44.md) that $L C_n$ gives $C_{f(n)}$, $L L$ gives $P_{16}$ and $L P_j$ gives $P_{g(j)}$. Consequently $L L L$ gives $P_{k_3}$. Now the nested square begins with

$$
 S S\to S L S\to L L L S =_\beta P_{k_3} S =_\beta L^{[k_3]} S.
$$

Here is the crucial change of argument. $S C_n$ gives $C_n L C_n$, hence **$n$ applications of $L$ starting at $C_n$ itself**. That is $C_{R(n)}$. Put $Q_a=C_a S$. Then $S=_\beta Q_1$ by contracting under the binder, and

$$
 L Q_a\to Q_a D Q_a =_\beta C_{R^{[a]}(2)} Q_a =_\beta Q_{h(a)} .
$$

The last step multiplies the indices. Composing a block of $a$ copies of $S$ a total of $b$ times produces $ab$ copies. In contrast, the operation on two numerals gives $C_a C_b=_\beta C_{b^a}$. Each equals sign here is β-conversion. Finite induction and confluence establish existence of the stated normal form.

The body of $Q_e$ starts at $t_0=z$, with $t_{i+1}=t_i\, L\,t_i$. The variable head is rigid and $L$ is normal. Both copies of $t_i$ stay at the same binder depth. The body costs $b_0=2$, $b_{i+1}=2b_i+30$. Restore the enclosing binder to obtain the score above.

## Another 46-bit program beats the same two entries

[Candidate 34](../results/reconcile46/candidates.csv) is

    0100010110000110101000010110000001110011101010
    (λx.x (λy.y y) x) L

With $M=\lambda y.y y$, this gives $L M L\to M D M L\to D D M L=_\beta M^{[4]} L$. The first diagonal gives $P_{16}$. On every later diagonal

$$
 M P_j\to P_j P_j =_\beta P_{g^{[j]}(j)}.
$$

If $j=G_s$, the next index is $G_{s+G_s}$. Thus the four successive subscripts of $G$ are

$$
 0,\qquad 16,\qquad t=16+G_{16},\qquad v=t+G_t .
$$

Candidate 34 scores **$22\cdot 2^{G_v}-18$**. Its score strictly exceeds the listed four- and five-copy spines, whose exponents are $k_4$ and $k_5$. Indeed $t>k_3$, so $v>G_{k_3-1}=k_4$, giving $G_v>k_5=G_{k_4-1}$. Padding the four-copy spine adds only two bits.

This also beats the [45-bit leader](197-audit.md). Write $H_0=1$, $H_{i+1}=2^{H_i}$. Its exponent $m$ in the [43-bit calculation](score43.md) satisfies $m\le G_{G_{H_8}}$. Indeed each numerical pair sends $x$ to $n^{2^x}\le f(x)$ for $x\ge n$. Thus one block on $n\ge2$ costs at most $f^{[5n-1]}(n)\le f^{[6n]}(2)\le g(g(n))$, as $g(n)\ge16n$. Starting at two, $a/2$ blocks give at most $G_a$. Apply this twice. Since $t>H_8$, $G_v>2m+100$ suffices to beat the score $(m+56)2^{m-1}-22$.

## Four rounds suffice to pass both

For $n\ge16$, $R(n)\ge f^{[n+1]}(2)>g(n)$ since $f(2)=16$ and $f(x)\ge x^2$ for these arguments. Start the comparison with $R(2)>16$. It follows that $h(a)>G_{a-1}$ for every positive $a$.

Set $a_i=h^{[i]}(1)$. Then $a_1>20$, $a_2>G_{19}>t+3$, $a_3>G_{t+2}>v+2$ and $a_4>G_{v+1}$. These strict inequalities use $g(j)\ge16j$ for $j\ge2$. The nested square performs **$k_3$** rounds. Its score therefore exceeds even $2^{22\cdot 2^{G_v}-18}$, since $g(j)\ge 2^{2j}$ for $j\ge2$ by iterating $f(x)\ge2^x$.

Consequently an unused binder on the new 46-bit term also improves the particular listed 48-bit score. This is a lower bound at 48. We have made no census-wide comparison there.

## Reproduction

Run `python3 -BO score_leaders.py` at the repository root. It checks the source shapes, the entry into $L L L S$, both bit recurrences at indices one through ten and the hypotheses of the other size proofs. [Note 197](197-audit.md) gives the full census workflow and limits. For a useful independent comparison see [Church Growth 461](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/461-shorter.md), which analyzes the older entries.
