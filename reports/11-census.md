# A census and two ways to prove divergence beneath a lambda

*Lambweh note 11 · 16 December 2026 · BBλ(42)*

We use the [BusyBeaverWiki definition](https://wiki.bbchallenge.org/wiki/Lambda_Calculus) described in [note 10](10-bblambda.md). The domain is closed BLC at exactly 42 bits. A term scores the unshared BLC length of its full beta-normal form if one exists. All statements about head reduction use weak call-by-name without sharing. A weak-head diverger has no normal form by standardization. For the converse direction one must descend under binders and into every argument of a variable.

This is the computational part of a proposed solution. The remaining mathematics is in [note 12](12-stacks.md), [note 13](13-descent.md) and [note 14](14-score.md). We used goblin. The evidence consists of executable searches and checks, supplemented by paper proofs for specific families. We have no proof-assistant verification or independent review.

## Accounting

| Stage | Normal forms | No normal form | Passed onward |
|---|---:|---:|---:|
| [First enumeration](../census.cc) | 450,853,352 | 0 | 1,721,116 |
| [Second pass](../filter.cc) | 2,766 | 1,686,234 | 32,116 |
| [Final pass](../frontier42.py) | 2,023 | 30,093 | 0 |
| **Total** | **450,858,141** | **1,716,327** | **0** |

The independent grammar count is given by C(n,d), the number of length n terms with d variables in scope. Add one for a variable if 2 ≤ n ≤ d+1, add C(n−2,d+1) for an abstraction, and sum C(i,d) C(n−2−i,d) over splits for an application. Negative lengths contribute zero. C(42,0) = 452,574,468. The enumerator partitions by initial lambda count, then by a variable or application. It fills the leftmost hole in prefix order, keeping the old scope for each pending right operand. Each choice consumes the corresponding code. Pruning discards only prefixes with fewer than two bits per hole or with leftover bits after the last hole. Unique parsing gives one visit per term.

The first pass uses ordinary capture-avoiding de Bruijn substitution with shared tree nodes and normal order. Each returned size includes all copies, even of a shared node. It cuts off after 128 contractions or on exhaustion of work, variable or arena space. The second pass reads the saved codes afresh and uses 200 contractions and a larger work budget. The respective maxima of completed sizes were 7,784 and 3,022 bits. Cutoffs have no logical meaning. The two residual files are checked by digest after sorting. The replay also checks the entire set of final goal keys.

### Cross-checking the domain and the first pass

[A second implementation](../cross42.cc) generates each term by its integer rank in the size recurrence. It reconstructs a prefix array and uses a call-by-name closure machine, recording fresh variables by level. It never substitutes syntax. It visited all 452,574,468 ranks and left 1,721,045 cutoffs. Every cutoff was inside the first pass's 1,721,116. It completed 71 additional terms because the work and memory cutoffs differ. The largest score it computed was 16,021. All 45 outputs larger than 7,784 were in the 32,116 sent to the final pass and agreed exactly with the Python tree evaluator on the original inputs. This check covers the short normalizations. It cannot verify the divergence inductions by simulation.

### Three early exits in pass two

1. A productive pair at the head perpetuates such a pair as in note 10. Only locally bound variables may be assumed productive in the two templates. Free indices are rigid and fail the test. This settled 815,074 inputs on the first attempt and 95,077 on the second.
2. Store the current lambda and first operand. If this pair recurs before consuming anything from the older stack suffix, its head computation repeats independently of that suffix. The stack height check is at each contraction, before consuming the operand. A suffix argument cannot be used without first reaching a smaller height at a contraction. Thus the prefix alone would have a strictly smaller finite head cost than itself. This settled 532,305 and 41,605.
3. A request for a full normal form recurs as a proper descendant during readback. The required normal form would be a proper subtree of itself. Equality here is syntactic, including indices. Extra enclosing binders leave rigid indices inert. This settled 181,963 and 20,210.

On a second attempt the filter also contracts internal redexes. This preserves existence and size by confluence. For the pair argument we additionally use the finite head-cost lemma of [note 4](04-replacing-a-stack.md). It holds for open terms too, with a neutral head as another zero-cost outcome. In particular, a forced head step strictly lowers finite cost, and internal contractions cannot raise it. Both head and operand in a repeating pair are compared structurally.

### Why 32,116 inputs need only 14,634 goals

[The reduction](../nf_reduce.py) contracts nonexpanding redexes, opens leading lambdas and descends through rigid applications. Replace each opened variable with the same free atom. This last operation preserves the **shape** of a normal form. In a reduction with distinct free atoms, identifying them neither creates a redex nor changes which node is a binder. Induct on normal-order steps in either direction. Bound variables remain distinct through capture avoidance. At a rigid head every argument is necessary. The program checks that exactly one residual redex-bearing goal remains per input, then wraps it in one lambda to close it. Zero or multiple such goals would fail the replay.

For a wrapped goal with finite size s we can bound the original score by 44(s+42). The bound concerns the goal after these initial nonexpanding steps, before any later proof-specific transformations. Each removed lambda, rigid application or rigid variable consumes syntax from a budget of 42 bits shared by all branches. Hence the omitted syntax has at most 42 nodes. Reinstating the original free names shifts the affected indices by at most 42. All other indices are unchanged. We check separately that each of the three special 40-bit goals occurs exactly once, with precisely one enclosing lambda and no other syntax.

## A finite table that can reject a lambda

Suppose a finite preorder of labels has an upward-closed set G and a distinguished label r in G. Application A is monotone in its first operand. Require A(r,a) = r for a in G. Each lambda occurrence is labeled by a table of its free indices' labels. Identical pieces of syntax may share a table. Variables use the environment. Applications use A.

For every lambda L with body M, every free assignment e and every parameter label a, let v label L and w label M with a bound at zero and e shifted. Require

    w ≤ A(v,a).
    If a = r and w belongs to G, then v belongs to G.

**Theorem.** A closed root outside G has no beta-normal form.

First consider a finite weak-head evaluation with environments of suspended expressions. Give a suspension its compositional label in the environment it captured. The label of the result is below the original label. A variable forces its suspension. A lambda returns itself. In a call, use induction on the operator, monotonicity on the left, and the body inequality when the operator returns a closure. When the operator returns a neutral, append the unchanged argument suspension. This proves the claim without requiring monotonicity on the right.

Now induct on a finite full readback, giving each fresh variable label r. For a neutral, every argument has a finite readback, hence its suspension label lies in G. The neutral therefore has label r. For a closure the body read back with a fresh variable has label in G by induction. The second obligation puts the closure in G. Upward closure puts the original expression in G in either case. Standardization supplies such a readback whenever a normal form exists. ∎

Thus a syntactic lambda can itself be rejected. The old head tables had to admit every lambda. [The solver](../nf_synth.py) uses Z3 to propose witnesses. [The checker](../nf_table.py) enumerates the obligations directly, with r = 1. No solver is needed for replay. For example, run `python3 nf_synth.py BITS 7 --preorder` for a seven-label search after a head step. Failed searches are inconclusive.

## Following just the neutral arguments that matter

[The second method](../nf_flow.py) computes two overestimates. A site comprises a code occurrence, abstract environment and bounded call history. The first set at a site contains possible lambda closures and a special value N for a neutral **whose arguments all normalize**. The second records possible full normalization. Requests for full readback are tracked separately.

* Include lambda closures unconditionally. Variables include all values at their binding address. Fresh variables include N.
* For every possible operator closure, include argument values at the chosen binding address and body values at the application. A variable argument may reuse its address. Address collisions only add possibilities.
* For an operator N, request full normalization of its operand. If that is possible, include N at the application.
* At a requested site N implies possible normalization. For each lambda closure request its body with a fresh variable. Possible normalization of this body implies possible normalization of the closure there.

These are simultaneous positive implications. To see their adequacy, induct on finite derivations of weak-head evaluation to a closure or a normalizable neutral, and of full readback. Interpret each concrete environment by the binding addresses allocated along its derivation. A neutral with normalizing arguments can only arise from a rigid variable or a shorter such spine and a normalizing argument. An application producing a closure must first produce an operator closure. For lambda readback extend the environment with the fresh address. These are exactly the implications above. A suspension used at a variable is covered by the argument-to-address inclusion at its allocating call. Inactive sites are immaterial since each demanded premise activates the corresponding site.

The program reconstructs sets from a small choice of history depth and address policy, then explicitly checks all final inclusions before accepting an absent root. A timeout or a root inside the overestimate proves nothing. The search and inclusion check share the representation and address policy. An independently implemented checker would further reduce the trusted code.

## What the proofs cost

The 41 unclassified inputs of [note 10](10-bblambda.md) all lack a normal form. Of those, 23 have table proofs, ten have flow proofs and eight use the hand arguments in notes 12–13. Together with note 10 this gives 36 normalizations and 77 divergences for that historical selection of 113. Column A of the [42-bit sheet](https://docs.google.com/spreadsheets/d/1jZ6TK9m3xmXUlC69727T-8WwvhALcsp8FrK6DzgThtw/edit#gid=1544675322) supplies the identifiers. No edits were made.

Table size and proof work can rank examples in opposite orders. If lambda L has f(L) free indices, a label set of size n costs Σ n^(1+f(L)) body checks, counting distinct lambda templates. The preorder and monotonicity checks add cubic work. **#252** uses eight labels and 144 body checks. **#301** uses five labels and 780 checks. For flow, **#404** closes at 30 sites and 78 value facts. **#403** uses 1,202 sites and 5,089 facts. These figures measure particular proofs. No lower bounds on the shortest proofs are inferred.

### A reversal in proof difficulty

We also ran the flow checker on the very same 23 cases that had finite tables. The sweep tried histories of length zero through three, four address policies and a budget of 15,000 worklist operations per attempt, stopping at the first proof. It found a second derivation for 21 of them. The two misses, #417 and #420, are inconclusive for that search.

| Input | Table body checks | Flow sites | Flow value facts |
|---|---:|---:|---:|
| #263 | 78 | 2,147 | 3,704 |
| #301 | 780 | 30 | 82 |

The table for #301 costs ten times as many body checks, yet #263 needs over 45 times as many value facts in the flow proofs found here. The table enumerates every assignment of labels to a lambda's free variables. Flow pays for reachable combinations of sites, environments and histories. These different costs make concrete predictions about when to try each proof method. A stronger experiment would bound the minimum cost in each system. Neither a failed sweep nor the first success establishes that minimum.

Run `python3 difficulty42.py` to regenerate [the comparison](../results/difficulty42.csv). A blank flow entry means either a missed table case or a hand proof outside the comparison. The ten primary flow witnesses are also shown, with their own search parameters. The [complete 113-row review](../results/bb42_complete.csv) is generated by `python3 review42.py --complete`. Its original 72 rows use the snapshot data verified separately by `python3 bb42.py`.

## Replay

Run `./replay42.sh` with a C++17 compiler, OpenMP, GNU coreutils and Python 3.10+. Use `./replay42.sh --csv ledger.csv` to rebuild the [ledger](../results/frontier42.csv). For just the 41 use `python3 frontier42.py --pilot`. The [stored data](../results/frontier42.json.gz) is gzipped JSON keyed by the open goal v. Decode `00` followed by v, then take the body. The check applies the selected rule, including any specified preliminary steps. The earlier pilot remains reproducible with `python3 bb42.py`.

The ledger has 13,408 distinct negative goals and 1,226 positive ones. A row's multiplicity counts original inputs. The pilot column marks only the final 41. Ledger sizes and digit bounds refer to wrapped goals. For hand lemmas, replay checks the input pattern and certain finite reductions. The proofs for arbitrary indices and the final comparison must be checked mathematically.
