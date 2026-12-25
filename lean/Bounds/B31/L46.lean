import Bounds.B31.Table
namespace BLC.Bound31
open Term
set_option maxRecDepth 100000
theorem s2279 : all 30 2 1 (pf 30 25 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s2280 : all 30 3 1 (pf 30 24 1 (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound31
