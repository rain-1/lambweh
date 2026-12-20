# The binomial tree never ends

*Lambweh note 107 · Case 22 in the [original 45-bit panel](../results/grammars/remaining45.csv)*

**Theorem.** The closed program

```text
010001101000010110000001111000011110011101010
```

halts at weak head after 24 call-by-name β-contractions. Under the lambda it exposes a variable with 261 arguments after 2,564 cumulative contractions. It has **no full β-normal form**. Every one of those 261 arguments also lacks a full normal form.

The first two counts and the equivalences between the children are from [note 104](104-all-children.md). The new result is an infinite family of paths through variable heads. For every $n$ we can make $n$ successive 256-way choices from [note 105](105-return-fan.md). The polynomial enumerating the selected positions by depth is

$$z^{3n}(1+z)^{8n}.$$

In particular there are $\binom{8n}{4n}$ selected positions at depth $7n$. Always taking the shortest choice gives a single infinite path consisting entirely of fourth children.

The earlier experiment verified more than $10^{109}$ rounds. Any finite number still left open the possibility of a last round. The obstacle was that the expressions at the most useful checkpoints kept growing. **The part that repeats is a promise about what happens when we hand a term some arguments.** A chain of such terms gets longer forever. We can prove exactly how that chain treats the stack without knowing its length.

[Checker](../fan_induction.py) · [Discovery](../discover_fan.py) · [577-node diagram](../results/fans/fan.json) · [Exact recurrence](../results/fans/clock.json)

## The machine whose infinite run suffices

Use ordinary β-reduction without η. Write applications left associatively. The source is $D F$ with the literal abbreviations

$$
D=\lambda x.xx,\qquad F=\lambda x.x(Hx)x,\qquad
Hx=\lambda y z.x(B y z),\qquad B y z=\lambda a.y(z a).
$$

After $D F\to F F$ use a stack, nearest argument first. An application pushes its operand. At a primitive the head instructions are

$$
F a\to a(Ha)a,\qquad H a b c\to a(B b c),\qquad
B a b c\to a(b c).
$$

$H$ and $B$ are notation for building the displayed abstractions. Stack instructions are not a β-step count. Open the source's one leading binder with a rigid $X$. No later instruction of this machine may open a binder or draw from an unspecified tail.

Here is the fourth instruction. On reaching $X$, require at least four arguments and check that the fourth is

$$
W=H U (U P Q) R,\qquad U=B(H C)(C(F(X J))),\qquad
C=B(H(H F))(H F).
$$

Continue with head $P$ and an empty known stack. Count one **round**. The rule is partial. An underflow or a failed match gives no conclusion.

Why is this legitimate? In $W$, choose any subsequence of $(7,6,5,4)$ followed by 3, then do it again, numbering children from zero. The [finite path lemma](105-return-fan.md) gives $P$ with two additional arguments in every case. The checker repeats that lemma with four opaque holes. Every choice descends through permanent variable heads. The paths are prefix-free and mutually disjoint. The third compulsory edge in a round is child 3 selecting $W$ itself.

We always allow an **unknown suffix** after a known stack. The actual extra arguments after a round belong there. If a sequence can run from the known stack without underflow, every one of those continuations can follow the same sequence. Before the next round all pushed or consumed operands are in the known portion. At the round the old suffix is behind the first four arguments and has no influence on the selection. This proves the simulation by induction on any finite prefix. It avoids assuming in advance that the newly chosen $P$ will be safe to run alone.

An infinite run with infinitely many rounds therefore suffices. A finite normal form would have to contain all these variable-head descents, by standardization or uniqueness of the normal form at each variable head. Its height would exceed every integer. This establishes full divergence. Note 104 then settles each child and the closed factor $L$.

## Prove an action on arbitrary arguments

A **stack summary** for $V$ is computed by giving it $k$ distinct opaque atoms $a_1,\ldots,a_k$. Run until an atom becomes the control term. Require it to be $a_1$. Record the arguments waiting for it as templates in the atoms, and count the rounds $c$.

