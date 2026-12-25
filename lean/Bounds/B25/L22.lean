import Bounds.B25.Table
namespace BLC.Bound25
open Term
set_option maxRecDepth 100000
theorem s91 : all 22 2 2 (pf 22 17 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s92 : all 22 3 2 (pf 22 16 2 (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound25
