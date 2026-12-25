import Bounds.B25.Table
namespace BLC.Bound25
open Term
set_option maxRecDepth 100000
theorem s108 : all 23 2 1 (pf 23 19 1 (good 200 cert)) = true := by decide +kernel
theorem s109 : all 23 3 1 (pf 23 18 1 (good 200 cert)) = true := by decide +kernel
end BLC.Bound25
