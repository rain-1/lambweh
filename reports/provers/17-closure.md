# 17 · Prove closure before computing the exponent

[Guide](README.md) · [Application families](../../tower_induction.py) · [Fixed iterates](../../fixed_iterate.py) · [Symbolic counter](../../swap_size.py)

**Result.** Prove existence of a full β-normal form by showing that application preserves a class of normalizable values. Sometimes the same proof leads to an exact bit count. Throughout, $X^n y$ denotes $n$ nested applications of $X$ to $y$. No η rule is used.

## A class where growing the word makes progress

Start with positive Church numerals $\bar n=\lambda f x.f^n x$. For every nonempty finite list of admitted values add $R_u=\lambda x.x\,u_1\ldots u_k$. The recognizer can first check application trees in the list entries recursively. Why may it then accept **any** application tree of these values?

Normalize the two children by induction on the tree. Combine the two results as a left-associated word. Replace the first two letters by the corresponding right-hand side, keeping the suffix.

| Pair | Replacement | Reason |
|---|---|---|
| $\bar n\,\bar m$ | $\overline{m^n}$ | Iterate raising a function to its $m$th power |
| $\bar n R_u$ | $R_{u^n}$ | Append the list $n$ times |
| $R_u v$ | $v\,u_1\ldots u_k$ | Supply the new head with the stored arguments |

Numerals have rank zero. Give a list constructor rank one above the maximum rank in its list. Count letters by rank, highest first. No rule raises the maximum rank. The first two delete a rank-zero letter while preserving higher counts. The third replaces one constructor by strictly lower ranks. The vector decreases lexicographically to a single value even when the word grows. Positivity matters since zero iterations can give an identity outside these rules.

For $D=\bar2$, $A x=x D$, $F x=x A$, compare $F F F F$ with $F(F F F)$. Since $F F\to^* A A\to^* D D\to^*\bar4$, both reach $\bar4 A A A$, then $D D D D D A$. The five numerals combine to $2,4,16,65536,2^{65536}$. The final list contains $2^{65536}$ copies of $D$. Its size is exactly $4+18\cdot2^{65536}$ bits. **The termination proof never needs this number.**

A separate rule recognizes $D x y=y^p(x y)$ with positive $p$ and $T_r=D^r D$. Induction gives $(D^r t)y\to^* y^{pr}(t y)$, hence $T_r D\to^*T_{pr+1}$. [Note 113](../113-right-application.md) derives the final application to $A$ and checks both methods against [application tables](16-calls.md).

## When a conditional identity stops being true

[The fixed-iterate matcher](../103-fixed-iterate.md) looks for $(\lambda x.xx)F$ with $F x=x^r A$, $r\ge1$, and $A=\lambda y z.B$. Require a tree of $y,I,z$ with a unique rightmost $z$ and no identity in immediate operator position. With $I=\lambda v.v$, fold $y I$ to $I$ and $I t$ to $t$. Accept only a result $y^m z$, $m\ge1$.

The first fold is conditional on the input fixing $I$. Taking $y=I$ proves $A I\to^* I$. Thus $S_n=\lambda u.A^n u$ also fixes $I$ and $A S_n\to^* S_{mn}$. Since $S_1$ reduces to $A$ up to renaming, $F F\to F^r A$ is β-convertible to $S_{N_r}$ where

$$
N_0=1,\qquad N_{i+1}=m^{rN_i}.
$$

Now $u$ is a **fresh variable**. Folding $u I$ would be wrong. Instead induct on $n\ge1$. The form of $A^n u$ is $\lambda z.C_n[z]$ with rigid head $u$ in the body and one terminal hole on the right, under no further binder. Each applied copy consumes its first normalized argument by filling that hole. This cannot create a redex. Unapplied copies remain lambda arguments. This proves normalization and preserves the invariant.

Let $q$ count copies of $y$, $a$ the applied copies and $h$ identities in the original body. Excluding the outer $\lambda u$, the size satisfies

