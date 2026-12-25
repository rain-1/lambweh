import Bounds.B27.Table
namespace BLC.Bound27
open Term
set_option maxRecDepth 100000
theorem s352 : all 25 19 2 (pf 25 2 2 (pl (pl (good 200 cert)))) = true := by decide +kernel
end BLC.Bound27
