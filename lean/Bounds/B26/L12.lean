import Bounds.B26.Table
namespace BLC.Bound26
open Term
set_option maxRecDepth 100000
theorem s66 : all 21 12 3 (pf 21 6 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s67 : all 21 13 3 (pf 21 5 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s68 : all 21 14 3 (pf 21 4 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s69 : all 21 15 3 (pf 21 3 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s70 : all 21 16 3 (pf 21 2 3 (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound26
