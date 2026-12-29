# A fourteen-step induction for the three-copy machine

*Lambweh note 256 · [checker](../copier256.py) · [compilation](251-reverse.md)*

**Row 232 reaches a lambda and has no full β-normal form.** Use call by name for weak head, full β without η for normalization.

    01000110010110000000011100111101010000110011010
    (λa.a (a B a)) F             F x = x (x x)
    B x y z = y (x z)

The previous count of 2^846 nodes, conditional on normalization, left the central question unanswered. The key is to forget an unbounded run of letters **without forgetting the register it operates on**.

## Concrete machine

Use the [tree theorem](251-reverse.md). A word is a composition of B, U(v) = B v, R = [F U(B) B] and neutral letters N. Concatenation means composition in operator order. To open a nonleaf word, scan from right to left starting with a fresh N. B wraps the register x as U(x), U(v) appends v, and R replaces x by

    U([U([U(x) B]) x]) x.

In particular R **prepends just one U letter**. N emits x and resets it to a fresh N. The final register is also emitted. A singleton N is a leaf. Normalization would give a finite tree of these operations.

We will track one word at a time. After a scan take the final register and retain any nonempty interval bounded on both sides by the ends or by N letters, excluding the boundary letters. Internal N letters are fine. If this interval contains a non-neutral letter, opening it gives a subset of the children obtained by opening the entire register. Indeed, the resets make the scans between separators independent. So under the finite-tree hypothesis the interval has height at most that of the register, strictly less than the original word.

## A calculus of unknown stretches

In a pattern N may stand for a single N or any span beginning and ending with N, as in [note 255](255-copy.md). Explicit letters B, R and U retain their meaning, with patterns allowed inside U. Use four more symbols. A star in the middle column means any finite number of repetitions, including zero. Each occurrence may be instantiated independently.

| Symbol | Concrete language | New register, given x |
|---|---|---|
| ANY | arbitrary string | ANY |
| BOX | U letters only, repeated arbitrarily | x ANY |
| MIX | (R or U)* | BOX x ANY |
| RELAY | U(v) letters with v in MIX, repeated arbitrarily | x MIX |

Only valid concrete words need be considered, so U payloads in concrete words are nonempty. The table gives inclusions. ANY can even hide resets, since we keep just the final register. BOX only appends. MIX prepends U letters and appends arbitrary payloads, and these two operations leave the old register intact between them. RELAY concatenates a sequence of mixed payloads, itself mixed. None of these laws relies on the lengths of the stretches.

This last line mattered. A recurring long stretch of U letters held payloads built entirely from U and R. Calling it BOX lost their structure. Calling it RELAY allows the **next** scan to retain the old register, even when the stretch is arbitrarily long.

## The inductive step

Start with a pattern having no explicit N at the top and at least one explicit B, R or U there. Its instances can have hidden N letters. Scan with the table and the ordinary rules. At each position the actual register is represented by the symbolic register, by induction from the right. When R duplicates a pattern, the three actual copies can use the same instantiation.

Split the symbolic output at explicit N letters only. Choose one piece containing an explicit non-neutral letter. It represents a concrete interval of the kind above in **every** realization. A collapsed N has an actual N at either end. Extra hidden resets inside a piece do not change this boundary argument. Projecting the chosen piece to a larger language therefore preserves the existence of a successor of strictly smaller tree height.

The checker uses three enlargements.

1. Replace a payload at depth nine by ANY.
2. Collapse everything from the first to the last explicit N at a level to a single N.
3. In the later phase, shorten selected mixed runs to MIX followed by their last fourteen symbols. Within runs of relay letters keep four symbols at each end and replace the middle by RELAY.

For step 3 the exact heuristic in `widen` selects mixed blocks after N before B with penultimate R. It checks every letter's eligibility before replacing a run. At the outer level the chosen piece contains no explicit N. Each successor used in the cycle must again pass the explicit-letter check. These details prevent a wildcard representing the empty word from acting as a spurious infinite path.

## Finite certificate

Number pieces from zero on the left, **including empty pieces**. The first eleven choices and the repeating fourteen choices are

    entry   1 0 0 0 2 2 1 0 4 0 2
    lap     0 0 0 2 0 0 0 2 0 5 0 4 0 2

The certificate compiles the source, projects it and takes the entry and three laps using just the first two enlargements. Then it enables the third. After thirteen more laps the complete pattern is identical to the one a further lap later. This is equality of nested patterns, checked by interning tuples. The repeated pattern has 40,810 occurrences of ANY when unshared.

Thus after 235 steps the pattern denotes a class in which **every** member has a fourteen-step successor in the same class. A finite tree height would descend forever. This proves divergence of full normalization.

The class extends beyond the source. Already the first projection of its compiled word has sixteen ANY occurrences. Independently replacing those buried payloads by arbitrary nonempty words in the same alphabet, for example towers of U on B, gives the same proof. This supplies infinitely many closed examples when the fillings are closed.

Run `python3 -B copier256.py` for the expected pair (13, 14). The path was found by exploring segments with bounded observation depth and examining the growing blocks in a long branch. The replay is deterministic. The schedule and choice of languages are supplied, while the actual invariant is computed by iteration. The recognition hook checks the original program and outer abstractions. The proof does not transfer directly to 547, whose copier can bury the old register instead of leaving it exposed.
