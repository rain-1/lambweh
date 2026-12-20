# Three open programs become one finite-round problem

*Lambweh note 124 · Rows 11, 12 and 13 of the [45-bit input file](../results/arguments/remaining45.csv)*

**These three full-normalization questions remain open.** Here is an exact reduction of each to a tree of finite calculations. A single round cannot diverge. The issue is the existence of an infinite path of rounds.

    11  010001101000011000011100000011100111001111010
    12  010001101000011000011100000011110011100111010
    13  010001101000011000011100111000000111001111010

All three are $(\lambda x.xx)F$. Write $b(u)=B u$, $h(u)=H u$ and

$$
 F x=x(h(x)),\qquad h(x)y=x^m(b(y)),\qquad
 b(u)v=\lambda a.\pi(u,v)(a).
$$

Here $\pi$ is a composition word read from the outside in, and $m$ means repeated application.

| Row | $m$ | $\pi(u,v)$ |
|---|---:|---|
| 11 | 1 | $v\circ v\circ u$ |
| 12 | 1 | $u\circ v\circ v$ |
| 13 | 2 | $v\circ u$ |

Use full β-normalization without η. All binders are used. Thus every reduct of a normalizable source is strongly normalizing by [note 34](34-nonerasing.md).

## Removing the last self-application

Set $P=h(F)$ and $Q=h(P)$. Each source reaches $P Q$. Keep trees over $N$ (a rigid neutral), $Q$, unary $b,h$ and ordinary binary composition. A composition word denotes the function that applies its letters from right to left to one fresh argument. A multi-letter word is represented as a single abstraction irrespective of how its concatenation tree is parenthesized.

We first compile $Q$ to a template on one opaque input. The following action rules compute a result tree and can also emit child normalization demands.

* $N$ acting on $v$ returns $N$ and emits $v$. A rigid application needs its argument normalized. We keep that task separately.
* $b(u)$ acting on $v$ returns $\pi(u,v)$.
* $h(u)$ acting on $v$ starts at $b(v)$ and acts with $u$ exactly $m$ times.
* A composition acts with the right child first and the left child second. Accumulate all emitted demands.
* $Q$ acting on $v$ substitutes $v$ into its compiled template.

To justify that last clause, $P(t)=F^m(b(t))$. The first application of $F$ gives the word $w=\pi(t,h(b(t)))$. For $m=1$ that is the answer. For $m=2$, act with $w$ on $h(w)$. Call this calculation $\Phi(t)$.

The desired template is $\Phi^m(b(X))$ with $X$ opaque. For the two $m=1$ rows no action on $X$ is requested. For the $m=2$ row, $\Phi(t)$ acts first with $t$ on $h(w)$, then with $h(b(t))$ on the result. If $t=b(X)$ the first action is just composition building. The second acts twice with $b(t)$, starting from a $b$-wrapped argument. Thus its result is a composition whose outer letters are all $b$-wrapped, since $t$ itself starts with $b$. They can perform the first action of the next $\Phi$ without inspecting their payloads. Its second action again uses only $b(t)$ as an operator. This proves that the template is finite and independent of $X$. It contains no $Q$.

Now every action terminates by structural induction on its operator. In particular the $h$ rule may make the argument much larger but uses only its strict child as operator each time. The initial tree is $\Phi(Q)$ and can use the completed template.

## What remains to prove

A terminal neutral needs no further work. For any other tree act on a fresh $N$. Put the result and all emitted demands into the next generation. A tree has a normal form **if and only if** its tree of demands is finite.

For the forward implication work with concrete representatives, remembering the arguments in each rigid spine. Opening the outer abstraction means inspecting its body with the binder renamed fresh. This decreases syntax size without increasing the maximum remaining β-length. The subsequent action rules are β-contractions and visits to subterms, possibly inside contexts. Each emitted demand is the actual argument of a rigid application. Pending rigid arguments already accounted for can be ignored in later visits. Thus every branch decreases the lexicographic measure of maximum remaining reduction length and term size, using the concrete body and its reducts. Finitely many children per round then give a finite tree.

Conversely, induct from the leaves. The emitted demands normalize every operand dropped from a rigid spine. A normal form for the resulting tree therefore supplies a normal form of the body after restoring these operands. Abstract the fresh variable again. This also explains why equal neutral placeholders may stand for different variables. No test distinguishes them or substitutes for a rigid head.

**A whole class of terminal obligations.** If the tree has no $h$ or $Q$, give it rank equal to the largest number of $b$ nodes on a path. Acting on $N$ at positive rank $r$ produces only results and demands of rank at most $r-1$. Indeed each outer $b(u)$ contributes copies of its strict child $u$ and the argument computed so far. Neither can exceed that bound. An $N$ emits the current argument and restarts at zero. At rank zero a composition of neutrals emits only neutrals on this input. This proves full normalization of every such tree, including words with unrestricted duplication.

## Measurements

The [experiment](../composition_rounds.py) builds a shared graph and deduplicates demands. It skips the proved terminal class and never expands the same tree twice. The counts below are newly seen unresolved trees, excluding previously seen ones. A repeated node on a path would require a separate cycle check. The experiment issues no verdict even if a queue empties.

| Round | 11 | 12 | 13 |
|---:|---:|---:|---:|
| 0 | 1 | 1 | 1 |
| 5 | 2 | 9 | 1 |
| 8 | 1 | 25 | 1 |
| 11 | 7 | 121 | 1 |

Run `python3 composition_rounds.py` to verify all three source encodings and reproduce the first twelve frontiers. The number of nodes or the apparent growth of a frontier alone gives no lower bound for future generations. The open problem is to control the occurrences of $h$ and $Q$ that survive the rank argument.
