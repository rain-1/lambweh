# When one unknown blocks a loop proof

*Lambweh note 100 · Automatic discovery of an induction hidden inside a growing head computation*

Take full β-normalization with no η. A proof of infinite weak-head evaluation also excludes a full normal form. All search failures mean unknown. [The program](../graph_families.py) uses the [closure graph](99-graph-bank.md) for a bounded search and a separate replay entry point. The two examples below were proved by hand in [note 10](10-bblambda.md). The experiment here is whether the same proofs can be derived from the bits without supplying the intermediate functions.

## A recurrent pattern

Read a state (h, a₁, …, aₖ) as a left-associated application with h fully exposed syntactically. Push applications for free. A lambda consumes an argument by β reduction. Without an argument one may open the lambda on a rigid variable. At a rigid head one may choose any child. The search tries a fixed leftmost or rightmost choice.

Every continuation is required if the original has a full normal form. If it does, the pair

    (remaining normal-order β cost, number of vertices of the full normal form)

decreases lexicographically on these transitions. A head contraction decreases the first entry. Opening a lambda or descending to a neutral child cannot increase it, and removes at least one vertex from the result. Thus an infinite path of transitions is impossible. A second mode works on a prefix of a stack, allowing **only contractions**, so the entire proof holds for every untouched suffix and excludes even weak-head termination there.

Find two visits with the same head code. Compare corresponding closures down to a bounded depth. Replace each disagreeing pair with a variable, using the same variable everywhere that pair is seen. This gives a pattern P. Replay the proposed period on P, stopping if a variable must be inspected. If the result is another instance of P, with at least one contraction, substitution transports the replay to all instances. Iteration gives the required infinite path. In prefix mode any extra arguments sit in front of the old untouched suffix. Literal loops and stack growth are special cases.

## When a variable really is inspected

Suppose there is one disagreement a versus D(a). Abstract D by replacing occurrences of a in the second closure with a hole. The next three checks are purely symbolic head calculations. Juxtaposition of stacks below means concatenation. Find a split into U and S at the blocked head such that

    P(x)    →+ U(x) S(x)
    U(a)    →* V
    U(D(x)) →+ U(x)

and require the syntactic identity

    V S(x) = P(D(x)).

The U calculations cannot touch any suffix. Thus U(Dⁿ(a)) reaches V by induction. It follows that P(Dⁿ(a)) reaches P(Dⁿ⁺¹(a)) with at least one contraction, for every n. The fixed prefix V is allowed to be a whole stack. This argument handles a moving parameter whose unfolding takes longer on every visit.

## Two inputs

    #86   010001011000110100001011010000101100010110
    #214  010001100110001100001011010000101100010110

The discovered settings are (1, 2, −1, 2, 3, 2) and (2, 2, −1, 2, 3, 2). The fields specify initial transitions, period, child choice, stack prefix length, comparison depth and split length. Replay reconstructs the pattern and checks all reductions. Here are the reconstructed equations in ordinary notation, with D(t) a syntax abbreviation.

    I = λz.z          D(t) = λy.y I t
    F = λx.x x D(x)   A = λz.F
    P(x) = F x        U(x) = x x       S(x) = D(x)       V = F

After one step #86 is F A F. After one step #214 is F (F A), and another step puts F A at its head. Now

    F x       → x x D(x)
    A A       → F
    D(x) D(x) → D(x) I x → I I x x → I x x → x x.

Round n costs 4n + 2 contractions. Both programs diverge already at weak head. The common prefix F A is itself refuted with any suffix. The bank can therefore use #86's proof while evaluating #214 even with search switched off.

## Checks and boundaries

    python3 -m unittest test_growth_graph
    python3 - <<'PY'
    from graph_families import search, verify
    for bits in ("010001011000110100001011010000101100010110",
                 "010001100110001100001011010000101100010110"):
        rule, cert = search(bits)
        print(rule, cert, verify(bits, cert))
    PY

The search examines only recent visits and small stack prefixes. Its induction rule needs a single disagreement, a finite base reduction and a symbolic step recognized within 64 contractions. Replay shares the reduction primitives with discovery. These certificates are checked in Python. No induction certificate was found for the surviving 44-bit input. In particular a finite repetition followed by a changing exit, as in [note 101](101-graph-returns.md), does not suffice.
