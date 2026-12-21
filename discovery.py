"""Build the frozen Lambweh and Church Growth discovery panels. Note 144."""

import argparse
import csv
from collections import Counter, defaultdict
from hashlib import sha256
from pathlib import Path

import blc
import lookup
import neighbours

BASE = Path("results/discovery")
THIN = Path("results/thin")
MODES = ("head", "full")
FEATURES = {
    "mystery": neighbours.MYSTERY,
    "feedback": "0100011001101000000101011011001101010",
    "transformer": "00010101011000000001010110111011010101010",
    "odd": "00010101011000011000000101101101110101010",
    "missing-zero": "0100011010000001010111001110011100011011010",
    "shape122": "0001010110011001011000000110110001100011010",
}


def read(path):
    with path.open() as f:
        return list(csv.DictReader(f))


def write(path, fields, rows):
    with path.open("w") as f:
        out = csv.DictWriter(f, fieldnames=fields, lineterminator="\n")
        out.writeheader()
        out.writerows(rows)


def seeds():
    for row in read(BASE / "church41.csv"):
        yield "rank-" + row["rank"], row["program"]
    yield from FEATURES.items()


def atlas(db):
    if db.church is None:
        raise ValueError("build the Church companion with build_church.py first")
    for group, source in seeds():
        for b in [source, *(x for x, _ in neighbours.neighbours(source))]:
            r = db.lookup(b)
            if (
                group.startswith("rank-")
                and source == b
                and r["rank"] != int(group[5:])
            ):
                raise ValueError(("Church snapshot mismatch", r))
            yield {
                "group": group,
                "source": source,
                "input": b,
                "flips": " ".join(
                    str(i)
                    for i, (x, y) in enumerate(zip(source, b, strict=True), 1)
                    if x != y
                ),
                "head": r["head"],
                "full": r["full"],
                "always": r["always"],
                "rule": r.get("rule", ""),
                "stratum": r.get("stratum", ""),
            }


def key(x):
    return sha256(x.encode("ascii")).digest()


def sample(rows, n):
    return sorted(rows, key=key)[:n]


def closed(b):
    try:
        blc.parse(b)
    except ValueError:
        return False
    return True


def ledger():
    groups = defaultdict(set)
    for path in sorted(THIN.glob("*.txt")):
        stem = path.stem.rstrip("0123456789")
        if stem not in ("thin", "develop", "lazy", "intensive", "deep", "pairs"):
            continue
        for line in path.read_text().splitlines():
            mode, b, *tail = line.split()
            if not closed(b):
                continue
            if stem in ("lazy", "deep", "pairs"):
                v, method = "diverge", stem
            else:
                v, method = tail
            groups[mode, v, method].add(b)
    for (mode, v, method), words in sorted(groups.items()):
        for b in sample(words, 32):
            yield "ledger", method, b, mode, v
    for n in range(45, 51):
        rows = read(THIN / f"remaining{n}.csv")
        for mode in MODES:
            for b in sample([r["input"] for r in rows if r[mode] == "unknown"], 24):
                yield "open", str(n), b, mode, "unknown"


def panel(rows):
    for group, src in seeds():
        variants = [r for r in rows if r["group"] == group]
        by_status = defaultdict(list)
        for r in variants:
            if r["input"] != src:
                by_status[r["head"], r["full"], r["always"]].append(r["input"])
        select = {src}
        for words in by_status.values():
            select.update(sample(words, len(words) if group == "mystery" else 2))
        for r in variants:
            if r["input"] in select:
                for m in MODES:
                    yield "local", group, r["input"], m, r[m]
    yield from ledger()
    # Full and head questions on applications drawn from published domain laws.
    for family in ("odd", "missing-zero", "feedback", "transformer", "shape122"):
        for n in range(6):
            b = "01" + FEATURES[family] + "0000" + "01110" * n + "10"
            fails = (family == "odd" and n >= 3 and n % 2 == 1) or (
                family == "missing-zero" and n == 0
            )
            for m in MODES:
                yield "application", family, b, m, "diverge" if fails else "halt"


def generate(out, church=lookup.CHURCH):
    out.mkdir(parents=True, exist_ok=True)
    with lookup.Index(church=church) as db:
        rows = list(atlas(db))
    write(out / "atlas.csv", list(rows[0]), rows)
    known = {}
    cases = []
    for panel_name, group, b, m, v in panel(rows):
        if (b, m) in known:
            if v != known[b, m]:
                raise ValueError((b, m, v, known[b, m]))
            continue
        known[b, m] = v
        cases.append(
            {
                "id": key(m + b).hex()[:16],
                "input": b,
                "mode": m,
                "panel": panel_name,
                "group": group,
                "reference": v,
            }
        )
    if len({r["id"] for r in cases}) != len(cases):
        raise ValueError("duplicate task ID")
    cases.sort(key=lambda r: r["id"])
    write(out / "reference.csv", list(cases[0]), cases)
    write(
        out / "tasks.csv",
        ["id", "input", "mode"],
        ({k: r[k] for k in ["id", "input", "mode"]} for r in cases),
    )
    print(
        "atlas",
        len(rows),
        len({r["input"] for r in rows}),
        "tasks",
        Counter((r["panel"], r["mode"], r["reference"]) for r in cases),
    )


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--out", type=Path, default=BASE)
    cli.add_argument("--church", type=Path, default=lookup.CHURCH)
    args = cli.parse_args()
    generate(args.out, args.church)
