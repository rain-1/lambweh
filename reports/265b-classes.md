# Four types force an infinite chain below a variable

*Lambweh note 265b · [Checker](../classes265b.py) · [48-bit source 717](../results/archive50/remaining48.csv)*

**Row 717 and its 50-bit copy 768 reach a lambda but have no full β-normal form.** The proof does not estimate the enormous iteration counts inside the computation. It separates expressions that **must** return a particular kind of lambda, if they return at all, from those that may return a composition instead.

    D = λf z.f (f z)
    F = λx y.y (x D x y)
    (λx.x x) F

For any positive n take $P=\lambda z.F^{[n]}z$. We will use $n=16$ since $D D D$ gives Church sixteen. Indeed $F D F\to^* F(D D D F)$, so the source reduces to

$$
 F F\to^* \lambda y.y(F P y).
$$

## The four classes

Use closed expressions over the atoms D, F and P. The following finite derivation rules define four languages simultaneously. A space on the right means ordinary application. Take the least solution, so each membership has a finite derivation.

~~~text
 A ::= D | S | A A | W A
 S ::= F A | A S | W D | W S
 W ::= P | C | A W
 C ::= F W | W W | S W
~~~

Both inclusions $S\subseteq A$ and $C\subseteq W$ matter. The central claim concerns call-by-name evaluation to the first lambda. **If a member of a class has finite weak-head cost, compatible β steps expose one of the following heads.** Keep partial applications literally, just before contracting the last operand that would expose a lambda.

| Class | Possible heads |
|---|---|
| A | D, D A, F A |
| S | D S, F A |
| W | P, D W, F W |
| C | F W |

Here a class at the operand position means a term admitting that class derivation. For example $D W$ stands for D applied to some member of W. Crucially this table excludes the bare block P and partial squaring $D W$ in class C. Both can occur in W.

## Proof of the head restriction

Induct lexicographically on weak-head cost and the height of the class derivation. The atoms and the rules headed by F in the grammar are immediate. For each inclusion the head table of the subclass is already covered by the larger class.

In an application rule expose the operator first. Its cost is smaller than the cost of the application because one contraction is needed to consume the operand. The exposed application has cost no greater than the original by the [head-cost lemma](212a-reverse.md#why-this-grammar-proves-divergence). A bare D with one operand gives a permitted head directly. Otherwise contract

$$
 D x y\to^* x(x y),\qquad F x y\to^* y(x D x y),\qquad P y\to^* F^{[n]}y.
$$

These forced head steps strictly decrease the cost, so it remains only to derive the result class for each right hand side. [The finite check](../classes265b.py) substitutes every permitted operator shape into each application rule and verifies this by bottom-up closure. Here are the key cases.

* For $W D:S$, if W exposes $F w$ then $F w D$ gives $D(w D w D)$. The inner $w D$ has class S, so $w D w$ has class C and $w D w D$ has class S. The outer D preserves S. If W exposes $D w$ the result $w(w D)$ also has class S. On P, start at D in A and apply F positively many times, reaching S.
* For $S W:C$, a head $D s$ gives $s(s w)$ in C. A head $F a$ gives $w(a D a w)$ in C because $a D a$ is in A.
* For $W W:C$, $D w$ produces a W applied to a W, as does $F w$. The P case iterates F on a W, entering C on the first step and staying there.
* For $A S:S$ the operand s already belongs to S. In particular $F a$ gives $s(a D a s)$, with $a D a s$ in S, so the result is in S too.

In each P case for the remaining rules, F maps A into S and W into C, so the argument covers every positive block length. The checker uses sixteen. No totality assumption on the four classes is needed.

## Why this proves full divergence

For any $c\in C$ and fresh variable y, suppose $c\,y$ has a β-normal form. By normal-order standardization c reaches weak head, since it is closed. By the restriction, c reduces to $F w$ for some $w\in W$. Thus

$$
 c\,y\to^* y(w D w y).
$$

But $w D$ is in S and $w D w$ is in C. The head y is rigid. By confluence the new instance must have a normal form strictly smaller than the original one, as the argument of y. Choosing a smallest such normal form is impossible. In particular $F P$ is in C, proving the claim about the displayed source. An extra unused binder preserves this obstruction.

Run `python3 -B classes265b.py`. It checks the source, reductions and finite class transitions. The induction and strict size descent are handwritten. This gives no weak-head divergence claim about 717 itself, which reaches a lambda after only two steps.
