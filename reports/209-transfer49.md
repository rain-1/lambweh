# Three disguises of one 48-bit program

*Lambweh note 209 · [Proof recipes](../results/runtime49/transfer.csv) · [Search and replay](../runtime_transfer49.py)*

A 48-bit program already proved to normalize by a recursive type shows up in three different 49-bit disguises. Two have exactly the same score. The third adds **two bits** to the score. More broadly, transferring the Church Growth proofs and rerunning the methods gives 511 answers on the nonliteral 49-bit frontier of [note 207](207-archive.md).

We ask for existence of a full β-normal form, without η. The score is its unshared BLC bit length. Weak head means call by name until an outer lambda appears. The two questions matter even on the same small examples.

## The three reductions

Write $I=\lambda x.x$, $\Delta=\lambda x.xx$, $R(t)=\lambda z.z\,t$ with z fresh, and

$$
 A=\lambda x y.y(y(x y)),\qquad B=R(A),\qquad C=R(B).
$$

The reference is [data row 38 of the transfer ledger](../results/archive47/transfers.csv), Church Growth semantic benchmark 1915. In the following table the score difference is relative to that reference. Use ordinary left associativity and expand all abbreviations before encoding.

| BLC | Term | Difference |
|---|---|---:|
| `010001010101101010100001101100000011001100111010` | $(\lambda x.x\,x\,x\,x\,R(x))\,A$ | 0 |
| `0100010101100001101010100001100000011001100111010` | $(\lambda x.x\,\Delta\,x\,x)\,B$ | 0 |
| `0100010101100110001010100001100000011001100111010` | $(\lambda x.x\,(x I)\,x\,x)\,B$ | 0 |
| `0001000101101000011000011011100000011001100111010` | $\lambda u.(\lambda x.x\,x\,R(R(x)))\,A$ | +2 |

The reference contracts to $P=A\,A\,A\,A\,B$. The two middle programs contract to $B\,\Delta\,B\,B$ and $B\,(B I)\,B\,B$. Since $B\,t\to t\,A$, both reduce to $A\,A\,B\,B$. Now

$$
 A\,A\,B\,B\to^* B\,(B\,(A\,B))\,B
 \to^* (A\,B)\,A\,A\,B
 \to^* A\,(A\,(A\,A))\,A\,B.
$$

This last expression is also a reduct of P, by reducing its first three A's. The last program contracts under its unused binder to

$$
 A\,A\,C \to^* C\,(C\,(A\,C))
 \to^* A\,C\,B\,B \to^* B\,(B\,(C\,B))\,B
 \to^* (C\,B)\,A\,A\,B \to^* B\,B\,A\,A\,B \to^* P.
$$

P is closed. Restoring the unused lambda therefore costs exactly two bits and changes no variable index. Confluence proves the three differences without computing the common normal form. The transfer checker finds common reducts independently by bounded search. It rechecks a join certificate for the reference with maximum argument order 32 after four compatible passes.

## What the proof search added

Start with the 2,078 [full questions](../results/rankings/remaining49.csv) and remove the 67 [literal numeral cases](../results/archive47/literal49.csv) of note 207. Here are the marginal gains in this experiment alone. Merge parallel searches by the entire source string.

| Stage | Full divergence | Normalizes |
|---|---:|---:|
| Church Growth proofs on the identical source | 211 | 16 |
| Finite application models on exposed terms | 39 | 0 |
| Optional returns on the source | 37 | 0 |
| Strict or eager returns on a relevant prefix | 135 | 0 |
| Return bounds after short β reductions | 6 | 0 |
| Recursive type after opening and reducing | 0 | 1 |
| More propagation for strict or eager block rules | 55 | 0 |
| Common reducts | 8 | 3 |
| **Total** | **491** | **20** |

This leaves 1,500 of 2,011 without a decision by these methods. Of the 491 divergences, 315 already had a weak-head lambda. The replay proves 65 of the others divergent at weak head. It leaves 111 weak-head questions untouched. A blank head field means this proof supplies no new head information. It never revokes an existing answer.

### Where a return bound pays off

Consider [row 797](../results/rankings/remaining49.csv), counting data rows from one.

    0100010101101010100001100000011100001100111110110
    (λx.x x x x) (λa.a (λb c.b (λd.d (a c))))

It can expose a lambda but has **no full normal form**. A block compiler rewrites it as $L\,F$ with four definitions

$$
 L\,x=x\,x\,x\,x,\quad F\,a=a\,(G\,a),\quad
 G\,a\,b\,c=b\,(D\,(a\,c)),\quad D\,v\,d=d\,v.
$$

In the innermost lambda the compiler captures $a\,c$ as one operand. The outer $b,c$ are left in the same block. Substituting these captures reconstructs the original by β-reduction. The checker verifies the capture identities and usage of every parameter in source and compiled rules.

