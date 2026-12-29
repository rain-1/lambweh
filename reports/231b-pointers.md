# A table whose numbers point to returns

*Lambweh note 231b · [Symbolic identities and arithmetic replay](../wrappers231.py) · [Earlier thresholds](231-probes.md)*

**Rows 474 and 476 diverge at weak head.** Each term can be viewed as an instruction to grow a word of operators. One protects its progress by parity. The other builds a list in which every integer is a valid forward pointer. The list may double at every round.

~~~text
474 01000110100001100001110010111000011100000111010
476 01000110100001100001110010111000011110011100110
~~~

Both sources are $(\lambda a.a\,a)F$ with $F=\lambda x.x\,G(x)$. Write $K(t)=\lambda z.t$ with a fresh binder. In each row use the corresponding pair of constructors.

| Row | $R(x)$ | $G(A)$ |
|---|---|---|
| 474 | $\lambda z.x\,K^2(z)$ | $\lambda b.A\,(A\,R(b)\,b)$ |
| 476 | $\lambda z.x\,K(z)$ | $\lambda b.A\,(A\,K(b)\,R(b))$ |

Use β without η, call by name to the first lambda. Write $s\leadsto t$ when s reduces to t with arbitrary extra operands. Keep this relation in operator position only. By [the head cost lemma](212a-reverse.md#why-this-grammar-proves-divergence) such a move cannot increase finite head cost. It strictly decreases cost when it begins with a forced contraction. Each round below begins with $F\,A\to A\,G(A)$, which pays for the whole round.

## One integer with two meanings

Use words obtained by wrapping F with G or R. Give F capacity 1. In row 474 use $c(G(A))=2c(A)+1$ and $c(R(A))=c(A)-2$. In row 476 use $2c(A)$ and $c(A)-1$. Admit only words whose every intermediate capacity is positive. For $c=c(A)$ we have both

* $A\,x\to^* x\,s_1\cdots s_c$ for some operands, uniformly in x,
* $A(K^m x)\to^*K^{m-c}x$ for $m\ge c$.

For F this is immediate. R uses the first rule on a constant and consumes one or two of the supplied operands. The second rule follows from the first by substitution, since the constants ignore all c operands. In G, expanding the outer and inner calls to A gives two lists of c operands. In 474 the head $R(x)$ receives the inner list, then x, then the outer list. It replaces the first operand by a double constant around that operand, preserving the length $2c+1$. In 476 the head $K(x)$ receives the inner list, then $R(x)$, then the outer list, leaving $2c$. This proves both properties by induction. Also $R(K^m x)\to^* K^m x$ for positive m by one contraction under the binder.

## 474 — the missing equality case

Start at $F\,A$ with A initially F. After the first step study a prefix $P(K^m B)$ with $P=A$, $m=0$, $B=G(A)$. Maintain even $m<c(P)$. Every capacity is odd.

* If $P=R(D)$, remove R and add two to m.
* If $P=G(D)$ and m is zero, demand $D\,R(B)$ by expanding G and using the first property of D. Replace B by $R(B)$.
* For $P=G(D)$ and positive m put $c=c(D)$. When $m<c$, the same argument demands $D(K^m B)$ because R on a constant simplifies. When $m>c$, cancellation of the inner D leaves $D(K^{m-c-1}B)$. Parity rules out equality.

Each move removes one constructor from P. Each new exponent remains even and below its capacity. Thus we end at $F B$ with $B=R^k(G(A))$ where k is at most the number n of G constructors of A.

Why is B always admissible? The first four capacities are $1,3,5,11$. The first three words are $F,G(F),R(G(G(F)))$. In the third round the initial R sets m to two, the next G keeps it there and the last G resets it to zero. Hence k is zero in that round. From $n=3$ onward maintain $c(A)\ge2n+3$. The next capacity is at least $2c(A)+1-2n\ge2(n+1)+3$. Intermediate R steps have higher capacity than the last. We can therefore continue forever.

## 476 — build a table instead

For each admissible P form a list $E_P$ of length $c(P)$, indexed from zero. A star at m means

$$
 P(K^m B)\leadsto F\,B .
$$

An integer d there means $P(K^m B)\leadsto B(K^d B)$ if d is positive, or $P(K^m B)\leadsto B\,R(B)$ if d is zero. B can be any closed expression. Define

$$
 E_F=[*],\qquad E_{R(A)}=\operatorname{tail}(E_A),\qquad
 E_{G(A)}=\operatorname{tail}(E_A)\, [c(A)-1]\, E_A
$$

using concatenation and removing just the first entry for tail. The F rule is reflexive. R increases m by one. In G, put $c=c(A)$. The inner A receives $K^{m+1}B$.

* For $m+1<c$ it is demanded with that argument, yielding the tail rule.
* At equality it returns B. The next operand is $R(K^m B)$, which gives the indicated middle entry.
* Above equality, one remaining constant consumes that operand. We get $A(K^{m-c}B)$, the final copy of the list.

**Pointer invariant.** Each list ends in a star. If entry i is an integer d then entry $i+d+1$ exists and is a star. Removing the first entry preserves every surviving pointer. Copying a list also preserves its internal pointers. The new middle entry at $c-1$ points exactly to the last position $2c-1$.

Now expand $F A$ to $A B$, with $B=G(A)$. If $E_A[0]$ is a star, we reach $F B$. Otherwise let its integer be d. The pointer gives $E_A[d+1]=*$, so $E_B[d]=*$ by the tail rule. For positive d the prefix $B(K^d B)$ therefore reaches $F B$. For zero d we get $B\,R(B)$, which reaches $F\,R(B)$ by the same star. In this last case $c(A)\ge2$ by the pointer invariant, so the R is admissible. All three possibilities start another round.

For example, the first lists encountered at round boundaries are

~~~text
[*]
[0,*]
[1,0,*]
[0,*,2,1,0,*]
[2,1,0,*,5,0,*,2,1,0,*]
~~~

The 5 in the last line skips over an earlier star and points to the final one. The proof only needs the indicated target to be a star.

## Checks and limitations

Run `python3 -B wrappers231.py`. It checks the open β equations, constant simplification for small indices, the initial parity calculations and the pointer invariant through sixteen rounds. [The panel replay](../round232.py) recognizes demanded occurrences of F F, including under leading lambdas for full divergence alone. The inductions prove the unbounded statements on paper. The tables describe selected reductions with ignored suffixes, so the capacities are not exact running times.
