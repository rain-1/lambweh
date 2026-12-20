# An arbitrarily large stack controlled by a finite buffer

*Lambweh note 116 · Rows 2, 26, 37, 38 and 89 of the [46-bit input panel](../results/stacks/remaining46.csv)*

Rows 26, 37, 38 and 89 have no call-by-name weak head. Row 2 reaches a lambda but lacks a full β-normal form. We use only β, never η. Applications associate left and a displayed operand list puts the nearest argument first. The exact strings and entry paths are in the [ledger](../results/towers/proofs.json).

## Three programs, one invariant

Use the following family. $K x y=x$. Each $a_i$ is ignored. The parameter $r$ is positive.

$$ F x=x(x(H x)),\qquad H x\,a_1\ldots a_r\,z=x z(B z). $$

In the **drop** rule $B=K$. In the **turn** rule $B x y=y(K x)$ and $r=1$.

| Row | Kind | $r$ | Entry | Initial $m$ |
|---|---|---:|---|---:|
| 2 | drop | 1 | $F F$ under a rigid head | 0 |
| 38 | drop | 2 | $F(F F)$ | 1 |
| 89 | turn | 1 | $F F$ | 0 |

Write $[a]^m$ for a list of $m$ equal operands, and $B^j a$ for a **single term** with $j$ nested wrappers. A term $V$ has level $m$ if, for arbitrary $z$, head reduction gives

$$ V z \to^* F z\,[B z]^m . $$

For $F$ this is literal at level zero. For row 38, $F F z$ reaches $F z(K z)$ in four lifted instructions. Each entry has the form $F V$ and may have additional operands.

**Level theorem.** For $m\ge r-1$, if $V$ has level $m$, then $V'=V(H V)$ has level $m+1$.

Consequently $F V\to V V'\to^* F V'\,[B V']^m$. A nonempty head segment leads to the next level. Iteration proves weak-head divergence at the entry. This proves full divergence in row 2 because its entry is required by a rigid head.

### Starting the buffer

Put $S=H V$. The induction hypothesis gives

$$ V' z\to^* F S\,[B S]^m\,z
\to S\,(S(H S))\,[B S]^m\,z . $$

At the head $S$ we may keep up to $r$ pending arguments before reaching the active argument. Their contents are immaterial. We must prove that exactly $r$ slots are occupied immediately before $z$. Then $S$ consumes those slots and sends $z$ to $V z(B z)$, giving exactly the desired $F z[B z]^{m+1}$.

Start with one slot occupied by $S(H S)$. The following letters, up to $z$, are $m$ copies of letter 1, where letter $j$ means $B^j S$. Process from the front. With fewer than $r$ occupied slots, simply include the next letter in the buffer. With $r$ occupied slots, feeding letter $j$ executes

$$ S\,a_1\ldots a_r\,(B^j S)\to^* F(B^j S)\,[B^{j+1}S]^{m+1}. $$

### Drop

$F(K^j S)$ erases its internally supplied argument and leaves $K^{j-1}S$. The remaining $j-1$ erasers eat that many of the $m+1$ copies. Thus an overflow empties the buffer and replaces $j$ by $m+2-j$ copies of letter $j+1$. The last possible letter $m+2$ creates none.

The resulting traversal terminates for each finite level because the letter number increases strictly on each descendant path and the branching is finite. Let $T_j$ act on the number of occupied slots. It increments below capacity. At capacity,

$$ T_j(r)=\min(r,m+2-j). $$

Prove this by descending induction on $j$. For $k=m+2-j\le r$ the $k$ new letters just fill $k$ slots. For $k>r$ the first $r$ fill the buffer and every remaining letter keeps it full, since $T_{j+1}(r)=r$ by induction.

In particular $T_1(r)=r$ because $m+1\ge r$. Starting with one slot and reading $m$ copies of letter 1 ends at capacity.

### Turn

Now $r=1$. The two identities responsible for the cancellation are

$$ F(B y)\to^*y(B(K y)),\qquad (B x)(B y)\to^*x . $$

The first follows by expanding $F$, swapping twice, and invoking $H$ on two copies of $K y$. The second is $B y(K x)\to K x(K y)\to x$.

At overflow on $j\ge2$ the first identity and one cancellation leave $B^{j-2} S$. Cancel another $j-2$ wrappers against the pending copies. We are back at $S$ with $m+3-j$ copies of $j+1$. The last possible letter is $m+3$. By the same descending induction an overflowing letter $2\le j\le m+2$ leaves the one slot occupied. For $j=1$ the first identity immediately gives $S$ with a dummy operand $B(K S)$, then $m+1$ copies of letter 2. Thus overflowing letter 1 leaves the slot occupied too. This proves the level theorem in both cases.

## Two more programs with a different elimination rule

For rows 26 and 37 use local names

$$ F x=x(H x),\quad H x y=x(B y),\quad B x y=y(C x)y,\quad C x y z=x. $$

Both programs reach $F F$ with trailing arguments. We prove that $F W$ diverges for **every** finite unary word $W$ of $B,H$ ending at $F$.

The cancellation is now $(B x)(B y)\to^* x(B y)$. For any word $W$ with $a$ occurrences of $H$, this gives

$$ W(B y)\to^* F(B^{a+1}y). $$

Indeed each $B$ in the word disappears and each $H$ adds one wrapper to the operand. The same calculation with a word ending at $C X$ stops at $C X$ instead of $F$.

For $l\ge1$, put $P=B^l(C X)$. Then $F P\to P(H P)\to^*P(B(C(B^{l-1}(C X))))(H P)$. Strip the $l$ letters $B$ by cancellation. The two remaining operands are consumed by $C X$, giving $X$. Thus $F(B^l(C X))\to^* X$ with the old suffix intact.

Now write $W=B^n X$. Each leading $B$ can be removed from $W(H W)$ **without changing the original $H W$ operand**. Indeed $(B Y)(H W)\to^* W(B(C Y))(H W)\to^* F(B^{a+1}(C Y))(H W)\to^* Y(H W)$, with $a$ the number of $H$ letters in $W$.

Take the longest such prefix. From $F W$ we reach $X(H W)$. If $X=F$, this is already the next call $F(H W)$. If $X=H Z$, then $Z(B(H W))$ reduces to $F(B^a(H W))$. In both cases the next word has one more $H$. Starting from the empty word on $F$, the successive words are $H F$, $B H H F$, $B^2 H B H H F$ and so on. This proves the claim without any restriction on the tail.

## Checks and boundaries

[Prover](../tower_induction.py) · Run `python3 tower_induction.py` and `python3 -m unittest test_tower_induction.Towers.test_buffer`. The matcher reads the actual rules, checks the initial level on a free operand and tests the capacity condition. The direct regression runs four consecutive levels for each of the three buffer inputs, with no compression by the theorem. The unbounded conclusion rests on the induction above. The turn proof is restricted to one slot. The two-letter elimination argument is a separate rule.
