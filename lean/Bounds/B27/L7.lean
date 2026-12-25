import Bounds.B27.Table
namespace BLC.Bound27
open Term
set_option maxRecDepth 100000
theorem s49 : all 21 13 3 (pf 21 6 3 (good 200 cert)) = true := by decide +kernel
theorem s50 : all 21 14 3 (pf 21 5 3 (good 200 cert)) = true := by decide +kernel
theorem s51 : all 21 15 3 (pf 21 4 3 (good 200 cert)) = true := by decide +kernel
theorem s52 : all 21 16 3 (pf 21 3 3 (good 200 cert)) = true := by decide +kernel
theorem s53 : all 21 17 3 (pf 21 2 3 (good 200 cert)) = true := by decide +kernel
end BLC.Bound27
