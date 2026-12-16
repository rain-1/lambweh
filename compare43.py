"""Compare two exhaustive BLC full-normalization runs by ORIGINAL input.

The large common positive class is implicit. Require complete inventories of
negative and missing decisions and disjointness of those classes in each run.
Limb certificate *validation* lives in its Lean checker, not in this join.
"""

import argparse
import csv
import hashlib
import json
from collections import Counter
from pathlib import Path
from typing import NamedTuple

import survey
from blc import parse

TOTAL = 840914719
FIRST = "fad490c909c63771a870cc4051ae6878eb935bd126d9666906ba4e0496095a6e"
SECOND = "1a06329b941ee923a05923aa21e3ef973af1988e450406bc306a58a254efebfd"
ROOT = Path(__file__).parent / "results"
TAGS = {"B", "BN", "BH", "BR", "BP", "BA", "BU", "BNR", "BI"}
PREFIXED = {"BS", "BInd", "BC", "BIx", "BT2"}


class Census(NamedTuple):
    width: int
    total: int
    first: str
    second: str
    buckets: tuple
    divergent: int
    unresolved: int


C43 = Census(
    43,
    TOTAL,
    FIRST,
    SECOND,
    (4645, 67927, 1448265, 994621, 343192, 0, 188755, 82611, 39405),
    3161036,
    24,
)
C44 = Census(
    44,
    1573331752,
    "3fe936b5415a8df2a89114d87a599920cc564addfc526488749d538bcb61603c",
    "8f0b966344aa9935a4f79d9a864c8a28ace56f0dce9ee7b9e3837b6a2ae5faa0",
    (12066, 131932, 2863202, 1992133, 672242, 0, 361004, 166684, 78863),
    6257526,
    60,
)


def bits(s, c=C43):
    if len(s) != c.width or s.strip("01"):
        raise ValueError(f"expected {c.width} BLC bits, got {s!r}")
    return int(s, 2)


def encode(i, c=C43):
    return f"{i:0{c.width}b}"


def lambweh(path, c=C43):
    """Read filter --classified output, sorted by the hex input field."""
    no, todo, methods = set(), set(), {}
    first, second = hashlib.sha256(), hashlib.sha256()
    counts = Counter()
    proofs = survey.load(ROOT / f"full{c.width}.json.gz")
    used = set()
    with path.open("rb") as f:
        for line in f:
            hx, raw = line.split()
            i, code = int(hx, 16), int(raw)
            first.update(hx + b"\n")
            counts[code] += 1
            if code > 1:
                no.add(i)
            elif code == 1:
                second.update(hx + b"\n")
                goals = survey.goals(encode(i, c), "full")
                used.update(goals)
                verdict = survey.combine(goals, proofs)
                methods[i] = "+".join((proofs[b] or {}).get("rule", "?") for b in goals)
                if verdict == "diverge":
                    no.add(i)
                elif verdict == "unknown":
                    todo.add(i)
    if (first.hexdigest(), second.hexdigest()) != (c.first, c.second):
        raise ValueError("wrong census inventory or input sort order")
    if used != proofs.keys() or tuple(counts[i] for i in range(9)) != c.buckets:
        raise ValueError("wrong filter or proof coverage")
    with (ROOT / f"full{c.width}-open.csv").open() as f:
        if todo != {bits(r["input"], c) for r in csv.DictReader(f)}:
            raise ValueError("wrong Lambweh open list")
    if len(no) != c.divergent or len(todo) != c.unresolved or no & todo:
        raise ValueError("wrong Lambweh full census")
    return no, todo, methods


def cert_id(fields, c=C43):
    tag = fields[0]
    if tag in TAGS:
        return bits(fields[1], c)
    if tag in PREFIXED:
        return bits(fields[2], c)
    raise ValueError(f"unrecognized certificate type {tag}")


