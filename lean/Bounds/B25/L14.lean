import Bounds.B25.Table
namespace BLC.Bound25
open Term
set_option maxRecDepth 100000
theorem s55 : all 21 18 3 (pl (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound25
