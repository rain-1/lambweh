# Growing a recursive grammar from a computation

The [previous frontier](92-learn-results.md) gave 197 distinct questions, 50 at weak head and 147 for full β-normalization. The 44-bit case is also present under a binder at 46 bits. We kept each pair of goal and convention once, then checked the results against all original sources.

**Twelve programs gained full verdicts.** Three normalize. Five diverge at weak head. Four reach lambdas with no full normal form. The 44-bit case remains open.

| Source size | Previous full questions | Newly normalize | Newly lack normal forms | Remaining full | Open heads among those rows |
|---|---:|---:|---:|---:|---:|
| 45 | 42 | 0 | 3 | [39](../results/grammars/remaining45.csv) | 15 |
| 46 | 105 | 3 | 6 | [96](../results/grammars/remaining46.csv) | 30 |

[The six-state grammar](94-word-grammar.md) handles two 45-bit programs. [The application grammar](95-application-grammar.md) handles three 46-bit programs. Each argument covers infinitely many terms. Here is how the remaining seven sources were generalized.

## A grammar of intermediate expressions

Consider the closed program `010001100001011101011000011000000111100111010`. We want a genuine weak-head divergence proof. Take three head contractions, each followed by a bottom-up pass of β-reduction. The resulting term admits a depth-zero flow proof. It also admits **46 simultaneous choices of recursive expansion**.

Number its syntax in preorder from zero. Give occurrence i a nonterminal Qᵢ with the ordinary production for that occurrence, referencing the nonterminals of its children. We can add Qᵢ → Qⱼ when j is a strict ancestor and every node on the path from j down to, but excluding, i is an application. This ensures that both expressions are in the same binder scope. The original syntax remains a production.

Each such choice adds a nonempty one-hole application context. Repeating it arbitrarily often and eventually using only original productions gives infinitely many different finite terms. Different occurrences of a nonterminal may make independent choices. No infinite tree is required.

[The search](../trace_grammar.py) first finds a residual whose ordinary flow analysis proves the desired negative result. It tries eligible jumps in preorder, keeping each one if the enlarged grammar still passes the checker. A site may get at most one jump. A failed trial leaves previous choices in place. There is no maximality claim.

**Claim.** Every finite expansion of the residual grammar lacks the queried result. In weak-head mode this means no lambda is reachable by call-by-name head reduction. In full mode this means no β-normal form exists. The original input also lacks that result.

**Proof.** Use the flow inclusions of [note 93](93-power-flow.md). At every active environment and history for i, require the site for j at the same environment and history to be active, with all of its possible values included at i. Retain the ordinary obligations for i. A finite derivation starting with a jump therefore transfers its possible value back to i. Induct on the successful concrete evaluation, breaking ties by the number of initial jumps in the finite expansion. At an ordinary node the existing variable, lambda and call obligations implement the induction. In particular every operand's results flow into its chosen address even when the operand took a jump.

For full normalization the [extended checker](../nf_flow.py) also tracks normalizable neutral results and demands for normal forms. A neutral alternative is recorded only after the required arguments can normalize. At a demanded site a possible lambda is quoted by demanding its body on a fresh variable. Each of these checks runs over **all** values included at i, including those from j. Thus a successful finite readback of an expansion would force the normality fact at i. There is no need to identify the body of the target with the body of the original production. A returned closure carries its own lambda occurrence and environment. At the root the required success fact is absent. This proves the claim about expansions.

Taking no jumps recovers the residual. Confluence makes every β-reduct of a normalizing term normalizable. Similarly a β-reduct of a term with a weak-head lambda has a common reduct with that lambda, hence also weak-head normalizes by standardization. In full mode we can additionally enter a returned lambda with a fresh variable or choose any argument of a rigid head, since normalizing the parent requires that subproblem. Identifying fresh rigid names with each other preserves these reduction and normality tests, since it creates no redex. The negative result consequently transfers back along the recorded prefix. ∎

## What produced the new results?

The search visited up to twelve prefix steps per simplification policy, with whole-tree passes, no simplification, or size-nonincreasing simplification. It tried ordinary allocation at histories zero through three and capture-based allocation at histories one and two. Initial flow gets 20,000 work units. The first 96 candidate pairs are considered for generalization, with 60,000 work units per trial. Replay reconstructs the residual, checks all paths for scope safety, then verifies the supplied set of jumps jointly.

Here are the seven full certificates. The five rows marked head also have a separate checked proof of weak-head divergence. Sites count active evaluation sites in the full checker, first with no jumps, then with the grammar. The second count includes all mutually compatible jumps.

| Input | Also head | Prefix steps | Pass | Jumps | Sites before | Sites after |
|---|:---:|---:|---|---:|---:|---:|
| `010001100001011101011000011000000111100111010` | yes | 3 | whole | 46 | 131 | 131 |
| `0100010110011010100001100000011110011100111010` | yes | 2 | whole | 32 | 209 | 209 |
| `0100011001011010100001100000011100111100111010` | yes | 6 | shrinking | 54 | 1,235 | 2,385 |
| `0100011010000100010110100011000000111100111010` |  | 10 | shrinking | 51 | 143 | 143 |
| `0100011010000100011010011000000001111100111010` | yes | 2 | whole | 47 | 127 | 127 |
| `0100011010000101011000000001111100111101101010` | yes | 2 | whole | 33 | 158 | 158 |
| `0100011010000110011000000001011111001111011010` |  | 2 | whole | 40 | 206 | 217 |

**All seven also passed with zero jumps at the same prefix and allocation.** These single-program wins come from exploring different residuals and policies. The grammar extends each successful proof to a language, sometimes with no extra active sites. The language is one of residual expressions. In particular, we have no general inverse transformation generating corresponding small source programs. The five shared results from notes 94–95 are the direct evidence for one argument covering multiple original holdouts.

## Reproduction

```sh
python3 grammar_frontier.py
python3 -m unittest test_grammars
# Regenerate the search panel and refresh its published derivatives
python3 grammar_frontier.py --run --write -j 4
```

[Raw searches](../results/grammars/search.jsonl) · [17 source proofs](../results/grammars/proofs.json) · [Lookup](../lookup.py). The runner tries application, word and residual grammars in order where applicable. Exhaustion is unknown. The results are Python certificate checks with mathematical soundness arguments in these notes.
