# Two kinds of argument at every level

*Lambweh note 120 · 45-bit case 13*

[Prover](../argument_bounds.py) · [Ledger](../results/arguments/proofs.json) · [The other two cases](118-fold.md)

The input `010001101000010110000001110000111110011011010` is $(\lambda x.xx)F$. Write out the captures of the inner lambdas.

    F x     = x (H x) x
    H x y z = y (B x z)
    B x z a = x (a z)

Use closed terms and weak-head call by name. A saturated instruction contracts the head lambda block, leaving any suffix of arguments in place. We stop at an unapplied lambda. Naming the captures preserves β-convertibility and each saturated instruction includes a head step, as in [note 109](109-stack-induction.md). Here no variable is erased. The question is whether a lambda ever appears at the front.

**Theorem.** For every $m\ge1$ replace the last line by $B\,x\,z\,a=x^m(a\,z)$, with right nesting. Then $F F$ diverges at weak head. Case 13 is $m=1$. The search also checks bodies outside this family.

## The table

Use syntactic marks $S_i$ and $T_i$ for nonnegative integers $i$. The special result $S_{-1}$ certifies divergence. An $S$ bound can be weakened to a larger index. Give $F$ mark $S_0$. An expression has $T_i$ precisely by having the form $H x$ with $x:S_i$. Keep this syntactic information. In particular we may inspect $x$ later.

For $i,j\ge0$, put $r=\max(i,j)$. These are the four application rules.

| Operator | $S_j$ operand | $T_j$ operand |
|---|---|---|
| $S_i$ | $S_{r-1}$ | $S_r$ |
| $T_i$ | $S_r$ | $S_{r+1}$ |

Two ordinary inputs save one level. One $T$ uses up that saving. Two cost one level. A result used as an input is first weakened to at least zero. Already $F F:S_{-1}$. The task is to verify the rules without presupposing that this certificate is sound.

Two further introduction rules describe intermediate closures. Write $a_e$ for an argument with index $j$ and kind $e$, where 0 means $S$ and 1 means $T$. For $x:S_i$ allow

$$
 B\,x\,a_e:S_{\max(i,j+e-1)},\qquad
 Q(x)=H\,(H x)\,(B\,x\,(H x)):S_i.
$$

These rules and the table generate finite derivations. There is no rule granting a negative index directly to a lambda.

## Checking all possible calls

**The inner closure.** Give $z$ index $j$ and kind $e$, and $a$ index $k$ and kind $d$. Then $a z$ can be used at ordinary index $p=\max(0,\max(j,k)+e+d-1)$. Applying $x$ gives index $\max(i,p)-1$. This is bounded by

$$
 \max(i+d-1,\ j+e+d-2,\ k+d-1),
$$

exactly the budget for $(B x z)a$. More outer copies of $x$ preserve this bound, even if it is $-1$. Indeed the bound is at least $i-1$, and feeding a weakened negative result to $S_0$ again gives $S_{-1}$.

**The two partial $H$ shapes.** Suppose $y$ has index $j$ and kind $e$. The table gives $H x y$ ordinary index $r+e$. On $a$ of index $k$ and kind $d$, the body $y(B x a)$ receives index

$$
 \max(j,i,k+d-1)+e-1
 \ \le\ \max(r+e,k)+d-1.
$$

The key is the $k-1$ on the left when $a$ is ordinary. Losing that saving would break the check when $e=1$ and $d=0$.

**The diagonal.** For ordinary $x:S_i$, the body $x(H x)x$ has $S_{i-1}$, exactly the budget for $F x$. For an operand $H x:T_i$ we have two genuine head instructions

$$
 F(H x)\to H x\,(H(H x))\,(H x)\to Q(x).
$$

This is why the extra closure is needed. Typing $H(H x)$ in isolation would require a third kind. We can instead study what happens when the surrounding term uses it.

**The extra closure.** For the original body the calculation is

    Q(x) a → B x (H x) (B (H x) a)
           → x (B (H x) a (H x))
           → x ((H x) ((H x) a)).

The last step is inside an operand. For exponent $m$ the final result becomes $x^m((H x)^m((H x)a))$. The first $H x$ acting on $a$ gives $S_{\max(i,k)+d}$, and further such applications preserve that bound. The outer $x$ lowers it by one. This is the required $\max(i,k)+d-1$.

## Why these checks force head divergence

Read the application rules with a $T$ operator as introductions for the partial closure $H x y$. The only other introductions for exposed values are $F,B x z,Q(x)$, all at nonnegative indices. We claim every term marked $S_i$ either has such a value derivation with $i\ge0$, or can take a head step followed by compatible contractions to another term marked $S_i$.

Induct on the marking derivation. Weakening is immediate. For an application with an $S$ operator, use the induction on that operator. A progress segment lifts to the function position without losing its first head step. Otherwise the operator has one of the four value derivations and the corresponding calculation above supplies the segment. Larger budgets are harmless by monotonicity. This covers all rules, including a negative result weakened for use in a larger expression.

Hence an $S_{-1}$ term can always make another such segment. Under a finite-return assumption the first head step decreases the weak-head cost, and compatible steps cannot increase it by [parallel substitution](109-stack-induction.md#why-these-certificates-prove-divergence). This is impossible indefinitely. The proof does not depend on doing eager evaluation of all operands.

## Automated checks

The [checker](../argument_bounds.py) accepts a more general applicative body for $B$. For all four choices of operand kinds it propagates a maximum of a constant and input indices plus integer offsets. Every application adds the sum of its two kind bits minus one to both input bounds, takes their maximum and clips at zero **except at the final result**. Each input coefficient must lie below its target coefficient. The constant must lie below the target at zero indices. These are sufficient inequalities over every tuple of natural indices.

For $Q(x)a$ the search contracts the head first and then searches along a bounded sequence of compatible reductions with $x,a$ opaque. It treats $H x$ as a $T$ input and checks both kinds of $a$. The exponent family needs three contractions, though the size of the expression and the depth of the last contraction grow with $m$. The mathematical statement is unrestricted. The implementation uses a size cap and checks at most twenty contractions.

    python3 argument_bounds.py
    python3 -m unittest test_argument_bounds
    python3 test_argument_bounds.py

The last command substitutes every ordered applicative body of up to five leaves over $x,z,a$ into the innermost binder. Of 3,873 programs, **616** pass the proof, including bodies which omit variables. A separate bounded evaluator on these 616 found 112 stack pumps and five loops. It hit size limits on 497 and step limits on two. The proof applies to those 499 as well. The tests also generate exponents 1 to 12. These checks measure reach within one chosen grammar. They do not measure the fraction of all divergers accepted.
