# A function that renews its own calling convention

*Lambweh note 220 · [Program panel](../results/round218/remaining46.csv) · [Symbolic search](../heads46.py)*

**46-bit specialist 7, broad row 22, diverges at weak head.** In particular it has no full β-normal form. The return is easy to miss because every lap changes the code of the operator. All that survives is what it does on one arbitrary argument.

~~~text
0100010110101000011000000111100101110001101110
(λu.u u u) (λx.x (λy z.x (y (λw.z) x)))
~~~

Use call by name to the first lambda, without η. Write $K(t)=\lambda w.t$ and use fresh binders in every template. Define

$$
 H(t)=\lambda y z.t\,(y\,K(z)\,t),\qquad F=\lambda x.x\,H(x),
 \qquad C(v)=H(v)\,H(H(v))\,F.
$$

The source reduces to $F F F$, then $F\,H(F)\,F$, then $C(F)$.

## The invariant

Write $a\leadsto b$ if $a$ β-reduces in zero or more steps to $b$ with some possibly empty list of additional arguments. This relation composes, since the next reduction can act on the known prefix. We **cannot** replace $a$ by $b$ in argument position or assume that a newly supplied argument comes before the unknown list. Plain arrows denote actual reductions without any discarded arguments.

Call a closed $v$ admissible if it is literally $F$ or satisfies

$$
 \forall t\text{ closed},\qquad v\,t\leadsto t\,H(t)\,F.
$$

Both cases give $v\,t\leadsto t\,H(t)$. The extra $F$ will matter once per lap. For every admissible $v$ we will construct $E$ satisfying the stronger clause and show $C(v)\leadsto C(E)$, starting with a forced contraction.

For a fixed $v$ use these abbreviations.

$$
\begin{aligned}
 Z&=H(v),& L&=H(Z),& Q(t)&=L\,K^2(t)\,v,\\
 T&=L\,K(F)\,v,& X&=Q(H(T)),& D&=H(X)\,T,\qquad E=Q(D).
\end{aligned}
$$

Expanding $L$ yields the exact reductions $Q(t)\to^*Z\,t$ and $T\to^*Z\,(F Z)$. One constant consumes one argument, two constants consume both.

## Two uses of the same relay

First calculate the action of $T$.

$$
\begin{aligned}
 T\,t &\to^* v\,((F Z)\,K(t)\,v)
 \leadsto (F Z)\,K(t)\,v\\
 &\to^* Z\,L\,K(t)\,v
 \to^* v\,Q(t)\,v\\
 &\leadsto Q(t)\,H(Q(t))
 \to^* Z\,t\,H(Q(t))\\
 &\to^* v\,(t\,K(H(Q(t)))\,v)
 \leadsto t\,K(H(Q(t)))\,v .
\end{aligned}
$$

Thus $T\,t\leadsto v\,Q(t)$ and $T\,t\leadsto t$. For $t=K^2(x)$ there is a stronger conclusion

$$
 T\,K^2(x)\leadsto x\,H(x)\,F.
$$

Indeed the operand of the last $v$ reduces exactly to $x$. If $v$ satisfies the stronger clause we are done. If $v=F$, keep the extra $v$ in $v\,Q(t)\,v$. We have an exact step to $Q(t)\,H(Q(t))\,F$, so the extra $F$ survives through the next two exact reductions and we reach $F\,x\,F\to x\,H(x)\,F$. This explains why the weaker seed can start the induction.

Now $X\,r\to^*Z\,H(T)\,r\to^*v\,(H(T)\,K(r)\,v)\leadsto H(T)\,K(r)\,v\to^* T\,(r\,T)$. Consequently

$$
\begin{aligned}
 E\,x &\to^* Z\,D\,x \to^* v\,(D\,K(x)\,v)
 \leadsto D\,K(x)\,v\\
 &\to^* X\,(T\,K^2(x)\,X)\,v
 \leadsto T\,(T\,K^2(x)\,X\,T)\\
 &\leadsto T\,K^2(x)\,X\,T \leadsto x\,H(x)\,F.
\end{aligned}
$$

This proves admissibility of $E$ independently of any divergence hypothesis. To finish the lap,

$$
\begin{aligned}
 C(v)&\to^* v\,T\leadsto T\,H(T)
 \leadsto v\,Q(H(T)) = v\,X\\
 &\leadsto X\,H(X)\leadsto T\,(H(X)\,T)=T\,D\\
 &\leadsto v\,E\leadsto E\,H(E)\leadsto H(E)\,H(H(E))\,F=C(E).
\end{aligned}
$$

