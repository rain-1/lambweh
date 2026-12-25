import Bounds.B30.Table
namespace BLC.Bound30
open Term
set_option maxRecDepth 100000
theorem s761 : all 28 2 1 (pf 28 24 1 (good 200 cert)) = true := by decide +kernel
theorem s762 : all 28 3 1 (pf 28 23 1 (good 200 cert)) = true := by decide +kernel
end BLC.Bound30
