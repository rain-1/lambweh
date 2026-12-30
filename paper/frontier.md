# Holdouts and champions in binary lambda calculus

> Lambweh research project   /   Working paper 02   /   Census through 50 bits

**Abstract.** Of the closed programs of at most 50 bits in the Lambweh census, 5,255 still have an open full-normalization question. Only ten of them have length at most 47. We identify a syntactic class of 88,431,315 programs with no remaining exception and give the largest classified output at each length from 44 to 50. One 48-bit program, row 404, displaced the leaders at both 48 and 50 bits. Its proof reduces an unbounded family of applications to a table with period four. The comparisons combine mathematical arguments, reproducible finite checks and specific theorems in Lean. The unrestricted maxima above 43 bits remain open.

## 1   The open census

| Bits | Closed inputs | Normal form | No normal form | Open | At λ | Head open |
|---:|---:|---:|---:|---:|---:|---:|
| 44 | 1,573,331,752 | 1,567,074,167 | 6,257,584 | 1 | 1 | 0 |
| 45 | 2,933,097,201 | 2,921,437,280 | 11,659,920 | 1 | 1 | 0 |
| 46 | 5,495,929,096 | 5,473,058,886 | 22,870,205 | 5 | 4 | 1 |
| 47 | 10,275,069,737 | 10,231,985,519 | 43,084,215 | 3 | 2 | 1 |
| 48 | 19,282,848,050 | 19,198,738,352 | 84,108,810 | 888 | 489 | 399 |
| 49 | 36,140,122,614 | 35,980,634,773 | 159,487,352 | 489 | 280 | 209 |
| 50 | 67,928,087,938 | 67,618,483,075 | 309,600,995 | 3,868 | 2,378 | 1,490 |

**Reading the columns.** Each row has an exact input length. A program has a full normal form if a finite sequence of β contractions removes every redex, including those beneath lambdas. The last two columns partition only the open cases. “At λ” means that call by name has exposed the first lambda. In the other cases even that question is open. The census has no full holdouts through 43 bits.

**Why keep both questions?** If Ω is the self-application of λx.x x, then λz.Ω has already reached weak head. It has no full normal form. Yet (λz.I) Ω reduces to the identity I in one step. The mere presence of a divergent subterm answers neither question.

**Reading guide.** Sections 2–4 locate the smallest unresolved programs and identify the champions. Sections 5–14 derive the scores and compare their growth. Sections 15–16 account for further contenders. Section 17 links each formal claim to Lean, and Section 18 gives the replay commands.

> [All 5,255 open inputs](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/results/paper270/holdouts.csv)  ·  [Machine-readable table](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/results/paper270/sizes.csv)  ·  [Reconciliation](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/frontier270.py)  ·  [Verification and trust](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/VERIFICATION.md)

---

## 2   Ten open strings through 47 bits

**Encoding.** An abstraction costs `00` followed by its body. An application costs `01` followed by the operator and operand. A zero-based de Bruijn variable i costs i + 1 ones followed by zero. Every input below is closed. Labels at 46 bits use the specialist numbering. At 47 bits they use the original rankings rows.

| Case | Binary lambda calculus | Weak head |
|---|---|---|
| 44-A | 01000110100001100110000111000000111100111010 | λ |
| 45-C | 010001101000011001011000000001111100111101010 | λ |
| 46-1 | 0001000110100001100110000111000000111100111010 | λ |
| 46-13 | 0100011010000001011100011001011100111000111010 | λ |
| 46-24 | 0100011010000110000001010111100011001111010110 | λ |
| 46-27 | 0100011010000110000001111001110010111101000110 | λ |
| 46-32 | 0100011010000110011000000101111001111000110110 | Open |
| 47-42 | 00010001101000011001011000000001111100111101010 | λ |
| 47-345 | 01000110100001011000000111100000011110011011010 | Open |
| 47-547 | 01000110100001100110010110000000011100111101010 | λ |

### The two smallest exceptions

    44-A   (λd.d d) (λx.x (x (λy.x (λz.λw.y (z w)))))
    45-C   (λd.d d) (λx.x (x (λy.λz.λw.x (y w)) x))

Both expose a lambda after exactly 16 head contractions. The first leads to an [extinction question on words](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/185-ternary-extinction.md). The second can expose [at least five unused binders](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/187-delayed-composition.md). Neither observation decides whether reduction under the binders eventually finishes.

**Two copies.** For closed t, write pad(t) = λw.t with w unused. Contractions occur only in t. Thus padding preserves full normalizability, forces immediate weak-head success and adds two bits to any score. Cases 46-1 and 47-42 are precisely the padded copies of 44-A and 45-C. Across the whole census the numbers of direct copies entering lengths 46 to 50 are 1, 1, 5, 3 and 888. Removing these 898 links leaves 4,357 strings, possibly still related by other reductions.

**Three conditional bounds.** If [46-32](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/224-relay.md) reaches weak head it needs at least 323,076,126 contractions. For [47-345](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/253b-cost.md) the cost exceeds 2⁴⁰⁹⁶. If [47-547](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/255-copy.md) normalizes, its answer contains at least 2¹⁴²¹ variable occurrences. The first two bounds concern time. Only the third concerns an output.

---

## 3   Champions at exact input lengths

