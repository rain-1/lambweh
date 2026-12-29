# Eleven falls to five grade calculations

*Lambweh note 216 · [Automatic search and replay](../eleven46.py) · [Earlier calculation](213c-feedback.md) · [Original frontier](214-frontiers.md)*

**Specialist 11, broad row 38, reaches a lambda but has no full β-normal form.** The source is

~~~text
0100011001101000011000000111100111001111000110
(λu.u (u u)) (λx.x (λy z.x (y (x (λw.z)))))
~~~

Use call by name to the first lambda for weak head, full β-reduction without η for normalization. The old calculation found nested forms of feedback and ended with a troublesome argument list. A shorter proof is available before entering that computation. It gives a new automatic way to combine the [older max-plus arities](39b-head-invariants.md) with [symbolic grades](213-grades.md). Running it directly on BLC settles this case and **twenty additional 49-bit sources** on the two panels of note 214.

## Stop at the first binder

All the following expressions are templates. Use fresh binders and left-associative application. Put

$$
\begin{aligned}
 K(x)&=\lambda w.x, & L(x)&=\lambda y z.x\,(y\,(x\,(K z))),\\
 F&=\lambda x.x\,(L x), & D(x)&=\lambda z.F(x z),\\
 B&=L(L F),& T&=D B,\\
 J(x)&=F(T x), & U&=\lambda z.K(J(F z)).
\end{aligned}
$$

The following initial reductions from [note 213c](213c-feedback.md) are all we need. In particular $(L F)\,t\to^*D(t)$ because $F(K z)\to^*z$. Thus $F F\to^*(L F)B\to^*T$. Also

$$
 B x\to^*\lambda z.D(x(K(F z)))
$$

by using $(L F)(K z)\to^*K(F z)$ and then the same identity for $L F$. Substituting $L T$ for x uses $(L T)(K a)\to^*K(T a)$ and $D(K v)\to^*K(F v)$, giving $B(L T)\to^* U$. Therefore

$$
 F(F F)\to^*F T\to T(L T)\to F(B(L T))
 \to^* F U\to U(L U)\to K\big(J(F(L U))\big).
$$

The source takes one initial step to the left side. Weak head exists by standardization. To exclude a full normal form, by confluence it suffices to show that the closed payload $J(F(L U))$ cannot even reach weak head.

## The five calculations

Use positive-lambda grades with weights $p=1,q=2$. An application on bounds a and b has bound $\max(0,a-1,b-2)$. Give an abstraction positive grade n when for each $k\ge n-1$ its body gets at most k on a variable of grade $k+2$. Enlarging a bound is allowed. Substitution preserves a derivation when the inserted term meets the assumption on the variable. In a head redex the output bound k of the application meets the abstraction's threshold, and the argument has bound at most $k+2$. The grade therefore survives head contraction. A term at grade zero cannot expose a lambda.

Write $t:a$ here for **some β-reduct** of t having bound a. This convention is safe. We can combine the chosen reducts by reducing inside any application or abstraction. In particular each row below chooses its reductions independently of the numerical parameter under the binder. If a closed term has a reduct at grade zero it cannot have a weak-head answer. Otherwise confluence with a lambda followed by standardization would give the reduct a weak-head answer too.

Take any $x:a$. The constant wrapper $K(x)$ has bound $a+1$. The five useful estimates are

| Expression | Upper bound after local reductions |
|---|---:|
| $L(x)$ | $\max(2,a+1)$ |
| $F x$ | $\max(0,a-1)$ |
| $D(x)$ | $\max(1,a-1)$ |
| $B x$ | $\max(2,a-1)$ |
| $J(x)$ | $\max(0,a-3)$ |

1. For $L(x)$ use $y:i+2$ and $z:j+2$ with $i\ge\max(1,a)$ and $j\ge i-1$. Then $a\le j+1$. We have $K z:j+3$, $x(K z):j+1$, $y(x(K z)):j+2$ and finally $x(y(x(K z))):j$. Close the two binders.
2. Contract $F x$ to $x(L x)$. The extra unit of grade in $L x$ is paid for by the two units allowed in argument position. This works even at $a=0$.
3. For $D(x)$ take $z:k+2$ with $k\ge\max(0,a-2)$. Then $x z$ has bound at most $k+1$, so $F(x z)$ has bound at most k.
4. For $B x$ use the displayed reduction under its binder. Take $z:k+2$ with $k\ge\max(1,a-2)$. Now $K(F z):k+2$ and $x(K(F z)):k+1$. Applying D gives at most k since k is at least one.
5. The decisive reduction is $J(x)\to F(F(B x))$. Each F lowers a positive bound by one. This cancels the entire constant part of the estimate on $B x$.

