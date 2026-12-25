import Bounds.B26.Table
namespace BLC.Bound26
open Term
set_option maxRecDepth 100000
theorem s100 : all 22 11 2 (pf 22 8 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s101 : all 22 12 2 (pf 22 7 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s102 : all 22 13 2 (pf 22 6 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s103 : all 22 14 2 (pf 22 5 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s104 : all 22 15 2 (pf 22 4 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s105 : all 22 16 2 (pf 22 3 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s106 : all 22 17 2 (pf 22 2 2 (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound26
