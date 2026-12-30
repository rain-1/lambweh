# 274. The path that builds a hierarchy

We can read off the hierarchy level of a whole family of Church programs by following **one leaf**. The first stretch of the path gives a level accurate to an additive constant. The rest of the path decides whether the program actually uses that level.

Take these closed programs, in ordinary lambda notation.

```text
P_E = (λv.v v) V
V   = λt a.E
```

Here E is any binary application tree on t and a with **exactly one t**. Read the path from t **toward the root**. Write R when the current subtree is the right child, L when it is the left child. Keep each sibling tree as a label on its corresponding letter.

| E | Path | Result at large n |
|---|---|---|
| `a t a` | RL | Builds an operator of level n, returns its small syntax |
| `a (t a) a` | LRL | Iterates an arithmetic map, primitive recursive |
| `a t a a` | RLL | Uses level n |
| `a (a t) a a` | RRLL | Uses level n² |
| `a a t a a` | RLL | Uses level nⁿ |

The last two rows have the same size. Changing a single pair of parentheses makes a gap of nearly $n^n$ **levels**, even allowing for the constants in our bound.

## The path theorem

Apply the program to $M=C_n=λf x.f^{[n]}x$, charging only the program. Brackets mean iteration. Use full β-normalization without η and measure the unshared BLC size of the result. A normal form proven by β-conversion is reached by normal order.

* **Large branch.** The word starts with R and contains at least two Ls. For every $n≥2$ the result is a literal numeral $C_{p(n)}$. Its index eventually exceeds every primitive recursive function.
* **Small branch.** In all other cases, for $n≥2$ the program normalizes and its entire normal form has a primitive recursive size bound. This includes outputs that are functions.

More precisely, define $D_0(y)=y^2$ and $D_{i+1}(y)=D_i^{[y]}(y)$. Evaluate each sibling on the initial consecutive run of Rs at $C_n$ and multiply its Church indices to obtain $A(n)$. On the large branch there is a constant c depending only on E such that, eventually,

$$
D_{A(n)}(n) \le p(n) \le D_{A(n)+c}(n).
$$

Thus an eventual difference tending to infinity between two initial products decides their eventual order regardless of the tails of their paths. The theorem leaves open finer comparisons when those products agree. It concerns a specific syntax of self-application. A level selected by n or by a fixed arithmetic tree in n is a first diagonal. The theorem does not show that the result of an earlier diagonal selects a later level.

## Why the first two Ls matter

Every sibling is a nonempty tree purely on a. On $a=C_y$ with $y≥2$, it gives a numeral with index at least y by the rule $C_u C_v =_β C_{v^u}$. Its index is a fixed primitive recursive function of y. Each letter of the path performs one instruction on the current expression X, with sibling index s.

* L supplies an argument, $X\mapsto X C_s$.
* R takes a composition power, $X\mapsto C_s X =_β λz.X^{[s]}z$.

In particular consecutive Rs multiply their iteration counts. This equality is used on an argument or with the displayed binder intact, so no η rule is needed. Once X is numerical with index z, the two instructions perform $z\mapsto s^z$ and $z\mapsto z^s$ respectively.

On the large branch factor the word uniquely as $R^j L R^k L w$, where $j≥1$ and $k≥0$. Call the products of the two runs A and B, using 1 for the empty run. Call the indices of the two L siblings b and d. Write $T_y$ for the arithmetic instructions of the entire suffix after the first L, and $U_y$ for those of w. Both are primitive recursive in y and their current argument, and neither decreases a current argument of at least two.

Fix $n≥2$. Put $X_0=C_{b(n)}$ and $X_{i+1}=V X_i$. The action $X_i C_y =_β C_{F_i(y)}$ for every $y≥2$ follows by induction from

$$
F_0(y)=y^{b(n)},\qquad
F_{i+1}(y)=T_y\left(F_i^{[A(y)]}(b(y))\right).
$$

Indeed the initial Rs in $E(X_i,C_y)$ iterate the old map and the first L starts it at a numeral. Every subsequent instruction acts on a numeral.

Now use $P_E M =_β E(V,M)$. The first run of Rs and the first L produce $V^{[A(n)]}C_{b(n)}=X_{A(n)}$. This time the thing produced is a **map**. The second run and the second L evaluate it. Consequently

$$
p(n)=U_n\left(F_{A(n)}^{[B(n)]}(d(n))\right).
$$

These finite inductions show normalization even when writing out the output is infeasible.

## Why the error stays bounded

All finite rows D are increasing on integers at least two and increase strictly with row number there. Each fixed primitive recursive function of finitely many arguments bounded by y is bounded by some fixed $D_r(y)$ for sufficiently large y. For completeness, the initial functions fit under the square. For composition, enclose the inner and outer functions in a common row and use two calls. For primitive recursion, the initial value and at most y updates use at most $y+1$ calls of a common row, bounded by two calls of the next row. Increasing the initial threshold absorbs the finitely many small arguments at each step.

