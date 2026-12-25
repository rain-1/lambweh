import Bounds.B25.Table
namespace BLC.Bound25
open Term
set_option maxRecDepth 100000
theorem s110 : all 23 4 1 (pf 23 17 1 (good 200 cert)) = true := by decide +kernel
theorem s111 : all 23 5 1 (pf 23 16 1 (good 200 cert)) = true := by decide +kernel
theorem s112 : all 23 6 1 (pf 23 15 1 (good 200 cert)) = true := by decide +kernel
theorem s113 : all 23 7 1 (pf 23 14 1 (good 200 cert)) = true := by decide +kernel
theorem s114 : all 23 8 1 (pf 23 13 1 (good 200 cert)) = true := by decide +kernel
end BLC.Bound25
