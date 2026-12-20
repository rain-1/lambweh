# Why there are 129,098 lambdas

*Lambweh note 111 · A stack calculation for the last 44-bit holdout*

    01000110100001100110000111000000111100111010

    D x = x x          F x = x (x (H x))
    H x y = x (B y)    B y z w = y (z w)
    M = D F

The [direct evaluator](41-head-projection.md) takes 16 call-by-name β-contractions to weak head and 1,002,616 to a variable head under the lambdas. **Full normalization remains open.** Here we derive the entire head signature by fourteen small arithmetic updates. The same calculation works for an infinite family. It also reveals a pairing law for the first two variables throughout any full normal form.

## Two kinds of return

Application associates to the left. No η is used. Write $(k,m)$ for a term with a β-reduct

$$ \lambda x_1\ldots x_k.\ x_1\,T_1\ldots T_m . $$

Call this a projection. Write $[k,m]_v$ for the same shape with a fixed **free** head $v$ instead. We keep $k\ge2$ here. The suspended arguments may depend on all the formal inputs. They need no normalization hypothesis. By substitution a projection given $k$ arbitrary arguments can return the first with $m$ operands. A fixed head ignores the choice of return address, though the operands can still change.

Set $G=H F$, $A=H G$, $L=G A$, $R=F G$, $T=H R$ and $W_S X=B S(B X)$. Expanding the source gives

$$
\begin{aligned}
M &\to^* R(R T),\\
R X &\to^* L(L(W_L X)),\\
L X &\to^* A(A(W_A X)),\\
A X &\to^* \lambda a b.\ X(X(B X(B a b))).
\end{aligned}
$$

For the first line $F F\to F(F G)=F R$. For the next two, $R\to^*F(B L)$ and $L\to^*F(B A)$. In general $F(B S)X$ reduces to $S(S(B S(B X)))$. For the last line $A X\to^* F(B(B X))$. Expanding the latter gives the two displayed binders by partial application of $B$. In particular these binders are present without assuming $X$ is a function. The identities also follow by reducing the lifted combinators with opaque arguments in [the checker](../triple_stack.py).

## Three copies of the same stack action

Suppose $X$ has projection $(k,m)$ with **$k\ge m+2$**. In the last identity supply $a,b$ and follow the three occurrences of $X$.

1. The outer $X$ already has one argument. Give it $k-1$ more. It returns $X(B X(B a b))$ with $m$ operands.
2. The second $X$ now has $1+m$ operands. Give it $k-1-m$ more. It returns $B X(B a b)$ with $m$ operands.
3. $B X(B a b)$ takes the next operand $w$ and calls $X$ on $(B a b)w$. Including the operands left after $w$, the net number still needed from outside is $k-m$. When $m=0$ this includes supplying $w$ itself. The third copy returns $a(b w)$ with $m$ operands.

Thus $A$ maps $(k,m)$ to $(3k-2m,m+1)$. The binder count is $2+(k-1)+(k-1-m)+(k-m)$. The inequality keeps the second call within its known arity and the new signature inside the domain. For a fixed head the first copy immediately returns $v$, so $A$ maps $[k,m]_v$ to $[k+1,m]_v$. The other two copies can still be buried in operands.

The other operation is delay. With fresh $u$,

$$ W_S X\,u\to^* S(B X u),\qquad (B X u)w\to X(u w). $$

So $B X u$ takes a projection to $[k,m+1]_u$ and a fixed return to $[k,m]_v$. Run $S$ in fixed mode, then bind $u$. This is how we return to projection mode if $X$ originally projected. It is essential to remember which variable supplied the head.

| Operation on $X$ | Projection result | Fixed result with the same $v$ |
|---|---|---|
| $A$ | $(3k-2m,m+1)$ | $[k+1,m]$ |
| $W_A$ | $(k+2,m+1)$ | $[k+2,m]$ |
| $L$ | $(9k-8m+8,m+3)$ | $[k+4,m]$ |
| $W_L$ | $(k+5,m+1)$ | $[k+5,m]$ |
| $R$ | $(81k-80m+381,m+7)$ | $[k+13,m]$ |

Each line uses only preceding lines. In particular $T u\to R(B u)$ starts from $[2,1]_u$, ends at $[15,1]_u$ and binds $u$. Hence $T$ starts at $(16,1)$.

## The family

Let $M_0=T$ and $M_{n+1}=R M_n$. The holdout is β-equivalent to $M_2$. Writing $d_n=k_n-m_n$ makes the recurrence particularly simple.

$$ m_n=1+7n,\qquad d_0=15,\qquad d_{n+1}=81d_n+374. $$

The multiplier $81$ comes from four successive tripling operations. All side conditions continue to hold. The actual updates are

| Input | After $W_L$ | $W_A$ | $A$ | $A$ | $W_A$ | $A$ | $A$ |
|---|---|---|---|---|---|---|---|
| 16 | 21 | 23 | 63 | 181 | 183 | 537 | 1,597 |
| 1,597 | 1,602 | 1,604 | 4,792 | 14,354 | 14,356 | 43,042 | 129,098 |

Each column increases the arity by one. At the final step we really see three copies of a $(43042,14)$ projection. Its returned operands account for the subtraction of 28. This gives the head shape of the original bits by confluence. It says nothing about the exact cost of getting there.

## A consequence for full normalization

Write $P=A(W_A(L(W_L M_1)))$ for the penultimate expression in the second row, so $M$ is β-equivalent to $A P$. Write $C[z]=P(P(B P z))$ with fresh $z$. Then

$$ N(M)\quad\Longleftrightarrow\quad N(C[z]), $$

where $N$ means existence of a full β-normal form, allowing open terms. Moreover **if the full form exists, the first two binders occur equally often**. Every occurrence of the first variable $a$ heads a call whose first argument is $b$ applied to exactly one operand. Every occurrence of $b$ belongs to such a pair.

Indeed $M$ reduces, up to β-conversion, to $\lambda a b.C[\lambda w.a(b w)]$. All binders in these expressions are used. By [the nonerasing theorem](34-nonerasing.md) normalization implies strong normalization. An infinite reduction of $C[z]$ would survive substitution for $z$ and enclosure under the two lambdas. This proves necessity.

Conversely, normalize $C[z]$ first. In that normal form replace each bare $z$ by $\lambda w.a(b w)$. For every spine $z\,t_1\ldots t_j$ with $j>0$, recursively transform the operands and return $a(b\,t'_1)t'_2\ldots t'_j$. This is exactly substitution followed by the one new head contraction. Other variable heads remain rigid. Renaming bound variables fresh avoids capture. Structural induction gives a full normal form and the pairing law. The same argument applies to every outer $A P$ with closed nonerasing $P$.

The equivalence eliminates one piece of higher-order syntax exactly. It does **not** make $P$ a mere projection for purposes of deciding $N$. The arguments of all three copies can contain fresh interactions. The earlier [three full-normalization questions](63-three-questions.md) remain available. A further possible attack is to study $M_0$ and $M_1$ first. Divergence of either under full reduction would propagate to $M_2$ by the same nonerasing theorem.

## Checks and boundaries

Run `python3 triple_stack.py` for the four finite identities and arithmetic calculation. Add `--compare` for an independent ordinary run from the bits. Run `python3 -m unittest test_stack_induction.StackTests.test_44` for the boundary and source checks. The ordinary evaluator agrees on 129,098 binders, outer variable 1 and 15 operands. The symbolic derivation gives the family theorem without enumerating those binders. It does not certify a size for a full normal form or a BBλ value.
