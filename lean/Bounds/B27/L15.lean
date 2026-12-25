import Bounds.B27.Table
namespace BLC.Bound27
open Term
set_option maxRecDepth 100000
theorem s108 : all 23 2 2 (pf 23 19 2 (good 200 cert)) = true := by decide +kernel
theorem s109 : all 23 3 2 (pf 23 18 2 (good 200 cert)) = true := by decide +kernel
theorem s110 : all 23 4 2 (pf 23 17 2 (good 200 cert)) = true := by decide +kernel
end BLC.Bound27
