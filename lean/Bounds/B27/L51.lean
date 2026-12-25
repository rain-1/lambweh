import Bounds.B27.Table
namespace BLC.Bound27
open Term
set_option maxRecDepth 100000
theorem s354 : all 26 2 1 (pf 26 21 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s355 : all 26 3 1 (pf 26 20 1 (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound27
