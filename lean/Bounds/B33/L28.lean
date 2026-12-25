import Bounds.B33.Table
namespace BLC.Bound33
open Term
set_option maxRecDepth 100000
theorem s4642 : all 31 2 1 (pf 31 27 1 (good 500 cert)) = true := by decide +kernel
theorem s4643 : all 31 3 1 (pf 31 26 1 (good 500 cert)) = true := by decide +kernel
end BLC.Bound33
