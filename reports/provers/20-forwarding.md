# 20 · How many arguments can the machine afford to lose?

[Guide](README.md) · [Credit recognizer](../../stack_induction.py) · [Forwarding and buffer recognizers](../../tower_induction.py) · [Tests](../../test_tower_induction.py)

**Result.** Prove that a sequence of saturated head instructions always reaches another checkpoint before it runs out of operands. This proves weak-head divergence at a closed entry. At a necessary entry reached only after opening a binder or selecting a rigid child it proves full divergence. Count lifted instructions as in [chapter 19](19-towers.md), with the nearest operand first.

The following proofs are **family theorems with automatic matchers**. The prover checks the lifted equations, parameters and entry path. The mathematical induction for each family is supplied in advance. Measuring an upward trend in stack length alone would be unsound.

## Spendable credit and a square law

In [the square example](../110-square-stack.md) take

$$
F x=x(H x),\quad H x y=x(B^r y),\quad B y z w=z w(y z),\quad r\ge1.
$$

Let $V_0=H F$ and $V_{n+1}=B^{r(n+1)}(H V_n)$. From $F F$ reach $F V_1$. With no extra argument the original program stops at a lambda in six β-steps. Supply **one arbitrary operand** $b$. We show $F V_n b$ reaches $F V_{n+1}$ with at least one operand still available, for every $n\ge1$.

For a unary word $w$ in $B,H$ ending at $F$, count its $B$ letters as credit. A token $w(B^k t)$ with $k\ge1$ and positive credit sends any $c$ to the head. Write $w=H^a(B w')$, $\ell=k+ra$. Then

$$
w(B^k t)c\to^*(B w')(B^\ell t)c
\to^*c\,(w'(B^\ell t))\,((B^{\ell-1}t)c).
$$

The first operand is another token with one less credit. The machine did not inspect $c$.

* Put $a=H V_n$. The call starts $V_n a b$. Each of its $rn$ outer letters $B$ sends $(B w)a b$ to $a b(w a)$, then $V_n(B^r b)(w a)$. Forwarding gives $w a$ with a fresh token and one extra operand. Each pass refreshes the supply to $\#B(V_n)-1$.
* The next $H$ leaves $V_{n-1}(B^r a)$. Each inner $H$ adds $r$ wrappers. With $d=B^k a$ and token $p$, each $(B w)d p$ reaches $p(w d)((B^{k-1}a)p)$. Forwarding spends one credit and gains two operands. The required supply is $rn(n-1)/2=\#B(V_{n-1})\le\#B(V_n)-1$.

The $n+1$ occurrences of $H$ construct $V_{n+1}$. The gain is $rn+2rn(n-1)/2=rn^2$. The matcher also permits $e$ extra trailing operands per $B$ instruction, adding $er(2n^2+n)$ to the gain. No pass draws from that suffix.

## A bounded buffer can certify an unbounded run

[The drop family](../116-buffer.md) has $K x y=x$,

$$
F x=x(x(H x)),\qquad H x\,a_1\ldots a_r\,z=x z(K z).
$$

Level $m$ means $V z\to^* F z[K z]^m$ for every $z$, with brackets denoting a list. For $m\ge r-1$ prove $V'=V(H V)$ has level $m+1$. Then $F V\to V V'\to^* F V'[K V']^m$ advances forever.

Put $S=H V$. The call $V' z$ reaches $S\,(S(H S))[K S]^m z$. There is one occupied slot among $r$ ignored arguments. Read $m$ letters of type 1, with type $j$ meaning the single term $K^j S$. Below capacity, fill a slot. At capacity, receiving $K^j S$ yields $F(K^j S)$ with $m+1$ copies of $K^{j+1}S$. The erasers consume the internal argument and $j-1$ copies. Reset to empty and process the remaining $m+2-j$ letters of type $j+1$.

This expansion is finite since type increases up to $m+2$. Starting full, the ending occupancy is $T_j(r)=\min(r,m+2-j)$ by descending induction. Up to $r$ new letters simply fill slots. With more, each later letter preserves capacity by the inductive claim. Thus $T_1(r)=r$. The original $m$ letters fill the buffer exactly before $z$, giving $V z(K z)$ as required. [Note 116](../116-buffer.md) also derives the turn variant and a separate elimination rule for two other programs.

## When does the carried argument survive?

The [subterm and shield rules](../115-forwarding.md) start with $F x=x(H x)$ and $U_i=H^i F$. If every binder is used and $H x y$ contains $x y$ under its remaining binders, each $U_{i+1}y$ exposes an occurrence of $U_i y$. From $F U_i\to U_i U_{i+1}$ descend to $F U_{i+1}$. Each round contracts a redex. The [λI theorem](../34-nonerasing.md) justifies following that occurrence anywhere.

With $H x y z=x z(K z)(x y)$ the binder erased by $K$ removes this justification. Instead open with a fresh $z$. In the prefix $U_i z(K z)$ each layer changes the leading pair $t,K t$ to $K t,K(K t)$ and appends one operand. After $i$ layers we have $F(K^i z)(K^{i+1}z)$ followed by $i$ operands. The $i$ erasers have enough arguments to expose $z$ before the selected $U_i y$ is needed. It survives as a rigid child. The same descent now decreases the size of any supposed normal form.

## Other quantities worth testing

* [The interval proof](../115-forwarding.md) uses $F x=x(H x)$, $H x y=x(x(K y)Q y)$, $Q x y=y$. The word $U_i=H^i F$ forwards its input with $d_i=2^{i+1}-1$ operands since the successor uses two copies, loses one operand and adds two. The divergent region is $U_i(K^k U_j)$ with $i<j$ and $0\le k<d_i$. Its proof splits at $k+1=d_{i-1}$ and $k=d_{i-1}$, using the action on $Q,I$ to handle equality. Indices can jump upward. The invariant is membership in the region.
* A separate parity rule for $H x y=y(K x)(x y Q)$ studies $P(j,k)=U_j(K U_k)$. Its recurrence is $P(0,k)\to^*U_k$, $P(j+1,k)\to^*U_k(P(j,k)Q)$. Once $j\ge2$ its answer stabilizes for each $k$ and forwards any input. This permits peeling one layer from $U_{k+1}U_j$ without demanding the trailing stack.
* [The factorial clock](../117-factorial.md) instead has $H x y=y(K y)(C x)$, $C x z=x z(K z)$. For $v=C^m F$, eliminating $v(K^j v)$ restores $v$ after $T_j=m+1+j+(m+1-j)T_{j+1}$ instructions. The $m+1-j$ surviving copies each require one deeper elimination. The coefficient vanishes at $j=m+1$. Summing and adding $2m+10$ overhead gives $(2m+1)\lfloor e\,m!\rfloor+2m+11$ instructions per advance, $m\ge1$.
* [The 44-bit triple stack](../111-triple-stack.md) explains 129,098 binders. [The 46-bit diagonal](../129-diagonal.md) forwards $n+1$ inputs with $2^{n+1}$ extra arguments in $2^{n+1}-1$ instructions for $n\ge1$. Neither calculation alone proves that the next operand sends control back. Both full questions remain open in these notes.

```sh
python3 -m unittest test_stack_induction.StackTests.test_credit test_tower_induction.Towers.test_buffer test_tower_induction.Towers.test_interval test_tower_induction.Towers.test_skips_and_parity
python3 diagonal_frames.py
```
