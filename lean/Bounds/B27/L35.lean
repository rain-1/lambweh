import Bounds.B27.Table
namespace BLC.Bound27
open Term
set_option maxRecDepth 100000
theorem s235 : all 25 18 1 (pf 25 5 1 (good 200 cert)) = true := by decide +kernel
theorem s236 : all 25 19 1 (pf 25 4 1 (good 200 cert)) = true := by decide +kernel
theorem s237 : all 25 20 1 (pf 25 3 1 (good 200 cert)) = true := by decide +kernel
end BLC.Bound27
