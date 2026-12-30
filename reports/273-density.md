# Almost every large X/H tree lacks a full normal form

*Lambweh note 273 · [Lean obstruction theorem](../formal/period/Inherit.lean) · [Exact counts](../density273.py) · [All 102 trees through four leaves](../results/period/mixed.csv)*

Pick an ordered full binary tree with n leaves uniformly, then independently label each leaf X or H with equal probability. Each internal node is application, with the function on the left. Set

~~~text
D = λf z.f (f z)
X = λx y.x D y x
H = λx y.y D x y
~~~

**The probability of full β-normalization tends to zero exponentially.** Even so, at least a quarter of the trees reach a lambda by call by name. This is a result about tree size in this alphabet. Sampling closed BLC strings of a given bit length gives a different distribution.

## Three small obstructions

These three subtrees are forbidden anywhere in a normalizing tree.

~~~text
X (X H)         (X H) X         (H X) H
~~~

Here is the mechanism. Put $W=X H$. The first tree reaches $\lambda t.W\,D\,t\,W$. Inside it, **82 weak-head steps** return $W\,D\,t'\,W$ for a new payload $t'$. The payload can change forever. [Loop.lean](../formal/period/Loop.lean) checks this one finite calculation with a free variable and proves that all its substitution instances take the same 82 steps. Iterating yields a computation with no final weak head for any payload. Applying the first tree to any argument exposes this computation. The four-leaf tree $W W$ exposes the same computation with one argument still waiting.

The other two triples reduce to the same term $H\,D\,X\,H$. This is β-convertible to $X^{[65536]}H$, where the exponent denotes iteration on H. Its innermost two calls already contain the first obstruction.

Why does one occurrence suffice? In general a function can discard a divergent operand. Here every binder uses its argument. By the [nonerasing theorem](../formal/census/Nonerase.lean), a full normal form for such a tree would give a finite bound on **every** reduction sequence. Reducing inside any chosen subtree respects the same bound, so the subtree must normalize too. [Period.Inherit.forbidden](../formal/period/Inherit.lean) proves this implication for arbitrary X/H trees and all three patterns. This implication concerns full normalization only.

## A finite count with an infinite consequence

Let $a_n$ count trees avoiding the forbidden patterns. With only the three triples, put $d=0$. With the [full four-leaf analysis](271-mixed.md), put $d=16$. Indeed 28 four-leaf trees lack a normal form. Twelve contain one of the three triples, with a choice of two sides and two labels for the remaining leaf. The other sixteen are new minimal obstructions.

A surviving tree either consists of one leaf or joins two surviving trees. Subtract the forbidden roots whose children both survived. This gives

$$
a_1=2,\qquad
a_n=\sum_{i=1}^{n-1}a_i a_{n-i}-3[n=3]-d[n=4]\qquad(n\ge2).
$$

For a direct proof of exponential decay, take $r=16/125$ when $d=0$ and $r=13/100$ when $d=16$. In both cases $8r>1$ and $2r-3r^3-dr^4<1/4$. Write $S_n=\sum_{i=1}^n a_i r^i$. We have $S_3<1/2$. For $n\ge4$ the recurrence gives

$$
S_n\le 2r-3r^3-dr^4+S_{n-1}^2 < 1/2
$$

by induction. Squaring counts some pairs with too many leaves, which only helps the upper bound. Thus $a_n\le r^{-n}/2$. There are $T_n=2^n\binom{2n-2}{n-1}/n$ equally likely trees. The central binomial coefficient is at least the average of its row, giving

$$
\Pr(\text{normal form})\le a_n/T_n\le 2n(2n-1)(8r)^{-n}.
$$

The direct recurrence gives much tighter finite bounds. The table rounds the **surviving fraction** upward. Survival alone proves nothing about an individual tree beyond the classified sizes.

| Leaves | Three forbidden triples | Also excluding the 16 four-leaf roots |
|---:|---:|---:|
| 10 | 0.754 | 0.591 |
| 50 | 0.280 | 0.102 |
| 100 | 0.0804 | 0.0111 |
| 200 | 0.00664 | 0.000131 |
| 500 | $3.74\times10^{-6}$ | $2.11\times10^{-10}$ |
| 1,000 | $1.43\times10^{-11}$ | $4.72\times10^{-20}$ |

## What survives at weak head?

When the left child of the root is a leaf, either operator takes its argument and immediately exposes a lambda. For $n\ge2$ that event has probability $2T_{n-1}/T_n=n/(4n-6)>1/4$. Hence at least a quarter in the limit inferior reach a lambda yet have no full normal form. Conversely, fixing the left child to $W W$ forces weak-head divergence for any right child. That event has limiting probability $8^{-4}$. The exact weak-head probability remains open.

## Replay and scope

Run `bash formal/period/replay.sh` to check the obstruction and nonerasure proofs. Run `python3 -B density273.py` to regenerate the counts, compare with direct tree generation through seven leaves and check the CSV. The two Boolean columns record weak-head success and full normalization. The final column records results of the independent automatic test, with a blank for no proof. The density argument is handwritten. Its first bound uses just the Lean-checked obstructions, and its stronger bound additionally uses the four-leaf case analysis.
