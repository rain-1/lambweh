import Bounds.B31.Table
namespace BLC.Bound31
open Term
set_option maxRecDepth 100000
theorem s2040 : all 27 17 4 (pf 27 4 4 (pl (pl (pl (pl (good 200 cert)))))) = true := by decide +kernel
theorem s2041 : all 27 18 4 (pf 27 3 4 (pl (pl (pl (pl (good 200 cert)))))) = true := by decide +kernel
theorem s2042 : all 27 19 4 (pf 27 2 4 (pl (pl (pl (pl (good 200 cert)))))) = true := by decide +kernel
theorem s2044 : all 28 2 3 (pf 28 21 3 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s2045 : all 28 3 3 (pf 28 20 3 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s2046 : all 28 19 3 (pa (.var 2) (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s2047 : all 27 2 4 (pl (pf 28 19 3 (pl (pl (pl (good 200 cert)))))) = true := by decide +kernel
theorem s2049 : all 28 5 3 (pf 28 18 3 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s2050 : all 28 6 3 (pf 28 17 3 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s2051 : all 28 7 3 (pf 28 16 3 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s2052 : all 28 8 3 (pf 28 15 3 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s2053 : all 28 9 3 (pf 28 14 3 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s2054 : all 28 10 3 (pf 28 13 3 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s2055 : all 28 11 3 (pf 28 12 3 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s2056 : all 28 12 3 (pf 28 11 3 (pl (pl (pl (good 200 cert))))) = true := by decide +kernel
end BLC.Bound31
