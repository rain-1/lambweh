import Bounds.B33.Table
namespace BLC.Bound33
open Term
set_option maxRecDepth 100000
theorem s7591 : all 32 2 1 (pf 32 27 1 (pl (good 500 cert))) = true := by decide +kernel
theorem s7592 : all 32 3 1 (pf 32 26 1 (pl (good 500 cert))) = true := by decide +kernel
end BLC.Bound33
