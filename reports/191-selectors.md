# Two selectors force each other to keep moving

*Lambweh note 191 · [Automatic test](../selectors46.py) · [Earlier tree classification](190-trees.md)*

These 46-bit programs have weak-head normal forms in four and two contractions respectively. **Neither has a full β-normal form.**

~~~text
0100010110101000000110000101111011100111000110
(λd. d d d) (λx y. y (λz. x x (y (λw. z))))

0100011001101000000110000101111011100111000110
(λd. d (d d)) (λx y. y (λz. x x (y (λw. z))))
~~~

Call the common right-hand abstraction $F$. Its BLC encoding is `00000110000101111011100111000110`. As in [note 190](190-trees.md), we can classify every binary tree of applications of copies of a single leaf. This time **only the leaf itself fully normalizes**. A four-state table also answers the weak-head question for every tree.

The erased variable $w$ rules out using the nonerasing lemma on the source. Instead we follow genuine call-by-name head steps. An infinite sequence here prevents even weak-head normalization by standardization. When we need to pass under a lambda or through a variable head, we separately justify the implication for **full** normalization. There is no η rule.

## A theorem about two symbolic reductions

Application associates left. Write $\to_h$ for the contraction of the leftmost head redex, without going under lambdas or into operands. All terms below may use free variables. Write $K(t)=\lambda w.t$ with fresh $w$ for our examples. Put

$$
 H_s(t)=\lambda v.s\,(t\,(K(v))).
$$

The proof needs only the following two reductions on distinct fresh variables.

$$
 F\,x\,y\ \to_h^+\ y\,H_{x\,x}(y),
 \qquad
 K(z)\,v\ \to_h^+\ z .
$$

Here $F$ can be any closed abstraction satisfying the first test, and $K(z)$ any fixed term template with only $z$ free satisfying the second one. Substitution for fresh variables preserves each head step of a witnessed prefix, including steps with additional operands waiting. Stop at the stated endpoint even if it acquires a further redex after substitution. These facts give the universal versions of both tests. For the displayed leaf the prefixes cost two steps and one step.

Define

$$
 G=F\,F,\qquad J(t)=F\,(K(t)),\qquad r=H_G(F).
$$

We shall prove that both $G\,G$ and $r\,r$ diverge at weak head. In particular we need to know what can appear as an argument after an arbitrarily long sequence of head contractions.

## The selector property

For each term $a$ let

$$
 Z(a)=\{z:\ \forall v,\ z\,v\to_h^*a\}.
$$

In particular $K(a)\in Z(a)$. Call $x$ a **selector** here if $x\,z\to_h^*a$ for all $a$ and all $z\in Z(a)$. We allow whole computations in $Z(a)$ because the operand handed to a selector can be an unevaluated expression. Both $Z(a)$ and the selector class are closed under taking head-step predecessors.

* $G$ is a selector since $G\,z\to_h^+z\,H_G(z)$. Likewise $J(t)$ is a selector for **every** $t$ since $J(t)\,z\to_h^+ z\,H_{K(t)\,K(t)}(z)$.
* If $s,t$ are selectors, so is $H_s(t)$. For $z\in Z(a)$ we have $t\,(K(z))\to_h^*z$, hence $t\,(K(z))\in Z(a)$. Consequently $H_s(t)\,z\to_h s\,(t\,(K(z)))\to_h^*a$. The appeal to $Z(a)$ avoids reducing a suspended operand before the head demands it.
* $r$ is a selector too. This requires a separate argument because we have no selector hypothesis on $F$. For $z\in Z(a)$ put $m=H_G(J(z))$. Then
  $$
  r\,z \to_h G\,(J(z))
       \to_h^+ J(z)\,m
       \to_h^+ m\,H_{K(z)\,K(z)}(m).
  $$
  By the previous two facts $m$ is a selector. Its operand belongs to $Z(a)$ because on input $v$ it gives $K(z)\,K(z)\,(m\,(K(v)))\to_h^* z\,(m\,(K(v)))\to_h^*a$.

## The class of reachable arguments

Being selectors alone does not force two functions to diverge when applied to each other. Use the **least** class $Y$ containing $G,r$, closed under $J(t)$ for $t\in Y$, $H_s(t)$ for $s,t\in Y$, and one-step head predecessors. Every member is a selector by the preceding calculation.

For every $x,y\in Y$, the call $x\,y$ takes at least one head step to a further call with both sides in $Y$. Inspect the construction of $x$.

