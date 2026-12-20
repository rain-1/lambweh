# An exact, extensible lookup for both censuses

The [reader](../lookup.py) accepts a closed binary lambda term, including all its leading zeros. Three independent questions matter.

| Field | Question | Values |
|---|---|---|
| `head` | Does weak-head call-by-name evaluation reach a lambda? | halt, diverge, unknown |
| `full` | Does a full β-normal form exist, with no η rule? | halt, diverge, unknown |
| `always` | Does applying this program to Cₙ produce a literal Church numeral for every n ≥ 0? | yes, no, unknown |

A no in the last column can be a terminating counterexample. An unapplied lambda can have an infinite body. For example, `00010001101000011010` is λx.Ω and gives head halt, full divergence and universal numericality no. The identity `0010` gives halt, halt and yes. `000010` gives halt, halt and no.

## Run it

From a Lambweh checkout, Python 3.10+ suffices for the [prebuilt closed file](../results/closed.blcdb). To install the optional function data, point the builder at a [Church Growth checkout](https://github.com/rain-1/church-growth). This one-time conversion uses g++, C++17 and zlib development headers.

    python3 lookup.py 0010 010001101000011010 00010001101000011010
    python3 build_church.py ../church-growth
    python3 lookup.py --tail 000101100001101000011010

For repeated use keep one handle open.

    from lookup import Index
    with Index() as db:
        print(db.lookup("0010"))
        print(db.derive("01" + "0010" + "000010"))

`lookup` reads the census and enforces immediate implications. `derive` also tries forced operators, unused outer binders and certified functions on literal numerals beyond 44 bits. In particular a universal Church proof certifies full normalization on **arbitrarily large** numeral inputs, even when the answer cannot be expanded. `--tail` runs a separate [sufficient divergence test](75-chain.md). Missing flags are unknown.

The closed archive covers 3,392,860,908 terms through 44 bits, with every weak-head verdict known and [one full question open](73-holdout44.md). At 45 and 46 it reads only the two remaining frontiers and the 53 iteration proofs, plus the elementary consequences above. Outside coverage, a missing entry yields unknown. Without the Church companion, a missing function verdict is likewise unknown unless weak-head divergence already rules out a numerical function.

The companion reads strict verdicts through 44 bits, the domain and eventual-numeral columns through 32 and the [running maximum record atlas](https://github.com/rain-1/church-growth/blob/main/reports/75-atlas37.md) through 37. `ledger_input` is the original proof parameter. It can be a witness or the start of an induction, and is not guaranteed minimal. `domain_detail` is the recorded cutoff or holes and the method. A stratum alone cannot resolve crossings. The index does not claim a complete growth ordering after 37.

## Why exact compression works

The closed file uses sparse exceptions. Add a leading 1 to make the integer encoding injective, then append three status bits. The [builder](../build_closed.py) checks the first-pass residual digests and both filtered inventories at 42–44 against the archived scans. It joins them to goal proofs and the later frontier results, checks census totals and rejects duplicate keys. Earlier head exceptions come from the pinned ledger. A missing exception means success only inside those exhaustive ranges. This is a materialized summary of the research ledgers, not independent recertification of every proof.

For full normalization below 42 bits, pad the program by adding unused lambdas to exactly 43 or 44 bits according to parity. For closed t, λx.t has a full normal form iff t does, by normal order under the untouched binder. The low bits are unchanged. This trick would give a false positive at weak head, so the two queries use different keys. The unresolved 44-bit term begins with an application and cannot be introduced by padding.

The function data are dense. [BLC ranking](../lookup_rank.cc) adds the sizes of all earlier grammar alternatives and uses mixed radix for the function and operand ranks of an application. Every term therefore has a direct byte or two-byte address, with separate record IDs and a small set of per-rank overrides. The builder checks unique positions and completeness on the older CSVs and lengths on newer packed scans.

Both files consist of independently compressed 16 KiB pages, a compressed directory and a fixed footer. A reader maps the file, retains the directory and caches up to 128 decompressed pages per file. Closed lookup does two binary searches, first on page starts, then on the page. A Bloom filter could reject some misses, but a hit still requires exact verification. These indexes can answer directly.

## Keeping the evidence current

Local reviewed contributions go in an explicitly selected SQLite overlay. For example the following closed 46-bit term consists of 22 lambdas returning the innermost variable.

    python3 lookup.py --overlay build/local.sqlite --add full halt "literal normal form" 0000000000000000000000000000000000000000000010

The key is the whole bit string. A transaction checks for incompatible verdicts and consequences before committing. A source is required. This is a trust boundary. A user assertion is not a checked proof, and overlays are never included in the published files or the Church census replay. To promote a result, add a replayable certificate to its source project and rebuild. Rerun `python3 build_church.py ../church-growth` when the function census changes. Reopen the handle after a rebuild. The writer replaces the completed file atomically.

`./rebuild_lookup.sh` regenerates the closed file from the native passes and checked-in evidence. It requires OpenMP and scratch space in `build/`. Changes to closed coverage require updating the explicit coverage and digest checks. For the underlying certificate audits see [42](11-census.md), [43](34-nonerasing.md) and [44](40-survey44.md). The closed snapshot is 26,223,910 bytes, the local Church companion 115,422,354 bytes. The latter is a rebuildable cache and is omitted from Git.

## Timing and attribution

[Measurements](../results/lookup-bench.json) on kbld.uk used 20,000 random 44-bit programs, then 20,000 queries cycling through 32 programs. Mean process CPU time per query, excluding construction of the handle and generation of test inputs, was

| Lookup | Random | Repeated |
|---|---:|---:|
| Closed flags only, prevalidated strings | 49.61 µs | 3.94 µs |
| Both projects, including parse and rank | 87.90 µs | 15.45 µs |

Run `python3 lookup_bench.py ../church-growth` to repeat. The script checks the ranks, per-rank overrides and the cross-project rejections. Disk state and machine load affect timings.

Across 41–44 bits, native shape rejection received 2,769,961,168 Church credits, native direct acceptance 289,574,963, native reduction 37,283,231 and native pumping 8,337,875. The full breakdown is in the measurement file. These are **first successful rule counts**. For head-to-head comparisons and which rules add unique cases, see [note 75](75-chain.md).
