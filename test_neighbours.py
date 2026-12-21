import csv
import unittest
from pathlib import Path

import blc
import lookup
import neighbours
import normal_size


class Neighbours(unittest.TestCase):
    def test_distance(self):
        for n in range(4, 17):
            valid = {blc.encode(t) for t in blc.generate("bits", n)}
            for b in sorted(valid)[:3]:
                self.assertEqual(b.count("0") % 2, 1)
                expected = {
                    x
                    for x in valid
                    if sum(a != c for a, c in zip(x, b, strict=True)) == 2
                }
                self.assertEqual({x for x, _ in neighbours.neighbours(b)}, expected)

    def test_tables(self):
        source = neighbours.MYSTERY
        with lookup.Index() as db:
            for name, rows, n in [
                ("near44", neighbours.neighbours(source), 51),
                ("cores44", neighbours.cores(), 10),
            ]:
                with Path(f"results/{name}.csv").open() as f:
                    records = list(csv.DictReader(f))
                self.assertEqual(len(records), n)
                for record, (bits, label) in zip(records, rows, strict=True):
                    row = neighbours.annotate(db, source, bits, label)
                    for key in neighbours.FIELDS:
                        if not db.church and key in ("always", "church_rule"):
                            continue
                        self.assertEqual(str(row.get(key, "")), record[key])
                    t = blc.parse(bits)
                    if record["head"] == "halt":
                        self.assertEqual(blc.run(t).steps, int(record["head_steps"]))
                    if record["full"] == "halt":
                        self.assertEqual(
                            normal_size.trees(t),
                            (int(record["nf_bits"]), int(record["normal_order_steps"])),
                        )
