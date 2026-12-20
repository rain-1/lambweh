# 18 · Following a necessary child forever

[Guide](README.md) · [Branch matchers](../../branch_words.py) · [Discovery](../../discover_fan.py) · [Induction checker](../../fan_induction.py) · [Diagram](../../results/fans/fan.json)

**Result.** Prove full divergence after weak head has already halted. Once a permanently rigid variable heads a spine, every operand must have a normal form strictly smaller than the whole normal form. An infinite chain of such choices is impossible in a finite tree. This works even if other parts of the program erase their operands.

## Two inexpensive ways to find a branch

The [skipped-argument rule](../98-skips.md) tests on placeholders for $F x=x(H x)$ and $H x y=x\,K(x,y)\,(x y)\,R_1\ldots R_s$, with $s\ge1$, rigid pads and $K(x,y)z\to^*y$. Put $X_i=H^i F$. The list $W_i(v)$ passed by $X_i v$ to $v$ starts at $[H v]$. At each successor drop the first entry of $W_i(K(X_i,v))$ and append $X_i v$ and the pads. Its length is $1+si$.

For $i\ge2$ the first survivor is a pad or an entry inserted at position $sj$ and exposed after $sj$ deletions. In the latter case the $sj$ intervening cancellers use all but the last of $1+sj$ arguments, leaving $v$ applied to a rigid pad. For $v=X_m$ this is rigid. Thus $X_i X_m$ becomes rigid *before* receiving the appended $X_{i-1} X_m$. Descend to that operand until reaching $X_1 X_m$, whose rigid prefix requires $F X_m$ for $m\ge2$. Since $F X_n\to^* X_n X_{n+1}$, the descent repeats, strictly from $n=2$ onward.

The [Padovan rule](../99-padovan.md) instead recognizes $F x y=x y\,(x(\lambda z a.z(x a)))$ with optional extra trailing operands in the rule. Write $w[t]$ for right nesting and $H(w)=\lambda x y.x(w[y])$. Read a word backwards, deleting $F$ and concatenating payloads of $H$ to obtain $R(w)$. In a word $u a$ with last letter $a$ and $u=v F h$ ending in only $H$ letters after its last $F$, put $b=a\,R(h)$. Stripping $u$ passes $R(u)[y]$ to $a$ and the innermost $F$ supplies $b[H(b)]$. The first child after opening on $y$ is therefore the word

$$
R(R(u))\,R(a)\,b\,H(b).
$$

Starting at $F F$, the suffixes from the first child onward alternate between $F B$ and $F B H(B)$, initially $B=H(F)$. Every second step replaces $B$ by $H(H(B)\,R(B))$, preserving a final $F$ in the payload. The child exists forever. For unpadded $F F$ the arities begin $2,1,2,2,3,4,5,7,9,\ldots$ and satisfy $A_j=A_{j-2}+A_{j-3}$ for $j\ge4$. The matcher relies on the suffix invariant. The arities are a consequence.

## When the changing child is too big to describe

[45-bit case 22](../104-all-children.md), `010001101000010110000001111000011110011101010`, takes 24 head β-steps to expose a lambda and 2,564 cumulative contractions to expose a variable with 261 arguments. The arguments have 257 different head descriptions. Yet all have equivalent normalization questions.

Write the source as $(\lambda x.xx)F$, using the rules below. The residual after 24 steps is $\lambda y.F T$ with $T=\lambda a.L(y a)$ for a closed nonerasing factor $L$. It reaches $L(y R) T$ under the binder, with $R=H T$. Opening $L$ yields the substituted head with 259 operands. If $L$ normalizes, substitution of normal variable spines creates no redex, so $T$, $R$ and the whole term normalize. Conversely both endpoints $R,T$ require $L$ by nonerasure. Each middle child exposes the **same closure** $R$ as first argument of a rigid head, checked in the [child ledger](../../results/branches/children45.csv). It suffices to find one infinite branch.

Use the three head rules

$$
F a=a(H a)a,\qquad H a b c=a(B b c),\qquad B a b c=a(b c).
$$

Open the one leading binder with $X$. At $X$ check the fourth operand has shape

$$
W=H U (U P Q) R,\quad U=B(H C)(C(F(X J))),\quad C=B(H(H F))(H F).
$$

Here $P,Q,R,J$ are pattern variables. The [finite path check](../105-return-fan.md) takes any subsequence of $(7,6,5,4)$ followed by 3, twice, indexing children from zero. Each path from $W$ reaches $P$ with two additional arguments. Including the edge to $W$, one round has depth polynomial $z^3(1+z)^8$. Each optional choice contributes $1+z$, and the three compulsory fourth-child choices contribute $z^3$. The 256 paths are disjoint. Forget the extra stack after a round. Continue only while the known prefix suffices, without opening another binder. Any unknown suffix then follows the same finite computation.

## From samples to induction

1. Give a term $V$ distinct opaque arguments $a_1,\ldots,a_k$. Stop when control reaches $a_1$. With zero rounds keep the entire output stack followed by the caller's tail. With positive rounds keep a guaranteed prefix of at most seven operands. The first descent has already abandoned the caller's tail.
2. Summaries hold under **all** substitutions. Before stopping, the machine tests known constructors, enough known arguments and syntactic equalities preserved by substitution. It never needs an inequality between holes. Earlier summaries may be invoked in dependency order.
3. For unary positive returns $Y_i$, a chain $B Y_1(B Y_2(\cdots(B Y_m v)))$ on $a$ reaches $v$ with $a$ first. Indeed $B Y w\,a\to Y(w a)$ and pushing $a$ restores it in front of any extras. Costs add. If $v$ itself is a positive unary return it forgets the extras. The chain preserves its output guarantee.
4. [Discovery](../../discover_fan.py) compares graphs with 241, 409 and 577 application nodes. Changing references into the previous graph suggest eight parameters and one growing chain. The diagram asks for summaries at specified arities. It supplies no trusted answers.
5. [Replay](../107-infinite-fan.md) constructs the base and executes one symbolic successor, extending the chain by one link. Rename the next recipes in the new parameters. Keep common syntax, replacing disagreements with independent wildcards. A wildcard licenses neither a head instruction nor an equality. Finally check inclusion of the base and the successor in the invariant, and **positive** round progress.

Induction now gives $z^{3n}(1+z)^{8n}$ for the selected positions after any $n$ rounds. Always choosing the shortest path suffices. The [clock recurrence](../108-fan-clock.md) counts rounds separately. Even an enormous finite clock reading alone would leave the question open.

```sh
python3 -m unittest test_branches.Branches.test_words test_branches.Branches.test_families
python3 fan_induction.py
python3 discover_fan.py
```

The path shape and chain are family-specific. A failed match, underflow or lost equality gives no verdict.
