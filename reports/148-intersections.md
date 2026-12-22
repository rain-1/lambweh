# Can intersection types find new halters?

*Lambweh note 148 · [Search](../intersections.py) · [Checker](../intersection_check.py) · [Proof archive](../results/intersections/proofs.json.gz) · [Two mathematical examples](149-return.md)*

**Yes.** A 49-bit holdout has a normal form containing $y\,y$. No amount of β reduction can get it into the simply typed calculus, yet 63 shared proof nodes certify termination under **every** β strategy. A 47-bit program whose lazy behavior was also open gives a new iterator on Church numerals. [Note 149](149-return.md) works out both answers.

## Three different questions

We work with closed BLC terms and pure β reduction. Weak head evaluation stops at the first exposed lambda. Full normalization asks if a β-normal form exists, equivalently whether leftmost-outermost reduction terminates. Strong normalization asks if there is any infinite β-reduction path, even one that insists on evaluating a discarded argument. A strong proof rules out all such paths. A full proof also gives a weak-head halt on these closed inputs.

Let $D=\lambda x.x x$ and $\Omega=D D$. Then $D$ is already normal, $\lambda x.\Omega$ stops at weak head only, and $(\lambda x.I)\Omega$ has a normal form but admits an infinite reduction inside its argument. Typing just the reduct $I$ would lose this distinction.

## The rules the checker trusts

Use one atom $o$. A strict type is $o$ or $S\to B$ where $S$ is a finite **set** of strict types, read as their intersection, and $B$ is a strict type. There is no recursive type equation, subtyping or implicit conversion. The empty intersection is top. Call a type clean if no empty intersection occurs anywhere inside it.

* A variable may use any one of the types in its context entry.
* A body of type $B$ under $x:S$ gives $\lambda x.M$ type $S\to B$. Unused assumptions are allowed.
* Given $P:S\to B$, derive $P Q:B$ by providing a derivation of **the same syntax** $Q$ for each type in $S$. An empty $S$ requires zero argument proofs.

At the root require a clean type and no free assumptions. Return `strong` if every type used in the proof is clean. Otherwise return `full`. The checker recomputes all free demands bottom up against the original parsed syntax. Under a binder it checks the demands on index zero and lowers all the other indices. A proof node can be shared, so the cache key includes both syntax and proof index.

For example, take $S=\{o,\{o\}\to o\}$. In $D$ one occurrence uses the arrow and one uses its argument type. Thus $D:S\to o$. An arbitrary number of further uses of either type still costs just one slot in the domain. This is the idempotent choice.

### Why these verdicts follow

For full normalization interpret $o$ as the set of open or closed terms having a β-normal form. Interpret each arrow by the set of terms taking every member of the intersection of its domain interpretations to a member of its result interpretation. The empty intersection includes every term. All interpretations are closed under β conversion, by confluence for the atom and induction for arrows.

For each clean type the interpretation contains every variable-headed spine with normalizable arguments and is contained in the normalizable terms. Prove these two facts together by induction. At an arrow, an admissible argument normalizes by any one of the nonempty domain's components, so adding it to a variable spine preserves the first property by induction at the result. For the other direction apply the function to a fresh variable, which belongs to every domain component. The application normalizes by induction. If $T x$ normalizes with $x$ fresh then so does $T$. In a normalizing path either the outside application survives, or $T$ first reduces to a lambda and the rest normalizes its body with the bound name replaced by a fresh variable.

The substitution lemma follows by induction on the three rules. Replace free names by terms in all their assumed interpretations. Abstraction uses closure under expansion of the outer redex, and application supplies exactly the required domain premises. A closed clean conclusion therefore suffices even if a discarded subterm has no proof. A dirty conclusion would be unsafe. For example $\lambda x.x\,\Omega$ can type its $x$ with an empty domain.

For strong normalization prohibit top throughout and instead interpret $o$ as the strongly normalizing terms. The two simultaneous properties still hold with “strongly normalizing” throughout. If $T x$ is strongly normalizing then every path inside $T$ is finite. We also need head expansion with a strongly normalizing argument $U$. If $P[U/x]\,\vec V$ belongs to an interpretation, so does $(\lambda x.P)U\,\vec V$. At the atom, an infinite path avoiding the head contraction would have to live in $P$, $U$ or an operand. An infinite path inside $P$ survives substitution, and the operands are subterms of the contractum. If the head is eventually contracted, the result is reachable from the original contractum by replaying the internal reductions, including the reductions in each surviving copy of $U$. At an arrow append an arbitrary admissible operand and use induction at the result type. This proves the expansion property. Every domain now guarantees a strongly normalizing argument, so the same substitution induction proves the strong verdict.

