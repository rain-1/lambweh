import Bounds.B26.Table
namespace BLC.Bound26
open Term
set_option maxRecDepth 100000
theorem s289 : all 25 16 1 (pf 25 6 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s290 : all 25 17 1 (pf 25 5 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s291 : all 25 18 1 (pf 25 4 1 (pl (good 200 cert))) = true := by decide +kernel
theorem s292 : all 25 19 1 (pf 25 3 1 (pl (good 200 cert))) = true := by decide +kernel
end BLC.Bound26
