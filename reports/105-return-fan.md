# A binomial tree inside 45 bits

*Lambweh note 105 · Case 22, after [the 261 equivalences](104-all-children.md)*

Consider the closed program `010001101000010110000001111000011110011101010`. It returns a lambda in 24 steps. **Full normalization remains open.** Here is what can already be proved about the beginning of its tree of variable heads, without assuming the rest is finite.

* There is a finite collection of disjoint paths that split 256 ways at each of $n$ successive rounds. The checked $n$ is greater than $3\cdot10^{109}$.
* Counting a descent from a variable head to one argument as one edge, the polynomial enumerating the selected paths by length is $z^{3n}(1+z)^{8n}$. Thus even at a single depth $7n$ there are $\binom{8n}{4n}$ selected positions.
* If the input has a full normal form, its BLC bit size and the number of unshared leftmost-outermost β-contractions to obtain it are both **greater than $2^{10^{110}}$**. Even with identical subtrees shared, its height in variable heads is at least $11n+1$.

The distinction between deep and wide is useful. A very long branch proves large height. Several branches that rejoin in a computation with sharing can force a much larger tree when expanded.

## Find a place where the paths meet

Use ordinary left-associative application. These are syntax abbreviations. Only the displayed lambdas count.

```text
D    = λx.x x
F    = λx.x (H x) x
H x  = λy z.x (B y z)
B y z = λa.y (z a)
```

Expose a variable head through any leading lambdas. The [search](../return_fan.py) looks through its arguments for a shared subexpression of the form $h\,U\,(U\,P\,Q)\,R$. It collects the occurrences of $U$ by graph identity. Inside $U$ it replaces operands applied directly to rigid variables by holes. It also makes $P,Q,R$ independent holes. It then asks whether **two or more disjoint paths** through this symbolic term lead to $P$ with a list of operands. The first success is the fourth argument of the source head.

Here is the pattern found. $x$ is rigid. $J,P,Q,R$ are arbitrary.

$$
\begin{aligned}
C &= B(H(H F))(H F),\\
U &= B(H C)(C(F(x J))),\\
W &= H U (U P Q) R.
\end{aligned}
$$

The result is a family theorem. **For every substitution in the four holes**, the variable-head tree of $W$ has 256 disjoint positions at which the suspended expressions have the form $P\,a\,b$. The trailing arguments can vary.

### A finite proof with an eight-bit description of each path

Number children from **zero**, left to right. Choose a subsequence of $(7,6,5,4)$ in that order, then take child 3. Do this twice, with independent choices. Each path is valid and ends with $P$ applied to two arguments. For example, the shortest path is $(3,3)$ and the longest is $(7,6,5,4,3,7,6,5,4,3)$. The intermediate heads on the long path have arities $8,7,6,5,4$ twice.

This is a computer-assisted finite lemma. Here is the full verification procedure. Treat holes as new distinguished atoms, distinct from all rigid variables. Starting with $W$, process a pending expression as follows.

1. If its application spine starts at $P$, record the current path and number of operands. Stop that branch before contracting anything.
2. Otherwise expose a variable head. The three instructions on a pending stack are $F\,a\to a(H a)a$, $H\,a\,b\,c\to a(B b c)$ and $B\,a\,b\,c\to a(b c)$. Supply fresh rigid variables when opening unapplied binders. Never recurse below a hole head.
3. For an ordinary rigid head, recurse independently into its suspended arguments. Compare the resulting set of pairs with all $16^2$ choices above, each with operand count two.

No selected path goes through a hole head. Substituting for holes therefore preserves every step used before a recorded stop. Any two different choices first disagree on which child of the same rigid variable to take. No choice is a proper prefix of another. This proves disjointness. There are two required edges and eight optional edges in $W$, giving $z^2(1+z)^8$. The extra edge selecting $W$ from the wide head gives $z^3(1+z)^8$ per round.

[The independent test](../test_return_fan.py) also runs all 256 paths on the original de Bruijn machine. At the end of each it observes the next wide variable head with 261 arguments after 2,536 more contractions. Agreement on that observation alone would be insufficient to continue the proof.

## Why the trailing operands can be forgotten

Call the initial expression $P_0=F F$. In one round we expose $P_i$, find an instance of $W$ at child 3, and name its target $P_{i+1}$. The first exposure is allowed to pass under the program's outer lambda. Every later exposure in this sequence is checked **without opening a binder**.

