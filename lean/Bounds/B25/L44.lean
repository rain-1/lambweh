import Bounds.B25.Table
namespace BLC.Bound25
open Term
set_option maxRecDepth 100000
theorem s200 : all 24 2 1 (pf 24 19 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s201 : all 24 3 1 (pf 24 18 1 (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound25
