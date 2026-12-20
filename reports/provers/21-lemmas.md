# 21 · Let a failed call propose the next lemma

[Guide](README.md) · [Stack fold](../../argument_bounds.py) · [Grammar search](../../return_bounds.py) · [Five tests](../118-fold.md) · [Four obligations](../123-wrappers.md)

**Result.** Two searches grow their own induction hypotheses. One learns a finite set of observations of an unbounded stack, proving weak-head divergence even with erasure. The other learns a grammar closed under reduction to a subterm, proving full divergence under a nonerasure check.

## A stack that stores itself

For `010001011010100000010111010000111001100011110` use $K x y=x$,

$$
F x y=x y(H x y),\qquad H x y z=y(z(K x)).
$$

Put $D x=F x$, $C=K F$, $A=D C$. A list $L=[u,v,\ldots]$ acts on $x$ by $P_L(x)=x(K u)(K v)\cdots$. Define $W([])=F$, $W(u:L)=H u(W(L))$. Induction gives $W(L)z\to^*F(P_L(z))$. Let

$$
w_L=W(C:L),\qquad L'=w_L:A:L.
$$

Every advance puts a representation of the old list onto the new one. The concrete seed at lifted instruction 12 is $[H F F,F,F]$. The family theorem applies to any seed passing the tests.

### Read the queries off the desired advance

Write $v=W(A:L)$ and $Y'=H w_L v=W(L')$. Starting with a head contraction,

$$
\begin{aligned}
F w_L v &\to^* w_L v Y'\\
 &\to^*F(P_L(v(K C)))Y'\\
 &\to^*F(P_L(D(P_L(C))))Y'\\
 &\to^*F A Y'\to^*F w_{L'} W(A:L').
\end{aligned}
$$

The fourth line needs only $P_L(C)\to^*A$ and $P_L(D A)\to^*A$. The final advance uses $C Y'\to F$. Every suffix stays behind the displayed calls. The [progress lemma](19-towers.md) turns these segments into a proof of weak-head divergence provided the two facts persist.

### Close the worklist

Represent the unknown old tail by an operation $P_L$. Process a new letter $v$ by $E_v(t)=t(K v)$. The simplifier uses

$$
E_v(F)=D(K v),\quad E_v(K x)\to x,\quad
E_v(D x)\to^* E_v(E_v(x)),\quad E_v(w_L)\to^*D(P_L(v)).
$$

For the third rule, $H x(K v)$ reduces under its binder to $K v$. The last is the list law above. When the old tail receives a new term $t$, tentatively answer $A$ and enqueue the obligation **both** to check $P_L(t)$ at the concrete seed and to reproduce the answer at the successor. Reject unresolved queries that still require a new word. Do not assume the successor theorem while proving it.

Starting from $C,D A$ discovers three more tests, $A,R=D(K A),w_L$. The table shows what remains for the old tail after the two new letters.

| Query | After $w_L$ | After $w_L,A$ |
|---|---|---|
| $C$ | $F$ | $R$ |
| $A$ or $R$ | $D(K w_L)$ | $D A$ |
| $D A$ | $D A$ | $R$ |
| $w_L$ | $D A$ | $R$ |
| $w_{L'}$ | $D A$ | $R$ |

The penultimate row establishes $P_{L'}(w_L)\to^*A$ before it is used in the last row. Every final entry is among the old queries. [The seed calculation](../118-fold.md) verifies all five and also works for lists of two or more copies of $F$. This is simultaneous induction on extensions. A closed queue without seed checks would prove nothing.

## Learning a grammar from the missing operand

Now take `010001101000011000000111100001011011001111010` with

$$
F x=x(H x),\qquad H x y z=x(B y z),\qquad B y z a=a z(y a).
$$

This one **returns a lambda**. The target is full divergence. The [λI theorem](../34-nonerasing.md) lets us follow an infinite compatible reduction because the presentation is nonerasing.

Search a short lifted entry trace for a closed prefix $A s$. Start a grammar with $s$ and ask whether $A X$ contains a call headed by $X$ after progress, and $s Y$ one headed by $A$, for grammar variables $X,Y$. Traverse subterms and contract constant heads. Open missing binders with opaque variables. Opening a bare constant supplies no progress. If a desired operand is a grammar variable or seed, finish. Otherwise abstract **one** grammar-variable occurrence to a hole, generalize opaque leaves independently and propose a new production $W[X]$. Enqueue the obligation that $W[X]\,Y$ yields a call headed by $X$ with a grammar operand.

Here $A=F$ and $s=H F$. The entire queue closes in four lines.

| Reduction | What it teaches |
|---|---|
| $F X\to X(H X)$ | Admit $H X$ |
| $s Y\to^*\lambda z.F(B Y z)$ | Admit $B Y z$ for arbitrary $z$ |
| $(H X)Y\to^*\lambda z.X(B Y z)$ | Reuse that production |
| $(B X z)Y\to^*Y z(X Y)$ | Descend into $X Y$ |

The least grammar has exactly those three alternatives including the seed. Every call of shape $F X$ or $X Y$ therefore contracts to a term containing another such call. Iteration gives an infinite reduction. With erasure one would need a separate demand argument, as in [chapter 23](23-returns.md).

```sh
python3 -m unittest test_argument_bounds.Arguments.test_fold test_return_bounds.ReturnTests.test_contexts
```

Both searches have bounds. Greedy choice of an occurrence may miss a better grammar. The final set of obligations explains a proof without establishing its minimality.
