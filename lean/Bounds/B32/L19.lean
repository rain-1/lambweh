import Bounds.B32.Table
namespace BLC.Bound32
open Term
set_option maxRecDepth 100000
theorem s1786 : all 29 2 1 (pf 29 25 1 (good 500 cert)) = true := by decide +kernel
theorem s1787 : all 29 3 1 (pf 29 24 1 (good 500 cert)) = true := by decide +kernel
theorem s1788 : all 28 2 2 (pl (pf 29 23 1 (good 500 cert))) = true := by decide +kernel
theorem s1790 : all 28 3 2 (pl (pf 29 22 1 (good 500 cert))) = true := by decide +kernel
theorem s1792 : all 28 4 2 (pl (pf 29 21 1 (good 500 cert))) = true := by decide +kernel
theorem s1793 : all 28 2 1 (pf 28 2 1 (pf 29 21 1 (good 500 cert))) = true := by decide +kernel
theorem s1795 : all 29 7 1 (pf 29 20 1 (good 500 cert)) = true := by decide +kernel
theorem s1796 : all 28 6 2 (pl (pf 29 19 1 (good 500 cert))) = true := by decide +kernel
theorem s1797 : all 28 2 1 (pf 28 4 1 (pf 29 19 1 (good 500 cert))) = true := by decide +kernel
theorem s1798 : all 28 3 1 (pf 28 3 1 (pf 29 19 1 (good 500 cert))) = true := by decide +kernel
theorem s1799 : all 28 4 1 (pf 28 2 1 (pf 29 19 1 (good 500 cert))) = true := by decide +kernel
theorem s1801 : all 29 9 1 (pf 29 18 1 (good 500 cert)) = true := by decide +kernel
theorem s1802 : all 28 8 2 (pl (pf 29 17 1 (good 500 cert))) = true := by decide +kernel
theorem s1803 : all 28 2 1 (pf 28 6 1 (pf 29 17 1 (good 500 cert))) = true := by decide +kernel
theorem s1804 : all 28 3 1 (pf 28 5 1 (pf 29 17 1 (good 500 cert))) = true := by decide +kernel
theorem s1805 : all 28 4 1 (pf 28 4 1 (pf 29 17 1 (good 500 cert))) = true := by decide +kernel
theorem s1806 : all 28 5 1 (pf 28 3 1 (pf 29 17 1 (good 500 cert))) = true := by decide +kernel
theorem s1807 : all 28 6 1 (pf 28 2 1 (pf 29 17 1 (good 500 cert))) = true := by decide +kernel
end BLC.Bound32
