# Two countdowns and a doubling clock

*Lambweh note 212b · [Detector and equation checks](../external49.py) · [Input panel](../results/runtime49/remaining.csv)*

**Rows 251, 347 and 387 all diverge under full β-normalization.** Each reaches weak head immediately. Each has an outer lambda. Use one-based filtered row numbers from [note 211](211-runtime49.md), and left-associated application. Write $q^2 t=q(q t)$ and $K t=\lambda z.t$ with a fresh binder. We use no η rule.

~~~text
251  0001000110010110101000000001011110011001101101110
347  0001000110100001011000010111000110011100111010110
387  0001000110100001100000010110011110011110110001110
~~~

## The shared idea in 347 and 387

Both are $\lambda a.(\lambda b.b\,b)F$ with $F$ depending on the row. Open the binder with a rigid a. The two rows use different operations L but both drive the same increasing sequence of approximants

$$
 P_0=F,\qquad P_{n+1}=L(P_n).
$$

For each row let $s\ge1$. The actual programs take $s=1$. The notation $L(x)$ means insert x into the displayed template with fresh binders. We can choose representatives using literal insertion throughout. We follow forced leftmost outermost β-steps to a rigid head and then select a necessary subgoal. Every such move strictly decreases the length of a hypothesized normal-order normalization, since any argument of a rigid head must itself normalize. By standardization it suffices to contradict finite normal-order normalization.

### 347. Send the second iterate to a constant

$$
 L(x)=\lambda y.x\,(K y)\,(x^2 y),\qquad
 F=\lambda x.x\,(L^{[s]}(x))\,a.
$$

Here is the useful cancellation, for arbitrary y.

$$
 P_0(K y)\to^* y\,a,\qquad
 P_i(K y)\to^* y\,(P_{i-1}^2(K y))\quad(i\ge1).
$$

Indeed unrolling i layers gives $F(K^{[i+1]}y)$ with i pending arguments, the last being $P_{i-1}^2(K y)$. The F call adds two in front and the $i+1$ constant binders erase exactly all but the last. For $i=0$ the last argument is a.

For every $i,j\ge1$ the term $P_i P_j$ reaches rigid a with $P_{i-1}^2 P_j$ as an argument. To see this, the first step gives

$$
 P_{i-1}(K P_j)\,(P_{i-1}^2 P_j).
$$

Keep the last argument and work to its left. By cancellation we have $P_j$ applied to a if $i=1$, or applied to $P_{i-2}^2(K P_j)$ otherwise. In the latter case, expanding $P_j$ on this argument brings it to the head with extra operands, since for every u,

$$
 P_j u \to^* u\,v\,(P_{j-1}^2 u)
$$

for some v by cancellation. The head $P_k^2(K P_j)$ in turn reduces to $P_k(K P_j)$ with more operands. Indeed $P_k t$ exposes t at the head even for $k=0$. Cancel once again. We now have $P_j$ applied to $P_{k-1}^2(K P_j)$ for $k>0$, or to a for $k=0$. This countdown terminates at $P_j a$ and then rigid a. All these prefixes leave the original last argument intact.

Consequently $P_i^2 P_j$ for $i,j\ge1$ requires normalization of $P_{i-1}^2 P_j$ as well. The outer $P_i$ exposes $P_i P_j$ with more operands. Starting at $F F\to^* P_s P_{2s}\,a\,a$ we therefore need $F^2 P_{2s}$. Now

$$
 F^2 P_n\to^* P_n P_{n+s}\,a\,(L^{[s]}(F P_n))\,a.
$$

The same descent requires $F^2 P_{n+s}$. This is an infinite chain of strictly smaller obligations.

### 387. Erase the entire first component

$$
 L(x)=\lambda y z.z\,(x^2 y)\,(K y),\qquad
 F=\lambda x.x\,(L^{[s]}(x)).
$$

Now $P_i y$ for $i>0$ needs **both** y and $P_{i-1}^2 y$ to normalize, by opening the result on a fresh rigid z. Thus starting from $F F\to^* P_s P_{2s}$ we need $P_1 P_{2s}$, hence $F^2 P_{2s}$. When stripping a positive square $P_i^2 y$ we may first select its inner $P_i y$ by the same rule.

Set $X=P_n P_{n+s}$, $Y=P_{n-1}^2 P_{n+s}$ for $n\ge2$. Then

$$
 F^2 P_n\to^* X\,(L^{[s]}(F P_n))
 \to^* (L^{[s]}(F P_n))\,Y\,(K P_{n+s})
 \to^* P_{n+s}\,(K Y).
$$

The last step sequence discards the entire first component of the newly created pair. The constant second component still forces Y. Stripping the positive squares from Y requires $P_1 P_{n+s}$ and then $F^2 P_{n+s}$. Again normalization would supply an infinite descending sequence of finite costs.

