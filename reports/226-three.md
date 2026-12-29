# A comparison test inside a diverger

*Lambweh note 226 · [Symbolic certificate](../three226.py) · [Panel](../results/round218/remaining46.csv)*

**46-bit specialist 3, broad row 15, diverges at weak head** and hence has no full β-normal form.

~~~text
0100010110101000000101011001100011100111010110
(λu.u u u) (λx y.y (y (λz.x)) (x y) x)
~~~

Use call by name to the first lambda, without η. Write $K(t)=\lambda z.t$ with a fresh binder. The right operand is F, so

$$F\,a\,b\to^* b\,(b\,K(a))\,(a\,b)\,a.$$

Define $W_0=F\,K^3(F)$ and $W_{i+1}=F\,K^2(W_i)$. A return from $F\,F\,W_i$ will force $F\,F\,W_{i+1}$, possibly with further arguments. The interesting part is that the Ws themselves implement **strict comparison** when one argument is wrapped as a constant.

## The table

All equalities in this table are reductions from left to right, allowing contraction anywhere.

$$
\begin{aligned}
 W_i\,K^2(F)&\to^* W_i,&W_i\,K^3(F)&\to^* F,\\
 W_i\,K^2(W_j)&\to^* F,&
 W_i\,K(W_j)&\to^*\begin{cases} W_i&i>j,\\ F&i\le j,\end{cases}\\
 W_i\,W_i&\to^* F,& W_{i+1}\,W_i&\to^* F.
\end{aligned}
$$

Write $W_i=F\,a_i$. For any a the expressions $F\,a\,K^2(t)$ and $F\,a\,K^3(t)$ reduce to $t\,a$ and t respectively. This proves the first line. For the double wrapper with $W_j$ one gets $W_j\,a_i$. At zero use the first line, otherwise interchange indices and decrease i, inducting on their sum.

A single wrapper gives $W_j\,(a_i\,K(W_j))\,a_i$. At zero this becomes $W_j\,K^2(F)\,K^3(F)\to^* F$. For positive i it becomes $W_j\,K(W_{i-1})\,a_i$. By induction on the sum, if $j>i-1$ this gives $W_j\,a_i\to^*F$. Otherwise it gives $F\,a_i=W_i$.

For $W_0\,W_0$ expand once to obtain $W_0\,(W_0\,K^4(F))\,K^2(F)\,K^3(F)$. The inner call returns $K(F)$, and $W_0\,K(F)\to^*F\,K^2(F)\,K^3(F)\to^*F$. Applying the last two arguments again gives F. Now for positive i,

$$
 W_i\,W_j\to^* W_j\,W_{i-1}\,K(W_{i-1})\,K^2(W_{i-1}).
$$

First take $j=i-1$, using the preceding diagonal. Then take $j=i$, using the adjacent pair just proved. In both cases the first two factors reduce to F and the rest gives $W_{i-1}\,K^2(W_{i-1})\to^*F$.

## Finite symbolic proof of the return

Write $s\leadsto t$ when s reduces to t with any list of trailing arguments. The certificate checks these five rows. In the last row n is arbitrary.

| Start after $F\,F$ | Demanded after $F\,F$ | Distinct application checks |
|---|---|---:|
| F | $W_0$ | 51 |
| $W_0$ | $W_1$ | 51 |
| $W_1$ | $W_2$ | 81 |
| $W_2$ | $W_3$ | 103 |
| $W_{n+3}$ | $W_{n+4}$ | 52 |

Here are the exact rules of the finite proof. A digit d alone denotes $K^d(F)$, and d followed by a word v denotes $K^d(F\,v)$. X denotes the opaque $a_n$. Thus `0222X` denotes $W_{n+3}$ and `00` denotes $F\,F$. Each call on two words returns an exact reduct or the special mark `!` meaning the target prefix has been reached.

* Mark the target pair itself. Propagate a mark through operator position. In operand position propagate it **only** for operator $F\,a$, since $F\,a\,b$ reduces to b with three arguments. Never use a marked prefix as an exact operand.
* Strip one positive leading digit unit from an operator, discarding the argument. For bare F prepend zero to the argument. Apply the proved table when the words match its patterns, comparing indices relative to the same n.
* Otherwise expand $F\,a\,b$ by its displayed rule and evaluate the resulting applications recursively. For $b=K(t)$ shortcut to $t\,(a\,b)\,a$. Two and three wrappers have the shortcuts above. Stop with failure if the calculation needs to inspect X. There are no circular assumptions or recursive estimates on the number of steps.

Every root pair differs from the target and starts by expanding $F\,F\,b$, whose first contraction is forced. The finite computations thus prove $F\,F\,F\leadsto F\,F\,W_0$ and $F\,F\,W_i\leadsto F\,F\,W_{i+1}$ with a forced contraction in each round. The [residual cost lemma](212a-reverse.md#why-this-grammar-proves-divergence) says arbitrary β steps cannot increase finite call-by-name cost. Dropping trailing arguments cannot increase it either. Consequently a finite cost would strictly decrease forever.

## Replay and scope

~~~sh
python3 -B three226.py
~~~

The checker verifies the open F equation by de Bruijn substitution and the five returns using the mathematical table. The recognizer accepts the family with arbitrary trailing arguments and can descend under leading lambdas for full divergence alone. No Lean verification is claimed. The growth of an eager evaluation stack by itself would have proved nothing, since an operand can be erased. The restriction on propagating the mark is essential.

Specialist 1 is exactly `00` prepended to the [44-bit mystery](68-reset.md). Its unused outer binder preserves the full normalization question in both directions. This argument leaves it open.
