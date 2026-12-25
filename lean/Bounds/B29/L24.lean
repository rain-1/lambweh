import Bounds.B29.Table
namespace BLC.Bound29
open Term
set_option maxRecDepth 100000
theorem s451 : all 25 19 3 (pf 25 2 3 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s453 : all 26 2 2 (pf 26 21 2 (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound29
