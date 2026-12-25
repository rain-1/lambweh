import Bounds.B29.Table
namespace BLC.Bound29
open Term
set_option maxRecDepth 100000
theorem s507 : all 27 2 1 (pf 27 23 1 (good 200 cert)) = true := by decide +kernel
theorem s508 : all 27 3 1 (pf 27 22 1 (good 200 cert)) = true := by decide +kernel
end BLC.Bound29