If any such $C(v)$ reached a lambda, choose one with minimum call-by-name cost. The first step of the lap is forced. Subsequent β-reductions cannot increase the remaining finite cost by the [residual argument in note 212a](212a-reverse.md#why-this-grammar-proves-divergence). Removing trailing arguments cannot increase it either, since the operator is demanded first. Hence $C(E)$ would have strictly smaller cost, a contradiction.

## Discovery and replay

[heads46.py](../heads46.py) checks the three template contractions on fresh variables and runs a symbolic stack evaluator. It searches for a later prefix $H(e)\,H(H(e))\,F$, extracting $e$ from the head. It then applies that expression to a fresh opaque $x$ and checks for the prefix $x\,H(x)\,F$. The only assumption about a symbolic $v$ is its stronger clause. When using it the machine discards the **entire** older stack. When using the concrete $F$ it keeps the stack. Constant applications inside new operands are simplified immediately by exact reductions.

For both seeds the return takes 44 machine transitions and the probe takes 26. These are symbolic transitions, not β-costs. The template and the invariant are supplied by hand. The successor expression is discovered. The recognizer also accepts closed seeds passing a bounded fresh-variable test and detects the prefix beneath leading lambdas, where it concludes only absence of a full normal form.

~~~sh
python3 heads46.py results/round218/remaining46.csv results/round219/open47.csv \
  results/rankings/remaining48.csv results/rankings/remaining50.csv \
  results/round218/remaining49.csv
~~~

On these panels the recognizer finds specialist 7 and four larger relatives. Prefixing its BLC with `00` or `0000` gives the two full negatives under lambdas. The other two are weak-head negatives at 50 bits. No member of the 107 at 47 bits or 605 at 49 bits was decided by this test. This is a mathematical argument with executable checks, without a Lean formalization.

## A second relay, still open

For **specialist 32**, broad row 108, a related calculation reveals a fixed block of **423 arguments**. The following definitions are local to this section. Keep $K$ but change both $H$ and $F$.

~~~text
0100011010000110011000000101111001111000110110
(λu.u u) (λx.x (x (λa b.x (x (λz.b)) a)))
~~~

$$
\begin{aligned}
 H(t)&=\lambda a b.t\,(t\,K(b))\,a,&F&=\lambda x.x\,(x\,H(x)),\\
 J&=H(F), &W&=H(J),\qquad V=H(W),\\
 D(y)&=J\,K(y), &G(y)&=F\,V\,D(y),\\
 U_y&=H(W\,K(D(y))), &T&=H(W\,V).
\end{aligned}
$$

The uniform result is $G(y)\to^* y\,a_1\ldots a_{423}$ with $a_6=K(y)$. No reduction inside $y$ is needed. Thus $n$ nested copies of $G$ return their argument with exactly $423n$ extra arguments by this strategy. The sixth argument of the first block reintroduces the returned expression under a constant.

**Finite proof by symbolic reduction.** The function `relay32` in [the checker](../heads46.py) builds a shared syntax tree with opaque variables $x,y$. The only contractions are $F\,b\to b\,(b\,H(b))$, $H(v)\,a\,b\to^* v\,(v\,K(b))\,a$, $K(v)\,a\to v$, and the derived $F\,K(v)\to^*v$. They are allowed inside newly built arguments. At the head the evaluator consumes one or two arguments according to the displayed rules. It refuses to step on a variable. Each recorded reduction therefore survives arbitrary substitution. These are replayable finite computations, not a claim that every strategy will yield the same list.

| Start | Head reached | Pending arguments | Additional check | Head transitions |
|---|---|---:|---|---:|
| $F F$ | $F$ | 13 | prefix $G(G(T))$ | 32 |
| $G(y)$ | $U_y$ | 13 | second $K(U_y)$ | 24 |
| $U_y\,x\,K(U_y)$ | $y$ | 412 | sixth $K(y)$ | 1063 |
| $G(y)$ | $y$ | 423 | sixth $K(y)$ | 1087 |
| $T\,x\,y$ | $y$ | 846 | fifth $K^2(y)$ | 2178 |
| $F F$ | $T$ | 857 | | 2206 |

The lengths fit together exactly. In $G(y)$, the first two arguments supplied to $U_y$ start the return, leaving $13-2+412=423$. Each layer of $G$ adds its own block before the existing suffix. So $F F$ reaches $T$ with $11+2\cdot423=857$ arguments.

There is also a short explanation for the doubling in the $T$ row. Expanding $W$ gives $W\,a\,b\to^*F\,a\,D(b)$. Therefore

$$
 T\,x\,y \to^* W\,V\,(W\,V\,K(y))\,x
 \to^*G(G(K(y)))\,x .
$$

Two returns supply 846 arguments. $K(y)$ consumes the first, revealing $y$ with 845 arguments plus $x$. The old sixth becomes the fifth. We still need control of those arguments on subsequent calls. A large stack alone cannot prove divergence because an argument can consume arbitrarily many entries. **Neither 32 nor specialist 3 is classified by this analysis.**
