import Bounds.B31.Table
namespace BLC.Bound31
open Term
set_option maxRecDepth 100000
theorem s1780 : all 29 2 1 (pf 29 24 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s1781 : all 29 3 1 (pf 29 23 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s1782 : all 28 2 2 (pl (pf 29 22 1 (pl (good 200 cert)))) = true := by decide +kernel
theorem s1784 : all 29 5 1 (pf 29 21 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s1785 : all 28 4 2 (pl (pf 29 20 1 (pl (good 200 cert)))) = true := by decide +kernel
theorem s1786 : all 28 2 1 (pf 28 2 1 (pf 29 20 1 (pl (good 200 cert)))) = true := by decide +kernel
theorem s1788 : all 29 7 1 (pf 29 19 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s1789 : all 29 8 1 (pf 29 18 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s1790 : all 29 9 1 (pf 29 17 1 (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound31