* If $c=0$, record the entire stack. For any substitution the result is $a_1$ with these arguments followed by the caller's original tail.
* If $c>0$, record only a known prefix, here at most seven arguments. The rest is unknown. The caller's tail was left behind at the first fourth-child selection.

For example, $B$ on $a,b,c$ hands control to $a$ with $b c$ on the stack, keeping the caller's tail. At the other extreme, node 241 in the diagram, applied to **one** opaque argument, hands control to that argument after exactly

$$22\,865\,388\,651\,700\,817\,568$$

rounds. The argument can be any expression, even one whose own evaluation diverges. We stop just before inspecting it.

**Substitution lemma.** The summary remains valid for arbitrary terms in place of its formal arguments and with an arbitrary suffix on the input. Every instruction before the stop tests a known constructor or a sufficient known stack length. The test for $W$ compares known syntax for the two copies of $U$. Substitution preserves a syntactic equality. No instruction tests inequality, and no hole is inspected as a head. The argument for the unknown suffix is the simulation above. A call to an earlier summary is sound by the same reasoning, substituting its arguments into its output templates. Building summaries in order therefore gives a finite proof of each one.

This makes a vast difference to proof search. A summary can be applied inside the proof of another summary even when **none** of the caller's actual operands were seen in the example that suggested the rule.

## The lemma that absorbs the growing chain

Call $Y$ a unary return if it has a one-argument summary with positive round count. Write $c(Y)$ for that count. For a nonempty list of unary returns define a one-hole context

$$
\mathcal P[v]=B Y_1(B Y_2(\cdots(B Y_m v)\cdots)).
$$

On one argument $a$, this context reaches $v$ with first argument $a$ and some further arguments after exactly $\sum_i c(Y_i)$ rounds.

Indeed $B Y_1 w\,a$ goes to $Y_1(w a)$. The unary return hands control to $w a$ with some stack. Pushing $a$ puts it in front of that stack. Repeat down the chain. For $w=v$ this is the desired result.

**Consequently, if $v$ itself is a unary return, $\mathcal P[v]$ has the same output guarantee as $v$**, with the chain cost added. The first round of $v$ loses the entire old suffix. The prefix of the output promised by $v$ is independent of every argument left by the chain.

This is why the construction can keep appending fresh $Y$'s. It would be unsound to claim $\mathcal P[v]=v$ as lambda terms. Even the timing of the handoff is different. The lemma gives just the observation needed for this proof.

## The finite induction diagram

Here are the exact instructions for reconstructing the invariant. The [diagram](../results/fans/fan.json) is a list of rows $[i,f,x,k]$. Node $i$ is the application of node $f$ to node $x$. Numbers $-1,-2,-3,0$ denote $F,H,B,X$. A positive $k$ requests a summary on $k$ arguments. Zero makes no request. No normal forms, stack outputs or successful judgments are supplied.

The induction state consists of eight terms with summary guarantees, a context $\mathcal P$ as above, and a control configuration $T\,(B a b)$ with an arbitrary trailing stack. The terms $a,b$ have specified syntax patterns. In the table, the right column of node numbers is a **recipe** over the current state.

| Parameter | Arguments | Initial node | Next recipe |
|---|---:|---:|---:|
| 1 | 4 | 245 | 412 |
| 2 | 2 | 370 | 537 |
| 3 | 3 | 382 | 549 |
| 4 | 2 | 386 | 553 |
| 5 | 2 | 406 | 573 |
| 6 | 1 | 407 | 575 |
| $T$ | 1 | 409 | 577 |
| $Y$ | 1 | 387 | 554 |

All eight summaries cross at least one round. Initially $\mathcal P[v]=B Y v$. The next context is $\mathcal P'[v]=\mathcal P[B Y' v]$. One can see the induction directly in the last few rows. Writing $N_i$ for node $i$, we have

$$
\begin{aligned}
N_{407}&=\mathcal P[N_{406}], &T&=N_{74}(N_{235} N_{407}),\\
N_{574}&=B Y' N_{573}, &N_{575}&=\mathcal P[N_{574}],\\
T'&=N_{74}(N_{235} N_{575}).
\end{aligned}
$$

