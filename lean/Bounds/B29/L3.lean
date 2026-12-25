import Bounds.B29.Table
namespace BLC.Bound29
open Term
set_option maxRecDepth 100000
theorem s80 : all 22 10 3 (pf 22 10 3 (good 200 cert)) = true := by decide +kernel
theorem s81 : all 22 11 3 (pf 22 9 3 (good 200 cert)) = true := by decide +kernel
theorem s82 : all 22 12 3 (pf 22 8 3 (good 200 cert)) = true := by decide +kernel
theorem s83 : all 22 13 3 (pf 22 7 3 (good 200 cert)) = true := by decide +kernel
theorem s84 : all 22 14 3 (pf 22 6 3 (good 200 cert)) = true := by decide +kernel
theorem s85 : all 22 15 3 (pf 22 5 3 (good 200 cert)) = true := by decide +kernel
theorem s86 : all 22 16 3 (pf 22 4 3 (good 200 cert)) = true := by decide +kernel
theorem s87 : all 22 17 3 (pf 22 3 3 (good 200 cert)) = true := by decide +kernel
theorem s88 : all 22 18 3 (pf 22 2 3 (good 200 cert)) = true := by decide +kernel
theorem s90 : all 22 19 5 (pl (pl (good 200 cert))) = true := by decide +kernel
theorem s91 : all 22 2 4 (pf 22 17 4 (pl (good 200 cert))) = true := by decide +kernel
theorem s92 : all 22 3 4 (pf 22 16 4 (pl (good 200 cert))) = true := by decide +kernel
theorem s93 : all 22 4 4 (pf 22 15 4 (pl (good 200 cert))) = true := by decide +kernel
theorem s94 : all 22 5 4 (pf 22 14 4 (pl (good 200 cert))) = true := by decide +kernel
theorem s95 : all 22 6 4 (pf 22 13 4 (pl (good 200 cert))) = true := by decide +kernel
theorem s96 : all 22 7 4 (pf 22 12 4 (pl (good 200 cert))) = true := by decide +kernel
theorem s97 : all 22 8 4 (pf 22 11 4 (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound29
