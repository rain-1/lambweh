import Bounds.B29.Table
namespace BLC.Bound29
open Term
set_option maxRecDepth 100000
theorem s98 : all 22 9 4 (pf 22 10 4 (pl (good 200 cert))) = true := by decide +kernel
theorem s99 : all 22 10 4 (pf 22 9 4 (pl (good 200 cert))) = true := by decide +kernel
theorem s100 : all 22 11 4 (pf 22 8 4 (pl (good 200 cert))) = true := by decide +kernel
theorem s101 : all 22 12 4 (pf 22 7 4 (pl (good 200 cert))) = true := by decide +kernel
theorem s102 : all 22 13 4 (pf 22 6 4 (pl (good 200 cert))) = true := by decide +kernel
theorem s103 : all 22 14 4 (pf 22 5 4 (pl (good 200 cert))) = true := by decide +kernel
theorem s104 : all 22 15 4 (pf 22 4 4 (pl (good 200 cert))) = true := by decide +kernel
theorem s105 : all 22 16 4 (pf 22 3 4 (pl (good 200 cert))) = true := by decide +kernel
theorem s106 : all 22 17 4 (pf 22 2 4 (pl (good 200 cert))) = true := by decide +kernel
theorem s108 : all 23 2 3 (pf 23 19 3 (good 200 cert)) = true := by decide +kernel
theorem s109 : all 23 3 3 (pf 23 18 3 (good 200 cert)) = true := by decide +kernel
theorem s110 : all 23 4 3 (pf 23 17 3 (good 200 cert)) = true := by decide +kernel
theorem s111 : all 23 5 3 (pf 23 16 3 (good 200 cert)) = true := by decide +kernel
theorem s112 : all 23 6 3 (pf 23 15 3 (good 200 cert)) = true := by decide +kernel
theorem s113 : all 23 7 3 (pf 23 14 3 (good 200 cert)) = true := by decide +kernel
theorem s114 : all 23 8 3 (pf 23 13 3 (good 200 cert)) = true := by decide +kernel
end BLC.Bound29
