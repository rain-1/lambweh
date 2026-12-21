# A wait with 2,295,533,577,842 digits

*Lambweh note 134 · Two 49-bit programs that return six bits*

```text
0101000110100001011000000111001110011101010000010
0100010110100000100001011000000111001110011101010
```

These are the two slowest weak-head computations timed in our 49-bit sweep. Each takes a number of steps with **2,295,533,577,842 decimal digits**. Both have full β-normal form `000010`. We obtained this result first from [77 affine maps](../results/sweep/extra49.json) and a full normalization table of 81 calls. Here is a separate calculation that works directly on two integers and explains why both programs have exactly the same running time.

[Family recognizer and clock](../fixed_clock.py) · [Tests](../test_fixed_clock.py) · [General cost evaluator](../affine.py)

## The fixed point

Use capture-avoiding β-reduction without η. Count one step for each contraction on the ordinary call-by-name head spine, without sharing. Write $a^p b$ for $p$ nested applications of $a$ to $b$. For a positive integer $p$, put

$$
C=\lambda f x.f^p x,\quad F=\lambda x.x\,C\,x,\quad
I=\lambda z.z,\quad K=\lambda u.I,\quad \Delta=\lambda x.x\,x.
$$

**Theorem.** Both $(\Delta F) K$ and $(\lambda x.x\,x\,K)F$ have full normal form $K$. Their weak-head costs agree for every $p$. Each source uses $34+5p$ bits and the examples have $p=3$.

The two programs become identical in one step. The next steps, with application left associative, are

$$
F\,F\,K\to F\,C\,F\,K\to C\,C\,C\,F\,K\to^2 (C^p C)\,F\,K.
$$

Write $D_0=C$, $D_{i+1}=C D_i$. The last expression is $D_p F K$. Church numerals satisfy $\bar m\,\bar n =_\beta \overline{n^m}$ for positive $m,n$ by iterating the operation of taking the $n$th power of a function. Thus $D_i$ represents $p^{p^i}$. For $p=3$ this gives $3^{27}=7,625,597,484,987$ copies of $F$.

Now $F K\to K C K\to I K\to K$. Replacing every inner copy by its answer gives a short explanation of normalization. That evaluation order loses the timing information.

## Why the time doubles

Suppose $z$ returns the literal $K$ in $t$ weak-head steps. Then $F z\to z C z$. The first $z$ takes $t$ steps. The next two contractions give $K C z\to I z\to z$. The second $z$ costs $t$ again. Consequently $F$ acts on times by $t\mapsto 2t+3$ and preserves the exact result. The first occurrence is used as a function. Its two pending arguments leave its head computation unchanged until it exposes $K$.

The Church calculation contributes extra contractions. We can include every one of them. Represent an operator $g$ by $(a,b)$ if $g z$ returns $K$ in $at+b$ steps whenever $z$ returns $K$ in $t$ steps. For a pair $v$, let $v^{\circ p}$ denote its $p$-fold affine composition, and let $E(a,b)=(a,b+2)$.

**Exact clock.** Define $P_i$ on pairs by

$$
P_0(v)=E(v^{\circ p}),\qquad
P_{i+1}(v)=E(P_i^{\,p}(v)).
$$

In the second formula iterate the **pair transformation** $P_i$ exactly $p$ times. If $P_p(2,3)=(a,b)$, the required step count is $5+b$.

Indeed, $D_0 g z\to^2 g^p z$, giving the first formula. Also $D_{i+1}g z=C D_i g z\to^2 (D_i^p g) z$. Each application of $D_i$ transforms an operator known to preserve the result into another such operator. Induction therefore proves the second formula without evaluating $g$ early. The input $K$ costs zero. The first five steps are precisely those before $D_p F K$. This also proves head termination directly, and the exposed $K$ contains no redex.

## What was computed

| $p$ | Source bits | Head steps or digit count |
|---:|---:|---:|
| 1 | 39 | 12 steps |
| 2 | 44 | 258,296 steps |
| 3 | 49 | 2,295,533,577,842 digits |
| 4 | 54 | A digit count which itself has 154 digits |

For $p=3$, the step count begins `26282349293404890787` and ends `27960429197813426402`. The clock performs only $3^3=27$ base transformations. The [window arithmetic](../digits.py) keeps nonnegative lower and upper mantissas with a shared decimal exponent and a separate residue modulo $10^{20}$. It rounds the lower endpoint down and the upper endpoint up. The endpoints agree on the digit count and leading 20 digits. The residue gives the last 20 digits. The general affine evaluator gives the same results for both inputs, with an additional check by directed decimal rounding. No trillion-digit integer needs to be stored.

The $p=4$ row is a prediction evaluated separately on the family, outside the enumeration. We checked it at two precisions. No maximality claim follows at any size. The automatic rule recognizes only the displayed syntax and positive Church powers. The timing calculation is separate from recognizing the normal form. The proof has not been formalized in a proof assistant.

```sh
python3 fixed_clock.py
python3 -m unittest test_fixed_clock
python3 survey.py full --term 0101000110100001011000000111001110011101010000010
```
