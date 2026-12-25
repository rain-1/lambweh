import Bounds.B27.Table
namespace BLC.Bound27
open Term
set_option maxRecDepth 100000
theorem s221 : all 25 4 1 (pf 25 19 1 (good 200 cert)) = true := by decide +kernel
theorem s222 : all 25 5 1 (pf 25 18 1 (good 200 cert)) = true := by decide +kernel
theorem s223 : all 25 6 1 (pf 25 17 1 (good 200 cert)) = true := by decide +kernel
theorem s224 : all 25 7 1 (pf 25 16 1 (good 200 cert)) = true := by decide +kernel
theorem s225 : all 25 8 1 (pf 25 15 1 (good 200 cert)) = true := by decide +kernel
theorem s226 : all 25 9 1 (pf 25 14 1 (good 200 cert)) = true := by decide +kernel
end BLC.Bound27
