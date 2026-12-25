import Bounds.B25.Table
namespace BLC.Bound25
open Term
set_option maxRecDepth 100000
theorem s214 : all 24 16 1 (pf 24 5 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s215 : all 24 17 1 (pf 24 4 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s216 : all 24 18 1 (pf 24 3 1 (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound25
