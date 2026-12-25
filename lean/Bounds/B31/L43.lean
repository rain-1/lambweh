import Bounds.B31.Table
namespace BLC.Bound31
open Term
set_option maxRecDepth 100000
theorem s2119 : all 28 3 3 (pl (pf 29 20 2 (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s2121 : all 29 19 2 (pa (.lam (.var 2)) (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s2122 : all 27 2 4 (pl (pl (pf 29 19 2 (pl (pl (good 200 cert)))))) = true := by decide +kernel
theorem s2124 : all 28 2 2 (pf 28 2 2 (pf 29 19 2 (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s2126 : all 29 7 2 (pf 29 18 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s2127 : all 28 6 3 (pl (pf 29 17 2 (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s2128 : all 28 2 2 (pf 28 4 2 (pf 29 17 2 (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s2129 : all 28 3 2 (pf 28 3 2 (pf 29 17 2 (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s2130 : all 28 4 2 (pf 28 2 2 (pf 29 17 2 (pl (pl (good 200 cert))))) = true := by decide +kernel
theorem s2132 : all 29 9 2 (pf 29 16 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s2133 : all 29 10 2 (pf 29 15 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s2134 : all 29 11 2 (pf 29 14 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s2135 : all 29 12 2 (pf 29 13 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s2136 : all 29 13 2 (pf 29 12 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s2137 : all 29 14 2 (pf 29 11 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s2138 : all 29 15 2 (pf 29 10 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s2139 : all 29 16 2 (pf 29 9 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
end BLC.Bound31
