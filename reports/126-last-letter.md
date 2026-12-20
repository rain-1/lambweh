# An infinite reduction that remembers one letter

*Lambweh note 126 · Composition case 13, and an infinite family*

The [45-bit input](../results/arguments/remaining45.csv) `010001101000011000011100111000000111001111010` **reaches weak head and has no full β-normal form**. Here is a proof using three adjacent pairs. The recurring argument changes at every return. We keep only its last letter.

## The family

Fix any integer $k\ge 1$. The term is $(\lambda x.xx)F$, with

$$
 F(x)=x(h(x)),\qquad h(x)(y)=x(x(b(y))),\qquad
 b(u)(v)=\lambda a.v(u^k(a)).
$$

Case 13 takes $k=1$. The theorem holds for **every** such $k$. We use ordinary capture-avoiding β-reduction, including under lambdas, with no η. Every binder occurs, so an infinite reduction anywhere rules out a normal form by [the λI argument](34-nonerasing.md).

In formulas for words, juxtaposition means composition, outermost letter first. $U^j$ is repetition in this monoid. Write $U\langle Z\rangle$ for applying the word to one argument. For instance

$$
 b(U)\langle Z\rangle \ \longrightarrow^*\ Z U^k .
$$

The result on the right is a composition abstraction. When a word acts on an argument we may expose any adjacent pair in it and work there, leaving the actual argument supplied by the suffix untouched. Under a composition abstraction just open the binder. Inside $b(U)$ the word $U$ is applied in the body, and inside $h(U)$ it is applied twice. Thus nested factors are available too. All calculations below work for **arbitrary** suffix expressions. None substitutes a convenient value for the suffix.

## A machine that places a copy beside a new operator

Put $P=h(F)$, $Q=h(P)$ and define

$$
 C(t)=h(b(t)),\qquad W(t)=C(t)t^k,\qquad T(t)=h(W(t)).
$$

Then $C(t)\langle Z\rangle=b(Z)t^{2k}$, because $b(t)$ acts twice. Also $F(b(t))$ gives $W(t)$. Therefore

$$
 P(t)=F(F(b(t))) \longrightarrow^* W(t)\langle T(t)\rangle .
$$

Call this last calculation $\Phi(t)$. It gives a composition abstraction after applying $C(t)$ even if we leave the argument of $C(t)$ unevaluated. In particular the input reaches $F(F)$, $F(P)$ and $P(Q)$ and has a weak-head normal form.

The object we will regenerate is a call $Q(V)$ where $V$ is a composition with a nonempty prefix and last letter $Q$. Expand the call to

$$
 K(V)=\Phi(\Phi(b(V))).
$$

To see what is inside, let $d=k^2$, $e=2k$, and calculate

$$
 W(b(V))\langle Z\rangle = b(Z V^d)b(V)^e .
$$

Indeed $k$ applications of $b(V)$ each append $k$ copies of $V$. Put $D=T(b(V)) V^d$ and $R=\Phi(b(V))=b(D)b(V)^e$. Acting with $R$ appends $V^{2d} D^k$. Hence

$$
 K(V)=b\big(T(R)(V^{2d}D^k)^k\big)R^e .
$$

This formula is the whole reason the proof works. **Inside the first box appear both $V$ and the boundary $V\,T(b(V))$.** The first occurrence lets us use any factor of $V$. The boundary lets its final letter meet a newly built operator. This calculation never acts with $V$ itself.

## The three pairs

Suppose we have reached $Q(V)$ with $V$ ending in $Q$.

1. **$Q\,h$.** The boundary just proved contains $Q\,T(b(V))$. Let $X$ denote whatever follows. Acting with $T(b(V))$ means acting twice with $W(b(V))$ on $b(X)$. Write

   $$ A=b(X)V^d,\qquad E=b(A)b(V)^e V^d,\qquad Y=b(E)b(V)^e . $$

   The first action gives $b(A)b(V)^e$, the second gives $Y$. We now have $Q(Y)$, so expose $K(Y)$. It contains the word $Y$.

2. **$b\,b$.** The first pair in $Y$ is $b(E)b(V)$. On any tail $Z$ it gives

   $$ Z V^k E^k . $$

   The boundary between the two powers contains $Q\,b(A)$, because $V$ ends in $Q$ and $E$ begins with $b(A)$.

3. **$Q\,b$.** Acting with $b(A)$ on the actual tail $L$ yields the call

   $$ Q(L A^k). $$

   The new argument ends in $Q$ because $A=b(X)V^d$. It has a nonempty prefix. This is the original hypothesis.

For $k=1$ the new argument has the especially simple form $L\, b(X)\,V$. The old argument survives intact on the right. The proof does not need to know either $L$ or $X$.

**Entry.** In $P(Q)$ expose $W(Q)\langle T(Q)\rangle$ and descend into its operand $T(Q)$. Under the binder it acts twice with $W(Q)$, starting from $b(x)$. The first action ends in $Q^{2k}$ by the formula for $C$. The next action starts by applying the rightmost $Q$ of $W(Q)$ to this very word. This supplies the hypothesis. Every return contracts actual β-redexes, so the construction gives an infinite reduction. ∎

## Automated discovery and limits

[Search](../composition_proofs.py) · [Ledger](../results/composition/proofs.json) · [Tests](../test_composition_proofs.py)

The search is given the idea of trying a suffix invariant for $Q$. It checks the entry and expands $K(XQ)$ symbolically. It enumerates adjacent pairs in all the stored words, acts with the right letter of each pair on an opaque operand and checks for a returning $Q$ call. Otherwise it acts with the left letter too and queues the resulting word for the next layer. An attempt that would inspect an opaque operator is discarded. The same printed placeholder can occur in different positions because the engine makes no equality tests to justify a reduction. Each tail could be a different expression.

For $k=1,2,3$ this search discovers `Qh → bb → Qb` in three layers. Larger powers use the proved family rule directly, identified separately in the code. The exponent identities above justify the extension to all positive $k$. The finite sample alone would give no such conclusion.

    python3 composition_proofs.py
    python3 -m unittest test_composition_proofs

These checks ran on the authorized backup after goblin timed out. They check the symbolic search and the shape recognizer. The general proof is mathematical and has no proof-assistant formalization. Erasing contexts would invalidate the inference from an infinite inner path. The [other two composition cases](125-rigid-cuts.md) both normalize, illustrating why the growth of a shared graph alone was inconclusive.
