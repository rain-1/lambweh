import Bounds.B33.Table
namespace BLC.Bound33
open Term
set_option maxRecDepth 100000
theorem s2070 : all 29 2 2 (pf 29 25 2 (good 500 cert)) = true := by decide +kernel
theorem s2071 : all 29 3 2 (pf 29 24 2 (good 500 cert)) = true := by decide +kernel
theorem s2072 : all 28 2 3 (pl (pf 29 23 2 (good 500 cert))) = true := by decide +kernel
end BLC.Bound33
