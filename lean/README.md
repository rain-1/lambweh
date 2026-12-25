# Kernel-checked halting classification for small BLC terms (Lean 4, core only)

Question: does a closed binary lambda calculus program have a full beta-normal form
(reduction anywhere, no eta)? This directory answers it in Lean for every program of at most **33 bits**.

    cd lean && lake build            # toolchain pinned in lean-toolchain

## Theorem

For each `N` in 25..33, `Bounds/BN/Main.lean` proves

    theorem BLC.BoundN.closed (t : Term) (hc : fvb t = 0) (h : size t ≤ N) :
      diverges F t = false ↔ WN t

where the evaluation budget `F` is 200 for `N` up to 31 and 500 for `N` = 32 and 33: one 32-bit program,
`(λx. x x) (λx. x (x (x (λy. y))))`, halts only after more than 200 head steps.

`size` is the BLC bit length, `fvb t = 0` means closed, and `WN t` means some beta reduction of `t`
reaches a normal form (`BLC/Core.lean`). `diverges` is an explicit function (`BLC/Decide.lean`), with no
classical choice in it. It is not a practical program on every input: on a growing non-halting term its
bounded evaluator can take astronomically long. The theorem is about its value.

Every `closed` theorem depends only on `propext`, `Classical.choice` and `Quot.sound`. There is no
`sorry`, `axiom`, `native_decide`, `unsafe`, `implemented_by` or `extern`.

The trusted part is the Lean kernel and the definitions of `Term`, `Beta`, `Red`, `Normal`, `WN`,
`size` and `fvb`.

## Results

Clean kernel check on an Intel i5-9400F (6 cores, 16 GB), Lean 4.37.1, 25 December 2026.
Each time is for one bound after the core library is built.

| N | closed programs ≤ N bits | head redexes checked | certified divergers | generate | kernel check |
|---:|---:|---:|---:|---:|---:|
| 25 | 33,382 | 282 | 22 | <1 s | 5 s |
| 26 | 60,847 | 553 | 49 | 1 s | 7 s |
| 27 | 107,993 | 983 | 60 | 1 s | 11 s |
| 28 | 197,263 | 1,919 | 122 | 3 s | 18 s |
| 29 | 353,623 | 3,502 | 244 | 16 s | 32 s |
| 30 | 647,463 | 6,711 | 454 | 53 s | 56 s |
| 31 | 1,170,376 | 11,653 | 668 | 60 s | 99 s |
| 32 | 2,148,823 | 22,043 | 1,349 | 7 min 6 s | 3 min 8 s |
| 33 | 3,910,730 | 40,264 | 2,433 | 13 min 45 s | 5 min 43 s |

The head-redex and diverger counts include the open terms the induction needs (`size + 2 * fvb ≤ N`).
34 bits and above is **not** proved. Search for 32 and 33 bits peaked at 5.8 GB of memory.

## Method

- `BLC/Core.lean`: confluence, and an inductive leftmost-normalization predicate equivalent to `WN`.
- `BLC/Decide.lean`: `classification` for any bound. Variables, lambdas, neutral applications and terms
  with a length-reducing redex follow by induction on length. The kernel only checks head redexes in which
  no redex shrinks, using a verified enumerator written for kernel speed.
- `BLC/Head.lean`: a head reduct whose spine holds an instance of an earlier term never normalizes.
- `BLC/Par.lean`: head normalization does not get longer under parallel reduction, so a loop may
  contract internal redexes between its head steps (`sloop`).
- `BLC/Open.lean`: hand proofs for two open terms needed at 32 bits. Each reaches a free head variable
  for ever, so it has head normal forms and only full normal-order evaluation shows divergence.
- `BLC/Open33.lean`: hand proofs for six more open-term families first met at 33 bits, each shown
  divergent by a set of states closed under one or more steps of reduction.
- `BLC/Reg.lean`: divergence certificates. A path through the evaluation graph, then one of: a head loop,
  a looping spine element, a spine element in a tree grammar,
  a loop with simplification, a graph cycle, a cycle up to renaming of free variables, an application-closure
  invariant, or a tree-grammar invariant with evaluation lemmas. A search tree indexes them.
- `Gen.lean`: untrusted search. It finds certificates and writes the sharded files under `Bounds/`.
  Nothing it emits is trusted; the kernel checks all of it.

## Reproduce or extend

    lake build BLC gen
    ./climb.sh 31 32        # regenerate and check each bound, stopping at the first failure

The committed files for 25..31 were written by earlier versions of `Gen.lean` with budget 200.
Regenerating them now uses budget 500, so their theorem statements would read `diverges 500`.

`climb.sh 34 34` is the next step and has not been run. Certificate search and kernel time both grow by
roughly 2 to 4 times per bit here. A separate count (`tools/count_hard.cc`) gives 74,349 head redexes at
34 bits, 824,164 at 38 and over 8 million before reaching 43, so 43 bits needs much more than this design
on one small machine.
