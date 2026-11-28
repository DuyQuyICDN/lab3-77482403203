"""Regression tests for the supplied shift-and-add reference model."""
import random
import sys
import unittest
from pathlib import Path

MODEL_DIR = Path(__file__).resolve().parents[1] / "sw" / "model"
sys.path.insert(0, str(MODEL_DIR))

from mul_model import mul_trace  # noqa: E402


class MulTraceTests(unittest.TestCase):
    def test_required_example_13_by_11(self):
        product, rows = mul_trace(13, 11, 4)
        self.assertEqual(product, 143)
        self.assertEqual(len(rows), 4)
        self.assertEqual(product, 13 * 11)

    def test_required_trace_case_3_by_0x8001(self):
        product, rows = mul_trace(3, 0x8001, 16)
        self.assertEqual(product, 0x18003)
        self.assertEqual(len(rows), 16)
        self.assertEqual(product, 3 * 0x8001)

    def test_unsigned_full_scale_boundary(self):
        product, rows = mul_trace(0xFFFF, 0xFFFF, 16)
        self.assertEqual(product, 0xFFFE0001)
        self.assertEqual(len(rows), 16)

    def test_deterministic_random_vectors_across_widths(self):
        rng = random.Random(0x1AB3)
        for width in (1, 2, 4, 8, 16):
            limit = 1 << width
            for _ in range(100):
                a = rng.randrange(limit)
                b = rng.randrange(limit)
                product, rows = mul_trace(a, b, width)
                self.assertEqual(product, a * b, (width, a, b))
                self.assertEqual(len(rows), width)
                for cnt, mplier, mcand, add, acc_before, acc_after in rows:
                    self.assertLess(cnt, width)
                    expected = acc_before + (mcand if (mplier & 1) else 0)
                    self.assertEqual(acc_after, expected)


if __name__ == "__main__":
    unittest.main()
