import Bounds.B25.Table
namespace BLC.Bound25
open Term
set_option maxRecDepth 100000
theorem s217 : all 24 19 1 (pf 24 2 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s219 : all 25 2 0 (pf 25 21 0 (good 200 cert)) = true := by decide +kernel
theorem s220 : all 25 3 0 (pf 25 20 0 (good 200 cert)) = true := by decide +kernel
end BLC.Bound25
