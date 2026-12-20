# Five different squaring operations hiding in 47 bits

*Lambweh note 103 · A restricted identity law, then a free variable*

Five programs in the [47-bit experiment](102-deep47.md) pass the finite application test with exactly 396 closures apiece. None yields its normal form to the ordinary counter at 100,000 requests. Two passed the original 20,000-operation proof budget. Increasing it to 90,000 found the other three. Why do the proofs look so similar?

Write $D=\lambda x.xx$, $I=\lambda v.v$. The five programs are $D F$ with

$$
F x=x(x A),\qquad A=\lambda y z.B.
$$

Here are all five bodies, in [ledger](../results/branches/fixed47.json) order restricted to exponent 256. Applications associate left.

| $B$ | Does a copy of $y$ occur as an unapplied operand? | Full β-normal form in BLC bits |
|---|---|---:|
| $y\,I\,y\,(y z)$ | yes | $282\cdot3^{255}$ |
| $y\,I\,(y(y z))$ | no | $8\cdot3^{256}+3$ |
| $y(y\,I\,y\,z)$ | yes | $282\cdot3^{255}$ |
| $y(y\,I\,(y z))$ | no | $8\cdot3^{256}+3$ |
| $y(y(y\,I\,z))$ | no | $8\cdot3^{256}+3$ |

These numbers are exact and include all binders. The exact normal-order contraction counts are still open in this experiment.

## The same operation until the last argument

Suppose $Y I\to^* I$. Substitute $Y$ for $y$. In **every row**, erasing the redex $Y I$ to $I$ and using $I t\to t$ leaves $Y(Y z)$. Thus $A$ squares operators in this class by composition. The class contains $A$ itself since $A I\to^*\lambda z.I(I z)\to^* I$.

Let $S_n=\lambda u.A^n u$ for $n\ge1$, with the power denoting repeated application, so $A^2 u=A(A u)$. Each $S_n$ fixes $I$. Also $S_1$ reduces to $A$ up to renaming by opening the first binder of $A$. Squaring gives $A S_n\to^* S_{2n}$. Hence

$$
F A=A(A A)\to^* S_4,\qquad
D F\to F F\to F(F A)\to^* S_4(S_4 A)\to^* S_{256}.
$$

Indeed $S_4 A$ applies $A$ four times to $A$, reaching $S_{16}$. Four further doublings give $S_{256}$. Above, replacing $A$ by $S_1$ can be avoided by directly reducing $A A$ to $S_2$.

Now comes the crucial switch. In $S_{256}$ the input $u$ is a fresh variable. **We cannot assume $u I=I$.** Doing so would obliterate precisely the distinction that creates the two sizes.

## A second induction for the actual normal form

Work under $\lambda u$. Write $B_n$ for the normal form of $A^n u$ and $b_n$ for its bit size excluding $\lambda u$. For $n\ge1$ it is a lambda $\lambda z.C_n[z]$. The context is normal with rigid head $u$. Its hole occurs once, at the end of the rightmost argument path, beneath no further binders and never in operator position.

The claim holds for $B_1$ by inspection. To form $B_{n+1}$ substitute $B_n$ for each $y$. An applied occurrence consumes its first argument $t$, producing $C_n[t]$. Starting with normalized arguments, filling this hole cannot create a redex. The resulting head stays rigid even with more arguments. An unapplied occurrence can simply remain a lambda argument. This constructs a finite β-normal form and preserves the invariant. There is no assumption of strong normalization here. Existence of this finite reduction suffices for normal-order normalization.

Every copy keeps all its occurrences of $u$. Consequently $B_n$ contains $3^n$ copies of $u$. At $n=1$ the bit count is 25, from one binder, four applications, three references to $u$ at index one, one identity and one $z$.

For an applied occurrence, the template uses 3 bits for $u$ and 2 for the application. In its place the filled context contributes $b_n-4$ besides the supplied argument, dropping the lambda and its 2-bit hole. The change is $b_n-9$. An unapplied occurrence adds a new surrounding binder to the old $B_n$, increasing every reference to $u$ by one bit. Replacing the 3-bit variable changes the count by $b_n+3^n-3$. If $a$ of the three occurrences are applied, this gives

$$
b_{n+1}=25+a(b_n-9)+(3-a)(b_n+3^n-3).
$$

For $a=3$ this is $3b_n-2$, giving $b_n=8\cdot3^n+1$. For $a=2$ it is $3b_n+4+3^n$, giving $b_n=(n+26)3^{n-1}-2$. Restore two bits for $\lambda u$ and set $n=256$ to get the table. The additional factor linear in $n$ comes entirely from moving free references under binders.

## The automatic theorem

[fixed_iterate.py](../fixed_iterate.py) accepts $D F$ with $F x=x^r A$, $r\ge1$, and $A=\lambda y z.B$. The tree $B$ has leaves $y,I,z$ with a unique $z$ at the rightmost leaf. No identity may be an immediate operator. The parser folds the tree bottom up using just $y I\mapsto I$ and $I t\mapsto t$, and requires the result to be $y^m z$ for some $m\ge1$. These conditional rewrites are justified whenever the input fixes $I$. Taking the input to be $I$ proves $A I\to^* I$ as before.

Replace doubling by multiplication by $m$. Starting with $N_0=1$, the equation $F S_n\to^* S_{m^{rn}}$ follows from composing $S_n$ with itself $r$ times on $A$. Since $F F\to F^r A$, the output is β-convertible to $S_{N_r}$ for

$$
N_{i+1}=m^{r N_i}.
$$

The context induction applies unchanged. With $q$ copies of $y$, $h$ identities and $a$ applied copies the base is $4+5q+6h$, and the recurrence replaces 25 by this base, $3-a$ by $q-a$ and $3^n$ by $q^n$. The prover need never evaluate $N_r$ to decide normalization. Its optional size calculation stops if the iteration count exceeds 4,096. The family includes arbitrarily large $r$ even with a fixed one of the five bodies.

Run `python3 deep47.py` to replay the [six recognized inputs](../results/branches/fixed47.json), including a sixth case with $m=1$. Run `python3 -m unittest test_branches.Branches.test_fixed_iterates` to check the closed forms, compare eight successive normal forms per body with direct substitution, and test the shorter $r=1$ programs. All six already have table proofs. This second proof explains the agreement and obtains five previously unmeasured sizes.
