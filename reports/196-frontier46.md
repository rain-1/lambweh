# Nineteen full-normalization questions at exactly 46 bits

*Lambweh note 196 · [19 open sources](../results/reconcile46/full46.csv) · [All 117 decisions and gaps](../results/reconcile46/ledger.csv) · [Replay](../reconcile46.py)*

Two different searches now give **the same 19 open programs**. Data rows are one-based throughout. Use call-by-name reduction to the first outer lambda for weak head, and existence of a full β-normal form for the size problem, with no η. Neither question imposes a time bound. No failed search is a proof.

| Source panel | Full questions before | Answered by Limb | Further answers | Still open |
|---|---:|---:|---:|---:|
| [Broad search](../results/rankings/remaining46.csv) | 95 | 70 | 6 | 19 |
| [Specialist search](../results/reconcile46/specialist46.csv) | 33 | 9 | 5 | 19 |

The small panel is the intensive search after extended CTL, included here unchanged as a historical input. The large panel has 117 rows because 22 had an outstanding weak-head question alone. All 33 specialist inputs have an exact match among the 95 full questions. The surviving specialist IDs are

    1 3 5 6 7 8 10 11 13 14 16 20 21 23 24 25 27 28 32

Row 1 is literally two zero bits followed by [44-A](../VERIFICATION.md#44-bits). The new lambda is unused, so a full answer for either program settles both. Eighteen others remain after setting that program aside. We make no assertion that all eighteen are independent.

## What changed

I ran [David Beteta's Limb](https://github.com/bVidDa/Limb/tree/153361e2784e93426e7ac61e3f10531a95613ecd) on all 117 original BLC inputs. The native Lean verifier accepted [92 certificates](../results/reconcile46/limb46.certs.gz). Of 91 negative results, 22 confirm earlier negatives. Broad row 16 is a positive endomorphism proof. The nine specialist IDs covered are 2, 12, 15, 17, 26, 29, 30, 31 and 33.

The following six proofs close the gap from 25 to 19. They use Lambweh's mathematical rules and executable checks.

| Broad | Specialist | Result | Reason |
|---:|---:|---|---|
| 18, 35 | 4, 9 | Weak-head halts, full divergence | [Selectors force a fresh call](191-selectors.md) |
| 61 | 18 | Weak-head halt, full divergence | [Two composition lengths grow by factors three and seven](194-box-clocks.md) |
| 63 | 19 | Weak-head halt, full divergence | [Two more permanent lambdas per round](195-prefix.md) |
| 70 | 22 | Weak-head divergence | [An operand supply of 179 where three suffice](198-box-stack.md) |
| 105 | — | Weak-head divergence | A stored layer invariant checked against the original source by [survey.check](../survey.py) |

Specialist row 29 has an independent [word proof](193-boxes.md) as well as a Limb certificate. It counts only once.

**Weak head.** Of the 19, twelve expose lambdas and seven still have unknown weak-head behavior. On the broad panel the separate [weak-head list](../results/reconcile46/head46.csv) falls from 82 to 79, including 72 with known full divergence. We use only the positive implication from Limb for this question. The [older 13-case weak-head list](../results/optional/head46.csv) had two prior extended CTL solutions and loses another to the stack proof, leaving ten on that list.

## Replay

The existing search binary on kbld.uk used the local extended CTL search modification. The independent verifier is from the unmodified upstream revision linked above. The evidence needed to reproduce the verdicts is the stored batch. To repeat the search as well, use the same release and deep mode. A different build may find different proofs.

    tail -n +2 results/rankings/remaining46.csv | cut -d, -f1 > list.bits
    RAYON_NUM_THREADS=2 limb prove --blc-file list.bits --deep --certs fresh.certs
    python3 -BO reconcile46.py /path/to/limb_verify

The last command checks the checked-in gzip batch, independent of the optional search. Build the verifier using [Limb's Lean scripts](https://github.com/bVidDa/Limb/tree/153361e2784e93426e7ac61e3f10531a95613ecd/scripts) with Lean 4.37.0. The reconciliation reads the BLC key at the appropriate position for each certificate tag, rejects foreign keys and duplicates, requires the mixed verification result, and checks for contradictions with the two input panels. Line numbers include table definitions. The search binary and verifier used here had SHA-256 digests, respectively,

    be60cc635f614caefaa255549acee0cc28875bb669c39067465e67c1ddbd14f0
    644bc378e96f406c54bea2bf5b2930089ac5086e8aa6567176c8bd34b0937d7e

This is native execution of the verifier for those individual certificates. It does not formalize the remaining proofs, the full 46-bit census or the [score comparison](197-audit.md). The [intermediate rows](../results/reconcile46/intermediate.csv) preserve the 45- and 46-bit portion of the source, extended CTL and ranking decision logs between the [halting portfolio](164-lazy-halt.md) and the two broad panels. They contain no new positive full answers.
