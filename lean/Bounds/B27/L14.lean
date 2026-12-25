import Bounds.B27.Table
namespace BLC.Bound27
open Term
set_option maxRecDepth 100000
theorem s102 : all 22 13 3 (pf 22 6 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s103 : all 22 14 3 (pf 22 5 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s104 : all 22 15 3 (pf 22 4 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s105 : all 22 16 3 (pf 22 3 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s106 : all 22 17 3 (pf 22 2 3 (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound27
