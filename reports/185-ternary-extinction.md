# The 44-bit problem as extinction in a forest

*Lambweh note 185 · [44-A](../VERIFICATION.md#44-bits) · [Earlier word reduction](41-head-projection.md) · [Rigid cuts](59-rigid-split.md)*

    01000110100001100110000111000000111100111010
    (λd. d d) (λx. x (x (λy. x (λz. λw. y (z w)))))

**Question.** Does a population starting with 86,355 copies of one letter ever reach zero? The precise positions of the letters matter. The population has an exact weighted sum for each generation. The original program has a full β-normal form if and only if extinction occurs. The verdict remains open.

## A finite operation on ordered forests

A word is a nonempty finite list. Each entry is either `B`, `C`, a dot, or a box `[U]` containing another word. Thus a word is an ordered forest. Concatenation is written by juxtaposition. Apply a word to an accumulator $Y$ by scanning its **top level from right to left**. Each entry costs one instruction, regardless of the size copied.

| Entry | New accumulator | Also output |
|---|---|---|
| $B$ | $[Y]$ | |
| $[U]$ | $U Y$ | |
| $C$ | $[Y Y [Y]] B$ | |
| dot | one dot | the old $Y$ |

Output the final accumulator too. Write $w\langle Y\rangle$ for that last accumulator. In the following initialization there are no dots, so no additional outputs.

$$
P=C C [C] B,\quad Q=P P [P] B,\quad
w_0=Q\langle Q\langle Q B\rangle\rangle .
$$

Here $Q B$ at the innermost level is **concatenation**. Start with the one word $w_0$. At each generation scan every current word with one dot as initial accumulator. All outputs together form the next generation, with multiplicity. Discard words containing no $C$ at any depth. Every individual scan and every generation is finite. No test of equality between large subtrees is part of the definition.

## Arithmetic of one generation

Let $m(w)$ count every $C$, including those inside boxes. Each top-level box in $w$ has a weight $3^e$, where $e$ counts the top-level $C$ letters **to its left up to the nearest dot**, or up to the beginning if there is no such dot. Then

$$
\sum_{v\text{ output from } w}m(v)
=\sum_{[U]\text{ at top level in }w} 3^{e([U])}m(U).
$$

Each box releases its contents once. The $C$ instructions encountered subsequently triple that contribution until a dot sends it to the output, or until the scan ends. A top-level $C$ itself is spent. A top-level $B$ changes depth but preserves the count. In particular the next population is zero precisely when no $C$ in the current population is under a box.

For a hand check, acting with $Q$ on a dot-free word of mass $m$ first adds three from $[P]$, then acts twice by $P$, each time taking $u$ to $9(u+1)$. The result is $81m+333$. Starting at $m(Q B)=9$ gives $1,062$ and then $86,355$. The size alone cannot drive the process. For example $C[C]$ and $[C]C$ both have mass two. Their offspring masses are three and one respectively.

## Why this is equivalent

Use pure full β-normalization, including under lambdas, without η. All binders in this argument are used. Interpret a dot as a rigid variable. Interpret a multi-letter word as explicit composition $λz.u_1(\cdots(u_k z)\cdots)$ and a singleton as its letter. Use ordinary application in the following definitions.

$$
B=λf g x.f(g x),\qquad [U]=B U,\qquad
C=λx y z.x(x(λw.x(y(z w)))).
$$

For the starting point write $F$ for the right abstraction of the source and $G=F\circ B$. Then $C=_{\beta} G\circ B$. Indeed $F t=t(t(t\circ B))$ up to β. Substituting $B t$ gives $G t=_{\beta} t\circ t\circ [t]\circ B$, and substituting $[t]$ for $t$ gives the formula for $C$. Thus $G C=_{\beta} P$, $G P=_{\beta} Q$, $F G=_{\beta} G(G C)=_{\beta} Q$, and $F F=_{\beta} F(F G)=_{\beta} F Q$. This last expression is exactly the two scans starting from $Q B$.

For the scan itself, $B$ makes a box and $[U]$ prefixes $U$ by definition of composition. The $C$ instruction follows by expanding $[Y Y [Y]] B$ on two formal arguments $y,z$. It gives $Y(Y(λw.Y(y(z w))))$. Reassociating composition is justified by reducing under its defining lambda.

At a dot the actual result is a rigid application $x Y$. Keeping $Y$ as an independent obligation and replacing $x Y$ by another rigid name preserves full normalization both ways. For necessity use [strong normalization in λI](34-nonerasing.md) and lift any reduction of the simplified term through substitution. For sufficiency first normalize the simplified term and $Y$, then insert the neutral normal form $x Y'$ at the marked name. This creates no redex. Use fresh names during this proof. Identifying the names afterward changes no redex.

**Why a finite normal form forces extinction.** Each scanned word with $C$ denotes an abstraction, either literally or after unfolding a letter. Feeding it a fresh variable removes one leading lambda from its normal form. All subsequent identities preserve the normal form up to renaming. At a rigid cut the emitted operand and the simplified answer each have normal form size at most that of the pre-cut expression. To see the bound on the operand, the fresh replacement name survives at least once by nonerasure. Substituting the normalized rigid application therefore displays the operand inside the restored normal form. This argument also applies if there are further operators to the left of the cut. Consequently every child of a normalizing parent has a strictly smaller normal form, measured in syntax vertices. This proves termination even though the word identities need only be β-conversions.

**Why extinction suffices.** Words without $C$ use only linear abstractions, application and variables. In their expanded syntax each β-step strictly reduces the number of vertices, since each bound parameter occurs exactly once. They normalize. Induct backward through the finite generations, restoring the rigid applications and the abstracted fresh variable. This constructs a normalizing proof for the initial word.

## Scope

This is a hand derivation from the earlier word laws. It gives a scalar observable of a fully specified discrete system. It gives neither a closed recurrence on the population alone nor an identification with the classical Collatz conjecture. The powers of three here follow from the three syntactic copies in the $C$ rule. Equating this mechanism with the measured [ternary clock](61-ternary-clock.md) on one selected branch would require a separate argument.
