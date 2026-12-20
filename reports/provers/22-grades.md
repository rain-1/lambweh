# 22 · Pricing paths through an application

[Guide](README.md) · [Prover](../../argument_bounds.py) · [Weighted paths](../119-delays.md) · [Two kinds](../120-bridge.md) · [Proof ledger](../../results/arguments/proofs.json)

**Result.** Prove call-by-name weak-head divergence by assigning numerical bounds that no exposed value can meet. Both methods handle $F x=x(H x)x$. The problem is the new $H$ built around a copy of the input. A naive application estimate loses one unit exactly there.

## One number per term

Suppose $H x y z a=M$, an applicative body over the four parameters. Walk the body once, adding one on the operator edge and two on the operand edge. Take the minimum cost of each variable, using infinity if absent.

| Body | $x$ | $y$ | $z$ | $a$ |
|---|---:|---:|---:|---:|
| Required lower bounds | 1 | 5 | 4 | 3 |
| $x(a(y a))$ at 45 bits | 1 | 5 | absent | 3 |
| $x(a(y z))$ at 46 bits | 1 | 5 | 6 | 3 |

Both pass, so both $F F$ diverge. In particular the second proof survives changing an erased variable into a used one. Every occurrence has to pass. Arbitrary applicative subtrees at cost five or greater are harmless.

Use lowercase letters for the grades of the corresponding arguments. Distinguish the partial closures after their displayed arguments have been bound.

| Expression | Grade |
|---|---|
| $F$ | $1$ |
| $H x$ | $\max(1,x)+2$ |
| $H x y$ | $\max(1,x,y-4)+1$ |
| $H x y z$ | $\max(1,x,y-4,z-3)$ |
| Ordinary application $u v$ | $\max(0,u-1,v-2)$ |

Every value has positive grade. Binding another argument to either of the first two partial $H$ shapes stays within the ordinary bound by substitution into the table. Propagating the bound along paths gives, for $r=g(H x y z)$,

$$
g(M[x,y,z,a])\le\max(0,x-1,y-5,z-4,a-3)=\max(0,r-1,a-3).
$$

The last argument costs **three**, one more than an ordinary operand. This pays for $H v$ when reducing $F v$ with $v$ a value of grade $i$. The required bound is $\max(0,i-2)$.

* For $v=F$, the reduct $F(H F)F$ has grade zero.
* For $v=H x$, the closure $H x(H v)v$ has grade $\max(1,x,i+2-4,i-3)=i-2$.
* For $v=H x y$, the closure after receiving $H v$ has grade at most $i-1$. Saturation on $v$ gives the target.
* For $v=H x y z$, the improved price on $H v$ bounds the first result by $\max(0,i-1,i+2-3)=i-1$. Apply to $v$ by the ordinary rule.

**Why may we inspect $v$ in a lazy calculus?** Induct on hypothetical finite head cost. Show that a halter reduces compatibly to a value of no larger grade, starting with a head contraction unless already a value. A nonvalue operator must return at smaller cost, so apply induction in operator position, then again after progress. For $F t$, first contract to $t(H t)t$. Any finite return now forces $t$ to return at smaller cost. Reduce all three copies to the same value by induction. The four cases apply. Compatible reductions after the head step cannot increase finite cost by [chapter 19](19-towers.md). This proves the claim. $F F$ has grade zero and cannot return.

## When the shape of the argument matters

Now let $H x y z=y(B x z)$ and $B x z a=x^m(a z)$, $m\ge1$. Use ordinary marks $S_i$ and a second mark $T_i$ reserved for the **syntax** $H x$ with $x:S_i$. Start with $F:S_0$. Ordinary indices may be weakened upward. With $r=\max(i,j)$ use

| Operator | $S_j$ | $T_j$ |
|---|---|---|
| $S_i$ | $S_{r-1}$ | $S_r$ |
| $T_i$ | $S_r$ | $S_{r+1}$ |

Weaken negative inputs to zero before reusing them. Keep a negative final result. Already $F F:S_{-1}$. To justify the table, let $z$ have index $j$ and kind bit $e$, and $a$ have index $k$ and bit $d$. Bits 0 and 1 mean $S$ and $T$. For $x:S_i$ add

$$
B x z:S_{\max(i,j+e-1)},\qquad Q(x)=H(H x)(B x(H x)):S_i.
$$

Check every possible operator.

1. The bound for $a z$ as an input is $p=\max(0,\max(j,k)+e+d-1)$. Applying $x$ gives $\max(i,p)-1\le\max(i+d-1,j+e+d-2,k+d-1)$. More copies preserve that target. This checks $B$.
2. With $y$ of index $j$ and bit $e$, $H x y$ gets $S_{r+e}$. Its body $y(B x a)$ has bound $\max(j,i,k+d-1)+e-1\le\max(r+e,k)+d-1$.
3. $F x$ on an ordinary input reduces to $x(H x)x:S_{i-1}$. For the other kind, $F(H x)$ reaches $Q(x)$ in two instructions. This avoids assigning a third kind to $H(H x)$.
4. $Q(x)a$ reduces to $x^m((H x)^m((H x)a))$. The inner operations stay within $\max(i,k)+d$ and the outer $x$ lowers this by one.

Induct on marking derivations. Either an ordinary mark introduces a value at nonnegative index or a head step followed by compatible reductions preserves the mark. Lift progress in operator position, otherwise use the appropriate check above. Thus $S_{-1}$ always progresses and precludes finite return.

## What the computer proves

`bounds` propagates maxima of constants and input indices plus offsets. Compare each coefficient with its target and check the constant at zero inputs. Try all four kind combinations for $B$ and both for $Q(x)a$, reducing the latter with opaque $x,a$ for at most twenty contractions. Failure is inconclusive. The [coverage experiment](../123-wrappers.md) separates performance on matching grammars from transfer to unrelated syntax.

```sh
python3 argument_bounds.py
python3 -m unittest test_argument_bounds
```
