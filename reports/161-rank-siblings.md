# A smallest type that cannot make the call

*Lambweh note 161 · [Sibling search](../rank_siblings.py) · [Width witness](../results/unbounded/width.json) · [Binder levels](../rank_chains.py) · [Earlier fork proofs](157-parameterized.md)*

    01000110100001100110000111000000111100111010
    (λx.x x) F       F = λx.x (x (λy.x (λz w.y (z w))))

**The first domain of any top-free typing of this program must contain at least four distinct components.** The previous bound was three. The overall rank bound remains at least ten. These two bounds measure different things. Four simple components can fit in a rank-two arrow.

The 44-bit term reaches weak head in 16 call-by-name β steps. **Full normalization remains open.** We work under lambdas, with pure β reduction and no η. The [strict type rules](151-ranks.md) have finite types, no subtyping and nonempty domains. Subject reduction preserves the result type by substituting the appropriate argument derivation at each use. Thus we can reason about any exposed portion of a hypothetical normal form. All binders in this source are used, so if it normalizes we could lift a top-free normal-form typing back through the reductions, as in [note 157](157-parameterized.md).

## Three observations beyond the old test

After 1,002,616 contractions we see 129,098 binders and the first variable $x$ with fifteen arguments. Color any call of $x$ by the strict type component used there. For each color $i$ used with at least fifteen arguments let $B_i$ be the type remaining **after fifteen applications**, and $h_i$ the number of arrows on its right spine. We need only consider these colors. If there are fewer than three we may duplicate colors to test a three-color hypothesis.

Follow argument fifteen. The first eighteen returns to $x$ all have arity fifteen. The counts of intervening lambdas are

    5 6 5 5 6 6 5 6 6 5 6 5 5 6 6 5 6 7

Further down the tree are three calls of $x$ with additional arguments. Each table entry gives the number of lambdas in that argument before another call of $x$ with **exactly fifteen** arguments. A zero is an immediate return. A dash records no requirement.

| Preferred child at arity eight | Head index from zero | Slot 16 | Slot 17 |
|---:|---:|---:|---:|
| 4 | 692 | 1 | — |
| 3 | 364 | 4 | 0 |
| 3 | 223 | 4 | 5 |

At other arities start with the last child. Scan left for a closure containing a closed duplicating abstraction. If that fails at arity eight, retry from the end. [The program](../rank_siblings.py) collects all such groups on three paths, then deletes groups as long as a contradiction remains. Arguments in one row are **siblings of one call**. Different rows may use different paths. All use the same domain at the root.

## Step one. Three colors leave almost no freedom in height

At each color $i$ fix any component in slot fifteen. Call its right-spine length $t_i$. We can follow that premise every time we encounter the color, since every component requires an argument derivation. A gap $g$ and a child of color $j$ force

$$
 t_i=g+h_j.
$$

This is equality of the types at the end of the gap, after stripping the leading lambdas. The eighteen gaps force the following exhaustive list of sorted triples after subtracting their minimum.

    (0,0,0)   (0,0,1)   (0,1,1)   (0,1,2)   (0,2,2)

Here is a short finite check. Gaps differ by at most two. If adjacent sorted heights differ by more than two, replace that jump by three. This preserves every equality between sums $g+h_j$ because sums from opposite sides of that jump could never agree. Try both successive jumps in $\{0,1,2,3\}$. For each of the sixteen triples try each $t_i$ among the sums $g+h_j$. An unused target can be assigned arbitrarily. Start with all colors possible. For the next gap retain as successors just those $j$ with $g+h_j$ among the targets of the current colors. Reject on the empty set. This gives the displayed five triples, none with a truncated jump. In particular **all heights lie within two of one another**.

## Step two. Three different calls need three different colors

Do the same calculation with a fixed domain component in slot sixteen of a parent color. The first row has gap one, the others gap four. The difference three exceeds the entire possible height range. Thus the first row cannot share its parent color with either of the others. In slot seventeen the last two rows differ by five. They too must have different colors. This is where seeing both siblings matters.

## Step three. One color is unavailable

Pick a color with a smallest $B_i$ by **finite type tree size**, counting subtrees in domains too. Any of the three rows would require an arrow in $B_i$ consuming slot sixteen. A component of that arrow's domain is, after the displayed lambdas, exactly $B_j$ for the child color $j$. Consequently $B_j$ is a **proper subtree** of $B_i$, even for a zero gap. That contradicts minimality.

