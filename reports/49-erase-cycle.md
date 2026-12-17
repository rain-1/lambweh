# A loop in front of another loop

*Lambweh note 49 · Weak-head divergence by changing the cut*

The seventh row of the [original frontier](../results/frontier44.csv),
`01000110011010000110000001111001100110001110`, diverges at weak head. The exciting part of this example is where the loop lives. An eager evaluator reaches a repeated request. Trying to prove that the program actually needs this request leads to **a second copy of the cycle in the very context we were trying to pass through**.

## Statement and conventions

The first step produces F (F F). It suffices that F is closed and that these positive head reductions hold on fresh variables.

    F x     →⁺ x (H x)
    H x y z →⁺ x (z (z (K y)))
    K y      = λw.y

H x denotes the operand discovered by the first reduction. Any additional arguments after F (F F) are allowed. Compare the placement of z with [note 48](48-forcing-chain.md). That proof depended on a different cancellation.

Write b[y] v for v (v (K y)). We use a word of actions in composition order, so the rightmost acts first. H x y represents the word for x with b[y] appended. This convention only uses the second law **when an argument is supplied**. The actual representative of a nontrivial word is obtained by removing the last b[y], taking the representative x of what remains, and forming H x y. No eta step is needed. A one-letter value is F, H x, K x or an opaque variable.

## Finite reductions and saved contexts

Apply a word to a value from right to left. F on x requests x on H x. H x on y appends b[y] to x. K x on y returns x. For b[y] on v first compute v (K y), then apply v to the result. In particular b[y] (K u) reduces to u.

An eager reduction may enter an argument that will be erased. Save the entire context. During the inner computation of v (K y) that includes the outer application of v. Each pending frame is a triple (p,c,x) representing p applied to the action c on x. Here p includes unprocessed actions and any outer copy of v. Between consecutive active frames, the inner expression c x reduces to the term represented by the next frame. This follows from the action rules and substitution of the results of any completed calls. When a call returns, its frame disappears. Thus the concatenation of the saved prefixes before a frame gives a true reduct of the initial expression when filled with that frame's term.

One reduction lets this search get past an especially misleading call. If D starts with H F and has at least one more letter, D applied to anything reduces to H F z for some z. Consequently

    b[K (K t)] (b[u] D) →* F t.

Indeed b[u] D reduces to H F z. Write r = H F z. Then

    r (K (K (K t))) →* F (K (K t)) →* K t
    r (r (K (K (K t)))) →* r (K t) →* F t.

The shortcut in [erase_cycle.py](../erase_cycle.py) consumes both actions before recording the replacement frame.

## Demand tests

For a context C, use a fresh probe x and reduce C[x] until x is at the head, with any number of operands. Then C[t] can reach t by reductions and projections to the function part of an application, for every t. The proof also works in the presence of a second variable q, provided the probe reaches x without demanding q. The checker keeps the two variables distinct. It memoizes completed operator computations and stops inconclusively on a budget limit, on q, or on a value with no operands. Action symbols are only expanded when applied. A completed computation in the memo can be replayed by simple substitution each time it is used.

By the [head-cost argument](39b-head-invariants.md#exact-recurrence-with-projections), neither beta reduction nor function projection increases finite weak-head cost. If C starts with F, the first step of a successful probe includes an actual head contraction, making the inequality strict.

## Changing the cut

Here are all the indices needed to reconstruct the certificate. Positions are zero-based. The eager search uses a budget of 320 actions and retains the next frame.

1. Start from F (F F). Concatenate the pending prefixes to get W. The first 65 letters pass the demand test. The next three letters are b[A], H F, H (H F). Everything farther inside can now be replaced by a **single arbitrary q**. For an independent description put R = H (H (H F)), U = H F · b[R] · b[K R], and A = H F · b[R] · b[U] · b[K U], where the dot means composition.
2. Start a second eager search at b[A] (H F (H (H F) q)). The prefixes of frames 0 through 5 give a 14-letter context E. The complete frames at 6 and 22 are equal. Call their common term T. The prefixes of frames 6 through 21 give a 28-letter context L. Thus the second expression reduces to E[T] and T reduces to L[T].
3. Both E and L pass the demand test. L starts with F. Therefore finite head cost would satisfy h(T) ≥ h(L[T]) > h(T). The two entry tests transfer this contradiction back to the original program.

With only the first two letters in step 1 the second entry test demands q. Keeping just one more letter supplies the missing information. The three successful probes cost 176,289, 617 and 18,728 checker iterations respectively. These measure the particular checking algorithm, not beta lengths. In particular, the hardest finite calculation here is getting to the cycle.

## Reproduction and scope

    python3 -m unittest test_erase_cycle
    python3 advance44.py --discover

The solver searches for the cut behind two H actions and checks repeats and demand directly. It reconstructs the certificate from the laws on replay. The law test admits arbitrarily many implementations of F, including delayed ones. The action calculus and head-cost lemma are mathematical arguments. The numerical bounds limit discovery only.
