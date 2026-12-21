# Why the separators come in threes

*Lambweh note 102 · An argument transformation for words of arbitrary length*

    01000110100001100110000111000000111100111010

[Note 101](101-graph-returns.md) found four families of lengths 2, 8, 26 and 80 by replaying suspended arguments. The laws below explain these lengths, calculate the arguments on both sides of each separator, and work for arbitrarily long words. They imply a finite reduction of a normalization question. **The 44-bit term is still open for full normalization.**

Use ordinary left-associated application, leftmost outermost β reduction, no η, and full normalization N. Expose a variable head under lambdas and choose its last argument. An opened binder costs no contraction. X denotes any rigid variable. As in [note 99](99-graph-bank.md) we may identify opened names when checking redexes, shape and cost. Suspended arguments below are compared in this representation.

## Six operators and one return rule

H and B with their first parameter filled in are literal lambdas. Other definitions are textual abbreviations.

    B(t) = λz w.t (z w)       H(t) = λy.t (B(y))
    F = λx.x (x (H(x)))       D(t) = B(B(t))
    J(t) = t (H(t))           Q(t) = J(D(t))

    R = B(H(H(F)))            L = B(J(H(F)))         Z = B(J(F))
    d₀ = H(R)                 d₂ = H(L)              d₄ = H(Z)
    d₁ = J(R)                 d₃ = J(L)              d₅ = J(Z)

For a fixed K exposing a variable **without opening a binder**, define

    T_empty = B(K)            T_du = d_d T_u.

Here d is a digit from 0 to 5 and u the remaining word. For example T₀₂ = d₀ (d₂ B(K)). Let a be arbitrary and let S be an ordered list of extra operands. Apply T_w to a and then to S.

