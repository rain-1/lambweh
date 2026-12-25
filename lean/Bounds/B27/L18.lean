import Bounds.B27.Table
namespace BLC.Bound27
open Term
set_option maxRecDepth 100000
theorem s125 : all 23 19 2 (pf 23 2 2 (good 200 cert)) = true := by decide +kernel
theorem s127 : all 22 18 4 (pl (pl (pl (good 200 cert)))) = true := by decide +kernel
end BLC.Bound27
