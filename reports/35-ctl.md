# A finite invariant for an unbounded stack

*Lambweh note 35 · 16 December 2026 · Weak head and full beta normalization*

John Tromp suggested trying the existing deciders against the exact [24 original 43-bit inputs](../results/full43-open.csv) left by Lambweh in [note 33](33-comparison.md). We ran both on goblin. This note describes a new implementation inspired by the bounded-stack and environment analysis in [mxdys’ BLC](https://github.com/ccz181078/BLC/blob/b26a89b1b366ae5050b554693e87277b6c5b3cc2/main.cpp), with an independently replayable finite witness.

## Experiment

Rows are one-based, excluding the header. We asked about **full** beta normalization. Every one of these 24 inputs halts at weak head.

| Procedure | No normal form | Rows added in this comparison |
|---|---:|---|
| [Felgenhauer and Tromp, BB.lhs](https://github.com/tromp/AIT/blob/c134cf1a737b4711ea515e2500d9bcac54ea5d3e/BB/BB.lhs) | 0 | none |
| mxdys’ C++ program | 9 | 1, 2, 7, 8, 11, 17, 21, 23, 24 |
| [Lambweh CTL](../ctl.py) alone | 18 | all nine above plus 3, 4, 5, 9, 10, 13, 14, 15, 16 |
| Two additional inductions | 2 | [12](37-pair-stack.md) and [22](36-packing.md) |

We parsed the original strings in single-input drivers. The Haskell call was `normalForm 42000000 x`. All 24 emitted TODO, including one on a higher-memory retry. Counting every `Nothing` as a proof would give a false result. For mxdys we recorded the minimality filter and bypassed it for individual decisions. It would skip the first five. We ran `decide`, CTL(2,2,5000000), the second halting check at 1000000 and CTL(2,1,5000000), stopping at the first decision. All nine successes came from the first CTL call. These figures compare particular runs on a selected set of hard cases.

The [ledger](../results/ctl43.csv) records weak-head steps, Limb's pinned verdict and the new method per input. The [four gaps in this run](../results/ctl43-open.txt) are rows 6, 18, 19 and 20. All four have [Limb certificates](../results/limb43-frontier.certs). Of the twenty answers here, seventeen overlap Limb. Exactly three extend the union in note 33, bringing the combined totals to **837,753,659 normalizing, 3,161,060 without a normal form, zero open**. This is an alternative completion of the pinned comparison. It inherits that census and its trust assumptions. It establishes no maximum normal-form size.

## A concrete machine

The active term is a syntax occurrence with an environment of suspended operands or rigid variables. A pending frame contains an operand, its environment and the mode of the enclosing application. The active mode is weak or full.

* At an application, save its operand and mode, then evaluate its operator weakly.
* At a weak lambda, return to the top frame. Extend the lambda environment by the saved operand and continue with the body in the saved mode. A weak lambda on an empty stack is success.
* At a full lambda, enter the body with a fresh rigid variable. Its outer lambda is part of the normal form.
* At a bound variable, follow the suspended operand in its captured environment. A variable passed as an operand may instead forward its existing binding at bind time. This shortcuts a variable lookup and also works for rigid bindings.
* At a rigid head the spine can no longer contract. Take the next saved operand in full mode, or succeed if none remains.

In full mode there can be pending sibling arguments of an earlier rigid head below the current spine. A full lambda cannot consume them. A weak lambda inside this computation can only be evaluating an operator with its own operand pending. This explains the mode bit. When a rigid head is found, every remaining argument of its spine is required, in order, before returning to any siblings. In weak mode at the closed root, no rigid variable is introduced.

Erasing closures by substitution gives ordinary call-by-name evaluation in weak mode. In full mode these transitions perform normal-order traversal, omitting only the construction of the answer. In particular, by the normal-order theorem the existence of a full beta-normal form implies a finite successful traversal. A full goal with one free index is wrapped in a lambda. For this question the two are equivalent.

## The finite certificate

**Claim.** For either mode, acceptance by [the invariant checker](../check_ctl.py) excludes a successful concrete run. In weak mode on a closed input this proves genuine weak-head divergence. In full mode it excludes a full normal form.

Number syntax occurrences in preorder. Keep the active closure separately and retain only the top k ≥ 1 pending frames. A binding records its operand site and its captured environment projected to d−1 further layers. Empty environments stay empty, deeper nonempty ones become a cut marker, and rigid variables share a tag. The marker is never itself dereferenced. On a read we restore a possible capturing environment.

The witness consists of an environment table and a set S of states. Two relations are implicit in S.

1. Every application in S forces a link from the stack after pushing and truncating to the stack before pushing. Many predecessors are possible. Every return must be correct for **every** predecessor.
2. Every ordinary beta binding at such a return forces a link from its projected binding to the actual abstract environment of the operand. A variable read must work for **every** linked environment. A forwarded binding retains its old links.

The checker reconstructs all links, verifies every successor is present, demands the initial state and rejects a return on an empty stack. The worklist in [the search](../ctl.py) computes the same obligations incrementally. In particular, learning a new predecessor reactivates earlier returns.

**Proof.** Follow a hypothetical finite success. Represent each concrete binding by the projected binding made when it was installed, and each concrete stack by the retained prefix of its frames. Initially the representation belongs to S. A push creates the very predecessor link needed when that frame is popped, since the stack underneath has been preserved. Every ordinary binding has a corresponding link to its captured abstract environment, created by that beta return. Forwarding inherits this fact from an earlier binding. A read can therefore follow the representation of its concrete operand. All other transitions are direct closure conditions. Induction over the successful run puts every represented state in S. Since k is positive, the empty final stack is represented by the empty stack, so the final return would have been rejected. This contradiction proves the claim.

Extra alternatives can introduce a spurious path to success. Search then returns unknown. A state, environment, time or work limit also gives unknown.

## A proof-size experiment

Row 13 is `0100011010000101100000000111100110011101010`, or (λx.x x) F with F x = x H x and H a b c = a (c (b c)). It halts in **seven** weak-head steps. A checked finite invariant excludes full normalization. Keep one pending frame and change only the binding representation.

| Binding strategy | Depth | States | Environments |
|---|---:|---:|---:|
| Ordinary suspension | 3 | 31,085 | 1,357 |
| Forward variables | 3 | 11,998 | 686 |
| Forward variables | 4 | 4,156 | 884 |

The third proof distinguishes more environments yet needs about a third as many states as the second. Extra distinctions can prevent many spurious returns. These are measured witness sizes in this calculus. They are upper bounds, with no claim of minimality.

## Replay

Run from the repository root with Python. The first command reads [the certificates](../results/ctl43.json.gz) and checks the ledger. The second rediscovers them in a new directory. The CTL checker never calls the worklist search. For the other two methods the program replays finite hypotheses of the mathematical inductions in notes 36 and 37.

    python3 ctl43.py
    python3 ctl43.py --discover fresh-ctl
    diff -u results/ctl43.csv fresh-ctl/ctl43.csv
    python3 -m unittest test_ctl

To reproduce the size experiment, run the following from the same directory.

    import check_ctl, ctl
    from blc import parse
    t = parse(open("results/joint43-open.txt").read().split()[1])
    for d, f in [(3, False), (3, True), (4, True)]:
        p = ctl.search(t, True, depth=d, forward=f)
        assert check_ctl.validate(t, True, p)
        print(d, f, len(p["states"]), len(p["envs"]))

For the separate census and external certificate checks see [note 33](33-comparison.md#short-replay). This replay assumes the pinned inventories and does not run the external tools.
