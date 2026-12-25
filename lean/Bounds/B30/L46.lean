import Bounds.B30.Table
namespace BLC.Bound30
open Term
set_option maxRecDepth 100000
theorem s1248 : all 29 2 1 (pf 29 24 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s1249 : all 29 3 1 (pf 29 23 1 (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound30
