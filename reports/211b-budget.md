# An upper bound from a proof that discards the answer

*Lambweh note 211b · [Panel](211-runtime49.md) · [Certificate checks](../runtime49.py) · [Exact counts on a subset](210b-readback.md)*

**Claim.** All 48 distinct 49-bit inputs with positive direct Limb evidence in [this ledger](../results/runtime49/ledger.csv) have full β-normal forms of fewer than $H_{12}$ unshared BLC bits, where $H_0=1$ and $H_{j+1}=2^{H_j}$. This suffices for comparison with [Melo](206-benchmark49.md). Use β alone. A reduction to normal form gives the unique score by confluence.

The native Lean verifier checks existence of the normal forms. The size bound here is a separate mathematical argument about two very specific certificate formats at the linked revision of Limb. In particular this is **not** a bound in terms of arbitrary halting proof length.

## A budgeting observation

Use named terms and freshen bound names on copying. A replay instruction can call earlier instructions with new concrete data. Unroll those calls as a tree, keeping the data in registers. Two quantities suffice.

1. Bound the depth and branching of the calls. Number each reusable recipe by the point at which its dependencies are complete. A local block of at most $U$ instructions with at most $U$ calls to strictly earlier blocks, and at most $U$ blocks on a dependency chain, costs less than $(2U)^{U+3}$ primitive operations even with all sharing lost.
2. Count the largest single value, including any environment or template, in tree nodes. Starting at $x=U$, allow $x\mapsto x^4$ per primitive operation. This covers constructing a tuple of at most U old values, making an application or lambda, and a simultaneous capture-avoiding substitution of trees of size at most x in a tree of size at most x. Separate substitutions count separately. Fresh names cost one node.

We use $U=10^{24}$ for both formats. The number of operations is below $2^{10^{27}}<H_6$. The final tree has at most $U^{4^{H_6}}$ nodes. A closed tree with B nodes costs at most $B(B+2)$ bits since no de Bruijn index exceeds its depth. This gives less than $H_{12}$ even with room to spare. The issue is why earlier recipes suffice when the verifier has thrown away most of the data.

## Demand normalization

There are 39 distinct sources with a `BDem` proof. In [DemandNorm.lean][demand] the number supplied is fuel for `buildLoop`. A cache hit costs one task even if it stands for many concrete calls. We use $T<10^8$ tasks, checked on every line. The key distinction is between the **code** the verifier sees and the **payload** retained by an expanded run.

Keep the concrete argument or closure at every occurrence of a code. A lambda code keeps a body and concrete captured entries. The identity and constant codes denote exactly the corresponding abstractions, with a retained result for a constant. An `appH` code denotes $\lambda z.z\,a_1\ldots a_k$ with retained arguments independent of z. An atom carries an arbitrary already normal neutral, including the fresh variable used in opening a binder. An application code before evaluation carries the two children. Every representation denotes a term β-convertible to the occurrence it replaces.

Replay the completed head, full and representative computations parametrically on those payloads.

* Constructing a term with `make` selects environment entries, builds applications and captures only the free slots of each lambda. Replacing an entry by a representative uses the previously established conversion on **that** entry. Missing or unused entries contribute nothing. A lambda body, argument list and environment have length at most the source size since all bodies come from source subterms, possibly dropping an unused variable.
* At a head task the operator's code determines the action. An identity selects its operand. A constant drops it. A general lambda either drops an unused operand or demands a full answer for the operand before building the substituted body. The special head-application lambda puts the retained argument list after that answer. Head processing of the resulting code and copies of a result use the corresponding subcomputations. An application left at its own head has a neutral head and stays neutral on appending an argument.
* Full normalization of such a neutral application quotes both children. Only **after** success may the representative forget the whole result, carrying it as the payload of an atom. Ordinary lambda quotation opens with a fresh neutral atom, quotes the body and rebinds that very name. The special constant and head-application cases quote the independent pieces before canonicalizing. A completed general lambda may keep its original closure for application and its full recipe for quotation.

In particular two different normal neutrals with identical codes can be interchanged in the control flow because neither can contract at the head. Their contents remain distinct throughout the expanded replay. The code used at a lookup is the one at that point in the run. Freeze the representative decisions there, without substituting a later cache entry into an earlier proof.

For precision about the dependency count, record a block on completion of each head, full or canonicalization computation. A head result can be used during quotation of the same code, but only after its head computation completes. Initial trivial heads and initial full facts for atoms and special constructors are local payload operations. A nontrivial child is either computed first or read from an already completed entry. The working flags exclude a successful cyclic demand. Creating a code never calls its own quotation. It only constructs data, using earlier representatives. This gives an induction on completion order for the replay just described. Even charging a separate block per task, per subterm visited by `make`, and per captured slot, fewer than $10^6(T+1)$ are needed. Indeed each task builds at most 49 pieces of source syntax of at most 49 nodes with at most 49 slots per node, or one argument chain of length at most 49. Each primitive constructor or lookup needs at most a constant number of earlier calls, and all these bounds fit U. Expanding one such call repeatedly can cost a great deal, as allowed in the budget above.