The middle row adds one link. Node 574 gets its own positive unary summary before the chain lemma is used at 575.

### Base

Build the requested summaries for the subgraph of 409, in order. Run $F F$ to node 241, checking the one binder opening and that the nearest operand is $H N_{241}$. We can ignore the remaining stack because the next calculation uses only this one operand. Run to node 409, stopping before its summary is invoked. Check that the first argument is $B a b$. Exactly

```text
1235012095547939817433385084742816
```

rounds have occurred. Replace occurrences of the eight initial terms in the summaries and $a,b$ by parameter names. Replace an application of node 388, which is $B Y$, by the context constructor $\mathcal P[\,]$. This is an exact description at the base.

### Step and invariant search

1. Reuse fixed summaries whose inputs and outputs are unchanged by this replacement. Add the eight assumed summaries. Build the new recipes in order, deriving their summaries from scratch over these symbols. An application of the old prefix to the new unary return uses the chain lemma. The code treats the context as a separate constructor. It can never project its argument as if it were the right child of an ordinary application.
2. Run $T$ with the single operand $B a b$ until reaching $T'$. Check a positive number of rounds and a first operand $B a' b'$. The calculation uses 6,152 instructions including summary calls. Stop before invoking $T'$.
3. Express the new output guarantees in the new names. Replace each exact next recipe by its new parameter. Turn $\mathcal P[B Y' x]$ into $\mathcal P'[x]$. Forget any remaining old parameter or untranslatable context, replacing it by an independent wildcard.
4. Keep common syntax between the current guarantees and these outputs. Where they disagree, allow an arbitrary term. A wildcard can be carried, copied, or forgotten. It cannot justify a head instruction, a sharing equality or a summary match. If two patterns disagree on whether a node is a context, forget the whole node.

The seven-operand limit and a budget of 200,000 pairs during common-syntax comparison are search heuristics. Earlier forgetting is safe and may make a proof fail. The first pass weakens eight patterns, the second weakens one, and the third changes none. A separate structural inclusion check then verifies that the final patterns cover **both** the original base and the output of the final step. The numerical costs are tracked separately and need not repeat.

This is ordinary induction. From a reachable state satisfying the invariant we have constructed another such state after a positive finite number of rounds. No hypothesis about the future behavior of $T'$ was needed to reach it. This proves infinitely many rounds.

## How the prover found the diagram

[The discovery script](../discover_fan.py) needs just the first 350 rows of the earlier finite plan. It looks among directly computed rounds for the fewest $F$ calls, finding 263. After the leading $B$ instructions it sees $H$ with a first argument whose graph has 241 applications.

The script processes the graph in child-first order. Starting at the first application to the rigid spine, it probes for the minimum positive arity that exposes a head and tries to derive a summary. It feeds the root its own $H$-image. The second returned operand contains a unique new term with the same outer operator as the root. Repeating gives graphs of 241, 409 and 577 applications and a further graph for comparison.

For successive graphs, look at edges from newly built nodes into the preceding graph. Remove the older fixed parts. The changing references identify the parameters. A partial application of $B$ supplies the growing context, and its operand supplies $Y$. The script writes the diagram only after the induction succeeds.

The search uses clues specific to this family, including the choice of operand and the kind of chain. The summary calculus, chain lemma and invariant search are reusable. There is no claim of completeness or that an arbitrary case can be solved with the same diagram.

## Reproduction and scope

```sh
python3 fan_induction.py
python3 discover_fan.py
python3 -m unittest test_fan_induction test_return_fan test_lookup
python3 lookup.py 010001101000010110000001111000011110011101010
```

The first command checks the proof from the bits and the diagram without the earlier search. It also checks [the exact timing theorem](108-fan-clock.md). The second independently regenerates the diagram from the earlier search and compares it with the saved one. Add `--write` to replace the diagram after successful proof search. No search timeout constitutes a verdict.

The proof is computer-assisted, with a Python checker and the arguments here. It has not been formalized in a proof assistant. Computations ran on the backup host after goblin timed out. The [new frontier](../results/fans/remaining45.csv) has 32 unresolved inputs at 45 bits. Earlier ledgers remain intact.
