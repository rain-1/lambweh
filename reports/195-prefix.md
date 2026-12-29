# Two permanent binders per round

*Lambweh note 195 · [Replay and recognizer](../prefix46.py) · [One permanent binder in 45-B](184-infinite-prefix.md)*

**The following 46-bit input reaches weak head in 22 contractions but has no full β-normal form.** It is row 19 of the 33-case specialist list and data row 63 of the [larger archive](../results/rankings/remaining46.csv).

~~~text
0100011010000101100000000111110011111000111010
(λd. d d) (λx. x (λy z u. x (x (λv. z))) x)
~~~

Use full capture-avoiding β-reduction under arbitrary contexts, without η. Write $K(t)=\lambda w.t$ for an unused fresh binder. Put

$$
 B(t)=\lambda y z u.t\,(t\,(K(z))),\qquad
 F=\lambda x.x\,(B(x))\,x .
$$

Write $F^m(t)$ and $K^m(t)$ for repeated nesting, so $F^2(t)=F(Ft)$. The basic cancellations are

$$
 F(K(t))\to^* t\,(K(t)),\qquad F(K^2(t))\to^*t.
$$

In both cases the lambda in operator position receives two operands, first $B$ of the input and then the original input. Thus we can always cancel one $F$ against two consecutive $K$s, even within a much larger term.

## A family that alternates between two shapes

Define closed abstractions

$$
\begin{aligned}
 Q_{2n} &= \lambda z.K^{2n+2}\big(F^{n+2}(z)\big),\\
 Q_{2n+1} &= \lambda z.K^{2n+3}\big(F^{n+3}(K(z))\big).
\end{aligned}
$$

The main calculation is

$$
 B(Q_i)\,t\ \to^*\ Q_{i+1} \qquad(i\ge0) .
$$

The operand $t$ disappears. The result of the first contraction is $\lambda z.K(Q_i(Q_i(K(z))))$. The two copies look expensive, but most of the second copy's unused binders cancel the first copy's applications. For even $i=2n$ expand the two copies beneath $\lambda z$, giving the body

$$
 K^{2n+3} F^{n+2} K^{2n+2} F^{n+2} K(z)
 \ \to^*\ K^{2n+3} F^{n+3} K(z).
$$

Juxtaposed powers in these expressions compose from right to left. The middle $2n+2$ binders cancel $n+1$ calls. For odd $i=2n+1$ the corresponding body is

$$
 K^{2n+4} F^{n+3} K^{2n+4} F^{n+3} K^2(z)
 \ \to^*\ K^{2n+4} F^{n+3}(z).
$$

Here the middle block cancels $n+2$ calls and one more cancellation occurs at the far right. The extra inner $K$ appears on exactly the odd indices.

## Entering the family

Write $A=B(F)$ and $P=\lambda z.K(F(z\,(K(z))))$. After the first contraction of the source we have

$$
\begin{aligned}
 F F &\to F\,A\,F \to A\,B(A)\,A\,F\\
     &\to^* F(F(K(A)))\to^* F(A(K(A)))\to^*F\,P .
\end{aligned}
$$

Indeed $A\,t$ reduces to $\lambda z.K(F(F(K(z))))$ for every $t$. Use the first cancellation inside. Then

$$
 F\,P\to P\,B(P)\,P
 \to^* F\big(B(P)\,(K(B(P)))\big)
 \to^* F(Q_0).
$$

For the last step, $B(P)t$ gives $\lambda z.K(P(P(K(z))))$. Expanding the first $P$ yields the body $K^2(F(P(K(z))\,(K(P(K(z))))))$. Since $P(K(z))\,a\to^*F(z)$ for every $a$, this is exactly the required reduction to $Q_0$.

## The recurring state

Set $S_n=F^{n+1}(Q_{2n})$, $E=Q_{2n}$ and $O=Q_{2n+1}$. We claim

$$
 S_n \ \to^*\ K^2(S_{n+1}).
$$

First unfold the innermost $F\,E$ to $E\,B(E)\,E$. The second argument consumes one of the $2n+2$ unused binders produced by the first. Consequently

$$
 S_n \to^* F^n K^{2n+1} F^{n+2}(B(E))
     \to^* K F^{n+2}(B(E)).
$$

Keep this outer $K$ permanently. Inside it, $F(B(E))$ gives $B(E)\,B(B(E))\,B(E)\to^* O\,B(E)$ by the successor law. Hence

$$
\begin{aligned}
 F^{n+2}(B(E))
 &\to^* F^{n+1} K^{2n+3} F^{n+3} K(B(E))\\
 &\to^* K F^{n+3} K(B(E))\\
 &\to^* K F^{n+2}(B(E)\,(K(B(E))))\\
 &\to^* K F^{n+2}(O).
\end{aligned}
$$

This supplies the second permanent $K$. Finally expand the innermost $F\,O$ to $O\,B(O)\,O$ and cancel the remaining even block.

$$
\begin{aligned}
 F^{n+2}(O)
 &\to^* F^{n+1} K^{2n+2} F^{n+3} K(B(O))\\
 &\to^* F^{n+3} K(B(O))\\
 &\to^* F^{n+2}(B(O)\,(K(B(O))))\\
 &\to^* F^{n+2}(Q_{2n+2}) = S_{n+1}.
\end{aligned}
$$

This completes the induction. There is a reduct $K^{2m}(S_m)$ for every $m$. No reduction of this reduct can remove its leading lambdas. By confluence any normal form of the source would have to start with arbitrarily many lambdas. That is impossible. The same argument excludes a head normal form ending its lambda prefix in a variable spine.

## Whole application trees and an exact proof cost

Having reducts with arbitrarily many leading **unused** lambdas is stable under application to any finite list of operands. Start with enough lambdas to absorb the list and still retain the desired number. It is also preserved by $t\mapsto F\,t$, since $F\,t\to t\,B(t)\,t$.

Thus every application tree of at least two copies of $F$ has this property. Induct on the tree. The base is $F\,F$. If the left child is composite it supplies the property. Otherwise the right child is composite and the second observation applies. Each tree therefore has a weak-head normal form by standardization, yet no full normal form. The single leaf $F$ is already normal.

The [script](../prefix46.py) uses 19 contractions to reach $S_0$ from the original source. Three more produce an outer lambda. It separately checks the actual weak-head count by call-by-name evaluation. An even successor calculation costs $3n+6$ contractions and an odd one $3n+12$, counting the discarded operand as unevaluated. The first, second and third displays in the round use respectively $3n+3$, $9n+19$ and $6n+20$ contractions. Thus $19+9m(m-1)+42m$ contractions suffice to exhibit $2m$ leading unused binders. This prices the displayed proof path. Other reduction orders can take different amounts of work.

## Replay and limitations

~~~sh
python3 -BO prefix46.py
python3 -BO prefix46.py --panel
~~~

The first command checks the symbolic laws with open de Bruijn arguments, replays the launch and the first five complete rounds by individual β contractions, and tests the recognizer. The induction is a paper proof. The second runs the recognizer on the [note 188 panel](188-weighted.md). It matched eight full questions, one at 46 bits, one at 48 and six at 50. The rule looks for $F\,F$ or one of the first three states on a demanded spine, permitting trailing operands. It follows head steps, bodies of exposed lambdas and operands of rigid spines. An optional β pass can simplify the original source first. Full normalization is invariant under that pass. No conclusion follows from an unsuccessful search.