Consequently $P_i\,a\,b$ at a later return follows exactly the head computation of $P_i$ and appends $a,b$ after its existing arguments. In particular its fourth child is independent of them. The 256 positions therefore require only **one** proof of the next round. This is the reason we can discard the two pending operands in the calculation. Dropping them at a lambda head would be unsound.

The first few records illustrate what varies.

| Round, starting at 0 | Arity before the two extra operands | β-steps to the variable |
|---:|---:|---:|
| 0 | 261 | 2,564 including $D F$ |
| 1 | 259 | 2,536 |
| 2 | 261 | 2,529 |
| 3 | 259 | 2,536 |
| 4 | 263 | 2,525 |
| 8 | 267 | 2,524 |

## How to verify a 110-digit number of rounds

The [plan](../results/branches/returns45.json) records exactly

```text
36546373278852755619239807120554827760667918228497600876375703704273620676443949815276409429947187297416103056
```

rounds. It has 1,850 rows of instructions. A −1 means perform one round directly. A nonnegative integer means instantiate a previously proven row, counted from zero. Including the first round, just 573 single rounds are executed directly. The plan contains no unverified output graphs.

**Generalizing a row.** During each row, mark every application node inspected in the source, including those inspected by matching the symbolic pattern or any invoked row. Starting from the input root, retain the two edges of each marked node. Each uninspected application is an opaque slot. Keep primitive symbols literal. Repeated references to a node must match the same node again. Represent the output by a straight-line list of new applications over these input slots and primitives.

This operation is sound by induction on the executed instructions. An exposure branches on the current constructor and stack length. A successful pattern test inspects just its recorded constructors, primitive symbols and sharing equalities. Matching the retained input graph preserves each such observation. Uninspected operands pass through without examination. The next expression is therefore the instantiated output graph. The induction extends to a call of a previously checked row since that call marks its own required input nodes in the caller. Replay rejects a failed match or a forward reference. There is no assumption that an approximation to an input determines the result.

**Discovering a row.** Try earlier rules in reverse order. With no match, execute one round. Otherwise combine the first match with another match or a direct round. Try extending with up to 50 additional matches while the number of pattern slots does not increase. This last heuristic chooses proof lengths only. Replay follows the saved choices and checks each match without trusting the heuristic. This adapts the method of [note 61](61-ternary-clock.md) to variable-length sequences of branching proofs.

## Consequences and limits

Iterating the path lemma multiplies the generating polynomials. There are $256^n$ disjoint residuals, each contributing at least one variable if the answer exists. On the longest path there are $11n$ edges before the residual. Distinct ancestors on this path must be distinct finite subtrees.

Every selected round includes actual contractions inside $W$. At round $n-1$ these contractions are in at least $256^{n-1}$ disjoint subproblems. Ordinary normal order evaluates them independently if it finishes. Since $8(n-1)>10^{110}$ this gives the stated runtime bound. The `wide_beta` field in the plan sums only the wide-head contractions on a single line of descent. It excludes the intervening descents through $W$ and all multiplicities.

**Which variable occurs so often?** All the selected wide heads are the original outer variable $y$. The initial computation opens one binder. Each target is extracted from the fourth argument *before* opening any of its local binders, and the next wide exposure opens none. The two trailing operands, which could contain local variables, remain untouched. Induction therefore keeps every target independent of all later binders. In particular a finite normal form has at least $256^{n-1}$ occurrences of this single $y$ just from the last set of wide heads. By the square identity in [note 104](104-all-children.md), the parameter of $L$ must occur at least $16^{n-1}$ times in its normal form. Taking that number minus one would miss the required square by one.

The plan is finite. We have no proof that every future target exposes a variable without consuming either trailing operand or that the fourth child always matches. Even an eventual failure of this route would leave the other obligations open. No halt or divergence label is added to the lookup.

## Reproduction

```sh
python3 -m unittest test_return_fan
python3 rigid_factor.py
python3 return_fan.py
# Optional rediscovery, overwriting the plan and the child ledger
python3 return_fan.py --learn 1850
```

The first command checks the family, all 256 concrete routes and a short comparison of ordinary rounds with learned compositions. The third checks all 261 head profiles and replays the full saved plan. The experiments ran on the backup compute host. These are executable checks with the mathematical arguments above. They have not been formalized in a proof assistant.
