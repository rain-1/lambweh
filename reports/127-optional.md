# Let a call finish without evaluating its argument

*Lambweh note 127 · Six divergence proofs with erasure at 46 bits*

[Analysis and checker](../optional_returns.py) · [Ledger with the exact terms](../results/optional/proofs.json) · [Input numbering](../results/arguments/remaining46.csv)

**Claim.** Row 31 diverges at weak head. Rows 23, 39, 46, 48 and 49 reach weak head but have no full β-normal form. We use weak-head call by name and full β-normalization under lambdas, without η. All six terms contain an unused binder.

The old [return tables](121-returns.md) could prove nontermination of an eager evaluation. That was sufficient for nonerasing programs by the λI theorem. Here the most important step is to let evaluation go on **even after** an argument appears to have no possible result.

## Why an empty set is ambiguous

Let $\Delta=\lambda x.xx$, $\Omega=\Delta\Delta$ and $I=\lambda x.x$. Both $I\Omega$ and $(\lambda x.I)\Omega$ contain the same impossible call. The second program terminates. A table which simply stops when the operand has an empty result set would reject both.

Introduce a special argument mark $\bot$. It can be stored, passed, duplicated and discarded. There is no rule allowing it to return a value when forced. In the example we must analyze both $I\langle\bot\rangle$ and $(\lambda x.I)\langle\bot\rangle$. Only the second can return.

There is a subtle question here. If an operand has *some* possible results, but this particular instance diverges, why don't we have to include $\bot$ as well? Because with no finite observation to meet, **any available tag can stand in for the operand**. Below we prove this with a finite observation budget. The choice reduces the number of combinations considerably.

## The exact evaluator the proof refers to

Lambda lifting gives closed constants with arities, bodies over application and formal parameters, and captured variables as initial operands. Expanding constants and contracting the capture redexes recovers the source. In the alternative hoisting compiler captures can be expressions. Both preserve β-convertibility, hence existence of weak head and of a normal form. All six proofs used ordinary lifting.

Think of a concrete *suspension* as an expression with its environment. Evaluate a suspension as follows.

* A constant returns its empty closure. A formal forces its stored suspension. A fresh variable is a rigid neutral $N$.
* To evaluate an application, evaluate the operator and pass the unevaluated operand suspension. A partial closure stores it. A saturated closure evaluates the body with all the supplied suspensions.
* For full normalization, when the operator is neutral, evaluate and quote the operand before reporting a neutral result. To quote a partial closure, apply it to a fresh neutral and quote the result. Quoting a neutral succeeds. The root needs a result and a successful quotation.
* For a weak-head question on a closed program there is no quotation or reachable neutral. A result suffices.

If a normal form exists the full evaluator has a finite derivation. Indeed this is normal order with environments. Once an operator reaches a variable head, any remaining applications keep that head and all operands must normalize. Quoting a closure opens the next binder. Neither step inspects an operand that might later be erased. This also explains why evaluating neutral arguments immediately is safe here. A neutral in an unforced suspension is never inspected. For weak head this is the usual head reduction argument.

## The finite test

A value tag is a neutral or a constructor with supplied arity and its argument tags truncated to fixed depth. The special mark is distinct from every constructor. Keep the two finite tables of note 121. $D(a)$ lists decompositions of tag $a$ retaining the full tags of its immediate children, and $R(a,b)$ bounds possible returns on argument tag $b$.

Write $E(t)$ for the set of possible values in the current abstract environment. A constant constructs its tag, recording its decomposition. A formal returns its assigned tag unless that is $\bot$, in which case it returns the empty set. Define

$$
 A(S)=\begin{cases}
 S & S\ne\varnothing,\\
 \{\bot\}&S=\varnothing.
 \end{cases}
 \qquad
 E(tu)=\bigcup_{a\in E(t),\,b\in A(E(u))}R(a,b).
$$

Only **operand** position gets the fallback. The operator must return. For every decomposition in $D(a)$ append $b$ and include the constructed partial tag or all results of the saturated body in $R(a,b)$. No result is required for $R(\bot,b)$. For neutral results and quotation require

$$
 N\in R(N,N),\qquad R(N,b)\supseteq
 \bigcup_{v\in R(b,N)} R(N,v) \quad (b\ne N).
$$

