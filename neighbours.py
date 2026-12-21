"""Nearest closed BLC terms of the same length, with census annotations. Note 141."""

import argparse
import csv
import sys
from itertools import combinations, product

import blc
import closures
import lookup
import normal_size

MYSTERY = "01000110100001100110000111000000111100111010"
FIELDS = [
    "input",
    "variant",
    "flips",
    "head",
    "head_steps",
    "full",
    "normal_order_steps",
    "nf_bits",
    "always",
    "church_rule",
]


def neighbours(bits):
    blc.parse(bits)
    n = len(bits)
    for i, j in combinations(range(n), 2):
        word = int(bits, 2) ^ (1 << (n - 1 - i)) ^ (1 << (n - 1 - j))
        b = format(word, f"0{n}b")
        try:
            blc.parse(b)
        except ValueError:
            continue
        yield b, ""


def cores():
    old = blc.encode((2, (1, 0)))
    if not MYSTERY.endswith(old):
        raise ValueError("unexpected core")
    for a, b, c in product(range(4), repeat=3):
        if a + b + c == 3:
            label = "".join("wzyx"[i] for i in [a, b, c])
            yield MYSTERY[: -len(old)] + blc.encode((a, (b, c))), label


def annotate(index, source, bits, label):
    t = blc.parse(bits)
    info = index.lookup(bits)
    row = {key: info[key] for key in ("head", "full", "always")}
    row.update(
        input=bits,
        variant=label,
        church_rule=info.get("rule", ""),
        flips=" ".join(
            str(i)
            for i, (a, b) in enumerate(zip(source, bits, strict=True), 1)
            if a != b
        ),
    )
    if row["head"] == "halt":
        h = closures.count_steps(t, 20000)
        if h and h[0].bit_length() <= 12000:
            row["head_steps"] = h[0]
    if row["full"] == "halt":
        try:
            size = normal_size.stack(t, 20000)
        except (normal_size.Limit, RecursionError):
            return row
        if size and max(size.bits, size.steps).bit_length() <= 12000:
            row.update(normal_order_steps=size.steps, nf_bits=size.bits)
    return row


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("bits", nargs="?", default=MYSTERY)
    cli.add_argument(
        "--cores",
        action="store_true",
        help="vary the last three indices of the 44-bit holdout",
    )
    args = cli.parse_args()
    if args.cores and args.bits != MYSTERY:
        cli.error("--cores requires the 44-bit holdout")
    if len(args.bits) > 44:
        cli.error("the complete census index currently covers through 44 bits")
    variants = cores() if args.cores else neighbours(args.bits)
    with lookup.Index() as db:
        writer = csv.DictWriter(sys.stdout, fieldnames=FIELDS, lineterminator="\n")
        writer.writeheader()
        for bits, label in variants:
            writer.writerow(annotate(db, args.bits, bits, label))
