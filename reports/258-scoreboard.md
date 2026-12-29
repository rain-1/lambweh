# BBλ through 50 bits and a third copy of the square

*Lambweh note 258 · [Frontier replay](../board258.py) · [Last three 47-bit decisions](257-frontiers.md)*

Count the unshared BLC bits of a full β-normal form, without η. The input length is **exact**. A program with no normal form cannot score. The [BusyBeaverWiki table](https://wiki.bbchallenge.org/wiki/Lambda_Calculus#Champions) gives exact answers through 43 bits and candidate witnesses thereafter. Our comparisons below refer to specific witnesses, so they survive later edits to that table.

## The scoreboard after note 257

The two head columns partition the full holdouts only. They omit questions about the weak head of programs already known to have no normal form. The last column gives the largest classified output in the cited comparisons through 49 bits. At 50 bits it gives a lower bound only.

| Exact bits | Full question open | Reaches λ | Head open | Copies from two bits lower | Leader or witness |
|---:|---:|---:|---:|---:|---|
| 43 | 0 | 0 | 0 | 0 | [mxdys](score43.md), exact |
| 44 | 1 | 1 | 0 | 0 | [Four copies of L](192-score44.md) |
| 45 | 1 | 1 | 0 | 0 | [43-bit winner under λ](197-audit.md) |
| 46 | 5 | 4 | 1 | 1 | [Nested square P](202-nested-square.md) |
| 47 | 3 | 2 | 1 | 1 | [50_ft_lock W](206-benchmark49.md) |
| 48 | 907 | 497 | 410 | 5 | [P under λ](207-archive.md) |
| 49 | 489 | 280 | 209 | 3 | [Gustavo Melo](211-runtime49.md) |
| 50 | 4,013 | 2,461 | 1,552 | 907 | Three copies of S, ranking open |

Run `python3 -B board258.py`. It uses the two [Lean exceptions](../VERIFICATION.md), the [46](227-frontiers.md) and [47](257-frontiers.md) lists and the corresponding larger panels with the same exclusions as [round257.py](../round257.py). It checks the input encodings, the leading-binder links and the archive entry for the 50-bit witness. Counts above 45 use the exploratory archive. Different widths had different follow-up budgets. The ranking proofs are separate from deciding normalization.

Ten source strings remain through 47. Row 1 at 46 wraps 44-A and row 42 at 47 wraps 45-C. This leaves **eight** after removing just those duplicates. Across all widths there are 5,419 full questions and 917 direct padding links. Removing those links leaves 4,502 sources before considering other equivalences. The [47-bit open list](../results/round219/remaining47_257.csv) also includes 345 and 547. A conditional time bound on 345 and a conditional size bound on 547 give neither a scored output nor a record.

**Which entries improve on the published witnesses?** [Lean proves](203-square-lean.md) P beats the explicit padded four-copy program at 46, and λw.P beats the five-copy spine at 48. In fact P still wins after a million iterations of $x\mapsto 2^x$ on the five-copy output length. The 47-bit W beats both. At an *at most* budget W therefore remains available at 48. The strict improvement on two explicit witnesses establishes neither priority nor unrestricted optimality.

## A 50-bit lower bound hiding in a termination ledger

The [old iterator pass](../results/thin/thin50.txt#L15098) already decided the following closed term positively. We can calculate its exact score without materializing its output.

    D = λf z.f (f z)       L = λx.x D x       S = λx.x L x
    P = (λu.u u) S
    T = (λu.u u u) S
    01000101101010000101100001011000000111001110101010

Let $N$ denote output length. We show

$$
2^{N(P)+4}<N(T)<N(W).
$$

Thus T beats the twice-padded square at exactly 50 bits, yet loses to a 47-bit program. We have no exhaustive 50-bit size comparison.

### Exact score

Use $C_a$ for a positive Church numeral and superscript $[a]$ for iteration. Take the two block families $P_j=C_j L$ and $Q_a=C_a S$ from [note 202](202-nested-square.md). In particular $P_1=_\beta L$ and $Q_1=_\beta S$ by reducing under binders. Recall

$$
 f(x)=x^{2^x},\quad g(x)=x f^{[x]}(2),\quad R(x)=f^{[x]}(x),\quad h(x)=x R^{[x]}(2).
$$

The block laws are $L P_j=_\beta P_{g(j)}$ and $L Q_a=_\beta Q_{h(a)}$. Put $k=g^{[15]}(16)$ and $e=h^{[k]}(1)$. Since $L L=_\beta P_{16}$, we have $S L\to L L L=_\beta P_k$. For $j\ge1$ put

$$
 b_j=g^{[j-1]}(16),\qquad p(j)=g^{[b_j]}(j).
$$

Indeed $S P_j\to P_j L P_j=_\beta P_{b_j}P_j=_\beta P_{p(j)}$. Hence $S^{[a]}L=_\beta P_{p^{[a-1]}(k)}$. One more application gives

$$
 S Q_a\to Q_a L Q_a=_\beta Q_{d(a)},\qquad d(a)=h^{[p^{[a-1]}(k)]}(a).
$$

In particular $d(1)=e$. Now $S S=_\beta Q_e$ and $T\to S S S=_\beta S^{[e]} S=_\beta Q_{d^{[e]}(1)}$. These finite inductions establish normalizability by confluence. Each iteration on the neutral seed doubles its previous body and adds 30 bits. Restoring the binder gives

$$
N(T)=32\cdot 2^{d^{[e]}(1)}-28.
$$

Since $e>32$, $R(x)\ge 2^x$ for $x\ge2$ gives $d(e)\ge h(e)>32\cdot 2^e=N(P)+28$. This proves the claimed lower comparison.

### Why the 47-bit leader still wins

Use $B_0(x)=x^2$, $B_{i+1}(x)=B_i^{[x^2]}(2)$ from [note 206](206-benchmark49.md). There $g\le B_2$, $h\le B_3$ on inputs at least two, $N(P)<B_4^{[2]}(2)$ and $N(W)>B_6(2)$ by the formula for $C(C(2))$ in that note.

For $j\ge16$, $j\le b_j\le B_2^{[j]}(2)\le B_3(j)$. Thus $p(j)\le B_3(b_j)\le B_3^{[2]}(j)$ since $b_j$ iterations of $B_2$ suffice to reach at least $j$ from two, and another $b_j$ cover the calls to $g$. For $a\ge k$, let $b=p^{[a-1]}(k)$. Then $a\le b\le B_3^{[2a]}(a)\le B_4(a)$ using $3a\le a^2$. Likewise $d(a)\le B_4(b)\le B_4^{[2]}(a)$.

After the first iteration the index is already $e\ge k$. One more $B_4$ call easily covers the binary encoding since $B_4(x)>32\cdot 2^x$ for $x\ge2$. Hence

$$
N(T)<B_4^{[2e]}(e)<B_5(e+2)<B_5^{[2]}(2)<B_6(2).
$$

The second inequality uses $3e<(e+2)^2$. The third uses $e+2<N(P)<B_4^{[2]}(2)<B_5(2)$. These comparisons are handwritten. The replay checks syntax and ledgers only.