This proves a family of divergence results. **$J(x)$ cannot reach weak head for any closed x with a reduct of grade at most three.** For the program in question, $U:2$ because on $z:k+2$ with $k\ge1$ we get $F z:k+1$, then $J(F z):\max(0,k-2)$, then $K(J(F z)):k$. Consequently $L U:3$ and $F(L U):2$. The family theorem applies.

An important detail is that no bound on F as a standalone function was needed. Such a bound would have to work on arbitrary operands using the fixed application rule. Instead the proof unfolds F exactly where it has an input, and keeps the grade of that input as a parameter.

## How to find these proofs automatically

The [search](../eleven46.py) starts from the original bits, with none of the names above. Each subproblem asks for a β-reduct admitting a finite upper bound of the form

$$
 \max(c, a_{i_1}+e_1,\ldots,a_{i_m}+e_m)
$$

where $c\ge0$, the offsets are integers, and each $a_i$ is the grade assumed for a variable currently in scope. A free rigid name has no such assumption. A successful answer uses one finite syntactic reduct for all parameter values.

* For a marked variable return its own parameter with offset zero. For an application, first seek bounds on both children. Subtract p from the function bound and q from the argument bound, take the maximum with zero and merge repeated variables by maximum. An identically zero function absorbs an unchecked argument.
* Under a binder introduce a fresh parameter. Its offset in the body must be absent or at most $-q$. Discard that parameter and add p to all surviving offsets. Increase a positive constant by p, and replace a zero constant by one. This suffices because the new assumption at output allowance k is $k+q$. In full mode only, a body with constant zero and no parameters also gives grade zero to its lambda. In such a derivation no variable assumption is used, since a parameter can disappear only by absorption of an unchecked argument or closing its own binder.
* **When the syntax of an application gives no bound**, try one head contraction of that particular subterm and retry there. The function, its operand and the body of a lambda may each use different numbers of contractions. Reuse earlier answers on identical syntax with the same remaining depth and scope. No circular assumption is made.

These rules either construct a grade of a reduct by congruence, or first take an explicit β-step and then do so. The full-mode zero rule prevents a head normal form, by opening any encountered zero lambda with a fresh unmarked variable. No such variable can serve as the head of a marked spine. [Note 213](213-grades.md) gives the substitution proof for this extension. Full mode can also descend through exposed top-level lambdas, turning their binders into rigid names. A full normal form of the source would require a full normal form of every body selected in this way.

The search tests the source and up to 30 successive head steps or binder openings. Each local derivation allows 24 nested contraction choices and the run has a budget of 5,000 memoized grade subproblems and 10,000 shared syntax nodes per weight pair. For $(1,2),(1,3),(1,1),(3,2)$ in that order, stop at the first full proof and rerun that pair in weak-head mode. The search makes incomplete choices, especially when it keeps a bound rather than searching for a tighter one. Failure says nothing about termination.

## Replay

~~~sh
python3 -B eleven46.py
python3 -B eleven46.py --panel
~~~

The first command checks the prefix equations, uses the earlier [grade implementation](../stack_grade.py) on the explicit hand-chosen reducts and runs regression tests plus the automatic proof from the original source. The direct search succeeds at prefix 11, after ten head contractions and opening the lambda. It uses 3,689 subproblems and 812 distinct application or abstraction nodes. The second command additionally checks the twelve [46-bit inputs](../results/round214/remaining46.csv) and 625 [49-bit inputs](../results/round214/remaining49.csv) from note 214.

| Bits | Stronger weak-head divergence proof | Full divergence only |
|---:|---|---|
| 46, specialist IDs | — | 11 |
| 49, filtered rows | 747, 870, 920, 947, 1031, 1059, 1153, 1189, 1191, 1432, 1483 | 113, 391, 637, 876, 878, 941, 943, 944, 1058 |

All entries in the last column were already known to reach a lambda. These are mathematical proofs and executable sufficient tests. The new rules have no Lean formalization here.