From $A(y),b(y)≥y$ and $b(n)≥2$, induction gives $F_i(y)≥D_i(y)$. The output formula gives the lower bound. Since $A(n)≥n$, this proves the claimed eventual domination.

For the other direction, choose a fixed increasing primitive recursive function g with $g(y)≥\max(y,A(y)+2,B(y)+2)$. There is a fixed r such that, for all sufficiently large $y≥n$ and $z≥y$,

$$
\begin{aligned}
g(y),\; g(y^{b(n)}),\; g(b(y)),\; g(d(y)) &≤ D_r(y),\\
g(T_y(z)),\; g(U_y(z)) &≤ D_r(z).
\end{aligned}
$$

The same threshold works throughout the following induction. We claim

$$
g(F_i(y))≤ D_{r+i}(g(y))\quad(y≥n).
$$

The first line proves the base case. With $J=D_{r+i}$, starting from $g(y)$ costs at most one call of J to reach $g(b(y))$. Each step on the F orbit costs one further call by induction, and the final arithmetic suffix costs at most one by the second line. Thus

$$
g(F_{i+1}(y))≤ J^{[A(y)+2]}(g(y))≤D_{r+i+1}(g(y)).
$$

All intermediate indices stay at least y. Apply the same estimate to the output with B, d and U. It gives $p(n)≤D_{r+A(n)+1}(g(n))≤D_{r+A(n)+2}(n)$, since $g(n)≤D_r(n)$ and two calls fit in the next row. The key is to enlarge the argument **once** by g, leaving room for every subsequent change of repetition count.

## The order type of the levels is ε₀

The product A looks numerical, yet one can compare **every pair** of these products without evaluating either. Write an unordered forest as a descending tuple of its child forests. An empty tuple has no trees. Give a forest F two readings,

$$
[F]_n=\sum_{G∈F} n^{[G]_n},
\qquad
o(F)=\sum_{G∈F}^{\rm descending} ω^{o(G)}.
$$

Both sums include multiplicities. Empty sums are zero. The second reading is Cantor normal form, with repeated terms written separately. Recursively comparing the descending tuples lexicographically is exactly ordinal comparison.

To an unmarked sibling S assign a forest f by the rules

$$
f(a)=(),\qquad f(L\,R)=\{ f(L) \}\uplus f(R).
$$

The braces insert **one** tree whose children are the forest $f(L)$. The right side contributes its existing trees. Direct induction gives the index of S at n as $n^{n^{[f(S)]_n}}$. This holds at a since $n^{n^0}=n$. At an application, raise the right index to the left index and collect the two factors in the exponent using $n^u n^v=n^{u+v}$.

Now let F have one tree with child forest $f(S)$ for each sibling S of the initial R run. Then

$$
A(n)=n^{[F]_n}.
$$

For n greater than the total number of nodes of both forests under comparison, hereditary base-n expansion has no carries. Induct on the maximum depth. Child exponents compare as their ordinals by induction. At the first differing exponent the larger coefficient wins even after adding all smaller powers. Hence either the two products coincide identically or their difference in the predicted direction is at least $n-1$ on a tail. This is enough to absorb both additive constants in the path theorem.

There is an intrinsic interpretation. For a large output index $p(n)$ take the least integer i with $p(n)≤D_i(n)$. This differs from $A(n)$ by at most a constant on a tail. Two programs have bounded difference of these least indices **if and only if** their forests agree. Otherwise their indices separate without bound, proving strict eventual dominance of the outputs. The same strict comparison holds on running maxima since the smaller program's winning input eventually exceeds every fixed cutoff.

Every nonzero ordinal below $ε_0$ occurs. Indeed its finite hereditary Cantor normal form gives a nonempty forest F. Encode a child forest $(G_1,\ldots,G_k)$ as the sibling

$$
S(G_1)\,(S(G_2)\,(\cdots(S(G_k)\,a)\cdots)),
$$

using a for the empty forest. Starting at t, put one such sibling on the left for each outer tree, then apply to a twice. This realizes exactly F. The codes range over the positive ordinals below $ε_0$ because finite nesting of sums of powers of ω is bounded by the successive towers of ω and yields every Cantor normal form below their supremum. The quotient has order type $ε_0$. **This is the order type of a family of finite-level selectors.** Every individual program here stays within a single diagonal with a primitive recursive change of argument. It would be a different claim to attain growth at $F_{ε_0}$.

