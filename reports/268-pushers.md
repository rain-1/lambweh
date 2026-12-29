# Three ways to hide a return in a list of operands

*Lambweh note 268 · [Checker](../pusher268.py) · [48-bit rows](../results/archive50/remaining48.csv) · [50-bit rows](../results/archive50/remaining50.csv)*

**One 50-bit source normalizes. Two more and one 48-bit source diverge at weak head.** The same arithmetic of lists supplies both kinds of proof. Use call by name for weak head, full β without η for normalization, and unshared BLC output length. Letters are local to each section. All three 50-bit sources have form $(\lambda x.x x)F$.

Write $D=C_2$ for Church two and use $W(x)=\lambda y.y x$. Write $\langle a,b,\ldots\rangle$ for a pusher $\lambda y.y\,a\,b\,\ldots$ with fresh y. Thus $W(x)=\langle x\rangle$. **In this note** superscripts on a list or operand such as $t\,D^k$ mean repeated trailing operands, always left associative. Bracketed superscripts on functions denote iteration.

A positive numeral $C_n$ applied to a pusher gives a pusher with the list repeated n times. A pusher on t puts t at the front followed by its list. Two numerals give $C_a C_b\to^* C_{b^a}$. Each rule follows by β reduction under the opening binder when necessary. In particular with $A=W(D)$, an even positive numeral followed by two As gives another such numeral since $C_t A A\to^* A D^t$.

