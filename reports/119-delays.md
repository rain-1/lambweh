# How far is a variable from the root?

*Lambweh note 119 · 45-bit case 12 and 46-bit case 53*

[Proof search](../argument_bounds.py) · [Ledger](../results/arguments/proofs.json) · [Frontier accounting](118-fold.md)

The two inputs are

    010001101000010110000000011111001100111101010
    0100011010000101100000000111110011001111011010

Both reduce in one step from $(\lambda x.xx)F$ to $F F$. The difference is in the last letter of the body.

    F x        = x (H x) x
    H x y z a  = x (a (y a))       at 45 bits
    H x y z a  = x (a (y z))       at 46 bits

At 45 bits $z$ is discarded. At 46 it gets used, but only after passing through three argument positions. We can put a price on that distance.

## A theorem for arbitrary bodies

Use ordinary weak-head call by name on closed terms, stopping as soon as a lambda is exposed. Take $H\,x\,y\,z\,a=M$, where $M$ is an application tree over these four variables. It may omit or duplicate variables. Charge **one for a left edge and two for a right edge**. Require every occurrence of each variable to have at least the following cost from the root of $M$.

| Variable | Minimum required | 45-bit minimum | 46-bit minimum |
|---|---:|---:|---:|
| x | 1 | 1 | 1 |
| y | 5 | 5 | 5 |
| z | 4 | absent | 6 |
| a | 3 | 3 | 3 |

**Then $F F$ diverges at weak head.** So does any expression receiving grade zero below. In particular these programs cannot have full β-normal forms. The path test is a single traversal. A subtree entirely below cost five may be replaced by any other applicative tree over the variables, giving an infinite family.

## Why the prices work

Write $h(x)=H x$ for the nested lambda capturing $x$. Generate expressions from $F$, $h(x)$ and application. Use the following grades, where lowercase letters on the right denote the grades of the corresponding arguments.

    F                 1
    H x               max(1,x) + 2
    H x y             max(1,x,y−4) + 1
    H x y z           max(1,x,y−4,z−3)
    u v otherwise     max(0,u−1,v−2)

Read the three partial $H$ shapes as closures **after** binding the displayed arguments. Applying $h(x)$ to $y$ takes a head contraction to the second closure, and similarly for the third. Keep the environment even if a field is unused. Every exposed value has positive grade. Each of these two transitions stays within the ordinary application bound on the last line. For example $H x y$ has grade at most $\max(0,g(H x)-1,y-2)$ because $y-3\le y-2$. The entry checker may thus contract partial applications in place before assigning their grades. A finite series of such compatible contractions preserves existence of weak head.

Now put $r=g(H\,x\,y\,z)$. The path test implies

$$
g(M[x,y,z,a])\le\max(0,x-1,y-5,z-4,a-3)=\max(0,r-1,a-3).
$$

This follows by propagating the ordinary application bound along each path. The **third unit** on $a$ is better than the ordinary price of two. It will pay for a fresh $H$ in the hardest case.

## The exceptional operator

We must prove $g(F v)$ bounds a reduct when $v$ is a value of grade $i$. The required bound is $\max(0,i-2)$. Instantiating the general application estimate twice in $v(h(v))v$ would give $i-1$ for large $i$. Instead inspect the shape of the value. In each row start by contracting $F v$.

* **$v=F$.** The result $F(h(F))F$ has grade zero, since $h(F)$ has grade three and $F(h(F))$ has grade one.
* **$v=h(x)$.** The result is $H\,x\,h(v)\,v$. Its grade is $\max(1,x,i+2-4,i-3)=i-2$.
* **$v=H x y$.** The first application gives $H\,x\,y\,h(v)$ of grade $\max(i-1,i+2-3)=i-1$. Applying it to $v$ and contracting the saturated $H$ gives grade at most $\max(0,i-2,i-3)$.
* **$v=H x y z$.** Contract $v(h(v))$ first. The improved estimate gives grade at most $\max(0,i-1,i+2-3)=i-1$. Applying the result to $v$ gives grade at most $\max(0,i-2)$.

The second row explains exactly why $y$ must cost five. In that row it receives an argument of grade $i+2$, and the result budget is $i-2$.

## Making the argument safe for lazy evaluation

The grades concern syntax. We need to justify using the value of an operand in the exceptional case. Here is a precise induction. If an expression has finite weak-head cost $d$, it has a compatible reduction to a value of no greater grade, beginning with a head contraction whenever the expression is not already a value. Use the original nested lambdas, so that $h(x)$ is already a value. Measure cost in ordinary head β-steps.

Induct on $d$. A value is immediate. Otherwise write the term as $u\,t$. If $u$ is not a value it must return in fewer than $d$ steps. Apply the induction to $u$ in place. The first step is a head contraction of $u\,t$. Subsequent compatible reductions cannot increase finite head cost by the parallel substitution argument in [note 109](109-stack-induction.md). The new application has no higher grade by monotonicity of the ordinary bound. Apply the induction again at smaller cost.

For a value operator the only saturated cases are $H\,x\,y\,z$ and $F$. The first was checked by the path estimate. In $F t$, take the head step to $t(h(t))t$. A finite return forces $t$ itself to return in fewer than $d$ steps. Use its induction conclusion to reduce **all three copies** compatibly to the same value $v$. Now the four rows apply and the resulting expression has smaller finite cost than the original. This proves the induction. In particular $F F$ has grade zero, which precludes a return.

## Reproduction and limits

    python3 argument_bounds.py
    python3 test_argument_bounds.py
    python3 -m unittest test_argument_bounds

The second command generates every ordered binary application tree with one through five leaves labelled by $x,y,z,a$. Of 15,764 bodies, 1,493 meet the test. On these accepted terms a separate evaluator with limits of 32 steps and 500 nodes detected 531 growing stacks and one exact loop. It reached a size limit on 959 and a step limit on two. The bounds above prove divergence for all 1,493. The direct evaluator is a check for contradictions, and running out of resources carries no proof weight.

There is no assertion that these prices are optimal. The nearby 46-bit body $x(z\,a\,y)$ puts $y$ at cost three and escapes the test. [Case 13](120-bridge.md) has a different obstacle, a lambda nested inside the body.
