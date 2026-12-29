# How many operands are enough?

*Lambweh note 241b · [Opening checks](../probe241.py) · [Sources](../results/round219/hits242.csv)*

**Rows 353 and 416 never return a first lambda.** Both have source $(λu.u\,u)F$. Write $B(a)=λx y.a(x y)$ and $K(a)=λx.a$ with fresh binders. Use call by name without η. In each proof we construct an infinite chain of demanded prefixes. The [cost lemma](212a-reverse.md#why-this-grammar-proves-divergence) allows compatible β steps and forgetting trailing operands. A forced step strictly lowers any finite cost. All grammar classes are least classes, so their members have finite derivations.

## 353. Reserve three arguments or five

    F x    = x G(x) x
    G(a) b = b K(B(a))

Let $P=B(F), V=B(P), T=B(V), q=G(P)P$ and $W=G(V)V q$. Two macro steps matter.

    T x a b c → F (x a b c) → x a b c G(x a b c) (x a b c)
    W r       → V K(T) q r → F (T r) → T r G(T r) (T r)

The first follows by expanding B three times. The second uses $K(T) q→T$.

The opening checker reduces F F to a prefix F W. To see the key intermediate calls, write $d=G(F)F$. We have

    F F → G(F) G(G(F)) G(F) F → F d
        → F K(P) G(d) d → F P d
        → F q d → F V q d → F W d.

Here the first arrow includes two F steps. From F W we need only $W G(W) W$.

Define two classes of operands.

    U ::= W | T S | S S S S
    S ::= U | G(U) | K(B(U)) | S S

A displayed chain of S letters denotes left application, with independently chosen members. Demand either a U with at least three S operands or an S with at least five. In fact W needs just two S operands.

* W on r and c becomes T r on $G(T r), T r, c$, all in S. This also starts the proof since $G(W)$ and W are in S.
* T x on a,b,c becomes x on five S arguments by the first macro. The last two qualify since $x a b c$ belongs to U.
* A four-letter application on three arguments exposes its first S on six. A two-letter application on five does likewise. An S derived from U has enough arguments for the U rule.
* G(u) replaces its first operand b by $K(B(u))$ and transfers control to b with the same argument count.
* $K(B(u))$ drops the first operand and combines the next two by application, transferring control to u with three S arguments.

The steps that only expose syntax or change a class tag descend a finite grammar derivation. Thus there are infinitely many actual head contractions.

## 416. Preserve a partially applied composition

    F x    = x G(x)
    G(a) b = b B(a) K(b)

Put $P=B(F)$. The replay reaches a prefix $F(P P)$, hence $P P G(P P)$. Use the following grammar.

    U ::= P | G(A) | B(A) | A
    A ::= U U | B(A) K(U)

We claim every A applied to one U diverges. The useful trick is to keep $B(a) K(u)$ intact until it receives an operand. It then gives exactly $a u$, another required call.

For the other production write the call as $x y z$ with all three in U. If x itself is A, drop z and use the shorter prefix. Otherwise consider its constructor.

* $P y z→F(y z)→y z G(y z)$, with $y z$ in A.
* $B(a)y z→a(y z)$.
* $G(a)y z→y B(a) K(y) z$. If y is in A we are done by prefix. For $y=P$ we get $B(a)K(P) G(B(a) K(P))→a P$. For $y=B(c)$ we get $c(B(a) K(y))$ with a suffix. For $y=G(c)$ we get $a(B(c) K(B(a)))$ with a suffix. Both new arguments belong to A.

Each call therefore demands another, with a forced contraction or a descent to a proper prefix. No divergent subexpression in an arbitrary argument is used.

## Reproduction

Run `python3 -B probe241.py`. The opening routine takes head steps with a shortcut for $B(a) K(b) c→a b$, checking the intermediate application before contracting the constant. It finds the required prefixes after 23 and 64 loop iterations respectively. These counts describe the checker. The grammar inductions are handwritten. The matcher also accepts extra operands and reports only failure of full normalization under an opened binder.
