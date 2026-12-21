# Two indices turn into their sum

*Lambweh note 140 · A divergence proof discovered by grouping repeated questions*

After [the η pass](139-eta.md), the most frequent full question was the old 44-bit problem, with 30 sources. The next two goals occurred nine times each. Their 46-bit representatives are

    0100011001100011000000101110110010111011000110
    0100010110001101000000101110110010111011000110

Write $C(x)=\lambda u.x$ with a fresh binder, $F=\lambda x y.x\,x\,((x\,x)\,C(y))$, and $V(x)=F\,C(x)$. One head step in each program gives

$$
F\,V(F) \qquad\text{and}\qquad V(F)\,F.
$$

Both expose a lambda. Neither has a full β-normal form. In fact applying either to **any** argument gives weak-head divergence. Application associates to the left throughout. We count call-by-name head β contractions, with no η rule.

## Three finite checks

Allow any closed $F$ and any closed context $C$ with one kind of hole, possibly used several times. Treat $x,y$ as distinct opaque symbols. Require

1. $F\,x\,y$ takes positive head steps to $x\,x\,W$ with any number of further operands. $W$ may depend on both symbols.
2. $V(x)\,y\to_\beta^* x\,(x\,C(y))$.
3. $V(C(x))\to_\beta^* C(x)$.

The last two allow internal β contractions. For our $F$, rule 1 takes two steps. Rule 2 follows because $C(x)\,C(x)$ contracts to $x$ in both places. For rule 3 reduce under the binder, obtaining $\lambda y.C(x)\,(C(x)\,C(y))\to\lambda y.x$.

The freedom in $W$ matters. For the 45-bit version $F'=\lambda x y.x\,x\,((x\,y)\,C(y))$, substituting $C(x)$ makes the new inner application return $x$ again. All three checks survive.

## The arithmetic hidden in application

Put $X_0=F$ and $X_{i+1}=V(X_i)$. For every $i$ and $z$,

$$
X_i\,C(z)\to_\beta^* V(z).
$$

At zero this is the definition. At the next level apply rule 2 and the induction hypothesis twice,

$$
X_{i+1}\,C(z)
\to^* X_i\,(X_i\,C(C(z)))
\to^* X_i\,V(C(z))
\to^* X_i\,C(z)
\to^* V(z).
$$

The middle cancellation is rule 3. Thus
$X_{i+1}\,X_j\to^* X_i\,(X_i\,C(X_j))\to^* X_i\,X_{j+1}$.
Moving one unit at a time gives the **addition law**

$$
X_i\,X_j\to_\beta^* F\,X_{i+j}.
$$

Now suppose some $F\,X_k\,a$ with any suffix reaches weak head. Choose such a success with least finite head cost. Rule 1 spends at least one head contraction to give $X_k\,X_k\,W$ with possibly more arguments. Apply the addition law in operator position to get $F\,X_{2k}\,W$ with the same remaining suffix. Internal β reduction cannot increase finite head cost by the [head-cost lemma](04-replacing-a-stack.md). This contradicts minimality. The proof also covers $k=0$.

Consequently $X_i\,X_j$ diverges at weak head whenever supplied at least one more operand. Without that operand it cannot have a β-normal form either. If it did, applying that normal form to a fresh variable would still normalize, since substitution of a fresh variable creates no redex. The resulting application would have to reach weak head. This last distinction prevents a false weak-head verdict for the two motivating terms.

## Discovery and scope

[The search](../doubling_pairs.py) looks along the first 16 head contractions for a closed operator $F$. It traces $F\,x\,y$ for up to 12 steps, collects lambda subterms containing only the marker $y$ and no external indices as possible $C(y)$, and checks rules 2 and 3 by up to six bottom-up β passes each. It matches the first one or two pieces of the spine as the left tower and the following operand as the right tower, testing indices 0 through 15. A rigid marker represents the possible free variable of a reduced full goal. The checker never substitutes an actual argument for that marker.

Each [recipe](../results/thin/pairs.txt) gives the mode, goal, entry length, three trace lengths and the two indices. Both motivating entries take one step, then the three checks take 2, 2 and 2 passes respectively. Replaying all 25 matches settles 54 sources including six weak-head divergences. The rest were already known to return a lambda. The result is a sufficient test, with no converse claimed. These are paper inductions with executable finite checks.

    python3 -m unittest test_thin.Transfers.test_pairs
    ./replay_thin.sh
