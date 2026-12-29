# The price of a neutral separator

*Lambweh note 255 · [replay](../copy255.py) · [copier definitions](251-reverse.md)*

**If row 547 has a full β-normal form, that form contains at least 2^1421 variable occurrences.** This improves the 2^77 conditional bound. Whether it normalizes remains open. Count syntax without sharing and without η, so the bound also holds for BLC bits.

    01000110100001100110010110000000011100111101010
    (λx.x x) F      F x = x (x (x B x))      B x y z = y (x z)

The useful idea is to sum branches even when they become nested inside each other. A variable between two segments pays for the substitution that joins them.

## The additive lemma

Use the word machine of [note 251](251-reverse.md). A segment is a maximal nonempty run of letters other than N at the outermost level. Its U payloads may contain arbitrary words. For a segment s, let V(s) count variable occurrences, free and bound, in the normal form of s applied to a fresh variable. Each segment denotes a lambda, so opening it this way preserves the number of variable occurrences in its normal form. All the syntax is nonerasing.

Suppose a segment w normalizes. Scan it on a fresh variable. There are no top-level resets, so the result is one word v. Its normal form has V(w) variable occurrences by confluence. Then

    V(w) ≥ sum V(s) over all segments s of v, with multiplicity.

Indeed, apply v to a fresh variable if v denotes a lambda. This preserves the count as above. If v is a lone N the sum is empty. The resulting nested expression consists of segments separated by variable applications. Each segment is applied to a neutral term, either the final fresh variable or an N with the remaining suffix as argument. All these suffixes normalize since they are protected by a neutral head and cannot be erased. More explicitly, abstract a marked neutral operand to a fresh variable. Reductions outside it commute with this replacement because no redex can cross its variable head. It survives in at least one copy by nonerasure. Thus normalization implies both normalization of the operand and normalization with the fresh variable substituted for it.

For the converse arithmetic, if the neutral operand has m normal-form variable occurrences, replacing the fresh variable in the normalized segment by that normalized operand gives a normal form. There is no new redex. The resulting count is V(s) + k(m−1), where k ≥ 1 is the number of uses of the fresh variable. Each N before a suffix contributes one variable, paying exactly the one subtracted here. The terminal fresh variable contributes one as well. This proves the inequality from right to left, including consecutive separators.

## Forget the middle while keeping the ends

Under U, collapse the span from the first through the last top-level N to one N, recursively doing the same inside each retained U. Call this operation capping. It loses information, so each computed bound must hold for **all** restorations. A restoration can replace any N by N … N, with arbitrary intervening letters, or leave it alone. Nested restorations are allowed. Use distinct fresh names if necessary.

If an abstract segment is restored, scanning its restoration gives a restoration of the abstract output. This follows letter by letter. B wraps the register. U concatenates its payload. The copier simply builds a fixed template out of the register, possibly repeating restored parts. None inspects an N inside a payload. Every top-level segment of the abstract output therefore has a distinct corresponding segment in the restored output. Interior segments can appear between them. Capping the retained segments under U only enlarges their sets of restorations.

Consequently any lower bounds for the capped children, uniform over their normalizing restorations, can be summed for the parent by the additive lemma. A second uniform lower bound is the number of N occurrences in the segment at all depths. Each contributes at least one free variable occurrence in a restoration and survives by nonerasure. Use the maximum of the two bounds.

## Replay and limits

Run `python3 -B copy255.py`. The program checks the source through the original compiler, uses the single output of each segment scan and splits it at neutral letters. It keeps only capped segments containing a copier. Omitted children contribute zero. Search visits children in descending unshared copier count with ties from the left, and stops descending when the stack reaches depth 120,000 edges.

The 175,664 completed states form a finite proof of the bound. Only already completed child values can be used, so postorder induction suffices even if a back edge occurs. Identical children share a calculation but contribute once per occurrence. The root value has bit length 1,422. Neither the finite depth nor the number of states estimates a normal-order reduction count. The inequality and restoration argument are handwritten proofs. The computation checks this particular finite derivation.