## 251. Two indices, one unbounded clock

Here $F=\lambda x y z.x\,(z^2 y)\,x$ and $B=F F F$. The input is $\lambda a.(\lambda b.b\,(b\,b\,b))F$, so its body reduces to $F B$.

This time every binder in the body is used. By [the non-erasing lemma](34-nonerasing.md) a full normal form would imply strong normalization. We may therefore follow **any** sequence of β-steps and descend into **any** subterm. Write $\leadsto$ for reaching a subterm of a reduct this way with at least one contraction. Each move strictly lowers the maximum remaining β-length if strongly normalizing. This argument would not have justified the previous two proofs, where some arguments can disappear.

Define

$$
 R_0=F,\quad R_{i+1}=F R_i,\quad
 A_i(t)=R_i t,\quad S(t)=F t F,\quad D(t)=t(t F).
$$

For $i\ge1$ put $W_i=A_1^2\circ A_2^2\circ\cdots\circ A_{i-1}^2$, with $W_1$ the identity. The basic power rule is

$$
 A_i(t)\,y\to^* S(W_i(y^2 t)).
$$

Indeed $F R_{i-1} t y$ contracts to $R_{i-1}(y^2 t)R_{i-1}$. This is the answer at $i=1$, and otherwise induction inserts $A_{i-1}^2$ on the right of the composition. In particular $A_i(t)y$ always has $y^2 t$ as a subterm after a contraction.

### Peeling and changing coordinates

Set $V=W_i(F^2 t)$. Then

$$
 D(A_i(t))\to^* A_i(t)\,S(V)
 \leadsto S(V)\,t\to V\,(t^2 F)\,V.
$$

This proves the **peeling rule** $D(A_i(t))\leadsto D(t)$. For $i\ge2$ the same prefix has a second use. Here $V=A_1(v)$ for some v. For every u,

$$
 V u V\to^* S(u^2 v)\,V\to (u^2 v)\,(V^2 F)\,(u^2 v).
$$

Thus we may instead select $D(V)$. Put $C(i,k)=D(A_i(R_k))$. Since $F^2 R_k=R_{k+2}$, selecting $D(V)$ then peeling off all but the last letter of $W_i$ gives

$$
 C(i,k)\leadsto C(i-1,k+2)\qquad (i\ge2).
$$

### The exchange at two

At $i=2$ we can take a different route, for $k\ge2$. The preceding prefix exposes $V u V$ with

$$
 V=A_1(v),\quad v=A_1(R_{k+2}),\quad
 u=R_k^2 F=A_k(A_k(F)).
$$

Keep $u v$ inside $V u$, then $v\,(A_k(F))$ inside $u v$. The latter exposes $(A_k(F))^2 R_{k+2}$. With $Y=W_k(R_{k+2}^2 F)$ the power rule on the inner application gives

$$
 (A_k(F))^2 R_{k+2}\to^*
 A_k(F)\,S(Y)\leadsto S(Y)\,F\to Y\,(F^2 F)\,Y.
$$

Since $k\ge2$, Y starts with $A_1$. The argument for $V u V$ gives $D(Y)$ here. Peeling the entire $W_k$ and one more $A_{k+2}$ leaves $C(k+2,0)$. Combining exchange with k countdown moves gives

$$
 \boxed{C(2,k)\leadsto C(k+2,0)\leadsto C(2,2k).}
$$

This doubling can repeat forever. Every $C(i,k)$ with $i\ge3$ reaches such a state by counting down to two.

### Where the clock starts

Opening the two binders of $F B$ exposes $B\,(z^2 y)\,B$. For any u, $B u B\to^* F(u^2 F)F B\to (u^2 F)(B^2 F)(u^2 F)$. Select $D(B)$. Now $B=A_1(F)$ and $B F\to^* S(R_2)=A_3(F)$. Thus $D(B)=A_1(F)(B F)$ exposes $(B F)^2 F$, which reduces to $C(3,0)$. One countdown gives $C(2,2)$ and the unbounded doubling starts.

## Check

Run `python3 -BO external49.py` from the repository root. It reconstructs the templates, tests finite instances of the three power identities by de Bruijn β-reduction and searches the 688 [remaining sources](../results/runtime49/remaining.csv) of note 211. The matches are precisely 251, 347 and 387. Each takes two preliminary moves, opening the first binder and contracting one head redex. The detector also recognizes selected direct counter states. Search bounds limit discovery only. The inductions here provide the proof for all parameters in the stated ranges. The detector had no hits on [the 19 open 46-bit programs](../results/reconcile46/full46.csv).

These proofs concern existence of a full β-normal form. In particular the 251 proof gives an infinite internal reduction. The infinite path need not be the path a lazy weak-head evaluator follows.
