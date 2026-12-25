import Bounds.B27.Table
namespace BLC.Bound27
open Term
set_option maxRecDepth 100000
theorem s335 : all 25 2 2 (pf 25 19 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s336 : all 25 3 2 (pf 25 18 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
theorem s337 : all 25 4 2 (pf 25 17 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
end BLC.Bound27