The construction even gives a sharp bit cost. Count one node per occurrence of $ω^{(\cdot)}$, including every copy of $1=ω^0$, and let $|F|$ be the resulting node count. A sibling S has exactly $1+|f(S)|$ leaves, by the two rules for f. Thus the initial run uses exactly $|F|$ leaves of a. Two Ls cost at least two more. The shortest length for this level class is

$$
\boxed{25+4|F|\text{ bits}.}
$$

The construction attains the bound. This is the cost within the one-t family, with eventual numericality. In particular with s nodes available, the largest ordinal is the single chain starting at 1 for $s=1$ and replacing the previous ordinal by ω to its power at each further node. For any branching forest the leading exponent has fewer than $s-1$ nodes, or the tree below its sole root already loses by induction. The chain is unique, so it also gives the unique eventual winner in this family at each budget $25+4s$. Its initial sibling is the left-associated application of s copies of a.

### The exact price of a correct zero

There is a small game on F. From a forest choose one tree and move to the forest of its children, discarding the other trees. A player with no move loses. Write W for winning positions, so $W(F)$ holds exactly when some child forest is losing. Then the shortest program at this level that returns a Church numeral on **every** input costs

$$
25+4|F|+4\,\mathbf{1}_{W(F)}.
$$

To see this, give a the value $Z=C_0$. An unmarked sibling S evaluates to I exactly when $W(f(S))$. The leaf is losing and gives Z. At an application $L R$, a Z on the left gives I and an I on the left returns the value of R, which is exactly the disjunction in the game rule.

Any program attaining the unrestricted minimum must end with two Ls each labelled by a. If F is winning then some initial sibling gives Z. It erases V, the remaining Rs preserve I, and the two Ls give $I Z Z=I$. If F is losing all initial siblings give I. They preserve V and the two Ls yield $V Z Z=E(Z,Z)=Z Z Z=Z$. Thus no permutation can fix a winning F at the minimum. In that case appending a third L with sibling a changes the answer from I to Z, because V was already erased at the initial run. This costs four bits, the smallest possible increase. Input one always works by the boundary check below. In particular every level class has strict representatives.

## Proof of the small branch

Call a variable applied to zero or more normal arguments a neutral. Application trees purely on a neutral are already neutral. All the syntax operations below have primitive recursive size bounds. In particular copying a finite tree is bounded by its number of nodes, and a primitive recursively bounded number of iterations of a fixed primitive recursive size update is primitive recursive. A tree of s nodes has BLC length $O(s^2)$ even accounting for binder depth.

* The empty path gives $V V M=V$. With Rs alone the answer is $λz.V^{[A(n)]}z$. Each new $V X$ wraps the old normal form in $λa.E(X,a)$. The first R puts the old expression in argument position under a neutral head. The entire body stays neutral, copying X just once.
* For $R^j L R^k$ with $j≥1$, the first L produces $X_{A(n)}$ as above. Its syntax is small by the same wrapping rule, starting at $C_{b(n)}$. Moreover for $i≥1$ applying $X_i$ to any neutral N simply replaces a by N in $E(X_{i-1},a)$, which stays neutral for exactly the same reason. If $k>0$, apply this substitution $B(n)$ times to a fresh variable under a binder. Even though the map can grow extraordinarily fast on numerals, its returned syntax has a primitive recursive bound.
* Suppose the path starts with L. Its first instruction produces $Y=V C_{b(n)}$. On a numeral $C_y$, Y merely evaluates a fixed tree of numerals, so its numerical action is primitive recursive jointly in n and y. If there is a second L, the intervening Rs compose this map a primitive recursively bounded number of times before it receives a numeral. The remaining operations are arithmetic. With **only** the first L the path is $L R^k$. For a neutral N the first instruction inside $Y N$ produces $C_{b(n)} S(N)$, with S a pure application tree. This normalizes to $λz.S(N)^{[b(n)]}z$. If $k>0$ the next R puts this under a neutral head, and the remaining Rs preserve neutrality. Thus the outer composition power again normalizes by iterating a bounded syntax update on a fresh variable. For $k=0$ simply open the binder of Y and use the displayed normal form.

The large branch also has a simple boundary check. At one, every sibling is $C_1$, acting as identity on abstractions up to β. The first two Ls reduce the core to $V C_1 C_1 =_β C_1$. At zero each sibling is either $C_0$ or I, the identity, which are closed under application. Before the first L the Rs either keep V or replace it by I. The first two Ls therefore either erase V or evaluate it on two members of this two-element set. The result remains in that set, deciding strict numericality by an ordinary finite evaluation.

## Minimality, even allowing repeated t at the boundary

With m occurrences of a and one t, the length is $17+4m$. The unique shortest large tree is the three-letter path RLL with single-leaf siblings.

