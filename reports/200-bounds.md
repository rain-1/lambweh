# A size bound from the cost of replaying a normalization proof

The [sixteen 46-bit sources](../score_heavy.py) in this sample all have
**full β-normal forms shorter than $H_{10}$ BLC bits**, where $H_0=1$
and $H_{n+1}=2^{H_n}$. This suffices to exclude them from contention
against any candidate reaching $H_{100000}$. We count the unshared tree,
including reduction under binders. Any finite β-reduction reaching a
normal form identifies the normal-order output by confluence and
standardization.

The interesting cases are the thirteen sources where the evaluator
**throws away** the size of every neutral spine. We can still bound the
output because a successful proof can be expanded into a reduction.

## Replaying a shared proof

Use [lazy closures](../lazy_halt.py) with the simple-type shortcut
disabled, or [eager closures](../eager_nf.py), on a closed input of at
most 46 bits. Suppose the evaluator succeeds with at most 50,000 table
entries. Here is a quantitative refinement of [note 164](164-lazy-halt.md).

Interpret the rigid marker as any **already β-normal** term headed by a
free variable. Interpret a closure by capture-avoiding replacement of
free occurrences by realizations of the environment entries. Allow
independent choices at each occurrence. This is well founded since a
new closure refers only to existing entries. An eager application node
means the application of its two realizations.

List the completed facts in order of installation.

* A force fact (called `eager` in the eager algorithm) gives a reduction
  from any realization to some realization of the result.
* A readback fact gives a reduction from any realization to a normal form.

The marker supplies both facts at zero cost. Forcing a lambda costs
nothing. To force an application, replay the fact for the operator and,
in the eager algorithm, for its argument. With a lambda operator,
contract the redex and replay the force of the resulting body. With a
rigid operator, replay readback of its argument so that the resulting
spine really is normal. To read back an exposed lambda, open its body
with a fresh variable as marker, replay readback of the body and close
the binder. This step finishes a readback and does not change the stored
lambda. This distinction keeps the newly introduced variable rigid.
For the lazy algorithm the implicit readback of the exposed lambda
(`quoted.add(h)`) can be installed before the readback of its source.
For eager readback only the resulting lambda is marked done, so a call
to read back a general closure uses its force and the resulting value's
readback.

There is one more cost. While building a closure, `values.get` can
replace a binding by its previously computed result. Replay that force
separately at each affected occurrence, including under lambdas. The
lazy algorithm does this only at free occurrences in the syntax being
closed. The eager algorithm can do it on both children of each
application in that syntax. Neither traverses the stored environments
recursively during this operation. These replays therefore require at
most twice the number of source vertices per call to close a piece
of syntax. An earlier fact works for every realization, even when two
uses of one table entry represent different rigid spines.

This gives induction on completed facts, with explicit costs. There are
at most two facts per table entry. A fact performs at most one new β
step and calls fewer than 1,000 earlier facts with multiplicity. Indeed
there are at most three pieces of syntax to close (operator, argument,
body), each with at most 23 vertices, and at most ten other demands
even counting force and readback separately. Active calls supply no
unproved facts. Including a final demand on the root, a crude bound on
the length $k$ of this particular reduction is

$$
k \le 1001^{100001} < 2^{2000000} < H_6.
$$

One β step at most squares the current vertex count. Each occurrence
of the bound variable gets a copy of the operand and index shifts cost
no vertices. Thus the final count $v$ is at most $23^{2^k}<H_9$.
In a closed tree each variable uses at most $v+2$ bits, so
$v(v+2)<H_{10}$ bounds the BLC score. The argument does not bound the
length of **normal-order** reduction by $k$. It bounds the size of its
unique output.

## Two application trees at index four

Rows 30 and 39 use the [application grammar](95-application-grammar.md).
For $K[t]=λw.t$ with fresh $w$, set

    F = λx y. x (x (x K[y] y))
    A₀ = F,   Aᵢ₊₁ = F Aᵢ.

After one β step the inputs are `F F F F` and `F (F F) F`.
The grammar gives $A_i A_j \to^* A_{2^i+j}$, hence both reduce to
$A_4$. Briefly, write $f(t)=F t$. The cancellation $F K[t]\to^*K[t]$
implies inductively that $A_i t\to^* f^{2^i}(t)$, since in the step
$A_i(A_i(A_i K[t] t))$ the innermost application to $K[t]$ disappears.

By that action law the output is $λz t.M_{16}(z,t)$ with

    M₀(z,t) = z t
    Mₘ₊₁(z,t) = Mₘ(z, Mₘ(z, Mₘ(z, K[t]) t)).

Both binders are exposed by actual reductions, first of $A_4$ and then
of the positive iterate on $z$. The recursion uses capture-avoiding
substitution for $t$. Inductively the head is $z$ and all occurrences
of $t$ are in operand position, so no additional redexes arise.

Let $s$ count vertices of $M_m$ and $d$ its occurrences of $t$.
The inner expression $M_m(z,K[t])\,t$ has $s+d+2$ vertices.
The next two substitutions give

$$
s_{m+1}=s+d(s-1)+d^2(s+d+1)\le 4s^3
$$

using $d\le s$ and $s\ge3$. Consequently $2s_{16}\le 6^{3^{16}}$.
Even adding the two binders and charging every vertex the maximal
variable width gives a score below $H_6$.

## Reproduction and limits

Run `python3 score_heavy.py` from the repository root. The script holds
the complete BLC inputs, dispatches by source, and reruns the indicated
check. Positions are one-based in the candidate batch.

| Rows | Method |
|---|---|
| 24, 26 | Eager proof replay |
| 29, 37, 38, 44, 45, 47–50, 69, 70 | Lazy proof replay without cuts |
| 30, 39 | Parse the tree and compute its index |
| 46 | [Exact stack readback](../normal_size.py) |

For row 46 the stack evaluator gives **7,176,153,343,850,362,387,048,166**
bits. The checker only needs the bit length of that integer to be at
most 12,500. The other fifteen results are upper bounds. The general
replay argument applies to other short inputs meeting the same
hypotheses, but `prove(bits)` is restricted to this sample. A missed
check gives no conclusion. The quantitative arguments are mathematical
proofs with executable hypothesis checks, without formal verification.