$$
b_1=4+5q+6h,\qquad
b_{n+1}=b_1+a(b_n-9)+(q-a)(b_n+q^n-3).
$$

An applied copy loses a binder and its hole, replacing a variable and an application. An unapplied copy moves all $q^n$ free occurrences of $u$ one binder deeper. Restore two bits for $\lambda u$. For $B=y\,I\,y\,(y z)$ and $r=2$, the fold gives $m=2$, hence $N_2=256$. With $a=2,q=3,h=1$ the answer is $282\cdot3^{255}$ bits.

## Reusing a calculation with different free variables

In [the swap example](../122-swap.md), $G x y z=z(x(x y))$, $U(x)=G x$, $C(x)=\lambda z.zx$. Words end in $G$ or a neutral. Applying $C(x)$ to $y$ requests $y x$. Applying $U(x)$ to $y$ requests $C(x(x y))$. A neutral quotes its new operand. Quote $C$ directly and open $U$ on a fresh variable. Each finite derivation justifies its own answer.

Cache by constructor strings with neutral payloads treated as slots $A,B$. Track nodes $n$, bits $s$ and free occurrences $f$ using six coefficients.

$$
n=c+l n_A+r n_B,\quad
s=d+l s_A+r s_B+p f_A+q f_B,\quad
f=l f_A+r f_B.
$$

Compose by substitution. Each binder adds one bit per free occurrence moved under it. When binding a temporary right slot, charge $2r+q$ bits for its variables, remove it from the free count and increase the left lift coefficient by $l$. This refines [neutral templates](08-neutral.md). A cached bit count without lifts would silently give wrong answers.

## Replay and limits

```sh
python3 -m unittest test_tower_induction.Towers.test_independent_halts test_tower_induction.Towers.test_ladder test_branches.Branches.test_fixed_iterates test_return_bounds.ReturnTests.test_size
python3 swap_size.py
```

The recognizers can miss normalizers. The optional fixed-iterate size pass stops above 4,096 iterations. Size and [ordinary reduction cost](../106-runtime.md) require separate arguments.

### A different use of the identity

The [ordinal auditor](../../ordinal.py) uses a related test in the opposite direction. A valid notation $t$ exposes a well-founded tree when applied to rigid constructors $L,S,Z$ for limit, successor and zero. Replace all three by $I$. At zero the result is $I$, and a successor $I u$ inherits its child's weak head. At a limit $I f$, the zero branch $f\,\bar 0$ returns by induction, so its operator $f$ must return too. Thus **every left prefix of $t\,I\,I\,I$ must reach weak head**. [Note 97](../97-ordinals.md) uses lookup and flow to reject a candidate when one prefix provably diverges. Passing this test leaves validity open. For instance $t=I$ passes but $I L S Z$ exposes a limit with two arguments.

### What can we forget about a layer?

Two programs from the [48-bit sweep](../130-sweep.md) illustrate different ways of computing an exact normal form without counting the steps. Use $I$ as the base layer and write $y^p x$ for repeated application.

* For $T_p=\lambda x y.y^p x$, the action of layer $i$ on layer $j$ is an index $f(i,j)$. Each recursive application decreases $(\max(i,j),j)$ lexicographically. [Note 131](../131-reversed-parity.md) derives a parity law on a band around the diagonal. The [recognizer](../../reverse_iterates.py) reads $p$ and returns the exact index and bit size, including the small exceptional powers.
* For $B_p=\lambda x y.x(y^p x)$, a positive layer applied to any layer gives $I$. Induct on the maximum and then the sum of depths. Application to a bare constructor can observe whether the operator has depth one. [Note 132](../132-identity-layers.md) gives the complete six-state table. The [prover](../../identity_layers.py) also tracks the class of a lambda-bound argument through its body. An absent entry stops the inference. Only the identity class issues a verdict.

Both rules are available in the ordinary search and replay path. The second proves identity even for programs whose first lambda takes a 5,100-digit number of steps to expose.

```sh
python3 -m unittest test_reverse_iterates test_identity_layers
```
