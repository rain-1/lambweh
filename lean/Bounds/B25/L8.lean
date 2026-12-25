import Bounds.B25.Table
namespace BLC.Bound25
open Term
set_option maxRecDepth 100000
theorem s35 : all 20 16 2 (pf 20 2 2 (good 200 cert)) = true := by decide +kernel
end BLC.Bound25
