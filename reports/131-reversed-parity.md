# A 249-digit wait for the identity

*Lambweh note 131 · A family found in the [47-bit sweep](130-sweep.md)*

The closed program

```text
01000101101001011000101000000110011001100110110
```

takes a **249-digit number of call-by-name β-steps** to expose its first lambda. Its entire β-normal form is `0010`, the four-bit identity. There is a parity law behind this example. We can predict exactly which term returns without computing even one digit of the cost.

[New recognizer and index calculator](../reverse_iterates.py) · [Regression tests](../test_reverse_iterates.py) · [Earlier layer theorem](19-tower-halt.md) · [Cost evaluator](../affine.py)

## One more application inside the seed

Use capture-avoiding β-reduction without η. Write $a^p b$ for right nesting, $a(a(\cdots(a b)))$. Define

$$
I=\lambda z.z,\qquad T_p=\lambda x y.y^p x,\qquad
G=\lambda b.b\,b\,(b\,I\,b),\qquad M_p=G\,T_p.
$$

The earlier [note 19](19-tower-halt.md) used $b\,I$ where this term has $b\,I\,b$. The extra application changes the starting height of an iteration from one to $p$. At $p=4$ the earlier program takes 39 digits of head work. The new one takes 249.

For a fixed positive integer $p$ abbreviate $T_p$ to $T$ and put

$$
U_0=I,\qquad U_{i+1}=\lambda y.y^p U_i.
$$

**Theorem.** Every $M_p$ has full β-normal form $U_{r(p)}$, where

$$
r(p)=
\begin{cases}
p & p=1,2,\\
p-1 & p\ge3\text{ odd},\\
0 & p\ge4\text{ even}.
\end{cases}
$$

The source uses $31+4p$ BLC bits. The output uses $4+(2+4p)r(p)$. Every layer adds one binder and $p$ applications of index zero to a closed payload. In particular every even power from four onward produces exactly the same normal form.

## The finite calculation we want to avoid

Let $f(i,j)$ be the result index of $U_i U_j$ and $f_j(x)=f(j,x)$. These are functions of $p$ too. Direct substitution gives

$$
f(0,j)=j,\qquad f(i,j)=f_j^{\,p}(i-1)\quad(i>0).
$$

The recurrence terminates and $f(i,j)<\max(i,j)$ for $i>0$. Induct in lexicographic order on $(\max(i,j),j)$. For $j=0$ the identity leaves $i-1$ alone. Otherwise start at $x=i-1$. Each request $(j,x)$ is earlier. If $j<i$, both coordinates are below $i$. If $j\ge i$, the second coordinate is below $j$. The returned index stays below the original maximum by induction. This establishes both the bound and a finite reduction to the claimed normal form. It refines the closure proof of note 19 to an exact result.

Now $M_p\to^3 S^p T$ with $S=T I T\to^*T^p I\to^*U_p$. The innermost application $U_p T$ reduces to $T^p U_{p-1}$, hence to $U_{2p-1}$. Thus the answer is the last index of the following walk.

$$
x_0=2p-1,\qquad x_{a+1}=f(p,x_a),\qquad r(p)=x_{p-1}.
$$

| $p$ | Indices visited |
|---:|---|
| 1 | 1 |
| 2 | 3, 2 |
| 3 | 5, 0, 2 |
| 4 | 7, 2, 1, 0 |
| 5 | 9, 0, 4, 0, 4 |
| 6 | 11, 0, 5, 0, 5, 0 |

For $p\ge5$ the walk immediately enters a two-cycle. Why does four take a detour?

## Odd powers

For odd $p\ge3$ we claim

* $f(1,j)=\max(0,j-1)$,
* $f(i,j)=0$ for $i\ge2$, $j\ge1$ and $-p\le j-i\le p-1$.

Prove the two claims together in the order above. Throughout, $f(j,0)=j-1$ for $j>0$. Also $f(j,j-1)=0$ for $j\ge2$ by the second claim at an earlier pair whenever it is needed while computing $(i,j)$. Thus $f_j$ alternates between $0$ and $j-1$ starting at zero. For $j=1$ the two values coincide.

For $i=1$ start at zero and take an odd number of steps. For $j=1$, the map $f_1$ decrements to zero and the starting value $i-1$ is at most $p$. In the remaining case $i,j\ge2$, the first step gives $f(j,i-1)=0$ since the difference transforms as $d\mapsto-d-1$, preserving the stated interval. An even number of steps remain, so the final result is zero.

In particular $f(p,2p-1)=0$ and $f(p,p-1)=0$. After the first step of the walk there are $p-2$ more steps alternating between zero and $p-1$. The last is $p-1$.

## Even powers and two exceptions

Fix even $p\ge4$. For $i,j\ge3$ and $-p-1\le j-i\le p$, the rule is

