# All 64 shapes through six copies of X

*Lambweh note 271c · [Case ledger and enumeration](../trees271.py) · [The analogous H trees](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/466-ladder.md)*

Set $D=\lambda f z.f(fz)$ and $X=\lambda x y.x\,D\,y\,x$. Use call by name up to the first lambda and full β reduction without η. Consider **every** term $(\lambda u.T[u])X$ where T ranges over ordered binary trees with two through six leaves, each leaf a u. All 64 corresponding H trees normalize with the two arguments swapped. Here only 36 do.

| Copies | Bits | Full normal form | Reaches λ but no full form | No weak head |
|---:|---:|---:|---:|---:|
| 2 | 44 | 1 | 0 | 0 |
| 3 | 48 | 2 | 0 | 0 |
| 4 | 52 | 3 | 1 | 1 |
| 5 | 56 | 8 | 3 | 3 |
| 6 | 60 | 22 | 7 | 13 |
| **Total** | | **36** | **11** | **17** |

This is a finite classification for one family. It does not cover every compact way of producing a tree by β reduction. No score ordering over the 36 normalizers is assumed.

## Vocabulary

Use [the two-spine theorem](271b-loop.md) and its notation

$$
 x_i=X^{[i]}D,\quad A=x_1,\quad B=x_2,\quad C=x_3,\quad
 Y_i=X^{[i]}X,\quad U=Y_1,\quad V=Y_2,\quad R=Y_3,\quad S=Y_4.
$$

Brackets in superscripts denote iteration. Write $[f]_a$ for a block composing f a times. Use $P$ for a C-block, $E$ for a B-block and $Z$ for a Church numeral, with lengths or indices even and at least four. A repeated class letter does not require the same length twice. Finally let $T=X P$, $F=X E$, $G=X T$ and let J range over X-blocks of length at least six.

The rules used throughout are

$$
\begin{aligned}
 A y&=y^{[4]}D,& B y&=y^{[q]}A,& C y&=(A^{[r]}y)B,\\
 U y&=(A y)X,& V y&=(X^{[q]}y)U,& R y&=y^{[a]}V,& S y&=(V^{[b]}y)R,
\end{aligned}
$$

with $q=65536$, $r=2^q$, $V D=\bar a$ and $b=2^a$. In particular $a\ge4$. For the three-cycle of U, remember that numerals pass to X-blocks, then to blocks of index three modulo four, then to numerals. Inputs of index one modulo four join the cycle by passing to X-blocks.

