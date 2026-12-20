# A Padovan sequence down the first branch

*Lambweh note 99 · Row 47 of the [46-bit grammar frontier](../results/grammars/remaining46.csv)*

`0100011010000001011101001110000001110011111010` reduces in one β-step to $F F$ where

$$
F x y=x y\,(x(\lambda z a.z(x a))).
$$

It reaches weak head. Reduce through the leading lambdas until a variable is exposed, record its number of arguments, then do the same inside its first argument. Here is the beginning.

```text
2 1 2 2 3 4 5 7 9 12 16 21 28 37 49 65 86 114 151 200 265
```

**This branch is infinite**, precluding a full β-normal form. Its arities satisfy $A_j=A_{j-2}+A_{j-3}$ for $j\ge4$. The delays come from the way a lambda stores a string of operators and later releases it in reverse order.

## Words that contain other words

Write $u[t]$ for right nesting, e.g. $abc[t]=a(b(c t))$. A letter is $F$ or $H(w)=\lambda x y.x(w[y])$, where the payload $w$ is itself a word. Evaluate a nonempty word $u a$ as $C(u a)=u[a]$, with $a$ its last letter. The starting word is $F F$.

Let $R(u)$ read letters from right to left, deleting $F$ and concatenating the payloads of the other letters. Expanding $u[x]\,y$ gives

$$
x\,(R(u)[y])\quad\text{followed by one argument per } F \text{ in }u.
$$

Indeed stripping an outer $H(w)$ replaces $y$ by $w[y]$. Stripping an outer $F$ leaves $y$ alone and appends an argument to the right. The innermost $F$ supplies the first such argument.

Assume $u=v F h$ where $h$ contains only $H$ letters. For $x=a$, that first argument is

$$
h[a]\;(\lambda z t.z(h[a]\,t)).
$$

Because $h$ has no $F$, $h[a]\,t\to^* a(R(h)[t])$. Put $b=a\,R(h)$, concatenating words. The argument reduces to $b[H(b)]$.

Apply $C(u a)$ to a fresh rigid $y$. After stripping $u$, the letter $a$ receives $R(u)[y]$ and then $b[H(b)]$. It passes the latter through its own payload if present. Stripping $R(u)$ now exposes $y$, with first child represented by

$$
w'=R(R(u))\,R(a)\,b\,H(b).
$$

Here $R(a)$ means $R$ on a singleton. Counting appended arguments and the one passed to $y$ gives
$A=\#_F(u)+\#_F(R(u))+[a=F]$.
For example, the first three words are $F F$, $F\,H(F)$ and $F\,H(F)\,H(H(F))$, with singleton payloads understood.

Each $C(u a)$ here exposes a lambda before receiving $y$ since the outer letter has one argument. Opening this lambda with a fresh variable just renames the binder. Thus a full normal form would have to contain the next child's normal form as a proper subtree. There is no η-reduction in this argument.

## Why the first child never runs out

Write $B_0=H(F)$. The word at step $2k+1$ ends in $F B_k$, with the payload of $B_k$ ending in $F$. The next word ends in $F B_k H(B_k)$, by the formula with empty $h$. Now $h=B_k$, so the next suffix is $F B_{k+1}$ with

$$
B_{k+1}=H\big(H(B_k)\,R(B_k)\big).
$$

The final $F$ in the old payload supplies the new one. This proves the invariant, starting with any right nesting of at least two copies of $F$. The first child is always defined.

The [automatic rule](../branch_words.py) allows extra arguments at the right of the defining equation for $F x y$. Each extra argument travels behind that occurrence's first appended argument. This preserves the first-child formula and the divergence proof. The two-input match on fresh atoms also forces $F x$ to expose a lambda. A rigid $F x$ could only append $y$ at the very end, whereas the required first argument is $y$ with another argument following. The rule makes no claim for arbitrary arguments applied to the **whole** starting word.

## Counting the arities for unpadded F F

At step $j$ write the word as $u_j a_j$. Let $c_j(d)=\#_F(R^d(u_j))$, and let $p_j(x)$ record the analogous counts for the last letter as coefficients of $x^d$. For $j\ge1$,

$$
p_{2k+1}=x(1+x^2)^k,\qquad p_{2k+2}=x^2(1+x^2)^k.
$$

Wrapping a letter multiplies by $x$. The two pieces of the payload of $B_{k+1}$ contribute $x p$ and $p/x$ before wrapping. This gives the factor $1+x^2$. The new prefix consists of $R^2(u_j)$, $R(a_j)$ and the payload of $a_{j+1}$. Hence

$$
c_{j+1}(d)=c_j(d+2)+[x^{d+1}](p_j+p_{j+1}),\qquad A_j=c_j(0)+c_j(1)\quad(j\ge1).
$$

The prefix starts with a single $F$ at $j=1$. Each injected monomial $x^m$ enters at depth $m-1$ and moves two places per step until counted once. Define the linear map $D(x^m)=t^{\lceil m/2\rceil}$. The two displayed polynomials give a geometric series

$$
P=\sum_{j\ge1}t^jD(p_j)=\frac{t^2(1+t)}{1-t^2(1+t)}.
$$

Injections from $p_j$ give $P$, and those from $p_{j+1}$ give $P/t-D(p_1)$. Adding the initial prefix yields

$$
\sum_{j\ge1} A_j t^j=t+(1+1/t)P-D(p_1)=\frac{t(1+t)^2}{1-t^2-t^3}.
$$

That proves the recurrence with $A_0=2$, $A_1=1$, $A_2=A_3=2$. Run `python3 -m unittest test_branches.Branches.test_words` to compare the first 27 levels by direct β-reduction, the word transformer and this recurrence. [Proof ledger](../results/branches/proofs.json) · [Replay](../branch_frontier.py).
