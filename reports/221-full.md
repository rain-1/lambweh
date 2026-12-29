# A diverging combinator language with only two live arguments

*Specialist 5, row 19 of the [46-bit panel](../results/round218/remaining46.csv) · [Symbolic replay](../deeper46.py)*

    0100010110101000010110000000011111001111011010
    (λu.u u u) (λx.x (λy z w.x (y z)) x)

**This term reaches weak head and has no full β-normal form.** Use call-by-name weak-head evaluation and ordinary β without η. Applying three distinct free variables suffices to obtain weak-head divergence. This rules out a β-normal form for the original term, since applying a normal form to fresh variables preserves normalizability.

## The surprise

After a short prefix the computation implements three instructions. Write juxtaposition for application, and use parentheses with commas for constructor parameters. Each line shows the new head and just the first two operands. Each works given **ten** pending operands including the displayed ones, and leaves at least ten, whatever the omitted operands are.

    X       p q …   →   q  M(q)  I(q,M(q)) …
    M(x)    p q …   →   x  (p q) I(x,p q)  …
    I(x,y)  p q …   →   x  y     (p q)     …

Close X under M, I and ordinary binary application. Start with a head and first two operands in this language and at least eight arbitrary further operands. Flatten any applications on the head spine, which only adds operands. Every instruction preserves the invariant. The operand in position three can be discarded from the analysis even though some instructions take **ten** arguments to run. This distinction between what must be *present* and what must be *known* makes the finite proof possible.

## Reconstructing the instructions

Put $F=λx.x\,T(x)\,x$ with the following syntactic abbreviations and fresh binders.

    T(x)   = λy z w.x (y z)      K(x)   = λw.x
    P(x,y) = λz.K(x (y z))       Q(x)   = (F x) K(F x)
    D      = P(T(F),T(F))        A      = P(D,F)
    L      = P(T(A),T(A))        B(x)   = P(F,P(F,x))
    Y(x)   = P(A,P(A,x))

Here are the compatible forward reductions used by the replay, in addition to the defining β steps for F, K, P and T.

    D t       →* K(B(t))
    B(x) t    →* K(Q(x t))
    A t       →* K(B(F t))
    L t       →* K(Y(t))
    Y(x) t    →* K(K(B(B(F (x t)))))
    F K(x)    →* x K(x)
    F P(x,y)  →* x (y T(P(x,y)))
    F T(x)    →* K(x P(T(x),T(x)))
    F L       →* Y(T(L))

For example, B(x) t gives K(F (K(F (x t)))), then the F K rule gives the displayed answer. Y(x) t gives K(A (K(A (x t)))), then two uses of A and cancellation of K give the double B. All folds of P are literal definitions.

The following abbreviations spell out the discovered templates. In C and M reduce u t and S x respectively by the single rule T(a) b → P(a,b).

    Z      = Y(B(Y(T(L))))       u      = T(P(L,T(Z)))
    W      = Y(P(Z,u))           C(t)   = T(P(L,u t))
    H(t)   = Y(K(K(K(Y(P(Z,P(W,t)))))))
    S      = C(T(W))             h      = H(S)
    X      = K(Q(h))             M(x)   = C(S x)
    I(x,y) = T((F j) K(Q(Y(K(j)))))   where j = H(x y)

## Finite proof by symbolic substitution

Run `python3 deeper46.py` with assertions enabled. Start at F F F. Repeatedly split applications, expand Q, and perform the above contractions, supplying distinct marker variables whenever the stack empties. Stop when at least twenty operands are present and the fourth is K(Q(head)). This search heuristic hits h with exactly twenty operands after supplying three markers. The fourth operand is X. The extra transfer law for h is

    h a b c q …  →  q M(q) I(q,M(q)) …

so the invariant starts with X, M(X), I(X,M(X)). To infer the constructors from X the replay abstracts its second input out of the first emitted operand, then abstracts that entire first operand and the second input out of the second emitted operand. It checks all templates by exact tree equality.

| Head | Markers needed | Operands left | Replay loop iterations |
|---|---:|---:|---:|
| h | 5 | 85 | 300 |
| X | 3 | 85 | 304 |
| M | 10 | 61 | 217 |
| I | 4 | 48 | 160 |

The finite checks use distinct variables for constructor parameters and operands and stop **before** evaluating the exposed variable. Substitution therefore gives the stated reductions for arbitrary terms, with any extra stack appended unchanged. Each instruction contracts a genuine head redex first, since each instruction is a lambda with operands. Other compatible β steps cannot increase a putative finite weak-head cost by the [parallel reduction lemma](198-box-stack.md). Thus each instruction strictly decreases that cost if finite, an impossibility. No conclusion relies on extrapolating the stack counts.

This is a symbolic computational proof using the displayed macro rules, without Lean verification. The two-argument closure argument is reusable. The constructor vocabulary and checkpoint search are specialized to this case.
