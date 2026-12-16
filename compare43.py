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

import survey
from blc import parse

TOTAL = 840914719
FIRST = "fad490c909c63771a870cc4051ae6878eb935bd126d9666906ba4e0496095a6e"
SECOND = "1a06329b941ee923a05923aa21e3ef973af1988e450406bc306a58a254efebfd"
ROOT = Path(__file__).parent / "results"
TAGS = {"B", "BN", "BH", "BR", "BP", "BA", "BU", "BNR", "BI"}
PREFIXED = {"BS", "BInd", "BC", "BIx", "BT2"}


def bits(s):
    if len(s) != 43 or s.strip("01"):
        raise ValueError(f"expected 43 BLC bits, got {s!r}")
    return int(s, 2)


def encode(i):
    return f"{i:043b}"


def lambweh(path):
    """Read filter --classified output, sorted by the hex input field."""
    no, todo, methods = set(), set(), {}
    first, second = hashlib.sha256(), hashlib.sha256()
    counts = Counter()
    proofs = survey.load(ROOT / "full43.json.gz")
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
                goals = survey.goals(encode(i), "full")
                used.update(goals)
                verdict = survey.combine(goals, proofs)
                methods[i] = "+".join((proofs[b] or {}).get("rule", "?") for b in goals)
                if verdict == "diverge":
                    no.add(i)
                elif verdict == "unknown":
                    todo.add(i)
    if (first.hexdigest(), second.hexdigest()) != (FIRST, SECOND):
        raise ValueError("wrong census inventory or input sort order")
    if used != proofs.keys() or [counts[i] for i in range(9)] != [
        4645,
        67927,
        1448265,
        994621,
        343192,
        0,
        188755,
        82611,
        39405,
    ]:
        raise ValueError("wrong filter or proof coverage")
    with (ROOT / "full43-open.csv").open() as f:
        if todo != {bits(r["input"]) for r in csv.DictReader(f)}:
            raise ValueError("wrong Lambweh open list")
    if len(no) != 3161036 or len(todo) != 24 or no & todo:
        raise ValueError("wrong Lambweh full census")
    return no, todo, methods


def cert_id(fields):
    tag = fields[0]
    if tag in TAGS:
        return bits(fields[1])
    if tag in PREFIXED:
        return bits(fields[2])
    raise ValueError(f"unrecognized certificate type {tag}")


def limb(summary, certs):
    data = json.loads(summary.read_text())
    if (data["min_bits"], data["max_bits"], data["total_closed"]) != (43, 43, TOTAL):
        raise ValueError("requires a Limb census of exactly 43 bits")
    todo = {bits(b) for b in data["open_blc"]}
    for i in todo:
        parse(encode(i))
    no, positive = set(), set()
    with certs.open() as f:
        for line in f:
            if line.startswith("T "):
                continue
            fields = line.split(maxsplit=3)
            i = cert_id(fields)
            dest = positive if fields[0] == "BN" else no
            if i in dest or i in todo:
                raise ValueError(f"duplicate or open certificate {encode(i)}")
            dest.add(i)
    if (
        no & positive
        or len(no) != data["total_divergent"]
        or len(no) + len(positive) != data["cert_count"]
        or len(todo) != data["total_open"]
        or len(todo) != len(data["open_blc"])
        or TOTAL - len(no) - len(todo) != data["total_normal"]
    ):
        raise ValueError("inconsistent Limb counts or missing certificates")
    return no, todo


def extract(path, selected, output):
    """Keep all referenced tables, reindex and sort certificates by input."""
    tables, proofs = [], {}
    with path.open() as f:
        for line in f:
            if line.startswith("T "):
                tables.append(line)
                continue
            fields = line.split(maxsplit=3)
            i = cert_id(fields)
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


def compare(left, right, certs, out):
    ours, our_open, methods = left
    theirs, their_open = right
    conflicts = (ours ^ theirs) - our_open - their_open
    union = conflicts | our_open | their_open
    cert = extract(certs, union, out / "limb43-frontier.certs")
    counts = Counter()
    counts["normal", "normal"] = TOTAL - len(ours | theirs | union)
    counts["divergent", "divergent"] = len(ours & theirs)
    with (out / "coordination43.csv").open("w", newline="") as f:
        w = csv.writer(f, lineterminator="\n")
        w.writerow(
            ["blc", "lambweh_full", "limb_full", "lambweh_rule", "limb_cert", "action"]
        )
        for i in sorted(union):
            b = encode(i)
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
    if sum(counts.values()) != TOTAL:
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
    a = parser.parse_args()
    a.out.mkdir(exist_ok=True)
    compare(lambweh(a.classified), limb(a.summary, a.certs), a.certs, a.out)


if __name__ == "__main__":
    main()
