import Bounds.B32.Table
namespace BLC.Bound32
open Term
set_option maxRecDepth 100000
theorem s2602 : all 30 2 1 (pf 30 26 1 (good 500 cert)) = true := by decide +kernel
theorem s2603 : all 30 3 1 (pf 30 25 1 (good 500 cert)) = true := by decide +kernel
end BLC.Bound32
