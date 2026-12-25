import Bounds.B27.Table
namespace BLC.Bound27
open Term
set_option maxRecDepth 100000
theorem s212 : all 24 14 2 (pf 24 7 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s213 : all 24 15 2 (pf 24 6 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s214 : all 24 16 2 (pf 24 5 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s215 : all 24 17 2 (pf 24 4 2 (pl (good 200 cert))) = true := by decide +kernel
theorem s216 : all 24 18 2 (pf 24 3 2 (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound27
