import Bounds.B26.Table
namespace BLC.Bound26
open Term
set_option maxRecDepth 100000
theorem s21 : all 20 2 3 (pf 20 16 3 (good 200 cert)) = true := by decide +kernel
theorem s22 : all 20 3 3 (pf 20 15 3 (good 200 cert)) = true := by decide +kernel
theorem s23 : all 20 4 3 (pf 20 14 3 (good 200 cert)) = true := by decide +kernel
theorem s24 : all 20 5 3 (pf 20 13 3 (good 200 cert)) = true := by decide +kernel
theorem s25 : all 20 6 3 (pf 20 12 3 (good 200 cert)) = true := by decide +kernel
theorem s26 : all 20 7 3 (pf 20 11 3 (good 200 cert)) = true := by decide +kernel
theorem s27 : all 20 8 3 (pf 20 10 3 (good 200 cert)) = true := by decide +kernel
theorem s28 : all 20 9 3 (pf 20 9 3 (good 200 cert)) = true := by decide +kernel
theorem s29 : all 20 10 3 (pf 20 8 3 (good 200 cert)) = true := by decide +kernel
theorem s30 : all 20 11 3 (pf 20 7 3 (good 200 cert)) = true := by decide +kernel
end BLC.Bound26
