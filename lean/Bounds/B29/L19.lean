import Bounds.B29.Table
namespace BLC.Bound29
open Term
set_option maxRecDepth 100000
theorem s360 : all 26 2 1 (pf 26 22 1 (good 200 cert)) = true := by decide +kernel
theorem s361 : all 26 3 1 (pf 26 21 1 (good 200 cert)) = true := by decide +kernel
theorem s362 : all 26 4 1 (pf 26 20 1 (good 200 cert)) = true := by decide +kernel
theorem s363 : all 26 5 1 (pf 26 19 1 (good 200 cert)) = true := by decide +kernel
theorem s364 : all 26 6 1 (pf 26 18 1 (good 200 cert)) = true := by decide +kernel
theorem s365 : all 26 7 1 (pf 26 17 1 (good 200 cert)) = true := by decide +kernel
end BLC.Bound29