**Failure propagation.** A full negative remains negative inside these trees by [nonerasure](34-nonerasing.md). For the weak-head distinctions we use the stronger property that all failing subtrees through five leaves fail to reach weak head on *any* argument. Those already failing at weak head retain the failure. At four leaves the other negative is $U U=Y_s$ with $s\ge6$. At five leaves the other negatives are X applied to either four-leaf negative t, and $R X=Y_{a+2}$. Indeed $(X t)y=(t D)y t$ and $Y_i y$ has no weak head for $i\ge6$ by the [demanded loop](271b-loop.md#the-demanded-loop). A failing right operand t can only follow X or U within six leaves. The former exposes a lambda, the latter demands $t^{[4]}D$ and fails at weak head.

## The first five leaves

Through four leaves, [note 271b](271b-loop.md) gives the verdicts. The positive identifications needed here are $X X=U$, $U X=P$, $X U=V$, $X P=T$, $X V=R$, $P X=E$. The negative pairs are $U U$ and $V X$.

For five leaves the candidates with two normalizing children split as follows. A dash marks an empty verdict class.

| Split | Normalizers | λ only | No weak head |
|---|---|---|---|
| 1 + 4 | $X E=F$, $X T=G$, $X R=S$ | — | — |
| 2 + 3 | $U P=Z$, $U V=J$ | — | — |
| 3 + 2 | $P U=E$ | — | $V U$ |
| 4 + 1 | $E X=Z$, $T X=P$ | $R X$ | — |

F and G normalize by [rank closure](271-crossing.md#normalization-by-rank), S by the spine theorem. For $U P$ use the three-cycle. For $U V$, $V^{[4]}D$ is a numeral by [numerical closure](271b-loop.md#a-three-cycle-for-u). Its index is at least 16 since the final block in that lemma runs at least four calls of a row that squares lengths and sends length one to at least four. This gives J.

For $P U$, the first three A calls on U give an X-block, $x_{4s}$ for some s, then a numeral, respectively. All further A calls stay numerical. Thus $C U$ is a B-block, and further C calls preserve that class. In contrast $V U=Y_{q+1}U$ fails at weak head. An even B-block on X gives a numeral. Finally $T y=(P D)y P$ and $P D$ is a B-block. On X that block gives a numeral, multiplying the length of P.

## The one long composition

The term $V P=(X^{[q]}P)U$ needs the table with a changed base. A C-block P can serve at index three in place of C, even as the predecessor of an operator at index four.

Indeed extend the index classes of [the table](271b-loop.md#the-table-retains-a-square) with $p_3=P$ and $p_{i+1}=X p_i$ for $i\ge3$, allowing blocks of these as well. We need the index and even-length conclusions only. At index three a block of P is just a longer block of C. For the new row four,

$$
 p_4 y=(P D)y P.
$$

The leading B-block runs an even number of at least four B calls on y. On an even index it returns a numeral, yielding a C-block after multiplication by the length of P. On an odd index it returns an A-block. An even number of at least four A calls on P gives a numeral since the index goes from three to two to zero and stays there. This is precisely row four. At all higher levels the original proof applies unchanged. More explicitly, induct simultaneously for both sets of rows and all allowed inputs, using the original maximum-index order. In row four the repeated B calls have lower row index, and the final A calls involve only index three or less. Any other row consuming $p_4$ as a block generator uses the same smaller pairs as before. No row above four changes its recursive equation or predecessor index. In particular $p_4 D$ is a block of P, since the numerical result of $(P D)D$ acts on P. We may therefore keep the generator P in the row-five equation before flattening any blocks.

Now $p_3 U$ is a B-block by the five-leaf argument. For every $i\ge5$ congruent to one modulo four, $p_i U$ gives a numeral. For every $i\ge7$ congruent to three it gives a block of index $i-1$. Prove these two facts together by writing

$$
 p_i U=(p_{i-2}^{[m]}U)p_{i-1}
$$

for $m$ even and at least four. At indices congruent to one the iterated row gives a block of index $i-3$ on its first and every subsequent call. Its even orbit on index $i-1$ gives zero since the row is congruent to two and the input is even. At indices congruent to three the iterated row gives a numeral and preserves numerals. The final operand gives the claimed block. Thus $V P=p_{q+3}U$ normalizes.

## Six leaves

The table again omits cases already decided by a failing child.

| Split | Normalizers | λ only | No weak head |
|---|---|---|---|
| 1 + 5 | X applied to each of the eight normalizers | — | — |
| 2 + 4 | $U E$, $U T$ | — | $U R$ |
| 3 + 3 | $P P$, $P V$, $V P$ | — | $V V$ |
| 4 + 2 | $E U$, $T U$, $R U$ | — | — |
| 5 + 1 | $F X$, $G X$, $Z X$ twice, $E X$, $P X$ | $J X$ | $S X$ |

* **1 + 5.** The ranked inputs follow from rank closure. The other cases are $X S=Y_5$ and $X J$. For the latter, $J D=x_i$ at a positive index i, so $(J D)y J$ normalizes on fresh y by neutral readout.
* **2 + 4.** A applied to E or T gives a numeral by row one on an even index. In contrast $R^{[2]}D$ demands $V V$, and every outer R demands its operand.
* **3 + 3.** Rank closure covers $P P$. As $V^{[4]}D$ is numerical, $C V$ is a B-block. Further C calls preserve that class. The preceding section covers $V P$ and the demanded loop covers $V V$.
* **4 + 2.** $B U=U^{[q]}A$ gives an X-block since $q\equiv1$ modulo three. The second B gives index one modulo four, the third a numeral and every even step from the fourth gives an A-block. This proves the claim for $E U$. Then $T U=(P D)U P$ runs an even A-block on P and gives a numeral. Finally $R U=U^{[a]}V$ starts with $U V=J$ and stays in the three-cycle.
* **5 + 1.** F and G have positive rank so their applications to X normalize by the [extra class rule](271-crossing.md#normalization-by-rank). A numeral on X gives an X-block. E and P on X were dealt with above. $J X=Y_i$ for some $i\ge6$. Finally $S X$ demands $V^{[b]}X$ and hence $V X$, which fails at weak head.

## Replay

Run `python3 -B trees271.py`. It enumerates distinct BLC sources rather than identifying equivalent subtrees, applies the finite cases above, compares the results with the spine test wherever both apply and checks the totals. The unbounded arithmetic and the extension at index three are mathematical proofs. The case ledger makes no claim for larger trees.