The [return proof](121-returns.md) truncates closure arguments after depth three and records possible decompositions of each tag and possible returns of every call. In strict mode a partial application must survive opening its missing arguments with fresh neutral variables. This extra condition is sound here because every binder is used. A normalizable λI term is strongly normalizing, including all its subterms, and fresh variables simply rename open parameters. The checker verifies closure of every finite-return rule and exclusion of a successful quotation at the root. Thus a hypothetical normal form, which would give a finite return derivation, is impossible. The proof uses 125 tags and 1,033 call rows, 156 empty. For erasing programs we also use [optional returns](127-optional.md), which permit unused arguments to lack a value entirely.

Is this a genuinely more powerful compiler? We reran four compilers on the **174 first successes of block** in the relevant and larger-budget stages. At each stored depth, budget and mode, lifting also worked on 167, splitting on 118 and hoisting on 69. Three, including row 797, succeeded only with block at these settings. This is a conditional comparison on block successes. It gives no global ordering. Most of the gain comes from trying the return rules on the right programs.

### Why opening and joining work

[The residual finder](../nf_reduce.py) shrinks by β-reductions. At a rigid head, normalization is equivalent to normalization of all operands. Under a lambda it opens the body on a variable. Identifying several such free variables with one rigid atom preserves the existence and tree shape of the normal form. In locally named syntax, each β-step can be matched at the identical position in both directions. Renaming free atoms, even noninjectively, can neither create nor destroy a redex. Use fresh binders to avoid capture. The checker recloses the atom with one lambda when needed.

In addition to the complete source we accept a residual only if there is exactly one outstanding goal. Then its full verdict is equivalent to the original verdict. This equivalence has **no** analogous weak-head consequence. A bridge requires a common closed string reached from each side by these operations and at most eight normal-order steps or parallel developments. The reference side already has a proof, independent of all bridges. For divergence we use previous decisions from 47–48 bits and the earlier stages here. For a positive reference we regenerate a bounded-order proof. Neither equal measurements nor partial evaluation traces suffice.

### Why none of the twenty beats Melo

Put $H_0=1$ and $H_{i+1}=2^{H_i}$. [Note 207](207-archive.md#allowing-recursive-results-while-bounding-the-order-of-arguments) bounds the successful order checks here by $H_{4000}$. The scores are well below [Melo's benchmark](206-benchmark49.md).

* Eleven of the exact-source semantic transfers use the order argument. The twelfth is the [weighted stack](204-archive47.md#a-recursive-type-with-two-negative-edges) with one unused binder, below $H_{10}+2$.
* Of the other four exact-source positives, [the word proof][word] gives less than $H_6$ and [case E][stack] gives exactly 150,994,954 bits. [Wrapper 140][wall] and [wrapper 13][segments] each have a separate upper bound below Melo.
* The three bridges above cost at most two extra bits. The fourth positive extension, `0001000110011010000101100000011100001110011101010`, reduces to $\lambda u.F\,(F\,F)$ with $F=\lambda x.x\,(\lambda a b.a\,(\lambda c.b\,(b\,c)))\,x$. The inner term has a join certificate of order eight after six passes. Restoring the unused lambda again costs two bits.

These are mathematical proofs with executable checks. The unbounded arguments in the earlier reports remain dependencies. The ledger contains sufficient certificates or replay instructions, with no assertion of optimality over unanswered sources.

## Replay

Use [Church Growth at 71aad07][cg] beside this repository, Python 3.11 or later and a C++17 compiler. From the Lambweh root run

~~~sh
python3 -B runtime_transfer49.py ../church-growth --compare > /tmp/transfer.csv
cmp /tmp/transfer.csv results/runtime49/transfer.csv
python3 -B runtime_transfer49.py ../church-growth --discover > /tmp/discovered.csv
cmp /tmp/discovered.csv results/runtime49/transfer.csv
~~~

The first run uses the ledger only to select additional candidates and recipes. It reconstructs the original transfers, validates the selected proofs, recomputes all common-reduct matches and reports compiler overlap. The second runs the full schedule without the saved hints. The block compiler, finite models, relay, cursor and word algorithms come from [the wrapper search][round], [model inference][eager] and [the feedback portfolio][port]. Type synthesis uses [signed recursive equations][types]. In the ledger, labels of the form `join/j/k/c/d` and `meet/j/k/c/d` indicate preliminary developments, compatible passes, context depth and maximum argument order. The `core` field identifies the closed target for extended proofs and the common reduct for bridges.

[cg]: https://github.com/rain-1/church-growth/tree/71aad073bea231318a762cd1f49e459f40803ba1
[word]: https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/404-runtime-hits.md
[stack]: https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/392-latent.md
[wall]: https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/425-wall.md
[segments]: https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/429-separator.md
[round]: https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/426-wrapper.md
[eager]: https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/410-tables.md
[port]: https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/419-portfolio.md
[types]: https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/432-semantic.md
