import Bounds.B26.Table
namespace BLC.Bound26
open Term
set_option maxRecDepth 100000
theorem s125 : all 23 19 1 (pf 23 2 1 (good 200 cert)) = true := by decide +kernel
end BLC.Bound26