## The endomorphism fragment

There are ten distinct sources with a `BEndo` proof. Row 22 also has a `BDem` proof. The checker restricts every such line to fewer than $10^7$ characters, decimal tokens (including binary bodies) and the explicitly listed tags. In particular there is no preliminary development count, general iterator class or numeral rule. See [EndoClasses.lean][endo], especially `checkEval`, `checkStep` and the parser.

Here the replay **strengthens** the interpretations at the same time as it reconstructs the answer. Full normalization alone does not justify this strengthening. The key is to prove it by induction on the restricted rules.

* `T` is completely opaque. It can stand for unevaluated syntax. There is no rule here to quote or invoke it. Treat unrecorded environment tails in the same way.
* `L` holds a lambda with its body and captured environment. `C` holds a constant abstraction with its result. These are actual abstractions up to β. There is no need to open a closure to copy it.
* `A` holds a normal form. When proving a generic rule it may instead be a fresh opaque hole for a normal form. Such holes are **passive** in every quoted template. No occurrence is the operator of an application. Substitution of normal forms in those holes therefore preserves normality. Closures may still contain unevaluated syntax, so the restriction is on their quoted outputs.
* `S` holds a normal template $\lambda x_1\ldots x_k.y\,v_1\ldots v_j$ with y rigid and external to those binders. The prefix variables and all opaque holes are passive throughout the body. The prefix may be empty. A fresh rigid variable qualifies. A hole alone does not.

Here is the induction, with each lookup using the proof available **at insertion time**.

* In evaluation witnesses, `v` selects a captured value and `t` forgets a computation. The `l` witness packages a closure, retaining just the specified environment prefix. The `e` witness evaluates the indicated captures before packaging them. The check of `extractCaps` ensures that substituting those captures back gives the original body up to the variables shifted past intervening binders. The `c` witness packages a constant after evaluating its body independently of the unused binder. The `a` and `s` witnesses invoke earlier application and conversion proofs. Thus neither a top entry nor an omitted slot can supply any quoted syntax by itself.
* `al` evaluates a lambda body with the supplied argument and the captured environment. `ac` returns the stored constant result. `as` quotes an argument by its earlier normality proof and applies an S template. With no prefix it appends the argument at a rigid head. With a prefix it substitutes for the first binder. Passivity precludes a new redex, and freshening keeps all remaining prefix variables passive. Both cases return S.
* `nb` quotes A and S directly. `nc` restores a constant binder around a quoted result. `nl` applies an abstraction to a genuinely fresh rigid S, quotes the result and rebinds that variable. That variable may have been used as an operator, which is fine for ordinary quotation. The result is a normal form of the original abstraction by opening its body and closing it again.
* The delicate conversion `sc` takes an abstraction f already proved to send A to S. Run **that earlier application proof** with a fresh opaque A hole h. Its answer has an external rigid head and h occurs only passively. Turn h into a new outermost bound variable. The result satisfies precisely the S invariant. This operation is justified by β alone since f is already represented by a lambda or constant abstraction. No arbitrary function is η-expanded.

This is why one cannot simply assume that an arbitrary semantic sink is a passive template. For example $\lambda x.y\,(x\,z)$ uses x actively. The proof constructs the narrower templates from the restricted rules. In particular no application rule uses A as an operator. A hole can be carried through a closure and later erased. When it reappears in a quoted result it is a whole argument or a returned value.

Each step, together with the local witness tree, is a block referring only to earlier steps. Root evaluation and quotation add two more. A line of length $L<10^7$ bounds the numbers of steps, witness nodes, body symbols and explicitly supplied captures separately by L. Even visiting L syntax nodes per witness node and copying L entries per visit costs fewer than $100(L+1)^3<U$ elementary constructors and calls. Variable indices are names for this count. All opaque data can be handled by references until the proof demands them. A top or omitted slot is never demanded. This completes the budgeting argument.

## Check and limitations

Run the [replay in note 211](211-runtime49.md#replay). The script checks the fuel and token restrictions before accepting the verifier output. The [21 exact counts](210b-readback.md) offer independent tests of the large margin on a subset. Nothing follows about unrestricted endomorphism proofs, incomplete searches, or other releases with different replay rules.

[demand]: https://github.com/bVidDa/Limb/blob/153361e2784e93426e7ac61e3f10531a95613ecd/lean/Theory/DemandNorm.lean
[endo]: https://github.com/bVidDa/Limb/blob/153361e2784e93426e7ac61e3f10531a95613ecd/lean/Theory/EndoClasses.lean
