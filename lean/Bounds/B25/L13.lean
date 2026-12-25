import Bounds.B25.Table
namespace BLC.Bound25
open Term
set_option maxRecDepth 100000
theorem s52 : all 21 16 2 (pf 21 3 2 (good 200 cert)) = true := by decide +kernel
theorem s53 : all 21 17 2 (pf 21 2 2 (good 200 cert)) = true := by decide +kernel
end BLC.Bound25
