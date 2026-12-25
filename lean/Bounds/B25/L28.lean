import Bounds.B25.Table
namespace BLC.Bound25
open Term
set_option maxRecDepth 100000
theorem s115 : all 23 9 1 (pf 23 12 1 (good 200 cert)) = true := by decide +kernel
theorem s116 : all 23 10 1 (pf 23 11 1 (good 200 cert)) = true := by decide +kernel
theorem s117 : all 23 11 1 (pf 23 10 1 (good 200 cert)) = true := by decide +kernel
theorem s118 : all 23 12 1 (pf 23 9 1 (good 200 cert)) = true := by decide +kernel
theorem s119 : all 23 13 1 (pf 23 8 1 (good 200 cert)) = true := by decide +kernel
theorem s120 : all 23 14 1 (pf 23 7 1 (good 200 cert)) = true := by decide +kernel
theorem s121 : all 23 15 1 (pf 23 6 1 (good 200 cert)) = true := by decide +kernel
end BLC.Bound25
