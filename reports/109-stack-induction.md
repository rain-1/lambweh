# When one stack overtakes another

*Lambweh note 109 · Nine proofs by induction on chains of arguments*

[Search and replay](../stack_induction.py) · [Proof ledger with input bits](../results/stacks/proofs.json) · [Square law for the tenth decision](110-square-stack.md) · [The 44-bit application](111-triple-stack.md)

We applied the idea behind [the infinite binomial tree](107-infinite-fan.md) to the next panel. At a checkpoint the evaluator carries a term that changes at every visit. We need a theorem about what it **does to arguments**. This time even the arguments can be changing members of the same family. The useful invariant in two cases is an inequality between their indices.

All row numbers below count data rows from one in the **input** files [45 bits](../results/fans/remaining45.csv) and [46 bits](../results/branches/remaining46.csv). The 44-bit input is [here](../results/open44.csv). No earlier file changes.

| Bits | Tested | New weak-head divergences | Further full divergences | Weak head still open | Full still open |
|---|---:|---:|---:|---:|---:|
| 44 | 1 | 0 | 0 | 0 | 1 |
| 45 | 32 | 7 | 2 | 7 | [23](../results/stacks/remaining45.csv) |
| 46 | 93 | 1 | 0 | 28 | [92](../results/stacks/remaining46.csv) |

The two additional 45-bit decisions are row 20 here and row 26 in note 110. Both already had weak-head halting proofs.

## Why these certificates prove divergence

Use ordinary call-by-name weak head, stopping at the first exposed lambda. Full normalization asks for existence of a β-normal form everywhere. There is no η rule. Application associates to the left. Write $Kxy=x$, $Qxy=y$, $Ix=x$. Throughout, $U_0=s$ and $U_{i+1}=H U_i$. An arrow may abbreviate several β-contractions. A stack is written nearest operand first.

The compiler replaces each block of consecutive lambdas with a closed combinator whose parameters are first its captured variables in outer-to-inner order, then its actual binders. Apply the combinator to its captures at the old location. Expanding these definitions and contracting the capture applications recovers the source by induction over lambda blocks. This preserves β-convertibility, hence existence of weak head on closed terms and existence of a full normal form. One saturated rule at the head contracts at least one weak-head redex in the expanded combinator program. Instruction counts are **not** source β-costs.

For a weak-head proof we check a finite entry path and then a universal step of the form

$$ F\,U_i\,\vec p \longrightarrow^+ F\,U_{i+1}\,\vec p\,\vec q_i . $$

The fixed prefix $\vec p$ can be empty. Every old operand beyond this prefix stays behind the new stack. There is a crucial restriction. **The very first contraction of every step must be at the head.** After that the search may reduce inside operands, including by previously proved summaries.

Here is why this is safe even if some operands will be erased. Suppose a closed term reaches a lambda in $d$ weak-head β-steps. A compatible β-reduction cannot increase this number. Prove the stronger assertion for one parallel β-step by induction on $d$. A lambda remains a lambda. Otherwise write the term as $(\lambda x.M)N$ with trailing arguments. A parallel step either contracts this redex or leaves it in place. In the first case its result is a parallel reduct of the old head successor, by compatibility of parallel reduction with substitution. In the second case take one head step and obtain just such a parallel reduct. The substitution fact follows by induction on the parallel derivation, renaming binders fresh. The induction bound is respectively $d-1$ or $1+(d-1)$. Ordinary β-steps are included. Thus each checked segment strictly decreases a putative finite cost. Infinitely many such segments are impossible for a weak-head halter.

The search uses free symbols as opaque terms. It proposes seeds from the first head steps and repeated calls, then tries a finite library of induction schemes. For a unary scheme it tries $xx$, $(H x)x$, $(H x)(C x)$ and $x(C x)$ with each available constructor $C$ and simple constant answers from the candidate. A bounded breadth-first search rewrites subexpressions, permitting only the displayed induction instances as shortcuts. It first tries the advancing step, then checks every premise including the base. The other schemes below supply different permissible hypotheses. For example, an equality tested on $i=j$ alone could never license an appeal to the result for $i<j$. The row number is never an input to proof search.

## Row 1 · A comparator built from the second projection

    F x = x x (H x)       H x y = y (y x) y       s = Q
    entry = F Q F

For arbitrary $z,a$, $U_i(Q z)a\to^*a$. At zero use $Q$. At a successor use $Q z t\to t$ twice. Now

$$ U_i U_j \to^* \begin{cases}Q U_j & i\le j,\\ U_j&i>j.\end{cases} $$

Induct on $i+j$. Zero on the left is immediate. Otherwise expand to $U_j(U_j U_{i-1})U_j$. When $i\le j$ the inner pair reduces to $U_{i-1}$, the next pair again to $U_{i-1}$, and the final $U_{i-1}U_j$ gives $Q U_j$. When $i>j$ the inner pair gives $Q U_{i-1}$, so the auxiliary law returns $U_j$. All comparisons used in the induction have smaller sum.

Consequently $F U_i\to^* U_{i+1}$. This would be insufficient on its own. The extra argument in the actual program closes the proof.

$$ F U_i F\to^*U_{i+1}F\to F(F U_i)F\to^* F U_{i+1}F. $$

## Rows 7 through 10 and 32 · Which return must be strengthened?