## How to find a proof before seeing the normal form

The five searches use a common operation. Given a proof of $P[Q/x]$, walk the syntax of $P$ and the proof together. At each occurrence of $x$ extract the derivation for the inserted $Q$ and replace it by a variable proof at its result type. Remember one extracted proof per distinct type. This gives the intersection for $x$ and all the premises to type $(\lambda x.P)Q$. Under nested binders the index of $x$ increases. A proof of an application may visit its operand many times or skip it entirely. Collect **typed occurrences**, including visits at different types to one syntax position. With multiple identical demands, retaining one witness can only remove assumptions. De Bruijn shifts are implicit because variable proof nodes contain a type and the checker reads the index from the source.

If there are no visits, either supply a separate proof for the discarded argument or allow an empty domain. When lifting underneath previously typed binders we only add such an independent proof for a closed argument, to avoid new demands on those binders. Every proposed result goes back to the checker.

* **strong** and **spine** try simple type inference locally. A binder inside the fragment has one type. Each occurrence free at its boundary gets a fresh variable. Unification includes the occurs check, and unconstrained variables become $o$. On failure, descend through a lambda and collect all demands at its boundary, type a variable-headed spine by typing its operands independently, or contract a head redex and then lift its proof back. The first strategy recursively proves discarded arguments. The second can skip them. It can still obtain a strong result.
* **parallel** takes bottom-up β passes until the whole residual is simply typable. A pass visits each original application once and may contract a newly exposed operator. Store each transformation and lift the proof back through the passes in reverse. This also produces a useful control for the harder search.
* **islands** freezes a locally typable subtree before descending into it. **split** instead processes the children first and only contracts an exposed redex if the resulting application fails the local type test. This small change can preserve an iterator that ordinary parallel reduction would expand. For the 47-bit example, the first seven ordinary passes reach 625 syntax nodes and the next pass exceeds the cap. The selective path reaches a simply typed term of 529 nodes in ten passes.

The bounds include 30,000 interned proof nodes per attempt, a 5,000-node check on individual contracta and complete parallel passes, at most 14 passes tested after the initial term, and a spine cutoff at 80 head contractions. The benchmark gives each method a one-second safety timeout per source. Failure, timeout and recursion limits are inconclusive. The search does not enumerate every possible type.

## Results

### Current open lists

We tried the original sources of all 9,793 open full questions in [note 143](143-swarm.md). The 1,223 other entries there already have full divergence verdicts and only need a weak-head decision. Our positive full prover cannot help them. Each success below removes a program from the comparable sweep. Any missing weak-head answer follows immediately.

| Bits | Full open before | Old simple search | All strategies | Of these strong | Also settle head | Programs still open in either mode |
|---:|---:|---:|---:|---:|---:|---:|
| [45](../results/intersections/45.csv) | 25 | 2 | 2 | 2 | 0 | [36](../results/intersections/remaining45.csv) |
| [46](../results/intersections/46.csv) | 102 | 1 | 1 | 1 | 0 | [122](../results/intersections/remaining46.csv) |
| [47](../results/intersections/47.csv) | 598 | 17 | 21 | 20 | 1 | [665](../results/intersections/remaining47.csv) |
| [48](../results/intersections/48.csv) | 1,236 | 23 | 26 | 26 | 0 | [1,329](../results/intersections/remaining48.csv) |
| [49](../results/intersections/49.csv) | 2,511 | 52 | 65 | 64 | 2 | [2,814](../results/intersections/remaining49.csv) |
| [50](../results/intersections/50.csv) | 5,321 | 60 | 80 | 75 | 8 | [5,855](../results/intersections/remaining50.csv) |
| Total | 9,793 | 155 | **195** | **188** | **11** | **10,821** |

The [195 decisions](../results/intersections/decisions.csv) leave 9,598 full questions and 4,859 head questions, with overlap. Seven derivations establish existence only. [A follow-up](150-paths.md) settles five of their strong-normalization questions by postponing erasures and looking inside discarded arguments. The separate intensive lists at 45 and 46 bits do not shrink. We also tried the [44-bit mystery](inside-44.md) without success.

