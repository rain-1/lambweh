import Bounds.B30.Table
namespace BLC.Bound30
open Term
set_option maxRecDepth 100000
theorem s360 : all 26 2 2 (pf 26 22 2 (good 200 cert)) = true := by decide +kernel
theorem s361 : all 26 3 2 (pf 26 21 2 (good 200 cert)) = true := by decide +kernel
theorem s362 : all 25 2 3 (pl (pf 26 20 2 (good 200 cert))) = true := by decide +kernel
end BLC.Bound30
