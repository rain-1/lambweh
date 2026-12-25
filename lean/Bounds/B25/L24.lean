import Bounds.B25.Table
namespace BLC.Bound25
open Term
set_option maxRecDepth 100000
theorem s100 : all 22 11 2 (pf 22 8 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s101 : all 22 12 2 (pf 22 7 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s102 : all 22 13 2 (pf 22 6 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s103 : all 22 14 2 (pf 22 5 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s104 : all 22 15 2 (pf 22 4 2 (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound25
