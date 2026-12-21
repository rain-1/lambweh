"""Reproduce the guided examples and emit all 92 two-bit neighbours. Note 146."""

import csv
import sys
from collections import Counter

import blc
import five_copies
import fixed_clock
import lookup
import neighbours
import normal_size

WRAPPER = "0100011010000001011100001111001011110001101010"
SHORT = "0100011010000110000111001011100011010"
CLOCK = blc.encode(fixed_clock.family(3))


def panel(db):
    for bits, _ in neighbours.neighbours(CLOCK):
        info = db.lookup(bits)
        row = {key: info[key] for key in ("head", "full")}
        row["input"] = bits
        row["flips"] = " ".join(
            str(i)
            for i, (a, b) in enumerate(zip(CLOCK, bits, strict=True), 1)
            if a != b
        )
        term = blc.parse(bits)
        if info["head"] == "halt":
            steps = info.get("head_steps")
            if steps is None:
                saved = info["head_clock"]
                assert saved["exp"] == 0 and saved["lower"] == saved["upper"]
                steps = saved["lower"]
            row["head_steps"] = steps
        if info["full"] == "halt":
            exact = normal_size.stack(term, profile=True)
            assert exact["weak"] == row["head_steps"]
            row["nf_bits"] = exact["bits"]
            row["normal_order_steps"] = exact["total"]
            if "normal_order_steps" in info:
                size, out = normal_size.trees(term, witness_bits=100000)
                assert (
                    size
                    == (info["nf_bits"], info["normal_order_steps"])
                    == (exact["bits"], exact["total"])
                )
                row["nf"] = blc.encode(out)
            else:
                # The only closed four-bit BLC term is the identity.
                assert exact["bits"] == 4
                row["nf"] = "0010"
        yield row


def check(db):
    assert db.lookup(WRAPPER)["head_steps"] == 2
    assert db.lookup(WRAPPER)["full"] == "diverge"
    assert db.lookup(SHORT)["head"] == "diverge"
    assert db.lookup("00" * 3 + neighbours.MYSTERY)["full"] == "unknown"
    assert db.lookup(blc.encode(five_copies.left(5)))["full"] == "halt"
    assert normal_size.stack(five_copies.left(2)) == (1441774, 127225)
    clock = db.lookup(CLOCK)
    assert clock["full"] == "halt"
    digits, first, last = fixed_clock.certify(3)
    interval = clock["head_clock"]
    assert digits == interval["digits"] == 2295533577842
    assert first == str(interval["lower"])[:20] == str(interval["upper"])[:20]
    assert last == interval["last20"]
    rows = list(panel(db))
    assert Counter((r["head"], r["full"]) for r in rows) == {
        ("diverge", "diverge"): 30,
        ("halt", "diverge"): 5,
        ("halt", "halt"): 57,
    }
    same = [r["normal_order_steps"] for r in rows if r.get("nf") == "000010"]
    assert (len(same), min(same), max(same)) == (18, 2, 141)
    return rows


if __name__ == "__main__":
    with lookup.Index(through50=True, swarm=None) as db:
        records = check(db)
    w = csv.DictWriter(
        sys.stdout,
        fieldnames=[
            "input",
            "flips",
            "head",
            "head_steps",
            "full",
            "normal_order_steps",
            "nf_bits",
            "nf",
        ],
        lineterminator="\n",
    )
    w.writeheader()
    w.writerows(records)
