import unittest

import sweep_graph as sg


class Families(unittest.TestCase):
    def test_head(self):
        for b, cert, kind in [
            (
                "0100010101101010001100000011100111001011011010",
                [1, 6, -1, 0, 3, 0],
                "family",
            ),
            (
                "010001101000010101100000101000000101101101110",
                [1, 6, -1, 2, 3, 3],
                "induction",
            ),
        ]:
            self.assertEqual(sg.verify(b, cert), (kind, True))
            self.assertEqual(sg.discover(b), cert)
            with self.assertRaises(ValueError):
                sg.verify(b, [0, 0, *cert[2:]])

    def test_under_lambda(self):
        b = "0100010101101010001100000011100111001011011010"
        self.assertEqual(sg.verify("00" + b, [2, 6, -1, 0, 3, 0]), ("family", False))
        x = "010001101000010101100000101000000101101101110"
        self.assertEqual(sg.verify("00" + x, [2, 6, -1, 2, 3, 3]), ("induction", False))

    def test_erased(self):
        d = "00011010"
        self.assertIsNone(sg.discover("01" + "000010" + "01" + d + d))
