# Child thirteen suffices, then a single middle child

*Lambweh note 103 · A reduction through 2,187 recurring heads*

    M = 01000110100001100110000111000000111100111010

The program reaches weak head in 16 steps. Let N denote existence of a full β-normal form, including under lambdas, without η. **N(M) remains open.** Write P₁,…,P₁₅ for the arguments of its first variable head in source order. We prove

    N(M) ⇔ N(P₁₄) ⇔ N(P₁₃) ⇔ N(a (b X)) ⇔ N(C₂).

Here a and b are the final operands of P₁₃, and C₂ is the middle child of a three-argument head specified below. Each equivalence concerns the original program in both directions. In particular a positive answer to the **first** of the three questions in [note 63](63-three-questions.md) would already answer the other two positively. This proof uses neither of those other answers.

## Two small pieces of the original program

Use ordinary left-associated application with literal abbreviations

    F = λx.x (x (H(x)))       H(t) = λy.t (B(y))       B(t) = λz w.t (z w)
    J(t) = t (H(t))           D(t) = B(B(t))           Q(t) = J(D(t))
    j = J(F)                  L = B(J(H(F)))          U = H(L) (H(j)).

Write X for an already opened variable, possibly different at each occurrence. Identifying rigid names preserves the redex tree. The first step of M gives F F. In particular j is the operand in F j after the next step.

Use two templates from [note 102](102-graph-digits.md), setting all five or fourteen auxiliary arguments to X. Explicitly, with R = B(H(H(F))),

    G(w,a) = t (Q(B(w) t) X X)       where t = Q(H(R) w) (Q(J(R) w) a X) X
    C(w) = G(w,X)
    E(w) = v (C(B(w) v))             where v = G(H(L) w,C(J(L) w)).

The local computations in [graph_digits.py](../graph_digits.py) give

    J(H(F)) w X⁵   →*  w (C(w))                 in 32 steps
    j w X¹⁴        →*  w (E(w))                 in 108 steps.

Superscripts here mean a list of separate arguments. The checker uses distinct placeholders for these arguments, so their identification is optional.

We need three familiar facts.

1. At a variable head, exactly the children need full normalization. Finite reductions to this form preserve N by confluence.
2. All terms here belong to λI. A subterm of a normalizing term normalizes, by [nonerasure](34-nonerasing.md).
3. A normalizing term may be applied to a normalizing term that exposes a variable without passing under any new lambda. Normalize both first. Substituting a neutral normal form in a normal body creates no redex. This includes fresh variables.

## Removing the last two children

At a fifteen-argument head let the arguments be S₁,…,S₁₅. Suppose the checker finds literal suspensions

    S₁₄ = C(B(H(j)) v)                  S₁₅ = E(B(k)) X

where v and k expose variable heads without opening lambdas, with argument lists S₁,…,S₁₃ and S₁,…,S₁₄ respectively. Suppose U occurs in one of the first twelve arguments. Then **the first thirteen suffice**.

Indeed, assume the first thirteen normalize. So do U and v. Apply U to v. Three contractions give

    U v →* J(H(F)) (B(H(j)) v).

Five further fresh operands and the first local computation expose S₁₄ as a subterm. Hence S₁₄ normalizes. We now have N(k) and N(H(j)), the latter by containment in U. Thus H(j) k normalizes, and reduces to j B(k). Apply fourteen fresh operands, then one more. The second local computation gives

    j B(k) X¹⁴ X  →*  B(k) (E(B(k))) X  →*  k (E(B(k)) X).

So S₁₅ normalizes. This proof does not assume either sibling smaller or cheaper than S₁₃.

For the original head the [Python check](../graph_digits.py) reconstructs all fifteen suspended arguments independently by exposing j B(k). This takes just 111 contractions under 15 new binders **given the extracted k**. The first head of M takes 1,002,616 contractions under 129,098 binders. We compare the argument suspensions with rigid names identified. The complete terms need not be β-equivalent.

## Why one child suffices at the root