def limb(summary, certs, c=C43):
    data = json.loads(summary.read_text())
    if (data["min_bits"], data["max_bits"], data["total_closed"]) != (
        c.width,
        c.width,
        c.total,
    ):
        raise ValueError(f"requires a Limb census of exactly {c.width} bits")
    todo = {bits(b, c) for b in data["open_blc"]}
    for i in todo:
        parse(encode(i, c))
    no, positive = set(), set()
    with certs.open() as f:
        for line in f:
            if line.startswith("T "):
                continue
            fields = line.split(maxsplit=3)
            i = cert_id(fields, c)
            dest = positive if fields[0] == "BN" else no
            if i in dest or i in todo:
                raise ValueError(f"duplicate or open certificate {encode(i, c)}")
            dest.add(i)
    if (
        no & positive
        or len(no) != data["total_divergent"]
        or len(no) + len(positive) != data["cert_count"]
        or len(todo) != data["total_open"]
        or len(todo) != len(data["open_blc"])
        or c.total - len(no) - len(todo) != data["total_normal"]
    ):
        raise ValueError("inconsistent Limb counts or missing certificates")
    return no, todo


def extract(path, selected, output, c=C43):
    """Keep all referenced tables, reindex and sort certificates by input."""
    tables, proofs = [], {}
    with path.open() as f:
        for line in f:
            if line.startswith("T "):
                tables.append(line)
                continue
            fields = line.split(maxsplit=3)
            i = cert_id(fields, c)
            if i in selected:
                proofs[i] = line.split()
    pool = {}
    for _, fields in sorted(proofs.items()):
        if fields[0] == "B" and not fields[3].startswith("-"):
            idx = int(fields[3])
            if not 0 <= idx < len(tables):
                raise ValueError("bad table reference")
            fields[3] = str(pool.setdefault(idx, len(pool)))
    with output.open("w") as f:
        f.writelines(tables[i] for i in pool)
        for i in sorted(proofs):
            print(*proofs[i], file=f)
    return {i: p[0] for i, p in proofs.items()}


def outcome(i, no, todo):
    return "open" if i in todo else "divergent" if i in no else "normal"


def compare(left, right, certs, out, c=C43):
    ours, our_open, methods = left
    theirs, their_open = right
    conflicts = (ours ^ theirs) - our_open - their_open
    union = conflicts | our_open | their_open
    cert = extract(certs, union, out / f"limb{c.width}-frontier.certs", c)
    counts = Counter()
    counts["normal", "normal"] = c.total - len(ours | theirs | union)
    counts["divergent", "divergent"] = len(ours & theirs)
    with (out / f"coordination{c.width}.csv").open("w", newline="") as f:
        w = csv.writer(f, lineterminator="\n")
        w.writerow(
            ["blc", "lambweh_full", "limb_full", "lambweh_rule", "limb_cert", "action"]
        )
        for i in sorted(union):
            b = encode(i, c)
            parse(b)
            x, y = outcome(i, ours, our_open), outcome(i, theirs, their_open)
            counts[x, y] += 1
            if i in conflicts:
                action = "investigate"
            elif x == y:
                action = "open_both"
            elif y == "open":
                action = "share_lambweh"
            else:
                action = "check_limb"
            w.writerow([b, x, y, methods.get(i, "early_pass"), cert.get(i, ""), action])
    if sum(counts.values()) != c.total:
        raise ValueError("comparison does not cover the census")
    print("Lambweh, Limb, programs")
    for k, v in sorted(counts.items()):
        print(*k, v)
    print(len(cert), "frontier certificates extracted")
    if conflicts:
        raise ValueError(f"{len(conflicts)} contradictory decisions")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("classified", type=Path)
    parser.add_argument("summary", type=Path)
    parser.add_argument("certs", type=Path)
    parser.add_argument("out", type=Path)
    parser.add_argument("--bits", type=int, choices=(43, 44), default=43)
    a = parser.parse_args()
    c = C44 if a.bits == 44 else C43
    a.out.mkdir(exist_ok=True)
    compare(lambweh(a.classified, c), limb(a.summary, a.certs, c), a.certs, a.out, c)


if __name__ == "__main__":
    main()
