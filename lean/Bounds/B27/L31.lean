import Bounds.B27.Table
namespace BLC.Bound27
open Term
set_option maxRecDepth 100000
theorem s217 : all 24 19 2 (pf 24 2 2 (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound27
