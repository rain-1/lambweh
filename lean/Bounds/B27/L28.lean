import Bounds.B27.Table
namespace BLC.Bound27
open Term
set_option maxRecDepth 100000
theorem s200 : all 24 2 2 (pf 24 19 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s201 : all 24 3 2 (pf 24 18 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s202 : all 24 4 2 (pf 24 17 2 (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound27
