import Bounds.B27.Table
namespace BLC.Bound27
open Term
set_option maxRecDepth 100000
theorem s30 : all 20 11 3 (pf 20 7 3 (good 200 cert)) = true := by decide +kernel
theorem s31 : all 20 12 3 (pf 20 6 3 (good 200 cert)) = true := by decide +kernel
theorem s32 : all 20 13 3 (pf 20 5 3 (good 200 cert)) = true := by decide +kernel
theorem s33 : all 20 14 3 (pf 20 4 3 (good 200 cert)) = true := by decide +kernel
theorem s34 : all 20 15 3 (pf 20 3 3 (good 200 cert)) = true := by decide +kernel
theorem s35 : all 20 16 3 (pf 20 2 3 (good 200 cert)) = true := by decide +kernel
end BLC.Bound27
