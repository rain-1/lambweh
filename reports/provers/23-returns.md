# 23 · Return sets and arguments that may be discarded

[Guide](README.md) · [Eager tables](../../return_bounds.py) · [Optional operands](../../optional_returns.py) · [Nonerasing proof](../121-returns.md) · [Lazy proof](../127-optional.md)

**Result.** Compute an upper bound on the answers of every demanded application. A verified empty row means no finite completion of that call under the modeled strategy. The central decision is which completions a real normal form would require. The lazy version can prove weak-head or full divergence even with erasure.

## The lemma we want the table to find

Take $F x=x(H x)$, $H x y z=z(z(y(x z)))$. Write $h(x)=H x$, $T(x,y)=H x y$. In eager evaluation the only values are $F,h,T$. Every completed application returns a $T$. A call to $h$ constructs one immediately and calls to $F,T$ finish via smaller application derivations.

Now suppose applying one $T$ value to another can succeed. Take a smallest such completion. In $z(z\,u)$ the inner call must return a $T$, and $z$ is already a $T$. The outer call is a smaller forbidden completion. Thus **every $T$-on-$T$ row can be empty**.

For the source $(\lambda x.xxx)F$, put $U=h(F),V=h(U),P=T(F,V)$. Then $F F\to^*P$. The body of $P F$ needs $F(V(F F))$, hence $F L$ for $L=T(U,P)$. Calling $L$ on $h(L)$ needs $P(U(h(L)))$, the forbidden pair. All binders are used, so [λI](../34-nonerasing.md) makes failure of eager completion enough to refute full normalization. The source does reach weak head.

## Generate the finite implications

Compile lambda blocks to constants taking captures first, or [hoist](16-calls.md) maximal binder-independent expressions as captures. Use one tag for a neutral $N$. A partial constant tag records its name and number of supplied arguments. At depth zero forget the children. At depth $d>0$ include each child's depth-$(d-1)$ tag. This finite truncation can merge different closures.

* $D(a)$ records possible decompositions of tag $a$. Keep the **tuple** of immediate children at full depth $d$, even when $a$ itself forgets them. Keeping separate sets per field would invent combinations.
* $R(a,b)$ bounds possible results of applying $a$ to $b$. An explicit empty row is different from a missing row.

Start empty. Constructing a value inserts its decomposition. A formal looks up its environment tag. Evaluate an application by joining the demanded rows for operator and operand tags. Subscribe those rows to current and future decompositions of their operators. Append the operand to each tuple. If partial, construct the new tag. If saturated, interpret the body in the extended environment. Propagate every result into the row until the work queue drains.

### Eager mode

For full normalization an applied neutral must quote its argument. Use $N\in R(N,N)$ and, for $b\ne N$,

$$
R(N,b)\supseteq\bigcup_{v\in R(b,N)}R(N,v).
$$

This opens a closure with a fresh neutral and quotes its result. Require successful quotation of the root as well. A stricter variant checks each newly built partial application by evaluating its body with fresh neutrals in every remaining slot before releasing the partial tag. It relaxes neutral application to return $N$ and admits bare constants directly.

Both negative tests require nonerasure. On a strongly normalizing term, induct on maximum remaining β-length and then syntax size. Evaluating children uses smaller syntax, saturation contracts actual redexes, and a new partial application contracts at least one binder before checking a smaller opened body. Thus a normalizable λI input has a finite derivation. Induction on that derivation forces every concrete result into the verified rows. In the example above depth one sufficed, with 33 empty rows among 65.

### Lazy mode

$I\Omega$ and $(\lambda x.I)\Omega$ have the same impossible operand. Only the second returns. Model an argument as an unevaluated suspension. Introduce a mark $\bot$ (`SKIP`) that can be stored, copied or erased but never forced successfully. It differs from $N$ (a real rigid result) and a truncated child (lost information).

For result sets $E$ in the current environment use

$$
A(S)=\begin{cases}S&S\ne\varnothing,\\\{\bot\}&S=\varnothing,\end{cases}
\qquad E(tu)=\bigcup_{a\in E(t),\,b\in A(E(u))}R(a,b).
$$

Only **operand** position gets a fallback. Reading a formal marked $\bot$ yields the empty set. At weak head on closed programs require no root result. For full normalization require no root result with successful quotation. A neutral head is permanent and its operands must be quoted. No unforced suspension is inspected merely because its syntax contains a neutral.

## Why no extra skip is needed in a nonempty set

Count one node per inference of a finite concrete evaluation, application or quotation. A tag covers a suspension through budget $n$ if either it cannot return within $n$, or it returns at cost $h\le n$ and the tag represents the value through $n-h$. A representation of a closure needs a recorded decomposition with correct constructor and captured suspensions covered through the remaining budget. Only $N$ represents a neutral. No value is represented by $\bot$. Coverage is downward closed.

Prove three claims together by induction on budget. Finite evaluation in a covered environment gives a representing result tag. Finite application gives one in its row. Finite quotation yields $N$ in the quotation row. In each case subtract the cost spent.

The delicate step is choosing a single argument tag. After paying for the application node and evaluating the operator, let $r<n$ remain. If the operand returns within $r$, induction gives a suitable tag in its result set. Otherwise **any** tag covers it through $r$, including a fallback if needed. The same choice works for every later use because no subderivation can exceed $r$. Partial application records this tuple, saturation invokes evaluation at smaller budget, and quotation spends a node before applying to a fresh neutral and recurring. A finite root derivation would supply its own budget and contradict the empty-result check.

## Verification and replay

Fallback is nonmonotone. The search drains ordinary propagation first, adds skips for empty operand slots, then resumes. Retaining stale possibilities can lose proofs. A separate verifier evaluates the implications against the **final** sets, checking every demanded row, decomposition and inclusion. It needs no assumption of a least fixed point. A possible abstract return or a cutoff leaves the case open.

```sh
python3 -m unittest test_return_bounds test_optional_returns
```

The [eager ledger](../../results/returns/proofs.json) and [lazy ledger](../../results/optional/proofs.json) record replay choices. The latter includes one weak-head and five full-only divergence proofs at 46 bits. Compare [control flow](04-flow.md) for a different choice of finite addresses.
