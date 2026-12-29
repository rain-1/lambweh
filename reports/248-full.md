# Removing one level from a word of compositions

*Row 306* `01000110100001000110011100011000000111100111010` has a weak head normal form and **no full β-normal form**. This completes the opening of [note 243](243-full.md). No η rule is needed.

Write K(t) for a constant abstraction and V(x) y z = x (y z). Define

    F x = V(x) (x K(V(x))).

The source reduces to F F. From note 243, writing A, B and C for the first three iterates of V on F,

    F F →* K³(F (B (A C))).

## Words

A word is a finite sequence of letters F or V(u) where u is itself a nonempty word. Interpret a singleton literally and longer words by composition, with juxtaposition inside brackets. For example X₀ = [A F C] acts on t by A (F (C t)). The argument B (A C) reduces to this composition after expanding A C under the binder. For any expression, a word in operator position can of course be expanded into nested applications.

Let d erase each F, replacing each V(u) by the entire word u. Thus d[A F C] = [F B]. An empty word in operator position leaves the operand alone. Two elementary laws are

    w K(t) →* K(d(w) t)
    F w    →* K(w (d(w) V(w))).

Indeed F fixes constants, and V(u) K(t) gives K(u t). Apply the first law twice for the second. In particular any word applied to a term with arbitrarily many leading constant binders preserves those binders. Iterating d preserves the word grammar, allowing empty words.

Call a word positive if all its top-level letters are V letters. When p is positive, p applied to a nonempty word u yields the composition [d(p) u]. To see this, each V(v) prepends v. Nested compositions can always be flattened under the resulting binder.

## A three-stage induction

Let X be any word ending in [A F R] where R and d(R) are both nonempty positive words. This includes X₀ with R = [C]. Write

    S = d(R)               P = d(S)
    Y = [P V(X)]           Z = [S V(Y)].

In fact P need not be positive for general R, so impose the additional condition that P is positive and nonempty. It holds initially with P = [A]. Both Y and Z are then positive and so is d(Z) = [P Y].

By the second elementary law F X gives a constant with body X (d(X) V(X)). The word d(X) ends in [F S], and S V(X) yields Y. Thus we obtain K(u (F Y)) for some word u. Similarly d(Y) ends in X, so its suffix [A F R] and the identity R V(Y) →* Z give

    F Y →* K(v (A (F Z)))

for some word v. Here we retain the immediately preceding A. For the third stage Z and d(Z) are both positive, so

    F Z →* K(Z (d(Z) V(Z))) →* K(X')
    X' = [d(Z) d²(Z) V(Z)].

In consequence A (F Z) reduces to K(F X'). And d²(Z) ends in d(Y), which ends in X. Hence X' ends in [A F R V(Z)]. For the extended tail R' = [R V(Z)] we have d(R') = [S Z] and d²(R') = [P d(Z)], all required words positive and nonempty. This proves closure.

For every n, simultaneously for every such X, F X reduces to at least n leading constant abstractions. Induct on n, using the three stages to expose F X' beneath constants and words and the first elementary law to propagate the binders out. A finite normal form would have to retain them all by confluence, a contradiction.

Run `python3 -B full248.py` for the finite source and law checks. The universal induction is a mathematical argument.

## 202. An extension with strict operators

Row 202, `01000110000101101101000011000000001111100111010`, also reaches weak head but **never a full normal form**. Use the same V and word notation, replacing F entirely by two letters

    D x = x K(V(x))         G x = x D x.

The source reduces to D G. We use d here only on positive words. Neither D nor G need preserve constant binders.

Count head β steps until reaching a variable head, skipping initial lambdas by opening them on fresh names. A full normal form implies this cost is finite by head standardization. The [cost lemma](212a-reverse.md#why-this-grammar-proves-divergence) works here as well. Equivalently, supply an infinite stack of fresh variables and count contractions until reaching a variable, including the use of these fresh operands. For the latter convention the same disjoint-redex argument applies directly. A finite computation uses only finitely many of the fresh operands. To justify finiteness for this convention, follow ordinary head normalization under binders, replacing each opened binder by consumption of one fresh operand.

In this machine a word w applied to t with **any** remaining stack demands t with some remaining stack. Indeed D and G pass control to t with extra arguments. V(u) t takes one more operand b and passes control to u (t b), so induction on u suffices. Composition concatenates the argument. K(t) also demands t. These facts allow ignoring surrounding words, constant binders and extra operands. Keep the actual stack in the argument, since discarding operands could change the cost of reaching a variable.

Suppose Z is positive and d(Z) has suffix

    D V(U) D V(T) D R

where T, R, d(R), d²(R) are nonempty positive words and U is any nonempty word. We prove that D Z cannot reach a variable head on any stack.

The first forced step yields Z K(V(Z)), reducing to K(d(Z) V(Z)). Retaining the suffix, we demand

    D (V(U) (D (V(T) (D L))))       L = [d(R) V(Z)].

Both L and d(L) = [d²(R) Z] are positive. Therefore

    D L →* K([d²(L) V(L)]).

Applying V(T) to this constant preserves the constant binder and prepends d(T) inside. The next D removes the binder, and V(U) prepends U. Consequently we demand D Y for

    Y = [U d(T) d²(L) V(L)].

Since d²(L) ends in d(Z), Y has the original five-letter pattern followed by R' = [R V(L)]. This tail, its first lowering and its second lowering are positive, the last being [d²(R) d(L)].

Now D Y gives Y K(V(Y)). Its trailing R' produces K([d²(R') V(Y)]). The preceding D strips this binder and V(T) prepends T, so the D before V(T) is applied to

    Z' = [T d²(R') V(Y)].

This word is positive and d(Z') ends in Y, giving exactly the required suffix. Thus a forced step, compatible reductions and demands give another instance on some stack of strictly smaller finite cost, impossible by descent.

### The finite entry calculation

The function `opening()` in [full248.py](../full248.py) checks entry from D G. It represents a literal composition by a tuple and an outer constant by a list. A nested tuple denotes a V letter. It evaluates word applications from the right, stopping as soon as the D case finds the suffix above. Each completed call is a β-reduction. The recursive descent is justified by demand: any prefix of a word is strict as proved above, the operator in an application inherits the remaining stack with one extra operand, and a constant body is demanded. In particular V(a) applied to K(b) is K(a b), while on another word it simply prepends a. The opening is a finite computation, separate from the universal induction. The 49-bit leading-lambda copies of these two programs are rows 226 and 313.
