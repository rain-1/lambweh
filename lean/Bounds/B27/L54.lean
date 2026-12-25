import Bounds.B27.Table
namespace BLC.Bound27
open Term
set_option maxRecDepth 100000
theorem s370 : all 26 18 1 (pf 26 5 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s371 : all 26 19 1 (pf 26 4 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s372 : all 26 20 1 (pf 26 3 1 (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound27