Let N(t) count the bits in the full β-normal form of t, without η contraction or sharing. Confluence makes N well-defined wherever a normal form exists. BBλ(n) is the largest such score for a closed input of exactly n bits. We follow the [Busy Beaver Wiki convention](https://wiki.bbchallenge.org/wiki/Lambda_Calculus#Champions). A **classified leader** is a maximum over the sources already known to normalize. Every row below is a lower bound for the unrestricted problem.

| Bits | Open | Leader | Status | Binary lambda calculus |
|---:|---:|---|---|---|
| 44 | 1 | Four copies of L | Prior | 01000101011010101000010110000001110011101010 |
| 45 | 1 | Padded mxdys | Prior | 000100011010000110000101100000011100111010110 |
| 46 | 5 | Nested square P | New | 0100011010000101100001011000000111001110101010 |
| 47 | 3 | 50_ft_lock W | Prior | 01000101101010000001011001101100000011100111010 |
| 48 | 888 | Row 404, R | New | 010001011010100000010101110000001110011101010110 |
| 49 | 489 | Gustavo Melo M | Prior | 0100011010000110011000000101101100000011100111010 |
| 50 | 3,868 | Padded R | New (pad) | 00010001011010100000010101110000001110011101010110 |

**New** marks leaders found in the Lambweh archive search. **New (pad)** uses the 48-bit discovery with one unused outer binder. **Prior** marks earlier benchmarks.

### One new program changes two rows

    D = λf z.f (f z)       X = λx y.x D y x       R = (λu.u u u) X

At 48 bits R replaces pad(P). At 50 bits pad(R) replaces the triple square T. Another 48-bit discovery, row 798, also beats pad(P). With Z denoting that program, we prove the following order. Application associates to the left throughout.

$$
N(P)+2 < N(Z) < N(Z)+2 < N(T) < N(R) < N(R)+2 < N(W) < N(M).
$$

The 47-bit program is eligible for an **at most** 48-bit budget. The 49-bit program similarly wins at most 50 bits among classified sources. In the exact-length contest a single unused binder moves a program forward by two positions. It cannot move it by one.

**Attribution.** The 44- and 45-bit witnesses, W and M are prior benchmarks. The investigation recovered P, T, Z and R while re-examining the archive. We compare these particular terms, with no claim of historical priority. The [earlier rankings](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/207-archive.md) illustrate why positive classifications must be updated before selecting a leader. In particular W and M were recorded as unknown in an earlier snapshot despite being known examples.

**Row numbers.** The identifiers 404 and 798 count data rows of the [48-bit rankings list](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/results/rankings/remaining48.csv). Their 50-bit copies are rows 459 and 848. The BLC strings are stable identifiers across snapshots.

> [Original 43-bit analysis](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/score43.md)  ·  [Square comparison](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/203-square-lean.md)  ·  [Earlier 50-bit ranking](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/263-ranking.md)  ·  [Revised ranking](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/269-literals.md)

---

## 4   How much of the ranking is proved?

The unqualified maximum is still open at every length in Section 3. There is, however, an exact result for a large restricted class. Call a term **literal** if some complete subtree is a Church numeral of index at least two. The occurrence may be erased during execution. A program that constructs the same numeral at runtime need not qualify.

**Theorem 1 (relative to the census).** All 88,431,315 literal programs through 50 bits have a full-normalization verdict. At each length from 44 to 50 the listed leader is the unique maximizer in the literal class. At 48 and 50 these are R and pad(R).

### Counting and checking coverage

The numeral of index j costs 5j + 6 bits. No such numeral has another forbidden numeral as a proper subtree. Write a(n,d) for the number of avoiding terms with n bits and d enclosing binders. It vanishes for n below two. For n at most 50, set S = {16, 21, 26, 31, 36, 41, 46}. Then

$$
a(n,d)=[n\leq d+1]+a(n-2,d+1)+\sum_{i=2}^{n-4}a(i,d)a(n-2-i,d)-[n\in S].
$$

The first three contributions are a variable, abstraction and application. The last removes the unique prohibited root of that length, available at every depth. Omitting the subtraction counts unrestricted syntax. Subtract the avoiding count at depth zero and sum over lengths. Independently parse every remaining holdout and find no forbidden subtree. This proves coverage given the earlier verdicts.

### From normalization to a maximum

The [44 to 46 audit](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/197-audit.md), [47 to 49 audit](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/207-archive.md), [49-bit additions](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/211-runtime49.md) and [50-bit reconstruction](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/259-archive.md) bound classified outputs. They preserve original strings even when several share a reduced goal. At 50 bits the first screen leaves 1,483 candidates. [Bounds on that shortlist](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/261-bounds.md) and [75 later normalizers](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/263-ranking.md) leave T alone in first place before the final round.

The [final round](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/results/archive50/hits269.csv) adds exactly two positives at 48 bits, Z and R. It adds their padded copies and four others at 50. Section 16 bounds the latter four below T. The inequalities in Section 3 therefore suffice to replace both leaders. Earlier proofs exclude the remaining classified competitors. Each leader itself contains a literal two. This proves the restricted claim under the linked archives and comparison arguments.

> [Last 39 decisions](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/269-literals.md)  ·  [Enumeration and proof replay](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/round269.py)  ·  [Earlier 47-bit restricted theorem](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/204-archive47.md)

---

## 5   A calculus of repeated operators

Write Cₐ for the positive Church numeral with index a. Square brackets in a superscript denote iteration of a function, with zero iterations the identity. Define the block of length j on a lambda A by

$$
C_a=\lambda f z.f^{[a]}z,\qquad [A]_j=\lambda z.A^{[j]}z.
$$

All term identities below mean β-convertibility, or directed reduction when indicated. Calculating a normal term up to conversion suffices by confluence. A length-one block is β-equal to its base because the base exposes a lambda. No η rule is needed.

**Lemma 2.** Numerals on numerals exponentiate. Numerals on blocks multiply lengths.

$$
C_a C_b =_\beta C_{b^a},\qquad C_a[A]_j =_\beta [A]_{aj}.
$$

In the first case each application of the second numeral replaces a power of a fresh function by its b-fold composition. In the second, each call adds exactly j applications of the same generator to a nested chain. Reduce under the remaining binders to obtain the displayed forms.

### A repeated block can determine its own multiplicity

Put D = C₂, L x = x D x and S x = x L x. Suppose A takes Cₙ to the numeral of index u(n). In L applied to an A-block, the first occurrence of the block acts on D to compute a number. The second occurrence supplies the generator whose length that number multiplies. Hence

$$
L[A]_j=[A]_j D[A]_j =_\beta C_{u^{[j]}(2)}[A]_j =_\beta [A]_{j\,u^{[j]}(2)} .
$$

Since L Cₙ gives Cₙ D Cₙ, its numerical action is f below. S Cₙ iterates L exactly n times from Cₙ, giving r. Applying the lemma to each yields two index maps g and h.

$$
f(n)=n^{2^n},\qquad r(n)=f^{[n]}(n),\qquad
g(j)=j f^{[j]}(2),\qquad h(j)=j r^{[j]}(2).
$$

**Readout.** On a variable-headed normal body of length b, L makes two unshifted copies and adds two applications and D. The new length is 2b + 20. For S it is 2b + 30. Start at the two-bit variable and add the outer binder at the end. Thus

$$
N([L]_j)=22\cdot 2^j-18,\qquad N([S]_j)=32\cdot 2^j-28.
$$

> Lean sources for [numerals](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/formal/square/Numerals.lean), [blocks](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/formal/square/Blocks.lean), [the shared update](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/formal/square/Programs.lean) and [tree readout](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/formal/square/Trees.lean).

---

## 6   Four copies, two squares and a third copy

For compactness set K(s) = g iterated s times from 16. The left spine L L gives an L-block of length 16, because L D gives C₁₆. Appending another L to a block of length j spends one iteration forming L L. The remaining j − 1 calls update its length by g. Thus a spine of m copies of L has index

$$
k_2=16,\qquad k_{m+1}=K(k_m-1),\qquad K(s)=g^{[s]}(16).
$$

Four copies give the 44-bit leader. Five give Q, the earlier 48-bit benchmark. Their scores follow by substituting k₄ and k₅ into the L formula in Section 5.

### The 46-bit nested square P

    P = (λu.u u) S             T = (λu.u u u) S

The first square reduces to S S, hence to S L S and then L L L S. Three Ls make a block of length k₃. Apply this block to S and use the h update on a single copy of S. Consequently

$$
e=h^{[k_3]}(1),\qquad P=_\beta [S]_e,\qquad N(P)=32\cdot 2^e-28 .
$$

The [Lean comparison](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/formal/square/Comparison.lean#L61-L113) proves that even a million iterations of x ↦ 2ˣ starting at N(Q) fall short of N(P). It also proves the victory over the padded four-copy program at 46 bits. These are inequalities between particular closed programs.

### The former 50-bit leader T

The extra u changes what gets iterated. The block [L]ⱼ on L gives an L-block of length K(j − 1). Thus S on [L]ⱼ applies that last block to the original [L]ⱼ, iterating g from j. Call the resulting index p(j). Since S L is the three-copy spine, iterating S from L a total of a times gives an L-block of length p iterated a − 1 times from k₃. It follows that

$$
p(j)=g^{[K(j-1)]}(j),\quad d(a)=h^{[p^{[a-1]}(k_3)]}(a),\quad S[S]_a=_\beta [S]_{d(a)} .
$$

In particular d(1) = e. Now T reduces to S S S, so its score is

$$
N(T)=32\cdot 2^{d^{[e]}(1)}-28.
$$

All these calculations use positive finite indices. The tree recurrence in Section 5 proves normalization even when writing out the tree is infeasible.

> [Four-copy ranking](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/192-score44.md)  ·  [Discovery of P](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/202-nested-square.md)  ·  [Triple square derivation](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/258-scoreboard.md#exact-score)

---

## 7   Row 404 and the four-period table

Write R for the exact 48-bit input below and define a sequence of operators. The index zero is the numeral D. The first three positive indices are A, B and C.

$$
R=(\lambda u.u\,u\,u)\,X,\qquad X=\lambda x y.x\,D\,y\,x,\qquad x_0=D,\qquad x_{i+1}=X x_i .
$$

Let V₀(a) be the numeral of even index a ≥ 2. At j > 0 let Vⱼ(a) be the block of a copies of xⱼ, where a is 1 or even and at least 4. We call a the length parameter. It is distinct from the bit count.

**Theorem 3.** For every i ≥ 1 and every admissible value, xᵢ Vⱼ(a) reduces to Vₜ(b), where b is even and at least max(4, a², 2a). The index t is given by the following table. Congruences have modulus four.

| Operator i | Input condition | Result index t |
|---|---|---|
| 1 | j ≡ 3 / otherwise | j − 1 / 0 |
| i ≡ 1, i > 1 | any | 0 |
| i ≡ 2 | j = 0 / j ≡ 1 / otherwise | i − 1 / 0 / j − 1 |
| i ≡ 3 | any | i − 1 |
| i ≡ 0 | j even / j odd | i − 1 / 0 |

**Proof order.** Induct on the maximum k of i and j. First handle row k on all j < k. Then handle column k in order i = 1 through k. Each output index is strictly below the maximum. This lets a large input act as a function without assuming the very result we are trying to prove.

**Even orbits.** Read the table as transitions on indices. After any even number of at least four applications of a fixed row s, the final index is as follows.

| Row s modulo four | Start at even j | Start at odd j |
|---|---:|---:|
| 1, including the first row | 0 | 0 |
| 2 | 0 | s − 1 |
| 3 | s − 1 | s − 1 |
| 0 | 0 | s − 1 |

Row one takes at most two steps to zero. A row congruent to two descends to an index congruent to one, then goes to zero and alternates between zero and s − 1. This takes at most four steps to enter the cycle. Row three is constant. A row divisible by four switches parity at every step. The proof on the next page uses these observations only for entries already established.

---

## 8   Proof of the table and the output

Put y = Vⱼ(a). The defining equation is xᵢ y = (xᵢ₋₁ D) y xᵢ₋₁. Two cases exhaust the possible leading value.

**A numerical lead.** At i = 1 the lead is D D, the numeral four. At i ≡ 2 the earlier row on D also gives a numeral, of even index m ≥ 4. In either case we must iterate y exactly m times on xᵢ₋₁. For j = 0 the result length is 2 raised to aᵐ in the first case and aᵐ otherwise. For j > 0 use row j for am calls starting at index i − 1. This starts at zero for i = 1, otherwise at an odd index congruent to one. The orbit table gives the claimed entries. The first call uses the earlier pair (j, i − 1) and each subsequent input lies below k. Repeated doubling gives at least 2 raised to am, which suffices for the bound.

**A block lead.** In the other three classes, i ≥ 3 and the earlier row on D gives an xᵢ₋₂ block of even length m ≥ 4. Evaluate

$$
x_i y =_\beta (x_{i-2}^{[m]} y)\,x_{i-1}.
$$

The first orbit uses a smaller row on j. Its length b already satisfies the bound. A numeral gives a block of length b on xᵢ₋₁. A block instead invokes its generator b times on xᵢ₋₁, giving length at least 2ᵇ. For i ≡ 3 the first orbit gives zero. For i ≡ 0 it gives zero on even j and index i − 3 on odd j. In the latter case the second orbit gives zero. For i ≡ 1 above one it gives i − 3, whose orbit on even i − 1 also gives zero. All second orbits here involve only indices below i. All lengths stay even. This completes the induction.

### The source creates index 65,537

$$
A y=y^{[4]}D,\quad B y=y^{[q]} A,\quad C y=(A^{[r]}y)B,\quad q=65536,\quad r=2^q.
$$

Indeed A acts on a numeral t by v(t) = 2 raised to t⁴. So A D has index q, B D is an A-block of length r and C D is a B-block of length p = v iterated r times from two. Now

$$
X X X =_\beta A X X =_\beta x_4 X =_\beta (B^{[p]}X)\,C,\qquad B X=x_{q+1}.
$$

The second B gives q applications of row 65,537 to A, hence a numeral. Every further pair of B calls preserves numerals. As p is even the final result is a C-block of some finite length n. The next page computes its full size.

**Generalization.** Replacing D by any positive even Church numeral with index c changes the starting iteration count to c raised to c. This is a multiple of four. The [even-seed proof](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/264-binary.md#the-whole-family-of-even-seeds) shows that the table still closes and that the resulting block normalizes on a fresh variable.

---

## 9   The exact score and its lower bound

A **neutral** normal term has a variable at its head. If its size is w, A produces four copies of it around D, with four applications and no new enclosing binder. Its size becomes 4w + 24 and it stays neutral. A and B themselves normalize to sizes 34 and 4q + 36. Applying C performs r of the A updates and appends the closed normal B. Thus

$$
c(w)=4^r(w+8)+4q+30,\qquad N(R)=2+c^{[n]}(2).
$$

Here n is the index of the numeral obtained from B iterated p times on X in Section 8. This specifies n by finite recursion. The same induction proves normalization under the final binder. Solving the affine recurrence gives

$$
N(R)=10\cdot4^{rn}+(4q+38)\frac{4^{rn}-1}{4^r-1}-6,\qquad N(\mathrm{pad}(R))=N(R)+2 .
$$

### Two hierarchy levels from four operator indices

Define G₀(t) = t² and Gᵢ₊₁(t) by t applications of Gᵢ starting at two. Group rows 4i + 1 through 4i + 4 into Aᵢ, Bᵢ, Cᵢ, Lᵢ in that order. Write aᵢ(t) for the numerical action of Aᵢ on an even t. We prove aᵢ(t) ≥ G₂ᵢ(t). At zero this follows from v. The table gives even lengths m, u, s ≥ 4, depending on i, with

$$
B_i y=y^{[m]} A_i,\qquad C_i y=(A_i^{[u]}y)B_i,\qquad A_{i+1}y=(C_i^{[s]}y)L_i .
$$

**First level.** Two Bᵢ calls on the numeral t apply Aᵢ to itself m tᵐ times in succession, starting at Aᵢ. The first result is numerical by the table. At least t calls remain. By induction the result is at least G₂ᵢ₊₁(t).

**Second level.** Cᵢ on t gives a Bᵢ-block Y of length b ≥ t. On Y the next Cᵢ call has length at least that of Aᵢ Y. Following first calls down through Cᵢ₋₁ and Aᵢ₋₁ reaches A₀ Y. Each step back retains a valid lower bound. Subsequent rows increase length. A numeral on an atom yields a block of the same length, and a block of length b on an atom performs b calls that at least double length. But A₀ Y gives 4b calls of Bᵢ on D. The 2b pairs already reach G₂ᵢ₊₂(t). Two Cᵢ calls suffice, proving the induction step.

Row 65,537 is A₁₆₃₈₄. Its first call on A is numerical, and its second therefore reaches at least **G₃₂₇₆₈(2)**. Later steps only increase length. This lower bound concerns one output, with no assertion of a sharp hierarchy level.

> [Full period-four proof](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/264-binary.md)  ·  [Lower and upper estimates](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/264b-melo.md)  ·  [Size checks on smaller parameters](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/growth264.py)

---

## 10   How large can row 404 be?

The lower bound explains why R wins two rows. An upper bound explains why it loses to a shorter program. Set d = 65,537. Every required application of the table has operator and input indices at most d. We can bound the arithmetic for computing their lengths in the same order used to prove Theorem 3.

**Lemma 4.** For any common bound y ≥ d, suppose each earlier table entry maps an admissible length at most y to at most Gₗ(y), with the same l ≥ 1 for every entry. Then the next entry fits within Gₗ₊₃(y).

An elementary product or power fits within G₁(y) = 2 raised to 2ʸ. For a loop of at most y earlier calls, monotonicity and growth at least by squaring give

$$
G_l^{[y]}(y)\leq G_{l+1}^{[2]}(y)\leq G_{l+2}(y).
$$

For the first inequality, the second application on the right permits at least 2y iterations from two. The first y reach y. For the second, y − 2 iterations from two already pass y. Each stage can reuse the new bound.

The calculation needs a lookup of the leading value, a product or power, possibly an extra exponentiation, and at most two successive loops. Count six stages to allow a spare. They fit in the next level because y − 6 squarings starting at two suffice to pass y. This proves the lemma.

There are d(d + 1) pairs. The last two loops on B and on the score recurrence, including computing their parameters, fit within ten additional levels by the same estimate. In particular a score update on a common bound y is at most 4ʸ(y + 8) + 4y + 30, below G₁(y). Thus

$$
G_{32768}(2)\leq N(R)\leq G_{20\,000\,000\,000}(65537).
$$

### Did we have to guess the table?

The [discovery program](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/synthesize264.py) builds 600 entries from the application equation in proof order. It tries residue periods 1 through 8 with separate boundaries at i = 1 and j = 0. In each cell it intersects the possible answers 0, i − 1 and j − 1. The first fit is four. The proof of Theorem 3 checks the pattern for all indices, independently of fitting.

The [finite comparison](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/264c-discovery.md) also checks the equation on residue representatives. A dependency chain decrements an input at most fourteen times. It keeps 0 to 16 concrete and tests larger i and j in separate ranges, 97–100 and 177–180. Even after all decrements these ranges cannot overlap one another or a small value.

---

## 11   The two odd-length benchmarks

The 47-bit program W of 50_ft_lock and the 49-bit program M of Gustavo Melo share a mechanism. One input chooses the index of the operator that processes the next input. The [Lean development](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/Church/Melo.lean#L463-L490) establishes both closed outputs. We give the arithmetic here to make the comparison reproducible.

For r equal to 1 or 2 define the following family locally. Iteration applies y to g repeatedly. D is still Church two.

$$
T_r=\lambda g y.(y^{[r]}g)D,\quad U=T_r T_r,\quad Y_i=T_r^{[i]}D .
$$

Write G for the rows of Section 9 and B for the faster rows obtained by squaring the iteration count. For either family,

$$
F_{r,0}(x)=x^2,\quad F_{r,i+1}(x)=F_{r,i}^{[x^r]}(2),\quad G_i=F_{1,i},\quad B_i=F_{2,i}.
$$

**Two calls.** Yᵢ applied to the numeral for x gives the numeral of index Fᵣ,ᵢ(x). The base is squaring. For the step, applying x as an iterator r times to a generator gives a block of length xʳ. In particular the first U call produces Y at index i = xʳ. The second call gives Yᵢ iterated r times on Tᵣ and then applied to D.

For i positive, unfolding Yᵢ once gives Yᵢ Tᵣ = Yᵢ₊ᵣ₋₁ D. For r = 1 this leaves Yᵢ D D. For r = 2 the inner call gives Yᵢ₊₁ D, then the outer Yᵢ adds a fifth call of Bᵢ after the four in Bᵢ₊₁(2). Applying the final numeral to D raises two to its index. The two-call updates are therefore

$$
a(x)=2^{G_x(2)},\qquad b(x)=2^{B_{x^2}^{[5]}(2)} .
$$

**The sources.** With r = 2, W = (λu.u u u) T₂ contracts to T₂ T₂ T₂ = (T₂ U)D, giving four U calls from D. For r = 1 define V x = x(x T₁). Melo's source (λu.u u) V contracts to V V, then to (T₁ U)((T₁ U)D). The inner expression yields a(2) after two U calls. The outer one makes a(2) further calls, an even count.

$$
N(W)=5 b(b(2))+6,\qquad N(M)=5 a^{[a(2)/2]}(2)+6.
$$

These scores follow from the exact bit cost 5n + 6 of Cₙ. The two-call laws also prove that both sources normalize, by finite iteration.

> [Church Growth derivation](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/385-melo.md)  ·  [Pairing and comparison](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/206-benchmark49.md)  ·  [Lean answer predicate](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/Church/Beta.lean#L300-L304)

---

## 12   Why the shorter benchmark still wins

Let E(x) = 2ˣ and let J(x) iterate E exactly x times starting at x. Using the nomenclature of Sections 6 and 11, we will prove two separations.

$$
J(N(T))<G_{32768}(2)\leq N(R),\qquad J(N(R))<N(W)<N(M).
$$

**Comparing rows.** On integers at least two both families increase strictly in index and input and dominate squaring. Also Gᵢ ≤ Bᵢ ≤ G₂ᵢ. For the upper inequality induct on i. The row two levels above G₂ᵢ iterates G₂ᵢ from two as many times as G₂ᵢ₊₁ iterated x − 1 times from two. This count is at least x², first at x = 2 and then by squaring at each increment.

**The triple square.** For x ≥ 2, f(x) ≤ B₁(x) since x·2ˣ ≤ 2 raised to x². Hence g and r are bounded by B₂. In the case of r, x steps from two first reach x and x further steps cover the iteration. For g one extra squaring pays for multiplication. The same reasoning gives h ≤ B₃. Also h(1) ≤ B₃(2).

For j ≥ 16 put v = K(j − 1). Then j ≤ v ≤ B₃(j), and p(j) ≤ B₃(v) since 2v calls of B₂ from two cover the start j and v updates by g. For a ≥ k₃ put z equal to p iterated a − 1 times from k₃. The bound p ≤ B₃ iterated twice gives a ≤ z ≤ B₄(a), using 3a ≤ a². Thus d(a) ≤ B₄(z) ≤ B₄ applied twice to a.

Starting at e = d(1), the remaining updates and the bit count cost fewer than 2e calls of B₄. We have e + 2 < B₅(2), since B₄(2) exceeds k₃ + 2 and a second B₄ call covers all k₃ uses of h and the encoding. Therefore

$$
N(T)<B_4^{[2e]}(e)<B_5(e+2)<B_5^{[2]}(2)<B_6(2)\leq G_{12}(2).
$$

G₃ dominates J above four, since two G₂ calls suffice. So G₁₃(2) already exceeds J(N(T)). Conversely t = b(2) exceeds 2⁶⁴. Both the upper index in Section 10 and 65,537 are below t − 2. Hence N(R) ≤ Gₜ(2), since Gₜ₋₁(2) exceeds t. Indeed Gₜ(2) makes a second call of Gₜ₋₁ on a value above t. The first call of B at index t² from two therefore bounds N(R). A second such call already dominates J at that value, since B at index t² dominates G₃. The formula for b(t) contains five such calls before the final exponentiation. This proves J(N(R)) < N(W).

Finally b(x) ≤ a(2x² + 2) < a(a(x)), since two extra G levels cover five calls from two. Here G at index x, evaluated at two, is at least (x + 2)² by induction on x. Hence a(x) exceeds both 2x² + 2 and 5x + 6. Thus N(W) < a iterated five times from two, whereas a(2)/2 exceeds six. This gives the last strict inequality. [Full inequalities and cutoff](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/206-benchmark49.md#the-two-tower-gaps).

---

## 13   Row 798 returns to numbers every third call

This second 48-bit program, Z, also beats the previous 48-bit leader. It achieves this by cycling through a numeral, a block and a block built from that block. Here J and H are local names. Write powers of a lambda for composition blocks and bracketed powers for iteration on a particular argument.

    010001101000010110000001110011101000010111010110
    Z = (λx.x x) F       F x = x D J(x)       J(x) y = x y x

**Theorem 5.** Three calls of F on any numeral of index n ≥ 2 return a numeral. The third index is given by the finite recurrences below.

Fix n and suppress its subscript. Put U = J(Cₙ) and m = 2ⁿ. Then U y iterates y exactly n times from Cₙ. On a numeral of index t this raises n to the power tⁿ. Set

$$
r(t)=n^{t^n},\qquad A(t)=r^{[m]}(t),\qquad k=A(2).
$$

The first result P = F Cₙ is the m-fold U-block. Since P D gives Cₖ, the second result Q = F P is the k-fold block of J(P). We need to know how P behaves on blocks of its own kind. The first U sends a b-fold P-block to mnb applications of r from n. The other m − 1 calls are then numerical. Consequently

$$
P(P^b)=C_{E(b)},\qquad E(b)=r^{[mnb+m-1]}(n).
$$

Whenever P y is a numeral of index s, J(P)y gives the s-fold P-block. The first such update on a numeral t uses A(t), and every subsequent one uses E. Thus

$$
Q^{[j]}C_t=P^{q(t,j)},\qquad q(t,j)=E^{[kj-1]}(A(t)).
$$

Put v = q(n,n). Then U Q gives the v-fold P-block. A second U gives a numeral after mnv applications of r from n. As J(Q) on Cₜ gives the q(t,1)-fold P-block applied to Q, its numerical action is

$$
z(t)=r^{[mnv+m q(t,1)-2]}(n).
$$

Finally F Q is the q(2,1)-fold P-block on J(Q). The first U iterates z exactly n times from n. Subsequent U calls use r. This proves the cycle.

$$
F^{[3]} C_n=C_{H(n)},\qquad H(n)=r^{[m q(2,1)-1]}(z^{[n]}(n)).
$$

---

## 14   Scoring row 798

Restore parameter subscripts on the functions in Section 13. Define B(n) by J(F) Cₙ = F Cₙ F = Pₙ F = C(B(n)). The first Uₙ applies F exactly n times from Cₙ. Set b = H iterated ⌊n/3⌋ times from n. By the cycle the result is C(b), P(b) or Q(b) according to n modulo three. Here P(b) and Q(b) are the blocks with b as their new parameter.

**Reading the remainder.** Each entry below still has mₙ − 1 copies of Uₙ to spend. If the result is P(b), the next Uₙ iterates P(b) exactly n times from Cₙ. Starting at Q(b) costs one more Uₙ because Q(b) iterated n times gives a block of P(b), of length q with parameter b and arguments n,n. In particular all three branches give B(n) ≥ b.

$$
n\equiv0:\quad B(n)=r_n^{[m_n-1]}(b)
$$

$$
n\equiv1:\quad B(n)=r_n^{[m_n-2]}(r_b^{[m_b n]}(n))
$$

$$
n\equiv2:\quad B(n)=r_n^{[m_n-3]}(r_b^{[m_b n q_b(n,n)]}(n))
$$

Now V = J(D) sends x to x(x D). Therefore F F gives four V calls on J(F). The first gives the numeral of index B(B(2)). The other three use the numerical map w below. This gives an exact answer.

$$
w(t)=2^{t^2},\qquad N(Z)=5w^{[3]}(B(B(2)))+6 .
$$

**Lower comparison.** Two applications of rₙ dominate the f of Section 5 because rₙ(t) ≥ 2 raised to t². In Eₙ(a) there are at least 8a + 3 calls. The first a reach a, the next 2a cover the Section 5 function r(a), and a spare squaring pays for the multiplier in g(a). Hence qₙ(2,1) exceeds h(n), using k > n + 3, and H(n) exceeds h(n). Also q₂(2,2) exceeds 3(k₃ + 4), using k > 32 and fifteen g steps from at least 16. Thus B(B(2)) exceeds four h updates on e, proving the lower comparison in Section 3.

**Upper comparison.** The [iteration budget](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/267-cycle.md#between-the-square-and-the-triple-square) gives H(n) ≤ h iterated 100n times from n. To see the scale of that estimate, use a common bound x on all parameters. One call of rₙ costs two f updates at most. A loop of at most 4x⁴ + 4 calls costs four Section 5 r updates, since the first three raise the bound above 8x⁴ + 8. Thus A and E each cost at most five such updates. The q loop can use 5x² more r updates once its parameters are bounded by x, covered by two h calls. Twenty h calls cover q including initialization, and fifty cover z. Section 6 gives d(n) more than 1,000n such steps. B(2) is below e/2 and the work outside each H loop fits within fifty h steps. Starting from d(1) = e therefore leaves room for the H loop in B(B(2)), the final calls of w, encoding and padding within e calls of d. Hence N(Z) + 2 < N(T).

---

## 15   Earlier leaders and close comparisons

### The 45-bit leader and the cost of shifting an index

The 45-bit leader is pad((λx.x x) F), where F x = x T(x) and T(x) y = y D x. This is the [43-bit program of mxdys](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/score43.md) under a fresh binder. In this paragraph write t [a,b]ⱼ for t with j trailing pairs of operands a,b. Put H₀ = 1 and Hᵢ₊₁ = 2 raised to Hᵢ.

One expansion gives F F = F [D,F]₄. Indeed F T(x) reduces to x [D,x]₄ via D D. On a numeral n, F gives the pusher P = λz.z [D,Cₙ]ₙ. Applying F to P gives P applied four times to Cₙ, then n − 1 more pairs. Each pair sends an index t to n raised to 2ᵗ. Define

$$
b_n(t)=n^{2^t},\qquad v(n)=b_n^{[5n-1]}(n),\qquad u(t)=v^{[t/2]}(2).
$$

The first pair F D F becomes a seven-D spine. The next D gives the numeral H₈, followed by F D F D F. Two applications of u leave a block of F of length m = u(u(H₈)). A neutral body duplicates at every step. One copy passes under another binder, shifting 2ⁱ free occurrences at step i. Hence b₀ = 2 and bᵢ₊₁ = 2bᵢ + 26 + 2ⁱ. The extra outer binder gives the 45-bit score

$$
(m+56)2^{m-1}-22.
$$

### Two other discoveries in the archive

**46-bit candidate 34.** Put Δ x = x x. Then (λx.x Δ x)L gives Δ iterated four times on L, by L Δ L = Δ D Δ L. The first call gives an L-block of length 16. A further diagonal maps length K(s) to K(s + K(s)), by applying the block to itself. Thus for t = 16 + K(16) and v = t + K(t) its [exact score](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/202-nested-square.md#another-46-bit-program-beats-the-same-two-entries) is 22 times two to the power K(v), minus 18. It beats Q but falls short of P.

**47-bit row 139.** The [four-copy tree](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/205-archive48.md#row-139-at-47-bits) duplicates λx.x(λy.x(y D)y). Its readout step takes a neutral z to (z D D)(λy.(z D D)(y D)y)(z D)z. The size therefore changes by bᵢ₊₁ = 4bᵢ + 124 + 4ⁱ. The linked reduction computes the number of rounds and places this historical challenger below P. Its larger branching factor alone is insufficient to predict the winner.

For the iteration count let U(x) y = x(y D)y, B x = x U(x), Y = U(U(B)). The source reduces to B(Y D)Y. Write j(t) for the numerical action of Y, and v = j(2). Directly U(Cₛ) has numerical action pₛ below. In Y on t, B receives the numeral s and hence supplies s calls of U(Cₛ).

$$
p_s(t)=t^{2^{st}},\qquad j(t)=t^{p_s^{[s]}(2^t)},\qquad s=2^{2^t}.
$$

By the block law, Then B(Y D)Y iterates U(Cᵥ) exactly v times on Y. A Y-block of length k goes to one of length k times the v-th power of j iterated k times from two. Starting at k = 1 gives the depth w after v updates. Solving the body recurrence yields

$$
N=2+2\cdot 4^w+124(4^w-1)/3+w4^{w-1}.
$$

---

## 16   Four further normalizers at 50 bits

Two of the six new positives at 50 bits are padded copies of R and Z. Here are the other four. Names are local. Write K(t) for an unused binder around t. All row numbers refer to the [unfiltered 50-bit list](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/results/rankings/remaining50.csv).

**1851.** With F x y = x D y y, the input (λx.x K(x) x) F becomes F F F. Put Aⱼ = F iterated j times from F. Then A₁ D reduces to a four-D spine and each increment adds two Ds, giving numeral H₂ⱼ₊₂. Now F F F = D D F F F = A₄ F = A with index H₈. Opening the last lambda gives y iterated on itself, with iteration count H at index 2H₈. Its score is

$$
4H_{2H_8}+4.
$$

**3203.** Duplicating X x = K(x D (x x) x) gives K(Cₘ X) with m = 2²⁵⁶, since X D reduces to K(Cₘ). On a fresh variable the first body is z D (z z) z. Each further body is the previous b applied to b and K(b). The number of free occurrences triples from four, and those under the extra binder shift by one. Starting at 36 bits, adding six fixed bits per update and restoring three binders gives

$$
39\cdot3^{m-1}+4(m-1)3^{m-2}+3.
$$

Both [explicit scores](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/265-constants.md#two-exact-sizes) lie below P, since k₃ already exceeds 2H₈ + 2.

**3609.** Let T(t) z = z z t and F x = x K(T(x)) D. Then F F reduces to four calls of F on D. On a numeral Cₙ the first call gives T(Cₙ). The second gives Cₙ Cₙ T(Cₙ) D. Applying T(Cₙ) to Cₘ yields the numeral of index n raised to mᵐ. Hence the [two successive numerical loops](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/266-blocks.md#3609-four-calls-two-arithmetic-updates) give

$$
g(n)=(m\mapsto n^{m^m})^{[n^n]}(2),\qquad N=5g(g(2))+6 .
$$

**3657.** Put W(x) y = y x and duplicate F x = x D W(W(x)). The [finite prefix](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/268-pushers.md#3657-a-decreasing-list-despite-exponentiation) leaves A = W(D) followed by eight W(A) operands and H₅ copies of A. To see where H₅ enters, put Q = W(A). F A pushes four Qs. Expanding F(F A) in F F gives a spine starting D Q Q Q Q. The first three Qs after D produce a five-D spine, namely the numeral H₅, so the fourth Q pushes H₅ copies of A. The remaining finite prefix consumes the nested wrappers. A pusher W(t) puts t after the next operand. A leading numeral repeats the pushed operand that many times. Each grouped step removes a pusher and adds only lower-rank entries, or combines two numerals. Rank counts, highest first, descend lexicographically. There are eight rank-two removals and two nested loops below them. The [bounded-loop estimate](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/260-search.md#depth-three) puts this answer below the triple square, as it does the two loops of 3609.

---

## 17   Which assertions does Lean check?

The links below point to source declarations in pinned revisions. A proof about a named pair of programs establishes a lower bound independently of a census. Establishing a maximum also requires excluding every rival.

### Coverage through 45 bits

**44 bits.** [All44.lean, lines 192–206](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/formal/census/All44.lean#L192-L206) contains `Scan.correct` and `Scan.only_exception`. The classifier covers closed terms through 44 bits except 44-A. [FortyFour.lean](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/formal/census/FortyFour.lean#L7-L22) checks its encoding and weak-head cost. [Frontier.lean](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/formal/census/Frontier.lean#L6-L32) checks the three original 45-bit exceptions, including 45-C.

**45 bits.** [Eight.lean](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/formal/census/Eight.lean#L62-L118) proves soundness and the partition with four exceptions across both widths. The subsequent proofs exclude [45-B by an infinite lambda prefix](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/formal/census/InfinitePrefix.lean#L230-L251) and [45-A by a reachable family of arguments](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/formal/census/Reachable.lean#L294-L298). The extension lemmas [soundBoth, through45 and exact45](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/formal/census/Reachable.lean#L330-L354) take the earlier classifier results as parameters. Specialize them to `Scan.Next.Eight.classify`. The residual exceptions are 44-A and 45-C.

Coverage includes `native_decide` checks, trusting Lean's compiler, runtime and linked code. The external counting recurrence supplies the population totals. See the [trust statement and census replay](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/VERIFICATION.md#replaying-the-proofs) and the [45-A and 45-B replay](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/formal/census/replay-reachable.sh).

### Scores of individual programs

**43 to 45.** [Church Growth's Shorter.lean](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/Church/Shorter.lean#L245-L288) compares arithmetic recurrences. Its [scope statement](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/461-shorter.md#checks-and-boundaries-of-the-proof) separates these comparisons from the handwritten derivations. The [four-copy reduction](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/formal/square/Programs.lean#L64-L74) and [normal tree size](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/formal/square/Trees.lean#L62) also have Lean proofs.

**46.** [Square.comparison and Square.million](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/formal/square/Comparison.lean#L61-L77) cover the encodings, exact results and tower gap over the old five-copy Q. [Square.padded and Square.same_length](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/formal/square/Comparison.lean#L79-L113) address the old padded witnesses. [Replay the square proof](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/formal/square/replay.sh).

**47 and 49.** [Church.Beta.Melo.review](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/Church/Melo.lean#L463-L490) proves the exact inputs and answers for W and M. [HasAnswer](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/Church/Beta.lean#L300-L304) includes a directed reduction and numerical score. The comparison between W and M here uses Section 12.

**48 and 50.** There is no Lean theorem for R, its padded copy, Z or T in these revisions. Their proofs and the ranking of all classified sources are mathematical arguments supported by finite checks. The Lean result about Q concerns a different 48-bit program.

---

## 18   Reproducing the results

The paper uses the [Lambweh snapshot](https://github.com/rain-1/lambweh/tree/affc7f4501040e7ef0ce2a55dedd9036c4e59d79) following [round 269](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/269-literals.md) and [Church Growth at 71aad07](https://github.com/rain-1/church-growth/tree/71aad073bea231318a762cd1f49e459f40803ba1). Paths and links are fixed to those revisions so that later discoveries can change a leaderboard without changing the claims studied here. Programs are joined by binary strings. Row identifiers alone are local to each list.

### Short replay

Run from the Lambweh repository root with Python 3.11 or later. These default commands read the archived data and check the new tables without overwriting them.

    python3 -B frontier270.py
    python3 -B round269.py
    python3 -B synthesize264.py
    python3 -B growth264.py

[frontier270.py](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/frontier270.py) reconciles the smaller holdouts, 49-bit transfers and last 48- and 50-bit panels. It checks lengths, closure, padding and agreement with the [open ledger](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/results/paper270/holdouts.csv) and [size ledger](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/results/paper270/sizes.csv). The earlier normalizer totals enter as archived counts.

[round269.py](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/round269.py) checks the 39 decisions against the entering frontiers. The programs for [row 404](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/binary264.py), [its growth calculation](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/growth264.py), [period discovery](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/synthesize264.py) and [the other 48-bit normalizer](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/cycle267.py) check finite equations and controls. The 31 negative decisions include [addition on indices](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/265-constants.md), [four recursive classes](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/265b-classes.md), [operand counts](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/266-blocks.md) and [pusher returns](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/268-pushers.md).

### Reconstructing the earlier comparison

    REBUILD=1 ./replay263.sh ../church-growth

This longer check uses the pinned companion checkout, reconstructs the 50-bit shortlist from saved streams and compares the ledgers. It reuses the original enumeration. The [44 to 46 audit](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/197-audit.md), [47 to 49 replay](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/207-archive.md#replay) and [49-bit certificate instructions](https://github.com/rain-1/lambweh/blob/affc7f4501040e7ef0ce2a55dedd9036c4e59d79/reports/211-runtime49.md#replay) document the earlier stages. The Lean builds have separate dependencies and replay commands in Section 17.

### What remains open

No open input through 50 bits contains a literal Church numeral of index two or greater. That result says nothing about a numeral made during reduction. The next test is whether the block tables can be inferred after a short β prefix constructs the seed. A single such input could change a leader. For an exact BBλ value it would suffice to prove that every remaining input either lacks a full normal form or cannot exceed the current score.
