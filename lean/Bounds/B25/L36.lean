import Bounds.B25.Table
namespace BLC.Bound25
open Term
set_option maxRecDepth 100000
theorem s155 : all 23 13 1 (pf 23 7 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s156 : all 23 14 1 (pf 23 6 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s157 : all 23 15 1 (pf 23 5 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s158 : all 23 16 1 (pf 23 4 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s159 : all 23 17 1 (pf 23 3 1 (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound25
