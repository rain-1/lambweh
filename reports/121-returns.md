# What could a finite application possibly return?

*Lambweh note 121 · A calculus of return sets*

[Search and checker](../return_bounds.py) · [Ledger](../results/returns/proofs.json) · [One enormous positive answer](122-swap.md) · [Discovering the extra lemmas](123-wrappers.md)

Three of the remaining 45-bit programs and 24 at 46 bits have no full β-normal form by the same finite analysis. The search produces a collection of implications about **all finite completions** of calls. Sometimes the inferred upper bound on the possible results of a call is the empty set. We can then use that fact as a lemma in another call.

All numbers in notes 121–123 refer to one-based data rows of the **input** frontiers at [45](../results/arguments/remaining45.csv) and [46 bits](../results/arguments/remaining46.csv). The question is full β-normalization under lambdas, without η. A weak-head return ends at the first exposed lambda, so it leaves this question open.

## A short proof that explains the method

Rows 1 and 2 have sources $(\lambda x.xxx)F$.

    010001011010100001100000011001100111001111010
    010001011010100001100000011001100111100111010

    F x     = x (H x)
    H x y z = z (z (y (x z)))       row 1
    H x y z = z (z (x (y z)))       row 2

Write $h(x)=H x$ and $T(x,y)=H x y$. Consider eager evaluation of closed expressions built from $F$, $h$, $T$ and application. Count a partial closure as a value, without yet going under its remaining binders. The only possible values have forms $F,h(x),T(x,y)$.

**Lemma 1.** Every completed application returns a $T$. Induct on the finite evaluation derivation. A call to $h$ produces $T$ directly. A call to $F$ or $T$ returns the result of a strictly smaller application derivation.

**Lemma 2.** An application of two $T$ values cannot complete. Otherwise take a smallest completion. Calling the first one with $z$ equal to the second requires $z(z\,u)$ for some $u$. Its inner call returns a $T$ by lemma 1. Now the outer call is a smaller completion of the forbidden kind.

Set $U=h(F), V=h(U)$ and $P=T(F,V)$. We have $F F\to^*P$. In row 1 the body of $P F$ contains $F(V(F F))$, hence $F L$ for $L=T(U,P)$. Calling $L$ on $h(L)$ requires $P(U(h(L)))$. This is forbidden because $U(h(L))$ is a $T$.

In row 2 the body of $P F$ contains $F(F A)$ with $A=V F=T(U,F)$. If $F A$ completes, its two outer applications of $h(A)$ return a value $R=T(A,T(A,w))$ for some $w$. Now $F R$ requires $A(T(A,w)(h(R)))$. Its argument must return a $T$, giving the same contradiction.

These are nonerasing λI programs. In this fragment the existence of a normal form implies strong normalization, as proved in [note 34](34-nonerasing.md). Therefore the missing eager completions prove full divergence. Both original programs reach weak head. With erasure an unused operand might defeat the entire argument.

## Generating the lemmas

The program compiles lambda blocks to closed constants with a fixed arity, a body over application, constants and formal indices, and captures supplied first. A second compiler, `hoist`, abstracts one binder at a time. In the recursively compiled body it moves each maximal expression independent of that binder to a capture argument. It shares identical captures and leaves bare constants in place. For example $\lambda z.z(x(x y))$ becomes $C(x(x y))$ with $C t z=z t$. Expansion of either compiler's fresh constants and contraction of the capture redexes recovers the source, by structural induction. A λI input still uses every binder, including every new capture. Thus both compilations preserve normalizability and the right to appeal to the λI theorem.

A value is either a neutral $N$ or a partial constant $(f,v_1,\dots,v_j)$ with $j$ less than the arity. Fresh rigid variables have value $N$. Truncate values to depth $d$. At depth zero retain only $f$ and $j$, using a wildcard for every child. At higher depth include each child's tag at depth $d-1$. The neutral stays distinct. This gives a finite alphabet even when concrete trees grow without bound.

The unknowns are sets.

