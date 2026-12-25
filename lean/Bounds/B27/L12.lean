import Bounds.B27.Table
namespace BLC.Bound27
open Term
set_option maxRecDepth 100000
theorem s90 : all 22 19 4 (pl (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound27