$$
f(i,j)=
\begin{cases}
2 & i\in\{3,4\},\ j=p+3,\\
j-1 & i+j\text{ even, otherwise},\\
0 & i+j\text{ odd, otherwise}.
\end{cases}
$$

We also need the edges, for positive indices,

$$
f(1,j)=f(i,1)=0,\qquad f(2,j)=j-1,\qquad
f(i,2)=
\begin{cases}
(i-1)\bmod 2 & i\le p+2,\\
2 & i=p+3.
\end{cases}
$$

The last formula is asserted only through $p+3$. Use the same simultaneous induction. A reference to $f(j,j-1)$ below always has smaller measure, and this value is zero by the edge or interior rule. Hence the orbit starting at zero under $f_j$ again alternates between $0$ and $j-1$.

**Edges.** Starting at zero for $i=1$ gives zero after even $p$ steps. Consequently $f_1$ sends any input to zero, giving the other edge $j=1$. For $i=2$ start at one, move to zero, and finish at $j-1$. This makes $f_2$ a decrement on positive values with $0\mapsto1$. Starting at $i-1$ and taking $p$ steps gives the displayed last formula. In particular $f(p+3,2)=2$ because the input started two units too high to reach zero.

**Rows three and four.** For $i=3$, start at two. If $j\le p+2$ the first answer is zero for odd $j$ and one for even $j$. One goes to zero on the next step. The remaining alternation gives the claimed parity. At $j=p+3$ two is fixed. For $i=4$ the first answer $f(j,3)$ is two for odd $j$ and zero for even $j$ by the earlier pair. In the odd case two now goes to zero except at $j=p+3$, where it remains fixed. This proves both exceptions.

**The interior.** Take $i\ge5$, $j\ge3$, $d=j-i$. The first request $(j,i-1)$ has difference $-d-1$, still in range.

* If $d$ is even, that request normally gives zero. The remaining odd number of steps ends at $j-1$. The only exception possible is $j=4,\ i=p+4$. The first four answers are $2,1,0,3$. Subsequent pairs of steps preserve 3.
* If $d$ is odd, the first answer normally equals $i-2$. The next request $(j,i-2)$ has odd difference $-d-2$ in range, since odd $d$ lies between $-p-1$ and $p-1$. It normally gives zero. The remaining even number of steps preserves zero. If the **first** request is exceptional then $j=3,\ i=p+4$ and the first two answers are $2,0$. If the **second** is exceptional then $j=4,\ i=p+5$ and the first four answers are $i-2,2,1,0$. Again the remaining steps preserve zero.

Every exceptional calculation fits since $p\ge4$. This proves the band. For even $p\ge6$ the pair $(p,2p-1)$ has odd difference and is ordinary. The walk therefore starts by returning zero and ends at zero. At $p=4$ we hit **exactly** the exception $(4,7)$, and $f(4,2)=1$, $f(4,1)=0$ finish the walk. The two small powers are direct computations. This proves the theorem.

## How long was the wait?

The equations above allow reducing operands early. They prove existence and identify the result. For timing, count only ordinary left-spine contractions to the **first** exposed lambda. The [substitution graph](../dag.py), [closure counter](../closures.py) and [affine evaluator](../affine.py) agree at $p=4$. They use 3,918 proof rows, 3,920 completed closure judgments and 52 affine maps respectively. The exact cost is

```text
386882541787036765116600602079582102991735378104122857918501839418996877635666141879623667850021598113164596588648770883770709485670898522702679154902611337091548386573239326257164178898099530233514702696613149696722251038594767849976516650187111881
```

The [outward-rounded affine calculation](../digits.py) gives the following **digit counts**. The powers above four are extrapolations of the family in source size, each evaluated separately. They do not come from enumerating those sizes.

| Power | Source bits | Output bits | Decimal digits of weak-head cost | Affine maps |
|---:|---:|---:|---:|---:|
| 4 | 47 | 4 | 249 | 52 |
| 5 | 51 | 92 | 2,799 | 60 |
| 6 | 55 | 4 | 327,865 | 90 |
| 7 | 59 | 184 | 5,702,065 | 86 |
| 8 | 63 | 4 | 2,117,939,075 | 124 |
| 9 | 67 | 308 | 54,594,974,111 | 112 |
| 10 | 71 | 4 | 40,237,615,508,556 | 158 |

A digit count is certified when both endpoints of the interval have that length. It says nothing about a maximum over other programs. The recognizer checks the exact source family, then uses the parity theorem. A failed match has no implication for other terms. The sweep had already classified the 47-bit input before this analysis.

```sh
python3 reverse_iterates.py
python3 -m unittest test_reverse_iterates
python3 survey.py full --term 01000101101001011000101000000110011001100110110
```

The tests compare the recurrence to the band through $p=30$ on $1\le i,j<3p$, and the walk to the closed formula through $p=40$. These finite tests supplement the induction. Neither argument has been formalized in a proof assistant.
