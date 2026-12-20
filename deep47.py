"""Reproduce the selected 47-bit panel, its full proofs and exact costs. Note 102."""

import argparse
import csv
import gzip
import io
import json
import sys
from collections import Counter
from multiprocessing import Pool
from pathlib import Path

import blc
import branch_words
import call_table
import fixed_iterate
import normal_size
import survey
from nonerasing import nonerasing

OUT = Path(__file__).parent / "results/branches"
PANEL = OUT / "panel47.jsonl.gz"
COSTS = OUT / "costs47.csv"
ALGEBRA = OUT / "fixed47.json"


def normal(t):
    if type(t) == int:
        return True
    if len(t) == 1:
        return normal(t[0])
    return (type(t[0]) == int or len(t[0]) == 2) and all(map(normal, t))


def candidate(bits):
    if not bits.startswith("010001101000"):
        return False
    t = blc.parse(bits)
    return nonerasing(t) and normal(t[1])


def weak(t, limit=4096):
    env = ()
    stack = []
    steps = 0
    while True:
        if type(t) == int:
            t, env = env[t]
        elif len(t) == 2:
            t, x = t
            stack.append(env[x] if type(x) == int else (x, env))
        elif not stack:
            return steps
        elif steps == limit:
            return None
        else:
            steps += 1
            env = (stack.pop(),) + env
            t = t[0]


def select(lines):
    counts = Counter()
    for line in lines:
        x, w, h, *_ = line.split()
        if w == "-1":
            counts["no lambda"] += 1
        elif h != "-1":
            counts["rigid"] += 1
        else:
            counts["lambda only"] += 1
            if candidate(format(int(x, 16), "047b")):
                print(x)
    print(counts, file=sys.stderr)


def proof(bits):
    t = blc.parse(bits)
    return branch_words.search(t) or call_table.search(t, False, 90000)


def read_screen(path):
    rows = {}
    with open(path) as f:
        for line in f:
            x, *sig = line.split()
            s = format(int(x, 16), "047b")
            if s in rows or len(s) != 47 or len(sig) != 5:
                raise ValueError(line)
            rows[s] = list(map(int, sig))
    return dict(sorted(rows.items()))


def check(rows, write=False):
    counts = Counter()
    algebra = []
    stream = io.StringIO()
    costs = csv.writer(stream, lineterminator="\n")
    costs.writerow(
        "input weak head binders variable arguments total bits entries".split()
    )
    if len(rows) != 6321:
        raise ValueError("wrong panel length")
    for s, (sig, p) in rows.items():
        w, h, *_ = sig
        if (
            not candidate(s)
            or weak(blc.parse(s)) != w
            or (h != -1 and not 4096 < h <= 2000000)
        ):
            raise ValueError(s)
        counts["exposed"] += int(h != -1)
        if p:
            result = survey.check("full", s, p)
            counts[p["rule"]] += 1
        else:
            result = "unknown"
            counts[result] += 1
        law = fixed_iterate.search(blc.parse(s))
        if law:
            if survey.check("full", s, law) != result:
                raise ValueError(s)
            n, bits = fixed_iterate.size(law)
            algebra.append(dict(input=s, proof=law, iterations=n, bits=bits))
        if result == "halt":
            try:
                m = normal_size.stack(blc.parse(s), 100000, profile=True)
            except normal_size.Limit:
                costs.writerow([s, w] + [""] * 7)
                continue
            expect = (
                list(m.values())[:5] if m["head"] <= 2000000 else [m["weak"]] + [-1] * 4
            )
            if sig != expect:
                raise ValueError(s)
            if law and bits != m["bits"]:
                raise ValueError(s)
            costs.writerow([s, *m.values()])
            counts["measured"] += 1
    print(counts)
    symbolic = json.dumps(algebra, indent=2) + "\n"
    if write:
        data = "".join(
            json.dumps([s, *row], separators=(",", ":")) + "\n"
            for s, row in rows.items()
        )
        PANEL.write_bytes(gzip.compress(data.encode(), mtime=0))
        COSTS.write_text(stream.getvalue())
        ALGEBRA.write_text(symbolic)
    elif stream.getvalue() != COSTS.read_text() or symbolic != ALGEBRA.read_text():
        raise ValueError("cost discrepancy")


def main():
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument(
        "--select", action="store_true", help="filter a 4096-step screen on stdin"
    )
    cli.add_argument("--screen", help="compare against a two-million-step screen")
    cli.add_argument("--write", action="store_true", help="regenerate from --screen")
    cli.add_argument(
        "--search", action="store_true", help="repeat even failed searches"
    )
    cli.add_argument("-j", type=int, default=4)
    a = cli.parse_args()
    if a.select:
        return select(sys.stdin)
    if a.write:
        if not a.screen:
            cli.error("--write requires --screen")
        rows = {s: [sig, None] for s, sig in read_screen(a.screen).items()}
    else:
        with gzip.open(PANEL, "rt") as f:
            rows = {s: row for s, *row in map(json.loads, f)}
        if a.screen and read_screen(a.screen) != {s: r[0] for s, r in rows.items()}:
            raise ValueError("screen discrepancy")
    if a.write or a.search:
        with Pool(a.j) as pool:
            for s, p in zip(rows, pool.imap(proof, rows, chunksize=12)):
                if not a.write and p != rows[s][1]:
                    raise ValueError(s)
                rows[s][1] = p
    check(rows, a.write)


if __name__ == "__main__":
    main()
