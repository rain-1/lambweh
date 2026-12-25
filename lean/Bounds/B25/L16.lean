import Bounds.B25.Table
namespace BLC.Bound25
open Term
set_option maxRecDepth 100000
theorem s63 : all 21 9 2 (pf 21 9 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s64 : all 21 10 2 (pf 21 8 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s65 : all 21 11 2 (pf 21 7 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s66 : all 21 12 2 (pf 21 6 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s67 : all 21 13 2 (pf 21 5 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s68 : all 21 14 2 (pf 21 4 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s69 : all 21 15 2 (pf 21 3 2 (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound25
