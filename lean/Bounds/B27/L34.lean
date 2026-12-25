import Bounds.B27.Table
namespace BLC.Bound27
open Term
set_option maxRecDepth 100000
theorem s227 : all 25 10 1 (pf 25 13 1 (good 200 cert)) = true := by decide +kernel
theorem s228 : all 25 11 1 (pf 25 12 1 (good 200 cert)) = true := by decide +kernel
theorem s229 : all 25 12 1 (pf 25 11 1 (good 200 cert)) = true := by decide +kernel
theorem s230 : all 25 13 1 (pf 25 10 1 (good 200 cert)) = true := by decide +kernel
theorem s231 : all 25 14 1 (pf 25 9 1 (good 200 cert)) = true := by decide +kernel
theorem s232 : all 25 15 1 (pf 25 8 1 (good 200 cert)) = true := by decide +kernel
theorem s233 : all 25 16 1 (pf 25 7 1 (good 200 cert)) = true := by decide +kernel
theorem s234 : all 25 17 1 (pf 25 6 1 (good 200 cert)) = true := by decide +kernel
end BLC.Bound27
