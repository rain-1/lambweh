# Five unused binders and a second iteration problem

*Lambweh note 187 · [45-C](../VERIFICATION.md#45-bits) · [A different cancellation law in 45-B](184-infinite-prefix.md)*

    010001101000011001011000000001111100111101010
    (λd. d d) (λx. x (x (λy. λz. λw. x (y w)) x))

**Result.** There is an exact reduction of the full-normalization problem to two applications of a derived operator $E$ to a specified seed. At least five leading lambdas can be exposed with unused binders. This finite calculation leaves the full verdict open.

Use ordinary β-conversion under all contexts, with no η. Equality in the equations means β-conversion. Write $K(t)=λu.t$ with a fresh binder, $x\circ y=λw.x(y w)$, $[x]=λy w.x(y w)$, and $W(x)=λy.K(x y)$. The distinction is important. $K(x)$ ignores its next argument. $W(x)$ accepts the next argument and delays its **answer** by one unused binder.

## A common shape with 44-A

Use the following operators.

$$
\begin{aligned}
H(x)&=λy.K(x\circ y), &F&=λx.x(x\,H(x)\,x),\\
Z(x)&=H(W(x)), &V(x)&=x(x(Z(x))),\\
D&=[F], &J(a)&=V(D\circ a).
\end{aligned}
$$

The 44-A operator of [note 185](185-ternary-extinction.md) also has the shape $x(x(Z(x)))$, there with $Z(x)=x\circ B$. Here $Z(x)y=K(W(x\circ y))$. This comparison does not imply that the two inputs normalize together.

Two cancellations follow directly by substitution.

$$ F(K(t))=t,\qquad F(W(t))=K(V(t)). $$

For the second, the inner $W(t)\,H(W(t))\,W(t)$ drops its last argument, giving $t(Z(t))$. Also $V(K(t))=t$.

Put $P=H(F)=W(D)$ and $Q=H(P)$. Since $P Q P=F\circ Q$, the following reduces the original $M$.

$$
\begin{aligned}
M&=F F=F(F P F),\\
F P F&=F\circ F\circ Q=F\circ[P]=W(J),\\
M&=K(V(J)).
\end{aligned}
$$

For the middle line use $Q y=K(P\circ y)$ and $F(P\circ y)=F(W(D\circ y))$. All the functions identified by calculating on a formal argument here and below have explicit outer lambdas, possibly after reduction. We compare their bodies under those binders.

## Removing two more binders

Define $Y(a)=V(J\circ a)$, $U=W^2(Y)$, and $E=D\circ Y\circ Z([U])$. The exact second problem is

$$ M=K^3(V(E))=K^3(E(E(Z(E)))). $$

Here is a derivation. For a fresh variable $w$, $(D(K(t)))w=F t$, so $D(K(t))=K(F t)$. Also $J(K(t))=V(K(D t))=D t$. Therefore

$$
Y(K^2(t))=V(K(J(K(t))))=D t,\qquad
D\circ Z(J)=U.
$$

For the second identity, acting on $a$ gives $D(K(W(J\circ a)))=K^2(V(J\circ a))$. Consequently $Y\circ U=D\circ Y$. A further simplification is

$$ J\circ Z(U)=[U], $$

because its action on $a$ is $D(W(U\circ a))=U\circ a$. In general $D(W(t))=t$ for a term with an exposed lambda, as its body on $w$ reduces to $t w$ and then to that lambda's body with its binder renamed. Here $t=U\circ a$ has an explicit binder.

Write $s=Y(Z(U))=V([U])=U\circ U\circ Z([U])$. By $Y\circ U=D\circ Y$ this gives $s=W^2(E)$. Now

$$
\begin{aligned}
J(Z(J))&=V(U)=U(U(Z(U)))=K^2(D s),\\
V(J)&=J(K^2(D s))=K(F(D s)),\\
D s&=F\circ W^2(E)=W(E),\\
M&=K^2(F(W(E)))=K^3(V(E)).
\end{aligned}
$$

## The next cancellation is different

In fact $E a$ returns at least two unused lambdas for **every** $a$. Set $e=[U]\circ a$ and $z=F\circ e$. The identities above give

$$
\begin{aligned}
E a &= D(Y(K(W(e))))=D(J(W(e)))=D(V(W(z))),\\
&=K\big(F(z(K(z(Z(W(z))))))\big).
\end{aligned}
$$

The first line uses $Y(K(t))=J t$ and $D\circ W(e)=W(F\circ e)$. For any $v$, $e v=U\circ(a v)=W^2(Y\circ(a v))$. Thus $z v=F(e v)$ returns two unused lambdas, since $F(W^2(t))=K(V(W(t)))$ and $V(W(t))$ itself starts with $K$. The outer $F$ removes one of those lambdas and the outer $K$ restores it. This proves the five-binder lower bound for $M$. By confluence a common reduct with the original keeps those binders unused.

There is an exact hand check on the special inputs $a=K^2(t)$. Now $e v=U\circ K(t)=K(U t)$ and $z v=U t$ independently of $v$. Substitution gives

$$ E(K^2(t))=K^2(Y t). $$

So if $E(Z(E))=K^2(r)$, then $M=K^5(Y r)$. The operator at the next stage has changed. No induction to infinitely many lambdas follows from the five exhibited here.

## A discrete version with no binders

There is also a short ordered-tree problem with exactly the same verdict. Start with the pair of leaves $(f,f)$. Trees are built from $f$, a dot, unary $h(t)$, and pairs $(t,u)$. In a state $(t;L)$ the list $L$ is a stack with the first argument on the left. Begin at the initial tree with empty list. Use these rules.

| Current tree | Action |
|---|---|
| $(a,b)$ | Move to $a$ with $b$ prepended to the stack. |
| $f$ | Take $x$ off the stack. Move to $x$ with $((x,h(x)),x)$ prepended to the remaining stack. |
| $h(t)$ | Take $a,b,c$ off the stack. Move to $t$ with $(a,c)$ prepended to the remaining stack. Discard $b$. |
| dot | Make one new state for each stack entry, each with empty stack. An empty stack gives no children. |

Supply dots at the **end** whenever a rule needs more arguments. Pair nodes denote application, and $h(t)$ denotes $H(t)$. This is precisely head reduction continued under missing binders, with the names of opened variables forgotten. A dot never changes back into a function. Its arguments must be normalized independently. Thus the program normalizes exactly when this finitely branching tree of states is finite, by the normal-order theorem. The administrative pair moves alone cannot continue forever, since they descend the left child.

An equivalent test counts only $f$ moves whose popped tree contains at least one $f$. An infinite branch must see infinitely many such moves. Otherwise, after the last one, each $f$ move strictly decreases the total number of $f$ leaves in the state including the stack. The other moves never increase it. Once $f$ moves stop, the same argument applies to $h$ nodes. With neither kind of move, only a finite tree of pairs and dots remains. Conversely infinitely many counted moves on one branch suffice for divergence. This criterion explains why a trace that follows a discarded copy would give a spurious proof.

## An extinction test with losses

Process one move per live state per generation. Count all $f$ leaves in all trees and stacks, with multiplicity. Initially $m=2$. A pair step or a dot split preserves the total. The two other changes are

$$
\Delta_f=3m(x)-1,\qquad \Delta_h=-m(b).
$$

The $f$ step spends one leaf and turns one copy of $x$ into four. The $h$ step loses exactly the middle argument. Extinction of $f$ is necessary and sufficient for full normalization, since a generation with no $f$ can have only finite paths by the preceding argument. Equivalently, for some finite generation the accumulated number of $f$ moves plus the accumulated mass erased by $h$ must equal two plus three times the sum of the masses supplied to the $f$ moves. All sums stop at that generation.

These identities and the tree criterion are paper arguments. The known 16 weak-head steps count ordinary contractions from the original bits. The equations use compatible reductions and give no comparable step count.
