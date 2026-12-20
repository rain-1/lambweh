# All 261 children ask the same question

*Lambweh note 104 · Case 22 in the [original 45-bit panel](../results/grammars/remaining45.csv)*

`010001101000010110000001111000011110011101010` reaches a lambda in 24 call-by-name contractions. Continuing under lambdas takes the cumulative count to 2,564. The result is a variable applied to 261 arguments. Their own heads have 257 different triples of binder count, head variable and arity.

**Proving that any one of the 261 arguments has a full β-normal form would prove the same for the entire program.** Conversely divergence of any one settles the whole program negatively. The 261 arguments need not have equal normal forms or equal reduction costs. The full verdict is open.

## Why the difficult implication holds

Write $N(t)$ for existence of a full β-normal form and take all application left associatively. Use these abbreviations with the lambdas quite literal, with no η rule.

$$
D=\lambda x.xx,\qquad
F x=x(H x)x,\qquad
H x=\lambda u v.x(\lambda a.u(v a)).
$$

The input is $D F$. After exactly 24 contractions we have

$$
\lambda y.F T,\qquad T=\lambda a.L(y a).
$$

Here $L$ is a closed term, spelled out in the [factor certificate](../results/branches/factors.json). It occupies 2,688 bits before sharing. There are two independently checkable features of this factor.

* $L$ is a lambda. Opening its binder on a fresh variable $b$ exposes $b$ with 259 arguments and no further lambdas, after 2,537 contractions inside the binder.
* The entire residual is nonerasing. Consequently if it normalizes, so must its subterm $L$, by the λI theorem of [note 34](34-nonerasing.md).

Set $R=H T$. Two contractions inside the outer lambda give

$$
F T\to T R T\to L(y R) T.
$$

Including the application of $L$, this accounts for $24+2+1+2537=2564$. Opening $L$ with $y R$ in place of $b$ leaves $y$ at the head with **one** argument $R$, then the 259 arguments from $L$, then $T$.

Suppose $N(L)$. Substituting a normal variable spine for a free variable in a normal term creates no redex, even if the variable occurs in operator position. Thus $T$ normalizes. So does $R$, since it reduces under its binders to $\lambda u v.L(y(\lambda a.u(v a)))$. Now $y R$ normalizes to a variable spine, so $L(y R)$ normalizes with rigid head $y$. Its last argument $T$ is safe. This proves

$$
N(D F)\iff N(L).
$$

Exactly the same argument works for every closed nonerasing $L$ whose action on a fresh variable reaches a rigid head without opening another binder. The arity may be arbitrary. No proof of $N(L)$ is needed to establish the equivalence.

## Where the other 259 copies occur

Number the arguments $C_1,\ldots,C_{261}$ from the left. We just proved $C_1=R$ and $C_{261}=T$. Both contain $L$ under binders. For every $2\le i\le260$, head reduction of $C_i$, through any leading lambdas, reaches a variable whose first suspended operand is **the very same closure** as $C_1$. This finite observation is checked for each row in the [child ledger](../results/branches/children45.csv). The implementation compares object identity before performing any abstraction of binder names. No inference from the similarity of head statistics is needed.

Hence $N(C_i)$ implies $N(R)$ for every middle child, because a variable cannot discard an operand. For either endpoint, normalization implies $N(L)$ by nonerasure. In the other direction $N(D F)$ implies normalization of every argument. This closes all 261 equivalences.

## An exact square and an exact runtime identity

Suppose the answer is finite. Write the normal form of $L$ as $\lambda b.E$, let $m$ count occurrences of its parameter in $E$, and let $c$ be the full normal-order cost of $L$. Two quantities about the original program now follow without inspecting any other part of $E$.

$$
\begin{aligned}
\text{occurrences of the outer }y &= (m+1)^2-1,\\
\text{ordinary full β-steps} &= 24+(m+2)(c+2).
\end{aligned}
$$

Indeed $T$ normalizes to $\lambda a.E[b:=y a]$, costing $1+c$. The corresponding $R$ normalizes to $\lambda u v.E[b:=y(\lambda a.u(v a))]$, costing $2+c$. Each contains $m$ occurrences of $y$. In $L(y R) T$ the factor produces $m$ copies of $y R$, and the final $T$ supplies $m$ more occurrences of $y$. Thus the count is $m(1+m)+m$.

For the cost, normalizing the body of $L$ with a variable spine in place of $b$ follows exactly the original contractions outside the substituted spines. To see this, treat each such spine as an atom. Its head is rigid, so it never consumes an argument. Normal order only enters its contents when it reaches a permanent variable head. At that point its copy can no longer be duplicated or discarded. Thus we charge $c$ for the original contractions and the cost of the spine's contents once per surviving occurrence. Starting after the 24-step prefix, pay two contractions to reach $L(y R) T$, then $1+c$ for the application of $L$ and its body, $m(2+c)$ for the copies of $R$, and $1+c$ for $T$. The test checks the identities on nine smaller choices of $L$.

## Automatic factor search

[rigid_factor.py](../rigid_factor.py) searches the weak-head residual for closed factors $Q$. It checks nonerasure and replaces all occurrences of one candidate by an opaque atom. It normalizes the surrounding expression, requiring every application of the atom to have a first operand that normalizes to a rigid head. Bare uses are allowed. A separate bounded probe checks that $Q$ exposes its first parameter with no intervening binder.

The sufficiency proof is induction from the leaves of the resulting symbolic normal form, assuming $N(Q)$. Ordinary variable heads stay rigid. A bare atom normalizes. At an applied atom the first operand becomes a normal variable spine, so the probe guarantees a rigid result by substitution into the normal form of $Q$. The remaining arguments already normalize by induction. Necessity follows from selecting the original occurrence of $Q$ in the nonerasing residual. This gives a reusable reduction between decision problems. An unsuccessful search leaves both untouched.

The search found three equivalences on the remaining 45–46 panels, including two different 140-bit factors at 46. The application table did not decide those factors. For case 22 the symbolic normalization takes three contractions and checks three uses of $L$. The factor has a longer encoding than the original program. Its benefit is that it isolates the common dependency.

Run `python3 rigid_factor.py` and `python3 -m unittest test_return_fan.Factor`. [Note 105](105-return-fan.md) takes a different route through the fourth child to bound the height and size of any finite answer.
