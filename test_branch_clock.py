import unittest

import branch_clock as clock
from blc import parse
from test_box_cycle import FORWARD, REVERSE


class BranchClock(unittest.TestCase):
    def test_family(self):
        self.assertIsNone(clock.inspect(parse(REVERSE)))

    def test_gaps(self):
        with self.assertRaises(ValueError):
            clock.gap(17)
        sizes = clock.lengths()
        self.assertEqual(sizes["P0"], 4659957875290)
        for i in range(17):
            self.assertEqual(sizes[f"P{i+1}"], 3*sizes[f"P{i}"] + 2*clock.gap(i))
        self.assertEqual(sizes["P16"], 200871492341599486564)

    def test_replay(self):
        stats = clock.inspect(parse(FORWARD))
        self.assertEqual(stats["heads"], 17673975090637586378138942443678802567567380302136307)
        self.assertEqual(stats["beta"], 541048969023916557618361833013983502146437585043959963)
        self.assertEqual(stats["paired_ticks"], 602614477037602495654)
        self.assertEqual(stats["exceptions_p16"], 2)
        self.assertEqual(stats["events_p16"], 759697)
        self.assertEqual(stats["variants"], 117)
