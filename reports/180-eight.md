# Eight proofs bring the two 45-bit frontiers together

*Lambweh note 180 · [Classifier](../formal/census/Eight.lean) · [Decisions](../results/formal/45/eight/ledger.csv) · [Three exceptions](../results/formal/45/eight/remaining.csv) · [Replay](../formal/census/README.md#checking-the-eight)*

**Lean now checks all eight outstanding exploratory answers at 45 bits.** Two programs have a full β-normal form. Six have none. Three programs still have unknown full behavior in both arms. With the [independent count](179-verifying-45.md) of 2,933,097,201 closed 45-bit terms this gives **2,933,097,198 answers**. The count is arithmetic outside the coverage theorem.

## Which questions are left?

Use ordinary finite β-reduction, including under lambdas, with no η rule. A full normal form contains no redex anywhere. We ask whether at least one such reduction exists. A weak-head answer counts call-by-name contractions to the first outer lambda. The three exceptions are precisely

| Old row | BLC | Weak-head cost |
|---|---|---:|
| 1 | `010001100110100001100000011110000101110101110` | 26 |
| 3 | `010001101000010110000001111001111000111000110` | 217 |
| 9 | `010001101000011001011000000001111100111101010` | 16 |

[The clocks](../formal/census/Frontier.lean) were checked previously. The [44-bit mystery](73-holdout44.md) is a fourth exception if counting **through** 45 bits. No claim about maximum normal-form size follows. This work also leaves the separate weak-head search on known full divergers outside its scope.

## What was transferred?

Row numbers are one-based in [the saved 11](../results/formal/45/frontier.csv). Each literal tree is compared by kernel reduction with the parse of its full bitstring. Original notes retain their earlier numbering.

| Row | Full verdict | Proof |
|---|---|---|
| 2 | Diverges | Depth-six return sets replace the infinite fan construction for this verdict. |
| 4 | Diverges | A bottom label is preserved by genuine head steps, even with erasure. |
| 5 | Normalizes | 64,974 word obligations checked in dependency order. |
| 6 | Normalizes | 9,475 obligations in the opposite composition order. |
| 7 | Diverges | A two-index interval is closed under forwarding. |
| 8 | Diverges | The last letter of a composition regenerates a call below a binder. |
| 10 | Diverges | Treat all pending calls at the first eager cycle as having no return. |
| 11 | Diverges | Depth-three return sets exclude a result from self-application. |

[Note 181](181-five-branches.md) gives the common theorem for 2, 10 and 11. [Note 182](182-checked-cuts.md) describes the positive proofs. Here are the other three arguments. Write $D=\lambda x.xx$, $K t=\lambda z.t$ with fresh $z$, and $F x=x(Hx)$. All three sources are $D F$ with different $H$.

### Row 4. A provisional bottom cannot get stuck

`010001101000011000010111001110011100011000110` has $H x y=x(x(x(K y)))(K y)$. [Bottom.lean](../formal/census/Bottom.lean) formalizes the head part of [note 100](100-call-table.md). Give terms labels. A positive label names a value shape $F$, $H x$ or $K x$ with a specified label for the captured term. Zero means no return. A labeled application can have any listed result for its two labels. An application with operator label zero may always receive zero. No such rule applies to an argument with label zero.

For every listed call the checker reconstructs a labeling of the contracted body with the very same result. For $H$ on argument $y$ it checks the label of $K y$, three successive applications of $x$ starting there, then the last application to $K y$. For $F$ it checks $y(H y)$. For $K x$ it checks that the result label is the label of $x$. The captured terms are closed under lifting and substitution by induction on the labeling, justifying these literal contractions.

Induction on a labeling gives a dichotomy. A term either has positive label and can fire every allowed application, or it can make a head step preserving its label. For an application, step in the operator if possible, otherwise use its firing property. A zero label therefore always admits another head step. Finite head cost would strictly decrease forever. The checked table labels $F F$ zero. The initial $D F$ contraction gives weak-head divergence and hence full divergence. The 1,220 closures and 3,079 calls exclude the initial $D$ and its application. The Python search may provisionally return zero at a cycle. Only the local equations and the zero root are used in Lean.

### Row 7. A larger index can still cost less

`010001101000011000011100101011100011000001010` has $H x y=x(x(K y)\,Q\,y)$ with $Q=\lambda x y.y$. Set $U_0=F$, $U_{i+1}=H U_i$, $d_0=1$, $d_{i+1}=2d_i+1$. [Interval.lean](../formal/census/Interval.lean) proves the [whole region](115-forwarding.md) $U_i(K^k U_j)$ for $i<j$ and $k<d_i$ diverges at weak head. The base forwards with one operand. Each successor uses two copies of the old forwarding action and consumes one operand with $K$. Two further operands give $2d_i+1$. The formal proof separately establishes forwarding with a nonempty stack, exact cancellation of $d_i$ wrappers, and the even/odd test on $Q$ and the identity from note 115. In particular $U_j Q z\to^*z$.

After a strict head step, compatible reductions and projecting to an operator cannot increase remaining head cost. At $i=0$ the next pair is $(j,j+1)$ with exponent zero. At $i=h+1$, put $d=d_h$. For $k+1<d$ expose $(h,j,k+1)$. For $k+1=d$ cancel and use the $Q$ test to get $(h,j,k)$. For $k>d$ cancel both extra operands and expose $(h,j,k-d-1)$. At $k=d$ the inner expression instead exposes $U_j(K^d U_j)$. Expanding and forwarding gives $(j-1,j,d+1)$. Here $d+1<2d+1\le d_{j-1}$. Every branch stays inside the region with strictly smaller putative cost. The source reaches $(0,1,0)$. This is a kernel proof with no finite oracle.

### Row 8. An argument survives a change of context

`010001101000011000011100111000000111001111010` has $H x y=x(x(b y))$ with $b u v=\lambda a.v(u a)$. [Letter.lean](../formal/census/Letter.lean) checks the $k=1$ instance of [note 126](126-last-letter.md). Write $P=H F$, $Q=H P$, $C(x,y)=\lambda a.x(y a)$, $W(x)=C(H(b x),x)$ and $T(x)=H(W(x))$. Define

$$
 \mathrm{box}(v,g)=C(C(b(C(g,v)),b v),b v).
$$

The useful local lemma is that $\mathrm{box}(v,g)\,a$ reduces to a term containing $v(g z)$ for some $z$, lifting $v,g$ under one binder. Indeed two $b v$ actions give $C(C(a,v),v)$. The final action wraps this in a composition with $C(g,v)$. Open its binder, expand the lifted compositions, and select the inner application. This works for every $a$.

Call $Q$ a last letter of itself and preserve that property in $C(u,v)$ whenever $v$ has it. Thus $v z$ can expose $Q z$. Direct β steps give $P x\to^*W(x)\,T(x)$ and $W(b v)\,a\to^*\mathrm{box}(v,a)$. Consequently $Q v$ can expose $\mathrm{box}(v,T(b v))$ applied to an argument. For a last-letter $v$ the lemma gives $Q(T(b v)\,z)$, then $Q(Y)$ where $Y=\mathrm{box}(v,\mathrm{box}(v,b z))$. Repeating the exposure for $Q(Y)$ makes $Y$ act on an argument. Apply the lemma to $Y$ and use the last letter of $v$ again. We obtain $Q(\mathrm{box}(v,b z)\,a')$. Its argument reduces to $C(u,C(b z,v))$ for some $u$, which still ends in $Q$. The old and new arguments can differ arbitrarily on the left.

For entry, $D F$ reaches $P Q$. Descend into $T(Q)$ in its expansion. Inside, the inner $W(Q)$ makes a composition ending in $Q$ and the outer $W(Q)$ feeds it to $Q$. Each return includes a genuine contraction. The proof lifts these contractions through arbitrary containing terms. All binders in the source are used, so the λI theorem rules out a full normal form. Lifting under each fresh binder is explicit in the Lean argument.

## Exactly what is trusted

[Scan.Next.Eight.sound](../formal/census/Eight.lean) proves the implication from any returned answer to the corresponding closed source and correct full verdict, with ordinary Lean axioms. The classifier tests the relevant evidence before returning a table-based answer. The source comparisons, finite partition and two individual inductions also use ordinary kernel checking.

`Eight.all` and `Eight.exact45` prove the exact exception sets through and at 45. They inherit 69 native decisions and use six new ones, one per table-based verdict. These finite computations trust Lean's compiler, runtime and linked code. [Axiom output](../results/formal/45/eight/axioms.txt) · [Negative controls](../formal/census/ControlsEight.lean). The 11-case stage is unchanged and remains reproducible. The new stage reuses its proved theorem. It does not enumerate billions of programs again.

Run `bash formal/census/replay8.sh "$RUN/work"` from the repository root after the [45-bit join](../formal/census/README.md#checking-the-eight). All new proof searches and Lean checks ran on kbld.uk.
