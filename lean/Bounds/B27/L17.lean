import Bounds.B27.Table
namespace BLC.Bound27
open Term
set_option maxRecDepth 100000
theorem s120 : all 23 14 2 (pf 23 7 2 (good 200 cert)) = true := by decide +kernel
theorem s121 : all 23 15 2 (pf 23 6 2 (good 200 cert)) = true := by decide +kernel
theorem s122 : all 23 16 2 (pf 23 5 2 (good 200 cert)) = true := by decide +kernel
theorem s123 : all 23 17 2 (pf 23 4 2 (good 200 cert)) = true := by decide +kernel
theorem s124 : all 23 18 2 (pf 23 3 2 (good 200 cert)) = true := by decide +kernel
end BLC.Bound27
