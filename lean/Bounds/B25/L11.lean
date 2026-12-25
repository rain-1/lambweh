import Bounds.B25.Table
namespace BLC.Bound25
open Term
set_option maxRecDepth 100000
theorem s40 : all 21 4 2 (pf 21 15 2 (good 200 cert)) = true := by decide +kernel
theorem s41 : all 21 5 2 (pf 21 14 2 (good 200 cert)) = true := by decide +kernel
theorem s42 : all 21 6 2 (pf 21 13 2 (good 200 cert)) = true := by decide +kernel
theorem s43 : all 21 7 2 (pf 21 12 2 (good 200 cert)) = true := by decide +kernel
theorem s44 : all 21 8 2 (pf 21 11 2 (good 200 cert)) = true := by decide +kernel
theorem s45 : all 21 9 2 (pf 21 10 2 (good 200 cert)) = true := by decide +kernel
theorem s46 : all 21 10 2 (pf 21 9 2 (good 200 cert)) = true := by decide +kernel
end BLC.Bound25