**Return theorem.** Provided |S| ≤ c(w), the last-child path emits exactly h(w) heads before handing control to a with a computed stack of m(w) operands. The rule stops at a even if a could be reduced further. All emitted heads have exactly the fixed arguments of K followed by one changing child. With #j denoting the number of copies of digit j,

    c(w) = 1 + 2#0 + 3#1 + 5#2 + 9#3 + 14#4 + 27#5
    m(w) = 1 +  #0 + 2#1 +  #2 + 4#3 +   #4 +  8#5
    h(w) = 3^(#1 + 2#3 + 4#5).

Consequently N(T_w a S) holds exactly when N(K) and N(a S′) hold, where S′ is the returned stack. Each exposed variable head requires all its children and a finite β reduction preserves existence of a normal form by confluence. This also explains the capacity condition. Unexpected extra arguments could become new children of K.

### Two passes through the same word

The following three steps are groups of 4, 5 and 2 actual contractions respectively. Each leaves a trailing stack untouched.

    Q(t) a b       →* t (H(D(t)) a b)
    H(D(t)) a b c  →* t (B(a) b c)
    B(a) b c       →* a (b c)

Suppose the return theorem already holds for t = T_w. To transform Q(t) a b S, run T_w on H(D(t)) a b with stack S. Call the output c :: R. Then run T_w on B(a) b c with stack R, obtaining R′. Return to a with

    (b c) :: R′.

This is the entire transformation across one pair. The first call cannot return an empty stack, and m(w) − 1 ≤ c(w) bounds the second. It emits 2h(w) heads. The second pass is applied to a different argument. A count of two copies alone misses the dependency on c.

## Proof of the return theorem

At the empty word, B(K) a b exposes K (a b) in two contractions. Supply a fresh rigid b if absent. Descending to the last argument gives control to a with one operand.

For a nonempty word du put U = T_u. The [symbolic checker](../graph_digits.py) has six local equations, implemented by `pieces`. It replays each on distinct, opaque variables, stopping at U. Each has the form

    d_d U a y₁ … yₖ  →*  U (v S₀).

The exact term builders are given below. This table describes all the exposed structure needed for the induction. First send v S₀ through U with any unconsumed inputs. Then peel the indicated Q pairs from v, outside first. The last column gives the number of additional operands already attached to each pair inside v.

| d | k | β when supplied | Length S₀ | Pair words before u | Extra operands |
|---|---:|---:|---:|---|---|
| 0 | 2 | 12 | 1 | none | |
| 1 | 3 | 21 | 1 | 0 | 0 |
| 2 | 5 | 37 | 1 | none | |
| 3 | 9 | 71 | 2 | 02, 12 | 0, 0 |
| 4 | 14 | 113 | 1 | none | |
| 5 | 27 | 223 | 1 | 024, 124, 034, 134 | 2, 0, 1, 0 |

A missing y is supplied by opening a lambda, reducing the β charge by one. The local equations still hold because the same body is entered with a fresh rigid variable. In the table, digit 3's second operand of S₀ is equivalently counted as an extra operand of the first pair in `stats`.

Order words by the pair (exponent of 3 in h, length), lexicographically. Every suffix u is smaller. On the odd rows, the pair words have exponents below that of du, even when longer. In row 5 the extra exponents over u are 0, 1, 2 and 3. Thus the induction applies to all these words.

If m(u) = q, first-pass stack lengths for the successive pairs are q+1 for digit 1, q+2 and q+3 for digit 3, and q+3, q+4, q+6 and q+7 for digit 5. All are within capacity by the formula for c and q ≤ c(u). A pair for w leaves m(w)+1 operands. Substitution gives precisely the displayed gains in m. The head multiplier of the odd rows is respectively

    1 + 2 = 3
    1 + 2(1 + 3) = 9
    1 + 2(1 + 3 + 9 + 27) = 81.

Even rows pass control through once. This proves the theorem, including termination of the argument transformer for every finite word.

### Exact local equations

The following definitions also make the calculation reproducible without the program. Write

    C(u,a,b,c,d,e) = v (Q(B(u) v) d e)
        where v = Q(d₀ u) (Q(d₁ u) a b) c

    E(u,x₁,…,x₁₄) = v (C(B(u) v,x₁₀,…,x₁₄))
        where v = C(d₂ u,C(d₃ u,x₁,…,x₅),x₆,…,x₉).

The expression passed as one operand to U in each row is

    0    a (Q(B(U) a) y₁ y₂)
    1    v (Q(B(U) v) y₂ y₃)
             v = Q(d₀ U) a y₁
    2    a (C(B(U) a,y₁,…,y₅))
    3    (v x) (C(B(U) (v x),y₅,…,y₉))
             t = d₂ U
             v = Q(d₀ t) (Q(d₁ t) a y₁) y₂
             x = Q(B(t) v) y₃ y₄
    4    a (E(B(U) a,y₁,…,y₁₄))
    5    v (E(B(U) v,y₁₄,…,y₂₇))
             v = E(d₄ U,a,y₁,…,y₁₃).

A direct derivation of the building blocks is to reduce J(H(F)) u with five operands and J(F) u with fourteen. In 32 and 108 steps they yield u (C(u,…)) and u (E(u,…)), respectively. The checker verifies both separately. None of these replay steps inspect the fillings of the holes, so the identities lift by substitution.

## The actual separators

Let K be the suspension found at the bottom of the first word. In 16 contractions it exposes the first fourteen siblings of the holdout. The 80-head pattern, with its nine tail-only parameters, is exactly

    Q(T₀₂) (Q(T₁₂) (Q(T₀₃) (Q(T₁₃) a b) c d) e) f g h i.

To see the mechanism on just eight heads, start with

    Q(T₀₂) (Q(T₁₂) a b) c d e f.

The first two heads leave Q(T₁₂) a b with four new operands. Let t = T₁₂. The next three heads run t with control H(D(t)) a b. The following three run t with control B(a) b z, where z is the first result of the preceding three. Each run of t starts with one separator head from T₂ and continues with another two-head Q(T₀₂) block. Thus the first slots in the three short blocks are exactly Q(t) a b, H(D(t)) a b, and B(a) b z. The first two contain only a and b among the six tail parameters. The third receives the accumulated z and now contains all six.

The stack lengths here exclude the first two operands of each Q pair.

| Word | Incoming | Returned | Heads | β to return | Opened lambdas |
|---|---:|---:|---:|---:|---:|
| 02 | 3 | 4 | 2 | 134 | 11 |
| 12 | 4 | 5 | 6 | 420 | 33 |
| 03 | 6 | 7 | 18 | 1,308 | 101 |
| 13 | 7 | 8 | 54 | 3,942 | 303 |

The total is 80 heads, 5,804 contractions and 448 opened lambdas. The last eight contractions occur **after** the last descent, reconciling this with the 5,796 in note 101. In the actual input a is rigid. All eight final operands agree with direct evaluation from the bits.

Here is the effect on the shorter block's tail-only slots. A letter means that parameter occurs syntactically in the slot. A star means every tail parameter of the larger block occurs. A dash means none. The 22 common parameters stay fixed. These entries are exact occurrence sets, without reducing inside the suspended terms.

| Larger block | Initial shorter block | After first separator | After second separator |
|---|---|---|---|
| 8 | ab, c, d, e, f | ab, abcde, *, *, – | *, *, *, *, – |
| 26 | abc, d, e, f, g, h | *, *, *, *, *, – | *, *, *, *, *, – |
| 80 | ab, c, d, e, f, g, h, i | ab, *, *, *, *, *, *, – | *, *, *, *, *, *, *, – |

For example the two separators inside 80 precede starts 27 and 54 of the 26-head pattern. We generated the argument expressions by the recurrence, matched the smaller symbolic input there and compared every suspended child with raw evaluation. No claim of semantic dependence follows from occurrence alone.

## Reproduction

    python3 graph_digits.py
    python3 graph_digits.py --from-bits
    python3 -m unittest test_graph_digits

The first command checks the equations and saved patterns. The second regenerates the first variable head from the actual input. The tests also compare arbitrary symbolic words with direct β reduction at several stack lengths. For long words `stats` computes costs without constructing the emitted arguments. The theorem supplies no infinite descent. [Note 103](103-thirteenth-child.md) uses the C and E formulas to remove normalization obligations on another path.
