# A constant disappears before a call

*Lambweh note 213d · [46-bit specialist case 6](../results/reconcile46/full46.csv), broad row 21*

~~~text
0100010110101000011000000110000111110011110110
(λu.u u u) F
F a = a T_a
T_a b c = c (λd.a (b c))
~~~

Consider full β-normalization without η. Write $K(t)=\lambda d.t$ and $R(t)=\lambda x.x\,K(t)$ with fresh binders. Let

$$
 V(a,b)=T_a b,\quad H=V(T_F,F),\quad P(x)=V(F,x),\quad W=F T_H.
$$

**Claim.** The source has a full normal form if and only if $F(P(W))$ does. The latter question remains open.

The key observation is that every $V(a,b)$ consumes a constant argument by returning the payload. Thus with X any $V(u,v)$ the useful reductions are

$$
 V(a,b)X\to^* a(b X),\qquad
 V(a,b)T_c\to^* R(c(a(b T_c))),\qquad
 R(t)X\to^* t.
$$

The second identity follows by reducing $T_c K(a(b T_c))$ under the remaining binder. In particular $F(V(a,b))$ always exposes an R.

The source reduces to $F F F$. Substitution gives $F F\to^* T_F T_{T_F}$, so $F F F\to^* F H$. Then

$$
 F H\to^* R(H(T_F(F T_H)))=R(H(P(W)))\to^*R(P(F(P(W)))).
$$

Now $q=F(P(W))$ reduces to $R(z)$ for some z. An R wrapper preserves full normalizability in both directions, since its head is rigid after opening and its sole operand is a constant abstraction. On opening $P(q)$ at a fresh variable x, the body reduces to $x\,K(F(x\,K(z)))$. This rigid application normalizes exactly when the payload of its constant argument does. That payload takes the step

$$
 F(x\,K(z))\to (x\,K(z))\,T_{x\,K(z)}.
$$

This normalizes exactly when z does. Necessity follows from the first operand at the rigid head. For sufficiency, after normalizing z the body of the final T reduces under its binders to $c\,K(x\,K(z)\,(b c))$, already normal. Confluence proves the equivalence. There is no bound here on the size of a possible normal form.