In this notation $R(N,b)$ checks quotation of an already represented value. A construction must have its decomposition recorded. Every consulted row must exist. The checker requires empty root results for a weak-head proof, or empty $R(N,v)$ for every root result $v$ for a full proof.

## Why one choice suffices even for repeated demands

Give a concrete finite evaluation, application or quotation a cost of one per inference node. Count the whole derivation tree. Concrete evaluation is deterministic, identifying fresh variables up to renaming.

A tag **covers a suspension to budget $n$** if either there is no return within that budget, or the return costs $h\le n$ and the tag represents the resulting value to budget $n-h$. A tag represents a neutral exactly when it is $N$. It represents a closure to budget $r$ if it has a recorded decomposition with the correct constructor and captured arguments covered to budget $r$. The mark $\bot$ represents no returned value. These definitions are well founded because returning costs at least one node. Coverage persists at smaller budgets.

With the tables fixed after verification, use the following three simultaneous claims.

1. Evaluating syntax in an environment covered to budget $n$, if the concrete return costs $h\le n$, then $E$ contains a tag representing it to $n-h$.
2. Applying a value represented to $n$ with an operand covered to $n$, if the application returns at cost $h\le n$, its row contains a tag representing that result to $n-h$.
3. If a value represented to $n$ can be quoted at cost at most $n$, its quotation row contains $N$.

Induct on $n$. Constant and formal evaluation follow directly from the definitions. For an application, first spend the evaluation node and the cost of the operator. Let $r<n$ be the remaining budget. If the operand suspension returns within $r$, the first induction claim at $r$ gives a covering tag in $E(u)$. Otherwise **every** tag covers it to $r$, including the fallback if necessary. Thus $A(E(u))$ always contains a suitable choice. Apply claim 2 at $r$. The same choice supports every subsequent use of the suspension, since no subderivation can spend more than the remaining budget.

In claim 2 take the witnessing decomposition. Storing one more argument gives exactly the required construction. Saturation spends the application node and uses claim 1 on the body. A neutral operator demands an operand evaluation and quotation. Coverage gives the operand value tag after spending the evaluation cost and claim 3 supplies the quotation row. In claim 3 a neutral is immediate. Otherwise spend the quotation node, use claim 2 for application to the new neutral, then claim 3 again at the reduced budget. The displayed row inclusions give the conclusion. These arguments also cover a zero budget, where there are no completed inferences.

A hypothetical finite root derivation supplies its own budget. The empty-result checks therefore contradict any such derivation. This argument needs neither strong normalization nor a bound on how many times a variable will be read.

## Search and measurements

The fallback is nonmonotone as a function of sets. The search first propagates ordinary additions until the queue drains. Then it introduces the skip mark for still-empty operand slots and resumes propagation. Old results are retained even if the operand later acquires a value. That can weaken the search. An independent pass recomputes the implications with the final sets and the exact fallback rule. The pass establishes sufficiency without assuming a least fixed point.

| Row | Question proved divergent | Depth | Constructor tags | Call rows | Rows with skipped operand | Empty rows |
|---|---|---:|---:|---:|---:|---:|
| 23 | Full | 1 | 21 | 273 | 17 | 192 |
| 31 | Weak head | 2 | 133 | 1,166 | 62 | 470 |
| 39 | Full | 3 | 83 | 625 | 35 | 222 |
| 46 | Full | 2 | 43 | 157 | 16 | 51 |
| 48 | Full | 2 | 36 | 121 | 9 | 37 |
| 49 | Full | 2 | 38 | 117 | 9 | 32 |

The largest proof is for `0100011010000100011010011000000001111100110110`. Its lifted equations are $F(x)=D(x(B(x)))$, $D(y)=yy$, $B(x)(y)(z)(a)=x(a z)$. The ignored $y$ is precisely the danger. The empty head result for $D(F)$ settles both questions.

Run `python3 optional_returns.py` to regenerate and check the bounds. Run `python3 -m unittest test_optional_returns` for the fault injection, erasure examples, comparison with the closed lookup on application-rooted inputs through 22 bits, and [the composition family](128-boxes.md). A cutoff, a possible return or a failed check licenses no divergence conclusion. Counts describe the certificates found, without a minimality assertion. These are mathematical proofs with Python checks, without proof-assistant verification. Calculations ran on the authorized backup after goblin timed out.
