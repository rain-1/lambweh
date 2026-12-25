import Bounds.B25.Table
namespace BLC.Bound25
open Term
set_option maxRecDepth 100000
theorem s28 : all 20 9 2 (pf 20 9 2 (good 200 cert)) = true := by decide +kernel
theorem s29 : all 20 10 2 (pf 20 8 2 (good 200 cert)) = true := by decide +kernel
theorem s30 : all 20 11 2 (pf 20 7 2 (good 200 cert)) = true := by decide +kernel
theorem s31 : all 20 12 2 (pf 20 6 2 (good 200 cert)) = true := by decide +kernel
theorem s32 : all 20 13 2 (pf 20 5 2 (good 200 cert)) = true := by decide +kernel
theorem s33 : all 20 14 2 (pf 20 4 2 (good 200 cert)) = true := by decide +kernel
theorem s34 : all 20 15 2 (pf 20 3 2 (good 200 cert)) = true := by decide +kernel
end BLC.Bound25
