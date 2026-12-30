# BBλ at 46, 48 and 50 bits

**A 46-bit program beats the 48-bit witness on Busy Beaver Wiki.** A second discovery at 48 bits goes further, beating even the previous 50-bit leader in the Lambweh archive. One unused binder turns that discovery into a new 50-bit candidate.

BBλ asks how large a full β-normal form can be for a closed program of **exactly** the given length. We count the unshared output in binary lambda calculus (BLC) bits, without η-reduction. Write $N(t)$ for this score.

| Input | Lambweh leader | Comparison with the [wiki table](https://wiki.bbchallenge.org/w/index.php?title=Lambda_Calculus&oldid=13495#Champions) | Still open at this length |
|---:|---|---|---:|
| 46 bits | Nested square $P$ | Beats both the 46- and 48-bit witnesses | 5 |
| 48 bits | Row 404, $R$ | Beats the 48-bit witness and padded $P$ | 888 |
| 50 bits | Padded $R$ | Candidate record for an unlisted length | 3,868 |

These are lower bounds. The [remaining programs](results/paper270/holdouts.csv) could still change the rankings. We make no claim of historical priority.

## 46 bits · The nested square

```text
0100011010000101100001011000000111001110101010
(λu.u u) (λx.x (λy.y (λf z.f (f z)) y) x)
```

Let $D$ be Church two, $L=\lambda y.y\,D\,y$ and $S=\lambda x.x\,L\,x$. The program reduces to $S\,S$, then $S\,L\,S$, then $L\,L\,L\,S$. The three copies of $L$ turn into a finite iterator. Each iteration replaces a block of copies of $S$ by another finite block.

The final block of length $e$ builds a normal body from $t_0=z$ by $t_{i+1}=t_i\,L\,t_i$. The head stays a variable, so duplicating the tree creates no new redex. Counting both copies gives $N(P)=32\cdot 2^e-28$.

**How big is the gap?** Start with the output length of the wiki's five-copy 48-bit program. Replace that number by two raised to that power, one million times. The 46-bit output is still larger.

[Derivation of the iteration count](reports/202-nested-square.md) · [Lean proofs of both comparisons and the million-step bound](formal/square/Comparison.lean#L61-L113)

## 48 bits · A period-four rule

```text
010001011010100000010101110000001110011101010110
(λu.u u u) (λx y.x (λf z.f (f z)) y x)
```

Write $X=\lambda x\,y.x\,D\,y\,x$. The program reduces to $X\,X\,X$. Defining $x_0=D$ and $x_{i+1}=X\,x_i$, the reduction reaches **$x_{65537}$**.

The key is to track which operator a block repeats separately from how many times it repeats. A table governed by indices modulo four, with a special first row, predicts the resulting operator. Its index falls below the larger input index even as the repetition count grows. Induction proves the table, and the final block acts on a fresh variable to produce a full normal form.

Every four operator levels supply two more levels of iteration. Let $G_0(x)=x^2$ and let $G_{i+1}(x)$ apply $G_i$ exactly $x$ times starting at 2. Then

$$
N(R)\ge G_{32768}(2).
$$

[Period-four proof and exact score](reports/264-binary.md) · [Lower bound and comparisons](reports/264b-melo.md) · [How the table was discovered](reports/264c-discovery.md)

## 50 bits · Two more bits

```text
00010001011010100000010101110000001110011101010110
λw.((λu.u u u) (λx y.x (λf z.f (f z)) y x))
```

The prefix `00` adds a lambda whose variable never occurs. The closed body normalizes exactly as before. The binder survives, so the score is **exactly** $N(R)+2\ge G_{32768}(2)+2$ bits. Even before padding, $R$ beats the [former 50-bit leader](reports/263-ranking.md).

[Updated ranking and inequalities](reports/269-literals.md) · [Full paper](paper/frontier.md) · [PDF](output/pdf/lambweh-frontier.pdf)

Lean checks the [46-bit comparisons](formal/square/Comparison.lean) and now also [the two record programs, their normalization, the lower bound and strict comparisons at 48 and 50 bits](formal/period/Record.lean). See the [proof guide](reports/272-period.md) and [replay script](formal/period/replay.sh). The whole-archive rankings are separate, computer-assisted arguments. Under an *at most* budget, 50_ft_lock's 47-bit and Gustavo Melo's 49-bit programs still lead the classified field at 48 and 50 bits respectively.

## Remaining holdouts through 50 bits

The Lambweh census has no open cases through 43 bits and just **ten through 47 bits**. Each row counts programs of exactly that length. The last two columns split the full-normalization holdouts according to whether evaluation has exposed an outer lambda. Reduction beneath that lambda may still diverge.

[All 5,255 open programs in BLC](results/paper270/holdouts.csv) · [Census by size](results/paper270/sizes.csv) · [Reconciliation checks](frontier270.py)

| Bits | Full normalization open | Reached weak head | Weak head open |
|---:|---:|---:|---:|
| 44 | 1 | 1 | 0 |
| 45 | 1 | 1 | 0 |
| 46 | 5 | 4 | 1 |
| 47 | 3 | 2 | 1 |
| 48 | 888 | 489 | 399 |
| 49 | 489 | 280 | 209 |
| 50 | 3,868 | 2,378 | 1,490 |
| **Total** | **5,255** | **3,155** | **2,100** |