| $x$ | Call reached | Justification |
|---|---|---|
| $G$ | $y\,H_G(y)$ | Both parameters of $H$ are available. |
| $r$ | $G\,(J(y))$ | $F\,(K(y))$ is exactly $J(y)$. |
| $J(t)$ | $y\,H_{K(t)\,K(t)}(y)$ | $K(t)\,K(t)\to_h^*t$, so the new first parameter of $H$ belongs to $Y$. |
| $H_s(t)$ | $s\,(t\,(K(y)))$ | $t$ is a selector, so $t\,(K(y))\to_h^* y$ and the new operand belongs to $Y$. |
| A predecessor $x\to_h x'$ | $x'\,y$ | The head step lifts with $y$ waiting. |

This proves an infinite weak-head computation for every $x\,y$ with $x,y\in Y$. The two predecessor arguments in the table certify **membership**. They never require the evaluator to step inside a suspended operand.

The first source contracts to $G\,F\to_h^+F\,r$. The second contracts to $F\,G$. In either case we reach $F\,s$ with $s\,s$ weak-head divergent. To test full normalization, apply $F\,s$ to a fresh name $y$. This is legitimate because applying a normalizable term to a fresh name preserves normalizability, as seen by normalizing the operator first. But
$$
 F\,s\,y\to_h^+y\,(\lambda v.s\,s\,(y\,(K(v)))) .
$$
A normal form requires normalizing the argument under the variable head, then the body of the lambda. That body cannot even reach weak head. Confluence rules out a normal form for the original source.

## The four-state table

Use $F,G$ for the two literal trees. State $P$ certifies a head reduction to some $F\,s$ with $s\,s$ weak-head divergent. State $D$ certifies weak-head divergence. $F,G,P$ reach weak head. In particular $F\,s$ must expose a lambda since the symbolic test for $F\,s\,y$ eventually consumes $y$. The following table certifies each product.

| Operator / operand | $F$ | $G$ | $P$ | $D$ |
|---|---|---|---|---|
| $F$ | $G$ | $P$ | $P$ | $P$ |
| $G$ | $P$ | $D$ | $D$ | $D$ |
| $P$ | $P$ | $D$ | $D$ | $D$ |
| $D$ | $D$ | $D$ | $D$ | $D$ |

Here is the remaining proof of closure. For $p\in P$ write
$$
 p\,a\to_h^+ a\,b,\qquad b=H_{s\,s}(a).
$$
Then $b\,v$ diverges at weak head for every $v$. With $a=F$ the result $F\,b$ is in $P$ since $b\,b$ diverges. With $a=G$ or $a\in P$, the result $a\,b$ takes head steps to $b$ applied to an operand, hence diverges. With $a\in D$, it already diverges. This proves the third row, including $p\,p\in D$. Together with $G\,G\in D$ and the stability of head divergence under application, this proves the first and fourth rows.

For the second row, $G\,F$ and $G\,G$ were settled above. $G\,a$ for $a\in D$ diverges after passing control to $a$. For $p\in P$ let $m=H_G(p)$. Then
$$
 G\,p\to_h^+p\,m\to_h^+m\,b
 \to_h G\,(p\,(K(b)))
 \to_h^+ p\,(K(b))\,H_G(p\,(K(b))).
$$
Here $b=H_{s\,s}(m)$ diverges on every input. Since $p\,(K(b))\to_h^+ K(b)\,b'\to_h^+b$ for some $b'$, the final expression diverges.

Finally $G$ itself has no full normal form. For a fresh name $q$, normalizing $G\,q$ would require normalizing $H_G(q)$ beneath the variable $q$ and therefore $G\,(q\,(K(v)))$ beneath a new binder. The same argument applies to every variable-headed $q$ with any list of operands. This gives an infinite path of demanded calls. Equivalently, if the original normal form existed, each traversal would pass to a strictly smaller subterm of it, below a rigid head and a lambda. The original $F$ is visibly in β-normal form. For other leaves satisfying the two symbolic tests the table rules out full normalization of every composite tree and leaves the full verdict on the leaf itself to a separate test.

## Replay and scope

~~~sh
python3 -BO selectors46.py
python3 -BO selectors46.py --panel
~~~

[The checker](../selectors46.py) infers the discard template from the first symbolic reduction. It checks the second with two distinct free variables. It then evaluates the finite table on an application tree whose leaves are all the same checked abstraction. A short preliminary search permits head contractions, opening bare lambdas for full normalization, and one optional bottom-up pass of β contractions. It reports only full divergence because these preliminary transformations need not transport the weak-head classification. A miss is inconclusive.

On the [8,207 archived inputs](188-weighted.md) the script recognizes 14 full divergence proofs. Two have size 46, two size 48 and ten size 50. These include wrappers of smaller instances. In the 46-bit [input file](../results/rankings/remaining46.csv) the two programs are data rows 18 and 35. They are rows 4 and 9 of the smaller specialist list. The argument and the table are mathematical proofs. The finite reductions and template recognition were tested in Python, without Lean verification.
