import Bounds.B31.Table
namespace BLC.Bound31
open Term
set_option maxRecDepth 100000
theorem s1393 : all 29 2 1 (pf 29 25 1 (good 200 cert)) = true := by decide +kernel
theorem s1394 : all 29 3 1 (pf 29 24 1 (good 200 cert)) = true := by decide +kernel
end BLC.Bound31