**Which improvement earned the wins?** The [old simple-type strategy](32-beta-types.md) uses up to six passes and 1,000 nodes. All 155 of its successes are recovered. Enlarging those bounds to 14 passes and 5,000 nodes already gives 191, the exact success set of `parallel` here. So 36 of the extra 40 successes can be explained by that change alone. The extra three from `split` are the 47-bit return map, a 49-bit copy under an unused lambda and a 50-bit variant. The final program, the 49-bit tower from note 149, falls to both spine policies. Its impossibility result is independent of *any* search budget for simply typed β reducts.

Individually `islands` succeeds 168 times, `split` 144, `spine` 82 and `strong` 81. These overlap heavily. The selected frontier proofs have maximum domains ranging from 3 to 137 types and up to 4,808 shared nodes. The distinctive payoff even on overlapping wins is the stronger conclusion about the original program. A simply typed reduct by itself cannot certify this.

### Frozen discovery panel

The [new matrix](../results/intersections/matrix.csv) preserves the IDs and reference answers from [note 147](147-coverage.md). Evaluate once per source, then score both questions when present. Even on a head question these methods seek a full normal form, so they cannot cover terms with a terminating head but a divergent body.

| Reference | Questions | Answered | With a strong proof |
|---|---:|---:|---:|
| Known full halts | 355 | 260 | 243 |
| Known head halts | 349 | 224 | 213 |
| Known divergences | 1,104 | 0 | 0 |
| Originally unknown | 286 | 3 | 3 |

This recovers **484 of 704 known halting answers**, including 23 questions on 21 inputs missed by all nine frozen methods. The simple baseline recovers 207 of the known answers and two of the three proposals. Only two panel questions pass simple inference on the original source. Three new full proposals also appear in the frontier table above, so we count them once. Across both panels the archive contains 466 distinct programs, 442 with strong proofs. There are no conflicts with the frozen reference. These are curated challenges and the larger follow-up used a longer timeout after a 60 ms pilot missed some large derivations. The comparison measures coverage, with no claim about equal CPU budgets or the frequency of typability among all BLC terms.

## What the proof sizes mean

We intern identical arrows and proof nodes. The archive stores, per BLC string, an arrow table, a proof table and a root index. Type zero is $o$. Arrow number $i$ (one-based) stores a sorted domain and a result referencing strictly earlier types. Proof indices start at zero. Each row gives a tag (0 variable, 1 abstraction, 2 application), a result type and references to earlier premises. An application lists its operator first and then one premise per domain member in order. Among successes the benchmark prefers strong proofs and then fewer shared nodes. The width is the largest domain in the selected derivation. Neither statistic is a proved minimum. The `steps` column counts search contractions for the spine strategies and passes for the others. Neither counts the original program's normal-order work.

For a principled search hierarchy, [Kfoury and Wells](https://www.sciencedirect.com/science/article/pii/S0304397503005772) give a system with expansion variables, principal typings and decidable inference at each finite rank. Rank there is a property of the type structure. Our width column counts simultaneous demands, a different measurement. For exact evaluation lengths, [Accattoli, Graham-Lengrand and Kesner](https://arxiv.org/abs/1807.02358) use non-idempotent intersections with counters for evaluation and output. Our idempotent derivations intentionally forget multiplicity. A small certificate can therefore coexist with an enormous output. The immediate next comparison would be to bound rank independently of width and measure which examples require each resource.

## Reproduce

From the repository root, replay the archive without performing any proof search. Then optionally run a fresh search in a separate directory and derive its CSVs. The checker verifies the retained proofs. Repeating the benchmark is needed to verify the individual search columns and timings.

    python3 -m unittest test_intersections
    python3 intersection_replay.py
    python3 intersection_bench.py -j 5 --out /tmp/itypes
    python3 intersection_replay.py --out /tmp/itypes --write
    python3 intersections.py 0100010110001010000001010111000000111001110101010 --proof

With the [optional through-50 index](142-lookup50.md), the new decisions are read on startup. The `strong_normalization` field includes [the later witnesses](150-paths.md) for both outcomes on this frontier. Absence of the field carries no negative information.

    python3 lookup.py --through50 01000101100001100001100110110100000011100111010
    python3 audit_lookup50.py --intersections
