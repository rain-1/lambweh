import Bounds.B27.Table
namespace BLC.Bound27
open Term
set_option maxRecDepth 100000
theorem s65 : all 21 11 3 (pf 21 7 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s66 : all 21 12 3 (pf 21 6 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s67 : all 21 13 3 (pf 21 5 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s68 : all 21 14 3 (pf 21 4 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s69 : all 21 15 3 (pf 21 3 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s70 : all 21 16 3 (pf 21 2 3 (pl (good 200 cert))) = true := by decide +kernel
theorem s72 : all 22 2 2 (pf 22 18 2 (good 200 cert)) = true := by decide +kernel
theorem s73 : all 22 3 2 (pf 22 17 2 (good 200 cert)) = true := by decide +kernel
theorem s74 : all 22 4 2 (pf 22 16 2 (good 200 cert)) = true := by decide +kernel
end BLC.Bound27
