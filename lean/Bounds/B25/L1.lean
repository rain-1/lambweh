import Bounds.B25.Table
namespace BLC.Bound25
open Term
set_option maxRecDepth 100000
theorem s16 : all 17 16 4 (good 200 cert) = true := by decide +kernel
end BLC.Bound25
