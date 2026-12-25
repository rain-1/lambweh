import Bounds.B25.Table
namespace BLC.Bound25
open Term
set_option maxRecDepth 100000
theorem s122 : all 23 16 1 (pf 23 5 1 (good 200 cert)) = true := by decide +kernel
theorem s123 : all 23 17 1 (pf 23 4 1 (good 200 cert)) = true := by decide +kernel
theorem s124 : all 23 18 1 (pf 23 3 1 (good 200 cert)) = true := by decide +kernel
end BLC.Bound25
