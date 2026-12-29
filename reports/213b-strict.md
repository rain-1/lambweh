# A cost that survives every argument stack

*Lambweh note 213b · [Specialist 8, broad row 23](../results/reconcile46/full46.csv) · [Equation checks](../strict46.py)*

~~~text
0100010110101000011000000111100111001111000110
(λu.u u u) F
F = λx.x (λy z.x (y (x (λw.z))))
~~~

**The program reaches weak head but has no full β-normal form.** The proof follows an increasing tower of arguments under fresh binders. It must handle erasures. A nonterminating computation in a subterm can disappear when the surrounding term receives an argument.

Write $K z=\lambda w.z$ with a fresh binder, $L(x)=\lambda y z.x\,(y\,(x\,(K z)))$, and $F=\lambda x.x\,(L(x))$. K and L denote literal templates, substituting capture-free. Use ordinary left associativity and β alone. Define

$$
 Y=\lambda p q.F\,(F\,p\,q),\qquad B=L(L(F)).
$$

The source reduces to $F F F$, then $L(F)\,B\,F\to^*F(B F)$ since $F(K z)\to^* z$. Moreover

$$
 B F\to^*\lambda p q.F\,(F\,(K(F p))\,q)\to^*Y.
$$

Indeed $L(F)(K p)$ reduces to $K(F p)$ and $L(F)\,t\,q\to^*F(t q)$. So the full question reduces to normalization of $Y\,(L(Y))$. These initial conversions may simplify subterms in any order by confluence. From here on use the literal Y above.

## A quantitative notion of strictness

For a term t, possibly open, let $N(t)$ count normal-order β-steps to normal form **plus the number of lambdas in that normal form**, with value infinity on divergence. Normal order means leftmost outermost, including under lambdas. By standardization finiteness is equivalent to existence of a β-normal form. A head contraction costs one. At a rigid variable head, N is the sum of the costs of its arguments. At an exposed lambda we may apply the term to a fresh rigid name without changing N. The additional β-step pays exactly for the binder removed.

Put

$$
 c(t)=\min_{\sigma} N(t\,\sigma)
$$

over all finite argument lists, including empty. A term can have $c(t)<N(t)$ since the right argument can erase work. Call t **hereditarily strict** here when for every prefix $\sigma$ and argument v,

$$
 c(t\,\sigma\,v)\ \ge\ c(v).
$$

This is inherited by every partial application. We have $c(K v)\ge c(v)$ by opening the binder or consuming a supplied argument. Also $c(Y v)\ge c(v)$, since on any first argument w, opening on a fresh variable if necessary,

$$
 Y\,v\,w\to^* F\,(F\,v\,w)
 \to (F\,v\,w)\,(L(F\,v\,w))\to
 v\,(L(v))\,w\,(L(F\,v\,w)).
$$

Any previous tail remains at the end. Nothing here assumes Y is hereditarily strict.

One more observation about cost. Replacing a subterm $(K u)\,v$ by u cannot increase N. Mark that erasing redex. Carry the marks when a contraction duplicates a subterm and project each marked redex to its returning branch. A normal-order step at a marked redex projects to equality. Every other step projects to a normal-order step, since the traversal cannot enter either branch of an uncontracted marked redex. More explicitly, on the path from the root to the next redex, an earlier application can acquire a lambda operator by projection only if its operator is itself a marked redex. That marked redex would then be visited first. The endpoint contains no marks. This proves the inequality, including the final lambda count.

## Generating strict arguments

Take $Z_0=Y$ and for a sequence of distinct fresh rigid names $r_n$ define

$$
 Z_{n+1}=L(L(Z_n))\,(Z_n(K r_n)).
$$

The key is a stronger property than hereditary strictness. For every $n\ge1$,

$$
 Z_n\text{ is hereditarily strict},\qquad
 \boxed{c(Z_n x)\ge N(Y x)}.
$$

In particular the first argument of $Z_n$ demands a **full** quotation of $Y x$ even if the caller supplies arbitrary further arguments.

For the base case set $r=r_0$. With two arguments x and y the actual head steps give

$$
 Z_1 x y\to^* Y\,u,\quad
 u=Y(K r)\,(L(Y)(K x))\,(Y(K y)).
$$

Apply $Y u$ to one further argument w. When testing a shorter stack, open missing lambdas with fresh names. By the displayed head trace for Y, u becomes the head followed by operands including w and any remaining tail. Using that trace again, u exposes rigid r with **both** $L(Y)(K x)$ and $Y(K y)$ among its operands. More precisely $Y(K r)\,d\to^*r\,d\,(L(F(K r)\,d))$ and the remaining operands are untouched. Thus the costs of w and every later operand are paid. We also pay at least $c(y)$ because $N(Y(K y))\ge c(K y)\ge c(y)$. Finally $L(Y)(K x)$ opens to $Y((K x)(Y(K a)))$ for fresh a. Its cost is at least $N(Y x)$ by the erasing-redex observation. This proves both properties since $N(Y x)\ge c(x)$.

For the induction let $Z=Z_n$ and $Q=Z(K r_n)$. Both are hereditarily strict. The head steps are

$$
 Z_{n+1}\,x\,y\to^*
 Z\big((Q\,(L(Z)(K x)))\,(Z(K y))\big).
$$

Any later argument is charged by outer Z. For y use hereditary strictness of Z and Q, then $c(Z(K y))\ge c(K y)\ge c(y)$. For x the very same rule instead gives a lower bound $c(L(Z)(K x))$. With any first argument a, opening fresh if necessary, this term reduces to $Z((K x)(Z(K a)))$. By induction its cost with arbitrary tail is at least $N(Y((K x)(Z(K a))))\ge N(Y x)$. Thus the property passes to the next level.

## The infinite descent

Open $Y(L(Z_n))$ with $r_n$. The head trace for Y, followed by expansion of $L(Z_n)$, gives

$$
 Y(L(Z_n))\,r_n\to^*
 Z_n\,Z_{n+1}\,(L(F\,(L(Z_n))\,r_n)).
$$

For $n\ge1$ this strictly charges $N(Y Z_{n+1})$. Now $Y Z_{n+1}$ opens to a computation with head $Z_{n+1}$ and **first operand $L(Z_{n+1})$**, again by the trace for Y. We therefore pay $N(Y(L(Z_{n+1})))$. If $n=0$, the first display already has $Y Z_1$ with an extra operand. The same head trace applies with that operand supplied, and reaches $Z_1(L(Z_1))$ with a tail. This starts the descent without assuming hereditary strictness for $Z_0$.

Thus if $N(Y(L(Y)))$ were finite, each successive $N(Y(L(Z_n)))$ would be strictly smaller. This contradiction proves full divergence. The argument also covers the entire family $Y(L(Z_n))$.

## Replay

Run `python3 -BO strict46.py`. The code checks the original BLC against the definitions and the first four head traces with fresh variables. It also checks the base and induction identities directly by de Bruijn β-reduction. The simultaneous induction and the cost argument remain mathematical proofs. The proof uses the concrete syntax of Y after the initial simplifications. Arbitrary β-conversions need not preserve the costs used in the induction.
