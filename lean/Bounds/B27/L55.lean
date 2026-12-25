import Bounds.B27.Table
namespace BLC.Bound27
open Term
set_option maxRecDepth 100000
theorem s373 : all 26 21 1 (pf 26 2 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s375 : all 27 2 0 (pf 27 23 0 (good 200 cert)) = true := by decide +kernel
theorem s376 : all 27 3 0 (pf 27 22 0 (good 200 cert)) = true := by decide +kernel
end BLC.Bound27
