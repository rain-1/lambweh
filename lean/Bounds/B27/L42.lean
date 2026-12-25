import Bounds.B27.Table
namespace BLC.Bound27
open Term
set_option maxRecDepth 100000
theorem s289 : all 25 16 1 (pf 25 6 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s290 : all 25 17 1 (pf 25 5 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s291 : all 25 18 1 (pf 25 4 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s292 : all 25 19 1 (pf 25 3 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s293 : all 25 20 1 (pf 25 2 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s295 : all 26 2 0 (pf 26 22 0 (good 200 cert)) = true := by decide +kernel
theorem s296 : all 26 3 0 (pf 26 21 0 (good 200 cert)) = true := by decide +kernel
end BLC.Bound27
