import Bounds.B27.Table
namespace BLC.Bound27
open Term
set_option maxRecDepth 100000
theorem s362 : all 26 10 1 (pf 26 13 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s363 : all 26 11 1 (pf 26 12 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s364 : all 26 12 1 (pf 26 11 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s365 : all 26 13 1 (pf 26 10 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s366 : all 26 14 1 (pf 26 9 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s367 : all 26 15 1 (pf 26 8 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s368 : all 26 16 1 (pf 26 7 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s369 : all 26 17 1 (pf 26 6 1 (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound27