Three different parent colors are required but only two can be used. This proves the claimed width bound. The general rule works at any cut arity $a$. A return through a slot strictly beyond $a$ to the same binder at arity $a$ descends strictly in the size of the suffix after $a$ arrows. The return through slot $a$ itself has no such property. That distinction explains why the original fifteen-argument word could admit a reusable three-color grammar.

## How much rank survives if we forget the computation?

The [triangular programs](160-triangular-rank.md) force rank proportional to visible depth. Could a longer path do that here? There is a way to bound the power of that strategy on **finite observations**.

Keep one path of variable heads, their arities, all intervening lambda binders and each chosen argument position. Put $I=\lambda v.v$ into the missing arguments. Call this the path projection. It is an artificial closed normal form. It need not be a reduct of the program.

Assign the root level zero. Every binder opened there has level zero. Whenever a head uses a binder of level $l$, assign the chosen argument level $l+1$ and give its newly opened binders that level. We use **where the variable was bound**, even if the use is far below it. Let $L$ be the maximum level assigned to any argument, including the omitted children.

**Projection lemma.** This finite normal form has a top-free typing of rank at most $2L$.

Give each occurrence its own arrow chain, using singleton argument types and an atomic codomain. Give every missing child the simple identity type. Collect all uses of each binder in its domain and use an atom if unused. The result type of a path node of level $l$ has rank at most $2(L-l)$. Indeed every use of a binder opened there takes its arguments at level $l+1$, wherever that use occurs. Their result types cost at most $2(L-l-1)$. The arrow into which they go and then the binder domain cost at most two more in total, including the possibility of multiple simple components. The body after all head applications has atomic type. This is a bottom-up induction on the finite tree. A terminal identity costs zero. All intermediate arrows are covered by the same global bound.

The level can fall at the next head if it refers back to an old binder. In particular every return to $x$ sends the argument back to level one.

### The two forks have exact projection rank four

Take [the two saved paths](../results/parameterized/forks.json) and retain one additional fact, the final bare operand. In each, a level-one binder $u$ twice takes a fifth argument starting with a new binder, first $a$, then $b$. The final head applies $a$ to $b$ in slot four. The level-one node binding $u$ requires rank at least two. Otherwise $u$ would have one simple type, forcing $a$ and $b$ to have the same simple type, which would contain itself. That level-one node was supplied to a level-zero binder, so the two domain crossings force rank at least four.

For the matching upper bound, the final head is the first use as operator of any level-two binder. All other side arguments were replaced by identities. Give $b$ the atom and $a$ the simple arrow chain taking that atom in slot four and identity types elsewhere. No other retained uses constrain either type. All level-two binders thus need only singleton simple domains. The preceding construction now costs at most two at level one and four at the root. The [replay](../rank_chains.py) checks these hypotheses, including that the binders are distinct.

The same observations, with their actual β histories retained, forced lower bounds **nine and ten** on the source. The projection forgets how arguments were passed through earlier redexes. This quantifies the information lost.

### Five longer experiments

Each row follows 100,000 heads. Every path first sends an argument to level one at head zero. We record the first head sending an argument to levels two and three. No row reached four. β costs include the shared initial exposure once per row.

| Preferred slot at eight | First level two | First level three | β steps |
|---:|---:|---:|---:|
| 1 | 4,257 | 11,886 | 7,691,276 |
| 2 | 583 | 4,013 | 7,371,079 |
| 3 | 1,107 | 4,695 | 7,105,781 |
| 4 | 376 | 901 | 5,212,209 |
| 5 | 220 | 688 | 4,072,929 |

Thus all five long projections admit rank **at most six**. This gives no upper bound for the real term, the omitted siblings, other branches or future levels. It explains why simply extending these paths and keeping only their visible heads is a poor bet. A promising induction would need to preserve obligations through the substitutions or prove that a new sequence of genuinely nested binder uses must occur. The width argument above uses another source of information, the coexistence of sibling demands.

## Reproduction

    python3 rank_siblings.py
    python3 rank_chains.py
    python3 -m unittest test_unbounded

The first command checks the profiles with both eighteen and eighty gaps and extracts the same three groups. The second checks the two finite projections against the older certificates and measures the longer paths. All are computational checks of the stated arguments. Neither calculation settles full normalization.
