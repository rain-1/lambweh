# Lean verification through 45 bits

[The original four holdouts in BLC and named lambda notation](../../VERIFICATION.md)

For the [45-A divergence proof](Reachable.lean) and [45-B divergence proof](InfinitePrefix.lean), run `bash formal/census/replay-reachable.sh` from the repository root with Lean 4.37.1 on the path. [Note 189](../../reports/189-reachable.md) explains the argument for 45-A and the two classifier extensions. [Note 184](../../reports/184-infinite-prefix.md) explains the proof for 45-B. Only 45-C remains open at exactly 45 bits.

To check the preceding coverage theorem, start with the 44-bit replay below. Then [extend the replay to 45 bits](#extending-the-replay-to-45-bits) and [check the eight additional proofs](#checking-the-eight). [Note 180](../../reports/180-eight.md) explains the earlier theorem in [Eight.lean](Eight.lean). [Three exceptions](../../results/formal/45/eight/remaining.csv) remained at that stage. [Note 179](../../reports/179-verifying-45.md) and [All45.lean](All45.lean) preserve the earlier 11-exception stage.

## Base case through 44 bits

[Argument and results](../../reports/175-verifying-44.md) · [Five twos](../../reports/176-five-twos.md) · [Classifier](All44.lean) · [Evidence](../../results/formal/44/)

The theorem concerns existence of a full β-normal form for closed BLC terms. `Scan.correct` proves soundness for every returned answer. `Scan.only_exception` gives the exact domain through 44 bits. Its one exception is [the 44-bit problem](../../Holdout44.lean). `Scan.head16` separately proves the weak-head result for that program. No result here gives BBλ(44) or settles the exception.

## Replay the archive

Use Linux, Python 3, Git, Bash, GNU tar and Lean 4.37.1 with Lake and `leanc`. No Mathlib is needed. The preparation step reads two existing Git object databases. Have the Lambweh `lean43` commit `8760d16826f9338f510091d3fcf26fbbc85cad07` and the [Limb source](https://github.com/bVidDa/Limb/tree/153361e2784e93426e7ac61e3f10531a95613ecd) at `153361e2784e93426e7ac61e3f10531a95613ecd` available. The [Limb license](../../results/Limb-LICENSE-MIT) accompanies the evidence. No search executable, database or network connection is required to replay the saved proofs.

From the Lambweh root, with `LIMB` pointing to the Limb checkout, run

    ROOT=$PWD
    RUN=$(mktemp -d)
    bash formal/census/prepare.sh "$LIMB" "$RUN/work"
    cd "$RUN/work"
    export LEAN_NUM_THREADS=4
    bash native.sh build
    lake env lean --load-dynlib=./joined.so Controls.lean
    bash native.sh part {0..44}
    bash native.sh join

Use a fresh build directory. The script copies the pinned imports, keeps the definitions above the command-line driver in [Head.lean](../Head.lean) and verifies all 45 unpacked file digests. Build compiles the trusted sources and links their object files so native evaluation can use them. [reflect.py](reflect.py) emits 45 small modules, each embedding one file with `include_str`. Each check must both parse and verify the proof packets and complete the generator traversal. Parts can be split between processes on the same machine, for example `bash native.sh part 44` and `bash native.sh part 43 41`. Always rebuild affected parts after changing source or data and run the final join. Part numbers are sizes of the **open core**, so checking only part 44 does not cover all closed 44-bit programs.

The join imports the parts, proves the finite case split, prints the [axiom lists](../../results/formal/44/axioms.txt) and compares the embedded strings to all 45 files on disk. `Scan.correct` has only ordinary Lean axioms. `Scan.classification` and `Scan.only_exception` additionally depend on the 45 native decisions. The compiler, runtime and linked code are trusted for these finite computations. No precompiled Lean objects are distributed. The separate [kernel-only result](https://github.com/rain-1/lambweh/blob/8760d16826f9338f510091d3fcf26fbbc85cad07/lean/README.md) reaches 33.

For a quick diagnostic on an inclusive range, use `.lake/build/bin/audit data 0 30`. It reports size, accepted packets, loading milliseconds and traversal milliseconds. This executable does not generate theorems. To recompute the bookkeeping and the independent closed-term recurrence, run

    E="$ROOT/results/formal/44"
    python3 inventory.py "$E/coverage.csv" > local.sha256
    diff -u "$E/sha256.txt" local.sha256
    diff -u "$E/inventory.csv" inventory.csv

## How the evidence was found

The search stage is optional. Its candidate lists and the old index never enter the theorem. Shard boundaries, search order and emitted witnesses may vary. Here is a recipe for rebuilding the evidence in a separate workspace.

1. Run `.lake/build/bin/candidates 44 2 44 >all.bits 2>counts`. Splitting the size range is fine. The columns on stderr are size, core count, quick-check failures and milliseconds. [coverage.csv](../../results/formal/44/coverage.csv) keeps the first three with zero rows for sizes zero and one.
2. Run `PYTHONPATH="$ROOT" python3 panel.py "$ROOT/results/closed.blcdb" all.bits`. It uses unused outer lambdas to pick the corresponding 43- or 44-bit legacy key. In the actual run we used two batches and concatenated the results. `unknown.bits` contained just the designated exception.
3. Run `.lake/build/bin/retire <positive.bits >hard.bits`. On these 6,985 keys run the newer Limb CLI with `prove --blc-file hard.bits --certs positive.certs`. Retry the residual keys with `--deep`. Keep a single proof per source. The two even-block cases use `BE pre` and `BE post` with parameter 1, as in [Limb's 43-bit report](https://github.com/bVidDa/Limb/blob/master/docs/BLC43.md). The last source is the [five-twos theorem](Five.lean). Its `Twos` packet is added by the assembly scripts. All 6,984 upstream positives together also passed the standalone Limb verifier.
4. For the full-size comparison, run the newer CLI's `ait census` separately for 43 and 44. We used the pinned Rust source with [the two earlier CTL search tiers](../../extended_ctl/limb.patch) and its unchanged Lean verifier. Our extra witnesses are [four.certs](../../results/formal/44/four.certs) and [two.certs](../../results/formal/44/two.certs). For example

       for n in 43 44; do
         "$NEW" ait census "$n" "$n" --certs "limb$n.certs" --open-out "open$n.bits" --json >"census$n.json"
       done
       PYTHONPATH="$ROOT" python3 shard.py 43 "$ROOT/results/closed.blcdb" negative.bits --extra "$E/four.certs" --out full
       PYTHONPATH="$ROOT" python3 shard.py 44 "$ROOT/results/closed.blcdb" negative.bits --extra "$E/two.certs" --out full

   The comparison removes each key from a set, which catches duplicates and omissions. `shard.py` expects the raw residual sets from that run, so a change of search version may require changing the extras. On the pinned version one short `BIP` source required [a checked wrapper](../../results/formal/44/wrapper.cert). The full comparison files are large. The portable archive stores just the proofs needed by the formal reduction.
5. The final packets for sizes 43 and 44 come directly from `full/`. For 42 we combined minimal-closure proofs and the remaining padded witnesses with `combine.py 42`. [Tables.rs](Tables.rs) is a small optional driver for the two fast marking-table tiers. Copy it to `crates/limb-ait/examples/tables.rs` in a disposable Limb tree and use `cargo run --locked --profile fast-test -p limb-ait --example tables -- focused/42.rest <focused/42.in >focused/42.tab` with absolute paths if needed. The first pass settled 326,336 of 338,759 negative queries of core size 42.
6. For smaller cores, `python3 assemble.py --split negative.bits` groups the keys by raw size in `focused/N.in`. This also supplies the input for step 5. Run `"$NEW" prove --blc-file focused/N.in --certs focused/N.neg` for each nonempty input. `python3 assemble.py --range 0 41` writes the shards or stops at the first missing proof with a `.missing` list. Retry those with `--deep` into `.deep` and run the assembly again. For the two residual cases at size 40 we used the corresponding `BInd` and `BP` rows from an independent Limb census through 40. Reuse trusted witnesses from the archive as needed. `Reset` resets pooled table numbering between batches. All keys remain subject to exact term equality in Lean.

## Independent checks and search regressions

The standalone [upstream verifier](https://github.com/bVidDa/Limb/blob/153361e2784e93426e7ac61e3f10531a95613ecd/scripts/verify_lean.ps1) was built with its own Lean 4.37.0 toolchain. With `V` pointing to it, run

    "$V" blc "$E/four.certs" 4
    "$V" blc "$E/two.certs" 2
    "$V" blc "$E/wrapper.cert" 1
    "$V" blc "$E/quick.cert" 1
    timeout 20s "$V" blc "$E/slow.cert" 1

The final command is a timing experiment. A timeout is inconclusive. The main archive uses a confirmed fast proof for that input. The original bulk outputs passed `"$V" blc limb43.certs 3161056 --jobs 2` and `"$V" blc limb44.certs 6257582 --jobs 2`. The 43-bit batch required a source correction even though the count passed. Those bulk files are reproducible from the census commands above.

[recovered.certs](../../results/formal/44/recovered.certs) contains the pair that the older release found. Build [v1.1.0](https://github.com/bVidDa/Limb/tree/adc934cf3c4ca15b0e317de266de85fe8b658e6f) with `cargo build --locked --profile fast-test -p limb-cli`. Extract the two keys and compare `prove --deep` with the newer search

    awk '$1=="B"{print $2} $1=="BIx"{print $3}' "$E/recovered.certs" > composition.bits
    "$OLD" prove --deep --blc-file composition.bits --certs recovered.certs
    "$V" blc recovered.certs 2

The [optional upstream patch](limb-serialization.patch) fixes the two observed source and path serialization issues. It does not change proof checking or restore the older search policy. In a separate Limb tree at the pinned newer revision, run

    git apply "$ROOT/formal/census/limb-serialization.patch"
    cargo test --locked --profile fast-test -p limb-ait --test blc_sources

Both Rust regression tests passed. The new path and wrapper were also checked by the unchanged Lean verifier. No changes were sent upstream.

## Extending the replay to 45 bits

The [extension archive](../../results/formal/45/packets.tar.gz) contains only evidence for newly affordable cores. It needs the completed 44-bit workspace, including `All44.olean` and `joined.so`. Use the same toolchain in both stages. No Rust build or external solver is needed. With `ROOT` and `RUN` as in the base replay above, run

    bash "$ROOT/formal/census/prepare45.sh" "$RUN/work"
    cd "$RUN/work/next45"
    export LEAN_NUM_THREADS=3
    bash next.sh build
    bash next.sh part {1..45..2}
    bash next.sh join
    bash next.sh controls

[Preparation](prepare45.sh) checks the unpacked file hashes, the plain-text copies of the final and deferred lists and the final five packets. It also reproduces [All45.lean](All45.lean) and [Bind45.lean](Bind45.lean) from the evidence and compares the sources. The generator is [extend.py](extend.py). Build proves the [one-step inverse bound](Inverse.lean) and [incremental coverage theorem](Delta.lean). The 23 odd parts may be checked in parallel. On kbld.uk we grouped them as `45`, `43`, `41 39 37` and `{1..35..2}`. Keep the inputs and scripts unchanged while the parts run. All parts must pass before joining.

The join compiles [five individual divergence proofs](Supplement.lean) and the [three head clocks](Frontier.lean). It checks one small additional batch, proves the quantified theorem, prints the axioms and checks that the imported data still agree byte for byte with the proof files. [Controls45.lean](Controls45.lean) tests a missing core certificate, a misplaced shard, a missing supplemental batch, modifications to the exception list, head bounds one step too short and invalid inputs. It also tests both positive and negative answers. The controls command separately checks [the exact quadratic clock](SwapClock.lean).

### Checking the eight

After `next.sh join`, reuse the completed workspace. The following command works from any directory with the two variables set as above.

    bash "$ROOT/formal/census/replay8.sh" "$RUN/work"

[The script](replay8.sh) creates a fresh sibling of `next45`, verifies the [seven input files](../../results/formal/45/eight/sha256.txt) in the [table archive](../../results/formal/45/eight/tables.tar.gz) and compiles the new proofs and tests. It checks the generated [11 decisions](../../results/formal/45/eight/ledger.csv) and [three open rows](../../results/formal/45/eight/remaining.csv) byte for byte. The previous packet folds and the old frontier stay unchanged. [ControlsEight.lean](ControlsEight.lean) exercises the actual classifier and damaged certificates, including each single deletion at the five branching calls.

Use `Scan.Next.Eight.classify` for the combined decision procedure. Its `sound` theorem uses ordinary Lean axioms. Theorems `all` and `exact45` characterize its exceptions on closed inputs through and at 45 bits respectively. The [axiom lists](../../results/formal/45/eight/axioms.txt) record 69 inherited native decisions and six new ones in the exact domain theorem. The new compiled checks are for [return bounds](Returns.lean), [bottom calls](Bottom.lean) and [word normalization](CutCheck.lean). [Interval](Interval.lean) and [Letter](Letter.lean) use kernel proofs throughout. See [the return theorem](../../reports/181-five-branches.md) and [barrier cuts](../../reports/182-checked-cuts.md).

Optional witness generation uses the original Lambweh Python modules. Use a fresh directory, separate from the proof workspace.

    mkdir "$RUN/candidates8"
    cd "$RUN/candidates8"
    export PYTHONPATH="$ROOT"
    python3 "$ROOT/formal/census/make_bottom.py"
    python3 "$ROOT/formal/census/make_returns.py"
    python3 "$ROOT/formal/census/make_cuts.py"
    sha256sum --check "$ROOT/results/formal/45/eight/sha256.txt"

These generators supply candidates only. Run the Lean replay against the archived evidence to check the proofs. Changes in Python iteration order can affect tag numbering.

### Reading and updating the earlier 11-case stage

`Scan.Next.sound45` says an answer refers to a closed term of at most 45 bits with exactly the supplied encoding. True is equivalent to `BLC.WN`. False implies its negation. `Scan.Next.exact45` says the classifier returns `none` on a closed 45-bit input precisely when it belongs to [frontier.bits](../../results/formal/45/frontier.bits). `Scan.Next.exceptions` covers all lengths through 45 and includes the 44-bit mystery. [The axiom report](../../results/formal/45/axioms.txt) shows 69 native decisions in the domain theorem. Universal soundness, the five direct proofs and the head clocks use ordinary kernel checking.

The [deferred list](../../results/formal/45/deferred.bits) has 21 entries, of which ten are discharged during the join. To work on these cases, keep the 23 old lengths and their `.open` files intact. Add a packet to `cert/final.certs` or a theorem to [Supplement.lean](Supplement.lean), then update `cert/final.bits` and regenerate with `python3 extend.py`. Rerun join and controls. If any of the three research questions changes, revise the panel inclusion check and tests recording that earlier frontier. When distributing new results also refresh the archive, digests, plain-text copies, generated Lean sources and research ledger. Changes to the main shards or their dependencies require rebuilding the affected parts.

The Python bookkeeping needs Python 3.11 or newer. From `next45` run

    E="$ROOT/results/formal/45"
    PYTHONPATH=.. python3 inventory45.py "$ROOT/results/formal/44/coverage.csv" "$E/coverage.csv" > local.sha256
    diff -u "$E/sha256.txt" local.sha256
    diff -u "$E/inventory.csv" inventory45.csv

[coverage.csv](../../results/formal/45/coverage.csv) records the total visited and residual counts at each odd size before subtracting the base counts. The resulting [inventory](../../results/formal/45/inventory.csv) counts only new cores. The totals use the same recurrence for closed terms as the base case. These two arithmetic checks do not enter the Lean proof.

### Optional search from scratch

Use a separate, disposable directory one level below the built 44-bit workspace. The following instructions describe search for the witnesses. The archive is the input of record for proof replay.

1. Copy [Scout.rs](Scout.rs) to `crates/limb-ait/examples/scout.rs` in a disposable copy of the pinned Rust checkout with [the serialization fixes](limb-serialization.patch). Build with `cargo build --locked --profile fast-test -p limb-ait --example scout` and copy `target/fast-test/examples/scout` into the search directory. The CLI used for difficult terms was built with [the extra CTL settings](../../extended_ctl/limb.patch) as in the base search. Set `LIMB_CLI` to its absolute path.
2. With the new directory as working directory, generate the short-check failures and run the untrusted proof search

       mkdir raw sets
       for n in {1..45..2}; do
         ../.lake/build/bin/candidates 45 "$n" "$n" >"raw/$n.out" 2>"raw/$n.log"
       done
       export LIMB_CLI
       bash "$ROOT/formal/census/scout.sh" {1..45..2}

   [scout.sh](scout.sh) retains only minimum closures of exactly 45 bits. [Scout](Scout.rs) tries bounded evaluation, the two fast marking tiers and three path searches. The Lean `retire` executable tests the longer normalization bound on the remaining and suspected positive cases. Only the resulting `.hard` files need the full CLI. We also processed these inputs in parallel batches of up to 128 and retried uncovered keys with `--deep`. The 45-bit raw core group alone had 12,929 hard keys.
3. For each raw size `n` use [gather.py](gather.py) to select one certificate per hard source from any number of separate pools. It keeps pooled table numbers local using `Reset`. For example, with the per-length CLI output, a deeper retry and the earlier transfer proof, run

       export PYTHONPATH="$ROOT/formal/census:.."
       python3 "$ROOT/formal/census/gather.py" sets/45.hard sets/45.batches \
         sets/45.prove sets/45.deep "$ROOT/results/reconcile45/limb.certs" \
         "$ROOT/results/reconcile45/transfer.cert"
       python3 "$ROOT/formal/census/pack45.py" {1..45..2}

   [pack45.py](pack45.py) uses a `.batches` file if present and otherwise reads `.prove`. It adds the scout batch and emits per-length misses. Compare source keys even if the CLI reports no open cases. For the three positive witnesses omitted by the CLI, regenerate the paths from the saved list with

       sed -n '2,4p' "$ROOT/results/formal/45/deferred.bits" | PYTHONPATH="$ROOT" python3 "$ROOT/formal/census/trace45.py" > traces.certs
       diff -u <(head -n 3 "$ROOT/results/formal/45/final.certs") traces.certs

   Search order, timeouts and CLI versions can change the set of witnesses. Any change in the division between main and supplemental packets must be reflected in the deferred lists. The classifier checks the entire division again.
