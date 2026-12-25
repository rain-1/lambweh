import Bounds.B29.Table
namespace BLC.Bound29
open Term
set_option maxRecDepth 100000
theorem s235 : all 25 2 2 (pf 25 21 2 (good 200 cert)) = true := by decide +kernel
theorem s236 : all 25 3 2 (pf 25 20 2 (good 200 cert)) = true := by decide +kernel
theorem s237 : all 25 4 2 (pf 25 19 2 (good 200 cert)) = true := by decide +kernel
end BLC.Bound29
