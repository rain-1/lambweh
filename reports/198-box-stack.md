# Three unboxings and an argument that must be used

*Lambweh note 198 · [Recognizer and β replay](../box_stack.py) · [Earlier box laws](194-box-clocks.md)*

    0100011010000101100001100000000111110011101010
    (λd. d d) (λx. x (λy. y (λz u v. y (u v))) x)

**Row 22 of the [46-bit specialist panel](../results/reconcile46/specialist46.csv) diverges even at weak head.** Use call-by-name β reduction to the first exposed lambda, with no η. By standardization this also precludes a full β-normal form.

There is an erasing binder $z$. Following an interesting infinite reduction inside its argument could give the wrong verdict. We will count the pending arguments that *force* a chosen redex to be used. At the first checkpoint we have 179, and three would suffice.

## A calculus with two directions

Put $K(T)=\lambda z.T$, $[T]=\lambda u v.T(u\,v)$, $H=\lambda y.y\,K([y])$, $F=\lambda x.x\,H\,x$, with fresh bound variables. The source takes one step to $F$ applied to itself.

Write application as $X\langle Y\rangle$. Write **composition** as $XY$, outermost letter first. A word is a nonempty composition of letters $F,H,[W],K(W)$, with words in the payloads. A single letter denotes itself. Binary composition denotes $\lambda v.X(Yv)$. Retain the actual grouping of words and flatten them when applied, by contracting composition binders. An empty prefix in a context just means there is no enclosing application.

$$
\begin{aligned}
 F\langle Y\rangle &\to Y\langle H\rangle\langle Y\rangle,\\
 H\langle Y\rangle &\to Y\langle K([Y])\rangle,\\
 K(W)\langle Y\rangle &\to W,\\
 [W]\langle Y\rangle &\to WY .
\end{aligned}
$$

For a word $D$ of boxes only, let $\pi(D)$ concatenate their contents in order. Acting from **right to left** on a word $X$ gives $D\langle X\rangle\to^*\pi(D)X$. Grouping may vary in this formula. It only records the letters of the resulting composition. We never need a reverse β or η step.

To establish that a context will demand its argument, work from **left to right** instead. Call a word clean if it uses only the letters $F,H$ and boxes with clean contents. Treat $H$ as a letter, regardless of its internal syntax. Associate numbers $(d,c)$ to a clean word $W$. Given a marker $t$, and at least $c$ operands after $W\langle t\rangle$, weak-head evaluation reaches $t$ with $d$ more operands than supplied, without inspecting $t$ or the operands. Stop just before using $t$.

| Word | Net gain $d$ | Required $c$ |
|---|---:|---:|
| $F$ | 2 | 0 |
| $H$ | 1 | 0 |
| $[W]$ | $d(W)$ | $1+c(W)$ |
| $LM$ | $d(L)+d(M)$ | $\max(c(L),c(M)-d(L))$ |

Indeed $[W]\langle t\rangle\langle a\rangle$ reaches $W\langle t\langle a\rangle\rangle$. One operand is consumed and then restored when $t$ comes to the head. For a composition, first reach $M\langle t\rangle$ under $L$, then $t$ under $M$. This also proves independence of grouping. A frame $(O,Z)$ encloses its hole by $O\langle \square\langle Z\rangle\rangle$. It needs $c(O)$ and adds $d(O)+1$. The pending operand $Z$ is unrestricted.

### Why these counts imply strict progress

If a closed term has finite weak-head cost, compatible β-reduction cannot increase it. For completeness, use one parallel β-step and induct on the old cost as in [note 109](109-stack-induction.md). A lambda stays a lambda. At positive cost the parallel step either contracts the head redex or retains it. Its result in the first case, or the head successor of its result in the second, is a parallel reduct of the old head successor. This follows by compatibility of parallel reduction with substitution, itself an induction on the parallel derivation with fresh binders. The cost bounds are respectively the old cost minus one, and the old cost. Single β-steps are included.

Now replace a marker redex by its contractum in a context satisfying the counts. Before and after the replacement the same finite sequence of weak-head steps exposes the marker. In the first evaluation contract the marker at the head. The second evaluation is then at the same head with possibly reduced pending operands, since any duplicated copies of the old marker in those operands have also been replaced. By the cost lemma the replacement therefore saves **at least one** weak-head step if the original cost was finite. Further compatible reductions can only preserve or improve this saving.

## The checkpoint

Suppose we have reached $H\langle R\rangle$ under a context of frames and clean prefixes that delivers at least three operands to this application. Require

$$
 R=U H [Y] H [X] H P,\qquad X_1=\pi(X),\qquad P_i=\pi^i(P)\quad(1\le i\le3).
$$

Thus $X,P,P_1,P_2$ are words entirely of boxes. Require each of $U,Y,X,X_1,P,P_1,P_2,P_3,R$ to be clean with $d>0$ and $c\le3$.

**Claim.** Every such checkpoint diverges at weak head.

Set

$$
 T=X P_2 [R],\qquad B=P_1 [T],\qquad V=Y X_1 P_3 U .
$$

Follow six applications of $H$, keeping the surrounding context each time.

