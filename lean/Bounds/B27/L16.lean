import Bounds.B27.Table
namespace BLC.Bound27
open Term
set_option maxRecDepth 100000
theorem s111 : all 23 5 2 (pf 23 16 2 (good 200 cert)) = true := by decide +kernel
theorem s112 : all 23 6 2 (pf 23 15 2 (good 200 cert)) = true := by decide +kernel
theorem s113 : all 23 7 2 (pf 23 14 2 (good 200 cert)) = true := by decide +kernel
theorem s114 : all 23 8 2 (pf 23 13 2 (good 200 cert)) = true := by decide +kernel
theorem s115 : all 23 9 2 (pf 23 12 2 (good 200 cert)) = true := by decide +kernel
theorem s116 : all 23 10 2 (pf 23 11 2 (good 200 cert)) = true := by decide +kernel
theorem s117 : all 23 11 2 (pf 23 10 2 (good 200 cert)) = true := by decide +kernel
theorem s118 : all 23 12 2 (pf 23 9 2 (good 200 cert)) = true := by decide +kernel
theorem s119 : all 23 13 2 (pf 23 8 2 (good 200 cert)) = true := by decide +kernel
end BLC.Bound27