Rows 7–10 enter at $F(K F)$. Rows 8–10 have $F x=x x(H x)$ and seed $K F$. Each needs $U_i U_i\to^*F$, giving $F U_i\to^+ F U_{i+1}$.

* **7.** Here $F x=x x(K x)(H x)$ and $H x y=y I x$. The first call exposes $F(K(K F))$ with an extra operand. Use seed $K(K F)$. The diagonal returns $K F$ at zero. At a successor, $(H x)(H x)\to (H x)I x\to I I x x\to^*x x$. Thus $F U_i$ advances by returning $K F$ and discarding $K U_i$.
* **8.** Here $H x y=y x K y$. Strengthen the diagonal to $U_i U_j\to^*F$ for $i\le j$. The base is $K F$. At a successor put $x=U_{i-1}, y=U_{j-1}$. Then $(H x)(H y)\to^*x y K x K (H y)\to^* F K x K (H y)\to^* x(H y)\to^*F$. Both appeals decrease the first index, and $F K\to^* K$.
* **9.** Here $H x y=y(B x)$ and $B x z=x(z I)$. Prove $(H x)(B x)\to^*F$ for $x=U_i$. At zero the call to $x$ returns $F$. For the step, $(H(H x))(B(H x))\to^*(H x)(B(H x)I)\to^*(H x)((H x)(I I))\to^*(H x)(B x)$. The diagonal at a successor reaches precisely this lemma.
* **10.** Here $H x y=y(y I(K x))$. The useful law is $(H x)x\to^*F$. At zero $x=K F$. The identity $(H x)I(K z)\to^*x$ turns both the successor case and the successor diagonal into $(H x)x$.
* **32.** Here $F x=x(x(K x)(H x))$, $H x y=y I(K x)$ and $s=F$. From $F F$ the search reaches $F(H F)$ with a suffix. Prove $(H x)(K x)\to^*F$. It reduces to $x(K x)$, with base $F(K F)\to^* F$. At a successor $(H x)(K(H x))\to^*(H x)(K x)$. Writing $y=H x$ gives $F y\to y(y(K y)(H y))\to y(K y)(H y)I(K x)\to^* F(H y)I(K x)$. The two new arguments are harmless behind the next call.

**Transfer to 46 bits.** Row 30 has the entry and $F$ of row 8 but $H x y=y x K x$. The weaker diagonal suffices. $(H x)(H x)\to^* x x K x K x\to^* F K x K x\to^* x x\to^* F$. The same unary search found it on the next panel.

## Row 24 · One exceptional corner

    F x = x (H x)       H x y = y (K y) (K x) I y       s = F
    entry = F F

Set $D(i,j)=U_i(K U_j)$ and $A(i,j)=D(i,j)I$. For $i\le j$ and $j>0$, $A(i,j)\to^* I$. For $i>j$, $A(i,j)\to^*U_j$. **Exclude** $(0,0)$, where the answer reduces to $H I$.

Indeed $A(0,j)\to^*U_j I\to^*I$ for $j>0$, and $A(1,0)\to^* F$ by direct reduction. For $i>0$ expand

$$ A(i,j)\to^* A(j,i-1)(K U_j)I. $$

When $i\le j$, the inner result is $U_{i-1}$, leaving $A(i-1,j)$. When $i>j$ and $i\ge2$ the inner result is $I$, returning $U_j$. This is induction on the sum.

Next $D(i,j)\to^* U_j$ for $i\le j$. At zero expand $F$. At a successor the same calculation without the last $I$ gives $D(i-1,j)$. Finally $U_i U_j\to^* F U_j$ for $i\le j$. For $i>0$ expand to $D(j,j)(K U_{i-1})I U_j$, reduce to $A(j,i-1)U_j$, then to $U_{i-1}U_j$. This proves the last law by induction. Now $F U_i\to U_i U_{i+1}\to^* F U_{i+1}$.

## Row 20 · An endless supply of binders

    F x = x (H x)       H x y z = y (K y) (K x) y       s = F
    entry = F F

The original reaches weak head in four β-steps. Prove $U_i(K U_i)(K U_i)\to^* F$ by head steps. At zero expand $F$ and discard the extra operand twice. At a successor, writing $y=H x$, we have $y(K y)(K y)\to^* y(K x)(K y)\to^*x(K x)(K x)$. Hence $F(H x)z\to^*F(H(H x))$ for each fresh $z$ and $x=U_i$. The checker uses only head steps here.

After $F F\to F(H F)$, **any** finite number of fresh arguments takes us back to a closed term. If the source had a head normal form with $k$ binders, applying $k$ fresh variables would instead give a head rigidly equal to one of them. A closed reduct cannot have that variable free in any descendant. Confluence rules this out. In particular there is no full normal form.

## Replay and limits

Run `python3 stack_induction.py` to search again and compare both frontiers and the ledger. Run `python3 -m unittest test_stack_induction test_lookup` to test the decisions and their propagation to [lookup](../lookup.py). The ledger counts symbolic rewrites including induction shortcuts, with a separate entry distance. A fresh replay reconstructs the proofs. These lengths are search results, with no minimality claim. Budget exhaustion or a failed premise gives no verdict. The schemata and their soundness arguments are human supplied, the instantiations and finite paths are found by Python. The proofs have not been formalized in a proof assistant.
