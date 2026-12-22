# How deep an intersection does a program need?

*Lambweh note 151 · [Inference](../rank_types.py) · [Benchmark](../rank_bench.py) · [Replay](../rank_replay.py) · [Data](../results/ranks/)*

The new prover settled **ten more programs** on the comparable 45–50 bit lists. It also found the minimum rank for all 444 distinct programs with strong certificates in [notes 148](148-intersections.md) and [150](150-paths.md). The surprise was that the old proof already attained the minimum in every case. The new information is the obstruction at every smaller rank.

[Note 152](152-rank-cost.md) gives a 48-bit example, the measurements of proof difficulty and a way to turn 168 of the programs into reusable lemmas. [Note 153](153-discarded.md) follows the opposite direction and finds infinite reduction paths inside the last two normalizing programs from note 150.

## Which system?

The terms are closed, with unrestricted pure β reduction. We use exactly the **top-free** part of the idempotent strict calculus checked in [note 148](148-intersections.md). Every domain is a nonempty finite set, weakening is legal and a variable uses one component at a time. There is one atom, no recursive types, no subtyping and no equality modulo η. A derivation certifies strong normalization, hence also the existence of a normal form and termination of closed weak-head evaluation.

We take the type rank convention of [Kfoury, Mairson, Turbak and Wells, figure 3](https://cs.wellesley.edu/~fturbak/pubs/icfp99.pdf). The algorithm below uses suspended operands with rank bounds. It does not implement the expansion-variable machinery of [Kfoury and Wells](https://www.sciencedirect.com/science/article/pii/S0304397503005772).

* The atom has rank zero. For a domain $S$, take the maximum of the component ranks and an extra contribution of one if there is more than one component.
* The rank of $S\to B$ is the maximum of the rank of $B$ and the rank of $S$ incremented by one **unless** the latter is zero, in which case it stays zero.
* Take the maximum over every type in the proof. A strict type can never have rank one. The available ceilings are $0,2,3,\ldots$.

For closed derivations the same maximum is obtained from the binder domains alone, with the same conditional increment. A variable type comes from a binder, application takes a suffix of an arrow, and abstraction adds one binder domain. In particular rank zero is precisely simple typing. A rank-two domain may require many simultaneous simple types. Ordinary arrow depth alone costs nothing.

For $D=\lambda x.xx$ and $I=\lambda x.x$, the minimum ranks of $D$, $I D$ and $(I I)D$ are 2, 3 and 4 respectively. Each program has the same normal form. Typing the simplified answer alone misses the extra crossings of an arrow domain. We must also type discarded operands. A rank test on $(\lambda x.I)\Omega$ cannot silently ignore $\Omega$.

## Inference by following a use to its operand

Fix a global rank budget $k$. A call visits a term with an environment, a local upper bound $d$ on its **result** type, and an ordered stack of pending arguments. A stack entry stores syntax, its lexical environment and a ceiling on the result **after** consuming that argument. The visit returns a proof of the term before those pending applications, filling in their argument proofs as a side effect.

Write $p(0)=p(2)=0$ and $p(h)=h-1$ for $h>2$. This is the largest possible rank of any one domain component of an arrow at ceiling $h$. At zero the domain must be singleton. At two we may already split the uses.

1. For $P Q$ push $(Q,\rho,d)$ and visit $P$ at $k$. Its last arrow can have a much more complicated domain than its result. On return assemble the application using the collected proofs for $Q$.
2. At a lambda of ceiling $d$, take the first slot if present. Visit the body at the smaller of $d$ and the slot's post-application bound, with the remaining stack. Without a slot the body keeps $d$.
3. At $d=0$ bind one simple unknown. All occurrences must unify with it. If there is a slot, type the operand once at zero with an empty stack and equate its type with that unknown.
4. At $d>0$ bind an independent demand at ceiling $p(d)$ for each occurrence. With a slot, an occurrence visits the actual operand in its saved environment, passing along the occurrence's whole stack and taking the smaller of its local ceiling and the demand ceiling. Collect the types obtained into the binder domain. Even when the variable is unused, visit an actual operand once with an empty stack. An unused unapplied binder can take the atom.
5. A variable without a suspended operand is a neutral head. At ceiling $h$, type its first argument independently at $p(h)$, choosing a singleton domain. Replace $h$ by the smaller of $h$ and the slot's post-application ceiling and repeat. End the arrow chain with a fresh unknown. For a shared simple variable equate the whole chain with its unknown. For independent occurrences record the chain as a demand.
6. Merge the simple equations by union-find, decomposing paired arrows. A directed cycle through an arrow in the quotient fails the rank test. Otherwise instantiate unconstrained leaves with the atom and intern arrows bottom up. Deduplicate equal demands **after** grounding. Retain one proof per distinct argument type. Check against the original BLC syntax with [the independent checker](../intersection_check.py) and independently recompute the maximum rank.

A binder at ceiling two illustrates the subtlety. Its occurrences each have simple type, yet two occurrences can have **different** simple types. Forcing them to unify merely because each component has rank zero would reject $D$.

## Why this decides a fixed rank in the absence of resource limits

**Termination.** Consider just generation of equations and ignore the mutable proof logs, which never control the visits. Say a closure is good through $d$ when it terminates at every allowed ceiling up to $d$ with any admissible finite stack. Starting with the chosen ceiling $h$, an admissible stack needs each successive operand good through $p(h)$, then updates $h$ by the post-application minimum. There is one base convention. At ceiling zero an operand only needs to terminate at zero with an **empty** stack. Thus goodness at zero is defined directly and at positive ceilings uses only previously defined levels. Lowering a stack's starting ceiling preserves admissibility.

By structural induction on syntax, a term in an environment of good suspended bindings is good through $k$. For an application, the operand satisfies the induction hypothesis and the new stack is admissible at $k$, since the new slot restores the old ceiling on its tail. At a positive lambda, an operand saved in a binding is good through the required smaller ceiling. At zero its one independent visit terminates by the base convention and the new binding is a simple unknown. The body then satisfies the induction hypothesis. For a suspended variable use goodness of the binding at the smaller ceiling. For a neutral head use admissibility for each separate operand visit. Unused operands are covered by the same conditions. This proves termination at the empty initial environment and stack. Solving a finite graph and constructing the certificate are finite operations.

**Success.** The three local typing rules are checked on the actual source. The only equations imposed are on simple types. At ceiling zero every exposed domain is singleton, each argument type is simple, and a pending result stays simple. At positive ceilings all collected domain components have rank at most $p(d)$. Application slots enforce the bound on the result. Grounding and collapsing equal types cannot raise the rank. Even when two equal argument types have different proofs, either witness suffices. Dropping redundant witnesses can only remove free assumptions.

**Failure.** Suppose instead there is a derivation at the proposed rank. Use it as a guide to the traversal. Follow each application into its operator, retaining its family of typed operand proofs with the slot. The result ceiling is satisfied by the guide at that site. At a positive applied binder, each occurrence selects a type in that domain. Follow the saved operand proof for precisely that type, with the remaining eliminations of the occurrence. The guide permits these independent visits even if they select the same premise many times. For an unused binder choose any premise, which exists because top is forbidden. At a simple binder the guide has just one domain component, shared by every occurrence.

At a neutral head with an independent type the guide may have several premises per argument. Follow one from each domain. This narrowing is safe because no equation equates a positive-rank chain to another chain. Whenever the chain is required to be simple, the guide already has singleton domains and the final unknown can be assigned its actual simple suffix. More explicitly, preserve the guide type exactly for every result constrained at zero and allow independent reconstruction at positive ceilings. If a positive operator has an application result needed at zero, its slot propagates that requirement through the body or to the neutral suffix. This gives a simultaneous finite simple solution of every generated equality, including those on shared outer variables. Hence an arrow cycle contradicts the assumed derivation. Failure rules out this rank and smaller ones in **this calculus**.

The implementation puts a bound on visits and proof nodes and catches recursion exhaustion. Any of those gives `unknown`. A completed `no` at a single rank has no implication of divergence. A positive proof is independently replayable. Lower bounds rely on the inference argument and rerunning the algorithm, with no machine formalization claimed.

## The sweep

We tried rank zero, then 2 through 18 in order, stopping at success or the first resource cutoff. Each attempt allowed 60,000 visits and the Python recursion limit was 8,000. The [matrix](../results/ranks/matrix.csv) retains the successive visit counts. Its `lower` column is conditional on a strong typing existing. An empty upper bound means no proof was attached.

| Bits | Open full questions tested | New strong proofs | Also settle head | Remaining programs open in either mode |
|---|---:|---:|---:|---:|
| 45 | 23 | 0 | 0 | [36](../results/ranks/remaining45.csv) |
| 46 | 101 | 0 | 0 | [122](../results/ranks/remaining46.csv) |
| 47 | 577 | 0 | 0 | [665](../results/ranks/remaining47.csv) |
| 48 | 1,210 | 1 | 1 | [1,328](../results/ranks/remaining48.csv) |
| 49 | 2,446 | 4 | 0 | [2,810](../results/ranks/remaining49.csv) |
| 50 | 5,241 | 5 | 0 | [5,850](../results/ranks/remaining50.csv) |
| Total | 9,598 | **10** | **1** | **10,811** |

The ten [new decisions](../results/ranks/decisions.csv) comprise two rank-four, two rank-five, three rank-six, two rank-seven and one rank-eight term. A 30,000-visit pilot already found these ten. Of the other inputs, 1,141 completed every negative test through rank 18 and 8,447 hit a resource bound. The two counts describe the search, not the distribution of true divergence. The [44-bit mystery](inside-44.md) separately fails through rank five and exhausts the visit allowance at six. Its full-normalization question remains open.

The extra discovery panel consists of 424 distinct programs without a previous type proof and with at least one question whose reference did not say diverge. Ten received strong proofs, covering ten known halting answers and one originally unknown full question. That last one already has a `bounds` proof in the later swarm ledger and is excluded from the ten new frontier decisions.

## Reproduce

    python3 rank_types.py 010001011010011000000101111010110000001100110110
    python3 -m unittest test_rank_types test_intersections
    python3 rank_replay.py
    python3 rank_bench.py -j 5 --out /tmp/finite-rank
    python3 rank_replay.py --out /tmp/finite-rank --write
    python3 audit_lookup50.py --ranks

The fast replay checks [saved proofs](../results/ranks/proofs.json.gz), redoes the lower-rank attempts for programs with upper bounds, and verifies the derived lists and two infinite paths. The complete rerun additionally tests the unanswered programs. The [lookup](142-lookup50.md) reports `intersection_rank` when both bounds match. For example, try `python3 lookup.py --through50 010001011010011000000101111010110000001100110110`.
