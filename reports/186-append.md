# The argument that 45-A appends twice

*Lambweh note 186 · [45-A](../VERIFICATION.md#45-bits)*

    010001100110100001100000011110000101110101110
    (λd. d (d d)) (λx. x (λy. λz. x (λw. z w y)))

**Result.** Full normalization is equivalent to a particular call $C(p)(p\star h)$. The same $p$ occurs on both sides, and both sides separately normalize. A sufficient condition for the call to normalize holds on a restricted set of inputs. Whether the whole call normalizes remains open.

Use full β-reduction under lambdas, without η. Write $N$ for the normalizing open terms in the nonerasing fragment λI. Membership is invariant under β-conversion within this fragment. Every subterm of a member belongs to $N$ by [note 34](34-nonerasing.md). Application associates left. The notation $\star$ appends one argument **after** the next one.

$$
s\star t=λw.s\,w\,t,\qquad H(s)=λa b.s(b\star a),\qquad F=λx.x(H(x)).
$$

## Exact equations

Write $A=H(F)$, $B=H(A)$, $C(t)=A t$. Then
$C(t)y=_{\beta} y\,H(y\star t)\,t$ and $B a b=_{\beta} C(b\star a)$. Define

$$
\begin{aligned}
V(t)&=H(B\star t), &W(t)&=H((B\star t)\star B),\\
P(t)&=t\star V(t), &R(t)&=P(t\star W(t)),\\
T&=H(H(C(B))\star B), &u&=T\star W(T).
\end{aligned}
$$

The following table supplies a hand check. All letters stand for arbitrary terms where appropriate and equality means β-conversion.

| Call | Result |
|---|---|
| $V(t) a b$ | $C(t\star(b\star a))$ |
| $C(t) B$ | $C(P(t))$ |
| $W(t) a b$ | $C(P(t\star(b\star a)))$ |
| $C(B)(B\star t)$ | $C(R(t))$ |
| $T a b$ | $C(R(b\star a))$ |

For the first line expand $B(b\star a)t$. For the second use $B\,V(t)\,t$. The third follows from the first with an extra $B$. The fourth is $B\,W(t)\,t\,B$, so apply the second to $C(t\star W(t))$. The last is the fourth on $b\star a$.

The original program reduces to $F(F F)$. Since $F F=_{\beta} F A=_{\beta} A B=C(B)$, its next form is $C(B)(H(C(B)))=_{\beta} C(B)(B\star T)$. By the table it is β-equivalent to $C(R(T))=C(P(u))$.

Both $H(t)$ and $C(t)$ belong to $N$ exactly when $t$ does. For $H$ its body applies $t$ to $b\star a$ for fresh variables. This argument can accept any finite list of normalizing terms and still normalize. For $C$ use the displayed formula with fresh $y$ and the same observation about $y\star t$. Necessity follows by subterm closure. The substitution justification is given below.

Choose a fresh rigid $x$ and put

$$
L=W(T)\star x,\qquad p=R(L),\qquad h=H(V(u)\star p).
$$

Now $u x=_{\beta} C(p)$, so $P(u)x=_{\beta} C(p)V(u)=_{\beta} C(u\star(p\star h))$. Open the latter append with another fresh name $y$. Its body is $u y (p\star h)$. We may identify $y$ with $x$ for normalization since these are free rigid names. This changes no β positions, even after further reductions. Therefore

$$
M\in N\quad\Longleftrightarrow\quad C(p)(p\star h)\in N.
$$

## A closure calculation for the two sides

Call a term **inert** if it stays in $N$ after every finite list of arguments in $N$, including the empty list. Write $I$ for this class. Applying an inert term to a member of $N$ gives another inert term. If $i\in I$ and $t\in N$, then $i\star t\in I$. Conversely, if $q a\in I$ for every $a\in N$, then $q\in I$ by testing on a fresh variable as well.

An inert term can also be supplied as an argument to **any** member of $N$. Normalize the operator first. In a lambda body substitute the inert term for its bound variable. Induct on the normal body, processing every argument of a variable spine first. At a replaced head the defining property of $I$ finishes the proof. Other heads stay rigid. This also proves $t\star i\in N$ for $t\in N,i\in I$. In particular $C(t)i\in I$ by its formula. Further, $V(t)\in N$ for $t\in N$ by its table entry on fresh parameters, so $P(i)\in I$ for $i\in I$.

Use two more classes of open λI terms.

* $d\in D$ if each $d a$ for $a\in N$ is β-equivalent to $C(i)$ for some $i\in I$.
* $g\in J$ if each $g a$ for $a\in N$ is β-equivalent to $C(d)$ for some $d\in D$.

Testing on a fresh variable shows $D,J\subseteq N$. The witness may depend on the input. All tests below are on actual terms, including their captured arguments.

**1. $P(D)\subseteq D$.** Write $d a=_{\beta} C(i)$. Then

$$ P(d)a=_{\beta} C(d\star(i\star H(V(d)\star i))). $$

The inner $H$ normalizes by inert substitution. Therefore $i\star H(V(d)\star i)$ is inert. For every $j\in I$, $d\star j$ is inert, since on an input in $N$ it gives $C(i')j\in I$. This proves the claim.

**2. A test for $C(s)(p\star b)$.** Suppose $s,p\in D$ and $C(i)b s\in I$ for every $i\in I$. Then

$$ C(s)(p\star b)=_{\beta} p\,H((p\star b)\star s)\,b\,s\in I. $$

Indeed $(p\star b)\star s$ on a fresh name gives $C(i)b s$, so the $H$ normalizes. Applying $p$ to that $H$ gives another $C(i')$. Use the hypothesis again. In particular the test always passes for $b\in I$.

**3. $R(J)\subseteq D$.** Fix $g\in J$. On $a\in N$ let $g a=_{\beta} C(p)$ with $p\in D$. Then

$$ (g\star W(g))a=_{\beta} C(P(g\star(p\star b))),\qquad b=H(W(g)\star p). $$

For every $c\in N$ and $i\in I$,

$$ b c i=_{\beta} C(P(g\star(p\star(i\star c)))). $$

The argument of $P$ here is inert. On any normalizing input it gives $C(s)(p\star(i\star c))$ with $s\in D$, covered by test 2 since $i\star c$ is inert. Thus $b c i$ has the form $C(j)$ for inert $j$. In particular $b\star i$ normalizes by opening it on a fresh name.

For $s\in D$, $C(i)b s=_{\beta} b\,H(b\star i)\,i\,s=_{\beta} C(j)s$ with $j$ inert. This is inert because $C(j)s=_{\beta} s\,H(s\star j)\,j=_{\beta} C(k)j$ for some inert $k$. Test 2 now applies to $b$ itself. Hence $g\star(p\star b)$ is inert. This puts $g\star W(g)$ in $D$, and step 1 gives $R(g)\in D$.

## Where the proof stops

For $i\in I$, $W(i)\in N$ by the table on fresh names, so $R(i)\in I$. Therefore $T\star i\in D$ by the table for $T$. In turn $W(T)\star i\in J$ because its value on $a\in N$ is $C(P(T\star(i\star a)))$. Steps 1 and 3 give

$$
u i=_{\beta} C(R(W(T)\star i))\in C(D)\quad(i\in I).
$$

Here membership in $C(D)$ is up to β. Taking $i=x$ proves $p\in D$, in particular $C(p)\in N$. For any $j\in I$, opening $u\star(p\star j)$ on a fresh name gives $C(s)(p\star j)$, inert by test 2. Hence $u\star(p\star j)\in N$. The first table entry now gives $h a i=_{\beta} C(u\star(p\star(i\star a)))\in N$ for $a\in N,i\in I$. This proves $h\in N$ by taking two fresh inputs.

There is one more distinction. To normalize $p\star h$ we need $C(i)h$ on opening the append. This gives $h\,H(h\star i)\,i$, which normalizes by the preceding result since $h\star i\in N$. Thus both sides of the test normalize separately.

**The unresolved interaction is the extra argument $p$.** Test 2 would suffice if every $C(i)h p$ were inert. Step 3 proves the analogous statement when $g$ acts on all of $N$. Here we have only proved the displayed property of $u$ on $I$.

One tempting intermediate strengthening is false. Take $a=λv t.v(t t)$ and $z=λw.w w$. Both belong to $N$ but $a\star z$ reduces to $λv.v(z z)$, which has no normal form. Now $(W(T)\star a)z=_{\beta} C(P(T\star(a\star z)))$. By subterm closure this has no normal form either. Thus $W(T)\star a$ need not be in $J$ for a normal $a$. The counterexample does not decide the concrete test.

The equations and closure implications are paper proofs. No search cutoff, term size or guess about the missing case enters the equivalence.

## The equivalent ordered-forest problem

Here is a version that can be studied without lambda terms or function classes. A tree has a base of one of four kinds $a$, $c$, a dot, or $h(t)$ with a distinguished subtree $t$. Every base also has an ordered list of ordinary children, initially empty. Write $t\star u$ for appending $u$ as the last ordinary child of the root of $t$. Let $b=h(a)$.

Start with a single state consisting of the tree $a$ and the pending list $[b,h(c)]$. In parallel, replace each state by its successors. First remove the first pending tree $x$, using a dot if absent. Insert the root's ordinary children in order **before** the remaining pending list. Strip those children from the root. The following moves refer to this new list.

| Base | Move |
|---|---|
| $a$ | Take $y$ from the list, using a dot if empty. Move to $y$ with $h(y\star x),x$ prepended to the rest. |
| $c$ | Move to $x$ with $h(x\star b),b$ prepended to the list. |
| $h(t)$ | Take $y$ from the list, using a dot if empty. Move to $t$ with $y\star x$ prepended to the rest. |
| dot | Give each actual argument its own state with an empty list. Include $x$ only if it was supplied. |

A synthetic dot in the last row must be omitted to avoid an artificial loop. All trees are copied by value. For example, the first move gives $h(c)$ with $h(h(c)\star b),b$ waiting. The next gives $c$ with the single argument $b\star h(h(c)\star b)$.

To verify the translation, interpret $a,c,h$ as $A,C(B),H$. The initial state is $C(B)(H(C(B)))$. The insertion rule is precisely $(t\star u)x=t x u$. The first two moves implement $A x y$ and $C(B)x$ using the head formula for $C$. The third is the definition of $H$. Missing arguments open the corresponding binders with fresh rigid names and a dot separates all arguments that must normalize. These steps follow the head spine, then recursively inspect every argument of the resulting rigid head. Hence finiteness of the state tree is equivalent to full normalization by the normal-order theorem.

Count $a$ with weight one and $c$ with weight two, everywhere including all pending lists. The initial total is four. Writing $m$ for weight and taking absent operands as weight zero, the changes are

$$
\Delta_a=m(x)+m(y)-1,\qquad \Delta_c=m(x),\qquad
\Delta_h=\Delta_{\rm dot}=0.
$$

These follow by counting both copies of each operand. The $c$ rule replaces its own weight two by two copies of $b$. **45-A normalizes exactly when this total ever becomes zero.** If zero is reached there are only $h$ and dot moves left. Each $h$ move removes one $h$ and no new $h$ is created. The remaining dot moves just visit a finite forest. Conversely a finite state tree eventually has no states. As in [the 44-bit problem](185-ternary-extinction.md), the weight alone does not determine the next weight.