* $D(a)$ records possible decompositions of tag $a$. Each entry gives the constant and the **full depth-$d$ tags** of all supplied values. The tuple keeps their correlation.
* $R(a,b)$ records possible results of applying $a$ to $b$. An empty row is an auxiliary nonreturn lemma. Many rows refer back to one another.

Start both maps empty. Reading a formal uses its environment tag. Building a constant or partial value adds its decomposition to $D$ and yields its truncated tag. Evaluate an application by first finding operator tags, then operand tags, and taking the union of the corresponding $R$ rows. A demanded row subscribes to all existing and future decompositions of its operator. Appending the operand either builds another partial value or evaluates the saturated body under the resulting tuple. Each resulting tag is inserted in the row.

In ordinary mode $R(N,N)$ contains $N$. For another operand $v$, applying $N$ to $v$ requires quotation of $v$. Open it on $N$ and quote every possible result, adding $N$ if any such quotation can succeed. In symbols include all $R(N,w)$ with $w\in R(v,N)$. Require a quotation of the final result too. This is the finite-set version of the [exact table](100-call-table.md).

### A stronger demand on partial applications

In strict mode, before returning a newly built partial application, run its body on the supplied arguments and fresh neutrals in all remaining positions. Release the partial value only if a result is possible. Its body can get stuck even when the caller never supplies those arguments. In this mode a neutral application can simply return $N$. A bare constant is also admitted without prechecking it. These relaxations can lose a proof but preserve every genuine finite evaluation.

Why is the extra demand legitimate? Work with the expanded λI program and suppose it is strongly normalizing. Induct lexicographically on maximum remaining β-length and syntax size. Application children have smaller size and no greater remaining length. Once they are evaluated, a saturated call performs actual contractions. A partial application also contracts at least one binder, then its remaining body, opened on fresh variables, is a subterm up to renaming. So this new demand has smaller measure too. The partial value itself may still be returned unchanged. Ordinary quotation uses the same argument as [note 100](100-call-table.md), opening a lambda to inspect its smaller body. Thus each strategy admits a finite derivation whenever the input normalizes.

### How the checker rejects a return

The search propagates additions by a queue. When it drains, `verify` checks all implications directly without replaying the queue schedule. Each constructed value needs a recorded decomposition. Each demanded application needs a row. Each row must include every output required by every recorded decomposition. Empty root quotation is mandatory. Missing entries cause a check failure.

Induct on a hypothetical finite evaluation derivation to see that its results lie in the recorded sets. For each demand use the recorded decomposition of the concrete operator, with the induction hypotheses on the earlier calls. For strict partial calls the finite body test supplies the necessary nonempty premise. Constructors record exactly the tuple needed for later calls. This proves inclusion even in the presence of recursive dependencies. A root return is therefore impossible. The checker needs closure under the implications, so it need not trust minimality of the computed sets.

## How large were the proofs?

| 45-bit row | Compiler | Mode | Depth | Constructor tags | Application rows | Empty rows |
|---|---|---|---:|---:|---:|---:|
| 1 | lift | ordinary | 1 | 11 | 65 | 33 |
| 2 | lift | ordinary | 1 | 13 | 70 | 36 |
| 4 | lift | strict | 2 | 34 | 102 | 15 |

Row 4 is `010001100110100000000101111011001111001111010`, or $(\lambda x.x(xx))F$ with $F x y z=x y(x(x z))$. A separate successful proof with hoisting and ordinary quotation used depth four and 238 application rows. The strict check buys a smaller proof here.

At 46 bits rows 9 and 10 take just 13 rows each, while row 36 takes 3,707. These are counts for the selected proofs, without a minimality claim. Row 34 is particularly important for bookkeeping. It now has a full-divergence proof and still has an **unknown weak-head answer**. The [separate head list](../results/returns/head46.csv) keeps it visible.

    python3 return_bounds.py
    python3 -m unittest test_return_bounds

Search uses depths zero through six and a work limit per attempt. A budget exit or a possible return proves nothing. The negative methods require nonerasing input. The positive exact evaluator accepts erasure. The saved files are replay instructions, with the finite bounds regenerated and checked on each replay. No proof assistant was used.
