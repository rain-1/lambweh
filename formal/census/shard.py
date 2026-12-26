"""Build the Lean input from untrusted Limb searches and check the legacy census."""

import argparse
import contextlib
import json
from collections import Counter
from pathlib import Path

H = "01000110100001100110000111000000111100111010"
TOWER = "0100010110000110000110110100000011100111010"
STEPS = "r,r0,r,r1,r1,r10,r100,r,r,r0,r0,r,r1,r"


def source(line):
    tokens = line.split(" ", 3)
    key = tokens[1] if tokens[1].startswith("0") else tokens[2]
    if not (4 <= len(key) <= 44 and not set(key) - {"0", "1"}):
        raise ValueError(line[:130])
    return key


def core(bits):
    # The first non-binder constructor has to be application.
    i = bits.index("1") - 1
    if i < 0 or i % 2:
        raise ValueError(bits)
    return len(bits) - i


def run(args):
    from panel import census

    n = args.length
    expected = json.loads(Path(f"census{n}.json").read_text())
    assert expected["min_bits"] == expected["max_bits"] == n
    opened = Path(f"open{n}.bits").read_text().split()
    extra = args.extra.read_text().splitlines(keepends=True) if args.extra else []
    extra_tables = [line for line in extra if line.startswith("T ")]
    extra = [line for line in extra if not line.startswith("T ")]
    assert sorted(opened) == sorted(
        ([H] if n == 44 else []) + [source(x) for x in extra]
    )
    negative = set()
    for path in args.negative:
        with path.open() as f:
            for line in f:
                b = line.strip()
                if len(b) % 2 == n % 2:
                    negative.add(int(b, 2))

    # Keys all have the same padded size in this comparison.
    records = set()
    unknown = []
    statuses = Counter()
    for i, status in census(args.db, n):
        statuses[status] += 1
        if status in (1, 2):
            records.add(i)
        elif status == 3:
            unknown.append(format(i, f"0{n}b"))
        else:
            raise ValueError(status)
    assert unknown == ([H] if n == 44 else [])
    assert len(records) == expected["total_divergent"] + len(extra)
    assert expected["total_open"] == len(unknown) + len(extra)
    assert (
        len(records) + len(unknown) + expected["total_normal"]
        == expected["total_closed"]
    )
    assert negative <= records

    counts = Counter()
    tags = Counter()
    kept = Counter()
    lifted = []
    args.out.mkdir(exist_ok=True)
    with contextlib.ExitStack() as stack:
        files = {
            k: stack.enter_context((args.out / f"{k}.certs").open("w"))
            for k in range(n % 2, n + 1, 2)
        }
        tables = []
        with open(f"limb{n}.certs") as f:
            for line in f:
                if line.startswith("T "):
                    tables.append(line)
                    continue
                tag = line.partition(" ")[0]
                bits = source(line)
                if tag == "BIP" and len(bits) == n - 2:
                    # The pinned Rust emitter drops this outer lambda. Require
                    # both a matching legacy key and a new Lean wrapper proof.
                    line = f"BW 00{bits} - 0 {line}"
                    lifted.append(line.strip())
                    bits, tag = source(line), "BW"
                if len(bits) != n:
                    raise ValueError(bits)
                x = int(bits, 2)
                records.remove(x)  # Reject both extra and duplicated witnesses.
                tags[tag] += 1
                if x not in negative:
                    continue
                negative.remove(x)
                k = core(bits)
                if not counts[k]:
                    files[k].writelines(tables)
                files[k].write(line)
                counts[k] += 1
                kept[tag] += 1
        reset = set()
        for line in extra:
            bits = source(line)
            x = int(bits, 2)
            records.remove(x)
            tags[line.split()[0]] += 1
            if x in negative:
                negative.remove(x)
                k = core(bits)
                if extra_tables and k not in reset:
                    files[k].write("Reset\n")
                    files[k].writelines(extra_tables)
                    reset.add(k)
                files[k].write(line)
                counts[k] += 1
                kept[line.split()[0]] += 1
        assert not records and not negative, (len(records), len(negative))
        positives = Counter()
        seen = set()
        with open("positive.certs") as f:
            for line in f:
                bits = source(line)
                if len(bits) % 2 == n % 2:
                    if bits in seen:
                        raise ValueError(bits)
                    seen.add(bits)
                    files[core(bits)].write(line)
                    positives[line.partition(" ")[0]] += 1
        if n == 43:
            files[core(TOWER)].write(f"Twos {TOWER} {STEPS}\n")
            positives["Twos"] += 1
    result = {
        "length": n,
        "closed": expected["total_closed"],
        "normal": expected["total_normal"],
        "divergent": expected["total_divergent"] + len(extra),
        "initially_open": opened,
        "lifted": lifted,
        "unknown": unknown,
        "old_statuses": statuses,
        "full_tags": tags,
        "tables": len(tables),
        "selected_negative": kept,
        "selected_positive": positives,
        "negative_by_core": counts,
    }
    Path(f"summary{n}.json").write_text(
        json.dumps(result, indent=2, sort_keys=True) + "\n"
    )
    print(n, "selected", sum(counts.values()), sum(positives.values()))


if __name__ == "__main__":
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("length", type=int, choices=[43, 44])
    p.add_argument("db", type=Path)
    p.add_argument("negative", type=Path, nargs="+")
    p.add_argument("--extra", type=Path)
    p.add_argument("--out", type=Path, default=Path("data"))
    run(p.parse_args())
