# 309. When the data bit turns a composition into two copies

[Self-delimiting census](308-prefix.md) · [Finite checks](../words308.py) · [Earlier composition method](09-seven.md#e-a-reserve-of-two)

Two branches of the 38-bit census survive the finite flow analysis. Both diverge before reaching a lambda. This is a handwritten argument. The supplied checker verifies the two starting expressions and finite word calculations.

## Exact statements

Use full β normalization without η and ordinary left-associative application. In these two 38-bit strings the last bit, separated here by a plus sign, is data.

~~~text
0100011001101000011000000111100111010+1
0100010110101000011000000111100111010+1

H x = x [x]           [x] y z = x (y z)
S h = h B Ω           B = λa b.b          Ω = (λx.x x) (λx.x x)
~~~

Here $[x]$ denotes the two-binder abstraction on y and z. The decoded terms applied to their data reduce in one step to $H(H H) S$ and $H H H S$. We prove infinite weak-head call-by-name reduction, so neither admits a full normal form by standardization.

## Words of operators

Use juxtaposition **within a word** for composition, and $U⟨V⟩$ for application. A letter is H or a box $[A]$ around a word. We initially allow S as a special final letter. The empty word acts as identity. A representation may retain any bracketing of compositions $[U]⟨V⟩$ and any inserted identities. On an argument z the composition gives $U⟨V⟨z⟩⟩$. No abstraction is removed by η. In particular a trailing identity is retained physically until there is an argument to supply to it.

If W consists entirely of boxes, let dW concatenate their contents. Then $W⟨Z⟩$ gives a representation of $(dW)Z$, by processing the letters from right to left. The empty word gives Z. In checking the entrance, use

$$
[A]⟨Z⟩=AZ,\qquad H⟨Z⟩=Z⟨[Z]⟩.
$$

These equations relate concrete β reductions to represented words. Brackets recording a composition may be left in the term until it is applied.

**The data step.** For a word A of boxes put $Y=AS$. Since $B\Omega\to I$ for the identity I, we have

$$
S⟨[Y]⟩\to^* [Y] B\Omega\to^*Y⟨I⟩,\qquad S⟨I⟩\to^* I.
$$

Consequently $H⟨Y⟩$ gives $A⟨A⟨I⟩⟩$, represented by **two copies of dA** with a final identity. This is the only special calculation involving the input bit.

## Two starting words

Denote H by 0, $[0]$ by 1 and $[1]$ by 2. Strings of digits are words. The product $H H$ reduces to $[H]⟨[[H]]⟩$, the word 02.

* For $H(H H)$ put $3=[02]$. Then $H⟨02⟩$ gives $02⟨3⟩$, hence $H⟨13⟩$ and then $13⟨[13]⟩$. The resulting word is $002[13]$. Applying it to S leaves the outer H and the inner $H⟨113S⟩$. Stripping 113 gives 0002. Thus the next forced application is $H⟨00020002⟩$.
* For $H H H$ put $3=[10]$. Then $02⟨H⟩$ gives $H⟨10⟩$ and then $10⟨3⟩$. The inner $H⟨3⟩$ gives $3⟨[3]⟩$, so the resulting word is $010[3]$. Applying it to S leaves $H⟨1⟨H⟨3S⟩⟩⟩$. The data step gives 1010, then 1 prefixes a zero. The next forced application is $H⟨01010⟩$.

In the left column of the earlier [entrance table](09-seven.md#entering-the-invariant), the abbreviation 4 in the operator 0024 should therefore stand for $[13]$. The right column uses $[3]$. The old left-column D and W already reflect $[13]$, as does the executable word rule.

## A sufficient invariant for divergence

For a word with no S, assign a pair $(r,s)$. With at least r extra arguments after Z, the head computation of $W⟨Z⟩$ must reach Z with s more arguments than the number of extras. The calculation does not inspect Z. Use

$$
(r,s)(I)=(0,0),\quad(r,s)(H)=(0,1),\quad
(r,s)([A])=(r_A+1,s_A),\quad
(r,s)(AB)=(\max(r_A,r_B-s_A),s_A+s_B).
$$

For a box one extra argument is passed back to Z after A forces its operand. For a composition the arguments earned by A are available to B. These statements follow by induction, including arbitrary composition bracketing.

Consider $H⟨W⟩$ with any suffix, where $W=P H Q H R$. Require that $U=dQ$ and $D=d^2R$ exist, allowing empty words. Require r to be zero for P, U, D and W, and $s_W\ge2$. The starting words satisfy this test.

| W | P | Q | R | U | D |
|---|---|---|---|---|---|
| 00020002 | 00020 | empty | 2 | empty | 0 |
| 01010 | 01 | 1 | empty | 0 | empty |

Take the head step exposing $W⟨[W]⟩$. The prefix P forces the first marked H, leaving extra arguments that can be ignored. Inside its operand, $R⟨[W]⟩$ gives $Y=(dR)[W]$. The second H applied to Y gives $Y⟨[Y]⟩$, represented by $D W [Y]$ because $dY=D W$. The Q prefix gives the next argument. Thus

$$
W'=U D W [Y],\quad P'=U D P,\quad Q'=Q,\quad
R'=R[Y],\quad D'=D D W.
$$

All four zero requirements persist. In detail $r(dR)\le1+r(D)$ because adding one box around each group in D increases the requirement by at most one. Hence $r([Y])\le2$. The **whole** prefix U D W has zero requirement and gain at least two, enough for that last box. The remaining three zero requirements follow directly by concatenation. Also $s_{W'}\ge s_W$.

Every round spends at least one forced head contraction on H. Exposing compositions in the operand uses internal reductions, which cannot increase finite head cost by the [parallel reduction argument](04-replacing-a-stack.md). Therefore a finite remaining head cost would strictly decrease in every round. This is impossible.

## Check and scope

From the repository root run

~~~sh
python3 -B -c 'from words308 import left, right, entrance; entrance(left); entrance(right)'
python3 -B check308.py < results/prefix308/pass38.txt
~~~

The second command checks the actual word-rule entries reached by the census. This lemma covers these two suffix-one applications. It is not a classification of all applications of the composition operator.
