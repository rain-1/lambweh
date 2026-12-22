# Three observations inside the 44-bit mystery

*Lambweh note 157 · [Path search](../rank_path.py) · [Separate replay](../rank_path_check.py) · [Two certificates](../results/parameterized/forks.json) · [Width search](../rank_spine.py)*

    01000110100001100110000111000000111100111010
    (λx.x x) F       F = λx.x (x (λy.x (λz w.y (z w))))

**If this term has a top-free intersection proof, its minimum rank is at least ten.** The domain at the first arrow of its result must contain at least three different types. Both statements use [the rules and rank convention of note 151](151-ranks.md). The earlier search had excluded ranks through six and stalled at seven.

This does **not** decide full normalization. The program reaches weak head in sixteen call-by-name β steps. We study pure β reduction everywhere, including under lambdas, with no η rule. Every binder of the mystery uses its argument. Thus full normalization would imply strong normalization by [note 34](34-nonerasing.md) and admit a top-free proof by lifting a normal form typing through the nonerasing steps. The question is whether such a proof exists at any finite rank.

## The small contradiction

Look for a binder $u$ whose type must be simple. Follow an argument of a variable head, open all leading lambdas, expose the next variable head, and repeat. Suppose we see the following three events along one path.

1. At a call of $u$, its fifth argument exposes a first binder $a$.
2. Further down that argument, at another call of $u$, its fifth argument exposes a first binder $b$.
3. Further down we find $a$ applied to some arguments, with $b$ itself in position four.

A monomorphic simple $u$ has one fixed fifth domain. Its first arrow must have the same domain in both calls. By inversion of abstraction, $a$ and $b$ therefore have the **same single simple type** $T$. The final application makes $T$ contain itself as a proper subtree. A finite tree cannot do that.

The same argument works for *any* slot, any common binder position in the two arguments and any argument position at the last call. If the two occurrences coincide, this reduces to ordinary self-application. A bare $v$ supplied to $v$ also rules out a monomorphic type for $v$ directly. These are local equations with arbitrary intervening terms and arbitrary unused siblings.

Here are the actual events, numbered from head zero. Binder names count from one in opening order on each path. The two rows describe separate traversals.

| Excluded through | Head numbers | $u$ | $a$ | $b$ | β contractions through last head |
|---:|---|---:|---:|---:|---:|
| 8 | 561, 682, 688 | 129518 | 131210 | 131539 | 1,032,724 |
| 9 | 666, 891, 901 | 130967 | 132150 | 132921 | 1,052,008 |

In each case the two slots are fifth, the opened binders are first and the final argument is fourth. The search did not have these positions as inputs. We varied the preferred child at arity eight, trying child five and child four. Elsewhere we start at the last child. Scanning left, we prefer a closure still containing a closed duplicating lambda. This is just a search heuristic. The checker reads the resulting child indices, including all the turns before these three events.

## Why must the two occurrences share a type?

Let the proposed global rank be $k$. Carry a nonnegative integer $d$ representing a local ceiling $k-d$, rounded down to zero whenever it falls below two. We call $d$ the rank debt. A strict type at ceiling zero is simple. Its arrows have singleton domains. No strict type has rank one. The rules below follow a hypothetical derivation.

* An application pushes its operand with the current debt as a constraint on the result after that application. The operator itself starts at debt zero.
* A lambda at debt $d$ supplies each bound occurrence at debt at least $d+1$. With an argument, suspend that argument in the binding and enter the body at the maximum of $d$ and the pending result debt. Without one, open a fresh name and remember $d$. In particular $k\le d+1$ forces this binder to have a single simple domain.
* On a variable take the maximum of its recorded occurrence debt and the local one. If it stands for a supplied argument, follow that closure with the pending arguments. Otherwise the variable is exposed. To enter a chosen operand of the head, first take the maximum with the post-application debts of the preceding slots. Add one for entering the chosen domain.

These are upper bounds on types, so using a larger debt requires justification. The maximum combines two constraints on the same type. Adding one is the domain inversion rule of note 151. More explicitly, an operator type of rank at most $h$ has component ranks at most $h-1$ for $h>2$ and zero otherwise. A result type is a suffix of the operator type. Hence these updates preserve the bounds, including after rounding.

A path through syntax can be followed through a supposed proof. An application supplies at least one premise since top is forbidden. When a suspended variable occurs, select its actual type component and the matching saved proof. At an exposed head select any premise for the chosen slot. All later observations on that path are inside the selected proof. A binder opened before the fork is still the same binder in both observations. No assumption about independently selected proofs in two different branches is needed. This is why the contradiction works even when other parts of the program use large intersections.

The two owners above open at debts seven and eight. The [checker](../rank_path_check.py) instead propagates actual ceilings at the proposed rank, replays all β contractions and binder openings, checks the owner ceiling is zero and follows aliases to verify the final bare operand. In particular it need not solve a single typing problem for a sibling. The larger certificate takes 3,585,189 machine transitions. This is a way of obtaining information while the memo table in [note 154](154-compressed.md) is still empty.

## A separate obstruction that survives every rank

Use the first 81 heads of [note 55](55-sibling-obligations.md). Each is the first bound name $x$ with fifteen arguments. Follow argument fifteen. The number of intervening lambdas is always 5, 6 or 7. Starting at head 11 the next eight gaps are

    5 5 6 6 5 6 7 5

Color a head by the strict component of $x$ used there. For each color fix one type in its fifteenth domain. Follow that premise whenever this color appears. Let $a_i$ be the number of arrows along the right spine of that fixed domain component, and $b_j$ the number remaining in color $j$ after fifteen applications. For a transition from $i$ to $j$ through $g$ lambdas,

$$
a_i=g+b_j.
$$

This follows by subject reduction to the exposed head and inversion of the $g$ abstractions. Hence a directed pair of colors carries at most one gap. With two colors the eight gaps above are impossible. [The enumerator](../rank_spine.py) fixes the first color by symmetry, tries both colors at each next position and rejects inconsistent labels. No coloring survives, even before checking the arithmetic equations. Thus **at least three components** are necessary. This argument concerns the first binder of the result, regardless of how high we allow the proof rank to go.

There is an instructive limit on this test. For a skeleton with fourteen fixed side variables of atom type $o$, the learner's alphabet gives an inductive typing grammar. Write $T_0=o$, $T_{g+1}=o\to T_g$. Give $x$ the three arrows taking fourteen atoms and then $T_g$ to $o$, one for each observed $g$. Begin with a variable of type $o$. At each step wrap the current term in any of the three allowed numbers of unused lambdas and supply it after the fourteen variables to $x$. By induction every finite word works with the same three components. The final leaf can also be fixed at $T_5$ for a final call of $x$. This gives a sharp bound for the return pattern alone. It leaves out the real side terms, dependencies on the opened variables and the exit. Those are exactly where a stronger argument must look.

## Reproduction

    python3 rank_path.py
    python3 rank_path_check.py
    python3 rank_spine.py

The second command replays the saved 44-bit paths without search. [Note 158](158-rank-iterator.md) derives an exact minimum rank of 131,082 from a different path and a matching inductive upper bound. [Note 159](159-rank-relays.md) gives the full benchmark and three divergences. A finite lower bound of any size is compatible with normalization.