```text
29  01000110100000010101101101010     (λv.v v)(λt a.a t a a)
33  010001101000000101010110101101010 (λv.v v)(λt a.a a t a a)
```

The first gives I at zero, the second $C_0$. Consequently the minimum in the one-t family is 29 for eventual numericality and 33 for numericality everywhere.

Even if t is allowed an arbitrary number of occurrences, the 29-bit example remains the **unique** shortest member of this pure-tree diagonal family with a super-primitive-recursive running normal-form size. For this statement a missing normal form scores zero. With l total leaves and r occurrences of t the length is $12+4l+r$. No t gives just arithmetic on positive inputs. Two or more t leaves allow at most three leaves through 29 bits. Here is the full additional calculation for $n≥2$, writing $W=V V$ and $M=C_n$.

| E | Behavior of $W M$ |
|---|---|
| `t t` | $W M→W→λa.W$, no full normal form |
| `t t t`, `t t a` | Head loop at $W V$ or $W M$ |
| `t (t t)` | $W M→^*V W→λa.W(W W)→^*λa.V W$, repeating under binders |
| `a (t t)` | $W M→^* M W→^*λz.z W⋯ W$ with n copies, and $W→λa.a W$ |
| `t (t a)` | $W M→^* V(V M)=_β C_{n^4}$ since $V C_u=_β C_{u^2}$ |
| `a t t` | $M V V$ iterates the wrapper $X↦λa.a X X$ n times |
| `t a t` | $V M V→^* M V M$. Set $Y_i=V^{[i]} M$. Then $Y_1 z=_β z^{[n]}M$ is neutral and $Y_{i+1}z=_β(Y_i z)Y_i$ |
| `t (a t)` | $V(M V)→^*λz.(M V)(z(M V))$. See below |

In the last row put $Y_i=V^{[i]}N$ for a neutral N. Then $Y_{i+1}z=_β Y_i(z Y_i)$. Inductively $Y_i$ maps neutrals to neutrals, with $Y_0$ itself neutral. To build $Y_{i+1}$ from the normal form of $Y_i$, open a fresh binder and substitute the neutral $z Y_i$ into the previous body, creating no redex. The resulting size grows at most quadratically per step. First use this rule to normalize $M V$ under a fresh binder, then for n more steps from $N=z(M V)$ with the argument normalized. All normalizing rows thus have primitive recursive bounds. In the nonnormalizing rows the indicated infinite reductions are normal-order reductions.

The older Church Growth proofs give broader census-based results for [partial numerical scores](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/276-budget.md) and [strict outputs](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/39-diagonals.md). Our result for **arbitrary normal forms** is limited to the specified diagonal family. It generalizes [the single seed-tree construction](https://github.com/rain-1/church-growth/blob/71aad073bea231318a762cd1f49e459f40803ba1/reports/277-feedback.md).

## How common is hierarchy construction?

An unmarked sibling tree has generating series $T=z+T^2$ by number of leaves. A marked path is a sequence of letters with one such sibling per letter, so all marked trees have series $1/(1-2T)$. For the large ones, start with R and remove the cases of no L and one L. This gives

$$
\frac{T}{1-2T}-\frac{T}{1-T}-\frac{T^2}{(1-T)^2}.
$$

The coefficients at $z^m$ for $m≥2$ are respectively $\frac12\binom{2m}{m}$, $\binom{2m}{m}/(m+1)$ and $\frac{2}{m}\binom{2m}{m-2}$ by $T=z/(1-T)$ and power-series inversion. Subtraction gives exactly $\binom{2m-1}{m-3}$ large programs for $m≥3$, out of $\binom{2m}{m}$. The fraction tends to **one half**.

[Replay the path test](../minimal274.py) with `python3 minimal274.py`. The finite check enumerates every marked tree through m = 8, round-trips the BLC, compares the count with the coefficient formula and checks zero by separate head reduction. It checks the combinatorics and examples. The asymptotic statements use the proofs above.

| Bits | One-t trees | Large | Large and strict | Large level classes |
|---:|---:|---:|---:|---:|
| 29 | 20 | 1 | 0 | 1 |
| 33 | 70 | 7 | 4 | 3 |
| 37 | 252 | 36 | 12 | 7 |
| 41 | 924 | 165 | 70 | 16 |
| 45 | 3,432 | 715 | 254 | 36 |
| 49 | 12,870 | 3,003 | 1,121 | 84 |

To compare two programs and recover shortest representatives, run

```sh
python3 minimal274.py 01000110100000010101101101010 010001101000000101010110101101010
```

This reports 1 and ω and proves eventual dominance by the second program. The replay also checks the length and recovered forest of the shortest representative for every large tree in the table. The tool declines inputs outside the family and leaves exact comparisons within a level class undecided.