1. Contract $H\langle R\rangle$. When $R$ acts on $K([R])$, its suffix $P$ gives the word $P_1 K([R])$.
2. The preceding $H$ acts on this word. The trailing $K$ erases its new argument, leaving $P_1\langle [R]\rangle\to^*P_2[R]$. Prefixing $X$ by the rule for $[X]$ gives $T$.
3. Now $H\langle T\rangle\to^*\pi(T)K([T])$ since $T$ consists entirely of boxes. Here $\pi(T)=X_1 P_3 R$. Prefixing $Y$ yields the intermediate term
$$
 U\langle H\langle Y X_1 P_3 R K([T])\rangle\rangle .
$$
4. Contract this $H$. The trailing $K$ leaves $(Y X_1 P_3 R)\langle[T]\rangle$. Enter the suffix of this copy of $R$. Its $P$ acts on $[T]$ to give $B$.
5. The next $H$ acts on $B$, again all boxes, giving $\pi(B)K([B])=P_2 T K([B])$. Prefixing $X$ gives $X P_2 T K([B])$.
6. This time $H$ and the trailing $K$ leave $(X P_2 T)\langle[B]\rangle$. All the letters of $X P_2 T$ are boxes, so this gives $X_1 P_3 X_1 P_3 R [B]$. Prefix $Y$.

In total, suppressing the unchanged outer context, we have

$$
\begin{aligned}
 H\langle R\rangle &\to^* U\langle V\langle H\langle R'\rangle\rangle\rangle,\\
 R' &= Y X_1 P_3 X_1 P_3 R [B].
\end{aligned}
$$

Here an enclosing word denotes its nested applications as exposed. The updated pieces are

$$
\begin{aligned}
 U' &=Y X_1 P_3 X_1 P_3 U, & P'&=P[B],\\
 P_1'&=P_1 P_1[T], & P_2'&=P_2 P_2 T,\\
 P_3'&=P_3 P_3 X_1 P_3 R .
\end{aligned}
$$

The first three levels $P',P_1',P_2'$ still consist only of boxes. The numerical bounds are closed under concatenation. They are also closed under $C[D]$ for qualifying words $C,D$, because $d(C)\ge1$ pays for the extra operand needed by $[D]$. This proves the bounds for $T,B$ and all updated pieces. The surrounding prefixes $U,V$ each need at most three operands and increase the supply. Thus the new checkpoint qualifies. Each round starts by contracting a forced marker redex, strictly decreasing any putative finite cost. This proves the claim.

## Getting there from 46 bits

The [checker](../box_stack.py) starts at $F\langle F\rangle$. Its state stores a prefix stack acting on a word operand and a list of enclosing frames. Split applied compositions, then use the four displayed rules on the rightmost letter. For $F\langle Y\rangle$, save the remaining prefix and $Y$ as a frame, and continue at $Y\langle H\rangle$. When a stack empties, its result becomes the operator acting on the saved operand under the saved prefix. All these moves are compatible β-reductions or changes of focus. The checker verifies contractions by direct de Bruijn substitution.

After 52 events counting only $F$ and $H$, the next application is $H\langle R\rangle$. The enclosing frame prefixes have pairs $(d,c)$ in outside-to-inside order

$$
 (10,0),(4,2),(6,0),(6,2),(8,0),(20,2),(63,2),(25,2).
$$

The remaining stack has $(29,2)$. Starting with zero external operands satisfies every requirement and gives $179$ after including the eight saved operands. The checkpoint data are

| | $U$ | $Y$ | $X$ | $X_1$ | $P$ | $P_1$ | $P_2$ | $P_3$ | $R$ |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Letters | 30 | 6 | 8 | 10 | 1 | 1 | 15 | 19 | 36 |
| $d$ | 69 | 13 | 29 | 29 | 72 | 72 | 72 | 72 | 186 |
| $c$ | 1 | 1 | 2 | 1 | 3 | 2 | 1 | 0 | 1 |

Consequently the finite entry path reaches a divergent term. The cost lemma rules out a finite cost for the source.

## Different growth laws inside one return

At round $n$ starting from zero, put $p_i=|P_i|$ and $r=|R|$, counting top-level letters. The same suffix grows linearly, exponentially, and by a coupled recurrence as we unwrap it.

$$
\begin{aligned}
 |P|&=n+1, & p_1&=2^{n+1}-1, & p_2&=(39\cdot3^n-9)/2,\\
 p_3'&=3p_3+r+10, & r'&=r+27+2p_3 .
\end{aligned}
$$

Indeed $p_1'=2p_1+1$ and $p_2'=3p_2+9$. The last pair gives $p_3(n+2)=4p_3(n+1)-p_3(n)+27$ starting with 19 and 103. Its dominant root is $2+\sqrt 3$.

The stack has yet another growth rate. Write $a=d(U)$, $b=d(P)$ and $s$ for the pending operand count at the checkpoint. Since unboxing preserves $d$, the return gives

$$
 a'=a+2b+71,\qquad b'=a+4b+74,\qquad s'=s+2a+b+42.
$$

This time the dominant root is $(5+\sqrt{17})/2$. The first five supplies are $179,431,1472,6030,26595$. These numbers describe the cost of exposing a marker in **operands**. They do not measure β time.

## Reproduction and limits

Run `python3 -BO box_stack.py`. The test replays the entry and four further complete returns, checks the length and stack recurrences and exercises negative cases. The function `discover(t)` accepts de Bruijn terms starting with $F$ or $H$ applied to words built from these letters by composition, with an optional self-application wrapper. It returns the event count on success and `None` if the pattern or budget fails. Failure gives no verdict. The general induction above is a mathematical proof, with finite checks in Python and no Lean claim.
