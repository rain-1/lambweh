import Bounds.B31.Table
namespace BLC.Bound31
open Term
set_option maxRecDepth 100000
theorem s650 : all 27 2 2 (pf 27 23 2 (good 200 cert)) = true := by decide +kernel
theorem s651 : all 27 3 2 (pf 27 22 2 (good 200 cert)) = true := by decide +kernel
theorem s652 : all 26 2 3 (pl (pf 27 21 2 (good 200 cert))) = true := by decide +kernel
end BLC.Bound31
