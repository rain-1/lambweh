import Bounds.B27.Table
namespace BLC.Bound27
open Term
set_option maxRecDepth 100000
theorem s219 : all 25 2 1 (pf 25 21 1 (good 200 cert)) = true := by decide +kernel
theorem s220 : all 25 3 1 (pf 25 20 1 (good 200 cert)) = true := by decide +kernel
end BLC.Bound27
