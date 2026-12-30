# Discovering the period of the 48-bit leader

*Lambweh note 264c · [Prover](../synthesize264.py) · [Normalization theorem](264-binary.md) · [Quantitative comparison](264b-melo.md)*

**Given the application equation, the search recovers the entire period-four table without being supplied its entries or period.** It also recognizes the resulting family directly from BLC. The choice of block representation and the even-length argument are mathematical inputs.

    D = C_c         X x y = x D y x         c positive and even
    (λu.u u u) X

Use full β reduction without η. Write $x_0=D$, $x_i=X x_{i-1}$. A value at index zero is an even Church numeral. A value at index j above zero is either $x_j$ itself or a positive composition block of $x_j$ of even length at least four. We seek the index of the result of applying $x_i$ to such a value, for $i>0$.

## Generating a training table

The equation $x_i y=(x_{i-1} D)y\,x_{i-1}$ gives the following algorithm. Let $O(r,s)$ be the index after an even number of at least four calls of row r starting at index s. Compute four calls and check that two more give the same answer. This is sufficient by determinism. The positive block lengths multiplying these iteration counts preserve their parity and lower bound.

* For $i=1$, the initial $D D$ is a numeral. Otherwise look up the result index $k$ of $x_{i-1}D$.
* If numerical, the action is iteration of y on $x_{i-1}$. A numeral y yields index $i-1$. Otherwise the answer is $O(j,i-1)$.
* For $k>0$, set $u=O(k,j)$. If $u=0$ the last application gives index $i-1$. Otherwise it gives $O(u,i-1)$.

Compute all pairs with maximum index at most 24, in the proof order of [note 264](264-binary.md#404-four-rules-plus-one-exception). A reference to a missing entry or an orbit check failure aborts the derivation. This produces 600 entries.

## Inferring the rule

Try periods p from one to eight. Separate the boundaries $i=1$ and $j=0$. Group all other rows and columns by residue modulo p. In each cell intersect the candidate expressions $0,i-1,j-1$ that fit each generated example. Every cell must have data. Periods 1, 2 and 3 fail. The first compatible period is four. Writing i and j for the respective **predecessors**, we obtain

~~~text
               j=0       positive j mod 4
                          0   1   2   3
  i=1           0         0   0   0   j
  i mod 4 = 0   i         i   0   i   0
            1   0         0   0   0   0
            2   i         j   0   j   j
            3   i         i   i   i   i
~~~

## Why the finite comparison extends to every index

Substitute this candidate back into the generating equation, including the orbit tests. Each intermediate index is zero or one of the inputs reduced by a bounded integer. In fact there is one possible initial predecessor, a table call, and at most two orbit calculations of six calls each. A single call adds at most one decrement. Thus **fourteen** is a safe budget for any dependency chain. Branching decisions use only residues and tests for zero or one.

Retain all small inputs through 16. For larger i use one representative of each residue in $17+20p,\ldots,16+21p$. For larger j use $17+40p,\ldots,16+41p$. An input originally above 16 stays above one after all possible decrements, so all control decisions agree with its representative. For p equal to four, the two high ranges remain disjoint from one another and the small inputs even after fourteen decrements. Equality at representatives therefore requires identical offsets of the same high input, or equality of concrete small values. Either equality holds throughout the represented class. This covers the two-step orbit assertions as well as equality of the final indices.

**Correction to the original replay.** The first version started the high i range at 17, so a decrement could give 16 and collide with a small representative. Both high ranges now have explicit clearance checks. The corrected test gives the same table. The handwritten induction in note 264 is independent of this finite comparison.

The check also verifies strict decrease of the maximum at each table output. This follows directly from the three candidate forms and nonnegativity. The order of [note 264](264-binary.md) justifies the recursive uses of the table, and its length induction supplies the numerical hypotheses. Together these prove the discovered rule and full normalization for every positive even seed. The code checks the finite obligations. The reduction from infinitely many comparisons and the length induction are handwritten.

Run `python3 -B synthesize264.py`. The recognizer looks for the three equal operators after at most eight head contractions. It checks seeds one through twelve as controls and finds row 404 in the earlier 48-bit open panel. Odd seeds, an exhausted budget and alternative term shapes give no conclusion. The search makes no claim to infer an appropriate representation for arbitrary lambda terms.
