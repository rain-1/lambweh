# How expensive is one step back from the 44-bit mystery?

*Lambweh note 177 · [Lean proof](../formal/census/Inverse.lean) · [Application to the census](../formal/census/Delta.lean)*

The 44-bit exception in [note 175](175-verifying-44.md) is

    01000110100001100110000111000000111100111010
    M = (λd. d d) (λx. x (x (λy. x (λz. λw. y (z w)))))

**Sharp one-step theorem.** If $t\to_\beta M$ in a single contraction anywhere, $|t|\ge 50$. This even allows open predecessors. The closed program $(\lambda x.x)M$ has size exactly 50 and contracts to $M$.

Why ask this? A classifier that shrinks programs recursively can accidentally inherit its previous exceptions. At 45 bits an immediate contraction to $M$ would break the induction. An exhaustive search through inverse substitutions seems unattractive because a discarded argument can be arbitrarily large. A bound on the amount of sharing is enough.

## Pricing the copies

Use pure β-reduction under arbitrary contexts and the BLC bit size with zero-based indices. A variable $i$ costs $i+2$, an application or lambda adds two. Write $a{\uparrow}k$ for raising the free variables of $a$ by $k$. The upcoming calculation concerns a **single** substitution with argument $a$. At depth $k$ within the redex body the substituted variable costs $k+2$.

Suppose a subtree $u$ of the result is one whole copy of the argument. Its contribution to the increase from body size to result size is $|u|-(k+2)$. It can only be such a copy if $u=a{\uparrow}k$. Define $S(a,k,u)$ as the positive part of that saving if equality holds, and zero otherwise.

Define $G(a,k,u)$ as the maximum of $S(a,k,u)$ and the following alternative.

| Shape of $u$ | Alternative |
|---|---|
| Variable | $0$ |
| $\lambda v$ | $G(a,k+1,v)$ |
| $v\,w$ | $G(a,k,v)+G(a,k,w)$ |

This is a maximum over disjoint candidate copies. Selecting a whole subtree precludes charging again for any occurrence inside it. The two sides of an application can both contribute. The argument $a$ is fixed throughout the calculation.

**Lemma.** For a body $b$ with the substituted slot at index $k$, write $u$ for the result of substitution and removal of that slot. Then $|u|\le |b|+G(a,k,u)$.

Induct on $b$. For the distinguished variable use the whole-copy price. A variable below the slot is unchanged and one above it loses one bit. Under a binder increase $k$. At an application add the two induction bounds. Both structural cases use the alternative in the table. Dropping savings from decremented indices can overestimate the gain, which is safe here.

## A finite test for infinitely many arguments

For every subtree $v$ at depth $k$ in a proposed contractum $u$, lower the free variables of $v$ by $k$, using truncated subtraction. Collect the resulting terms. This may give spurious guesses, but it contains **every argument with a matching copy**. Lowering inverts raising on the image of raising, including below local binders. Any absent argument therefore has gain zero.

Fix a desired gap $0\le g\le 6$. At the proposed redex site test

$$G(a,0,u)+g \le |a|+4$$

for every guessed $a$. An absent argument satisfies the inequality automatically since every term costs at least two bits. The lemma gives

$$|u|+g \le |b|+|a|+4 = |(\lambda.b)\,a|.$$

The four bits pay for the application and lambda removed by the contraction. Repeat the test at every possible site in the target, resetting the depth at each site. A surrounding context contributes the same cost on each side. Induction on the one-step β derivation proves the desired global bound.

Six is the largest possible gap for any target because of the identity wrapper. For $M$ the test succeeds at six. Lean checks the finite calculation by kernel reduction. The unbounded quantifier over predecessors is discharged by the general theorem.

## What this buys

For full normalizability, a reduction step preserves the answer in both directions by confluence. Every strictly shrinking path to $M$ must start at size at least 50 because its **last** step already needs that much space. This removes one obstruction to reusing the 44-bit census at 45. A classifier can also descend into a subterm without taking a β-step. For example $\lambda.M$ already costs 46 bits, so those cases require a separate argument.

This bound gives no answer to the normalization of $M$. A path that first increases size can evade it. Failure of the price test at a proposed gap would likewise give no witness of a cheap predecessor.

## Replay

After [building the 44-bit imports](../formal/census/README.md), run `bash next.sh build` in the [45-bit workspace](../formal/census/README.md#extending-the-replay-to-45-bits). In `Scan.Inverse`, `bound` is the substitution lemma, `absent` excludes unlisted arguments, `predecessor` is the general theorem, `test` checks $M$, and `minimum` and `sharp` give the two bounds. None of these proofs uses native decision.