[The C++ checker](../digit_path.cc) starts at F F and checks U occurs in P₁₂. It also recovers

    P₁₃ = Q(t) a b             t = B(U) v₁₂

where v₁₂ exposes the original first twelve arguments without opening a lambda. Therefore P₁₃ alone requires all twelve by containment. P₁₄ likewise contains v, requiring the first thirteen. This proves the first two equivalences.

Follow child thirteen twice from the original head. Both new heads have the same first twelve arguments and satisfy the two suffix formulas. At the second one child thirteen is literally B(a) b X, reducing to a (b X). Exposing this term again recovers the first twelve. Hence N(a (b X)) supplies all twelve obligations and the last two siblings can be filled in at every level, working back up. Necessity follows by descent.

## The exact path to the middle child

A descent chooses the numbered argument and exposes its next variable head under any new lambdas. In the following calculation every fifteen-argument head passed through before the three-argument target has the same first twelve P₁,…,P₁₂ and passes the suffix check above. Use the same rule whenever returning through such a head.

* From the original variable head descend through child thirteen **2,187 times**. The last descent reaches a twelve-argument head Z. All twelve positions differ from the original first twelve.
* Starting at Z, choose child twelve. This exposes three consecutive fifteen-argument heads when following child thirteen, then another twelve-argument head with the same first eleven Z₁,…,Z₁₁. Repeat for **80** such returns. The next choice of child twelve goes directly to a nine-argument head Y with its final two arguments rigid variables.
* At Y choose child seven, pass through three fifteen-argument heads, then a twelve-argument head, then back to nine. The first eleven arguments at twelve are the same Z prefix. At nine the first six arguments are always Y₁,…,Y₆ and the last two are rigid variables. After **eight** such returns, child seven goes directly to a three-argument head C.

The cumulative cost from the original input to C is **1,479,042** ordinary β contractions along this path. This defines the new target C₂ without relying on any graph IDs.

Two finite observations complete the proof.

**The last child of C adds no condition.** From C₃ the arities are 15, 15, 15, 12, 9, 3. Use choices 13, 12 and 7 at their respective heads. The established prefixes reappear, and at three the first two arguments are C₁ and C₂ again. This happens twice. Following child three once more and then each sole child gives arities 1, 1, 0. Thus the route is finite, and all its side obligations follow from the three earlier prefixes and C₁,C₂.

**C₂ requires all these side obligations.** Starting at C₂, follow four groups of arities 15, 15, 15, 12, 9, then reach arity three, in 2,011 contractions. The earlier prefixes are present and the first child of the final head is C₁. Consequently N(C₂) supplies N of the P, Z and Y prefixes and of C₁. No assumption about the later children of this last head is required. Reconstruct the C₃ branch, then C, then the path back to M. Conversely M requires C₂ by descent. This proves the last equivalence.

## A finite ternary law

Number the initial 2,187 descents starting at one and write ν₃(i) for the exponent of 3 dividing i. The cost of descent i is exactly the entry below. The checker tests the position of **every** cost, in addition to the obligations.

| ν₃(i) | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| β cost | 150 | 277 | 288 | 366 | 377 | 403 | 414 | 14 |
| Occurrences | 1,458 | 486 | 162 | 54 | 18 | 6 | 2 | 1 |

The drop to 14 is the exit. The unbounded theorem in note 102 uses the last child of a different family. Here the exact ternary law is established only on this finite path. Repetition alone gives no infinite branch.

## Reproduction and limits

    python3 graph_digits.py --from-bits
    g++ -O3 -std=c++17 digit_path.cc -o /tmp/digit_path
    /tmp/digit_path

The C++ check uses [rigid_machine.h](../rigid_machine.h) with structural interning. It tests full argument identities, the absence of new binders during prefix probes and the two exact suffix constructors. It charges no steps for administrative probes. The Python calculation checks the local symbolic equations, including the formulas for C and E. These are replayable computer-assisted arguments. No Lean proof or verdict on C₂ is claimed. The previous census remains unchanged.
