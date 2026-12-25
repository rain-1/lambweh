import Bounds.B26.Table
namespace BLC.Bound26
open Term
set_option maxRecDepth 100000
theorem s282 : all 25 9 1 (pf 25 13 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s283 : all 25 10 1 (pf 25 12 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s284 : all 25 11 1 (pf 25 11 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s285 : all 25 12 1 (pf 25 10 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s286 : all 25 13 1 (pf 25 9 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s287 : all 25 14 1 (pf 25 8 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s288 : all 25 15 1 (pf 25 7 1 (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound26