For the divergence proofs use [head cost](212a-reverse.md#why-this-grammar-proves-divergence). A forced first contraction strictly decreases a finite cost to the first lambda. Subsequent compatible contractions cannot increase it, and every operator with pending operands is demanded. Where $F x$ has x as its head, exposing a lambda from $F t$ requires exposing one from t. A return to the original call in any such demanded position contradicts finite cost.

## 532 at 48 bits

    (λx.x (λy.y x x)) L       L x = x D x

With $B=\langle L,L\rangle$ this gives $L B\to B D B\to^* L(L L)B$. By [the square equations](202-nested-square.md#the-exact-score), $L L$ gives a block of sixteen copies of L and L preserves nonempty L-blocks. Hence the new expression gives $L^{[j]}B$ with positive j, demanding $L B$ again. Its 50-bit copy 604 has one unused outer lambda, so it reaches weak head but has no full normal form.

## 3657. A decreasing list despite exponentiation

    F x = x D W(W(x))       A = W(D)       Q = W(A)       P = ⟨Q Q Q Q⟩

Direct reductions give

$$
 F F\to^* F(F A)\, A\, A,\qquad
 F A\to^*P,\qquad F P\to^*D\,Q^4\,W(W(P)).
$$

Indeed $F D$ pushes four As. Now $D Q Q Q$ reduces to a left spine of five Ds. Its numeral index is $h=2^{65536}$. The final Q therefore pushes h copies of A. Restoring the last two As gives

$$
 W(W(P))\, A^{h+2}\to^* D\,P\, A^{h+1}
 \to^* A\, Q^8\, A^h.
$$

**List lemma.** Any nonempty left spine of positive numerals and finite nested pushers with nonempty lists of such values normalizes. Give numerals rank zero and a pusher rank one greater than the highest rank in its list. Only count the ranks of the current spine entries. If a pusher leads, consume it and put its list after the next operand. If a numeral leads a pusher and a further operand, consume both leaders, putting the repeated list after that operand. Two numerals combine. Each step strictly decreases the vector of rank counts read from highest downwards. A single value is normal and a terminal numeral-pusher pair normalizes by the repetition rule. This is a multiset termination argument with no fixed bound on the number of copies.

For size, apply the [three-loop estimate](260-search.md#depth-three). Here the rank vector starts at $(8,h+1,0)$. For a fixed number of Q entries the number of A removals is bounded by the initial number of As in that phase, with runs of numeral combinations between them bounded by the current list length. Eight Q removals give at most nine phases. These are bounded loops on a common bound x for the length and numerical values. A repetition increases length by at most x here, and a power increases the numerical bound to at most $x^x$. Each fits in the update $x\mapsto x^{2^x}$. The initial counts fit in $2^{100000}$ and the terminal answer is a numeral or one pusher with at most x copies of A or D, easily covered by two more updates. The score is below the triple square.

## 4136. The same list releases four copies

    H(x) = ⟨D W(x)⟩        F x = x H(x)       B = H(F)
    A = W(D)               Q = ⟨A A A A⟩

Now $F F\to^*F(F A)\,D\,A\,B^3$. To see this, $F B$ gives $H(B)D\,W(F)$ and hence $W(F)B^4$. Its first B gives $F D\,W(F)$, and $F D$ pushes two pairs D,A. Then

$$
 F A\to^*Q,\qquad
 F Q\to^* H(Q)A^4\to^* A D W(Q) A^3
 \to^* A Q^4 A^2\to^*D A^4 Q^3 A^2 .
$$

Thus there is a prefix $D A^4 Q^3 A^2 D A$ before the three Bs. The first four As produce an even numeral $C_t$. Since $C_t Q Q$ gives $Q A^{4t}$ and then a left spine of $4t+4$ As, it too gives an even numeral $C_u$. The remaining $Q A^2$ after that numeral gives a spine of $4u+2$ As, again numerical. The final D and A therefore leave a pusher of w copies of D for some even $w\ge2$.

The operator is now $B D D\to^*D D W(F)D\to^*D F F F F$. But $D F F\to^*F(F F)$ demands the original call. All trailing operands are harmless to this divergence argument.

## 4306. A second three-step cycle

    B(x) = ⟨D x⟩       F x = x W(B(x))       X = B(F)       A = B(D)

We have $F F\to^* F X^4$, since $F(W(X))$ gives $X B(W(X))$, then $D D W(X)F$. Now $F X\to^*F D X D X$ and $F D$ pushes two As. Therefore

$$
 F F\to^* X A A D X^4\to^* C_{16} F A D X^4
 \to^* (F^{[16]}A)\,D\,X^4 .
$$

It suffices to show that $(F^{[16]}A)D$ gives a positive numeral.

* Put $P_a=\langle D^a\rangle$ for $a\ge2$. Then $F P_a\to^*D D P_a D P_a D^{a-2}$. The first four entries give $D D^{4a}$, a numeral $C_k$. This leaves $P_{ka} D^{a-2}$. Starting with $a=2$ we get a longer such pusher, then a numeral on the second application.
* For $N=C_n$ with even $n\ge2$, $F N$ is $Q=\langle B(N)^n\rangle$. Now $F Q$ gives $B(N) B(Q) B(N)^{n-1}$, hence $D D Q N B(N)^{n-1}$ and finally $N B(N)^{5n-1}$. On an even numeral each pair of $B(N)$ operands gives an even numeral again, since the first pushes copies of D,N and the second applies these to $B(N)$. The odd leftover gives a pusher $P=\langle (D,N)^j\rangle$ with positive j.
* Finally $F P\to^*N D P D P (D,N)^{j-1}$, which gives a numeral. Indeed a numeral followed by P and D gives a purely numerical spine. So does a numeral followed by P and at least one numeral. If $j=1$ the last P would lack a following numeral, but here j is the index of the even numeral before the odd leftover and is at least two.

The fourteen remaining applications after the first two comprise four cycles and two further steps, leaving just such a P. Applying it to D gives a numeral $C_u$. Now $C_u X X\to^*X (D,F)^u$ starts with $D D F F$, which gives $F^{[4]} F$. This demands $F F$ again, completing the proof.

## Replay

Run `python3 -B pusher268.py` for the source checks, finite reductions and small repetition controls. The multiset descent, numerical inductions and head-cost arguments are handwritten. The list lemma needs the restricted syntax of its values. Pushers containing arbitrary functions, as in the final two examples, need a separate argument.
