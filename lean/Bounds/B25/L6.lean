import Bounds.B25.Table
namespace BLC.Bound25
open Term
set_option maxRecDepth 100000
theorem s21 : all 20 2 2 (pf 20 16 2 (good 200 cert)) = true := by decide +kernel
theorem s22 : all 20 3 2 (pf 20 15 2 (good 200 cert)) = true := by decide +kernel
theorem s23 : all 20 4 2 (pf 20 14 2 (good 200 cert)) = true := by decide +kernel
theorem s24 : all 20 5 2 (pf 20 13 2 (good 200 cert)) = true := by decide +kernel
theorem s25 : all 20 6 2 (pf 20 12 2 (good 200 cert)) = true := by decide +kernel
theorem s26 : all 20 7 2 (pf 20 11 2 (good 200 cert)) = true := by decide +kernel
theorem s27 : all 20 8 2 (pf 20 10 2 (good 200 cert)) = true := by decide +kernel
end BLC.Bound25
