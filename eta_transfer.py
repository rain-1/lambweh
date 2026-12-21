"""Transfer decisions along finite eta expansions. See notes 137 and 139."""

import argparse
import csv
from collections import Counter
from pathlib import Path

import algebra
import blc
import demand
import lookup
import nf_reduce
import thin
from refine import beta


def contract(t):
    if type(t) == int:
        return t
    if len(t) == 2:
        return tuple(map(contract, t))
    body = contract(t[0])
    if type(body) == tuple and len(body) == 2 and body[1] == 0:
        f = body[0]
        if 0 not in algebra.free(f):
            return beta(f, 0)  # lower indices past the unused binder
    return (body,)


def transfer(index, bits):
    shorter = blc.encode(contract(blc.parse(bits)))
    if len(shorter) > 44 or shorter == bits:
        return
    assert len(shorter) <= len(bits) - 6
    row = index.lookup(shorter)
    head = "halt" if row["head"] == "halt" else "unknown"
    return shorter, head, row["full"]


def pool(folder):
    """Reuse the already replayed proofs across all sizes."""
    proofs = {}

    def record(m, b, verdict):
        if proofs.setdefault((m, b), (verdict, "reuse"))[0] != verdict:
            raise ValueError(("conflicting proofs", m, b))

    for stage in ("thin", "develop", "lazy", "intensive", "deep"):
        for n in range(45, 47 if stage == "intensive" else 51):
            for line in (folder / f"{stage}{n}.txt").read_text().splitlines():
                m, b, v, _ = line.split()
                if stage in ("lazy", "deep"):
                    v = "diverge"
                record(m, b, v)
                if m == "head" and v == "diverge":
                    record("full", b, v)
                if (
                    m == "full"
                    and v == "halt"
                    and not algebra.free(blc.parse("00" + b)[0])
                ):
                    record("head", b, v)
    return proofs


def reduce_full(bits):
    """Keep the one demanded goal. Every transformation here is two-way."""
    t = blc.parse("00" + bits)[0]
    for step in range(10):
        t = nf_reduce.shrink(contract(t))
        shorter = blc.encode((t,) if algebra.free(t) else t)
        if len(shorter) <= 44:
            return step, shorter
        try:
            t = demand.contract(t)
        except ValueError:
            return
        if len(blc.encode(t)) > 145:
            return


def finish(rows, index, evidence, tied):
    for row in rows:
        result = transfer(index, row["input"])
        if result is None:
            continue
        shorter, head, full = result
        for mode, value in zip(thin.MODES, (head, full), strict=True):
            if value == "unknown":
                continue
            if row[mode] == "unknown":
                row[mode] = value
                row[mode + "_goal"] = ""
                evidence.append((row["input"], mode, value, shorter))
            elif row[mode] != value:
                raise ValueError(("eta conflict", row, result))
    pending = thin.update(rows, {})
    for row in pending:
        if row["full_goal"] and (match := reduce_full(row["full_goal"])):
            step, shorter = match
            value = index.lookup(shorter)["full"]
            if value == "unknown":
                tied.append((row["input"], step, shorter))
            else:
                row["full"] = value
                row["full_goal"] = ""
                evidence.append((row["input"], "full", value, shorter, step))
    return thin.update(pending, {})


def run(args):
    proofs = pool(args.out)
    args.export.mkdir(exist_ok=True, parents=True)
    tied = []
    with lookup.Index(church=None) as index:
        for n in range(45, 51):
            name = f"remaining{n}.csv"
            with (args.source / name).open() as f:
                rows = list(csv.DictReader(f))
            before = len(rows)
            pending = thin.update(rows, proofs)
            evidence = []
            remaining = finish(pending, index, evidence, tied)
            with (args.export / f"eta{n}.txt").open("w") as out:
                for record in evidence:
                    print(*record, file=out)
            thin.store_rows(args.export / name, remaining)
            print(
                n,
                before,
                len(pending),
                len(remaining),
                Counter((m, v) for b, m, v, *_ in evidence),
                Counter((r["head"], r["full"]) for r in remaining),
            )
            if n == 46:
                with Path("results/optional/remaining46.csv").open() as f:
                    old = list(csv.DictReader(f))
                specialist = finish(thin.update(old, proofs), index, [], [])
                thin.store_rows(args.export / "specialist46.csv", specialist)
    with (args.export / "tied44.txt").open("w") as out:
        for record in tied:
            print(*record, file=out)


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--source", type=Path, required=True)
    cli.add_argument("--out", type=Path, default=Path("results/thin"))
    cli.add_argument("--export", type=Path, required=True)
    run(cli.parse_args())
